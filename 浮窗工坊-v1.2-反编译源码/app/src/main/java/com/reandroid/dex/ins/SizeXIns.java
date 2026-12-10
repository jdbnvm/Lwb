package com.reandroid.dex.ins;

import androidx.core.view.InputDeviceCompat;
import com.reandroid.arsc.item.ByteArray;
import com.reandroid.arsc.p011io.BlockReader;
import com.reandroid.dex.common.OperandType;
import com.reandroid.dex.common.RegisterFormat;
import com.reandroid.dex.common.RegistersTable;
import com.reandroid.dex.data.CodeItem;
import com.reandroid.dex.data.InstructionList;
import com.reandroid.dex.data.MethodDef;
import com.reandroid.dex.key.DualKeyReference;
import com.reandroid.dex.key.Key;
import com.reandroid.dex.p012id.IdItem;
import com.reandroid.dex.program.InstructionLabel;
import com.reandroid.dex.reference.InsIdSectionReference;
import com.reandroid.dex.sections.SectionType;
import com.reandroid.dex.smali.SmaliWriter;
import com.reandroid.dex.smali.model.SmaliInstruction;
import com.reandroid.dex.smali.model.SmaliInstructionOperand;
import com.reandroid.dex.smali.model.SmaliRegisterSet;
import com.reandroid.utils.HexUtil;
import com.reandroid.utils.collection.SingleIterator;
import java.io.IOException;
import java.util.Iterator;
import java.util.Objects;

/* loaded from: classes2.dex */
public class SizeXIns extends Ins {
    private final InsIdSectionReference sectionReference;
    private final ByteArray valueBytes;

    public SizeXIns(Opcode<?> opcode, boolean z) {
        super(opcode);
        ByteArray byteArray = new ByteArray();
        this.valueBytes = byteArray;
        addChild(0, byteArray);
        byteArray.setSize(opcode.size());
        byteArray.putShort(0, opcode.getValue());
        this.sectionReference = z ? new InsIdSectionReference(this) : null;
    }

    public SizeXIns(Opcode<?> opcode) {
        this(opcode, opcode.getSectionType() != null);
    }

    public SectionType<? extends IdItem> getSectionType() {
        return getOpcode().getSectionType();
    }

    public SectionType<? extends IdItem> getSectionType2() {
        return getOpcode().getSectionType2();
    }

    final ByteArray getValueBytes() {
        return this.valueBytes;
    }

    long getLong() {
        return getLong(this.valueBytes.getBytes(), 2);
    }

    void setLong(long j) {
        putLong(this.valueBytes.getBytes(), 2, j);
    }

    int getInteger() {
        return this.valueBytes.getInteger(2);
    }

    void setInteger(int i) {
        this.valueBytes.putInteger(2, i);
    }

    int getShortUnsigned(int i) {
        return this.valueBytes.getShortUnsigned(i);
    }

    int getShortSigned() {
        return this.valueBytes.getShort(2);
    }

    void setShort(int i, int i2) {
        if (((-65536) & i2) != 0 && i2 != ((short) i2)) {
            throw new InstructionException("Short value out of range " + HexUtil.toHex(i2, 4) + " > 0xffff", this);
        }
        this.valueBytes.putShort(i, i2);
    }

    int getByteSigned() {
        return this.valueBytes.get(1);
    }

    void setByte(int i, int i2) {
        if ((i2 & InputDeviceCompat.SOURCE_ANY) != 0 && i2 != ((byte) i2)) {
            throw new InstructionException("Byte value out of range " + HexUtil.toHex(i2 & 65535, 2) + "> 0xff", this);
        }
        this.valueBytes.put(i, (byte) i2);
    }

    int getByteUnsigned(int i) {
        return this.valueBytes.getByteUnsigned(i);
    }

    int getNibble(int i) {
        return (this.valueBytes.getByteUnsigned(i / 2) >> ((i % 2) << 2)) & 15;
    }

