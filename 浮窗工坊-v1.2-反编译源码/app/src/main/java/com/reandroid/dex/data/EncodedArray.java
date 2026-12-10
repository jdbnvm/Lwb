package com.reandroid.dex.data;

import com.reandroid.arsc.base.Block;
import com.reandroid.arsc.base.Creator;
import com.reandroid.arsc.container.BlockList;
import com.reandroid.arsc.p011io.BlockReader;
import com.reandroid.dex.base.Ule128Item;
import com.reandroid.dex.key.ArrayKey;
import com.reandroid.dex.key.ArrayValueKey;
import com.reandroid.dex.key.Key;
import com.reandroid.dex.key.KeyReference;
import com.reandroid.dex.p012id.IdItem;
import com.reandroid.dex.sections.SectionType;
import com.reandroid.dex.value.DexValueBlock;
import com.reandroid.dex.value.DexValueType;
import com.reandroid.dex.value.NullValue;
import com.reandroid.dex.value.SectionValue;
import com.reandroid.utils.ObjectsUtil;
import com.reandroid.utils.collection.InstanceIterator;
import com.reandroid.utils.collection.IterableIterator;
import java.io.IOException;
import java.util.Iterator;
import java.util.function.Predicate;

/* loaded from: classes2.dex */
public class EncodedArray extends DataItem implements KeyReference, Iterable<DexValueBlock<?>> {
    private static final Creator<DexValueBlock<?>> CREATOR = new Creator() { // from class: com.reandroid.dex.data.EncodedArray$$ExternalSyntheticLambda0
        @Override // com.reandroid.arsc.base.Creator, com.reandroid.arsc.base.BlockCreator
        public final Block newInstance() {
            DexValueBlock dexValueBlock;
            dexValueBlock = NullValue.PLACE_HOLDER;
            return dexValueBlock;
        }
    };
    private final BlockList<DexValueBlock<?>> valueList;
    private final Ule128Item valuesCountReference;

    public EncodedArray() {
        super(2);
        Ule128Item ule128Item = new Ule128Item();
        this.valuesCountReference = ule128Item;
        BlockList<DexValueBlock<?>> blockList = new BlockList<>();
        this.valueList = blockList;
        blockList.setCreator(CREATOR);
        addChildBlock(0, ule128Item);
        addChildBlock(1, blockList);
    }

    @Override // com.reandroid.dex.data.DataItem, com.reandroid.dex.common.SectionItem, com.reandroid.dex.key.KeyItem
    public ArrayValueKey getKey() {
        int size = size();
        Key[] keyArr = new Key[size];
        for (int i = 0; i < size; i++) {
            keyArr[i] = get(i).getKey();
        }
        return (ArrayValueKey) checkKey(ArrayValueKey.m136of(keyArr));
    }

    @Override // com.reandroid.dex.key.KeyReference
    public void setKey(Key key) {
        ArrayKey arrayKey = (ArrayKey) key;
        clear();
        int size = arrayKey.size();
        for (int i = 0; i < size; i++) {
            add(arrayKey.get(i));
        }
    }

    @Override // com.reandroid.dex.common.SectionItem
    public SectionType<EncodedArray> getSectionType() {
        return SectionType.ENCODED_ARRAY;
    }

    public DexValueBlock<?> get(int i) {
        return getValueList().get(i);
    }

    public Key getValueKey(int i) {
        DexValueBlock<?> dexValueBlock = get(i);
        if (dexValueBlock != null) {
            return dexValueBlock.getKey();
        }
        return null;
    }

    public <T1 extends IdItem> SectionValue<T1> getOrCreate(SectionType<T1> sectionType, int i) {
        return (SectionValue) getOrCreate(DexValueType.get(sectionType), i);
    }

    public <T1 extends DexValueBlock<?>> T1 getOrCreate(DexValueType<T1> dexValueType, int i) {
        BlockList<DexValueBlock<?>> valueList = getValueList();
        valueList.ensureSize(i + 1);
        T1 t1 = (T1) valueList.get(i);
        if (t1 != null && t1 != NullValue.PLACE_HOLDER && t1.getValueType() == dexValueType) {
            return t1;
        }
        T1 newInstance = dexValueType.newInstance();
        valueList.set(i, newInstance);
        return newInstance;
    }

    public int size() {
        return getValueList().getCount();
    }

    public void add(Key key) {
        DexValueBlock<?> newInstance = DexValueType.forKey(key).newInstance();
        add(newInstance);
        newInstance.setKey(key);
    }

    public void add(DexValueBlock<?> dexValueBlock) {
        getValueList().add(dexValueBlock);
    }

    public boolean remove(int i) {
        return getValueList().remove(i) != null;
    }

    public boolean remove(DexValueBlock<?> dexValueBlock) {
        return getValueList().remove((BlockList<DexValueBlock<?>>) dexValueBlock);
    }

