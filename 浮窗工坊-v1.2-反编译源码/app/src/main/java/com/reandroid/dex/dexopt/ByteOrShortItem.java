package com.reandroid.dex.dexopt;

import com.reandroid.arsc.base.Block;
import com.reandroid.arsc.item.BlockItem;
import com.reandroid.arsc.item.BooleanReference;
import com.reandroid.arsc.item.IntegerReference;
import com.reandroid.arsc.p011io.BlockReader;
import java.io.IOException;
import kotlin.UByte;

/* loaded from: classes2.dex */
public class ByteOrShortItem extends BlockItem implements IntegerReference {
    private final BooleanReference is_byte;

    public ByteOrShortItem(BooleanReference booleanReference) {
        super(2);
        this.is_byte = booleanReference;
    }

    @Override // com.reandroid.arsc.item.IntegerReference
    public int get() {
        byte[] bytesInternal = getBytesInternal();
        if (this.is_byte.get()) {
            return bytesInternal[0] & UByte.MAX_VALUE;
        }
        return Block.getShortUnsigned(bytesInternal, 0);
    }

    @Override // com.reandroid.arsc.item.IntegerReference
    public void set(int i) {
        boolean z = this.is_byte.get();
        setBytesLength(z ? 1 : 2, false);
        byte[] bytesInternal = getBytesInternal();
        if (z) {
            bytesInternal[0] = (byte) i;
        } else {
            Block.putShort(bytesInternal, 0, i);
        }
    }

    @Override // com.reandroid.arsc.item.BlockItem, com.reandroid.arsc.base.Block
    public void onReadBytes(BlockReader blockReader) throws IOException {
        setBytesLength(this.is_byte.get() ? 1 : 2, false);
        super.onReadBytes(blockReader);
    }

    public String toString() {
        return Integer.toString(get());
    }
}
