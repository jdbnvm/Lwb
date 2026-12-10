# GGLwb Debug 体积优化规则
# 目标：只做"删除未使用代码/资源"，不重命名、不重打包，避免破坏插件反射与 Lua UI。
-dontobfuscate

# 保留注解与泛型签名（Compose / 序列化）
-keepattributes Signature,InnerClasses,EnclosingMethod
-keepattributes *Annotation*,RuntimeVisibleAnnotations,RuntimeVisibleParameterAnnotations

# 入口组件
-keep class com.littlecodesauce.gglwb.MainActivity { <init>(...); }
-keep class com.littlecodesauce.gglwb.service.FloatingIconService { <init>(...); }

# JNI 桥接与 native 方法
-keep class com.littlecodesauce.gglwb.engine.NativeMemBridge { *; }
-keepclasseswithmembernames class * {
    native <methods>;
}

# 插件协议 / 反射 / 数据模型：保持类名，插件按名字查找
-keep class com.littlecodesauce.gglwb.lua.** { *; }
-keep class com.littlecodesauce.gglwb.model.** { *; }
-keep class com.littlecodesauce.gglwb.engine.** { *; }
-keep class com.littlecodesauce.gglwb.net.** { *; }

# 枚举
-keepclassmembers enum * {
    public static **[] values();
    public static ** valueOf(java.lang.String);
}

# 自定义 View
-keep public class * extends android.view.View {
    public <init>(android.content.Context);
    public <init>(android.content.Context, android.util.AttributeSet);
    public <init>(android.content.Context, android.util.AttributeSet, int);
}

# Service 生命周期
-keepclassmembers class * extends android.app.Service {
    public <init>(...);
    public void onCreate();
    public int onStartCommand(android.content.Intent, int, int);
    public android.os.IBinder onBind(android.content.Intent);
    public void onDestroy();
}

# 网络抓包：Service 与状态持有类需要保留
-keep class com.littlecodesauce.gglwb.net.** { *; }

-dontwarn androidx.compose.**
-dontwarn kotlin.**
-dontwarn kotlinx.**
-dontwarn org.jetbrains.annotations.**
-dontwarn javax.annotation.**
