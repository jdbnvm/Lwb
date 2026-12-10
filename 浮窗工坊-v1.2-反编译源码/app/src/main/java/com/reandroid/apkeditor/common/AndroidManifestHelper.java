package com.reandroid.apkeditor.common;

import com.reandroid.apk.APKLogger;
import com.reandroid.apk.ApkUtil;
import com.reandroid.app.AndroidManifest;
import com.reandroid.arsc.chunk.xml.AndroidManifestBlock;
import com.reandroid.arsc.chunk.xml.ResXmlAttribute;
import com.reandroid.arsc.chunk.xml.ResXmlElement;
import com.reandroid.arsc.value.ValueType;
import com.reandroid.utils.HexUtil;
import com.reandroid.utils.collection.CollectionUtil;
import com.reandroid.utils.collection.EmptyList;
import java.util.List;
import java.util.function.Predicate;

/* loaded from: classes2.dex */
public class AndroidManifestHelper {
    static final Predicate<ResXmlAttribute> NAME_FILTER = new Predicate() { // from class: com.reandroid.apkeditor.common.AndroidManifestHelper$$ExternalSyntheticLambda0
        @Override // java.util.function.Predicate
        public final boolean test(Object obj) {
            return AndroidManifestHelper.lambda$static$1((ResXmlAttribute) obj);
        }
    };

    public static List<ResXmlElement> listSplitRequired(ResXmlElement resXmlElement) {
        if (resXmlElement == null) {
            return EmptyList.m188of();
        }
        return CollectionUtil.toList(resXmlElement.getElements(new Predicate() { // from class: com.reandroid.apkeditor.common.AndroidManifestHelper$$ExternalSyntheticLambda1
            @Override // java.util.function.Predicate
            public final boolean test(Object obj) {
                return AndroidManifestHelper.lambda$listSplitRequired$0((ResXmlElement) obj);
            }
        }));
    }

    static /* synthetic */ boolean lambda$listSplitRequired$0(ResXmlElement resXmlElement) {
        ResXmlAttribute resXmlAttribute;
        String valueAsString;
        ResXmlAttribute searchAttributeByResourceId;
        String valueAsString2;
        if (!resXmlElement.equalsName(AndroidManifest.TAG_meta_data) || (resXmlAttribute = (ResXmlAttribute) CollectionUtil.getFirst(resXmlElement.getAttributes(NAME_FILTER))) == null || (valueAsString = resXmlAttribute.getValueAsString()) == null) {
            return false;
        }
        return (valueAsString.equals("com.android.dynamic.apk.fused.modules") && (searchAttributeByResourceId = resXmlElement.searchAttributeByResourceId(AndroidManifest.ID_value)) != null && (valueAsString2 = searchAttributeByResourceId.getValueAsString()) != null && valueAsString2.equals(ApkUtil.DEF_MODULE_NAME)) || valueAsString.startsWith("com.android.vending.") || valueAsString.startsWith("com.android.stamp.");
    }

    public static void removeAttributeFromManifestByName(AndroidManifestBlock androidManifestBlock, String str, APKLogger aPKLogger) {
        ResXmlElement manifestElement = androidManifestBlock.getManifestElement();
        if (manifestElement == null) {
            if (aPKLogger != null) {
                aPKLogger.logMessage("WARN: AndroidManifest don't have <manifest>");
            }
        } else {
            if (!manifestElement.removeAttributesWithName(str) || aPKLogger == null) {
                return;
            }
            aPKLogger.logMessage("Removed-attribute : " + str);
        }
    }

    public static void removeAttributeFromManifestById(AndroidManifestBlock androidManifestBlock, int i, APKLogger aPKLogger) {
        ResXmlElement manifestElement = androidManifestBlock.getManifestElement();
        if (manifestElement == null) {
            if (aPKLogger != null) {
                aPKLogger.logMessage("WARN: AndroidManifest don't have <manifest>");
            }
        } else {
            if (!manifestElement.removeAttributesWithId(i) || aPKLogger == null) {
                return;
            }
            aPKLogger.logMessage("Removed-attribute : " + HexUtil.toHex8("@0x", i));
        }
    }

    public static void removeAttributeFromManifestAndApplication(AndroidManifestBlock androidManifestBlock, int i, APKLogger aPKLogger, String str) {
        if (i != 0) {
            ResXmlElement manifestElement = androidManifestBlock.getManifestElement();
            if (manifestElement == null) {
                if (aPKLogger != null) {
                    aPKLogger.logMessage("WARN: AndroidManifest don't have <manifest>");
                    return;
                }
                return;
            }
            boolean removeAttributesWithId = manifestElement.removeAttributesWithId(i);
            ResXmlElement element = manifestElement.getElement(AndroidManifest.TAG_application);
            if (removeAttributesWithId && aPKLogger != null) {
                aPKLogger.logMessage("Attributes on <manifest> removed: " + HexUtil.toHex8("0x", i) + " (" + str + ")");
            }
            if (element == null || !element.removeAttributesWithId(i) || aPKLogger == null) {
                return;
            }
            aPKLogger.logMessage("Attributes on <application> removed: " + HexUtil.toHex8("0x", i) + " (" + str + ")");
        }
    }

    static boolean isNameResourceId(ResXmlAttribute resXmlAttribute) {
        return resXmlAttribute.getNameId() == AndroidManifest.ID_name;
    }

    static /* synthetic */ boolean lambda$static$1(ResXmlAttribute resXmlAttribute) {
        return isNameResourceId(resXmlAttribute) && resXmlAttribute.getValueType() == ValueType.STRING;
    }
}
