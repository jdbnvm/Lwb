package com.reandroid.dex.sections;

import com.reandroid.arsc.item.IntegerReference;
import com.reandroid.arsc.item.NumberIntegerReference;
import com.reandroid.dex.base.IntegerPair;
import com.reandroid.dex.base.ParallelIntegerPair;
import com.reandroid.dex.base.ParallelReference;
import com.reandroid.dex.sections.SpecialItem;

/* loaded from: classes2.dex */
public class SpecialSectionArray<T extends SpecialItem> extends SectionArray<T> {
    public SpecialSectionArray(IntegerReference integerReference, SectionType<T> sectionType) {
        this(IntegerPair.m109of(new NumberIntegerReference(), new ParallelReference(integerReference)), sectionType);
    }

    public SpecialSectionArray(IntegerPair integerPair, SectionType<T> sectionType) {
        super(new ParallelIntegerPair(integerPair), sectionType.getCreator());
    }

    @Override // com.reandroid.arsc.container.BlockList
    public boolean add(T t) {
        boolean add = super.add((SpecialSectionArray<T>) t);
        updateCount();
        return add;
    }

    @Override // com.reandroid.arsc.container.BlockList
    public void add(int i, T t) {
        super.add(i, (int) t);
        updateCount();
    }

    @Override // com.reandroid.dex.base.BlockListArray
    public ParallelIntegerPair getCountAndOffset() {
        return (ParallelIntegerPair) super.getCountAndOffset();
    }
}
