package com.reandroid.dex.header;

import com.reandroid.arsc.base.BlockRefresh;
import com.reandroid.arsc.base.DirectStreamReader;
import com.reandroid.arsc.item.ByteArray;
import com.reandroid.arsc.p011io.BlockReader;
import com.reandroid.utils.HexUtil;
import java.io.IOException;
import java.io.InputStream;

/* loaded from: classes2.dex */
public class UnknownHeaderBytes extends ByteArray implements DirectStreamReader, BlockRefresh {
    @Override // com.reandroid.arsc.item.BlockItem, com.reandroid.arsc.base.Block
    public void onReadBytes(BlockReader blockReader) throws IOException {
        updateSize();
        super.onReadBytes(blockReader);
    }

    @Override // com.reandroid.arsc.item.BlockItem
    public int readBytes(InputStream inputStream) throws IOException {
        updateSize();
        return super.readBytes(inputStream);
    }

    @Override // com.reandroid.arsc.base.BlockRefresh
    public void refresh() {
        updateSize();
    }

    private void updateSize() {
        setSize(computeUnknownSize());
    }

    private int computeUnknownSize() {
        int countBytes;
        DexHeader dexHeader = (DexHeader) getParentInstance(DexHeader.class);
        if (dexHeader != null && (countBytes = (dexHeader.headerSize.get() - dexHeader.countBytes()) - size()) >= 0 && countBytes <= 255) {
            return countBytes;
        }
        return 0;
    }

    @Override // com.reandroid.arsc.item.ByteArray
    public String toString() {
        int size = size();
        if (size > 0 && size <= 32) {
            return "size = " + size + " [" + HexUtil.toHexString(getBytesInternal()) + "]";
        }
        return super.toString();
    }
}
