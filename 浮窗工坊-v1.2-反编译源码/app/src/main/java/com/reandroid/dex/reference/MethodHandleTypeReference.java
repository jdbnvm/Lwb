package com.reandroid.dex.reference;

import com.reandroid.arsc.item.BlockItem;
import com.reandroid.dex.base.IndirectShort;
import com.reandroid.dex.common.MethodHandleType;
import com.reandroid.dex.p012id.IdItem;
import com.reandroid.dex.sections.SectionType;

/* loaded from: classes2.dex */
public class MethodHandleTypeReference extends IndirectShort {
    public MethodHandleTypeReference(BlockItem blockItem, int i) {
        super(blockItem, i);
    }

    public MethodHandleType getHandleType() {
        return MethodHandleType.valueOf(get());
    }

    public void setMethodHandleType(MethodHandleType methodHandleType) {
        set(methodHandleType.type());
    }

    public SectionType<IdItem> getSectionType() {
        MethodHandleType handleType = getHandleType();
        if (handleType == null) {
            return null;
        }
        if (handleType.isField()) {
            return SectionType.FIELD_ID;
        }
        return SectionType.METHOD_ID;
    }

    @Override // com.reandroid.dex.base.IndirectShort
    public String toString() {
        MethodHandleType handleType = getHandleType();
        if (handleType == null) {
            return "unknown: " + get();
        }
        return handleType.name();
    }
}
