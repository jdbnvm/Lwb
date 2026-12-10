.class public interface abstract Lcom/reandroid/app/AndroidManifest;
.super Ljava/lang/Object;


# static fields
.field public static final EMPTY_MANIFEST_TAG:Ljava/lang/String;

.field public static final FILE_NAME:Ljava/lang/String;

.field public static final FILE_NAME_BIN:Ljava/lang/String;

.field public static final FILE_NAME_JSON:Ljava/lang/String;

.field public static final ID_authorities:I

.field public static final ID_compileSdkVersion:I

.field public static final ID_compileSdkVersionCodename:I

.field public static final ID_configChanges:I

.field public static final ID_debuggable:I

.field public static final ID_exported:I

.field public static final ID_extractNativeLibs:I

.field public static final ID_host:I

.field public static final ID_icon:I

.field public static final ID_id:I

.field public static final ID_isFeatureSplit:I

.field public static final ID_isSplitRequired:I

.field public static final ID_isolatedSplits:I

.field public static final ID_label:I

.field public static final ID_maxSdkVersion:I

.field public static final ID_minSdkVersion:I

.field public static final ID_name:I

.field public static final ID_requiredSplitTypes:I

.field public static final ID_resource:I

.field public static final ID_roundIcon:I

.field public static final ID_screenOrientation:I

.field public static final ID_splitTypes:I

.field public static final ID_targetActivity:I

.field public static final ID_targetSdkVersion:I

.field public static final ID_theme:I

.field public static final ID_value:I

.field public static final ID_versionCode:I

.field public static final ID_versionName:I

.field public static final NAME_PACKAGE:Ljava/lang/String;

.field public static final NAME_authorities:Ljava/lang/String;

.field public static final NAME_compileSdkVersion:Ljava/lang/String;

.field public static final NAME_compileSdkVersionCodename:Ljava/lang/String;

.field public static final NAME_configChanges:Ljava/lang/String;

.field public static final NAME_coreApp:Ljava/lang/String;

.field public static final NAME_debuggable:Ljava/lang/String;

.field public static final NAME_exported:Ljava/lang/String;

.field public static final NAME_extractNativeLibs:Ljava/lang/String;

.field public static final NAME_host:Ljava/lang/String;

.field public static final NAME_icon:Ljava/lang/String;

.field public static final NAME_id:Ljava/lang/String;

.field public static final NAME_installLocation:Ljava/lang/String;

.field public static final NAME_isFeatureSplit:Ljava/lang/String;

.field public static final NAME_isSplitRequired:Ljava/lang/String;

.field public static final NAME_isolatedSplits:Ljava/lang/String;

.field public static final NAME_label:Ljava/lang/String;

.field public static final NAME_maxSdkVersion:Ljava/lang/String;

.field public static final NAME_minSdkVersion:Ljava/lang/String;

.field public static final NAME_name:Ljava/lang/String;

.field public static final NAME_platformBuildVersionCode:Ljava/lang/String;

.field public static final NAME_platformBuildVersionName:Ljava/lang/String;

.field public static final NAME_requiredSplitTypes:Ljava/lang/String;

.field public static final NAME_resource:Ljava/lang/String;

.field public static final NAME_roundIcon:Ljava/lang/String;

.field public static final NAME_screenOrientation:Ljava/lang/String;

.field public static final NAME_split:Ljava/lang/String;

.field public static final NAME_splitTypes:Ljava/lang/String;

.field public static final NAME_targetActivity:Ljava/lang/String;

.field public static final NAME_targetSdkVersion:Ljava/lang/String;

.field public static final NAME_theme:Ljava/lang/String;

.field public static final NAME_value:Ljava/lang/String;

.field public static final NAME_versionCode:Ljava/lang/String;

.field public static final NAME_versionName:Ljava/lang/String;

.field public static final PATH_APPLICATION:Lcom/reandroid/xml/XMLPath;

.field public static final PATH_APPLICATION_META_DATA:Lcom/reandroid/xml/XMLPath;

.field public static final PATH_APPLICATION_META_DATA_NAME:Lcom/reandroid/xml/XMLPath;