    void setNibble(int i, int i2) {
        if ((i2 & 15) != i2) {
            throw new InstructionException("Nibble value out of range " + HexUtil.toHex(i2, 1) + " > 0xf", this);
        }
        int i3 = i / 2;
        int i4 = (i % 2) << 2;
        this.valueBytes.put(i3, (byte) ((i2 << i4) | (this.valueBytes.getByteUnsigned(i3) & (i4 == 0 ? 240 : 15))));
    }

    @Override // com.reandroid.arsc.base.BlockContainer, com.reandroid.arsc.base.Block
    public int countBytes() {
        return this.valueBytes.countBytes();
    }

    @Override // com.reandroid.dex.base.FixedDexContainer, com.reandroid.arsc.base.BlockContainer, com.reandroid.arsc.base.Block
    public void onReadBytes(BlockReader blockReader) throws IOException {
        this.valueBytes.onReadBytes(blockReader);
        pullSectionItem();
    }

    void pullSectionItem() {
        InsIdSectionReference insIdSectionReference = this.sectionReference;
        if (insIdSectionReference != null) {
            insIdSectionReference.pullItem();
        }
    }

    public IdItem getSectionId() {
        InsIdSectionReference insIdSectionReference = this.sectionReference;
        if (insIdSectionReference != null) {
            return insIdSectionReference.getItem();
        }
        return null;
    }

    public void setSectionId(IdItem idItem) {
        this.sectionReference.setItem((InsIdSectionReference) idItem);
    }

    public Key getKey() {
        InsIdSectionReference insIdSectionReference = this.sectionReference;
        if (insIdSectionReference != null) {
            return insIdSectionReference.getKey();
        }
        return null;
    }

    public void setKey(Key key) {
        this.sectionReference.setKey(key);
    }

    @Deprecated
    public void setSectionIdKey(Key key) {
        setKey(key);
    }

    @Deprecated
    public Key getSectionIdKey() {
        return getKey();
    }

    public int getData() {
        return getShortUnsigned(2);
    }

    public int getSignedData() {
        return getData();
    }

    public long getDataAsLong() {
        return getSignedData();
    }

    public void setData(long j) {
        setData((int) j);
    }

