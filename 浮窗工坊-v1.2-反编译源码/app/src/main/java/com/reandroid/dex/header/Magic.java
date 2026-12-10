package com.reandroid.dex.header;

import com.reandroid.arsc.item.ByteArray;
import com.reandroid.arsc.p011io.BlockReader;
import com.reandroid.utils.HexUtil;
import java.io.IOException;

/* loaded from: classes2.dex */
public class Magic extends HeaderPiece {
    public static final byte[] DEFAULT_BYTES = {100, 101, 120, 10};
    private boolean disableVerification;

    @Override // com.reandroid.dex.header.HeaderPiece, com.reandroid.arsc.item.ByteArray
    public /* bridge */ /* synthetic */ String toString() {
        return super.toString();
    }

    public Magic() {
        super.set((byte[]) DEFAULT_BYTES.clone());
    }

    public void reset() {
        super.set((byte[]) DEFAULT_BYTES.clone());
    }

    public boolean isValid() {
        return ByteArray.equals(getBytesInternal(), DEFAULT_BYTES);
    }

    public boolean isDisableVerification() {
        return this.disableVerification;
    }

    public void setDisableVerification(boolean z) {
        this.disableVerification = z;
    }

    @Override // com.reandroid.arsc.item.BlockItem, com.reandroid.arsc.base.Block
    public void onReadBytes(BlockReader blockReader) throws IOException {
        super.onReadBytes(blockReader);
        if (!isDisableVerification() && !isValid()) {
            throw new IOException("Invalid dex magic: '" + HexUtil.toHexString(getBytesInternal()) + "', expecting '" + HexUtil.toHexString(DEFAULT_BYTES) + "'");
        }
    }
}
