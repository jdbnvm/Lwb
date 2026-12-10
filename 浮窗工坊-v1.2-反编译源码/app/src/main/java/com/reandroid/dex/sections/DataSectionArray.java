package com.reandroid.dex.sections;

import com.reandroid.arsc.base.Creator;
import com.reandroid.arsc.item.IntegerReference;
import com.reandroid.arsc.p011io.BlockReader;
import com.reandroid.dex.base.IntegerPair;
import com.reandroid.dex.data.DataItem;
import java.io.IOException;

/* loaded from: classes2.dex */
public class DataSectionArray<T extends DataItem> extends SectionArray<T> {
    public DataSectionArray(IntegerPair integerPair, Creator<T> creator) {
        super(integerPair, creator);
    }

    public T getAt(int i) {
        if (i <= 0) {
            return null;
        }
        T binaryOffsetSearch = binaryOffsetSearch(i);
        return binaryOffsetSearch == null ? lazyOffsetSearch(i) : binaryOffsetSearch;
    }

    private T binaryOffsetSearch(int i) {
        int size = size() - 1;
        int i2 = 0;
        while (size >= i2) {
            int i3 = ((size - i2) / 2) + i2;
            T t = (T) get(i3);
            int offset = t.getOffset();
            if (offset == i) {
                return t;
            }
            if (offset < i) {
                i2 = i3 + 1;
            } else {
                size = i3 - 1;
            }
        }
        return null;
    }

    private T lazyOffsetSearch(int i) {
        int size = size();
        for (int i2 = 0; i2 < size; i2++) {
            T t = (T) get(i2);
            if (i == t.getOffset()) {
                return t;
            }
        }
        return null;
    }

    @Override // com.reandroid.dex.base.BlockListArray
    public void readChild(BlockReader blockReader, T t) throws IOException {
        t.setPosition(blockReader.getPosition());
        t.onReadBytes(blockReader);
    }

    @Override // com.reandroid.dex.sections.SectionArray
    public void onPreRemove(T t) {
        super.onPreRemove((DataSectionArray<T>) t);
        IntegerReference offsetReference = t.getOffsetReference();
        if (offsetReference != null) {
            offsetReference.set(0);
        }
    }
}
