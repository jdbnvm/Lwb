package com.reandroid.app;

import android.R;
import androidx.core.app.NotificationCompat;
import com.android.apksig.apk.ApkUtils;
import com.reandroid.arsc.value.ResTableEntry;
import com.reandroid.utils.ObjectsUtil;
import com.reandroid.xml.XMLPath;

/* loaded from: classes2.dex */
public interface AndroidManifest {
    public static final String EMPTY_MANIFEST_TAG;
    public static final String FILE_NAME;
    public static final String FILE_NAME_BIN;
    public static final String FILE_NAME_JSON;
    public static final int ID_name;
    public static final int ID_requiredSplitTypes;
    public static final int ID_resource;
    public static final int ID_roundIcon;
    public static final int ID_screenOrientation;
    public static final int ID_splitTypes;
    public static final int ID_targetActivity;
    public static final int ID_targetSdkVersion;
    public static final int ID_theme;
    public static final int ID_value;
    public static final int ID_versionCode;
    public static final int ID_versionName;
    public static final String NAME_PACKAGE;
    public static final String NAME_authorities;
    public static final String NAME_compileSdkVersion;
    public static final String NAME_compileSdkVersionCodename;
    public static final String NAME_configChanges;
    public static final String NAME_coreApp;
    public static final String NAME_debuggable;
    public static final String NAME_exported;
    public static final String NAME_extractNativeLibs;
    public static final String NAME_host;
    public static final String NAME_icon;
    public static final String NAME_id;
    public static final String NAME_installLocation;
    public static final String NAME_isFeatureSplit;
    public static final String NAME_isSplitRequired;
    public static final String NAME_isolatedSplits;
    public static final String NAME_label;
    public static final String NAME_maxSdkVersion;
    public static final String NAME_minSdkVersion;
    public static final String NAME_name;
    public static final String NAME_platformBuildVersionCode;
    public static final String NAME_platformBuildVersionName;
    public static final String NAME_requiredSplitTypes;
    public static final String NAME_resource;
    public static final String NAME_roundIcon;
    public static final String NAME_screenOrientation;
    public static final String NAME_split;
    public static final String NAME_splitTypes;
    public static final String NAME_targetActivity;
    public static final String NAME_targetSdkVersion;
    public static final String NAME_theme;
    public static final String NAME_value;
    public static final String NAME_versionCode;
    public static final String NAME_versionName;
    public static final XMLPath PATH_APPLICATION;
    public static final XMLPath PATH_APPLICATION_META_DATA;
    public static final XMLPath PATH_APPLICATION_META_DATA_NAME;
    public static final XMLPath PATH_MANIFEST;
    public static final String TAG_action;
    public static final String TAG_activity;
    public static final String TAG_activity_alias;
    public static final String TAG_application;
    public static final String TAG_category;
    public static final String TAG_data;
    public static final String TAG_intent_filter;
    public static final String TAG_manifest;
    public static final String TAG_meta_data;
    public static final String TAG_package;
    public static final String TAG_permission;
    public static final String TAG_provider;
    public static final String TAG_queries;
    public static final String TAG_receiver;
    public static final String TAG_service;
    public static final String TAG_uses_feature;
    public static final String TAG_uses_library;
    public static final String TAG_uses_permission;
    public static final String TAG_uses_sdk;
    public static final String TAG_uses_split;
    public static final String VALUE_android_intent_action_MAIN;
    public static final String VALUE_com_android_dynamic_apk_fused_modules;
    public static final int ID_authorities = ObjectsUtil.m171of(R.attr.authorities);
    public static final int ID_compileSdkVersionCodename = ObjectsUtil.m171of(R.attr.compileSdkVersionCodename);
    public static final int ID_compileSdkVersion = ObjectsUtil.m171of(R.attr.compileSdkVersion);
    public static final int ID_configChanges = ObjectsUtil.m171of(R.attr.configChanges);
    public static final int ID_debuggable = ObjectsUtil.m171of(R.attr.debuggable);
    public static final int ID_exported = ObjectsUtil.m171of(R.attr.exported);
    public static final int ID_extractNativeLibs = ObjectsUtil.m171of(R.attr.extractNativeLibs);
    public static final int ID_host = ObjectsUtil.m171of(R.attr.host);
    public static final int ID_icon = ObjectsUtil.m171of(R.attr.icon);
    public static final int ID_id = ObjectsUtil.m171of(R.attr.id);
    public static final int ID_isFeatureSplit = ObjectsUtil.m171of(R.attr.isFeatureSplit);
    public static final int ID_isolatedSplits = ObjectsUtil.m171of(R.attr.isolatedSplits);
    public static final int ID_isSplitRequired = ObjectsUtil.m171of(R.attr.isSplitRequired);
    public static final int ID_label = ObjectsUtil.m171of(R.attr.label);
    public static final int ID_maxSdkVersion = ObjectsUtil.m171of(R.attr.maxSdkVersion);
    public static final int ID_minSdkVersion = ObjectsUtil.m171of(R.attr.minSdkVersion);

