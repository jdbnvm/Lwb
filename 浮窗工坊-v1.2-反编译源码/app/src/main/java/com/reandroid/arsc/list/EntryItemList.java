package com.reandroid.arsc.list;

import com.reandroid.arsc.chunk.PackageBlock;
import com.reandroid.arsc.chunk.TypeBlock;
import com.reandroid.arsc.header.TypeHeader;
import com.reandroid.arsc.item.ByteItem;
import com.reandroid.arsc.item.OffsetItem;
import com.reandroid.arsc.pool.SpecStringPool;
import com.reandroid.arsc.pool.TableStringPool;
import com.reandroid.arsc.value.Entry;
import com.reandroid.arsc.value.ValueType;
import com.reandroid.json.JSONArray;
import com.reandroid.json.JSONConvert;
import com.reandroid.json.JSONObject;
import com.reandroid.utils.CompareUtil;
import java.util.Iterator;
import java.util.function.Predicate;

/* loaded from: classes2.dex */
public class EntryItemList extends OffsetBlockList<Entry> implements JSONConvert<JSONArray> {
    private static final Predicate<Entry> NON_NULL_PREDICATE = new Predicate() { // from class: com.reandroid.arsc.list.EntryItemList$$ExternalSyntheticLambda2
        @Override // java.util.function.Predicate
        public final boolean test(Object obj) {
            return EntryItemList.lambda$static$0((Entry) obj);
        }
    };
    private final TypeHeader header;

    public EntryItemList(TypeHeader typeHeader, EntryItemOffsetList entryItemOffsetList) {
        super(typeHeader.getEntriesStart(), entryItemOffsetList, Entry.CREATOR);
        this.header = typeHeader;
        typeHeader.setOffsetTypeChangedListener(new TypeHeader.OffsetTypeChangedListener() { // from class: com.reandroid.arsc.list.EntryItemList$$ExternalSyntheticLambda0
            @Override // com.reandroid.arsc.header.TypeHeader.OffsetTypeChangedListener
            public final void onOffsetTypeChanged(int i) {
                EntryItemList.this.onOffsetTypeChanged(i);
            }
        });
    }

    /* JADX WARN: Multi-variable type inference failed */
    public Entry getEntry(int i) {
        if (isSparse()) {
            i = getEntryIndex(i);
        }
        return (Entry) get(i);
    }

    /* JADX WARN: Multi-variable type inference failed */
    public Entry getOrCreate(int i) {
        Entry entry = getEntry(i);
        if (entry != null) {
            return entry;
        }
        if (isSparse()) {
            return createSparse(i);
        }
        return (Entry) createAt(i);
    }

    /* JADX WARN: Multi-variable type inference failed */
    private Entry createSparse(int i) {
        EntryItemOffsetList offsetReferenceList = getOffsetReferenceList();
        int findSortPoint = offsetReferenceList.findSortPoint(i);
        ((OffsetItem) offsetReferenceList.createAt(findSortPoint)).setIdx(i);
        return (Entry) createAt(findSortPoint);
    }

    public Entry getEntry(String str) {
        TypeBlock typeBlock;
        PackageBlock packageBlock;
        if (str == null || (typeBlock = (TypeBlock) getParentInstance(TypeBlock.class)) == null || (packageBlock = typeBlock.getPackageBlock()) == null) {
            return null;
        }
        Iterator<Entry> entries = packageBlock.getEntries(typeBlock.getTypeName(), str);
        while (entries.hasNext()) {
            Entry next = entries.next();
            if (next.getParentInstance(EntryItemList.class) == this) {
                return next;
            }
        }
        return null;
    }

    public boolean isEmptyEntries() {
        return !iterator(true).hasNext();
    }

    public int countNonNull() {
        return countIf(NON_NULL_PREDICATE);
    }

    public void removeAllNull(int i) {
        trimLastIf(i, new EntryItemList$$ExternalSyntheticLambda1());
    }

