package com.reandroid.arsc.chunk.xml;

import com.reandroid.app.AndroidManifest;
import com.reandroid.arsc.ApkFile;
import com.reandroid.arsc.chunk.PackageBlock;
import com.reandroid.arsc.chunk.TableBlock;
import com.reandroid.arsc.model.ResourceEntry;
import com.reandroid.arsc.p011io.BlockReader;
import com.reandroid.arsc.value.ValueType;
import com.reandroid.utils.ObjectsUtil;
import com.reandroid.utils.StringsUtil;
import com.reandroid.utils.collection.ArrayCollection;
import com.reandroid.utils.collection.CollectionUtil;
import com.reandroid.utils.collection.ComputeIterator;
import com.reandroid.xml.XMLPath;
import java.io.File;
import java.io.IOException;
import java.io.InputStream;
import java.util.Iterator;
import java.util.List;
import java.util.function.Function;
import java.util.function.Predicate;

/* loaded from: classes2.dex */
public class AndroidManifestBlock extends ResXmlDocument implements AndroidManifest {
    public static final Predicate<ResXmlElement> PREDICATE_FUSED_MODULES = new Predicate() { // from class: com.reandroid.arsc.chunk.xml.AndroidManifestBlock$$ExternalSyntheticLambda1
        @Override // java.util.function.Predicate
        public final boolean test(Object obj) {
            return AndroidManifestBlock.lambda$static$1((ResXmlElement) obj);
        }
    };
    private int mGuessedPackageId;

    public AndroidManifestBlock() {
        super.getStringPool().setUtf8(false);
    }

    public ResXmlElement getOrCreateNamedElement(XMLPath xMLPath, String str) {
        ResXmlElement namedElement = getNamedElement(xMLPath, str);
        if (namedElement != null) {
            return namedElement;
        }
        ResXmlElement newChildElement = newChildElement(xMLPath);
        newChildElement.getOrCreateAndroidAttribute(NAME_name, ID_name).setValueAsString(str);
        ensureAboveApplication(newChildElement);
        return newChildElement;
    }

    private void ensureAboveApplication(ResXmlElement resXmlElement) {
        String name = resXmlElement.getName();
        ResXmlElement parentElement = resXmlElement.getParentElement();
        if (parentElement == null || resXmlElement.equalsName(TAG_application) || !parentElement.equalsName(TAG_manifest)) {
            return;
        }
        int lastIndexOf = parentElement.lastIndexOf(name);
        if (lastIndexOf < 0) {
            lastIndexOf = parentElement.lastIndexOf(TAG_application);
        } else if (lastIndexOf == resXmlElement.getIndex()) {
            return;
        }
        if (lastIndexOf >= 0) {
            parentElement.moveTo(resXmlElement, lastIndexOf);
        }
    }

    public ResXmlElement getNamedElement(XMLPath xMLPath, String str) {
        ResXmlAttribute resXmlAttribute = (ResXmlAttribute) xMLPath.attribute(ID_name).value(str).alternateValue(str.startsWith(".") ? fullClassName(str) : relativeClassName(str)).findFirst(this);
        if (resXmlAttribute != null) {
            return resXmlAttribute.getParentElement();
        }
        return null;
    }

    public ApkFile.ApkType guessApkType() {
        if (isSplit()) {
            return ApkFile.ApkType.SPLIT;
        }
        Boolean isCoreApp = isCoreApp();
        if (isCoreApp != null && isCoreApp.booleanValue()) {
            return ApkFile.ApkType.CORE;
        }
        if (getMainActivity() != null) {
            return ApkFile.ApkType.BASE;
        }
        return null;
    }

    public Boolean isCoreApp() {
        ResXmlAttribute searchAttributeByName;
        ResXmlElement manifestElement = getManifestElement();
        if (manifestElement == null || (searchAttributeByName = manifestElement.searchAttributeByName(NAME_coreApp)) == null || searchAttributeByName.getValueType() != ValueType.BOOLEAN) {
            return null;
        }
        return Boolean.valueOf(searchAttributeByName.getValueAsBoolean());
    }

    public boolean isSplit() {
        ResXmlElement manifestElement = getManifestElement();
        return (manifestElement == null || manifestElement.searchAttributeByName(NAME_split) == null) ? false : true;
    }

