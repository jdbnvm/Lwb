package com.reandroid.arsc.pool;

import com.reandroid.arsc.base.Block;
import com.reandroid.arsc.chunk.Chunk;
import com.reandroid.arsc.header.StringPoolHeader;
import com.reandroid.arsc.item.AlignItem;
import com.reandroid.arsc.item.OffsetItem;
import com.reandroid.arsc.item.ReferenceItem;
import com.reandroid.arsc.item.StringCreator;
import com.reandroid.arsc.item.StringItem;
import com.reandroid.arsc.item.StyleItem;
import com.reandroid.arsc.list.OffsetReferenceList;
import com.reandroid.arsc.list.StringItemList;
import com.reandroid.arsc.list.StyleItemList;
import com.reandroid.arsc.list.StyleItemListEnd;
import com.reandroid.common.BytesOutputStream;
import com.reandroid.json.JSONArray;
import com.reandroid.json.JSONConvert;
import com.reandroid.json.JSONObject;
import com.reandroid.utils.CompareUtil;
import com.reandroid.utils.NumbersUtil;
import com.reandroid.utils.StringsUtil;
import com.reandroid.utils.collection.CollectionUtil;
import com.reandroid.utils.collection.ComputeIterator;
import com.reandroid.utils.collection.FilterIterator;
import com.reandroid.utils.collection.IterableIterator;
import com.reandroid.utils.collection.MultiMap;
import com.reandroid.xml.StyleDocument;
import java.io.IOException;
import java.util.Collection;
import java.util.Comparator;
import java.util.Iterator;
import java.util.List;
import java.util.function.Consumer;
import java.util.function.Predicate;

/* loaded from: classes2.dex */
public abstract class StringPool<T extends StringItem> extends Chunk<StringPoolHeader> implements Iterable<T>, JSONConvert<JSONArray> {
    private final StringItemList<T> mArrayStrings;
    private final StyleItemList mArrayStyles;
    private final Object mLock;
    private final MultiMap<String, T> poolMap;
    private boolean stringLinkLocked;

    @Override // com.reandroid.arsc.chunk.Chunk
    protected void onChunkRefreshed() {
    }

    public void onPreAddInternal(int i, T t) {
    }

    StringPool(boolean z, boolean z2, StringCreator<T> stringCreator) {
        super(new StringPoolHeader(), 6);
        this.mLock = new Object();
        StringPoolHeader headerBlock = getHeaderBlock();
        headerBlock.setEncodingChangedListener(null);
        headerBlock.setUtf8(z);
        OffsetReferenceList offsetReferenceList = new OffsetReferenceList(headerBlock.getCountStrings(), OffsetItem.CREATOR_OFFSET32);
        OffsetReferenceList offsetReferenceList2 = new OffsetReferenceList(headerBlock.getCountStyles(), OffsetItem.CREATOR_OFFSET32);
        AlignItem alignItem = new AlignItem(true);
        StringItemList<T> stringItemList = new StringItemList<>(alignItem, headerBlock, offsetReferenceList, stringCreator);
        this.mArrayStrings = stringItemList;
        StyleItemList styleItemList = new StyleItemList(headerBlock.getStartStyles(), offsetReferenceList2);
        this.mArrayStyles = styleItemList;
        StyleItemListEnd styleItemListEnd = new StyleItemListEnd(headerBlock.getCountStyles());
        addChild(offsetReferenceList);
        addChild(offsetReferenceList2);
        addChild(stringItemList);
        addChild(alignItem);
        addChild(styleItemList);
        addChild(styleItemListEnd);
        this.stringLinkLocked = z2;
        MultiMap<String, T> multiMap = new MultiMap<>();
        this.poolMap = multiMap;
        multiMap.setFavouriteObjectsSorter(new Comparator() { // from class: com.reandroid.arsc.pool.StringPool$$ExternalSyntheticLambda0
            @Override // java.util.Comparator
            public final int compare(Object obj, Object obj2) {
                return StringPool.lambda$new$0((StringItem) obj, (StringItem) obj2);
            }
        });
    }

    static /* synthetic */ int lambda$new$0(StringItem stringItem, StringItem stringItem2) {
        int compareTo = stringItem.compareTo(stringItem2);
        return compareTo == 0 ? CompareUtil.compareUnsigned(stringItem.getIndex(), stringItem2.getIndex()) : compareTo;
    }

    StringPool(boolean z, StringCreator<T> stringCreator) {
        this(z, true, stringCreator);
    }

    @Override // java.lang.Iterable
    public Iterator<T> iterator() {
        return (Iterator<T>) this.mArrayStrings.iterator();
    }

    public final T get(int i) {
        return (T) this.mArrayStrings.get(i);
    }

    public int size() {
        return this.mArrayStrings.size();
    }

    public boolean isEmpty() {
        return size() == 0;
    }

    public void clear() {
        getStyleArray().clear();
        getStringsArray().clear();
        this.poolMap.clear();
    }

    public void sort() {
        ensureStringLinkUnlockedInternal();
        getStringsArray().sort();
    }