    public Boolean hasComplexEntry() {
        Iterator<Entry> it = iterator(true);
        while (it.hasNext()) {
            Entry next = it.next();
            if (next.isComplex()) {
                return true;
            }
            ValueType valueType = next.getResValue().getValueType();
            if (valueType != null && valueType != ValueType.REFERENCE && valueType != ValueType.NULL) {
                return false;
            }
        }
        return null;
    }

    public Iterator<Entry> iterator(boolean z) {
        if (!z) {
            return iterator();
        }
        return iterator(NON_NULL_PREDICATE);
    }

    public int getHighestEntryId() {
        if (isSparse()) {
            return getOffsetReferenceList().getHighestIdx();
        }
        return size() - 1;
    }

    /* JADX WARN: Multi-variable type inference failed */
    public int getEntryId(int i) {
        return isSparse() ? ((OffsetItem) getOffsetReferenceList().get(i)).getIdx() : i;
    }

    public int getEntryIndex(int i) {
        return isSparse() ? getOffsetReferenceList().indexOfIdx(i) : i;
    }

    public boolean isSparse() {
        return getOffsetReferenceList().isSparse();
    }

    public int getOffsetType() {
        return getOffsetReferenceList().getOffsetType();
    }

    public void setOffsetType(int i) {
        this.header.setOffsetType(i);
    }

    public void sort() {
        if (isSparse()) {
            getOffsetReferenceList().sort(CompareUtil.getComparableComparator(), this);
        }
    }

    @Override // com.reandroid.arsc.list.OffsetBlockList
    public EntryItemOffsetList getOffsetReferenceList() {
        return (EntryItemOffsetList) super.getOffsetReferenceList();
    }

    void onOffsetTypeChanged(int i) {
        if (getOffsetReferenceList().setOffsetType(i, this)) {
            buildOffsetList();
        }
    }

    @Override // com.reandroid.arsc.container.BlockList
    public void onPreRemove(Entry entry) {
        entry.setNull(true);
        super.onPreRemove((EntryItemList) entry);
    }

    @Override // com.reandroid.arsc.list.OffsetBlockList, com.reandroid.arsc.container.BlockList
    protected void onRefreshed() {
        super.onRefreshed();
        ByteItem flags = this.header.getFlags();
        flags.set((flags.get() & (-4)) | getOffsetType());
    }

    public void linkTableStringsInternal(TableStringPool tableStringPool) {
        Iterator<Entry> it = iterator(true);
        while (it.hasNext()) {
            it.next().linkTableStringsInternal(tableStringPool);
        }
    }

    public void linkSpecStringsInternal(SpecStringPool specStringPool) {
        Iterator<Entry> it = iterator(true);
        while (it.hasNext()) {
            it.next().linkSpecStringsInternal(specStringPool);
        }
    }

    public void merge(EntryItemList entryItemList) {
        if (entryItemList == null || entryItemList == this) {
            return;
        }
        Iterator<Entry> it = entryItemList.iterator(true);
        while (it.hasNext()) {
            Entry next = it.next();
            getOrCreate(next.getId()).merge(next);
        }
        buildOffsetList();
    }

    /* JADX WARN: Can't rename method to resolve collision */
    @Override // com.reandroid.json.JSONConvert
    public JSONArray toJson() {
        JSONArray jSONArray = new JSONArray(size());
        Iterator<Entry> it = iterator(true);
        while (it.hasNext()) {
            JSONObject json = it.next().toJson();
            if (json != null) {
                jSONArray.put(json);
            }
        }
        return jSONArray;
    }

    @Override // com.reandroid.json.JSONConvert
    public void fromJson(JSONArray jSONArray) {
        clear();
        if (jSONArray != null) {
            int length = jSONArray.length();
            if (!isSparse()) {
                setSize(length);
            }
            for (int i = 0; i < length; i++) {
                JSONObject jSONObject = jSONArray.getJSONObject(i);
                getOrCreate(jSONObject.getInt("id")).fromJson(jSONObject);
            }
        }
        buildOffsetList();
    }

    static /* synthetic */ boolean lambda$static$0(Entry entry) {
        return !entry.isNull();
    }
}
