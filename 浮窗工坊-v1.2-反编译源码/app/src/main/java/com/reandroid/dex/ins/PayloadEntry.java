package com.reandroid.dex.ins;

import com.reandroid.arsc.item.IntegerReference;
import com.reandroid.dex.smali.SmaliFormat;

/* loaded from: classes2.dex */
public interface PayloadEntry extends IntegerReference, SmaliFormat {
    int getIndex();

    PayloadData<?> getOwnerInstruction();
}
