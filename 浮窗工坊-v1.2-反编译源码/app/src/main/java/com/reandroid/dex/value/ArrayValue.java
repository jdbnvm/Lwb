package com.reandroid.dex.value;

import com.reandroid.dex.data.EncodedArray;
import com.reandroid.dex.key.ArrayValueKey;
import com.reandroid.dex.key.Key;
import com.reandroid.dex.key.TypeKey;
import com.reandroid.dex.p012id.IdItem;
import com.reandroid.dex.smali.SmaliWriter;
import com.reandroid.dex.smali.model.SmaliValue;
import com.reandroid.dex.smali.model.SmaliValueArray;
import com.reandroid.utils.collection.IterableIterator;
import java.io.IOException;
import java.util.Iterator;
import java.util.function.Predicate;

/* loaded from: classes2.dex */
public class ArrayValue extends DexValueBlock<EncodedArray> implements Iterable<DexValueBlock<?>> {
    public ArrayValue() {
        super(new EncodedArray(), DexValueType.ARRAY);
    }

    public Key getKey(int i) {
        DexValueBlock<?> dexValueBlock = get(i);
        if (dexValueBlock != null) {
            return dexValueBlock.getKey();
        }
        return null;
    }

    public DexValueBlock<?> get(int i) {
        return getValueContainer().get(i);
    }

    public int size() {
        return getValueContainer().size();
    }

    public void add(DexValueBlock<?> dexValueBlock) {
        getValueContainer().add(dexValueBlock);
    }

    public boolean remove(int i) {
        return getValueContainer().remove(i);
    }

    public boolean remove(DexValueBlock<?> dexValueBlock) {
        return getValueContainer().remove(dexValueBlock);
    }

    public boolean removeIf(Predicate<? super DexValueBlock<?>> predicate) {
        return getValueContainer().removeIf(predicate);
    }

    public <T1 extends DexValueBlock<?>> T1 createNext(DexValueType<T1> dexValueType) {
        T1 newInstance = dexValueType.newInstance();
        add(newInstance);
        return newInstance;
    }

    public void clear() {
        getValueContainer().clear();
    }

    @Override // java.lang.Iterable
    public Iterator<DexValueBlock<?>> iterator() {
        return getValueContainer().iterator();
    }

    public <T1 extends DexValueBlock<?>> Iterator<T1> iterator(Class<T1> cls) {
        return getValueContainer().iterator(cls);
    }

    public <T1 extends DexValueBlock<?>> Iterator<T1> iterator(Class<T1> cls, Predicate<? super T1> predicate) {
        return getValueContainer().iterator(cls, predicate);
    }

    public Iterator<DexValueBlock<?>> clonedIterator() {
        return getValueContainer().clonedIterator();
    }

    @Override // com.reandroid.dex.value.DexValueBlock
    public DexValueType<?> getValueType() {
        return DexValueType.ARRAY;
    }

    @Override // com.reandroid.dex.value.DexValueBlock
    public Iterator<IdItem> usedIds() {
        return new IterableIterator<DexValueBlock<?>, IdItem>(iterator()) { // from class: com.reandroid.dex.value.ArrayValue.1
            @Override // com.reandroid.utils.collection.IterableIterator
            public Iterator<IdItem> iterator(DexValueBlock<?> dexValueBlock) {
                return dexValueBlock.usedIds();
            }
        };
    }

    @Override // com.reandroid.dex.value.DexValueBlock
    public void replaceKeys(Key key, Key key2) {
        Iterator<DexValueBlock<?>> it = iterator();
        while (it.hasNext()) {
            it.next().replaceKeys(key, key2);
        }
    }

    @Override // com.reandroid.dex.value.DexValueBlock, com.reandroid.dex.key.KeyItem
    public ArrayValueKey getKey() {
        return getValueContainer().getKey();
    }

    @Override // com.reandroid.dex.value.DexValueBlock, com.reandroid.dex.key.KeyReference
    public void setKey(Key key) {
        getValueContainer().setKey(key);
    }

    @Override // com.reandroid.dex.value.DexValueBlock
    public void merge(DexValueBlock<?> dexValueBlock) {
        super.merge(dexValueBlock);
        getValueContainer().merge(((ArrayValue) dexValueBlock).getValueContainer());
    }

    @Override // com.reandroid.dex.value.DexValueBlock
    public void fromSmali(SmaliValue smaliValue) {
        Iterator<SmaliValue> it = ((SmaliValueArray) smaliValue).iterator();
        while (it.hasNext()) {
            SmaliValue next = it.next();
            createNext(next.getValueType()).fromSmali(next);
        }
    }

    @Override // com.reandroid.dex.value.DexValueBlock
    public TypeKey getDataTypeKey() {
        DexValueBlock<?> dexValueBlock = get(0);
        if (dexValueBlock != null) {
            TypeKey dataTypeKey = dexValueBlock.getDataTypeKey();
            return dataTypeKey.setArrayDimension(dataTypeKey.getArrayDimension() + 1);
        }
        return TypeKey.OBJECT.setArrayDimension(1);
    }

    @Override // com.reandroid.dex.value.DexValueBlock, com.reandroid.dex.smali.SmaliFormat
    public void append(SmaliWriter smaliWriter) throws IOException {
        smaliWriter.append('{');
        smaliWriter.indentPlus();
        int size = size();
        for (int i = 0; i < size; i++) {
            if (i != 0) {
                smaliWriter.append(',');
            }
            smaliWriter.newLine();
            get(i).append(smaliWriter);
        }
        smaliWriter.indentMinus();
        if (size > 0) {
            smaliWriter.newLine();
        }
        smaliWriter.append('}');
    }
}
