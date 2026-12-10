package com.reandroid.dex.dexopt;

import com.reandroid.arsc.item.IntegerReference;
import com.reandroid.arsc.item.StringBlock;
import com.reandroid.arsc.p011io.BlockReader;
import java.io.IOException;
import java.nio.charset.StandardCharsets;

/* loaded from: classes2.dex */
public class ProfString extends StringBlock {
    private final IntegerReference lengthReference;

    public ProfString(IntegerReference integerReference) {
        this.lengthReference = integerReference;
    }

    @Override // com.reandroid.arsc.item.BlockItem, com.reandroid.arsc.base.Block
    public void onReadBytes(BlockReader blockReader) throws IOException {
        setBytesLength(this.lengthReference.get(), false);
        super.onReadBytes(blockReader);
    }

    @Override // com.reandroid.arsc.item.StringBlock
    protected void onStringChanged(String str, String str2) {
        super.onStringChanged(str, str2);
        this.lengthReference.set(countBytes());
    }

    @Override // com.reandroid.arsc.item.StringBlock
    protected String decodeString(byte[] bArr) {
        return new String(bArr, 0, bArr.length, StandardCharsets.UTF_8);
    }

    @Override // com.reandroid.arsc.item.StringBlock
    protected byte[] encodeString(String str) {
        return str.getBytes(StandardCharsets.UTF_8);
    }
}
