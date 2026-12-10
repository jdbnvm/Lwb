package com.reandroid.dex.sections;

import com.reandroid.arsc.base.BlockCreator;
import com.reandroid.dex.base.IntegerPair;
import com.reandroid.dex.key.Key;
import com.reandroid.dex.p012id.IdItem;
import java.util.Collection;
import java.util.HashSet;
import java.util.function.Predicate;

/* loaded from: classes2.dex */
public class IdSection<T extends IdItem> extends Section<T> {
    public IdSection(IntegerPair integerPair, SectionType<T> sectionType) {
        super(sectionType, new IdSectionArray(integerPair, sectionType.getCreator()));
    }

    IdSection(SectionType<T> sectionType, IdSectionArray<T> idSectionArray) {
        super(sectionType, idSectionArray);
    }

    public int getFreeSpace() {
        return 65535 - getCount();
    }

    @Override // com.reandroid.dex.sections.Section, com.reandroid.arsc.base.BlockContainer
    protected void onPreRefresh() {
        super.onPreRefresh();
        sort();
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // com.reandroid.dex.sections.Section
    public boolean remove(Key key) {
        IdItem idItem = (IdItem) getSectionItem(key);
        if (idItem == null || idItem.getParent() == null) {
            return false;
        }
        idItem.removeSelf();
        return true;
    }

    @Override // com.reandroid.dex.sections.Section
    public boolean removeWithKeys(final Predicate<? super Key> predicate) {
        return getItemArray().removeIf(new Predicate() { // from class: com.reandroid.dex.sections.IdSection$$ExternalSyntheticLambda0
            @Override // java.util.function.Predicate
            public final boolean test(Object obj) {
                boolean test;
                test = predicate.test(((IdItem) obj).getKey());
                return test;
            }
        });
    }

    @Override // com.reandroid.dex.sections.Section
    public T getSectionItem(int i) {
        T t = (T) getItemArray().get(i);
        if (i < 0 || t != null) {
            return t;
        }
        throw new NullPointerException("Null id: " + i);
    }

    @Override // com.reandroid.dex.sections.Section
    public T createItem() {
        return (T) getItemArray().createNext();
    }

    @Override // com.reandroid.dex.sections.Section
    void onRefreshed(int i) {
        updateNextSection(i + getItemArray().countBytes());
    }

    boolean canAddAll(Collection<IdItem> collection, int i) {
        if (i < 0) {
            i = 200;
        }
        int freeSpace = getFreeSpace();
        if (freeSpace <= i) {
            return false;
        }
        if (collection.size() < freeSpace) {
            return true;
        }
        HashSet hashSet = new HashSet();
        BlockCreator sectionType = getSectionType();
        for (IdItem idItem : collection) {
            if (idItem.getSectionType() == sectionType) {
                Key key = idItem.getKey();
                if (hashSet.contains(key)) {
                    continue;
                } else {
                    hashSet.add(key);
                    if (!contains(key) && freeSpace - 1 <= i) {
                        return false;
                    }
                }
            }
        }
        return true;
    }
}