.field public static final PATH_MANIFEST:Lcom/reandroid/xml/XMLPath;

.field public static final TAG_action:Ljava/lang/String;

.field public static final TAG_activity:Ljava/lang/String;

.field public static final TAG_activity_alias:Ljava/lang/String;

.field public static final TAG_application:Ljava/lang/String;

.field public static final TAG_category:Ljava/lang/String;

.field public static final TAG_data:Ljava/lang/String;

.field public static final TAG_intent_filter:Ljava/lang/String;

.field public static final TAG_manifest:Ljava/lang/String;

.field public static final TAG_meta_data:Ljava/lang/String;

.field public static final TAG_package:Ljava/lang/String;

.field public static final TAG_permission:Ljava/lang/String;

.field public static final TAG_provider:Ljava/lang/String;

.field public static final TAG_queries:Ljava/lang/String;

.field public static final TAG_receiver:Ljava/lang/String;

.field public static final TAG_service:Ljava/lang/String;

.field public static final TAG_uses_feature:Ljava/lang/String;

.field public static final TAG_uses_library:Ljava/lang/String;

.field public static final TAG_uses_permission:Ljava/lang/String;

.field public static final TAG_uses_sdk:Ljava/lang/String;

.field public static final TAG_uses_split:Ljava/lang/String;

.field public static final VALUE_android_intent_action_MAIN:Ljava/lang/String;

