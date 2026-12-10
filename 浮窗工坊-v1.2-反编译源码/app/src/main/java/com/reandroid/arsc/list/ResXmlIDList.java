package com.reandroid.arsc.list;

import com.reandroid.arsc.chunk.xml.ResXmlDocumentChunk;
import com.reandroid.arsc.container.CountedBlockList;
import com.reandroid.arsc.item.IntegerReference;
import com.reandroid.arsc.item.ResXmlID;
import com.reandroid.arsc.item.ResXmlString;
import com.reandroid.utils.CompareUtil;
import java.util.Comparator;
import java.util.Iterator;
import java.util.function.Predicate;

/* loaded from: classes2.dex */
public class ResXmlIDList extends CountedBlockList<ResXmlID> {
    @Override // com.reandroid.arsc.container.BlockList
    protected boolean hasSimilarEntries() {
        return true;
    }

    public ResXmlIDList(IntegerReference integerReference) {
        super(ResXmlID.CREATOR, integerReference);
    }

    /* JADX WARN: Multi-variable type inference failed */
    public ResXmlID getOrCreate(int i) {
        ResXmlID resXmlID = (ResXmlID) get(i);
        if (resXmlID != null) {
            return resXmlID;
        }
        ResXmlID resXmlID2 = (ResXmlID) createNext();
        resXmlID2.set(i);
        return resXmlID2;
    }

    /* JADX WARN: Multi-variable type inference failed */
    public ResXmlID getId(int i) {
        int size = size();
        for (int i2 = 0; i2 < size; i2++) {
            ResXmlID resXmlID = (ResXmlID) get(i2);
            if (i == resXmlID.get()) {
                return resXmlID;
            }
        }
        return null;
    }

    @Override // com.reandroid.arsc.container.BlockList
    public void setSize(int i, boolean z) {
        super.setSize(i, true);
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // com.reandroid.arsc.container.BlockList, com.reandroid.arsc.base.Block
    public int countBytes() {
        int size = size();
        return size != 0 ? size * ((ResXmlID) get(0)).countBytes() : size;
    }

    public void clear() {
        super.clearChildes();
    }

    public boolean sort() {
        return sort(CompareUtil.getComparableComparator());
    }

    @Override // com.reandroid.arsc.container.BlockList
    public boolean sort(Comparator<? super ResXmlID> comparator) {
        boolean sort = super.sort(comparator);
        if (adjustIndexes() && super.sort(comparator)) {
            sort = true;
        }
        trimLastIf(new Predicate() { // from class: com.reandroid.arsc.list.ResXmlIDList$$ExternalSyntheticLambda0
            @Override // java.util.function.Predicate
            public final boolean test(Object obj) {
                return ((ResXmlID) obj).isEmpty();
            }
        });
        return sort;
    }

    private boolean adjustIndexes() {
        int index;
        Iterator<T> clonedIterator = clonedIterator();
        boolean z = false;
        while (clonedIterator.hasNext()) {
            ResXmlID resXmlID = (ResXmlID) clonedIterator.next();
            ResXmlString resXmlString = resXmlID.getResXmlString();
            if (resXmlString != null && (index = resXmlString.getIndex()) != resXmlID.getIndex()) {
                moveTo(resXmlID, index);
                z = true;
            }
        }
        if (z) {
            ((ResXmlDocumentChunk) getParentInstance(ResXmlDocumentChunk.class)).getStringPool().linkResXmlIDMapInternal();
        }
        return z;
    }
}
