package com.reandroid.dex.ins;

import com.reandroid.arsc.item.IntegerItem;
import com.reandroid.arsc.item.IntegerReference;
import com.reandroid.arsc.item.ShortItem;
import com.reandroid.dex.key.TypeKey;
import com.reandroid.dex.program.InstructionLabelType;
import com.reandroid.dex.smali.SmaliDirective;
import com.reandroid.dex.smali.SmaliRegion;
import com.reandroid.dex.smali.SmaliWriter;
import com.reandroid.dex.smali.model.SmaliInstruction;
import com.reandroid.dex.smali.model.SmaliInstructionOperand;
import com.reandroid.dex.smali.model.SmaliPayloadArray;
import com.reandroid.utils.NumberX;
import com.reandroid.utils.ObjectsUtil;
import com.reandroid.utils.collection.EmptyIterator;
import com.reandroid.utils.collection.InstanceIterator;
import java.io.IOException;
import java.util.Iterator;

/* loaded from: classes2.dex */
public class InsArrayData extends PayloadData<ArrayDataEntry> implements SmaliRegion {
    private final InsArrayDataList entryList;

    public InsArrayData() {
        super(4, Opcode.ARRAY_PAYLOAD);
        ShortItem shortItem = new ShortItem();
        IntegerItem integerItem = new IntegerItem();
        InsArrayDataList insArrayDataList = new InsArrayDataList(shortItem, integerItem);
        this.entryList = insArrayDataList;
        addChild(1, shortItem);
        addChild(2, integerItem);
        addChild(3, insArrayDataList);
        addChild(4, insArrayDataList.getAlignment());
    }

    public Iterator<InsFillArrayData> getInsFillArrayData() {
        InsBlockList insBlockList = getInsBlockList();
        if (insBlockList == null) {
            return EmptyIterator.m187of();
        }
        insBlockList.link();
        return InstanceIterator.m194of(getReferencingLabels(), InsFillArrayData.class);
    }

    @Override // com.reandroid.dex.ins.PayloadData
    public int size() {
        return getEntryList().size();
    }

    @Override // com.reandroid.dex.ins.PayloadData
    public void setSize(int i) {
        if (getWidth() == 0) {
            i = 0;
        }
        Object requestLock = requestLock();
        getEntryList().setSize(i);
        releaseLock(requestLock);
    }

    public void ensureMinWidth(int i) {
        if (i > getWidth()) {
            setWidth(NumberX.toStandardWidth(i));
        }
    }

    public void ensureMinSize(int i) {
        if (i > size()) {
            setSize(i);
        }
    }

    public void clear() {
        Object requestLock = requestLock();
        getEntryList().clear();
        releaseLock(requestLock);
    }

    /* JADX WARN: Can't rename method to resolve collision */
    /* JADX WARN: Multi-variable type inference failed */
    @Override // com.reandroid.dex.ins.PayloadData
    public ArrayDataEntry get(int i) {
        return (ArrayDataEntry) getEntryList().get(i);
    }

    @Override // com.reandroid.dex.ins.PayloadData, java.lang.Iterable
    public Iterator<ArrayDataEntry> iterator() {
        return (Iterator) ObjectsUtil.cast(getEntryList().clonedIterator());
    }

    public int getWidth() {
        return getEntryList().getWidth();
    }

    public void setWidth(int i) {
        Object requestLock = requestLock();
        getEntryList().setWidth(i);
        releaseLock(requestLock);
    }

    public void put(int i, long j) {
        ensureMinSize(i + 1);
        get(i).set(j);
    }

    public void addValue(long j) {
        int size = size();
        setSize(size + 1);
        get(size).set(j);
    }

    public void addValues(long[] jArr) {
        int size = size();
        int length = jArr.length;
        setSize(size + length);
        for (int i = 0; i < length; i++) {
            get(size + i).set(jArr[i]);
        }
    }

    public void addValues(int[] iArr) {
        int size = size();
        int length = iArr.length;
        setSize(size + length);
        for (int i = 0; i < length; i++) {
            get(size + i).set(iArr[i]);
        }
    }

    public void addValues(short[] sArr) {
        int size = size();
        int length = sArr.length;
        setSize(size + length);
        for (int i = 0; i < length; i++) {
            get(size + i).set((int) sArr[i]);
        }
    }

    public void addValues(byte[] bArr) {
        int size = size();
        int length = bArr.length;
        setSize(size + length);
        for (int i = 0; i < length; i++) {
            get(size + i).set((int) bArr[i]);
        }
    }

    public void addValues(char[] cArr) {
        int size = size();
        int length = cArr.length;
        setSize(size + length);
        for (int i = 0; i < length; i++) {
            get(size + i).set((int) cArr[i]);
        }
    }

