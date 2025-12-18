#include <jni.h>
#include <string>
#include <cstdint>

extern "C" JNIEXPORT jstring JNICALL

Java_s21_1Decoder_verifyHash(JNIEnv* env, jobject thiz, jint hash, jstring jname) {
    const char* name_c = env->GetStringUTFChars(jname, nullptr);
    std::string name_str(name_c);
    env->ReleaseStringUTFChars(jname, name_c);
    
    int expected_hash = ...;
    
    if (hash != expected_hash) {
        return env->NewStringUTF("WRONG_CODE");
    }
    
    if (name_str.empty() || name_str == "null") {
        return env->NewStringUTF("FLAG1{42424242}");
    }
    
    // ......
    
    std::string dual_key = "FLAG1{42424242}|FLAG2{s21_" + name_str + "_" + std::string(hash_hex) + "}";
    
    return env->NewStringUTF(dual_key.c_str());
}