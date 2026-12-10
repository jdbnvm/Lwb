package com.reandroid.dex.data;

import com.reandroid.arsc.base.Block;
import com.reandroid.arsc.base.Creator;
import com.reandroid.arsc.container.CountedBlockList;
import com.reandroid.arsc.item.IntegerReference;
import com.reandroid.arsc.p011io.BlockReader;
import com.reandroid.dex.common.EditableItem;
import com.reandroid.dex.common.IdUsageIterator;
import com.reandroid.dex.data.Def;
import com.reandroid.dex.key.Key;
import com.reandroid.dex.p012id.ClassId;
import com.reandroid.dex.p012id.IdItem;
import com.reandroid.dex.smali.SmaliFormat;
import com.reandroid.dex.smali.SmaliWriter;
import com.reandroid.dex.smali.model.Smali;
import com.reandroid.dex.smali.model.SmaliDef;
import com.reandroid.utils.CompareUtil;
import com.reandroid.utils.collection.ComputeIterator;
import com.reandroid.utils.collection.IterableIterator;
import java.io.IOException;
import java.util.Comparator;
import java.util.Iterator;
import java.util.function.Function;

/* loaded from: classes2.dex */
public abstract class DefArray<T extends Def<?>> extends CountedBlockList<T> implements Iterable<T>, EditableItem, SmaliFormat, IdUsageIterator {
    private ClassId mClassId;

    void onMerged(T t, T t2) {
    }

    void sortAnnotations() {
    }

    public DefArray(IntegerReference integerReference, Creator<T> creator) {
        super(creator, integerReference);
    }

    @Override // com.reandroid.arsc.container.BlockList
    public void onPreRemove(T t) {
        AnnotationsDirectory uniqueAnnotationsDirectory = getUniqueAnnotationsDirectory();
        if (uniqueAnnotationsDirectory != null) {
            uniqueAnnotationsDirectory.clear(t);
        }
        resetIndex();
        super.onPreRemove((DefArray<T>) t);
        t.onRemove();
    }

    public boolean sort() {
        return sort(CompareUtil.getComparableComparator());
    }

    @Override // com.reandroid.arsc.container.BlockList
    public final boolean sort(Comparator<? super T> comparator) {
        if (!needsSort(comparator)) {
            sortAnnotations();
            return false;
        }
        Object onPreSort = onPreSort();
        boolean sort = super.sort(comparator);
        onPostSort(onPreSort);
        return sort;
    }

    Object onPreSort() {
        ClassId classId = getClassId();
        if (classId != null) {
            classId.getUniqueAnnotationsDirectory();
        }
        linkAnnotation();
        return null;
    }

    void onPostSort(Object obj) {
        resetIndex();
        sortAnnotations();
    }

    @Override // com.reandroid.arsc.container.BlockList
    protected void onRemoveRequestCompleted(Object obj) {
        super.onRemoveRequestCompleted(obj);
        updateCountReference();
    }

    public T getOrCreate(Key key) {
        T t = get(key);
        if (t != null) {
            return t;
        }
        T createNext = createNext();
        createNext.setKey(key);
        return createNext;
    }

    public T get(Key key) {
        Iterator<T> it = iterator();
        while (it.hasNext()) {
            T t = (T) it.next();
            if (key.equals(t.getKey())) {
                return t;
            }
        }
        return null;
    }

    @Override // com.reandroid.arsc.container.BlockList
    public T createNext() {
        T t = (T) super.createNext();
        updateCountReference();
        return t;
    }

    public void clear() {
        clearChildes();
    }

    private ClassId searchClassId() {
        ClassId classId = this.mClassId;
        if (classId == null) {
            Iterator<T> it = iterator();
            if (it.hasNext()) {
                return ((Def) it.next()).getClassId();
            }
        }
        return classId;
    }

    public ClassId getClassId() {
        return this.mClassId;
    }

    public void setClassId(ClassId classId) {
        if (this.mClassId != classId) {
            this.mClassId = classId;
            if (classId != null) {
                linkAnnotation();
            }
        }
    }

