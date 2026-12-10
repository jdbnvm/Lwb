package com.reandroid.dex.data;

import com.reandroid.arsc.base.Block;
import com.reandroid.arsc.base.Creator;
import com.reandroid.arsc.container.BlockList;
import com.reandroid.arsc.p011io.BlockReader;
import com.reandroid.dex.base.DexException;
import com.reandroid.utils.CompareUtil;
import java.io.IOException;
import java.io.OutputStream;
import java.util.Iterator;
import java.util.function.Predicate;

/* loaded from: classes2.dex */
class HiddenApiFlagValueList extends BlockList<HiddenApiFlagValue> implements Iterable<HiddenApiFlagValue> {
    private static final Creator<HiddenApiFlagValue> CREATOR = new Creator() { // from class: com.reandroid.dex.data.HiddenApiFlagValueList$$ExternalSyntheticLambda0
        @Override // com.reandroid.arsc.base.Creator, com.reandroid.arsc.base.BlockCreator
        public final Block newInstance() {
            return new HiddenApiFlagValue();
        }
    };
    private DefArray<?> defArray;

    HiddenApiFlagValueList(Creator<? extends HiddenApiFlagValue> creator) {
        super(creator);
    }

    public HiddenApiFlagValueList() {
        this(CREATOR);
    }

    public HiddenApiFlagValue get(Def<?> def) {
        if (def == null) {
            return null;
        }
        DefArray<?> defArray = this.defArray;
        if (defArray == null) {
            defArray = (DefArray) def.getParentInstance(DefArray.class);
            linkDefArray(defArray);
        }
        HiddenApiFlagValue hiddenApiFlagValue = get(def.getIndex());
        if (defArray == null || (hiddenApiFlagValue != null && hiddenApiFlagValue.getDef() == def)) {
            return hiddenApiFlagValue;
        }
        int size = size();
        for (int i = 0; i < size; i++) {
            HiddenApiFlagValue hiddenApiFlagValue2 = get(i);
            if (hiddenApiFlagValue2.getDef() == def) {
                return hiddenApiFlagValue2;
            }
        }
        HiddenApiFlagValue createNext = createNext();
        createNext.linkDef(def);
        return createNext;
    }

    HiddenApiFlagValueList newCompact() {
        return new Compact(this);
    }

    @Override // com.reandroid.arsc.container.BlockList
    protected void onPreRefresh() {
        super.onPreRefresh();
        ensureDefLinked();
    }

    /* JADX WARN: Multi-variable type inference failed */
    private void ensureDefLinked() {
        DefArray<?> defArray = this.defArray;
        if (defArray == null || defArray.size() == 0) {
            setSize(0);
            return;
        }
        removeIf(new Predicate() { // from class: com.reandroid.dex.data.HiddenApiFlagValueList$$ExternalSyntheticLambda1
            @Override // java.util.function.Predicate
            public final boolean test(Object obj) {
                return ((HiddenApiFlagValue) obj).isEmpty();
            }
        });
        int size = defArray.size();
        boolean z = false;
        for (int i = 0; i < size; i++) {
            Def<?> def = (Def) defArray.get(i);
            HiddenApiFlagValue hiddenApiFlagValue = get(def);
            if (!z) {
                z = def.getIndex() != hiddenApiFlagValue.getIndex();
            }
        }
        if (z) {
            sort(CompareUtil.getComparableComparator());
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    void linkDefArray(DefArray<?> defArray) {
        DefArray<?> defArray2 = this.defArray;
        if (defArray2 != null) {
            if (defArray2 != defArray) {
                throw new DexException("Invalid link state");
            }
            return;
        }
        this.defArray = defArray;
        if (defArray == null) {
            setSize(0);
            return;
        }
        int size = defArray.size();
        setSize(size);
        for (int i = 0; i < size; i++) {
            get(i).linkDef((Def) defArray.get(i));
        }
    }

    boolean isAllNoRestrictions() {
        Iterator<HiddenApiFlagValue> it = iterator();
        while (it.hasNext()) {
            if (!it.next().isNoRestriction()) {
                return false;
            }
        }
        return true;
    }

    @Override // com.reandroid.arsc.base.Block
    protected void onReadBytes(BlockReader blockReader) throws IOException {
        readChildes(blockReader);
    }

    static class Compact extends HiddenApiFlagValueList {
        private final HiddenApiFlagValueList source;

        @Override // com.reandroid.arsc.container.BlockList, com.reandroid.arsc.base.Block
        public int countBytes() {
            return 0;
        }

        @Override // com.reandroid.dex.data.HiddenApiFlagValueList, com.reandroid.arsc.container.BlockList
        protected void onPreRefresh() {
        }

        @Override // com.reandroid.dex.data.HiddenApiFlagValueList, com.reandroid.arsc.base.Block
        protected void onReadBytes(BlockReader blockReader) throws IOException {
        }

        @Override // com.reandroid.arsc.container.BlockList, com.reandroid.arsc.base.Block
        protected int onWriteBytes(OutputStream outputStream) throws IOException {
            return 0;
        }

        @Override // com.reandroid.arsc.container.BlockList
        public void readChildes(BlockReader blockReader) throws IOException {
        }

        Compact(HiddenApiFlagValueList hiddenApiFlagValueList) {
            super(new CompactCreator(hiddenApiFlagValueList));
            this.source = hiddenApiFlagValueList;
        }

        @Override // com.reandroid.dex.data.HiddenApiFlagValueList
        HiddenApiFlagValueList newCompact() {
            return new Compact(this.source);
        }
    }

    static class CompactCreator implements Creator<HiddenApiFlagValue> {
        private final HiddenApiFlagValueList source;

        CompactCreator(HiddenApiFlagValueList hiddenApiFlagValueList) {
            this.source = hiddenApiFlagValueList;
        }

        @Override // com.reandroid.arsc.base.Creator, com.reandroid.arsc.base.BlockCreator
        public HiddenApiFlagValue newInstance() {
            throw new RuntimeException("Call newInstanceAt()");
        }

        @Override // com.reandroid.arsc.base.Creator
        public HiddenApiFlagValue newInstanceAt(int i) {
            return this.source.get(i).newCompact();
        }
    }
}