    public boolean removeIf(Predicate<? super DexValueBlock<?>> predicate) {
        return getValueList().removeIf(predicate);
    }

    public void set(int i, DexValueBlock<?> dexValueBlock) {
        ensureSize(i + 1);
        getValueList().set(i, dexValueBlock);
    }

    public void clear() {
        getValueList().clearChildes();
    }

    public void ensureSize(int i) {
        if (i > size()) {
            setSize(i);
        }
    }

    public void setSize(int i) {
        if (i < 0) {
            throw new IndexOutOfBoundsException("Invalid size: " + i);
        }
        this.valuesCountReference.set(i);
        BlockList<DexValueBlock<?>> valueList = getValueList();
        if (i == 0) {
            valueList.setSize(0);
            return;
        }
        int size = valueList.size();
        if (i <= size) {
            if (i < size) {
                valueList.setSize(i);
            }
        } else {
            NullValue nullValue = NullValue.PLACE_HOLDER;
            int i2 = i - size;
            valueList.ensureCapacity(i2);
            for (int i3 = 0; i3 < i2; i3++) {
                valueList.add(nullValue);
            }
        }
    }

    @Override // java.lang.Iterable
    public Iterator<DexValueBlock<?>> iterator() {
        return getValueList().iterator();
    }

    public <T1 extends DexValueBlock<?>> Iterator<T1> iterator(Class<T1> cls) {
        return InstanceIterator.m194of(iterator(), cls);
    }

    public <T1 extends DexValueBlock<?>> Iterator<T1> iterator(Class<T1> cls, Predicate<? super T1> predicate) {
        return InstanceIterator.m195of(iterator(), cls, predicate);
    }

    public Iterator<DexValueBlock<?>> iterator(int i, int i2) {
        return getValueList().iterator(i, i2);
    }

    public Iterator<DexValueBlock<?>> clonedIterator() {
        return getValueList().clonedIterator();
    }

    private BlockList<DexValueBlock<?>> getValueList() {
        return this.valueList;
    }

    @Override // com.reandroid.dex.common.SectionItemContainer, com.reandroid.arsc.item.BlockItem, com.reandroid.arsc.base.Block
    public void onReadBytes(BlockReader blockReader) throws IOException {
        this.valuesCountReference.onReadBytes(blockReader);
        BlockList<DexValueBlock<?>> valueList = getValueList();
        int i = this.valuesCountReference.get();
        valueList.ensureCapacity(i);
        for (int i2 = 0; i2 < i; i2++) {
            DexValueBlock<?> create = DexValueType.create(blockReader);
            valueList.add(create);
            create.onReadBytes(blockReader);
        }
    }

    @Override // com.reandroid.dex.data.DataItem, com.reandroid.dex.common.SectionItemContainer
    protected void onRefreshed() {
        super.onRefreshed();
        this.valuesCountReference.set(size());
    }

    @Override // com.reandroid.dex.data.DataItem, com.reandroid.dex.common.IdUsageIterator
    public Iterator<IdItem> usedIds() {
        return new IterableIterator<DexValueBlock<?>, IdItem>(iterator()) { // from class: com.reandroid.dex.data.EncodedArray.1
            @Override // com.reandroid.utils.collection.IterableIterator
            public Iterator<IdItem> iterator(DexValueBlock<?> dexValueBlock) {
                return dexValueBlock.usedIds();
            }
        };
    }

    @Override // com.reandroid.dex.data.DataItem
    public void copyFrom(DataItem dataItem) {
        merge((EncodedArray) dataItem);
    }

    public void merge(EncodedArray encodedArray) {
        int size = encodedArray.size();
        getValueList().ensureCapacity(size);
        for (int i = 0; i < size; i++) {
            DexValueBlock<?> dexValueBlock = encodedArray.get(i);
            getOrCreate(dexValueBlock.getValueType(), i).merge(dexValueBlock);
        }
    }

    public int hashCode() {
        int size = size();
        int i = 1;
        for (int i2 = 0; i2 < size; i2++) {
            i = (i * 31) + get(i2).hashCode();
        }
        return i;
    }

    public boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (obj == null || getClass() != obj.getClass()) {
            return false;
        }
        EncodedArray encodedArray = (EncodedArray) obj;
        int size = size();
        if (size != encodedArray.size()) {
            return false;
        }
        for (int i = 0; i < size; i++) {
            if (!ObjectsUtil.equals(get(i), encodedArray.get(i))) {
                return false;
            }
        }
        return true;
    }

    public String toString() {
        StringBuilder sb = new StringBuilder("[");
        Iterator<DexValueBlock<?>> it = iterator();
        boolean z = false;
        while (it.hasNext()) {
            if (z) {
                sb.append(", ");
            }
            sb.append(it.next());
            z = true;
        }
        sb.append(']');
        return sb.toString();
    }
}
