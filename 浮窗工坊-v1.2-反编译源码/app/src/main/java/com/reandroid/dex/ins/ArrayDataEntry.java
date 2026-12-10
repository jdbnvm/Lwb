package com.reandroid.dex.ins;

import androidx.collection.SieveCacheKt;
import com.reandroid.arsc.base.Block;
import com.reandroid.arsc.base.Creator;
import com.reandroid.arsc.item.IntegerReference;
import com.reandroid.arsc.item.NumberBlock;
import com.reandroid.dex.key.TypeKey;
import com.reandroid.dex.smali.SmaliWriter;
import com.reandroid.dex.smali.model.SmaliValueX;
import java.io.IOException;

/* loaded from: classes2.dex */
public class ArrayDataEntry extends NumberBlock implements PayloadEntry {
    public ArrayDataEntry(int i) {
        super(i);
    }

    public void fromSmali(SmaliValueX smaliValueX) {
        set(smaliValueX.getValueAsLong());
    }

    public SmaliValueX toSmali() {
        return new SmaliValueX(width(), getLong());
    }

    @Override // com.reandroid.dex.smali.SmaliFormat
    public void append(SmaliWriter smaliWriter) throws IOException {
        append(null, smaliWriter);
    }

    public void append(TypeKey typeKey, SmaliWriter smaliWriter) throws IOException {
        smaliWriter.appendHex(width(), getLong());
        appendFloatOrDoubleComment(typeKey, smaliWriter);
    }

    private void appendFloatOrDoubleComment(TypeKey typeKey, SmaliWriter smaliWriter) {
        if (typeKey == null || !smaliWriter.isEnableComments()) {
            return;
        }
        long j = getLong();
        if (j != 0) {
            TypeKey arrayDimension = typeKey.setArrayDimension(0);
            if (TypeKey.TYPE_F.equals(arrayDimension)) {
                smaliWriter.appendComment(Float.intBitsToFloat((int) j) + "f");
            } else if (TypeKey.TYPE_D.equals(arrayDimension)) {
                smaliWriter.appendComment(Double.toString(Double.longBitsToDouble(j)));
            } else if (TypeKey.TYPE_C.equals(arrayDimension)) {
                smaliWriter.appendComment("'" + ((char) j) + "'");
            }
        }
    }

    public void merge(ArrayDataEntry arrayDataEntry) {
        set(arrayDataEntry.getLong());
    }

    public int hashCode() {
        return Block.hashCodeOf(getBytesInternal());
    }

    public boolean equals(Object obj) {
        if (obj == this) {
            return true;
        }
        if (obj == null || obj.getClass() != getClass()) {
            return false;
        }
        return Block.areEqual(getBytesInternal(), ((ArrayDataEntry) obj).getBytesInternal());
    }

    @Override // com.reandroid.dex.ins.PayloadEntry
    /* renamed from: getOwnerInstruction */
    public InsArrayData mo7810getOwnerInstruction() {
        return (InsArrayData) getParentInstance(InsArrayData.class);
    }

    @Override // com.reandroid.arsc.item.NumberBlock
    public String toString() {
        StringBuilder sb = new StringBuilder();
        sb.append(toHexString());
        int width = width();
        if (width == 1) {
            sb.append('t');
        } else if (width == 2) {
            sb.append('S');
        } else if (width == 8 && (getLong() & SieveCacheKt.NodeMetaAndPreviousMask) != 0) {
            sb.append('L');
        }
        return sb.toString();
    }

    static /* synthetic */ ArrayDataEntry lambda$newCreator$0(IntegerReference integerReference) {
        return new ArrayDataEntry(integerReference.get());
    }

    public static Creator<ArrayDataEntry> newCreator(final IntegerReference integerReference) {
        return new Creator() { // from class: com.reandroid.dex.ins.ArrayDataEntry$$ExternalSyntheticLambda0
            @Override // com.reandroid.arsc.base.Creator, com.reandroid.arsc.base.BlockCreator
            public final Block newInstance() {
                return ArrayDataEntry.lambda$newCreator$0(IntegerReference.this);
            }
        };
    }
}
