package com.reandroid.arsc.chunk.xml;

import com.reandroid.arsc.container.BlockList;
import com.reandroid.common.Namespace;
import com.reandroid.json.JSONArray;
import com.reandroid.json.JSONConvert;
import com.reandroid.json.JSONException;
import com.reandroid.json.JSONObject;
import com.reandroid.utils.CompareUtil;
import com.reandroid.utils.ObjectsUtil;
import com.reandroid.utils.StringsUtil;
import com.reandroid.utils.collection.IterableIterator;
import com.reandroid.utils.collection.Swappable;
import com.reandroid.xml.XMLUtil;
import java.util.Comparator;
import java.util.Iterator;
import java.util.function.Predicate;
import org.xmlpull.p020v1.XmlPullParser;
import org.xmlpull.p020v1.XmlPullParserException;

/* loaded from: classes2.dex */
public class ResXmlStartNamespaceList extends ResXmlChunkList<ResXmlStartNamespace> implements JSONConvert<JSONArray> {
    private final BlockList<ResXmlEndNamespace> endNamespaceList;

    @Override // com.reandroid.arsc.chunk.xml.ResXmlChunkList
    public /* bridge */ /* synthetic */ void clear() {
        super.clear();
    }

    public ResXmlStartNamespaceList(BlockList<ResXmlEndNamespace> blockList) {
        this.endNamespaceList = blockList;
    }

    public ResXmlNamespace getForUri(String str) {
        Iterator<ResXmlStartNamespace> visibleNamespaces = getVisibleNamespaces();
        ResXmlStartNamespace resXmlStartNamespace = null;
        while (visibleNamespaces.hasNext()) {
            ResXmlStartNamespace next = visibleNamespaces.next();
            if (ObjectsUtil.equals(str, next.getUri()) && (resXmlStartNamespace == null || Namespace.isValidPrefix(next.getPrefix()))) {
                resXmlStartNamespace = next;
            }
        }
        return resXmlStartNamespace;
    }

    public ResXmlNamespace getOrCreateForPrefix(String str) {
        String str2;
        if (StringsUtil.isBlank(str)) {
            return null;
        }
        ResXmlNamespace forPrefix = getForPrefix(str);
        if (forPrefix != null) {
            return forPrefix;
        }
        if (Namespace.PREFIX_ANDROID.equals(str)) {
            str2 = Namespace.URI_ANDROID;
        } else {
            str2 = Namespace.URI_RES_AUTO;
        }
        return getOrCreate(str2, str);
    }

    public ResXmlNamespace getForPrefix(String str) {
        Iterator<ResXmlStartNamespace> visibleNamespaces = getVisibleNamespaces();
        ResXmlStartNamespace resXmlStartNamespace = null;
        while (visibleNamespaces.hasNext()) {
            ResXmlStartNamespace next = visibleNamespaces.next();
            if (ObjectsUtil.equals(str, next.getPrefix()) && (resXmlStartNamespace == null || Namespace.isValidUri(next.getUri()))) {
                resXmlStartNamespace = next;
            }
        }
        return resXmlStartNamespace;
    }

    public ResXmlStartNamespace getForUriReference(int i) {
        if (i == -1) {
            return null;
        }
        Iterator<ResXmlElement> parentElementsWithSelf = element().getParentElementsWithSelf();
        while (parentElementsWithSelf.hasNext()) {
            ResXmlStartNamespace localForUriReference = parentElementsWithSelf.next().getNamespaceList().getLocalForUriReference(i);
            if (localForUriReference != null) {
                return localForUriReference;
            }
        }
        return null;
    }

    /* JADX WARN: Multi-variable type inference failed */
    private ResXmlStartNamespace getLocalForUriReference(int i) {
        if (i == -1) {
            return null;
        }
        int size = size();
        for (int i2 = 0; i2 < size; i2++) {
            ResXmlStartNamespace resXmlStartNamespace = (ResXmlStartNamespace) get(i2);
            if (i == resXmlStartNamespace.getUriReference()) {
                return resXmlStartNamespace;
            }
        }
        return null;
    }

    public ResXmlStartNamespace getOrCreate(String str, String str2) {
        ResXmlStartNamespace resXmlStartNamespace = get(str, str2);
        return resXmlStartNamespace == null ? element().getRootElement().getNamespaceList().createLocal(str, str2) : resXmlStartNamespace;
    }

