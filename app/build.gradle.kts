import java.io.File
import java.util.Properties

plugins {
    alias(libs.plugins.android.application)
    alias(libs.plugins.kotlin.android)
    alias(libs.plugins.kotlin.compose)
}

// ============================================================================
// 混淆字典：ProGuard 不解析 Gradle 变量，这里在配置期生成带绝对路径的规则文件。
// 作用：把类名/成员名重命名为 I/l/1、O/0 等形近字符，显著提高反编译阅读难度。
// ============================================================================
val generatedObfuscationRules: File =
    layout.buildDirectory.file("generated/proguard/obfuscation-dictionary.pro").get().asFile

run {
    val classDict = file("proguard/class-dictionary.txt")
    val memberDict = file("proguard/member-dictionary.txt")
    val packageDict = file("proguard/package-dictionary.txt")
    generatedObfuscationRules.parentFile.mkdirs()
    generatedObfuscationRules.writeText(
        buildString {
            appendLine("# 自动生成，请勿手改")
            if (classDict.isFile) {
                appendLine("-classobfuscationdictionary \"${classDict.absolutePath.replace('\\', '/')}\"")
            }
            if (memberDict.isFile) {
                appendLine("-obfuscationdictionary \"${memberDict.absolutePath.replace('\\', '/')}\"")
            }
            if (packageDict.isFile) {
                appendLine("-packageobfuscationdictionary \"${packageDict.absolutePath.replace('\\', '/')}\"")
            }
        }
    )
}

android {
    namespace = "com.littlecodesauce.gglwb"
    compileSdk = 35

    defaultConfig {
        applicationId = "com.lwb"
        minSdk = 24
        targetSdk = 35
        versionCode = 15
        versionName = "1.5"
        vectorDrawables.useSupportLibrary = true

        ndk {
            // 真机 arm64/armv7 + 模拟器 x86_64
            abiFilters += listOf("arm64-v8a", "armeabi-v7a", "x86_64")
        }
        externalNativeBuild {
            cmake {
                cppFlags += listOf("-std=c++20", "-O3", "-fno-strict-aliasing")
                arguments += listOf(
                    "-DMEMENGINE_BUILD_TESTS=OFF",
                    "-DMEMENGINE_BUILD_JNI=ON",
                    "-DANDROID_STL=c++_static"
                )
            }
        }
    }

    externalNativeBuild {
        cmake {
            path = file("src/main/cpp/CMakeLists.txt")
            version = "3.22.1"
        }
    }

    signingConfigs {
        create("release") {
            val propsFile = rootProject.file("keystore.properties")
            val props = Properties().apply {
                if (propsFile.isFile) propsFile.inputStream().use { load(it) }
            }
            val storePath = props.getProperty("storeFile")
                ?: System.getenv("GGLWB_KEYSTORE_PATH")
            if (!storePath.isNullOrBlank() && file(storePath).isFile) {
                storeFile = file(storePath)
                storePassword = props.getProperty("storePassword")
                    ?: System.getenv("GGLWB_KEYSTORE_PASSWORD")
                    ?: ""
                keyAlias = props.getProperty("keyAlias")
                    ?: System.getenv("GGLWB_KEY_ALIAS")
                    ?: ""
                keyPassword = props.getProperty("keyPassword")
                    ?: System.getenv("GGLWB_KEY_PASSWORD")
                    ?: ""
            }
        }
    }

    buildTypes {
        release {
            // R8：代码压缩 + 混淆 + 资源裁剪
            isMinifyEnabled = true
            isShrinkResources = true
            proguardFiles(
                getDefaultProguardFile("proguard-android-optimize.txt"),
                "proguard-rules.pro",
                generatedObfuscationRules
            )
            // 关闭调试符号，减小体积
            isDebuggable = false
            // Native: 完全 strip so 符号表（隐藏 JNI 导出名 + 大幅瘦身）
            ndk {
                debugSymbolLevel = "NONE"
            }
            // 若配置了 keystore.properties 或 GGLWB_KEYSTORE_* 环境变量则使用正式签名，否则回退 debug 签名
            val relCfg = signingConfigs.getByName("release")
            signingConfig = if (relCfg.storeFile != null) relCfg else signingConfigs.getByName("debug")
        }
        debug {
            // 仅删除未使用代码与资源以压缩体积，不混淆、不重打包
            isMinifyEnabled = true
            isShrinkResources = true
            proguardFiles(
                getDefaultProguardFile("proguard-android-optimize.txt"),
                "proguard-debug.pro"
            )
        }
    }
    compileOptions {
        sourceCompatibility = JavaVersion.VERSION_17
        targetCompatibility = JavaVersion.VERSION_17
    }
    buildFeatures {
        compose = true
        buildConfig = true
    }
    packaging {
        resources.excludes += "/META-INF/{AL2.0,LGPL2.1}"
        jniLibs {
            useLegacyPackaging = true
        }
    }
}

kotlin {
    compilerOptions {
        jvmTarget.set(org.jetbrains.kotlin.gradle.dsl.JvmTarget.JVM_17)
    }
}

