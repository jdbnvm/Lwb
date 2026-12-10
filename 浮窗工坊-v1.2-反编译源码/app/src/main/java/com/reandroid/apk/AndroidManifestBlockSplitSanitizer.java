package com.reandroid.apk;

import com.reandroid.app.AndroidManifest;
import com.reandroid.arsc.chunk.TableBlock;
import com.reandroid.arsc.chunk.xml.AndroidManifestBlock;
import com.reandroid.arsc.chunk.xml.ResXmlAttribute;
import com.reandroid.arsc.chunk.xml.ResXmlElement;
import com.reandroid.arsc.model.ResourceEntry;
import com.reandroid.arsc.value.Entry;
import com.reandroid.arsc.value.ValueType;
import com.reandroid.utils.collection.CollectionUtil;
import com.reandroid.utils.collection.ComputeIterator;
import com.reandroid.xml.XMLPath;
import java.util.Iterator;
import java.util.Set;
import java.util.function.Function;

/* loaded from: classes2.dex */
public class AndroidManifestBlockSplitSanitizer {
    private boolean mEnabled = true;
    private final Set<XMLPath> removeAttributeList = CollectionUtil.asHashSet(XMLPath.newElement(XMLPath.ANY_ELEMENT_PATH).attribute(AndroidManifest.ID_isFeatureSplit).alternate(AndroidManifest.ID_splitTypes).alternate(AndroidManifest.ID_requiredSplitTypes).alternate(AndroidManifest.ID_isSplitRequired).alternate(AndroidManifest.ID_isolatedSplits).alternate(AndroidManifest.NAME_split).alternate(AndroidManifest.NAME_isFeatureSplit).alternate(AndroidManifest.NAME_splitTypes).alternate(AndroidManifest.NAME_requiredSplitTypes).alternate(AndroidManifest.NAME_isolatedSplits).alternate(AndroidManifest.NAME_isSplitRequired));
    private final Set<XMLPath> removeElementList;
    private final XMLPath splitsPath;

    public AndroidManifestBlockSplitSanitizer() {
        XMLPath xMLPath = AndroidManifest.PATH_APPLICATION_META_DATA_NAME;
        this.splitsPath = xMLPath.value("com.android.vending.splits");
        this.removeElementList = CollectionUtil.asHashSet(AndroidManifest.PATH_MANIFEST.element(AndroidManifest.TAG_uses_split), xMLPath.alternateValue("com.android.vending.splits.required"), xMLPath.alternateValue("com.android.stamp.source"), xMLPath.alternateValue("com.android.stamp.type"), xMLPath.alternateValue("com.android.vending.derived.apk.id"));
    }

    public void setEnabled(boolean z) {
        this.mEnabled = z;
    }

    public AndroidManifestBlockSplitSanitizer addAttribute(XMLPath xMLPath) {
        this.removeAttributeList.add(xMLPath);
        return this;
    }

    public AndroidManifestBlockSplitSanitizer addElement(XMLPath xMLPath) {
        this.removeAttributeList.add(xMLPath);
        return this;
    }

    public boolean isEnabled() {
        return this.mEnabled;
    }

    public boolean sanitize(ApkModule apkModule) {
        AndroidManifestBlock androidManifest;
        if (!isEnabled() || (androidManifest = apkModule.getAndroidManifest()) == null) {
            return false;
        }
        boolean z = deleteSplitsXml(apkModule, androidManifest) || sanitize(androidManifest);
        apkModule.setExtractNativeLibs(androidManifest.isExtractNativeLibs());
        return z;
    }

    public boolean sanitize(AndroidManifestBlock androidManifestBlock) {
        if (!isEnabled() || androidManifestBlock == null || androidManifestBlock.getManifestElement() == null) {
            return false;
        }
        return removeElements(androidManifestBlock) || removeAttributes(androidManifestBlock);
    }

    private boolean deleteSplitsXml(ApkModule apkModule, AndroidManifestBlock androidManifestBlock) {
        TableBlock tableBlock;
        ResourceEntry resource;
        ResXmlElement namedElement = androidManifestBlock.getNamedElement(AndroidManifest.PATH_APPLICATION_META_DATA, "com.android.vending.splits");
        if (namedElement == null) {
            return false;
        }
        ResXmlAttribute searchAttributeByResourceId = namedElement.searchAttributeByResourceId(AndroidManifest.ID_resource);
        if (searchAttributeByResourceId == null) {
            searchAttributeByResourceId = namedElement.searchAttributeByResourceId(AndroidManifest.ID_value);
        }
        if (searchAttributeByResourceId == null || searchAttributeByResourceId.getValueType() != ValueType.REFERENCE || (tableBlock = apkModule.getTableBlock()) == null || (resource = tableBlock.getResource(searchAttributeByResourceId.getData())) == null) {
            return false;
        }
        namedElement.removeSelf();
        String str = (String) CollectionUtil.getFirst(ComputeIterator.m186of(resource.iterator(true), new Function() { // from class: com.reandroid.apk.AndroidManifestBlockSplitSanitizer$$ExternalSyntheticLambda0
            @Override // java.util.function.Function
            public final Object apply(Object obj) {
                return ((Entry) obj).getValueAsString();
            }
        }));
        if (str != null) {
            return apkModule.removeResFile(str, false);
        }
        return true;
    }

    private boolean removeAttributes(AndroidManifestBlock androidManifestBlock) {
        Iterator<XMLPath> it = this.removeAttributeList.iterator();
        while (true) {
            boolean z = false;
            while (it.hasNext()) {
                if (androidManifestBlock.removeAttributes(it.next()) || z) {
                    z = true;
                }
            }
            return z;
        }
    }

    private boolean removeElements(AndroidManifestBlock androidManifestBlock) {
        Iterator<XMLPath> it = this.removeElementList.iterator();
        while (true) {
            boolean z = false;
            while (it.hasNext()) {
                if (androidManifestBlock.removeElements(it.next()) || z) {
                    z = true;
                }
            }
            return z;
        }
    }
}