    public boolean isStringLinkLocked() {
        return this.stringLinkLocked;
    }

    public void ensureStringLinkUnlockedInternal() {
        synchronized (this.mLock) {
            if (this.stringLinkLocked) {
                this.stringLinkLocked = false;
                linkStrings();
                reloadPoolMap();
            }
        }
    }

    void linkStrings() {
        getStyleArray().linkStyleStringsInternal();
    }

    /* JADX WARN: Multi-variable type inference failed */
    public void linkStylesInternal() {
        StyleItemList styleArray = getStyleArray();
        StringItemList<T> stringsArray = getStringsArray();
        int min = NumbersUtil.min(stringsArray.size(), styleArray.size());
        for (int i = 0; i < min; i++) {
            ((StringItem) stringsArray.get(i)).linkStyleItemInternal((StyleItem) styleArray.get(i));
        }
        getStyleArray().linkStyleStringsInternal();
    }

    public void removeString(T t) {
        getStringsArray().remove((StringItemList<T>) t);
    }

    public Iterator<String> getStrings() {
        return ComputeIterator.m186of(iterator(), new StringPool$$ExternalSyntheticLambda4());
    }

    public void addStrings(Collection<String> collection) {
        if (collection == null || collection.size() == 0) {
            return;
        }
        Iterator<String> it = collection.iterator();
        while (it.hasNext()) {
            createNewString(it.next());
        }
    }

    private void reloadPoolMap() {
        if (this.poolMap.size() == 0) {
            this.poolMap.clear();
            this.poolMap.setInitialSize(size());
            this.poolMap.putAll(new StringPool$$ExternalSyntheticLambda4(), iterator());
        }
    }

    public void compressDuplicates() {
        ensureStringLinkUnlockedInternal();
        this.poolMap.findDuplicates(CompareUtil.getComparableComparator(), new Consumer() { // from class: com.reandroid.arsc.pool.StringPool$$ExternalSyntheticLambda5
            @Override // java.util.function.Consumer
            public final void accept(Object obj) {
                StringPool.lambda$compressDuplicates$1((List) obj);
            }
        });
    }

    static /* synthetic */ void lambda$compressDuplicates$1(List list) {
        StringItem stringItem = (StringItem) list.get(0);
        for (int i = 1; i < list.size(); i++) {
            stringItem.transferReferences((StringItem) list.get(i));
        }
    }

    public boolean removeUnusedStrings() {
        return getStringsArray().removeIf(getUnusedStringsFilter());
    }

    public List<T> listUnused() {
        return getStringsArray().subListIf(getUnusedStringsFilter());
    }

    public int countUnused() {
        return getStringsArray().countIf(getUnusedStringsFilter());
    }

    private Predicate<T> getUnusedStringsFilter() {
        return new Predicate() { // from class: com.reandroid.arsc.pool.StringPool$$ExternalSyntheticLambda2
            @Override // java.util.function.Predicate
            public final boolean test(Object obj) {
                return StringPool.lambda$getUnusedStringsFilter$2((StringItem) obj);
            }
        };
    }

    static /* synthetic */ boolean lambda$getUnusedStringsFilter$2(StringItem stringItem) {
        return !stringItem.hasReference();
    }

    public StyleItemList getStyleArray() {
        return this.mArrayStyles;
    }

    public StringItemList<T> getStringsArray() {
        return this.mArrayStrings;
    }

    public T removeReference(ReferenceItem referenceItem) {
        T t;
        if (referenceItem == null || (t = get(referenceItem.get())) == null) {
            return null;
        }
        t.removeReference(referenceItem);
        return t;
    }

    public boolean contains(String str) {
        return this.poolMap.containsKey(str);
    }

    public void onStringChanged(String str, T t) {
        if (this.stringLinkLocked) {
            return;
        }
        this.poolMap.updateKey(str, t.getXml(), t);
    }

    public void onStringRemoved(T t) {
        if (this.stringLinkLocked) {
            return;
        }
        this.poolMap.remove(t.getXml(), t);
    }

    public final T getLast() {
        return (T) this.mArrayStrings.getLast();
    }

    public <E extends Block> Iterator<E> getUsers(final Class<E> cls, String str) {
        return new IterableIterator<T, E>(getAll(str)) { // from class: com.reandroid.arsc.pool.StringPool.1
            @Override // com.reandroid.utils.collection.IterableIterator
            public Iterator<E> iterator(T t) {
                return t.getUsers(cls);
            }
        };
    }

    public final Iterator<T> getAll(String str) {
        ensureStringLinkUnlockedInternal();
        MultiMap<String, T> multiMap = this.poolMap;
        if (str == null) {
            return FilterIterator.m191of(multiMap.getAll(StringsUtil.EMPTY), new Predicate() { // from class: com.reandroid.arsc.pool.StringPool$$ExternalSyntheticLambda1
                @Override // java.util.function.Predicate
                public final boolean test(Object obj) {
                    return ((StringItem) obj).isNull();
                }
            });
        }
        return multiMap.getAll(str);
    }