.field public static final VALUE_com_android_dynamic_apk_fused_modules:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 5

    const v0, 0x1010018

    invoke-static {v0}, Lcom/reandroid/utils/ObjectsUtil;->of(I)I

    move-result v0

    sput v0, Lcom/reandroid/app/AndroidManifest;->ID_authorities:I

    const v0, 0x1010573

    invoke-static {v0}, Lcom/reandroid/utils/ObjectsUtil;->of(I)I

    move-result v0

    sput v0, Lcom/reandroid/app/AndroidManifest;->ID_compileSdkVersionCodename:I

    const v0, 0x1010572

    invoke-static {v0}, Lcom/reandroid/utils/ObjectsUtil;->of(I)I

    move-result v0

    sput v0, Lcom/reandroid/app/AndroidManifest;->ID_compileSdkVersion:I

    const v0, 0x101001f

    invoke-static {v0}, Lcom/reandroid/utils/ObjectsUtil;->of(I)I

    move-result v0

    sput v0, Lcom/reandroid/app/AndroidManifest;->ID_configChanges:I

    const v0, 0x101000f

    invoke-static {v0}, Lcom/reandroid/utils/ObjectsUtil;->of(I)I

    move-result v0

    sput v0, Lcom/reandroid/app/AndroidManifest;->ID_debuggable:I

    const v0, 0x1010010

    invoke-static {v0}, Lcom/reandroid/utils/ObjectsUtil;->of(I)I

    move-result v0

    sput v0, Lcom/reandroid/app/AndroidManifest;->ID_exported:I

    const v0, 0x10104ea

    invoke-static {v0}, Lcom/reandroid/utils/ObjectsUtil;->of(I)I

    move-result v0

    sput v0, Lcom/reandroid/app/AndroidManifest;->ID_extractNativeLibs:I

    const v0, 0x1010028

    invoke-static {v0}, Lcom/reandroid/utils/ObjectsUtil;->of(I)I

    move-result v0

    sput v0, Lcom/reandroid/app/AndroidManifest;->ID_host:I

    const v0, 0x1010002

    invoke-static {v0}, Lcom/reandroid/utils/ObjectsUtil;->of(I)I

    move-result v0

    sput v0, Lcom/reandroid/app/AndroidManifest;->ID_icon:I

    const v0, 0x10100d0

    invoke-static {v0}, Lcom/reandroid/utils/ObjectsUtil;->of(I)I

    move-result v0

    sput v0, Lcom/reandroid/app/AndroidManifest;->ID_id:I

    const v0, 0x101055b

    invoke-static {v0}, Lcom/reandroid/utils/ObjectsUtil;->of(I)I

    move-result v0

    sput v0, Lcom/reandroid/app/AndroidManifest;->ID_isFeatureSplit:I

    const v0, 0x101054b

    invoke-static {v0}, Lcom/reandroid/utils/ObjectsUtil;->of(I)I

    move-result v0

    sput v0, Lcom/reandroid/app/AndroidManifest;->ID_isolatedSplits:I

    const v0, 0x1010591

    invoke-static {v0}, Lcom/reandroid/utils/ObjectsUtil;->of(I)I

    move-result v0

    sput v0, Lcom/reandroid/app/AndroidManifest;->ID_isSplitRequired:I

    const v0, 0x1010001

    invoke-static {v0}, Lcom/reandroid/utils/ObjectsUtil;->of(I)I

    move-result v0

    sput v0, Lcom/reandroid/app/AndroidManifest;->ID_label:I

    const v0, 0x1010271

    invoke-static {v0}, Lcom/reandroid/utils/ObjectsUtil;->of(I)I

    move-result v0

    sput v0, Lcom/reandroid/app/AndroidManifest;->ID_maxSdkVersion:I

    const v0, 0x101020c

    invoke-static {v0}, Lcom/reandroid/utils/ObjectsUtil;->of(I)I

    move-result v0

    sput v0, Lcom/reandroid/app/AndroidManifest;->ID_minSdkVersion:I

    const v0, 0x1010003

    invoke-static {v0}, Lcom/reandroid/utils/ObjectsUtil;->of(I)I

    move-result v0

    sput v0, Lcom/reandroid/app/AndroidManifest;->ID_name:I

    const v1, 0x101064e

    invoke-static {v1}, Lcom/reandroid/utils/ObjectsUtil;->of(I)I

    move-result v1

    sput v1, Lcom/reandroid/app/AndroidManifest;->ID_requiredSplitTypes:I

    const v1, 0x1010025

    invoke-static {v1}, Lcom/reandroid/utils/ObjectsUtil;->of(I)I

    move-result v1

    sput v1, Lcom/reandroid/app/AndroidManifest;->ID_resource:I

    const v1, 0x101052c

    invoke-static {v1}, Lcom/reandroid/utils/ObjectsUtil;->of(I)I

    move-result v1

    sput v1, Lcom/reandroid/app/AndroidManifest;->ID_roundIcon:I

    const v1, 0x101001e

    invoke-static {v1}, Lcom/reandroid/utils/ObjectsUtil;->of(I)I

    move-result v1

    sput v1, Lcom/reandroid/app/AndroidManifest;->ID_screenOrientation:I

    const v1, 0x101064f

    invoke-static {v1}, Lcom/reandroid/utils/ObjectsUtil;->of(I)I

    move-result v1

    sput v1, Lcom/reandroid/app/AndroidManifest;->ID_splitTypes:I

    const v1, 0x1010202

    invoke-static {v1}, Lcom/reandroid/utils/ObjectsUtil;->of(I)I

    move-result v1

    sput v1, Lcom/reandroid/app/AndroidManifest;->ID_targetActivity:I

    const v1, 0x1010270

    invoke-static {v1}, Lcom/reandroid/utils/ObjectsUtil;->of(I)I

    move-result v1

    sput v1, Lcom/reandroid/app/AndroidManifest;->ID_targetSdkVersion:I

    const/high16 v1, 0x1010000

    invoke-static {v1}, Lcom/reandroid/utils/ObjectsUtil;->of(I)I

    move-result v1

    sput v1, Lcom/reandroid/app/AndroidManifest;->ID_theme:I

    const v1, 0x1010024

    invoke-static {v1}, Lcom/reandroid/utils/ObjectsUtil;->of(I)I

    move-result v1

    sput v1, Lcom/reandroid/app/AndroidManifest;->ID_value:I

    const v1, 0x101021b

    invoke-static {v1}, Lcom/reandroid/utils/ObjectsUtil;->of(I)I

    move-result v1

    sput v1, Lcom/reandroid/app/AndroidManifest;->ID_versionCode:I

    const v1, 0x101021c

    invoke-static {v1}, Lcom/reandroid/utils/ObjectsUtil;->of(I)I

    move-result v1

    sput v1, Lcom/reandroid/app/AndroidManifest;->ID_versionName:I

    const-string v1, "authorities"

    invoke-static {v1}, Lcom/reandroid/utils/ObjectsUtil;->of(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    sput-object v1, Lcom/reandroid/app/AndroidManifest;->NAME_authorities:Ljava/lang/String;

    const-string v1, "compileSdkVersionCodename"

    invoke-static {v1}, Lcom/reandroid/utils/ObjectsUtil;->of(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    sput-object v1, Lcom/reandroid/app/AndroidManifest;->NAME_compileSdkVersionCodename:Ljava/lang/String;

    const-string v1, "compileSdkVersion"

    invoke-static {v1}, Lcom/reandroid/utils/ObjectsUtil;->of(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    sput-object v1, Lcom/reandroid/app/AndroidManifest;->NAME_compileSdkVersion:Ljava/lang/String;

    const-string v1, "configChanges"

    invoke-static {v1}, Lcom/reandroid/utils/ObjectsUtil;->of(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    sput-object v1, Lcom/reandroid/app/AndroidManifest;->NAME_configChanges:Ljava/lang/String;

    const-string v1, "coreApp"

    invoke-static {v1}, Lcom/reandroid/utils/ObjectsUtil;->of(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    sput-object v1, Lcom/reandroid/app/AndroidManifest;->NAME_coreApp:Ljava/lang/String;

    const-string v1, "debuggable"

    invoke-static {v1}, Lcom/reandroid/utils/ObjectsUtil;->of(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    sput-object v1, Lcom/reandroid/app/AndroidManifest;->NAME_debuggable:Ljava/lang/String;

    const-string v1, "exported"

    invoke-static {v1}, Lcom/reandroid/utils/ObjectsUtil;->of(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    sput-object v1, Lcom/reandroid/app/AndroidManifest;->NAME_exported:Ljava/lang/String;

    const-string v1, "extractNativeLibs"

    invoke-static {v1}, Lcom/reandroid/utils/ObjectsUtil;->of(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    sput-object v1, Lcom/reandroid/app/AndroidManifest;->NAME_extractNativeLibs:Ljava/lang/String;

    const-string v1, "host"

    invoke-static {v1}, Lcom/reandroid/utils/ObjectsUtil;->of(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    sput-object v1, Lcom/reandroid/app/AndroidManifest;->NAME_host:Ljava/lang/String;

    const-string v1, "icon"

    invoke-static {v1}, Lcom/reandroid/utils/ObjectsUtil;->of(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    sput-object v1, Lcom/reandroid/app/AndroidManifest;->NAME_icon:Ljava/lang/String;

    const-string v1, "id"

    invoke-static {v1}, Lcom/reandroid/utils/ObjectsUtil;->of(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    sput-object v1, Lcom/reandroid/app/AndroidManifest;->NAME_id:Ljava/lang/String;

    const-string v1, "installLocation"

    invoke-static {v1}, Lcom/reandroid/utils/ObjectsUtil;->of(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    sput-object v1, Lcom/reandroid/app/AndroidManifest;->NAME_installLocation:Ljava/lang/String;

    const-string v1, "isFeatureSplit"

    invoke-static {v1}, Lcom/reandroid/utils/ObjectsUtil;->of(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    sput-object v1, Lcom/reandroid/app/AndroidManifest;->NAME_isFeatureSplit:Ljava/lang/String;

    const-string v1, "isolatedSplits"

    invoke-static {v1}, Lcom/reandroid/utils/ObjectsUtil;->of(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    sput-object v1, Lcom/reandroid/app/AndroidManifest;->NAME_isolatedSplits:Ljava/lang/String;

    const-string v1, "isSplitRequired"

    invoke-static {v1}, Lcom/reandroid/utils/ObjectsUtil;->of(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    sput-object v1, Lcom/reandroid/app/AndroidManifest;->NAME_isSplitRequired:Ljava/lang/String;

    const-string v1, "label"

    invoke-static {v1}, Lcom/reandroid/utils/ObjectsUtil;->of(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    sput-object v1, Lcom/reandroid/app/AndroidManifest;->NAME_label:Ljava/lang/String;

    const-string v1, "maxSdkVersion"

    invoke-static {v1}, Lcom/reandroid/utils/ObjectsUtil;->of(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    sput-object v1, Lcom/reandroid/app/AndroidManifest;->NAME_maxSdkVersion:Ljava/lang/String;

    const-string v1, "minSdkVersion"

    invoke-static {v1}, Lcom/reandroid/utils/ObjectsUtil;->of(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    sput-object v1, Lcom/reandroid/app/AndroidManifest;->NAME_minSdkVersion:Ljava/lang/String;

    const-string v1, "name"

    invoke-static {v1}, Lcom/reandroid/utils/ObjectsUtil;->of(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    sput-object v1, Lcom/reandroid/app/AndroidManifest;->NAME_name:Ljava/lang/String;

    const-string v1, "package"

    invoke-static {v1}, Lcom/reandroid/utils/ObjectsUtil;->of(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    sput-object v2, Lcom/reandroid/app/AndroidManifest;->NAME_PACKAGE:Ljava/lang/String;

    const-string v2, "platformBuildVersionCode"

    invoke-static {v2}, Lcom/reandroid/utils/ObjectsUtil;->of(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    sput-object v2, Lcom/reandroid/app/AndroidManifest;->NAME_platformBuildVersionCode:Ljava/lang/String;

    const-string v2, "platformBuildVersionName"

    invoke-static {v2}, Lcom/reandroid/utils/ObjectsUtil;->of(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    sput-object v2, Lcom/reandroid/app/AndroidManifest;->NAME_platformBuildVersionName:Ljava/lang/String;

    const-string v2, "requiredSplitTypes"

    invoke-static {v2}, Lcom/reandroid/utils/ObjectsUtil;->of(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    sput-object v2, Lcom/reandroid/app/AndroidManifest;->NAME_requiredSplitTypes:Ljava/lang/String;

    const-string v2, "resource"

    invoke-static {v2}, Lcom/reandroid/utils/ObjectsUtil;->of(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    sput-object v2, Lcom/reandroid/app/AndroidManifest;->NAME_resource:Ljava/lang/String;

    const-string v2, "roundIcon"

    invoke-static {v2}, Lcom/reandroid/utils/ObjectsUtil;->of(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    sput-object v2, Lcom/reandroid/app/AndroidManifest;->NAME_roundIcon:Ljava/lang/String;

    const-string v2, "screenOrientation"

    invoke-static {v2}, Lcom/reandroid/utils/ObjectsUtil;->of(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    sput-object v2, Lcom/reandroid/app/AndroidManifest;->NAME_screenOrientation:Ljava/lang/String;

    const-string v2, "split"

    invoke-static {v2}, Lcom/reandroid/utils/ObjectsUtil;->of(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    sput-object v2, Lcom/reandroid/app/AndroidManifest;->NAME_split:Ljava/lang/String;

    const-string v2, "splitTypes"

    invoke-static {v2}, Lcom/reandroid/utils/ObjectsUtil;->of(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    sput-object v2, Lcom/reandroid/app/AndroidManifest;->NAME_splitTypes:Ljava/lang/String;

    const-string v2, "targetActivity"

    invoke-static {v2}, Lcom/reandroid/utils/ObjectsUtil;->of(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    sput-object v2, Lcom/reandroid/app/AndroidManifest;->NAME_targetActivity:Ljava/lang/String;

    const-string v2, "targetSdkVersion"

    invoke-static {v2}, Lcom/reandroid/utils/ObjectsUtil;->of(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    sput-object v2, Lcom/reandroid/app/AndroidManifest;->NAME_targetSdkVersion:Ljava/lang/String;

    const-string v2, "theme"

    invoke-static {v2}, Lcom/reandroid/utils/ObjectsUtil;->of(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    sput-object v2, Lcom/reandroid/app/AndroidManifest;->NAME_theme:Ljava/lang/String;

    const-string v2, "value"

    invoke-static {v2}, Lcom/reandroid/utils/ObjectsUtil;->of(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    sput-object v2, Lcom/reandroid/app/AndroidManifest;->NAME_value:Ljava/lang/String;

    const-string v2, "versionCode"

    invoke-static {v2}, Lcom/reandroid/utils/ObjectsUtil;->of(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    sput-object v2, Lcom/reandroid/app/AndroidManifest;->NAME_versionCode:Ljava/lang/String;

    const-string v2, "versionName"

    invoke-static {v2}, Lcom/reandroid/utils/ObjectsUtil;->of(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    sput-object v2, Lcom/reandroid/app/AndroidManifest;->NAME_versionName:Ljava/lang/String;

    const-string v2, "action"

    invoke-static {v2}, Lcom/reandroid/utils/ObjectsUtil;->of(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    sput-object v2, Lcom/reandroid/app/AndroidManifest;->TAG_action:Ljava/lang/String;

    const-string v2, "activity-alias"

    invoke-static {v2}, Lcom/reandroid/utils/ObjectsUtil;->of(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    sput-object v2, Lcom/reandroid/app/AndroidManifest;->TAG_activity_alias:Ljava/lang/String;

    const-string v2, "activity"

    invoke-static {v2}, Lcom/reandroid/utils/ObjectsUtil;->of(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    sput-object v2, Lcom/reandroid/app/AndroidManifest;->TAG_activity:Ljava/lang/String;

    const-string v2, "application"

    invoke-static {v2}, Lcom/reandroid/utils/ObjectsUtil;->of(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    sput-object v2, Lcom/reandroid/app/AndroidManifest;->TAG_application:Ljava/lang/String;

    const-string v3, "category"

    invoke-static {v3}, Lcom/reandroid/utils/ObjectsUtil;->of(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    sput-object v3, Lcom/reandroid/app/AndroidManifest;->TAG_category:Ljava/lang/String;

    const-string v3, "data"

    invoke-static {v3}, Lcom/reandroid/utils/ObjectsUtil;->of(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    sput-object v3, Lcom/reandroid/app/AndroidManifest;->TAG_data:Ljava/lang/String;

    const-string v3, "intent-filter"

    invoke-static {v3}, Lcom/reandroid/utils/ObjectsUtil;->of(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    sput-object v3, Lcom/reandroid/app/AndroidManifest;->TAG_intent_filter:Ljava/lang/String;

    const-string v3, "manifest"

    invoke-static {v3}, Lcom/reandroid/utils/ObjectsUtil;->of(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    sput-object v3, Lcom/reandroid/app/AndroidManifest;->TAG_manifest:Ljava/lang/String;

    const-string v4, "meta-data"

    invoke-static {v4}, Lcom/reandroid/utils/ObjectsUtil;->of(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    sput-object v4, Lcom/reandroid/app/AndroidManifest;->TAG_meta_data:Ljava/lang/String;

    invoke-static {v1}, Lcom/reandroid/utils/ObjectsUtil;->of(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    sput-object v1, Lcom/reandroid/app/AndroidManifest;->TAG_package:Ljava/lang/String;

    const-string v1, "permission"

    invoke-static {v1}, Lcom/reandroid/utils/ObjectsUtil;->of(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    sput-object v1, Lcom/reandroid/app/AndroidManifest;->TAG_permission:Ljava/lang/String;

    const-string v1, "provider"

    invoke-static {v1}, Lcom/reandroid/utils/ObjectsUtil;->of(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    sput-object v1, Lcom/reandroid/app/AndroidManifest;->TAG_provider:Ljava/lang/String;

    const-string v1, "queries"

    invoke-static {v1}, Lcom/reandroid/utils/ObjectsUtil;->of(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    sput-object v1, Lcom/reandroid/app/AndroidManifest;->TAG_queries:Ljava/lang/String;

    const-string v1, "receiver"

    invoke-static {v1}, Lcom/reandroid/utils/ObjectsUtil;->of(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    sput-object v1, Lcom/reandroid/app/AndroidManifest;->TAG_receiver:Ljava/lang/String;

    const-string v1, "service"

    invoke-static {v1}, Lcom/reandroid/utils/ObjectsUtil;->of(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    sput-object v1, Lcom/reandroid/app/AndroidManifest;->TAG_service:Ljava/lang/String;

    const-string v1, "uses-feature"

    invoke-static {v1}, Lcom/reandroid/utils/ObjectsUtil;->of(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    sput-object v1, Lcom/reandroid/app/AndroidManifest;->TAG_uses_feature:Ljava/lang/String;

    const-string v1, "uses-library"

    invoke-static {v1}, Lcom/reandroid/utils/ObjectsUtil;->of(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    sput-object v1, Lcom/reandroid/app/AndroidManifest;->TAG_uses_library:Ljava/lang/String;

    const-string v1, "uses-permission"

    invoke-static {v1}, Lcom/reandroid/utils/ObjectsUtil;->of(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    sput-object v1, Lcom/reandroid/app/AndroidManifest;->TAG_uses_permission:Ljava/lang/String;

    const-string v1, "uses-sdk"

    invoke-static {v1}, Lcom/reandroid/utils/ObjectsUtil;->of(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    sput-object v1, Lcom/reandroid/app/AndroidManifest;->TAG_uses_sdk:Ljava/lang/String;

    const-string v1, "uses-split"

    invoke-static {v1}, Lcom/reandroid/utils/ObjectsUtil;->of(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    sput-object v1, Lcom/reandroid/app/AndroidManifest;->TAG_uses_split:Ljava/lang/String;

    const-string v1, "android.intent.action.MAIN"

    invoke-static {v1}, Lcom/reandroid/utils/ObjectsUtil;->of(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    sput-object v1, Lcom/reandroid/app/AndroidManifest;->VALUE_android_intent_action_MAIN:Ljava/lang/String;

    const-string v1, "com.android.dynamic.apk.fused.modules"

    invoke-static {v1}, Lcom/reandroid/utils/ObjectsUtil;->of(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    sput-object v1, Lcom/reandroid/app/AndroidManifest;->VALUE_com_android_dynamic_apk_fused_modules:Ljava/lang/String;

    const-string v1, "AndroidManifest.xml"

    invoke-static {v1}, Lcom/reandroid/utils/ObjectsUtil;->of(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    sput-object v1, Lcom/reandroid/app/AndroidManifest;->FILE_NAME:Ljava/lang/String;

    const-string v1, "AndroidManifest.xml.bin"

    invoke-static {v1}, Lcom/reandroid/utils/ObjectsUtil;->of(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    sput-object v1, Lcom/reandroid/app/AndroidManifest;->FILE_NAME_BIN:Ljava/lang/String;

    const-string v1, "AndroidManifest.xml.json"

    invoke-static {v1}, Lcom/reandroid/utils/ObjectsUtil;->of(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    sput-object v1, Lcom/reandroid/app/AndroidManifest;->FILE_NAME_JSON:Ljava/lang/String;

    invoke-static {v3}, Lcom/reandroid/xml/XMLPath;->newElement(Ljava/lang/String;)Lcom/reandroid/xml/XMLPath;

    move-result-object v1

    sput-object v1, Lcom/reandroid/app/AndroidManifest;->PATH_MANIFEST:Lcom/reandroid/xml/XMLPath;

    invoke-virtual {v1, v2}, Lcom/reandroid/xml/XMLPath;->element(Ljava/lang/String;)Lcom/reandroid/xml/XMLPath;

    move-result-object v1

    sput-object v1, Lcom/reandroid/app/AndroidManifest;->PATH_APPLICATION:Lcom/reandroid/xml/XMLPath;

    invoke-virtual {v1, v4}, Lcom/reandroid/xml/XMLPath;->element(Ljava/lang/String;)Lcom/reandroid/xml/XMLPath;

    move-result-object v2

    sput-object v2, Lcom/reandroid/app/AndroidManifest;->PATH_APPLICATION_META_DATA:Lcom/reandroid/xml/XMLPath;

    invoke-virtual {v1, v4}, Lcom/reandroid/xml/XMLPath;->element(Ljava/lang/String;)Lcom/reandroid/xml/XMLPath;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/reandroid/xml/XMLPath;->attribute(I)Lcom/reandroid/xml/XMLPath;

    move-result-object v0

    sput-object v0, Lcom/reandroid/app/AndroidManifest;->PATH_APPLICATION_META_DATA_NAME:Lcom/reandroid/xml/XMLPath;

    const-string v0, "x"

    invoke-static {v0}, Lcom/reandroid/utils/ObjectsUtil;->of(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/reandroid/app/AndroidManifest;->EMPTY_MANIFEST_TAG:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public abstract getApplicationClassName()Ljava/lang/String;
.end method

.method public getCompileSdk()Lcom/reandroid/app/AndroidApiLevel;
    .locals 0

    invoke-interface {p0}, Lcom/reandroid/app/AndroidManifest;->getCompileSdkVersion()Ljava/lang/Integer;

    move-result-object p0

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    invoke-static {p0}, Lcom/reandroid/app/AndroidApiLevel;->forApi(I)Lcom/reandroid/app/AndroidApiLevel;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public abstract getCompileSdkVersion()Ljava/lang/Integer;
.end method

.method public abstract getCompileSdkVersionCodename()Ljava/lang/String;
.end method

.method public abstract getMainActivityClassName()Ljava/lang/String;
.end method

.method public abstract getMinSdkVersion()Ljava/lang/Integer;
.end method

.method public abstract getPackageName()Ljava/lang/String;
.end method

.method public getPlatformBuild()Lcom/reandroid/app/AndroidApiLevel;
    .locals 0

    invoke-interface {p0}, Lcom/reandroid/app/AndroidManifest;->getPlatformBuildVersionCode()Ljava/lang/Integer;

    move-result-object p0

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    invoke-static {p0}, Lcom/reandroid/app/AndroidApiLevel;->forApi(I)Lcom/reandroid/app/AndroidApiLevel;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public abstract getPlatformBuildVersionCode()Ljava/lang/Integer;
.end method

.method public abstract getPlatformBuildVersionName()Ljava/lang/Object;
.end method

.method public abstract getTargetSdkVersion()Ljava/lang/Integer;
.end method

.method public abstract getVersionCode()Ljava/lang/Integer;
.end method

.method public abstract getVersionName()Ljava/lang/String;
.end method

.method public abstract setApplicationClassName(Ljava/lang/String;)V
.end method

.method public setCompileSdk(Lcom/reandroid/app/AndroidApiLevel;)V
    .locals 1

    invoke-virtual {p1}, Lcom/reandroid/app/AndroidApiLevel;->getApi()I

    move-result v0

    invoke-interface {p0, v0}, Lcom/reandroid/app/AndroidManifest;->setCompileSdkVersion(I)V

    invoke-virtual {p1}, Lcom/reandroid/app/AndroidApiLevel;->getVersion()Ljava/lang/String;

    move-result-object p1

    invoke-interface {p0, p1}, Lcom/reandroid/app/AndroidManifest;->setCompileSdkVersionCodename(Ljava/lang/String;)V

    return-void
.end method

.method public abstract setCompileSdkVersion(I)V
.end method

.method public abstract setCompileSdkVersionCodename(Ljava/lang/String;)V
.end method

.method public abstract setMainActivityClassName(Ljava/lang/String;)V
.end method

.method public abstract setMinSdkVersion(I)V
.end method

.method public abstract setPackageName(Ljava/lang/String;)V
.end method

.method public setPlatformBuild(Lcom/reandroid/app/AndroidApiLevel;)V
    .locals 1

    invoke-virtual {p1}, Lcom/reandroid/app/AndroidApiLevel;->getApi()I

    move-result v0

    invoke-interface {p0, v0}, Lcom/reandroid/app/AndroidManifest;->setPlatformBuildVersionCode(I)V

    invoke-virtual {p1}, Lcom/reandroid/app/AndroidApiLevel;->getVersion()Ljava/lang/String;

    move-result-object p1

    invoke-interface {p0, p1}, Lcom/reandroid/app/AndroidManifest;->setPlatformBuildVersionName(Ljava/lang/Object;)V

    return-void
.end method

.method public abstract setPlatformBuildVersionCode(I)V
.end method

.method public abstract setPlatformBuildVersionName(Ljava/lang/Object;)V
.end method

.method public abstract setTargetSdkVersion(I)V
.end method

.method public abstract setVersionCode(I)V
.end method

.method public abstract setVersionName(Ljava/lang/String;)V
.end method
