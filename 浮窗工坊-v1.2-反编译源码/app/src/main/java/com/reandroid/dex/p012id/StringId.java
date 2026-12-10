package com.reandroid.dex.p012id;

import com.reandroid.arsc.item.IntegerReference;
import com.reandroid.arsc.p011io.BlockReader;
import com.reandroid.dex.common.SectionTool;
import com.reandroid.dex.data.StringData;
import com.reandroid.dex.key.Key;
import com.reandroid.dex.key.StringKey;
import com.reandroid.dex.sections.SectionType;
import com.reandroid.dex.smali.SmaliWriter;
import com.reandroid.utils.ObjectsUtil;
import com.reandroid.utils.collection.EmptyIterator;
import java.io.IOException;
import java.util.Iterator;

/* loaded from: classes2.dex */
public class StringId extends IdItem implements IntegerReference, Comparable<StringId> {
    private StringData stringData;

    @Override // com.reandroid.dex.p012id.IdItem
    void cacheItems() {
    }

    public StringId() {
        super(4);
    }

    @Override // com.reandroid.dex.p012id.IdItem, com.reandroid.dex.common.IdUsageIterator
    public Iterator<IdItem> usedIds() {
        return EmptyIterator.m187of();
    }

    @Override // com.reandroid.dex.p012id.IdItem, com.reandroid.dex.common.SectionItem
    public SectionType<StringId> getSectionType() {
        return SectionType.STRING_ID;
    }

    @Override // com.reandroid.dex.p012id.IdItem, com.reandroid.dex.common.SectionItem, com.reandroid.dex.key.KeyItem
    public StringKey getKey() {
        StringData stringData = getStringData();
        if (stringData != null) {
            return stringData.getKey();
        }
        return null;
    }

    @Override // com.reandroid.dex.p012id.IdItem, com.reandroid.dex.key.KeyReference
    public void setKey(Key key) {
        requireStringData();
        StringKey key2 = getKey();
        if (key2 != getStringData().updateString((StringKey) key)) {
            keyChanged(key2);
        }
    }

    @Override // com.reandroid.dex.common.SectionItem
    public void onRemovedInternal() {
        StringData stringData = this.stringData;
        if (stringData != null) {
            stringData.removeSelf(this);
            this.stringData = null;
        }
    }

    public StringData getStringData() {
        return this.stringData;
    }

    public void linkStringData(StringData stringData) {
        StringData stringData2 = this.stringData;
        if (stringData2 == stringData) {
            return;
        }
        if (stringData2 != null) {
            throw new IllegalArgumentException("String data already linked");
        }
        this.stringData = stringData;
        stringData.setOffsetReference(this);
    }

    @Override // com.reandroid.arsc.item.IntegerReference
    public void set(int i) {
        putInteger(getBytesInternal(), 0, i);
    }

    @Override // com.reandroid.arsc.item.IntegerReference
    public int get() {
        return getInteger(getBytesInternal(), 0);
    }

    @Override // com.reandroid.arsc.base.BlockRefresh
    public void refresh() {
        set(this.stringData.getOffset());
    }

    private void requireStringData() {
        if (getStringData() == null) {
            if (isRemoved()) {
                throw new IllegalArgumentException("Removed string id, index = " + getIndex() + ", offset = " + get());
            }
            throw new IllegalArgumentException("Unlinked string id, index = " + getIndex() + ", offset = " + get());
        }
    }

    public String getString() {
        StringData stringData = getStringData();
        if (stringData != null) {
            return stringData.getString();
        }
        return null;
    }

    public void setString(String str) {
        setKey(StringKey.create(str));
    }

    @Override // com.reandroid.dex.p012id.IdItem, com.reandroid.arsc.item.BlockItem, com.reandroid.arsc.base.Block
    public void onReadBytes(BlockReader blockReader) throws IOException {
        super.onReadBytes(blockReader);
        getStringData().onReadBytes(blockReader);
    }

    @Override // com.reandroid.dex.smali.SmaliFormat
    public void append(SmaliWriter smaliWriter) throws IOException {
        StringData stringData = getStringData();
        if (stringData != null) {
            stringData.append(smaliWriter);
        }
    }

    @Override // java.lang.Comparable
    public int compareTo(StringId stringId) {
        if (stringId == null) {
            return -1;
        }
        if (stringId == this) {
            return 0;
        }
        return SectionTool.compareIndex(getStringData(), stringId.getStringData());
    }

    public String toString() {
        StringData stringData = getStringData();
        if (stringData != null) {
            return stringData.toString();
        }
        if (isRemoved()) {
            return "REMOVED";
        }
        return "Unlinked index = " + getIndex() + ", offset = " + get();
    }

    public static boolean equals(StringId stringId, StringId stringId2) {
        if (stringId == stringId2) {
            return true;
        }
        if (stringId == null) {
            return false;
        }
        return ObjectsUtil.equals(stringId.getStringData(), stringId2.getStringData());
    }
}
