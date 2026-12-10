package com.appsamurai.storyly.storyly_placement_flutter.common

import android.content.Context
import com.appsamurai.storyly.core.util.formatter.DefaultPriceFormatter
import com.appsamurai.storyly.core.util.formatter.STRPriceFormatter
import java.util.Locale

/**
 * JNI entry points of the price formatter bridge. The Dart side registers its callback in the
 * same native library through `dart:ffi`.
 */
internal object SPPriceFormatterBridge {
    private val loaded: Boolean = try {
        System.loadLibrary("storyly_placement_flutter_ffi")
        true
    } catch (e: UnsatisfiedLinkError) {
        false
    }

    /** True when a Dart formatter is registered and can be called from the current thread. */
    fun canFormat(): Boolean = loaded && nativeCanFormat()

    fun format(providerId: String, price: Double?, currency: String): String? {
        return nativeFormat(providerId, price ?: 0.0, price != null, currency)
            ?.toString(Charsets.UTF_8)
    }

    @JvmStatic
    private external fun nativeCanFormat(): Boolean

    @JvmStatic
    private external fun nativeFormat(
        providerId: String,
        price: Double,
        hasPrice: Boolean,
        currency: String,
    ): ByteArray?
}

/**
 * Price formatter backed by the `priceFormatter` the app set on its Dart `STRProductConfig`.
 * Falls back to the SDK's default formatting whenever Dart cannot be called synchronously.
 */
internal class SPDartPriceFormatter(
    private val providerId: String,
    private val context: Context,
) : STRPriceFormatter() {
    override fun format(price: Float?, currency: String?): String? {
        if (!SPPriceFormatterBridge.canFormat()) {
            val locale = context.resources.configuration.locales.get(0) ?: Locale.ENGLISH
            return DefaultPriceFormatter(locale).format(price, currency)
        }
        // Going through the decimal string keeps 19.99f as 19.99 instead of 19.989999771118164.
        return SPPriceFormatterBridge.format(providerId, price?.toString()?.toDouble(), currency ?: "")
    }
}