    public void addValues(float[] fArr) {
        int size = size();
        int length = fArr.length;
        if (length != 0) {
            ensureMinWidth(4);
        }
        setSize(size + length);
        for (int i = 0; i < length; i++) {
            get(size + i).set(Float.floatToIntBits(fArr[i]));
        }
    }

    public void addValues(double[] dArr) {
        int size = size();
        int length = dArr.length;
        if (length != 0) {
            ensureMinWidth(8);
        }
        setSize(size + length);
        for (int i = 0; i < length; i++) {
            get(size + i).set(Double.doubleToLongBits(dArr[i]));
        }
    }

    public long[] getValuesAsLong() {
        return getEntryList().getValues();
    }

    public int[] getValuesAsInt() {
        return getEntryList().getValuesAsInt();
    }

    public short[] getValuesAsShort() {
        return getEntryList().getValuesAsShort();
    }

    public byte[] getValuesAsByte() {
        return getEntryList().getValuesAsByte();
    }

    public char[] getValuesAsChar() {
        return getEntryList().getValuesAsChar();
    }

    public float[] getValuesAsFloat() {
        return getEntryList().getValuesAsFloat();
    }

    public double[] getValuesAsDouble() {
        return getEntryList().getValuesAsDouble();
    }

    @Override // com.reandroid.dex.ins.PayloadData
    public Iterator<IntegerReference> getReferences() {
        return (Iterator) ObjectsUtil.cast(getEntryList().iterator());
    }

    InsArrayDataList getEntryList() {
        return this.entryList;
    }

    private TypeKey findNewArrayType() {
        Iterator<InsFillArrayData> insFillArrayData = getInsFillArrayData();
        while (insFillArrayData.hasNext()) {
            Ins22c findNewArrayLazy = insFillArrayData.next().findNewArrayLazy();
            if (findNewArrayLazy != null) {
                return (TypeKey) findNewArrayLazy.getKey();
            }
        }
        return null;
    }

    @Override // com.reandroid.dex.ins.Ins, com.reandroid.dex.program.InstructionLabel
    public InstructionLabelType getLabelType() {
        return InstructionLabelType.ARRAY_DATA;
    }

    @Override // com.reandroid.dex.ins.Ins
    public void appendCode(SmaliWriter smaliWriter) throws IOException {
        getSmaliDirective().append(smaliWriter);
        smaliWriter.appendInteger(getWidth());
        smaliWriter.indentPlus();
        getEntryList().append(findNewArrayType(), smaliWriter);
        smaliWriter.indentMinus();
        getSmaliDirective().appendEnd(smaliWriter);
    }

    @Override // com.reandroid.dex.ins.Ins
    public void merge(Ins ins) {
        getEntryList().merge(((InsArrayData) ins).getEntryList());
    }

    @Override // com.reandroid.dex.smali.SmaliRegion
    public SmaliDirective getSmaliDirective() {
        return SmaliDirective.ARRAY_DATA;
    }

    @Override // com.reandroid.dex.ins.PayloadData, com.reandroid.dex.ins.Ins
    public void fromSmali(SmaliInstruction smaliInstruction) {
        validateOpcode(smaliInstruction);
        getEntryList().fromSmali((SmaliPayloadArray) smaliInstruction);
    }

    @Override // com.reandroid.dex.ins.PayloadData, com.reandroid.dex.ins.Ins
    void toSmaliOperand(SmaliInstruction smaliInstruction) {
        super.toSmaliOperand(smaliInstruction);
        ((SmaliInstructionOperand.SmaliDecimalOperand) smaliInstruction.getOperand()).setNumber(getWidth());
    }

    @Override // com.reandroid.dex.ins.PayloadData
    void toSmaliEntries(SmaliInstruction smaliInstruction) {
        super.toSmaliEntries(smaliInstruction);
        getEntryList().toSmali((SmaliPayloadArray) smaliInstruction);
    }

    @Override // com.reandroid.dex.ins.PayloadData, com.reandroid.dex.ins.Ins
    public boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (obj == null || getClass() != obj.getClass()) {
            return false;
        }
        InsArrayData insArrayData = (InsArrayData) obj;
        if (getIndex() == insArrayData.getIndex() && getWidth() == insArrayData.getWidth()) {
            return this.entryList.equals(insArrayData.entryList);
        }
        return false;
    }

    @Override // com.reandroid.dex.ins.PayloadData
    public int hashCode() {
        return (getIndex() * 31) + 31 + (getWidth() * 31) + (this.entryList.hashCode() * 31);
    }
}