    public ResXmlStartNamespace get(String str, String str2) {
        Iterator<ResXmlElement> descendingParentsWithSelf = element().getDescendingParentsWithSelf();
        ResXmlStartNamespace resXmlStartNamespace = null;
        while (descendingParentsWithSelf.hasNext()) {
            ResXmlStartNamespace local = descendingParentsWithSelf.next().getNamespaceList().getLocal(str, str2);
            if (local != null && local.isBetterThan(resXmlStartNamespace)) {
                resXmlStartNamespace = local;
            }
        }
        return resXmlStartNamespace;
    }

    public Iterator<ResXmlStartNamespace> getVisibleNamespaces() {
        return new IterableIterator<ResXmlElement, ResXmlStartNamespace>(element().getDescendingParentsWithSelf()) { // from class: com.reandroid.arsc.chunk.xml.ResXmlStartNamespaceList.1
            @Override // com.reandroid.utils.collection.IterableIterator
            public Iterator<ResXmlStartNamespace> iterator(ResXmlElement resXmlElement) {
                return resXmlElement.getNamespaceList().iterator();
            }
        };
    }

    private ResXmlStartNamespace createLocal(String str, String str2) {
        if (str == null) {
            return null;
        }
        if (str2 == null) {
            str2 = generateUniquePrefix();
        }
        return createNext(str, str2);
    }

    /* JADX WARN: Multi-variable type inference failed */
    private ResXmlStartNamespace getLocal(String str, String str2) {
        ResXmlStartNamespace resXmlStartNamespace = null;
        if (str == null) {
            return null;
        }
        int size = size();
        for (int i = 0; i < size; i++) {
            ResXmlStartNamespace resXmlStartNamespace2 = (ResXmlStartNamespace) get(i);
            if (str.equals(resXmlStartNamespace2.getUri()) && ObjectsUtil.equals(str2, resXmlStartNamespace2.getPrefix()) && (resXmlStartNamespace == null || resXmlStartNamespace2.getReferencedCount() > resXmlStartNamespace.getReferencedCount())) {
                resXmlStartNamespace = resXmlStartNamespace2;
            }
        }
        return resXmlStartNamespace;
    }

    private String generateUniquePrefix() {
        int i = 1;
        while (i < 10000) {
            String str = "ns" + i;
            if (!containsPrefixEveryWhere(str)) {
                return str;
            }
            i++;
        }
        throw new IllegalArgumentException("Failed to generate unique prefix, trials = " + i);
    }

    private boolean containsPrefixEveryWhere(String str) {
        Iterator recursiveElements = document().recursiveElements();
        while (recursiveElements.hasNext()) {
            if (((ResXmlElement) recursiveElements.next()).getNamespaceList().containsPrefix(str)) {
                return true;
            }
        }
        return false;
    }

    /* JADX WARN: Multi-variable type inference failed */
    private boolean containsPrefix(String str) {
        int size = size();
        for (int i = 0; i < size; i++) {
            if (str.equals(((ResXmlStartNamespace) get(i)).getPrefix())) {
                return true;
            }
        }
        return false;
    }

    public Iterator<ResXmlNamespace> getNamespaces() {
        return (Iterator) ObjectsUtil.cast(iterator());
    }

    public boolean isEmpty() {
        return size() == 0;
    }

