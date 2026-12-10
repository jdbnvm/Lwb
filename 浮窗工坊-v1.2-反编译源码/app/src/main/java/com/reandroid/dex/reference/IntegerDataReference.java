package com.reandroid.dex.reference;

import com.reandroid.arsc.base.Block;
import com.reandroid.arsc.item.IntegerItem;
import com.reandroid.arsc.p011io.BlockReader;
import com.reandroid.dex.base.DexException;
import com.reandroid.dex.common.SectionTool;
import com.reandroid.dex.data.DataItem;
import com.reandroid.dex.key.Key;
import com.reandroid.dex.sections.SectionType;
import java.io.IOException;

/* loaded from: classes2.dex */
public class IntegerDataReference<T extends DataItem> extends IntegerItem implements DataReference<T> {
    private T item;
    private final SectionType<T> sectionType;
    private final int usageType;

    public IntegerDataReference(SectionType<T> sectionType, int i) {
        this.sectionType = sectionType;
        this.usageType = i;
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // com.reandroid.dex.reference.DexReference
    public T getItem() {
        DataItem dataItem;
        T t = this.item;
        if (t == null || (dataItem = (DataItem) t.getReplace()) == t) {
            return t;
        }
        setItem((IntegerDataReference<T>) dataItem);
        return this.item;
    }

    @Override // com.reandroid.dex.reference.DexReference
    public void setItem(T t) {
        int offset = t != null ? t.getOffset() : 0;
        this.item = t;
        set(offset);
        updateItemUsage();
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // com.reandroid.dex.key.KeyReference
    public void setKey(Key key) {
        setItem((IntegerDataReference<T>) getSectionTool().getOrCreateSectionItem(getSectionType(), key));
    }

    @Override // com.reandroid.dex.key.KeyItem
    public Key getKey() {
        T item = getItem();
        if (item != null) {
            return item.getKey();
        }
        return null;
    }

    @Override // com.reandroid.dex.reference.DexReference
    public SectionType<T> getSectionType() {
        return this.sectionType;
    }

    @Override // com.reandroid.dex.reference.DexReference
    public void pullItem() {
        this.item = (T) getSectionTool().getSectionItem(getSectionType(), get());
        updateItemUsage();
    }

    SectionTool getSectionTool() {
        return (SectionTool) getParentInstance(SectionTool.class);
    }

    @Override // com.reandroid.arsc.base.BlockRefresh
    public void refresh() {
        int i;
        T item = getItem();
        if (item != null) {
            i = item.getIdx();
            if (i == 0) {
                throw new DexException("Invalid reference: " + item);
            }
        } else {
            i = 0;
        }
        this.item = item;
        set(i);
        updateItemUsage();
    }

    private void updateItemUsage() {
        T t = this.item;
        if (t != null) {
            t.addUsageType(this.usageType);
            t.addUniqueUser(this);
        }
    }

    public void replaceKeys(Key key, Key key2) {
        Key replaceKey;
        Key key3 = getKey();
        if (key3 == null || key3 == (replaceKey = key3.replaceKey(key, key2))) {
            return;
        }
        setKey(replaceKey);
    }

    @Override // com.reandroid.dex.common.EditableItem
    public void editInternal(Block block) {
        T uniqueItem = getUniqueItem();
        if (uniqueItem != null) {
            uniqueItem.editInternal(this);
        }
    }

    public T getUniqueItem() {
        T item = getItem();
        return (item == null || !item.isSharedItem(this)) ? item : createNewCopy();
    }

    private T createNewCopy() {
        T t = (T) getSectionTool().createSectionItem(getSectionType());
        copyToIfPresent(t);
        setItem((IntegerDataReference<T>) t);
        return t;
    }

    private void copyToIfPresent(T t) {
        T item = getItem();
        if (item != null) {
            t.copyFrom(item);
        }
    }

    @Override // com.reandroid.dex.reference.DataReference
    public T getOrCreate() {
        T item = getItem();
        if (item != null) {
            return item;
        }
        T t = (T) getSectionTool().createSectionItem(getSectionType());
        setItem((IntegerDataReference<T>) t);
        return t;
    }

    @Override // com.reandroid.dex.reference.DataReference
    public void unlink() {
        this.item = null;
        set(0);
    }

    @Override // com.reandroid.arsc.item.BlockItem, com.reandroid.arsc.base.Block
    public void onReadBytes(BlockReader blockReader) throws IOException {
        super.onReadBytes(blockReader);
        pullItem();
    }

    @Override // com.reandroid.arsc.item.IntegerItem
    public String toString() {
        T t = this.item;
        if (t != null) {
            return get() + ":" + t.toString();
        }
        return getSectionType().getName() + ": " + get();
    }
}