    public String getSplit() {
        ResXmlAttribute searchAttributeByName;
        ResXmlElement manifestElement = getManifestElement();
        if (manifestElement == null || (searchAttributeByName = manifestElement.searchAttributeByName(NAME_split)) == null) {
            return null;
        }
        return searchAttributeByName.getValueAsString();
    }

    public void setSplit(String str, boolean z) {
        ResXmlAttribute searchAttributeByName;
        ResXmlElement manifestElement = getManifestElement();
        if (manifestElement != null) {
            if (z) {
                searchAttributeByName = manifestElement.getOrCreateAttribute(NAME_split, 0);
            } else {
                searchAttributeByName = manifestElement.searchAttributeByName(NAME_split);
                if (searchAttributeByName == null) {
                    return;
                }
            }
            searchAttributeByName.setValueAsString(str);
        }
    }

    public boolean isFusingInclude() {
        ResXmlAttribute resXmlAttribute = (ResXmlAttribute) PATH_MANIFEST.parse("/module/fusing;include=true").findFirst(this);
        if (resXmlAttribute == null || resXmlAttribute.getValueType() != ValueType.BOOLEAN) {
            return false;
        }
        return resXmlAttribute.getValueAsBoolean();
    }

    public String[] getFusedModuleNames() {
        ResXmlAttribute resXmlAttribute = (ResXmlAttribute) PATH_APPLICATION_META_DATA_NAME.value(VALUE_com_android_dynamic_apk_fused_modules).findFirst(this);
        if (resXmlAttribute == null || resXmlAttribute.getValueType() != ValueType.STRING) {
            return null;
        }
        return StringsUtil.split(resXmlAttribute.getValueAsString(), ',');
    }

    public void addFusedModuleNames(String... strArr) {
        if (strArr == null || strArr.length == 0) {
            return;
        }
        ResXmlAttribute orCreateAndroidAttribute = getOrCreateNamedElement(PATH_APPLICATION_META_DATA, VALUE_com_android_dynamic_apk_fused_modules).getOrCreateAndroidAttribute(NAME_value, ID_value);
        ArrayCollection arrayCollection = new ArrayCollection();
        String valueAsString = orCreateAndroidAttribute.getValueAsString();
        if (valueAsString != null) {
            arrayCollection.addAll(StringsUtil.split(valueAsString, ','));
        }
        for (String str : strArr) {
            if (!StringsUtil.isEmpty(str) && !arrayCollection.contains(str)) {
                arrayCollection.add(str);
            }
        }
        orCreateAndroidAttribute.setValueAsString(StringsUtil.join((Iterable<?>) arrayCollection, (Object) ','));
    }

    public boolean clearFusedModuleNames() {
        return removeElements(PATH_APPLICATION_META_DATA_NAME.attribute(ID_name).value(VALUE_com_android_dynamic_apk_fused_modules));
    }

    public int guessCurrentPackageId() {
        int i = this.mGuessedPackageId;
        if (i != 0) {
            return i;
        }
        int iconResourceId = (getIconResourceId() >> 24) & 255;
        this.mGuessedPackageId = iconResourceId;
        return iconResourceId;
    }

    @Override // com.reandroid.arsc.chunk.xml.ResXmlDocument
    PackageBlock selectPackageBlock(TableBlock tableBlock) {
        ResourceEntry resource = tableBlock.getResource(getIconResourceId());
        if (resource == null) {
            return super.selectPackageBlock(tableBlock);
        }
        PackageBlock packageBlock = resource.getPackageBlock();
        return packageBlock.getTableBlock() != tableBlock ? super.selectPackageBlock(tableBlock) : packageBlock;
    }

    public int getIconResourceId() {
        ResXmlAttribute searchAttributeByResourceId;
        ResXmlElement applicationElement = getApplicationElement();
        if (applicationElement == null || (searchAttributeByResourceId = applicationElement.searchAttributeByResourceId(ID_icon)) == null || searchAttributeByResourceId.getValueType() != ValueType.REFERENCE) {
            return 0;
        }
        return searchAttributeByResourceId.getData();
    }

    public void setIconResourceId(int i) {
        getOrCreateApplicationElement().getOrCreateAndroidAttribute(NAME_icon, ID_icon).setTypeAndData(ValueType.REFERENCE, i);
    }

