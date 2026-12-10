package com.reandroid.dex.reference;

import com.reandroid.arsc.p011io.BlockReader;
import com.reandroid.dex.base.Ule128Item;
import com.reandroid.dex.key.Key;
import com.reandroid.dex.p012id.IdItem;
import com.reandroid.dex.sections.SectionType;
import java.io.IOException;

/* loaded from: classes2.dex */
public class Ule128IdItemReference<T extends IdItem> extends Ule128Item implements IdReference<T> {
    private T item;
    private final SectionType<T> sectionType;
    private final int usageType;

    public Ule128IdItemReference(SectionType<T> sectionType, int i) {
        this.sectionType = sectionType;
        this.usageType = i;
    }

    @Override // com.reandroid.dex.reference.DexReference
    public T getItem() {
        return this.item;
    }

    @Override // com.reandroid.dex.reference.DexReference
    public void setItem(T t) {
        int i;
        if (t != null) {
            i = t.getIdx();
            t.addUsageType(this.usageType);
        } else {
            i = 0;
        }
        this.item = t;
        set(i);
    }

    public Key getKey() {
        T item = getItem();
        if (item != null) {
            return item.getKey();
        }
        return null;
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // com.reandroid.dex.key.KeyReference
    public void setKey(Key key) {
        setItem((Ule128IdItemReference<T>) getPool(getSectionType()).getOrCreate(key));
    }

    @Override // com.reandroid.dex.reference.DexReference
    public SectionType<T> getSectionType() {
        return this.sectionType;
    }

    @Override // com.reandroid.dex.reference.DexReference
    public void pullItem() {
        this.item = (T) getSectionItem(getSectionType(), get());
        updateItemUsage();
    }

    @Override // com.reandroid.arsc.base.BlockRefresh
    public void refresh() {
        T item = getItem();
        if (item != null) {
            item = (T) item.getReplace();
        }
        checkNonNullItem(item);
        if (item != null) {
            set(item.getIdx());
        }
        this.item = item;
        updateItemUsage();
    }

    private void updateItemUsage() {
        T t = this.item;
        if (t != null) {
            t.addUsageType(this.usageType);
        }
    }

    @Override // com.reandroid.dex.base.Le128, com.reandroid.arsc.item.BlockItem, com.reandroid.arsc.base.Block
    public void onReadBytes(BlockReader blockReader) throws IOException {
        super.onReadBytes(blockReader);
        pullItem();
    }

    @Override // com.reandroid.dex.base.Le128
    public String toString() {
        T t = this.item;
        if (t != null) {
            return t.toString();
        }
        return getSectionType().getName() + ": " + get();
    }
}
