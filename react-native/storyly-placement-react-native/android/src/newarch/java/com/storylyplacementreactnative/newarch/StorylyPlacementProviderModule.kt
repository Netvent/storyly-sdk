package com.storylyplacementreactnative.newarch


import com.facebook.react.bridge.Promise
import com.facebook.react.bridge.ReactApplicationContext
import com.facebook.react.bridge.ReactMethod
import com.facebook.react.module.annotations.ReactModule
import com.facebook.react.modules.core.DeviceEventManagerModule
import com.storylyplacementreactnative.NativeStorylyPlacementProviderSpec
import com.storylyplacementreactnative.common.SPLogManager
import com.storylyplacementreactnative.common.SPPriceFormatterBridge
import com.storylyplacementreactnative.common.SPPlacementProviderManager


@ReactModule(name = StorylyPlacementProviderModule.NAME)
class StorylyPlacementProviderModule(
    private val reactContext: ReactApplicationContext
) : NativeStorylyPlacementProviderSpec(reactContext) {
    companion object {
        const val NAME = "StorylyPlacementProvider"
        private const val PRICE_FORMAT_EVENT = "storylyPriceFormat"
    }

    @Volatile
    private var listenerCount = 0

    override fun getName(): String = NAME

    init {
        SPPriceFormatterBridge.isOnJSThread = { reactContext.isOnJSQueueThread }
        SPPriceFormatterBridge.sendRequest = { request ->
            if (listenerCount == 0 || !reactContext.hasActiveReactInstance()) {
                false
            } else {
                sendEvent(PRICE_FORMAT_EVENT, request)
                true
            }
        }
    }

    override fun invalidate() {
        // JS is going away; requests still waiting for it fall back to the default format.
        SPPriceFormatterBridge.releaseAll()
        super.invalidate()
    }

    @ReactMethod
    override fun createProvider(providerId: String, promise: Promise) {
        val wrapper = SPPlacementProviderManager.createProvider(
            reactContext.applicationContext,
            providerId,
        )
        wrapper.sendEvent = { id, eventType, jsonPayload ->
            sendEvent("${id}_${eventType.eventName}", jsonPayload)
        }
        promise.resolve(true)
    }

    @ReactMethod
    override fun destroyProvider(providerId: String) {
        SPPlacementProviderManager.destroyProvider(providerId)
    }

    @ReactMethod
    override fun updateConfig(providerId: String, config: String) {
        SPPlacementProviderManager.getProvider(providerId)?.configure(config)
    }

    @ReactMethod
    override fun hydrateProducts(providerId: String, productsJson: String) {
        SPPlacementProviderManager.getProvider(providerId)?.hydrateProducts(productsJson)
    }

    @ReactMethod
    override fun hydrateWishlist(providerId: String, productsJson: String) {
        SPPlacementProviderManager.getProvider(providerId)?.hydrateWishlist(productsJson)
    }

    @ReactMethod(isBlockingSynchronousMethod = true)
    override fun resolvePriceFormat(requestId: Double, handled: Boolean, value: String?): Boolean {
        return SPPriceFormatterBridge.resolve(requestId.toInt(), handled, value)
    }

    @ReactMethod
    override fun setLogLevel(level: String) {
        SPLogManager.setLogLevel(level)
    }

    @ReactMethod
    override fun addListener(eventName: String) {
        listenerCount++
    }

    @ReactMethod
    override fun removeListeners(count: Double) {
        listenerCount -= count.toInt()
        if (listenerCount < 0) listenerCount = 0
    }

    private fun sendEvent(event: String, jsonPayload: String) {
        if (listenerCount == 0)  return
        reactContext
            .getJSModule(DeviceEventManagerModule.RCTDeviceEventEmitter::class.java)
            .emit(event, jsonPayload)
    }
}