    public int getRoundIconResourceId() {
        ResXmlAttribute searchAttributeByResourceId;
        ResXmlElement applicationElement = getApplicationElement();
        if (applicationElement == null || (searchAttributeByResourceId = applicationElement.searchAttributeByResourceId(ID_roundIcon)) == null || searchAttributeByResourceId.getValueType() != ValueType.REFERENCE) {
            return 0;
        }
        return searchAttributeByResourceId.getData();
    }

    public void setRoundIconResourceId(int i) {
        getOrCreateApplicationElement().getOrCreateAndroidAttribute(NAME_icon, ID_roundIcon).setTypeAndData(ValueType.REFERENCE, i);
    }

    public Integer getApplicationLabelReference() {
        ResXmlAttribute searchAttributeByResourceId;
        ResXmlElement applicationElement = getApplicationElement();
        if (applicationElement == null || (searchAttributeByResourceId = applicationElement.searchAttributeByResourceId(ID_label)) == null || searchAttributeByResourceId.getValueType() != ValueType.REFERENCE) {
            return null;
        }
        return Integer.valueOf(searchAttributeByResourceId.getData());
    }

    public void setApplicationLabel(int i) {
        getOrCreateApplicationElement().getOrCreateAndroidAttribute(NAME_label, ID_label).setTypeAndData(ValueType.REFERENCE, i);
    }

    public String getApplicationLabelString() {
        ResXmlAttribute searchAttributeByResourceId;
        ResXmlElement applicationElement = getApplicationElement();
        if (applicationElement == null || (searchAttributeByResourceId = applicationElement.searchAttributeByResourceId(ID_label)) == null || searchAttributeByResourceId.getValueType() != ValueType.STRING) {
            return null;
        }
        return searchAttributeByResourceId.getValueAsString();
    }

    public void setApplicationLabel(String str) {
        getOrCreateApplicationElement().getOrCreateAndroidAttribute(NAME_label, ID_label).setValueAsString(str);
    }

    public Boolean isExtractNativeLibs() {
        ResXmlAttribute searchAttributeByResourceId;
        ResXmlElement applicationElement = getApplicationElement();
        if (applicationElement == null || (searchAttributeByResourceId = applicationElement.searchAttributeByResourceId(ID_extractNativeLibs)) == null || searchAttributeByResourceId.getValueType() != ValueType.BOOLEAN) {
            return null;
        }
        return Boolean.valueOf(searchAttributeByResourceId.getValueAsBoolean());
    }

    public void setExtractNativeLibs(Boolean bool) {
        ResXmlElement orCreateApplicationElement;
        if (bool == null) {
            orCreateApplicationElement = getApplicationElement();
        } else {
            orCreateApplicationElement = getOrCreateApplicationElement();
        }
        if (orCreateApplicationElement != null) {
            if (bool == null) {
                orCreateApplicationElement.removeAttributesWithId(ID_extractNativeLibs);
            } else {
                orCreateApplicationElement.getOrCreateAndroidAttribute(NAME_extractNativeLibs, ID_extractNativeLibs).setValueAsBoolean(bool.booleanValue());
            }
        }
    }

    public boolean isDebuggable() {
        ResXmlAttribute searchAttributeByResourceId;
        ResXmlElement applicationElement = getApplicationElement();
        if (applicationElement == null || (searchAttributeByResourceId = applicationElement.searchAttributeByResourceId(ID_debuggable)) == null) {
            return false;
        }
        return searchAttributeByResourceId.getValueAsBoolean();
    }

    public void setDebuggable(boolean z) {
        ResXmlElement applicationElement = getApplicationElement();
        if (applicationElement != null) {
            ResXmlAttribute searchAttributeByResourceId = applicationElement.searchAttributeByResourceId(ID_debuggable);
            if (z) {
                if (searchAttributeByResourceId == null) {
                    searchAttributeByResourceId = applicationElement.createAndroidAttribute(NAME_debuggable, ID_debuggable);
                }
                searchAttributeByResourceId.setValueAsBoolean(true);
            } else if (searchAttributeByResourceId != null) {
                applicationElement.removeAttribute(searchAttributeByResourceId);
            }
        }
    }

    public ResXmlElement getMainActivity() {
        ResXmlElement namedElement = getNamedElement(PATH_APPLICATION.element(TAG_activity).alternate(TAG_activity_alias).element(TAG_intent_filter).element(TAG_action), VALUE_android_intent_action_MAIN);
        if (namedElement != null) {
            return namedElement.getParentElement().getParentElement();
        }
        return null;
    }