    public void setData(int i) {
        setShort(2, i);
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // com.reandroid.dex.ins.Ins
    public int getOutSize() {
        if (getOpcode().hasOutRegisters()) {
            return ((RegistersSet) this).getRegistersCount();
        }
        return 0;
    }

    @Override // com.reandroid.arsc.container.FixedBlockContainer, com.reandroid.arsc.base.BlockContainer
    protected void onRefreshed() {
        super.onRefreshed();
        InsIdSectionReference insIdSectionReference = this.sectionReference;
        if (insIdSectionReference != null) {
            insIdSectionReference.refresh();
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    public RegistersIterator getRegistersIterator() {
        RegistersTable registersTable;
        if (!(this instanceof RegistersSet) || (registersTable = getRegistersTable()) == null) {
            return null;
        }
        return new RegistersIterator(registersTable, (RegistersSet) this);
    }

    private RegistersTable getRegistersTable() {
        InstructionList instructionList = (InstructionList) getParentInstance(InstructionList.class);
        if (instructionList != null) {
            return instructionList.getCodeItem();
        }
        return null;
    }

    @Override // com.reandroid.dex.ins.Ins
    public void appendCode(SmaliWriter smaliWriter) throws IOException {
        smaliWriter.append((CharSequence) getOpcode().getName());
        smaliWriter.append(' ');
        appendRegisters(smaliWriter);
        appendOperand(smaliWriter);
    }

    void appendRegisters(SmaliWriter smaliWriter) throws IOException {
        RegistersIterator registersIterator = getRegistersIterator();
        if (registersIterator != null) {
            boolean hasOutRegisters = getOpcode().hasOutRegisters();
            if (hasOutRegisters) {
                smaliWriter.append('{');
            }
            registersIterator.append(smaliWriter);
            if (hasOutRegisters) {
                smaliWriter.append('}');
            }
        }
    }

    void appendOperand(SmaliWriter smaliWriter) throws IOException {
        smaliWriter.append(", ");
        IdItem sectionId = getSectionId();
        if (sectionId != null) {
            sectionId.append(smaliWriter);
        } else {
            appendHexData(smaliWriter);
            appendHexDataComment(smaliWriter);
        }
    }

    void appendHexData(SmaliWriter smaliWriter) throws IOException {
        smaliWriter.appendHex(getSignedData());
    }

    private void appendHexDataComment(SmaliWriter smaliWriter) {
        String commentForConstNumber = InsConstCommentHelper.getCommentForConstNumber(this);
        if (commentForConstNumber != null) {
            smaliWriter.appendComment(commentForConstNumber);
        }
    }

    @Override // com.reandroid.dex.ins.Ins
    public void replaceKeys(Key key, Key key2) {
        Key replaceKey;
        Key key3 = getKey();
        if (key3 == null || key3 == (replaceKey = key3.replaceKey(key, key2))) {
            return;
        }
        setKey(replaceKey);
    }

    @Override // com.reandroid.dex.ins.Ins
    public boolean uses(Key key) {
        Key key2;
        if (key == null || (key2 = getKey()) == null) {
            return false;
        }
        if (key.equals(key2)) {
            return true;
        }
        return key2.uses(key);
    }

    @Override // com.reandroid.dex.ins.Ins
    public Iterator<IdItem> usedIds() {
        return SingleIterator.m208of(getSectionId());
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // com.reandroid.dex.ins.Ins
    public void merge(Ins ins) {
        SizeXIns sizeXIns = (SizeXIns) ins;
        if (sizeXIns.getSectionType() == null) {
            this.valueBytes.set((byte[]) sizeXIns.valueBytes.getBytes().clone());
            return;
        }
        setKey(sizeXIns.getKey());
        this.sectionReference.validate();
        RegistersSet registersSet = (RegistersSet) sizeXIns;
        RegistersSet registersSet2 = (RegistersSet) this;
        int registersCount = registersSet.getRegistersCount();
        registersSet2.setRegistersCount(registersCount);
        for (int i = 0; i < registersCount; i++) {
            registersSet2.setRegister(i, registersSet.getRegister(i));
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // com.reandroid.dex.ins.Ins
    public boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (obj != null && getClass() == obj.getClass()) {
            SizeXIns sizeXIns = (SizeXIns) obj;
            if (getIndex() != sizeXIns.getIndex() || getOpcode() != sizeXIns.getOpcode()) {
                return false;
            }
            if ((this instanceof RegistersSet) && !areEqual((RegistersSet) this, (RegistersSet) sizeXIns)) {
                return false;
            }
            if (getSectionType() != null) {
                return Objects.equals(getKey(), sizeXIns.getKey());
            }
            if (getDataAsLong() == sizeXIns.getDataAsLong()) {
                return true;
            }
        }
        return false;
    }

    /* JADX WARN: Multi-variable type inference failed */
    public int hashCode() {
        int index = ((getIndex() + 1) * 31) + getOpcode().getValue();
        if (this instanceof RegistersSet) {
            RegistersSet registersSet = (RegistersSet) this;
            int registersCount = registersSet.getRegistersCount();
            index = (index * 31) + registersCount;
            for (int i = 0; i < registersCount; i++) {
                index = (index * 31) + registersSet.getRegister(i);
            }
        }
        int i2 = index * 31;
        Key key = getKey();
        if (key != null) {
            return i2 + key.hashCode();
        }
        return (index * 961) + Long.hashCode(getDataAsLong());
    }

    @Override // com.reandroid.dex.ins.Ins
    public void fromSmali(SmaliInstruction smaliInstruction) {
        validateOpcode(smaliInstruction);
        fromSmaliRegisters(smaliInstruction);
        fromSmaliKey(smaliInstruction);
        fromSmaliData(smaliInstruction);
    }

    /* JADX WARN: Multi-variable type inference failed */
    private void fromSmaliRegisters(SmaliInstruction smaliInstruction) {
        if (this instanceof RegistersSet) {
            if (smaliInstruction.getRegistersTable() == null) {
                smaliInstruction.setRegistersTable(getRegistersTable());
            }
            int registersCount = smaliInstruction.getRegistersCount();
            RegistersSet registersSet = (RegistersSet) this;
            registersSet.setRegistersCount(registersCount);
            for (int i = 0; i < registersCount; i++) {
                registersSet.setRegister(i, smaliInstruction.getRegister(i).getValue());
            }
        }
    }

    private void fromSmaliKey(SmaliInstruction smaliInstruction) {
        if (getSectionType() == null) {
            return;
        }
        setKey(smaliInstruction.getKey());
    }

    private void fromSmaliData(SmaliInstruction smaliInstruction) {
        if (getSectionType() == null && smaliInstruction.hasNumberData()) {
            setData(smaliInstruction.getDataAsLong());
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // com.reandroid.dex.ins.Ins
    void toSmaliOperand(SmaliInstruction smaliInstruction) {
        super.toSmaliOperand(smaliInstruction);
        SmaliInstructionOperand operand = smaliInstruction.getOperand();
        OperandType operandType = smaliInstruction.getOperandType();
        if (operandType == OperandType.HEX) {
            ((SmaliInstructionOperand.SmaliHexOperand) operand).setNumber(Integer.valueOf(getData()));
            return;
        }
        if (operandType.hasSectionId2()) {
            SmaliInstructionOperand.SmaliDualKeyOperand smaliDualKeyOperand = (SmaliInstructionOperand.SmaliDualKeyOperand) operand;
            smaliDualKeyOperand.setKey(getKey());
            smaliDualKeyOperand.setKey2(((DualKeyReference) this).getKey2());
        } else if (operandType.hasSectionId()) {
            ((SmaliInstructionOperand.SmaliKeyOperand) operand).setKey(getKey());
        } else if (operandType == OperandType.LABEL) {
            ((SmaliInstructionOperand.SmaliLabelOperand) operand).getLabel().setLabelName(((InstructionLabel) this).getLabelName());
        }
    }

    @Override // com.reandroid.dex.ins.Ins
    void toSmaliRegisters(SmaliInstruction smaliInstruction) {
        RegistersIterator registersIterator;
        int size;
        super.toSmaliRegisters(smaliInstruction);
        SmaliRegisterSet registerSet = smaliInstruction.getRegisterSet();
        RegisterFormat format = registerSet.getFormat();
        if (format == RegisterFormat.NONE || (size = (registersIterator = getRegistersIterator()).size()) == 0) {
            return;
        }
        RegisterReference mo7821get = registersIterator.mo7821get(0);
        registerSet.addRegister(mo7821get.isParameter(), mo7821get.getNumber());
        for (int i = format.isRange() ? size - 1 : 1; i < size; i++) {
            RegisterReference mo7821get2 = registersIterator.mo7821get(i);
            registerSet.addRegister(mo7821get2.isParameter(), mo7821get2.getNumber());
        }
    }

    private static boolean areEqual(RegistersSet registersSet, RegistersSet registersSet2) {
        int registersCount;
        if (registersSet == registersSet2) {
            return true;
        }
        if (registersSet == null || (registersCount = registersSet.getRegistersCount()) != registersSet2.getRegistersCount()) {
            return false;
        }
        for (int i = 0; i < registersCount; i++) {
            if (registersSet.getRegister(i) != registersSet2.getRegister(i)) {
                return false;
            }
        }
        return true;
    }

    public static String buildTrace(SizeXIns sizeXIns, IdItem idItem, int i) {
        InstructionList instructionList = sizeXIns.getInstructionList();
        if (instructionList == null) {
            return "removed instruction";
        }
        CodeItem codeItem = instructionList.getCodeItem();
        if (codeItem == null) {
            return "removed instruction list";
        }
        if (codeItem.getParent() == null) {
            return "removed code item";
        }
        MethodDef methodDef = codeItem.getMethodDef();
        StringBuilder sb = new StringBuilder();
        if (methodDef != null) {
            sb.append("method = ");
            sb.append(methodDef.getKey());
            sb.append(", ");
        }
        sb.append(sizeXIns.getOpcode());
        String debugString = toDebugString(idItem);
        if (debugString == null) {
            debugString = HexUtil.toHex(i, 1);
        }
        sb.append(", key = '");
        sb.append(debugString);
        sb.append('\'');
        return sb.toString();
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