    public final T get(String str, Predicate<? super T> predicate) {
        ensureStringLinkUnlockedInternal();
        if (str == null) {
            str = StringsUtil.EMPTY;
        }
        return this.poolMap.get(str, predicate);
    }

    public final T getString(String str) {
        return (T) CollectionUtil.getFirst(getAll(str));
    }

    public T getOrCreate(final String str) {
        ensureStringLinkUnlockedInternal();
        T t = get(str, new Predicate() { // from class: com.reandroid.arsc.pool.StringPool$$ExternalSyntheticLambda3
            @Override // java.util.function.Predicate
            public final boolean test(Object obj) {
                boolean equalsValue;
                equalsValue = ((StringItem) obj).equalsValue(str);
                return equalsValue;
            }
        });
        return t == null ? createNewString(str) : t;
    }

    public T getOrCreate(StyleDocument styleDocument) {
        ensureStringLinkUnlockedInternal();
        T t = get(styleDocument.getXml(), new Predicate() { // from class: com.reandroid.arsc.pool.StringPool$$ExternalSyntheticLambda7
            @Override // java.util.function.Predicate
            public final boolean test(Object obj) {
                return ((StringItem) obj).hasStyle();
            }
        });
        if (t != null) {
            return t;
        }
        T createNewString = createNewString();
        createNewString.set(styleDocument);
        return createNewString;
    }

    public T getOrCreate(JSONObject jSONObject) {
        ensureStringLinkUnlockedInternal();
        if (jSONObject.optJSONObject(StringItem.NAME_style) != null) {
            T createNewString = createNewString();
            createNewString.set(jSONObject);
            StyleDocument styleDocument = createNewString.getStyleDocument();
            if (styleDocument != null) {
                T string = getString(styleDocument.getXml());
                if (string == null) {
                    return createNewString;
                }
                if (createNewString.hasReference()) {
                    createNewString.set(null);
                    createNewString.setNull(true);
                }
                return string;
            }
        }
        return getOrCreate(jSONObject.getString(StringItem.NAME_string));
    }

    public T createNewString(String str) {
        T createNewString = createNewString();
        createNewString.set(str);
        return createNewString;
    }

    public T createNewString() {
        return (T) this.mArrayStrings.createNext();
    }

    public final int countStyles() {
        return this.mArrayStyles.size();
    }

    public boolean isUtf8() {
        return getHeaderBlock().isUtf8();
    }

    public void setUtf8(boolean z) {
        getHeaderBlock().setUtf8(z);
    }

    public String getEncoding() {
        if (isUtf8()) {
            return "utf-8";
        }
        return "utf-16";
    }

    public void setEncoding(String str) {
        setUtf8((str == null || StringsUtil.toLowercase(str).startsWith("utf-16")) ? false : true);
    }

    @Override // com.reandroid.arsc.base.BlockContainer
    protected void onPreRefresh() {
        super.onPreRefresh();
        ensureStringLinkUnlockedInternal();
    }

    @Override // com.reandroid.arsc.chunk.Chunk
    public void onChunkLoaded() {
        linkStylesInternal();
        reloadPoolMap();
    }

    public void onSortedInternal() {
        getStyleArray().sort();
    }

    @Override // com.reandroid.arsc.base.BlockContainer, com.reandroid.arsc.base.Block
    public byte[] getBytes() {
        BytesOutputStream bytesOutputStream = new BytesOutputStream(getHeaderBlock().getChunkSize());
        try {
            writeBytes(bytesOutputStream);
            bytesOutputStream.close();
        } catch (IOException unused) {
        }
        return bytesOutputStream.toByteArray();
    }

    /* JADX WARN: Can't rename method to resolve collision */
    @Override // com.reandroid.json.JSONConvert
    public JSONArray toJson() {
        return getStringsArray().toJson();
    }

    @Override // com.reandroid.json.JSONConvert
    public void fromJson(JSONArray jSONArray) {
        if (jSONArray == null) {
            return;
        }
        getStringsArray().fromJson(jSONArray);
        refresh();
    }

    private boolean containsInternal(final T t) {
        return this.poolMap.containsValue(t.getXml(), new Predicate() { // from class: com.reandroid.arsc.pool.StringPool$$ExternalSyntheticLambda6
            @Override // java.util.function.Predicate
            public final boolean test(Object obj) {
                return StringPool.lambda$containsInternal$4(StringItem.this, (StringItem) obj);
            }
        });
    }

    static /* synthetic */ boolean lambda$containsInternal$4(StringItem stringItem, StringItem stringItem2) {
        return stringItem2.compareTo(stringItem) == 0;
    }

    public void merge(StringPool<T> stringPool) {
        if (stringPool == null || stringPool == this || stringPool.isEmpty()) {
            return;
        }
        ensureStringLinkUnlockedInternal();
        Iterator<T> it = stringPool.iterator();
        while (it.hasNext()) {
            T next = it.next();
            if (!containsInternal(next)) {
                createNewString().merge(next);
            }
        }
    }
}