    public ResXmlElement getOrCreateMainActivity(String str) {
        ResXmlElement mainActivity = getMainActivity();
        if (mainActivity == null) {
            ResXmlElement newChildElement = newChildElement(PATH_APPLICATION.element(TAG_activity).element(TAG_intent_filter).element(TAG_action));
            newChildElement.getOrCreateAndroidAttribute(NAME_name, ID_name).setValueAsString(VALUE_android_intent_action_MAIN);
            ResXmlElement parentElement = newChildElement.getParentElement();
            parentElement.newElement(TAG_category).getOrCreateAndroidAttribute(NAME_name, ID_name).setValueAsString("android.intent.category.DEFAULT");
            parentElement.newElement(TAG_category).getOrCreateAndroidAttribute(NAME_name, ID_name).setValueAsString("android.intent.category.LAUNCHER");
            mainActivity = parentElement.getParentElement();
            mainActivity.getOrCreateAndroidAttribute(NAME_exported, ID_exported).setValueAsBoolean(true);
        }
        mainActivity.getOrCreateAndroidAttribute(NAME_name, ID_name).setValueAsString(str);
        return mainActivity;
    }

    public ResXmlElement getOrCreateActivity(String str, boolean z) {
        ResXmlElement activity = getActivity(str, z);
        if (activity != null) {
            return activity;
        }
        ResXmlElement newElement = getOrCreateApplicationElement().newElement(z ? TAG_activity_alias : TAG_activity);
        newElement.createAndroidAttribute(AndroidManifest.NAME_name, ID_name).setValueAsString(str);
        return newElement;
    }

    public ResXmlElement getActivity(String str, boolean z) {
        String fullClassName = fullClassName(str);
        Iterator<ResXmlElement> activities = getActivities(z);
        while (activities.hasNext()) {
            ResXmlElement next = activities.next();
            if (ObjectsUtil.equals(fullClassName, fullClassName(getAndroidNameValue(next)))) {
                return next;
            }
        }
        return null;
    }

    @Deprecated
    public List<ResXmlElement> listActivities() {
        ArrayCollection arrayCollection = new ArrayCollection();
        arrayCollection.addAll(getActivities(true));
        return arrayCollection;
    }

    public Iterator<ResXmlElement> getActivities(boolean z) {
        XMLPath element = PATH_APPLICATION.element(TAG_activity);
        if (z) {
            element = element.alternate(TAG_activity_alias);
        }
        return element.find(this);
    }

    public List<ResXmlElement> listApplicationElementsByTag(String str) {
        return PATH_APPLICATION.element(str).list(this);
    }

    public List<String> getUsesPermissions() {
        return CollectionUtil.toList(ComputeIterator.m186of(PATH_MANIFEST.element(TAG_uses_permission).attribute(ID_name).find(this), new Function() { // from class: com.reandroid.arsc.chunk.xml.AndroidManifestBlock$$ExternalSyntheticLambda0
            @Override // java.util.function.Function
            public final Object apply(Object obj) {
                return ((ResXmlAttribute) obj).getValueAsString();
            }
        }));
    }

    public ResXmlElement getUsesPermission(String str) {
        return getNamedElement(PATH_MANIFEST.element(TAG_uses_permission), str);
    }

    public ResXmlElement addUsesPermission(String str) {
        return getOrCreateNamedElement(PATH_MANIFEST.element(TAG_uses_permission), str);
    }

    @Override // com.reandroid.app.AndroidManifest
    public String getPackageName() {
        ResXmlAttribute searchAttributeByName;
        ResXmlElement manifestElement = getManifestElement();
        if (manifestElement == null || (searchAttributeByName = manifestElement.searchAttributeByName(NAME_PACKAGE)) == null || searchAttributeByName.getValueType() != ValueType.STRING) {
            return null;
        }
        return searchAttributeByName.getValueAsString();
    }

    @Override // com.reandroid.app.AndroidManifest
    public void setPackageName(String str) {
        getOrCreateManifestElement().getOrCreateAttribute(NAME_PACKAGE, 0).setValueAsString(str);
    }

    @Override // com.reandroid.app.AndroidManifest
    public String getApplicationClassName() {
        ResXmlAttribute resXmlAttribute = (ResXmlAttribute) PATH_APPLICATION.attribute(ID_name).findFirst(this);
        if (resXmlAttribute != null) {
            return fullClassName(resXmlAttribute.getValueAsString());
        }
        return null;
    }

