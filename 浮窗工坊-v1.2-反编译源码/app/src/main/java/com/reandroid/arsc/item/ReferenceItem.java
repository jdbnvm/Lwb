package com.reandroid.arsc.item;

import com.reandroid.arsc.base.Block;

/* loaded from: classes2.dex */
public interface ReferenceItem extends IntegerReference {
    <T1 extends Block> T1 getReferredParent(Class<T1> cls);
}
