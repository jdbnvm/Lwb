package com.reandroid.archive.block;

import com.reandroid.arsc.item.ByteArray;

/* loaded from: classes2.dex */
public class LengthPrefixedBytes extends LengthPrefixedBlock {
    private final ByteArray byteArray;

    public LengthPrefixedBytes(boolean z) {
        super(1, z);
        ByteArray byteArray = new ByteArray();
        this.byteArray = byteArray;
        addChild(byteArray);
    }

    public ByteArray getByteArray() {
        return this.byteArray;
    }

    @Override // com.reandroid.archive.block.LengthPrefixedBlock
    protected void onSizeLoaded(int i) {
        this.byteArray.setSize(i);
    }
}