    @Override // com.reandroid.app.AndroidManifest
    public void setApplicationClassName(String str) {
        getOrCreateApplicationElement().getOrCreateAndroidAttribute(AndroidManifest.NAME_name, ID_name).setValueAsString(str);
    }

    @Override // com.reandroid.app.AndroidManifest
    public String getMainActivityClassName() {
        ResXmlAttribute searchAttributeByResourceId;
        ResXmlElement mainActivity = getMainActivity();
        if (mainActivity == null || (searchAttributeByResourceId = mainActivity.searchAttributeByResourceId(ID_name)) == null) {
            return null;
        }
        return fullClassName(searchAttributeByResourceId.getValueAsString());
    }

    @Override // com.reandroid.app.AndroidManifest
    public void setMainActivityClassName(String str) {
        getOrCreateMainActivity(str);
    }

    @Override // com.reandroid.app.AndroidManifest
    public Integer getVersionCode() {
        return getManifestAttributeInt(ID_versionCode);
    }

    @Override // com.reandroid.app.AndroidManifest
    public void setVersionCode(int i) {
        setManifestAttributeInt(NAME_versionCode, ID_versionCode, i);
    }

    @Override // com.reandroid.app.AndroidManifest
    public String getVersionName() {
        return getManifestAttributeString(ID_versionName);
    }

    @Override // com.reandroid.app.AndroidManifest
    public void setVersionName(String str) {
        setManifestAttributeString(NAME_versionName, ID_versionName, str);
    }

    @Override // com.reandroid.app.AndroidManifest
    public Integer getPlatformBuildVersionCode() {
        ResXmlAttribute searchAttributeByName;
        ResXmlElement manifestElement = getManifestElement();
        if (manifestElement == null || (searchAttributeByName = manifestElement.searchAttributeByName(NAME_platformBuildVersionCode)) == null || searchAttributeByName.getValueType() != ValueType.DEC) {
            return null;
        }
        return Integer.valueOf(searchAttributeByName.getData());
    }

    @Override // com.reandroid.app.AndroidManifest
    public void setPlatformBuildVersionCode(int i) {
        setManifestAttributeInt(NAME_platformBuildVersionCode, 0, i);
    }

    @Override // com.reandroid.app.AndroidManifest
    public Object getPlatformBuildVersionName() {
        ResXmlAttribute searchAttributeByName;
        ResXmlElement manifestElement = getManifestElement();
        if (manifestElement == null || (searchAttributeByName = manifestElement.searchAttributeByName(NAME_platformBuildVersionName)) == null) {
            return null;
        }
        if (searchAttributeByName.getValueType() == ValueType.STRING) {
            return searchAttributeByName.getValueAsString();
        }
        return Integer.valueOf(searchAttributeByName.getData());
    }

    @Override // com.reandroid.app.AndroidManifest
    public void setPlatformBuildVersionName(Object obj) {
        Integer num;
        if (obj instanceof Integer) {
            num = (Integer) obj;
        } else {
            try {
                num = Integer.valueOf(Integer.parseInt((String) obj));
            } catch (NumberFormatException unused) {
                num = null;
            }
        }
        if (num != null) {
            setManifestAttributeInt(NAME_platformBuildVersionName, 0, num.intValue());
        } else {
            setManifestAttributeString(NAME_platformBuildVersionName, 0, (String) obj);
        }
    }

    @Override // com.reandroid.app.AndroidManifest
    public Integer getMinSdkVersion() {
        ResXmlElement element;
        ResXmlAttribute searchAttributeByResourceId;
        ResXmlElement manifestElement = getManifestElement();
        if (manifestElement == null || (element = manifestElement.getElement(TAG_uses_sdk)) == null || (searchAttributeByResourceId = element.searchAttributeByResourceId(ID_minSdkVersion)) == null || searchAttributeByResourceId.getValueType() != ValueType.DEC) {
            return null;
        }
        return Integer.valueOf(searchAttributeByResourceId.getData());
    }

    @Override // com.reandroid.app.AndroidManifest
    public void setMinSdkVersion(int i) {
        ResXmlElement orCreateManifestElement = getOrCreateManifestElement();
        ResXmlElement element = orCreateManifestElement.getElement(TAG_uses_sdk);
        if (element == null) {
            element = orCreateManifestElement.newElement(TAG_uses_sdk);
        }
        element.getOrCreateAndroidAttribute(NAME_minSdkVersion, ID_minSdkVersion).setTypeAndData(ValueType.DEC, i);
    }

