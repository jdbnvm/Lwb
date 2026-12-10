package com.reandroid.arsc.item;

import com.reandroid.arsc.base.Block;
import com.reandroid.arsc.base.Creator;
import com.reandroid.arsc.base.DirectStreamReader;
import com.reandroid.arsc.item.OffsetItem;
import com.reandroid.arsc.p011io.BlockReader;
import com.reandroid.utils.CompareUtil;
import com.reandroid.utils.HexUtil;
import com.reandroid.utils.ObjectsUtil;
import java.io.IOException;

/* loaded from: classes2.dex */
public abstract class OffsetItem extends BlockItem implements DirectStreamReader, Comparable<OffsetItem> {
    private int mOffset;
    public static int NO_ENTRY = ObjectsUtil.m171of(-1);
    public static int NO_ENTRY16 = ObjectsUtil.m171of(65535);
    public static final Creator<OffsetItem> CREATOR_OFFSET16 = Helper.init16();
    public static final Creator<OffsetItem> CREATOR_OFFSET32 = Helper.init32();
    public static final Creator<OffsetItem> CREATOR_SPARSE = Helper.initSparse();

    protected abstract int readOffset();

    public void setIdx(int i) {
    }

    protected abstract void writeOffset(int i);

    protected OffsetItem(int i) {
        super(i);
    }

    protected OffsetItem() {
        this(4);
    }

    public int getOffset() {
        return this.mOffset;
    }

    public void setOffset(int i) {
        if (i != this.mOffset) {
            writeOffset(i);
            this.mOffset = i;
        }
    }

    public int getIdx() {
        return getIndex();
    }

    @Override // com.reandroid.arsc.item.BlockItem
    protected void onBytesChanged() {
        super.onBytesChanged();
        this.mOffset = readOffset();
    }

    public boolean isNoEntry() {
        return getOffset() == NO_ENTRY;
    }

    public int updateOffset(Block block, int i) {
        if (block.isNull()) {
            setOffset(NO_ENTRY);
            return i;
        }
        setOffset(i);
        return i + block.countBytes();
    }

    public void readTarget(BlockReader blockReader, Block block) throws IOException {
        readTarget(blockReader, block, false);
    }

    public void readTarget(BlockReader blockReader, Block block, boolean z) throws IOException {
        boolean isNoEntry = isNoEntry();
        int offset = getOffset();
        if (!isNoEntry) {
            int position = blockReader.getPosition() + blockReader.available();
            if (offset < 0 || offset > position) {
                if (!z) {
                    throw new IOException("Offset " + offset + " is out of range " + position);
                }
                offset = NO_ENTRY;
                setOffset(offset);
                isNoEntry = true;
            }
        }
        block.setNull(isNoEntry);
        if (isNoEntry) {
            return;
        }
        int position2 = blockReader.getPosition();
        blockReader.seek(offset);
        try {
            block.readBytes(blockReader);
            if (blockReader.getPosition() < position2) {
                blockReader.seek(position2);
            }
        } catch (Exception e) {
            throw new IOException("Error at:" + toString() + e.getMessage(), e);
        }
    }

    protected void validateValueRange(int i) {
        if (i != NO_ENTRY && ((-65536) & i) != 0) {
            throw new NumberFormatException("Value out of range [0 - 0xffff]: " + HexUtil.toHex(i, 1));
        }
    }

    public int compareOffset(OffsetItem offsetItem) {
        if (offsetItem == this) {
            return 0;
        }
        return CompareUtil.compare(getOffset(), offsetItem.getOffset());
    }

    public int compareIdx(OffsetItem offsetItem) {
        if (offsetItem == this) {
            return 0;
        }
        return CompareUtil.compare(getIdx(), offsetItem.getIdx());
    }

    @Override // java.lang.Comparable
    public int compareTo(OffsetItem offsetItem) {
        return compareIdx(offsetItem);
    }

    public String toString() {
        StringBuilder sb = new StringBuilder("(");
        sb.append(getIdx());
        sb.append(", ");
        if (isNoEntry()) {
            sb.append("NO_ENTRY");
        } else {
            sb.append(getOffset());
        }
        sb.append(')');
        return sb.toString();
    }

