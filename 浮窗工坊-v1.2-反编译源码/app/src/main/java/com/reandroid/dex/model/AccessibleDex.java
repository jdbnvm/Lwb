package com.reandroid.dex.model;

import com.reandroid.dex.program.AccessibleProgram;

/* loaded from: classes2.dex */
public interface AccessibleDex extends AnnotatedDex, AccessibleProgram {
    @Override // com.reandroid.dex.model.AnnotatedDex
    AccessibleProgram getProgramElement();

    @Override // com.reandroid.dex.program.AccessibleItem
    default int getAccessFlagsValue() {
        return getProgramElement().getAccessFlagsValue();
    }

    @Override // com.reandroid.dex.program.AccessibleItem
    default void setAccessFlagsValue(int i) {
        getProgramElement().setAccessFlagsValue(i);
    }
}
