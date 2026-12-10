package com.reandroid.dex.header;

import com.reandroid.arsc.base.BlockRefresh;
import com.reandroid.arsc.item.IntegerReference;
import com.reandroid.dex.sections.DexContainerBlock;

/* loaded from: classes2.dex */
public class DexContainerInfo extends CountAndOffsetV41 implements BlockRefresh {
    public int getFileSize() {
        return getCount();
    }

    public void setFileSize(int i) {
        super.setCount(i);
    }

    public IntegerReference getOffsetReference() {
        return getSecond();
    }

    @Override // com.reandroid.arsc.base.BlockRefresh
    public void refresh() {
        DexContainerBlock dexContainerBlock;
        if (isNull() || (dexContainerBlock = (DexContainerBlock) getParentInstance(DexContainerBlock.class)) == null) {
            return;
        }
        setFileSize(dexContainerBlock.getFileSize());
        setOffset(((DexHeader) getParentInstance(DexHeader.class)).getOffset());
    }

    @Override // com.reandroid.dex.base.BlockIntegerPair
    public String toString() {
        if (isNull()) {
            return "(--, --)";
        }
        return super.toString();
    }
}