    private void ensureUniqueUri() {
        ResXmlDocument document = document();
        if (document != null) {
            Iterator recursiveElements = document.recursiveElements();
            while (recursiveElements.hasNext()) {
                ((ResXmlElement) recursiveElements.next()).getNamespaceList().ensureUniqueUriLocal();
            }
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    private void ensureUniqueUriLocal() {
        int size = size();
        for (int i = 0; i < size; i++) {
            ((ResXmlStartNamespace) get(i)).ensureUniqueUri();
        }
    }

    public ResXmlStartNamespace createNext(String str, String str2) {
        if (str != null) {
            ensureUniqueUri();
        }
        ResXmlStartNamespace createNext = createNext();
        if (str == null && str2 == null) {
            return createNext;
        }
        createNext.set(str, str2);
        return createNext;
    }

    @Override // com.reandroid.arsc.container.BlockList
    public ResXmlStartNamespace createNext() {
        ResXmlEndNamespace resXmlEndNamespace = new ResXmlEndNamespace();
        ResXmlStartNamespace resXmlStartNamespace = new ResXmlStartNamespace(resXmlEndNamespace);
        resXmlEndNamespace.setStart(resXmlStartNamespace);
        add(resXmlStartNamespace);
        this.endNamespaceList.add(resXmlEndNamespace);
        return resXmlStartNamespace;
    }

    @Override // com.reandroid.arsc.container.BlockList
    public boolean sort(Comparator<? super ResXmlStartNamespace> comparator) {
        if (!super.sort(comparator)) {
            return false;
        }
        this.endNamespaceList.sort(CompareUtil.getComparableComparator());
        return true;
    }

    @Override // com.reandroid.arsc.container.BlockList
    public boolean sort(Comparator<? super ResXmlStartNamespace> comparator, Swappable swappable) {
        if (!super.sort(comparator, swappable)) {
            return false;
        }
        this.endNamespaceList.sort(CompareUtil.getComparableComparator());
        return true;
    }

    @Override // com.reandroid.arsc.chunk.xml.ResXmlChunkList
    public void onPreRemove(ResXmlStartNamespace resXmlStartNamespace) {
        super.onPreRemove((ResXmlStartNamespaceList) resXmlStartNamespace);
        this.endNamespaceList.remove((BlockList<ResXmlEndNamespace>) resXmlStartNamespace.getEnd());
    }

    @Override // com.reandroid.arsc.container.BlockList
    protected void onRefreshed() {
        super.onRefreshed();
        clearUndefined();
    }

    public void clearUndefined() {
        removeIf(new Predicate() { // from class: com.reandroid.arsc.chunk.xml.ResXmlStartNamespaceList$$ExternalSyntheticLambda0
            @Override // java.util.function.Predicate
            public final boolean test(Object obj) {
                return ((ResXmlStartNamespace) obj).isUndefined();
            }
        });
    }

    public void clearUnused() {
        removeIf(new Predicate() { // from class: com.reandroid.arsc.chunk.xml.ResXmlStartNamespaceList$$ExternalSyntheticLambda1
            @Override // java.util.function.Predicate
            public final boolean test(Object obj) {
                return ((ResXmlStartNamespace) obj).isUnused();
            }
        });
    }

    /* JADX WARN: Can't rename method to resolve collision */
    @Override // com.reandroid.json.JSONConvert
    public JSONArray toJson() {
        return toJsonArray(this);
    }

    @Override // com.reandroid.json.JSONConvert
    public void fromJson(JSONArray jSONArray) {
        if (jSONArray != null) {
            int length = jSONArray.length();
            for (int i = 0; i < length; i++) {
                Object obj = jSONArray.get(i);
                if (obj != null) {
                    if (!(obj instanceof JSONObject)) {
                        throw new JSONException("Expecting JSONObject but found: " + obj.getClass());
                    }
                    createNext().fromJson((JSONObject) obj);
                }
            }
        }
    }

    private ResXmlDocument document() {
        return element().getParentDocument();
    }

    private ResXmlElement element() {
        return (ResXmlElement) getParentInstance(ResXmlElement.class);
    }

    private void ensureNamespace(String str, String str2, int i) {
        if (get(str, str2) == null) {
            createNext(str, str2).setLineNumber(i);
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    public void merge(ResXmlStartNamespaceList resXmlStartNamespaceList) {
        if (resXmlStartNamespaceList != this) {
            int size = resXmlStartNamespaceList.size();
            for (int i = 0; i < size; i++) {
                createNext().merge((ResXmlStartNamespace) resXmlStartNamespaceList.get(i));
            }
        }
    }

    public void parse(XmlPullParser xmlPullParser) throws XmlPullParserException {
        int namespaceCount = xmlPullParser.getNamespaceCount(xmlPullParser.getDepth());
        for (int i = 0; i < namespaceCount; i++) {
            ensureNamespace(xmlPullParser.getNamespaceUri(i), xmlPullParser.getNamespacePrefix(i), xmlPullParser.getLineNumber());
        }
        int attributeCount = xmlPullParser.getAttributeCount();
        for (int i2 = 0; i2 < attributeCount; i2++) {
            String attributeName = xmlPullParser.getAttributeName(i2);
            String splitPrefix = XMLUtil.splitPrefix(attributeName);
            if (splitPrefix != null) {
                String splitName = XMLUtil.splitName(attributeName);
                String attributeValue = xmlPullParser.getAttributeValue(i2);
                if (Namespace.isValidNamespace(attributeValue, splitPrefix)) {
                    ensureNamespace(attributeValue, splitName, 0);
                }
            }
        }
    }
}
