// Bridges the native SDK's synchronous price formatter to a Dart callback.
//
// Dart registers a function pointer here. Kotlin asks for a formatted price
// through JNI, and the pointer is only called on the thread it was registered
// from, because a Dart isolate-local callback must run on its isolate's thread.
#include <jni.h>
#include <pthread.h>
#include <stdlib.h>
#include <string.h>

typedef char *(*sp_price_format_callback)(const char *provider_id, double price,
                                          int has_price, const char *currency);

static sp_price_format_callback g_callback = NULL;
static pthread_t g_thread;

__attribute__((visibility("default"))) __attribute__((used))
void sp_register_price_formatter(sp_price_format_callback callback) {
    g_thread = pthread_self();
    g_callback = callback;
}

static int can_format(void) {
    return g_callback != NULL && pthread_equal(g_thread, pthread_self());
}

JNIEXPORT jboolean JNICALL
Java_com_appsamurai_storyly_storyly_1placement_1flutter_common_SPPriceFormatterBridge_nativeCanFormat(
        JNIEnv *env, jclass clazz) {
    return can_format() ? JNI_TRUE : JNI_FALSE;
}

// Returns the formatter's result as UTF-8 bytes, or null when it returned null.
JNIEXPORT jbyteArray JNICALL
Java_com_appsamurai_storyly_storyly_1placement_1flutter_common_SPPriceFormatterBridge_nativeFormat(
        JNIEnv *env, jclass clazz, jstring provider_id, jdouble price,
        jboolean has_price, jstring currency) {
    if (!can_format()) return NULL;

    const char *provider_chars = (*env)->GetStringUTFChars(env, provider_id, NULL);
    const char *currency_chars = (*env)->GetStringUTFChars(env, currency, NULL);
    char *formatted = NULL;
    if (provider_chars != NULL && currency_chars != NULL) {
        formatted = g_callback(provider_chars, price, has_price ? 1 : 0, currency_chars);
    }
    if (provider_chars != NULL) (*env)->ReleaseStringUTFChars(env, provider_id, provider_chars);
    if (currency_chars != NULL) (*env)->ReleaseStringUTFChars(env, currency, currency_chars);
    if (formatted == NULL) return NULL;

    jsize length = (jsize) strlen(formatted);
    jbyteArray bytes = (*env)->NewByteArray(env, length);
    if (bytes != NULL) {
        (*env)->SetByteArrayRegion(env, bytes, 0, length, (const jbyte *) formatted);
    }
    free(formatted);
    return bytes;
}
