package com.reandroid.arsc.base;

import com.reandroid.arsc.item.IntegerReference;
import com.reandroid.arsc.p011io.BlockReader;
import java.io.IOException;

/* loaded from: classes2.dex */
public interface OffsetSupplier {
    IntegerReference getOffsetReference();

    void readBytes(BlockReader blockReader) throws IOException;
}