    static class Offset16 extends OffsetItem {
        public Offset16() {
            super(2);
        }

        @Override // com.reandroid.arsc.item.OffsetItem
        protected int readOffset() {
            int shortUnsigned = getShortUnsigned(getBytesInternal(), 0);
            return shortUnsigned == NO_ENTRY16 ? NO_ENTRY : shortUnsigned << 2;
        }

        @Override // com.reandroid.arsc.item.OffsetItem
        protected void writeOffset(int i) {
            int i2;
            if (i == NO_ENTRY) {
                i2 = NO_ENTRY16;
            } else {
                i2 = i / 4;
                validateValueRange(i2);
            }
            putShort(getBytesInternal(), 0, i2);
        }

        /* JADX WARN: Can't rename method to resolve collision */
        @Override // com.reandroid.arsc.item.OffsetItem, java.lang.Comparable
        public int compareTo(OffsetItem offsetItem) {
            return compareIdx(offsetItem);
        }
    }

    static class Offset32 extends OffsetItem {
        @Override // com.reandroid.arsc.item.OffsetItem
        protected int readOffset() {
            return getInteger(getBytesInternal(), 0);
        }

        @Override // com.reandroid.arsc.item.OffsetItem
        protected void writeOffset(int i) {
            putInteger(getBytesInternal(), 0, i);
        }

        /* JADX WARN: Can't rename method to resolve collision */
        @Override // com.reandroid.arsc.item.OffsetItem, java.lang.Comparable
        public int compareTo(OffsetItem offsetItem) {
            return compareIdx(offsetItem);
        }
    }

    static class Sparse extends OffsetItem {
        private int mIdx;

        @Override // com.reandroid.arsc.item.OffsetItem
        public boolean isNoEntry() {
            return false;
        }

        @Override // com.reandroid.arsc.item.OffsetItem
        public int getIdx() {
            return this.mIdx;
        }

        @Override // com.reandroid.arsc.item.OffsetItem
        public void setIdx(int i) {
            if (i != this.mIdx) {
                validateValueRange(i);
                this.mIdx = i;
                putShort(getBytesInternal(), 0, i);
            }
        }

        @Override // com.reandroid.arsc.item.OffsetItem, com.reandroid.arsc.item.BlockItem
        protected void onBytesChanged() {
            super.onBytesChanged();
            this.mIdx = getShortUnsigned(getBytesInternal(), 0);
        }

        @Override // com.reandroid.arsc.item.OffsetItem
        protected int readOffset() {
            return getShortUnsigned(getBytesInternal(), 2) << 2;
        }

        @Override // com.reandroid.arsc.item.OffsetItem
        protected void writeOffset(int i) {
            int i2 = i / 4;
            validateValueRange(i2);
            putShort(getBytesInternal(), 2, i2);
        }

        /* JADX WARN: Can't rename method to resolve collision */
        @Override // com.reandroid.arsc.item.OffsetItem, java.lang.Comparable
        public int compareTo(OffsetItem offsetItem) {
            return compareOffset(offsetItem);
        }
    }

    static class Helper {
        Helper() {
        }

        static Creator<OffsetItem> init16() {
            return new Creator() { // from class: com.reandroid.arsc.item.OffsetItem$Helper$$ExternalSyntheticLambda2
                @Override // com.reandroid.arsc.base.Creator, com.reandroid.arsc.base.BlockCreator
                public final Block newInstance() {
                    return new OffsetItem.Offset16();
                }
            };
        }

        static Creator<OffsetItem> init32() {
            return new Creator() { // from class: com.reandroid.arsc.item.OffsetItem$Helper$$ExternalSyntheticLambda1
                @Override // com.reandroid.arsc.base.Creator, com.reandroid.arsc.base.BlockCreator
                public final Block newInstance() {
                    return new OffsetItem.Offset32();
                }
            };
        }

        static Creator<OffsetItem> initSparse() {
            return new Creator() { // from class: com.reandroid.arsc.item.OffsetItem$Helper$$ExternalSyntheticLambda0
                @Override // com.reandroid.arsc.base.Creator, com.reandroid.arsc.base.BlockCreator
                public final Block newInstance() {
                    return new OffsetItem.Sparse();
                }
            };
        }
    }
}
