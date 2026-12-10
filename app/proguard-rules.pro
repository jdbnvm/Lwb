# ============================================================================
# GGLwb R8 / ProGuard 规则 —— 最强混淆版
# ============================================================================

# ---------- 隐藏源码文件名、行号与原始包结构 ----------
-renamesourcefileattribute "R"
-repackageclasses "g"
-allowaccessmodification
-overloadaggressively
-forceprocessing
-optimizationpasses 5

# ---------- 移除所有调试相关 ----------
-assumenosideeffects class android.util.Log {
    public static *** v(...);
    public static *** d(...);
    public static *** i(...);
    public static *** w(...);
    public static *** e(...);
    public static *** wtf(...);
    public static *** println(...);
}
-assumenosideeffects class java.lang.System {
    public static void setProperty(...);
}
# 移除 BuildConfig.DEBUG 相关引用
-assumenosideeffects class com.littlecodesauce.gglwb.BuildConfig {
    public static boolean DEBUG;
}

# ---------- 移除反射元数据 ----------
-adaptclassstrings
-adaptresourcefilecontents **.properties,META-INF/MANIFEST.MF

# ---------- 注解与泛型签名（Compose / 序列化需要） ----------
-keepattributes Signature,InnerClasses,EnclosingMethod
-keepattributes *Annotation*,RuntimeVisibleAnnotations,RuntimeVisibleParameterAnnotations

# ---------- 入口组件（AndroidManifest 里注册的类） ----------
-keep class com.littlecodesauce.gglwb.MainActivity { <init>(...); }
-keep class com.littlecodesauce.gglwb.service.FloatingIconService { <init>(...); }

# ---------- JNI 桥接与 Native 方法 ----------
-keep class com.littlecodesauce.gglwb.engine.NativeMemBridge { *; }
-keep class com.littlecodesauce.gglwb.lua.LuaScriptEngine$JniBridgeCallback { *; }
-keepclasseswithmembernames class * {
    native <methods>;
}

# ---------- 枚举 ----------
-keepclassmembers enum * {
    public static **[] values();
    public static ** valueOf(java.lang.String);
}

# ---------- 自定义 View ----------
-keep public class * extends android.view.View {
    public <init>(android.content.Context);
    public <init>(android.content.Context, android.util.AttributeSet);
    public <init>(android.content.Context, android.util.AttributeSet, int);
    public void set*(...);
}

# ---------- Service / Application / Activity 生命周期方法 ----------
-keepclassmembers class * extends android.app.Service {
    public <init>(...);
    public void onCreate();
    public int onStartCommand(android.content.Intent, int, int);
    public android.os.IBinder onBind(android.content.Intent);
    public void onDestroy();
}

# ---------- Compose ----------
-dontwarn androidx.compose.**

# ---------- Kotlin ----------
-keepclassmembers class **$WhenMappings { <fields>; }
-keepclassmembers class kotlin.jvm.internal.** { *; }
-dontwarn kotlin.**
-dontwarn kotlinx.**

# ---------- Kotlin 协程 ----------
-keepnames class kotlinx.coroutines.internal.MainDispatcherFactory {}
-keepnames class kotlinx.coroutines.CoroutineExceptionHandler {}
-keepclassmembers class kotlinx.coroutines.** {
    volatile <fields>;
}

# ---------- DataStore ----------
-dontwarn androidx.datastore.**
-dontwarn androidx.lifecycle.**
-dontwarn androidx.savedstate.**

# ---------- 反射 / 序列化兜底 ----------
-keepclassmembers class * implements java.io.Serializable {
    static final long serialVersionUID;
    private static final java.io.ObjectStreamField[] serialPersistentFields;
    !static !transient <fields>;
    private void writeObject(java.io.ObjectOutputStream);
    private void readObject(java.io.ObjectInputStream);
}

# ---------- 其他警告抑制 ----------
-dontwarn org.jetbrains.annotations.**
-dontwarn javax.annotation.**
-dontwarn java.lang.invoke.StringConcatFactory
-dontwarn com.google.errorprone.annotations.**
-dontwarn org.codehaus.mojo.animal_sniffer.**