    @Override // com.reandroid.arsc.container.BlockList
    protected void onPreRefresh() {
        super.onPreRefresh();
        linkAnnotation();
        if (sort()) {
            resetIndex();
        }
    }

    public ClassData getClassData() {
        return (ClassData) getParentInstance(ClassData.class);
    }

    /* JADX WARN: Multi-variable type inference failed */
    private void linkAnnotation() {
        AnnotationsDirectory annotationsDirectory;
        int size = size();
        if (size == 0 || (annotationsDirectory = getAnnotationsDirectory()) == null) {
            return;
        }
        for (int i = 0; i < size; i++) {
            annotationsDirectory.link((Def) get(i));
        }
    }

    AnnotationsDirectory getAnnotationsDirectory() {
        ClassId searchClassId = searchClassId();
        if (searchClassId == null) {
            return null;
        }
        return searchClassId.getAnnotationsDirectory();
    }

    AnnotationsDirectory getUniqueAnnotationsDirectory() {
        ClassId searchClassId = searchClassId();
        if (searchClassId == null) {
            return null;
        }
        return searchClassId.getUniqueAnnotationsDirectory();
    }

    /* JADX WARN: Multi-variable type inference failed */
    private void resetIndex() {
        int size = size();
        for (int i = 0; i < size; i++) {
            ((Def) get(i)).resetIndex();
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    public void replaceKeys(Key key, Key key2) {
        int size = size();
        for (int i = 0; i < size; i++) {
            ((Def) get(i)).replaceKeys(key, key2);
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // com.reandroid.dex.common.EditableItem
    public void editInternal(Block block) {
        int size = size();
        for (int i = 0; i < size; i++) {
            ((Def) get(i)).editInternal(block);
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // com.reandroid.dex.common.IdUsageIterator
    public boolean uses(Key key) {
        int size = size();
        for (int i = 0; i < size; i++) {
            if (((Def) get(i)).uses(key)) {
                return true;
            }
        }
        return false;
    }

    @Override // com.reandroid.dex.common.IdUsageIterator
    public Iterator<IdItem> usedIds() {
        return new IterableIterator<Def<?>, IdItem>(iterator()) { // from class: com.reandroid.dex.data.DefArray.1
            @Override // com.reandroid.utils.collection.IterableIterator
            public Iterator<IdItem> iterator(Def<?> def) {
                return def.usedIds();
            }
        };
    }

    @Override // com.reandroid.arsc.container.CountedBlockList, com.reandroid.arsc.base.Block
    protected void onReadBytes(BlockReader blockReader) throws IOException {
        super.onReadBytes(blockReader);
    }

    /* JADX WARN: Multi-variable type inference failed */
    public void merge(DefArray<T> defArray) {
        int size = defArray.size();
        setSize(size);
        for (int i = 0; i < size; i++) {
            Def def = (Def) get(i);
            Def<?> def2 = (Def) defArray.get(i);
            def.merge(def2);
            onMerged(def, def2);
        }
        updateCountReference();
        linkAnnotation();
    }

    public void fromSmali(Iterator<? extends Smali> it) {
        while (it.hasNext()) {
            fromSmali(it.next());
        }
    }

    public T fromSmali(Smali smali) {
        T createNext = createNext();
        createNext.fromSmali(smali);
        return createNext;
    }

    public Iterator<SmaliDef> toSmali() {
        return ComputeIterator.m186of(iterator(), new Function() { // from class: com.reandroid.dex.data.DefArray$$ExternalSyntheticLambda0
            @Override // java.util.function.Function
            public final Object apply(Object obj) {
                return ((Def) obj).toSmali();
            }
        });
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // com.reandroid.dex.smali.SmaliFormat
    public void append(SmaliWriter smaliWriter) throws IOException {
        int size = size();
        for (int i = 0; i < size; i++) {
            ((Def) get(i)).append(smaliWriter);
            smaliWriter.newLine();
        }
    }
}
