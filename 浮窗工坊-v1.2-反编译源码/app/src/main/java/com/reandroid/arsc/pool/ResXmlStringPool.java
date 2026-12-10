package com.reandroid.arsc.pool;

import com.reandroid.arsc.chunk.xml.ResXmlDocument;
import com.reandroid.arsc.chunk.xml.ResXmlIDMap;
import com.reandroid.arsc.item.ResXmlString;
import com.reandroid.arsc.item.StringCreator;
import com.reandroid.arsc.item.StringItem;
import com.reandroid.arsc.list.ResXmlIDList;
import com.reandroid.arsc.list.StringItemList;
import com.reandroid.utils.NumbersUtil;
import com.reandroid.utils.ObjectsUtil;
import com.reandroid.xml.StyleDocument;
import java.util.function.Predicate;

/* loaded from: classes2.dex */
public class ResXmlStringPool extends StringPool<ResXmlString> {
    public ResXmlStringPool(boolean z) {
        super(z, false, new StringCreator() { // from class: com.reandroid.arsc.pool.ResXmlStringPool$$ExternalSyntheticLambda4
            @Override // com.reandroid.arsc.item.StringCreator
            public final StringItem newInstance(boolean z2) {
                return new ResXmlString(z2);
            }
        });
    }

    /* JADX WARN: Can't rename method to resolve collision */
    @Override // com.reandroid.arsc.pool.StringPool
    public ResXmlString getOrCreate(String str) {
        return getOrCreate(0, str);
    }

    /* JADX WARN: Can't rename method to resolve collision */
    @Override // com.reandroid.arsc.pool.StringPool
    public ResXmlString getOrCreate(StyleDocument styleDocument) {
        final String xml = styleDocument.getXml();
        if (!styleDocument.hasElements()) {
            return getOrCreate(0, xml);
        }
        ResXmlString resXmlString = get(xml, new Predicate() { // from class: com.reandroid.arsc.pool.ResXmlStringPool$$ExternalSyntheticLambda1
            @Override // java.util.function.Predicate
            public final boolean test(Object obj) {
                return ResXmlStringPool.lambda$getOrCreate$0(xml, (ResXmlString) obj);
            }
        });
        if (resXmlString != null) {
            return resXmlString;
        }
        ResXmlString createNewString = createNewString();
        createNewString.set(styleDocument);
        return createNewString;
    }

    static /* synthetic */ boolean lambda$getOrCreate$0(String str, ResXmlString resXmlString) {
        if (!str.equals(resXmlString.getXml()) || resXmlString.hasResourceId()) {
            return false;
        }
        return resXmlString.hasStyle();
    }

    public ResXmlString getOrCreate(final int i, final String str) {
        ResXmlString resXmlString = get(str, new Predicate() { // from class: com.reandroid.arsc.pool.ResXmlStringPool$$ExternalSyntheticLambda3
            @Override // java.util.function.Predicate
            public final boolean test(Object obj) {
                boolean equalsValue;
                equalsValue = ((ResXmlString) obj).equalsValue(i, str);
                return equalsValue;
            }
        });
        if (resXmlString != null) {
            return resXmlString;
        }
        ResXmlString createNewString = createNewString(str);
        createNewString.setResourceId(i);
        return createNewString;
    }

    public ResXmlString getNamespaceString(final String str, final String str2) {
        return get(str, new Predicate() { // from class: com.reandroid.arsc.pool.ResXmlStringPool$$ExternalSyntheticLambda0
            @Override // java.util.function.Predicate
            public final boolean test(Object obj) {
                boolean equalsNamespace;
                equalsNamespace = ((ResXmlString) obj).equalsNamespace(str, str2);
                return equalsNamespace;
            }
        });
    }

    public ResXmlString getOrCreateNamespaceString(String str, String str2) {
        if (str == null || str2 == null || str.equals(str2)) {
            return null;
        }
        ResXmlString namespaceString = getNamespaceString(str, str2);
        if (namespaceString == null && (namespaceString = get(str, new Predicate() { // from class: com.reandroid.arsc.pool.ResXmlStringPool$$ExternalSyntheticLambda2
            @Override // java.util.function.Predicate
            public final boolean test(Object obj) {
                return ResXmlStringPool.lambda$getOrCreateNamespaceString$3((ResXmlString) obj);
            }
        })) != null) {
            namespaceString.linkNamespacePrefixInternal(getOrCreate(str2));
        }
        if (namespaceString != null) {
            return namespaceString;
        }
        ResXmlString createNewString = createNewString(str);
        createNewString.linkNamespacePrefixInternal(getOrCreate(str2));
        return createNewString;
    }

    static /* synthetic */ boolean lambda$getOrCreateNamespaceString$3(ResXmlString resXmlString) {
        return (resXmlString.hasNamespacePrefix() || resXmlString.hasResourceId() || resXmlString.hasStyle()) ? false : true;
    }

    @Override // com.reandroid.arsc.pool.StringPool
    public void onPreAddInternal(int i, ResXmlString resXmlString) {
        ResXmlIDList resXmlIDArray = getResXmlIDMap().getResXmlIDArray();
        if (i < resXmlIDArray.size() - 1) {
            resXmlIDArray.createAt(i);
        }
        super.onPreAddInternal(i, (int) resXmlString);
    }

    @Override // com.reandroid.arsc.pool.StringPool
    public void onSortedInternal() {
        super.onSortedInternal();
        getResXmlIDMap().getResXmlIDArray().sort();
    }

    private ResXmlIDMap getResXmlIDMap() {
        ResXmlDocument resXmlDocument = (ResXmlDocument) getParentInstance(ResXmlDocument.class);
        if (resXmlDocument != null) {
            return resXmlDocument.getResXmlIDMap();
        }
        return (ResXmlIDMap) ObjectsUtil.getNull();
    }

    /* JADX WARN: Multi-variable type inference failed */
    public void linkResXmlIDMapInternal() {
        ResXmlIDMap resXmlIDMap = getResXmlIDMap();
        if (resXmlIDMap != null) {
            StringItemList<ResXmlString> stringsArray = getStringsArray();
            int min = NumbersUtil.min(resXmlIDMap.size(), stringsArray.size());
            for (int i = 0; i < min; i++) {
                ((ResXmlString) stringsArray.get(i)).linkResourceIdInternal(resXmlIDMap.get(i));
            }
        }
    }

    @Override // com.reandroid.arsc.pool.StringPool, com.reandroid.arsc.chunk.Chunk
    public void onChunkLoaded() {
        super.onChunkLoaded();
        linkResXmlIDMapInternal();
    }

    @Override // com.reandroid.arsc.pool.StringPool, com.reandroid.arsc.base.BlockContainer
    protected void onPreRefresh() {
        super.onPreRefresh();
        sort();
    }
}
