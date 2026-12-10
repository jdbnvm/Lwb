package com.reandroid.dex.data;

import com.reandroid.arsc.base.BlockRefresh;
import com.reandroid.arsc.p011io.BlockReader;
import com.reandroid.dex.base.Ule128Item;
import com.reandroid.dex.common.HiddenApiFlag;
import com.reandroid.dex.common.Modifier;
import com.reandroid.dex.common.SectionTool;
import com.reandroid.dex.smali.SmaliFormat;
import com.reandroid.dex.smali.SmaliWriter;
import java.io.IOException;
import java.io.OutputStream;
import java.util.Iterator;

/* loaded from: classes2.dex */
public class HiddenApiFlagValue extends Ule128Item implements BlockRefresh, Iterable<HiddenApiFlag>, SmaliFormat, Comparable<HiddenApiFlagValue> {
    private Def<?> def;

    public HiddenApiFlagValue() {
        set(HiddenApiFlag.NO_RESTRICTION);
    }

    Def<?> getDef() {
        return this.def;
    }

    HiddenApiFlagValue newCompact() {
        return new Compact(this);
    }

    void linkDef(Def<?> def) {
        this.def = def;
        def.linkHiddenApiFlagValueInternal(this);
    }

    public void removeSelf() {
        HiddenApiFlagValueList hiddenApiFlagValueList = (HiddenApiFlagValueList) getParentInstance(HiddenApiFlagValueList.class);
        if (hiddenApiFlagValueList != null) {
            hiddenApiFlagValueList.remove((HiddenApiFlagValueList) this);
        }
    }

    public boolean isEmpty() {
        Def<?> def = getDef();
        return def == null || def.isRemoved();
    }

    public boolean isRemoved() {
        return getParentInstance(HiddenApiRestrictions.class) == null;
    }

    public boolean isNoRestriction() {
        return isEmpty() || get() == HiddenApiFlag.NO_RESTRICTION;
    }

    public HiddenApiFlag getRestriction() {
        return HiddenApiFlag.restrictionOf(get());
    }

    public HiddenApiFlag getDomain() {
        return HiddenApiFlag.domainOf(get());
    }

    public void add(HiddenApiFlag hiddenApiFlag) {
        int i;
        int i2 = HiddenApiFlag.NO_RESTRICTION;
        if (hiddenApiFlag.isDomainFlag()) {
            HiddenApiFlag restriction = getRestriction();
            if (restriction != null) {
                i2 = restriction.getValue();
            }
            i = hiddenApiFlag.getValue();
        } else {
            HiddenApiFlag domain = getDomain();
            int value = domain != null ? domain.getValue() : 0;
            i2 = hiddenApiFlag.getValue();
            i = value;
        }
        set(i | i2);
    }

    public void remove(HiddenApiFlag hiddenApiFlag) {
        int i = HiddenApiFlag.NO_RESTRICTION;
        int i2 = 0;
        if (hiddenApiFlag.isDomainFlag()) {
            HiddenApiFlag restriction = getRestriction();
            if (restriction != null) {
                i = restriction.getValue();
            }
        } else {
            HiddenApiFlag domain = getDomain();
            if (domain != null) {
                i2 = domain.getValue();
            }
        }
        set(i2 | i);
    }

    public void clear() {
        set(HiddenApiFlag.NO_RESTRICTION);
    }

    @Override // java.lang.Iterable
    public Iterator<HiddenApiFlag> iterator() {
        return HiddenApiFlag.valuesOf(get());
    }

    @Override // com.reandroid.arsc.base.BlockRefresh
    public void refresh() {
        if (this.def == null) {
            set(HiddenApiFlag.NO_RESTRICTION);
        }
    }

    @Override // com.reandroid.dex.smali.SmaliFormat
    public void append(SmaliWriter smaliWriter) throws IOException {
        smaliWriter.appendModifiers(iterator());
    }

    @Override // java.lang.Comparable
    public int compareTo(HiddenApiFlagValue hiddenApiFlagValue) {
        if (hiddenApiFlagValue == null) {
            return -1;
        }
        if (hiddenApiFlagValue == this) {
            return 0;
        }
        return SectionTool.compareIndex(this.def, hiddenApiFlagValue.def);
    }

    public int hashCode() {
        return get();
    }

    public boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        return (obj instanceof HiddenApiFlagValue) && get() == ((HiddenApiFlagValue) obj).get();
    }

    @Override // com.reandroid.dex.base.Le128
    public String toString() {
        return Modifier.toString(iterator());
    }

    static class Compact extends HiddenApiFlagValue {
        private final HiddenApiFlagValue source;

        @Override // com.reandroid.arsc.item.BlockItem, com.reandroid.arsc.base.Block
        public int countBytes() {
            return 0;
        }

        @Override // com.reandroid.arsc.item.BlockItem, com.reandroid.arsc.base.Block
        public byte[] getBytes() {
            return null;
        }

        @Override // com.reandroid.arsc.base.Block
        public boolean isNull() {
            return true;
        }

        @Override // com.reandroid.dex.base.Le128, com.reandroid.arsc.item.BlockItem, com.reandroid.arsc.base.Block
        public void onReadBytes(BlockReader blockReader) throws IOException {
        }

        @Override // com.reandroid.arsc.item.BlockItem, com.reandroid.arsc.base.Block
        protected int onWriteBytes(OutputStream outputStream) throws IOException {
            return 0;
        }

        @Override // com.reandroid.dex.base.Ule128Item, com.reandroid.dex.base.Le128
        protected void writeValue(int i) {
        }

        @Override // com.reandroid.dex.data.HiddenApiFlagValue, java.lang.Comparable
        public /* bridge */ /* synthetic */ int compareTo(HiddenApiFlagValue hiddenApiFlagValue) {
            return super.compareTo(hiddenApiFlagValue);
        }

        Compact(HiddenApiFlagValue hiddenApiFlagValue) {
            this.source = hiddenApiFlagValue;
        }

        @Override // com.reandroid.dex.base.Le128, com.reandroid.arsc.item.IntegerReference
        public int get() {
            return this.source.get();
        }

        @Override // com.reandroid.dex.base.Le128, com.reandroid.arsc.item.IntegerReference
        public void set(int i) {
            this.source.set(i);
        }
    }
}
