package com.reandroid.apk;

import com.reandroid.app.AndroidManifest;
import com.reandroid.arsc.chunk.xml.AndroidManifestBlock;
import com.reandroid.arsc.chunk.xml.ResXmlElement;
import com.reandroid.utils.StringsUtil;
import com.reandroid.utils.collection.CollectionUtil;
import com.reandroid.xml.XMLPath;
import com.reandroid.xml.base.NamedNode;
import java.util.Iterator;
import java.util.Set;

/* loaded from: classes2.dex */
public class AndroidManifestBlockMerger {
    private AndroidManifestBlock baseManifest;
    private boolean mEnabled = true;
    private AndroidManifestBlockSplitSanitizer mSplitSanitizer = new AndroidManifestBlockSplitSanitizer();
    private final Set<XMLPath> excludePaths = CollectionUtil.asHashSet(AndroidManifest.PATH_MANIFEST.element(AndroidManifest.TAG_uses_split));

    public AndroidManifestBlockMerger initializeBase(AndroidManifestBlock androidManifestBlock) {
        AndroidManifestBlock androidManifestBlock2 = this.baseManifest;
        if (androidManifestBlock2 != null && androidManifestBlock2 != androidManifestBlock) {
            throw new IllegalArgumentException("Base manifest already initialized");
        }
        this.baseManifest = androidManifestBlock;
        return this;
    }

    public AndroidManifestBlockMerger setEnabled(boolean z) {
        this.mEnabled = z;
        return this;
    }

    public AndroidManifestBlockMerger exclude(XMLPath xMLPath) {
        this.excludePaths.add(xMLPath);
        return this;
    }

    public AndroidManifestBlockMerger setSplitSanitizer(AndroidManifestBlockSplitSanitizer androidManifestBlockSplitSanitizer) {
        this.mSplitSanitizer = androidManifestBlockSplitSanitizer;
        return this;
    }

    public AndroidManifestBlockMerger reset() {
        this.baseManifest = null;
        return this;
    }

    public boolean isEnabled() {
        return this.mEnabled;
    }

    public AndroidManifestBlock getBaseManifestBlock() {
        return this.baseManifest;
    }

    public AndroidManifestBlockSplitSanitizer getSplitSanitizer() {
        return this.mSplitSanitizer;
    }

    public boolean merge(AndroidManifestBlock androidManifestBlock) {
        AndroidManifestBlock requireBaseManifestInitialized;
        Boolean isExtractNativeLibs;
        if (!isEnabled() || androidManifestBlock == null || androidManifestBlock.getManifestElement() == null || androidManifestBlock == (requireBaseManifestInitialized = requireBaseManifestInitialized())) {
            return false;
        }
        boolean mergeManifestElement = mergeManifestElement(androidManifestBlock.getManifestElement());
        if (requireBaseManifestInitialized.isExtractNativeLibs() == null && (isExtractNativeLibs = androidManifestBlock.isExtractNativeLibs()) != null) {
            requireBaseManifestInitialized.setExtractNativeLibs(isExtractNativeLibs);
            mergeManifestElement = true;
        }
        if (mergeManifestElement) {
            requireBaseManifestInitialized.refresh();
        }
        return mergeManifestElement;
    }

    public boolean sanitize(ApkModule apkModule) {
        AndroidManifestBlockSplitSanitizer splitSanitizer = getSplitSanitizer();
        if (splitSanitizer != null) {
            return splitSanitizer.sanitize(apkModule);
        }
        return false;
    }

    private boolean mergeManifestElement(ResXmlElement resXmlElement) {
        Iterator elements = resXmlElement.getElements();
        while (true) {
            boolean z = false;
            while (elements.hasNext()) {
                ResXmlElement resXmlElement2 = (ResXmlElement) elements.next();
                if (containsNamedManifestChild(resXmlElement2.getName())) {
                    if (!mergeNamedChild(resXmlElement2) && !z) {
                        break;
                    }
                    z = true;
                } else if (resXmlElement2.hasAttribute(AndroidManifest.ID_name)) {
                    if (!addNamedElement(resXmlElement2) && !z) {
                        break;
                    }
                    z = true;
                } else {
                    continue;
                }
            }
            return z;
        }
    }

    private boolean mergeNamedChild(ResXmlElement resXmlElement) {
        Iterator elements = resXmlElement.getElements();
        while (true) {
            boolean z = false;
            while (elements.hasNext()) {
                ResXmlElement resXmlElement2 = (ResXmlElement) elements.next();
                if (resXmlElement2.hasAttribute(AndroidManifest.ID_name)) {
                    if (addNamedElement(resXmlElement2) || z) {
                        z = true;
                    }
                }
            }
            return z;
        }
    }

    private boolean addNamedElement(ResXmlElement resXmlElement) {
        if (isExcluded(resXmlElement)) {
            return false;
        }
        String androidNameValue = AndroidManifestBlock.getAndroidNameValue(resXmlElement);
        if (StringsUtil.isEmpty(androidNameValue)) {
            return false;
        }
        XMLPath m214of = XMLPath.m214of(resXmlElement);
        AndroidManifestBlock baseManifestBlock = getBaseManifestBlock();
        if (baseManifestBlock.getNamedElement(m214of, androidNameValue) != null) {
            return false;
        }
        ResXmlElement newChildElement = baseManifestBlock.newChildElement(m214of);
        newChildElement.merge(resXmlElement);
        moveAboveApplication(newChildElement);
        return true;
    }

    private boolean isExcluded(ResXmlElement resXmlElement) {
        Iterator<XMLPath> it = this.excludePaths.iterator();
        while (it.hasNext()) {
            if (it.next().test((NamedNode) resXmlElement)) {
                return true;
            }
        }
        return false;
    }

    private void moveAboveApplication(ResXmlElement resXmlElement) {
        ResXmlElement element;
        if (resXmlElement.getDepth() == 2) {
            ResXmlElement parentElement = resXmlElement.getParentElement();
            if (!AndroidManifest.TAG_manifest.equals(parentElement.getName()) || (element = parentElement.getElement(AndroidManifest.TAG_application)) == null || element.getIndex() > resXmlElement.getIndex()) {
                return;
            }
            parentElement.moveTo(resXmlElement, element.getIndex());
        }
    }

    private AndroidManifestBlock requireBaseManifestInitialized() {
        AndroidManifestBlock baseManifestBlock = getBaseManifestBlock();
        if (baseManifestBlock != null) {
            return baseManifestBlock;
        }
        throw new IllegalArgumentException("Base manifest not initialized");
    }

    private static boolean containsNamedManifestChild(String str) {
        return AndroidManifest.TAG_application.equals(str) || AndroidManifest.TAG_queries.equals(str);
    }
}
