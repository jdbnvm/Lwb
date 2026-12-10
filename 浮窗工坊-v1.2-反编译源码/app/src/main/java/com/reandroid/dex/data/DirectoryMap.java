package com.reandroid.dex.data;

import com.reandroid.arsc.base.Creator;
import com.reandroid.arsc.container.CountedBlockList;
import com.reandroid.arsc.item.IntegerReference;
import com.reandroid.dex.common.DefIndex;
import com.reandroid.dex.data.AnnotationsList;
import com.reandroid.dex.key.AnnotationsKey;
import com.reandroid.dex.key.Key;
import com.reandroid.utils.CompareUtil;
import com.reandroid.utils.collection.ComputeIterator;
import com.reandroid.utils.collection.FilterIterator;
import java.util.Iterator;
import java.util.function.Function;
import java.util.function.Predicate;

/* loaded from: classes2.dex */
public class DirectoryMap<DEFINITION extends DefIndex, VALUE extends AnnotationsList<?>> extends CountedBlockList<DirectoryEntry<DEFINITION, VALUE>> implements Iterable<DirectoryEntry<DEFINITION, VALUE>> {
    public DirectoryMap(IntegerReference integerReference, Creator<DirectoryEntry<DEFINITION, VALUE>> creator) {
        super(creator, integerReference);
    }

    public boolean isEmpty() {
        return size() == 0;
    }

    public boolean sort() {
        return super.sort(CompareUtil.getComparableComparator());
    }

    public void put(DEFINITION definition, Key key) {
        if (key == null) {
            remove((DirectoryMap<DEFINITION, VALUE>) definition);
        } else {
            getOrCreateSingleEntry((DirectoryMap<DEFINITION, VALUE>) definition).setValue(key);
        }
    }

