package com.reandroid.arsc.list;

import com.reandroid.arsc.item.IntegerReference;
import com.reandroid.arsc.item.StringItem;
import com.reandroid.arsc.item.StyleItem;
import com.reandroid.arsc.pool.StringPool;
import com.reandroid.utils.CompareUtil;
import java.util.Comparator;
import java.util.Iterator;
import java.util.function.Predicate;

/* loaded from: classes2.dex */
public class StyleItemList extends OffsetBlockList<StyleItem> {
    private boolean stringsLinked;

    public StyleItemList(IntegerReference integerReference, OffsetReferenceList<?> offsetReferenceList) {
        super(integerReference, offsetReferenceList, StyleItem.CREATOR);
    }

    public boolean sort() {
        return sort(CompareUtil.getComparableComparator());
    }

    @Override // com.reandroid.arsc.container.BlockList
    public boolean sort(Comparator<? super StyleItem> comparator) {
        if (!isSortingAllowed()) {
            return false;
        }
        boolean sort = super.sort(comparator);
        if (adjustIndexes() && super.sort(comparator)) {
            sort = true;
        }
        trimLastIf(new Predicate() { // from class: com.reandroid.arsc.list.StyleItemList$$ExternalSyntheticLambda0
            @Override // java.util.function.Predicate
            public final boolean test(Object obj) {
                return ((StyleItem) obj).isEmpty();
            }
        });
        return sort;
    }

    @Override // com.reandroid.arsc.list.OffsetBlockList, com.reandroid.arsc.container.BlockList
    protected void onRefreshed() {
        super.onRefreshed();
        sort();
    }

    @Override // com.reandroid.arsc.container.BlockList
    public void onPreRemove(StyleItem styleItem) {
        styleItem.onRemoved();
        super.onPreRemove((StyleItemList) styleItem);
    }

    /* JADX WARN: Multi-variable type inference failed */
    public void linkStyleStringsInternal() {
        if (this.stringsLinked) {
            return;
        }
        this.stringsLinked = true;
        int size = size();
        for (int i = 0; i < size; i++) {
            ((StyleItem) get(i)).linkStringsInternal();
        }
    }

    private boolean isSortingAllowed() {
        if (((StringPool) getParentInstance(StringPool.class)) != null) {
            return !r1.getStringsArray().isSortRequired();
        }
        return false;
    }

    private boolean adjustIndexes() {
        int index;
        Iterator<T> clonedIterator = clonedIterator();
        boolean z = false;
        while (clonedIterator.hasNext()) {
            StyleItem styleItem = (StyleItem) clonedIterator.next();
            StringItem stringItemInternal = styleItem.getStringItemInternal();
            if (stringItemInternal != null && (index = stringItemInternal.getIndex()) != styleItem.getIndex()) {
                moveTo(styleItem, index);
                z = true;
            }
        }
        if (z) {
            ((StringPool) getParentInstance(StringPool.class)).linkStylesInternal();
        }
        return z;
    }
}
