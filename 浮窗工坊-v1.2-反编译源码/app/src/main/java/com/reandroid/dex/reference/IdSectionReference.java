package com.reandroid.dex.reference;

import com.reandroid.dex.base.DexException;
import com.reandroid.dex.common.SectionTool;
import com.reandroid.dex.key.Key;
import com.reandroid.dex.p012id.IdItem;
import com.reandroid.dex.sections.SectionType;
import com.reandroid.dex.smali.SmaliFormat;
import com.reandroid.dex.smali.SmaliWriter;
import com.reandroid.utils.HexUtil;
import com.reandroid.utils.ObjectsUtil;
import java.io.IOException;

/* loaded from: classes2.dex */
public abstract class IdSectionReference<T extends IdItem> implements IdReference<T>, SmaliFormat {
    private T item;
    private final SectionTool sectionTool;
    private final int usage;

    @Override // com.reandroid.arsc.item.IntegerReference
    public abstract int get();

    @Override // com.reandroid.dex.reference.DexReference
    public abstract SectionType<T> getSectionType();

    protected int onSetKey(int i) {
        return i;
    }

    @Override // com.reandroid.arsc.item.IntegerReference
    public abstract void set(int i);

    public IdSectionReference(SectionTool sectionTool, int i) {
        this.sectionTool = sectionTool;
        this.usage = i;
    }

    protected SectionTool getSectionTool() {
        return this.sectionTool;
    }

    @Override // com.reandroid.arsc.base.BlockRefresh
    public void refresh() {
        T validateReplace = validateReplace(this.item);
        this.item = validateReplace;
        set(validateReplace.getIdx());
        updateUsage();
    }

    @Override // com.reandroid.dex.reference.DexReference
    public T getItem() {
        return this.item;
    }

    @Override // com.reandroid.dex.reference.DexReference
    public void setItem(T t) {
        T validateReplace = validateReplace(t);
        this.item = validateReplace;
        set(validateReplace.getIdx());
        updateUsage();
    }

    @Override // com.reandroid.dex.key.KeyReference
    public void setKey(Key key) {
        T t = (T) getSectionTool().getOrCreateSection(getSectionType()).getOrCreate(key);
        this.item = t;
        set(onSetKey(t.getIdx()));
        updateUsage();
    }

    @Override // com.reandroid.dex.key.KeyItem
    public Key getKey() {
        T item = getItem();
        if (item != null) {
            return item.getKey();
        }
        return null;
    }

    @Override // com.reandroid.dex.reference.DexReference
    public void pullItem() {
        this.item = (T) getSectionTool().getSectionItem(getSectionType(), get());
        updateUsage();
    }

    private void updateUsage() {
        T item = getItem();
        if (item != null) {
            item.addUsageType(this.usage);
        }
    }

    public void validate() {
        validateReplace(getItem());
    }

    protected T validateReplace(T t) {
        if (t == null) {
            throw new DexException("null id item: " + buildTrace(getItem()));
        }
        T t2 = (T) t.getReplace();
        if (t2 != null) {
            return t2;
        }
        throw new DexException("Invalid id item: " + buildTrace(getItem()));
    }

    protected String buildTrace(T t) {
        StringBuilder sb = new StringBuilder(", key = '");
        String debugString = toDebugString(t);
        if (debugString == null) {
            debugString = HexUtil.toHex(get(), 1);
        }
        sb.append(debugString);
        sb.append('\'');
        return sb.toString();
    }

    @Override // com.reandroid.dex.smali.SmaliFormat
    public void append(SmaliWriter smaliWriter) throws IOException {
        T item = getItem();
        if (item == null) {
            smaliWriter.appendComment("error reference = " + HexUtil.toHex(get(), 1));
        } else {
            item.append(smaliWriter);
        }
    }

    public boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (obj != null && getClass() == obj.getClass()) {
            IdSectionReference idSectionReference = (IdSectionReference) obj;
            T item = getItem();
            IdItem item2 = idSectionReference.getItem();
            if (item != null && item2 != null) {
                return ObjectsUtil.equals(item.getKey(), item2.getKey());
            }
            if (getSectionTool() == idSectionReference.getSectionTool() && ObjectsUtil.equals(Integer.valueOf(get()), Integer.valueOf(idSectionReference.get()))) {
                return true;
            }
        }
        return false;
    }

    public int hashCode() {
        Key key = getKey();
        if (key == null) {
            return 0;
        }
        return ObjectsUtil.hash(key);
    }

    public String toString() {
        T item = getItem();
        if (item == null) {
            return getSectionType().getName() + ": " + get();
        }
        return item.getKey().toString();
    }

    static String toDebugString(IdItem idItem) {
        Key key;
        String obj;
        if (idItem == null || (key = idItem.getKey()) == null || (obj = key.toString()) == null) {
            return null;
        }
        if (obj.length() > 100) {
            obj = obj.substring(0, 100) + "...";
        }
        if (obj.startsWith("\"")) {
            obj = obj.substring(1);
        }
        return obj.endsWith("\"") ? obj.substring(0, obj.length() - 1) : obj;
    }
}