    String getApplicationClassName();

    Integer getCompileSdkVersion();

    String getCompileSdkVersionCodename();

    String getMainActivityClassName();

    Integer getMinSdkVersion();

    String getPackageName();

    Integer getPlatformBuildVersionCode();

    Object getPlatformBuildVersionName();

    Integer getTargetSdkVersion();

    Integer getVersionCode();

    String getVersionName();

    void setApplicationClassName(String str);

    void setCompileSdkVersion(int i);

    void setCompileSdkVersionCodename(String str);

    void setMainActivityClassName(String str);

    void setMinSdkVersion(int i);

    void setPackageName(String str);

    void setPlatformBuildVersionCode(int i);

    void setPlatformBuildVersionName(Object obj);

    void setTargetSdkVersion(int i);

    void setVersionCode(int i);

    void setVersionName(String str);

    default AndroidApiLevel getPlatformBuild() {
        Integer platformBuildVersionCode = getPlatformBuildVersionCode();
        if (platformBuildVersionCode != null) {
            return AndroidApiLevel.forApi(platformBuildVersionCode.intValue());
        }
        return null;
    }

    default void setPlatformBuild(AndroidApiLevel androidApiLevel) {
        setPlatformBuildVersionCode(androidApiLevel.getApi());
        setPlatformBuildVersionName(androidApiLevel.getVersion());
    }

    default AndroidApiLevel getCompileSdk() {
        Integer compileSdkVersion = getCompileSdkVersion();
        if (compileSdkVersion != null) {
            return AndroidApiLevel.forApi(compileSdkVersion.intValue());
        }
        return null;
    }

    default void setCompileSdk(AndroidApiLevel androidApiLevel) {
        setCompileSdkVersion(androidApiLevel.getApi());
        setCompileSdkVersionCodename(androidApiLevel.getVersion());
    }

