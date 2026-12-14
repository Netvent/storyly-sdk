package com.storylyplacementreactnative.common

import android.content.Context
import android.os.SystemClock
import com.appsamurai.storyly.core.util.formatter.DefaultPriceFormatter
import com.appsamurai.storyly.core.util.formatter.STRPriceFormatter
import com.storylyplacementreactnative.common.data.util.encodeToJson
import java.util.Locale
import java.util.concurrent.ConcurrentHashMap
import java.util.concurrent.CountDownLatch
import java.util.concurrent.TimeUnit
import java.util.concurrent.atomic.AtomicInteger

/**
 * Carries the price format requests of the native SDK to the app's JS `priceFormatter`.
 *
 * The SDK asks for a formatted price synchronously, while JS runs on its own thread. A
 * request is sent to JS as an event and the calling thread waits for the answer JS gives
 * through `resolvePriceFormat`.
 */
internal object SPPriceFormatterBridge {
    /** How long a request waits for JS before the default format is used. */
    private const val TIMEOUT_MS = 250L

    /**
     * After a timeout, requests are not sent for this long so that a busy JS thread does
     * not stall the calling thread once per price.
     */
    private const val COOLDOWN_MS = 1000L

    /** The text the JS formatter returned; a null [value] hides the price. */
    class Formatted(val value: String?)

    private class Pending {
        val latch = CountDownLatch(1)
        @Volatile var handled = false
        @Volatile var value: String? = null
    }

    /** Sends a request to JS. Returns false when JS cannot receive it. */
    @Volatile
    var sendRequest: ((String) -> Boolean)? = null

    /** True on the JS thread, where waiting for JS would never end. */
    @Volatile
    var isOnJSThread: (() -> Boolean)? = null

    private val pending = ConcurrentHashMap<Int, Pending>()
    private val lastRequestId = AtomicInteger()

    @Volatile
    private var skipUntil = 0L

    /** Returns null when JS could not answer; the default format is to be used. */
    fun format(providerId: String, price: String?, currency: String): Formatted? {
        val sendRequest = sendRequest ?: return null
        if (isOnJSThread?.invoke() == true) return null
        if (SystemClock.uptimeMillis() < skipUntil) return null

        val requestId = lastRequestId.incrementAndGet()
        val request = Pending()
        pending[requestId] = request

        // The price travels as text so that it reaches JS digit for digit.
        val json = encodeToJson(
            mapOf(
                "requestId" to requestId,
                "providerId" to providerId,
                "price" to price,
                "currency" to currency,
            )
        )
        if (json == null || !sendRequest(json)) {
            pending.remove(requestId)
            return null
        }

        val answered = try {
            request.latch.await(TIMEOUT_MS, TimeUnit.MILLISECONDS)
        } catch (e: InterruptedException) {
            Thread.currentThread().interrupt()
            false
        }
        if (!answered) {
            if (pending.remove(requestId) != null) {
                skipUntil = SystemClock.uptimeMillis() + COOLDOWN_MS
            }
            return null
        }
        return if (request.handled) Formatted(request.value) else null
    }

    /**
     * Called by JS with the answer to a request. [handled] is false when JS has no
     * formatter for the provider.
     */
    fun resolve(requestId: Int, handled: Boolean, value: String?): Boolean {
        val request = pending.remove(requestId) ?: return false
        request.value = value
        request.handled = handled
        request.latch.countDown()
        return true
    }

    /** Releases every waiting request; they fall back to the default format. */
    fun releaseAll() {
        val requests = pending.values.toList()
        pending.clear()
        requests.forEach { it.latch.countDown() }
    }
}

/**
 * Price formatter backed by the `priceFormatter` the app set on its JS `STRProductConfig`.
 * Falls back to the SDK's default formatting whenever JS cannot answer.
 *
 * One instance lives as long as its provider, is set on every config and is switched with
 * [enabled]: the SDK keeps the formatter of an earlier config when a widget is reused, so
 * the same instance has to follow the app adding or removing its formatter.
 */
internal class SPJSPriceFormatter(
    private val providerId: String,
    private val context: Context,
) : STRPriceFormatter() {
    @Volatile
    var enabled = false

    override fun format(price: Float?, currency: String?): String? {
        if (enabled) {
            // Float's own text keeps 19.99f as 19.99 instead of 19.989999771118164.
            val text = price?.takeIf { it.isFinite() }?.toString()
            SPPriceFormatterBridge.format(providerId, text, currency ?: "")?.let { return it.value }
        }
        return defaultFormatter().format(price, currency)
    }

    private var default: DefaultPriceFormatter? = null

    private fun defaultFormatter(): DefaultPriceFormatter {
        val locale = context.resources.configuration.locales.get(0) ?: Locale.ENGLISH
        return default?.takeIf { it.locale == locale } ?: DefaultPriceFormatter(locale).also { default = it }
    }
}