    @Override // com.reandroid.app.AndroidManifest
    public Integer getTargetSdkVersion() {
        ResXmlElement element;
        ResXmlAttribute searchAttributeByResourceId;
        ResXmlElement manifestElement = getManifestElement();
        if (manifestElement == null || (element = manifestElement.getElement(TAG_uses_sdk)) == null || (searchAttributeByResourceId = element.searchAttributeByResourceId(ID_targetSdkVersion)) == null || searchAttributeByResourceId.getValueType() != ValueType.DEC) {
            return null;
        }
        return Integer.valueOf(searchAttributeByResourceId.getData());
    }

    @Override // com.reandroid.app.AndroidManifest
    public void setTargetSdkVersion(int i) {
        ResXmlElement orCreateManifestElement = getOrCreateManifestElement();
        ResXmlElement element = orCreateManifestElement.getElement(TAG_uses_sdk);
        if (element == null) {
            element = orCreateManifestElement.newElement(TAG_uses_sdk);
        }
        element.getOrCreateAndroidAttribute(NAME_targetSdkVersion, ID_targetSdkVersion).setTypeAndData(ValueType.DEC, i);
    }

    @Override // com.reandroid.app.AndroidManifest
    public Integer getCompileSdkVersion() {
        return getManifestAttributeInt(ID_compileSdkVersion);
    }

    @Override // com.reandroid.app.AndroidManifest
    public void setCompileSdkVersion(int i) {
        setManifestAttributeInt(NAME_compileSdkVersion, ID_compileSdkVersion, i);
    }

    @Override // com.reandroid.app.AndroidManifest
    public String getCompileSdkVersionCodename() {
        return getManifestAttributeString(ID_compileSdkVersionCodename);
    }

    @Override // com.reandroid.app.AndroidManifest
    public void setCompileSdkVersionCodename(String str) {
        setManifestAttributeString(NAME_compileSdkVersionCodename, ID_compileSdkVersionCodename, str);
    }

    private String getManifestAttributeString(int i) {
        ResXmlAttribute searchAttributeByResourceId;
        ResXmlElement manifestElement = getManifestElement();
        if (manifestElement == null || (searchAttributeByResourceId = manifestElement.searchAttributeByResourceId(i)) == null || searchAttributeByResourceId.getValueType() != ValueType.STRING) {
            return null;
        }
        return searchAttributeByResourceId.getValueAsString();
    }

    private void setManifestAttributeString(String str, int i, String str2) {
        getOrCreateManifestElement().getOrCreateAndroidAttribute(str, i).setValueAsString(str2);
    }

    private void setManifestAttributeInt(String str, int i, int i2) {
        getOrCreateManifestElement().getOrCreateAndroidAttribute(str, i).setTypeAndData(ValueType.DEC, i2);
    }

    private Integer getManifestAttributeInt(int i) {
        ResXmlAttribute searchAttributeByResourceId;
        ResXmlElement manifestElement = getManifestElement();
        if (manifestElement == null || (searchAttributeByResourceId = manifestElement.searchAttributeByResourceId(i)) == null || searchAttributeByResourceId.getValueType() != ValueType.DEC) {
            return null;
        }
        return Integer.valueOf(searchAttributeByResourceId.getData());
    }

    public ResXmlElement getOrCreateApplicationElement() {
        ResXmlElement orCreateManifestElement = getOrCreateManifestElement();
        ResXmlElement element = orCreateManifestElement.getElement(TAG_application);
        return element == null ? orCreateManifestElement.newElement(TAG_application) : element;
    }

    public ResXmlElement getApplicationElement() {
        ResXmlElement manifestElement = getManifestElement();
        if (manifestElement == null) {
            return null;
        }
        return manifestElement.getElement(TAG_application);
    }

    public ResXmlElement getManifestElement() {
        return getElement(AndroidManifest.TAG_manifest);
    }

    public void ensureFullClassNames() {
        ResXmlElement applicationElement = getApplicationElement();
        if (applicationElement == null) {
            return;
        }
        Iterator recursiveAttributes = applicationElement.recursiveAttributes();
        while (recursiveAttributes.hasNext()) {
            ResXmlAttribute resXmlAttribute = (ResXmlAttribute) recursiveAttributes.next();
            if (resXmlAttribute.getNameId() == ID_name && resXmlAttribute.getValueType() == ValueType.STRING) {
                resXmlAttribute.setValueAsString(fullClassName(resXmlAttribute.getValueAsString()));
            }
        }
        applicationElement.refresh();
    }

