package com.reandroid.arsc.list;

import com.reandroid.arsc.base.Block;
import com.reandroid.arsc.base.BlockCounter;
import com.reandroid.arsc.base.BlockLocator;
import com.reandroid.arsc.base.Creator;
import com.reandroid.arsc.container.BlockList;
import com.reandroid.arsc.header.StringPoolHeader;
import com.reandroid.arsc.item.AlignItem;
import com.reandroid.arsc.item.StringCreator;
import com.reandroid.arsc.item.StringItem;
import com.reandroid.arsc.p011io.BlockReader;
import com.reandroid.arsc.pool.StringPool;
import com.reandroid.json.JSONArray;
import com.reandroid.json.JSONConvert;
import com.reandroid.utils.CompareUtil;
import com.reandroid.utils.ObjectsUtil;
import java.io.IOException;
import java.util.Comparator;

/* loaded from: classes2.dex */
public class StringItemList<T extends StringItem> extends OffsetBlockList<T> implements JSONConvert<JSONArray> {
    private final AlignItem alignment;
    private final StringPoolHeader header;
    private int mBytesCount;
    private boolean mSortRequired;

    public StringItemList(AlignItem alignItem, final StringPoolHeader stringPoolHeader, OffsetReferenceList<?> offsetReferenceList, final StringCreator<? extends T> stringCreator) {
        super(stringPoolHeader.getStartStrings(), offsetReferenceList);
        this.alignment = alignItem;
        this.header = stringPoolHeader;
        stringPoolHeader.setEncodingChangedListener(new StringPoolHeader.EncodingChangedListener() { // from class: com.reandroid.arsc.list.StringItemList$$ExternalSyntheticLambda0
            @Override // com.reandroid.arsc.header.StringPoolHeader.EncodingChangedListener
            public final void onEncodingChanged(boolean z) {
                StringItemList.this.onStringEncodingChanged(z);
            }
        });
        setCreator(new Creator() { // from class: com.reandroid.arsc.list.StringItemList$$ExternalSyntheticLambda1
            @Override // com.reandroid.arsc.base.Creator, com.reandroid.arsc.base.BlockCreator
            public final Block newInstance() {
                StringItem newInstance;
                newInstance = StringCreator.this.newInstance(stringPoolHeader.isUtf8());
                return newInstance;
            }
        });
    }

    public boolean isUtf8() {
        return this.header.isUtf8();
    }

    public void setUtf8(boolean z) {
        this.header.setUtf8(z);
    }

    /* JADX WARN: Multi-variable type inference failed */
    void onStringEncodingChanged(boolean z) {
        int size = size();
        for (int i = 0; i < size; i++) {
            ((StringItem) get(i)).setUtf8(z);
        }
        resetCountBytes();
    }

    @Override // com.reandroid.arsc.container.BlockList
    public void onPreRemove(T t) {
        getStringPool().onStringRemoved(t);
        t.onRemoved();
        super.onPreRemove((StringItemList<T>) t);
        resetCountBytes();
        this.mSortRequired = true;
    }

    public void sort() {
        sort(CompareUtil.getComparableComparator());
    }

    @Override // com.reandroid.arsc.container.BlockList
    public boolean sort(Comparator<? super T> comparator) {
        this.mSortRequired = false;
        boolean sort = super.sort(comparator);
        StringPool<T> stringPool = getStringPool();
        if (stringPool != null) {
            stringPool.onSortedInternal();
        }
        this.mSortRequired = false;
        return sort;
    }

    @Override // com.reandroid.arsc.container.BlockList
    public void add(int i, T t) {
        getStringPool().onPreAddInternal(i, t);
        super.add(i, (int) t);
    }

    private StringPool<T> getStringPool() {
        return (StringPool) ObjectsUtil.cast(getParentInstance(StringPool.class));
    }

    @Override // com.reandroid.arsc.list.OffsetBlockList
    public AlignItem getAlignment() {
        return this.alignment;
    }

    @Override // com.reandroid.arsc.list.OffsetBlockList
    public int buildOffsetList() {
        int buildOffsetList = super.buildOffsetList();
        this.mBytesCount = buildOffsetList - getAlignment().size();
        return buildOffsetList;
    }

    public void onStringChanged(String str, T t) {
        StringPool<T> stringPool = getStringPool();
        if (stringPool != null) {
            resetCountBytes();
            stringPool.onStringChanged(str, t);
        }
        this.mSortRequired = true;
    }

    @Override // com.reandroid.arsc.list.OffsetBlockList, com.reandroid.arsc.container.BlockList
    protected void onPreRefresh() {
        super.onPreRefresh();
        if (this.mSortRequired) {
            sort();
        }
    }

    @Override // com.reandroid.arsc.container.BlockList, com.reandroid.arsc.base.Block
    public int countBytes() {
        int i = this.mBytesCount;
        if (i != 0 || size() == 0) {
            return i;
        }
        int countBytes = super.countBytes();
        this.mBytesCount = countBytes;
        return countBytes;
    }

    @Override // com.reandroid.arsc.container.BlockList, com.reandroid.arsc.base.Block
    public void onCountUpTo(BlockCounter blockCounter) {
        if (blockCounter.FOUND) {
            return;
        }
        blockCounter.setCurrent(this);
        if (blockCounter.END == this) {
            blockCounter.FOUND = true;
        } else if ((blockCounter.END instanceof StringItem) || (blockCounter instanceof BlockLocator)) {
            super.onCountUpTo(blockCounter);
        } else {
            blockCounter.addCount(countBytes());
        }
    }

    private void resetCountBytes() {
        this.mBytesCount = 0;
    }

    @Override // com.reandroid.arsc.list.OffsetBlockList, com.reandroid.arsc.container.BlockList
    public void readChildes(BlockReader blockReader) throws IOException {
        super.readChildes(blockReader);
        resetCountBytes();
        this.mSortRequired = false;
    }

    public boolean isSortRequired() {
        return this.mSortRequired;
    }

    /* JADX WARN: Can't rename method to resolve collision */
    @Override // com.reandroid.json.JSONConvert
    public JSONArray toJson() {
        return BlockList.toJsonArray(this);
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // com.reandroid.json.JSONConvert
    public void fromJson(JSONArray jSONArray) {
        if (jSONArray != null) {
            int size = size();
            int length = jSONArray.length();
            setSize(size + length);
            for (int i = 0; i < length; i++) {
                ((StringItem) get(size + i)).fromJson(jSONArray.getJSONObject(i));
            }
        }
    }
}