    static {
        int m171of = ObjectsUtil.m171of(R.attr.name);
        ID_name = m171of;
        ID_requiredSplitTypes = ObjectsUtil.m171of(R.attr.requiredSplitTypes);
        ID_resource = ObjectsUtil.m171of(R.attr.resource);
        ID_roundIcon = ObjectsUtil.m171of(R.attr.roundIcon);
        ID_screenOrientation = ObjectsUtil.m171of(R.attr.screenOrientation);
        ID_splitTypes = ObjectsUtil.m171of(R.attr.splitTypes);
        ID_targetActivity = ObjectsUtil.m171of(R.attr.targetActivity);
        ID_targetSdkVersion = ObjectsUtil.m171of(R.attr.targetSdkVersion);
        ID_theme = ObjectsUtil.m171of(R.attr.theme);
        ID_value = ObjectsUtil.m171of(R.attr.value);
        ID_versionCode = ObjectsUtil.m171of(R.attr.versionCode);
        ID_versionName = ObjectsUtil.m171of(R.attr.versionName);
        NAME_authorities = ObjectsUtil.m174of("authorities");
        NAME_compileSdkVersionCodename = ObjectsUtil.m174of("compileSdkVersionCodename");
        NAME_compileSdkVersion = ObjectsUtil.m174of("compileSdkVersion");
        NAME_configChanges = ObjectsUtil.m174of("configChanges");
        NAME_coreApp = ObjectsUtil.m174of("coreApp");
        NAME_debuggable = ObjectsUtil.m174of("debuggable");
        NAME_exported = ObjectsUtil.m174of("exported");
        NAME_extractNativeLibs = ObjectsUtil.m174of("extractNativeLibs");
        NAME_host = ObjectsUtil.m174of("host");
        NAME_icon = ObjectsUtil.m174of("icon");
        NAME_id = ObjectsUtil.m174of("id");
        NAME_installLocation = ObjectsUtil.m174of("installLocation");
        NAME_isFeatureSplit = ObjectsUtil.m174of("isFeatureSplit");
        NAME_isolatedSplits = ObjectsUtil.m174of("isolatedSplits");
        NAME_isSplitRequired = ObjectsUtil.m174of("isSplitRequired");
        NAME_label = ObjectsUtil.m174of("label");
        NAME_maxSdkVersion = ObjectsUtil.m174of("maxSdkVersion");
        NAME_minSdkVersion = ObjectsUtil.m174of("minSdkVersion");
        NAME_name = ObjectsUtil.m174of("name");
        NAME_PACKAGE = ObjectsUtil.m174of("package");
        NAME_platformBuildVersionCode = ObjectsUtil.m174of("platformBuildVersionCode");
        NAME_platformBuildVersionName = ObjectsUtil.m174of("platformBuildVersionName");
        NAME_requiredSplitTypes = ObjectsUtil.m174of("requiredSplitTypes");
        NAME_resource = ObjectsUtil.m174of("resource");
        NAME_roundIcon = ObjectsUtil.m174of("roundIcon");
        NAME_screenOrientation = ObjectsUtil.m174of("screenOrientation");
        NAME_split = ObjectsUtil.m174of("split");
        NAME_splitTypes = ObjectsUtil.m174of("splitTypes");
        NAME_targetActivity = ObjectsUtil.m174of("targetActivity");
        NAME_targetSdkVersion = ObjectsUtil.m174of("targetSdkVersion");
        NAME_theme = ObjectsUtil.m174of("theme");
        NAME_value = ObjectsUtil.m174of(ResTableEntry.NAME_value);
        NAME_versionCode = ObjectsUtil.m174of("versionCode");
        NAME_versionName = ObjectsUtil.m174of("versionName");
        TAG_action = ObjectsUtil.m174of("action");
        TAG_activity_alias = ObjectsUtil.m174of("activity-alias");
        TAG_activity = ObjectsUtil.m174of("activity");
        String m174of = ObjectsUtil.m174of("application");
        TAG_application = m174of;
        TAG_category = ObjectsUtil.m174of("category");
        TAG_data = ObjectsUtil.m174of("data");
        TAG_intent_filter = ObjectsUtil.m174of("intent-filter");
        String m174of2 = ObjectsUtil.m174of("manifest");
        TAG_manifest = m174of2;
        String m174of3 = ObjectsUtil.m174of("meta-data");
        TAG_meta_data = m174of3;
        TAG_package = ObjectsUtil.m174of("package");
        TAG_permission = ObjectsUtil.m174of("permission");
        TAG_provider = ObjectsUtil.m174of("provider");
        TAG_queries = ObjectsUtil.m174of("queries");
        TAG_receiver = ObjectsUtil.m174of("receiver");
        TAG_service = ObjectsUtil.m174of(NotificationCompat.CATEGORY_SERVICE);
        TAG_uses_feature = ObjectsUtil.m174of("uses-feature");
        TAG_uses_library = ObjectsUtil.m174of("uses-library");
        TAG_uses_permission = ObjectsUtil.m174of("uses-permission");
        TAG_uses_sdk = ObjectsUtil.m174of("uses-sdk");
        TAG_uses_split = ObjectsUtil.m174of("uses-split");
        VALUE_android_intent_action_MAIN = ObjectsUtil.m174of("android.intent.action.MAIN");
        VALUE_com_android_dynamic_apk_fused_modules = ObjectsUtil.m174of("com.android.dynamic.apk.fused.modules");
        FILE_NAME = ObjectsUtil.m174of(ApkUtils.ANDROID_MANIFEST_ZIP_ENTRY_NAME);
        FILE_NAME_BIN = ObjectsUtil.m174of("AndroidManifest.xml.bin");
        FILE_NAME_JSON = ObjectsUtil.m174of("AndroidManifest.xml.json");
        XMLPath newElement = XMLPath.newElement(m174of2);
        PATH_MANIFEST = newElement;
        XMLPath element = newElement.element(m174of);
        PATH_APPLICATION = element;
        PATH_APPLICATION_META_DATA = element.element(m174of3);
        PATH_APPLICATION_META_DATA_NAME = element.element(m174of3).attribute(m171of);
        EMPTY_MANIFEST_TAG = ObjectsUtil.m174of("x");
    }
}