    public String fullClassName(String str) {
        String packageName;
        return (str == null || str.length() == 0 || str.charAt(0) != '.' || (packageName = getPackageName()) == null) ? str : packageName + str;
    }

    public String relativeClassName(String str) {
        String packageName;
        int length;
        return (str == null || str.length() == 0 || str.charAt(0) == '.' || (packageName = getPackageName()) == null || !str.startsWith(packageName) || str.length() == (length = packageName.length()) || str.charAt(length) != '.') ? str : str.substring(length);
    }

    private ResXmlElement getOrCreateManifestElement() {
        return getOrCreateElement(AndroidManifest.TAG_manifest);
    }

    public Iterator<ResXmlElement> getAndroidNameElements(final String str, final String str2) {
        return recursiveElements(new Predicate() { // from class: com.reandroid.arsc.chunk.xml.AndroidManifestBlock$$ExternalSyntheticLambda2
            @Override // java.util.function.Predicate
            public final boolean test(Object obj) {
                return AndroidManifestBlock.lambda$getAndroidNameElements$0(str, str2, (ResXmlElement) obj);
            }
        });
    }

    static /* synthetic */ boolean lambda$getAndroidNameElements$0(String str, String str2, ResXmlElement resXmlElement) {
        return resXmlElement.equalsName(str) && str2.equals(getAndroidNameValue(resXmlElement));
    }

    @Override // com.reandroid.arsc.chunk.xml.ResXmlNodeTree, com.reandroid.arsc.container.WrappedBlock
    public String toString() {
        touchChildNodesForDebug();
        StringBuilder sb = new StringBuilder();
        sb.append(getClass().getSimpleName());
        sb.append("{");
        sb.append(NAME_PACKAGE).append("=").append(getPackageName());
        sb.append(", ").append(NAME_versionCode).append("=").append(getVersionCode());
        sb.append(", ").append(NAME_versionName).append("=").append(getVersionName());
        sb.append(", ").append(NAME_compileSdkVersion).append("=").append(getCompileSdkVersion());
        sb.append(", ").append(NAME_compileSdkVersionCodename).append("=").append(getCompileSdkVersionCodename());
        List<String> usesPermissions = getUsesPermissions();
        sb.append(", PERMISSIONS[");
        boolean z = false;
        for (String str : usesPermissions) {
            if (z) {
                sb.append(", ");
            }
            sb.append(str);
            z = true;
        }
        sb.append("]}");
        return sb.toString();
    }

    public static String getAndroidNameValue(ResXmlElement resXmlElement) {
        ResXmlAttribute searchAttributeByResourceId = resXmlElement.searchAttributeByResourceId(ID_name);
        if (searchAttributeByResourceId != null) {
            return searchAttributeByResourceId.getValueAsString();
        }
        return null;
    }

    public static boolean isAndroidManifestBlock(ResXmlDocument resXmlDocument) {
        return (resXmlDocument == null || resXmlDocument.getElement(AndroidManifest.TAG_manifest) == null) ? false : true;
    }

    public static AndroidManifestBlock load(File file) throws IOException {
        AndroidManifestBlock androidManifestBlock = new AndroidManifestBlock();
        androidManifestBlock.readBytes(new BlockReader(file));
        return androidManifestBlock;
    }

    public static AndroidManifestBlock load(InputStream inputStream) throws IOException {
        AndroidManifestBlock androidManifestBlock = new AndroidManifestBlock();
        androidManifestBlock.readBytes(inputStream);
        return androidManifestBlock;
    }

    public static AndroidManifestBlock empty() {
        AndroidManifestBlock androidManifestBlock = new AndroidManifestBlock();
        androidManifestBlock.getOrCreateElement(EMPTY_MANIFEST_TAG);
        return androidManifestBlock;
    }

    static /* synthetic */ boolean lambda$static$1(ResXmlElement resXmlElement) {
        return resXmlElement.equalsName(TAG_meta_data) && VALUE_com_android_dynamic_apk_fused_modules.equals(getAndroidNameValue(resXmlElement));
    }
}