dependencies {
    implementation(libs.androidx.core.ktx)
    implementation(libs.androidx.lifecycle.runtime.ktx)
    implementation(libs.androidx.lifecycle.runtime.compose)
    implementation(libs.androidx.lifecycle.viewmodel.compose)
    implementation(libs.androidx.activity.compose)
    implementation(platform(libs.androidx.compose.bom))
    implementation(libs.androidx.ui)
    implementation(libs.androidx.ui.graphics)
    implementation(libs.androidx.ui.tooling.preview)
    implementation(libs.androidx.material3)
    implementation(libs.androidx.material.icons.extended)
    implementation(libs.androidx.datastore.preferences)
    implementation(libs.lottie.compose)
    debugImplementation(libs.androidx.ui.tooling)
    testImplementation("junit:junit:4.13.2")
}

// ============================================================================
// 加壳 / VMP 一键流水线（Virbox Protector）
// ----------------------------------------------------------------------------
// R8 + 字典混淆只保护 Java 层，真正的「Dex 加密 + Native VMP」需要商业加固引擎。
// 本任务自动探测 Virbox Protector CLI，对 release APK 做：
//   1. DEX 加密（字节码在运行时解密）
//   2. Native SO 虚拟化保护（VMP）
//   3. 字符串加密
//
// 使用：
//   ./gradlew :app:assembleRelease          # 先出未加壳包
//   ./gradlew :app:protectWithVirbox        # 加壳 + VMP
// 输出：app/build/outputs/apk/protected/GGLwb_LimeConsole_protected.apk
//
// 安装：https://www.virbox.com/ 下载 Virbox Protector 3（免费版即可），
//       首次需在 GUI 里登录激活一次，之后 CLI 可无人值守调用。
// 也可用环境变量 VIRBOX_CLI 指定可执行文件绝对路径。
// ============================================================================

fun locateVirboxCli(): File? {
    System.getenv("VIRBOX_CLI")?.let {
        val f = File(it)
        if (f.isFile) return f
    }
    val candidates = listOf(
        "C:/Program Files/senseshield/Virbox Protector 3/bin/virboxprotector_con.exe",
        "C:/Program Files (x86)/senseshield/Virbox Protector 3/bin/virboxprotector_con.exe",
        "C:/Program Files/Virbox Protector 3/bin/virboxprotector_con.exe",
        "C:/Program Files (x86)/Virbox Protector 3/bin/virboxprotector_con.exe",
        "${System.getProperty("user.home")}/AppData/Local/senseshield/Virbox Protector 3/bin/virboxprotector_con.exe"
    )
    for (p in candidates) {
        val f = File(p)
        if (f.isFile) return f
    }
    // 兜底：递归搜索安装目录
    for (root in listOf("C:/Program Files/senseshield", "C:/Program Files (x86)/senseshield")) {
        val dir = File(root)
        if (!dir.isDirectory) continue
        dir.walkTopDown()
            .firstOrNull { it.isFile && it.name.equals("virboxprotector_con.exe", true) }
            ?.let { return it }
    }
    return null
}

tasks.register("protectWithVirbox") {
    group = "verification"
    description = "调用 Virbox Protector 对 Release APK 做 DEX 加密 + Native VMP + 字符串加密"
    dependsOn("assembleRelease")

    doLast {
        val releaseApk = layout.buildDirectory.file("outputs/apk/release/app-release.apk").get().asFile
        val outDir = layout.buildDirectory.dir("outputs/apk/protected").get().asFile
        outDir.mkdirs()
        val outApk = File(outDir, "GGLwb_LimeConsole_protected.apk")

        if (!releaseApk.exists()) {
            throw GradleException("找不到 release APK，请先运行 ./gradlew :app:assembleRelease")
        }

        val cli = locateVirboxCli()
        if (cli == null) {
            throw GradleException(
                """
                |未检测到 Virbox Protector CLI。
                |
                |请任选其一：
                |  1) 安装 Virbox Protector 3（免费版）：https://www.virbox.com/
                |     Windows 默认安装路径会包含：
                |     C:\Program Files\senseshield\Virbox Protector 3\bin\virboxprotector_con.exe
                |     安装后打开 GUI 登录一次以激活本地 License，之后 CLI 即可调用。
                |  2) 设置环境变量 VIRBOX_CLI=<virboxprotector_con.exe 绝对路径>
                |
                |当前未加壳 APK 可直接使用：${releaseApk.absolutePath}
                """.trimMargin()
            )
        }

        println("使用 Virbox CLI: ${cli.absolutePath}")
        exec {
            executable(cli.absolutePath)
            args(
                releaseApk.absolutePath,
                "--dex-enc=1",      // DEX 加密
                "--str-enc=1",      // 字符串加密
                "--vmp-native=1",   // Native 库虚拟化（VMP）
                "-o", outApk.absolutePath
            )
        }
        println("加壳+VMP 完成: ${outApk.absolutePath} (${outApk.length() / 1024 / 1024} MB)")
    }
}