    public void put(Key key, Key key2) {
        if (key2 == null) {
            removeWithDefinitionKey(key);
        } else {
            getOrCreateSingleEntry(key).setValue(key2);
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    public void add(DEFINITION definition, Key key) {
        if (contains((DirectoryMap<DEFINITION, VALUE>) definition, key)) {
            return;
        }
        ((DirectoryEntry) createNext()).set((DirectoryEntry) definition, key);
    }

    /* JADX WARN: Multi-variable type inference failed */
    public void add(DEFINITION definition, VALUE value) {
        if (contains((DirectoryMap<DEFINITION, VALUE>) definition, (DEFINITION) value)) {
            return;
        }
        ((DirectoryEntry) createNext()).set((DirectoryEntry) definition, (DEFINITION) value);
    }

    public boolean contains(DEFINITION definition) {
        return getEntries((DirectoryMap<DEFINITION, VALUE>) definition).hasNext();
    }

    public boolean contains(DEFINITION definition, VALUE value) {
        Iterator<DirectoryEntry<DEFINITION, VALUE>> entries = getEntries((DirectoryMap<DEFINITION, VALUE>) definition);
        while (entries.hasNext()) {
            if (entries.next().equalsValue(value)) {
                return true;
            }
        }
        return false;
    }

    public boolean contains(DEFINITION definition, Key key) {
        Iterator<DirectoryEntry<DEFINITION, VALUE>> entries = getEntries((DirectoryMap<DEFINITION, VALUE>) definition);
        while (entries.hasNext()) {
            if (entries.next().matchesValue(key)) {
                return true;
            }
        }
        return false;
    }

    public boolean contains(Key key, Key key2) {
        Iterator<DirectoryEntry<DEFINITION, VALUE>> entries = getEntries(key);
        while (entries.hasNext()) {
            if (entries.next().matchesValue(key2)) {
                return true;
            }
        }
        return false;
    }

    public void removeWithDefinitionKey(final Key key) {
        super.removeIf(new Predicate() { // from class: com.reandroid.dex.data.DirectoryMap$$ExternalSyntheticLambda2
            @Override // java.util.function.Predicate
            public final boolean test(Object obj) {
                boolean matchesDefinition;
                matchesDefinition = ((DirectoryEntry) obj).matchesDefinition(Key.this);
                return matchesDefinition;
            }
        });
    }

    public void remove(final DEFINITION definition) {
        super.removeIf(new Predicate() { // from class: com.reandroid.dex.data.DirectoryMap$$ExternalSyntheticLambda4
            @Override // java.util.function.Predicate
            public final boolean test(Object obj) {
                boolean equalsDefIndex;
                equalsDefIndex = ((DirectoryEntry) obj).equalsDefIndex(DefIndex.this);
                return equalsDefIndex;
            }
        });
    }

    static /* synthetic */ boolean lambda$remove$2(DefIndex defIndex, Predicate predicate, DirectoryEntry directoryEntry) {
        return directoryEntry.equalsDefIndex(defIndex) && predicate.test(directoryEntry.getValue());
    }

    public void remove(final DEFINITION definition, final Predicate<VALUE> predicate) {
        super.removeIf(new Predicate() { // from class: com.reandroid.dex.data.DirectoryMap$$ExternalSyntheticLambda3
            @Override // java.util.function.Predicate
            public final boolean test(Object obj) {
                return DirectoryMap.lambda$remove$2(DefIndex.this, predicate, (DirectoryEntry) obj);
            }
        });
    }

    public void link(DEFINITION definition) {
        Iterator<T> it = iterator();
        while (it.hasNext()) {
            ((DirectoryEntry) it.next()).link(definition);
        }
    }

    public Iterator<VALUE> getValues(int i) {
        return ComputeIterator.m186of(getEntries(i), new DirectoryMap$$ExternalSyntheticLambda1());
    }

    public Iterator<DirectoryEntry<DEFINITION, VALUE>> getEntries(final int i) {
        return FilterIterator.m191of(iterator(), new Predicate() { // from class: com.reandroid.dex.data.DirectoryMap$$ExternalSyntheticLambda7
            @Override // java.util.function.Predicate
            public final boolean test(Object obj) {
                boolean equalsDefIndex;
                equalsDefIndex = ((DirectoryEntry) obj).equalsDefIndex(i);
                return equalsDefIndex;
            }
        });
    }

    public Iterator<VALUE> getValues(DEFINITION definition) {
        return ComputeIterator.m186of(getEntries((DirectoryMap<DEFINITION, VALUE>) definition), new DirectoryMap$$ExternalSyntheticLambda1());
    }

    public Iterator<AnnotationsKey<?>> getValueKeys(DEFINITION definition) {
        return ComputeIterator.m186of(getEntries((DirectoryMap<DEFINITION, VALUE>) definition), new Function() { // from class: com.reandroid.dex.data.DirectoryMap$$ExternalSyntheticLambda5
            @Override // java.util.function.Function
            public final Object apply(Object obj) {
                return ((DirectoryEntry) obj).getValueKey();
            }
        });
    }

    public Iterator<VALUE> getValues() {
        return ComputeIterator.m186of(iterator(), new DirectoryMap$$ExternalSyntheticLambda1());
    }

    public Iterator<DirectoryEntry<DEFINITION, VALUE>> getEntries(final DEFINITION definition) {
        return FilterIterator.m191of(iterator(), new Predicate() { // from class: com.reandroid.dex.data.DirectoryMap$$ExternalSyntheticLambda0
            @Override // java.util.function.Predicate
            public final boolean test(Object obj) {
                boolean equalsDefIndex;
                equalsDefIndex = ((DirectoryEntry) obj).equalsDefIndex(DefIndex.this);
                return equalsDefIndex;
            }
        });
    }

    public Iterator<DirectoryEntry<DEFINITION, VALUE>> getEntries(final Key key) {
        return FilterIterator.m191of(iterator(), new Predicate() { // from class: com.reandroid.dex.data.DirectoryMap$$ExternalSyntheticLambda6
            @Override // java.util.function.Predicate
            public final boolean test(Object obj) {
                boolean matchesDefinition;
                matchesDefinition = ((DirectoryEntry) obj).matchesDefinition(Key.this);
                return matchesDefinition;
            }
        });
    }

    /* JADX WARN: Multi-variable type inference failed */
    private DirectoryEntry<DEFINITION, VALUE> getOrCreateSingleEntry(DEFINITION definition) {
        Iterator<DirectoryEntry<DEFINITION, VALUE>> entries = getEntries((DirectoryMap<DEFINITION, VALUE>) definition);
        if (!entries.hasNext()) {
            DirectoryEntry<DEFINITION, VALUE> directoryEntry = (DirectoryEntry) createNext();
            directoryEntry.setDefinition(definition);
            return directoryEntry;
        }
        DirectoryEntry<DEFINITION, VALUE> next = entries.next();
        while (entries.hasNext()) {
            remove((DirectoryMap<DEFINITION, VALUE>) entries.next());
        }
        return next;
    }

    /* JADX WARN: Multi-variable type inference failed */
    private DirectoryEntry<DEFINITION, VALUE> getOrCreateSingleEntry(Key key) {
        Iterator<DirectoryEntry<DEFINITION, VALUE>> entries = getEntries(key);
        if (!entries.hasNext()) {
            DirectoryEntry<DEFINITION, VALUE> directoryEntry = (DirectoryEntry) createNext();
            directoryEntry.setDefinitionKey(key);
            return directoryEntry;
        }
        DirectoryEntry<DEFINITION, VALUE> next = entries.next();
        while (entries.hasNext()) {
            remove((DirectoryMap<DEFINITION, VALUE>) entries.next());
        }
        return next;
    }

    @Override // com.reandroid.arsc.container.BlockList, com.reandroid.arsc.base.Block
    public int countBytes() {
        return getCount() << 3;
    }

    /* JADX WARN: Multi-variable type inference failed */
    public void merge(DirectoryMap<DEFINITION, VALUE> directoryMap) {
        if (directoryMap != this) {
            int size = directoryMap.size();
            ensureCapacity(size);
            for (int i = 0; i < size; i++) {
                ((DirectoryEntry) createNext()).merge((DirectoryEntry) directoryMap.get(i));
            }
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    public void editInternal() {
        int size = size();
        for (int i = 0; i < size; i++) {
            ((DirectoryEntry) get(i)).editInternal();
        }
    }
}
