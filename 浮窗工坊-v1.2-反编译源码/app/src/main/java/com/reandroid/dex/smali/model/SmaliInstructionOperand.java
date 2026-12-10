package com.reandroid.dex.smali.model;

import androidx.collection.SieveCacheKt;
import com.reandroid.dex.common.OperandType;
import com.reandroid.dex.ins.Opcode;
import com.reandroid.dex.key.CallSiteKey;
import com.reandroid.dex.key.DualKeyReference;
import com.reandroid.dex.key.FieldKey;
import com.reandroid.dex.key.Key;
import com.reandroid.dex.key.KeyReference;
import com.reandroid.dex.key.MethodHandleKey;
import com.reandroid.dex.key.MethodKey;
import com.reandroid.dex.key.ProtoKey;
import com.reandroid.dex.key.StringKey;
import com.reandroid.dex.key.TypeKey;
import com.reandroid.dex.sections.SectionType;
import com.reandroid.dex.smali.SmaliParseException;
import com.reandroid.dex.smali.SmaliReader;
import com.reandroid.dex.smali.SmaliWriter;
import com.reandroid.utils.ObjectsUtil;
import java.io.IOException;

/* loaded from: classes2.dex */
public abstract class SmaliInstructionOperand extends Smali {
    public static final SmaliInstructionOperand NO_OPERAND = new SmaliInstructionOperand() { // from class: com.reandroid.dex.smali.model.SmaliInstructionOperand.1
        @Override // com.reandroid.dex.smali.model.SmaliInstructionOperand, com.reandroid.dex.smali.model.Smali, com.reandroid.dex.smali.SmaliFormat
        public void append(SmaliWriter smaliWriter) {
        }

        public boolean equals(Object obj) {
            return obj == this;
        }

        @Override // com.reandroid.dex.smali.model.SmaliInstructionOperand
        public long getValueAsLong() {
            return -1L;
        }

        @Override // com.reandroid.dex.smali.model.Smali
        void setParent(Smali smali) {
        }

        @Override // com.reandroid.dex.smali.model.SmaliInstructionOperand
        public OperandType getOperandType() {
            return OperandType.NONE;
        }

        @Override // com.reandroid.dex.smali.model.SmaliInstructionOperand, com.reandroid.dex.smali.SmaliParser
        public void parse(SmaliReader smaliReader) {
            smaliReader.skipSpaces();
        }

        @Override // com.reandroid.dex.smali.model.SmaliInstructionOperand
        public void parse(Opcode<?> opcode, SmaliReader smaliReader) {
            smaliReader.skipSpaces();
        }

        public int hashCode() {
            return super.hashCode();
        }
    };

    @Override // com.reandroid.dex.smali.model.Smali, com.reandroid.dex.smali.SmaliFormat
    public abstract void append(SmaliWriter smaliWriter) throws IOException;

    public abstract OperandType getOperandType();

    public abstract long getValueAsLong();

    public abstract void parse(Opcode<?> opcode, SmaliReader smaliReader) throws IOException;

    @Override // com.reandroid.dex.smali.SmaliParser
    public abstract void parse(SmaliReader smaliReader) throws IOException;

    public static class SmaliLabelOperand extends SmaliInstructionOperand {
        private final SmaliLabel label;

        public SmaliLabelOperand() {
            SmaliLabel smaliLabel = new SmaliLabel();
            this.label = smaliLabel;
            smaliLabel.setParent(this);
        }

        public SmaliLabel getLabel() {
            return this.label;
        }

        @Override // com.reandroid.dex.smali.model.SmaliInstructionOperand
        public long getValueAsLong() {
            return getLabel().getIntegerData();
        }

        @Override // com.reandroid.dex.smali.model.SmaliInstructionOperand
        public OperandType getOperandType() {
            return OperandType.LABEL;
        }

        @Override // com.reandroid.dex.smali.model.SmaliInstructionOperand, com.reandroid.dex.smali.model.Smali, com.reandroid.dex.smali.SmaliFormat
        public void append(SmaliWriter smaliWriter) throws IOException {
            getLabel().append(smaliWriter);
        }

        @Override // com.reandroid.dex.smali.model.SmaliInstructionOperand, com.reandroid.dex.smali.SmaliParser
        public void parse(SmaliReader smaliReader) throws IOException {
            getLabel().parse(smaliReader);
        }

        @Override // com.reandroid.dex.smali.model.SmaliInstructionOperand
        public void parse(Opcode<?> opcode, SmaliReader smaliReader) throws IOException {
            getLabel().parse(smaliReader);
        }
    }

    public static class SmaliHexOperand extends SmaliInstructionOperand {
        private SmaliValueNumber<?> valueNumber = new SmaliValueInteger();

        public void setNumber(Number number) {
            setNumberValue(SmaliValueNumber.createFor(number));
        }

        public SmaliValueNumber<?> getValueNumber() {
            return this.valueNumber;
        }

        public void setNumberValue(SmaliValueNumber<?> smaliValueNumber) {
            this.valueNumber = smaliValueNumber;
            if (smaliValueNumber != null) {
                smaliValueNumber.setParent(this);
            }
        }

        @Override // com.reandroid.dex.smali.model.SmaliInstructionOperand
        public long getValueAsLong() {
            return getValueNumber().getValueAsLong();
        }

        @Override // com.reandroid.dex.smali.model.SmaliInstructionOperand
        public OperandType getOperandType() {
            return OperandType.HEX;
        }

        @Override // com.reandroid.dex.smali.model.SmaliInstructionOperand, com.reandroid.dex.smali.model.Smali, com.reandroid.dex.smali.SmaliFormat
        public void append(SmaliWriter smaliWriter) throws IOException {
            smaliWriter.appendOptional(getValueNumber());
        }

        @Override // com.reandroid.dex.smali.model.SmaliInstructionOperand, com.reandroid.dex.smali.SmaliParser
        public void parse(SmaliReader smaliReader) throws IOException {
            parse(null, smaliReader);
        }

        @Override // com.reandroid.dex.smali.model.SmaliInstructionOperand
        public void parse(Opcode<?> opcode, SmaliReader smaliReader) throws IOException {
            smaliReader.skipSpaces();
            int position = smaliReader.position();
            SmaliValueNumber<?> createNumber = SmaliValueNumber.createNumber(smaliReader);
            setNumberValue(createNumber);
            createNumber.parse(smaliReader);
            validate(opcode, smaliReader, position);
        }

        private void validate(Opcode<?> opcode, SmaliReader smaliReader, int i) throws IOException {
            if (opcode == null || opcode == Opcode.CONST_WIDE) {
                return;
            }
            long valueAsLong = getValueAsLong();
            if (valueAsLong < -8 || valueAsLong > 7) {
                if (opcode == Opcode.CONST_4) {
                    throw new IOException(smaliReader.getOrigin(i) + " Invalid literal value: " + valueAsLong + ". Must be between -8 and 7, inclusive.");
                }
                if (opcode == Opcode.CONST_16 || opcode == Opcode.CONST_WIDE_16) {
                    if (((-65536) & valueAsLong) != 0) {
                        if (valueAsLong < -32768 || valueAsLong > 32767) {
                            throw new IOException(smaliReader.getOrigin(i) + " " + valueAsLong + " cannot fit into a short");
                        }
                        return;
                    }
                    return;
                }
                if (opcode == Opcode.CONST_HIGH16) {
                    if ((65535 & valueAsLong) != 0) {
                        throw new IOException(smaliReader.getOrigin(i) + "Invalid literal value: " + valueAsLong + ". Low 16 bits must be zeroed out");
                    }
                    if (valueAsLong < SieveCacheKt.NodeMetaAndPreviousMask || valueAsLong > SieveCacheKt.NodeLinkMask) {
                        throw new IOException(smaliReader.getOrigin(i) + " " + valueAsLong + " cannot fit into an int");
                    }
                    return;
                }
                if (opcode == Opcode.CONST_WIDE_HIGH16) {
                    if ((281474976710655L & valueAsLong) != 0) {
                        throw new IOException(smaliReader.getOrigin(i) + " Invalid literal value: " + valueAsLong + ". Low 48 bits must be zeroed out");
                    }
                } else if (opcode == Opcode.CONST || opcode == Opcode.CONST_WIDE_32) {
                    if (valueAsLong < SieveCacheKt.NodeMetaAndPreviousMask || valueAsLong > SieveCacheKt.NodeLinkMask) {
                        throw new IOException(smaliReader.getOrigin(i) + " " + valueAsLong + " cannot fit into an int");
                    }
                }
            }
        }

        public boolean equals(Object obj) {
            if (this == obj) {
                return true;
            }
            if (obj == null || getClass() != obj.getClass()) {
                return false;
            }
            return ObjectsUtil.equals(getValueNumber(), ((SmaliHexOperand) obj).getValueNumber());
        }

        public int hashCode() {
            return ObjectsUtil.hash(getValueNumber());
        }
    }

    public static class SmaliDecimalOperand extends SmaliInstructionOperand {
        private int number;

        public int getNumber() {
            return this.number;
        }

        public void setNumber(int i) {
            this.number = i;
        }

        @Override // com.reandroid.dex.smali.model.SmaliInstructionOperand
        public long getValueAsLong() {
            return this.number;
        }

        @Override // com.reandroid.dex.smali.model.SmaliInstructionOperand
        public OperandType getOperandType() {
            return OperandType.DECIMAL;
        }

        @Override // com.reandroid.dex.smali.model.SmaliInstructionOperand, com.reandroid.dex.smali.model.Smali, com.reandroid.dex.smali.SmaliFormat
        public void append(SmaliWriter smaliWriter) throws IOException {
            smaliWriter.appendInteger(getNumber());
        }

        @Override // com.reandroid.dex.smali.model.SmaliInstructionOperand, com.reandroid.dex.smali.SmaliParser
        public void parse(SmaliReader smaliReader) throws IOException {
            smaliReader.skipSpaces();
            setNumber(smaliReader.readInteger());
        }

        @Override // com.reandroid.dex.smali.model.SmaliInstructionOperand
        public void parse(Opcode<?> opcode, SmaliReader smaliReader) throws IOException {
            smaliReader.skipSpaces();
            setNumber(smaliReader.readInteger());
        }

        public boolean equals(Object obj) {
            if (this == obj) {
                return true;
            }
            return obj != null && getClass() == obj.getClass() && getNumber() == ((SmaliDecimalOperand) obj).getNumber();
        }

        public int hashCode() {
            return getNumber() + 31;
        }
    }

    public static class SmaliKeyOperand extends SmaliInstructionOperand implements KeyReference {
        private Key key;
        private final OperandType operandType;

        @Override // com.reandroid.dex.smali.model.SmaliInstructionOperand
        public long getValueAsLong() {
            return -1L;
        }

        public SmaliKeyOperand(OperandType operandType) {
            this.operandType = operandType;
        }

        @Override // com.reandroid.dex.key.KeyItem
        public Key getKey() {
            return this.key;
        }

        @Override // com.reandroid.dex.key.KeyReference
        public void setKey(Key key) {
            this.key = key;
        }

        @Override // com.reandroid.dex.smali.model.SmaliInstructionOperand
        public OperandType getOperandType() {
            return this.operandType;
        }

        @Override // com.reandroid.dex.smali.model.SmaliInstructionOperand, com.reandroid.dex.smali.model.Smali, com.reandroid.dex.smali.SmaliFormat
        public void append(SmaliWriter smaliWriter) throws IOException {
            Key key = getKey();
            if (key != null) {
                key.append(smaliWriter);
            }
        }

        @Override // com.reandroid.dex.smali.model.SmaliInstructionOperand, com.reandroid.dex.smali.SmaliParser
        public void parse(SmaliReader smaliReader) throws IOException {
            setKey(parseKey(getOperandType().getSectionType(), smaliReader));
        }

        @Override // com.reandroid.dex.smali.model.SmaliInstructionOperand
        public void parse(Opcode<?> opcode, SmaliReader smaliReader) throws IOException {
            setKey(parseKey(opcode.getSectionType(), smaliReader));
        }

        Key parseKey(SectionType<?> sectionType, SmaliReader smaliReader) throws IOException {
            if (sectionType == SectionType.STRING_ID) {
                return StringKey.read(smaliReader);
            }
            if (sectionType == SectionType.TYPE_ID) {
                return TypeKey.read(smaliReader);
            }
            if (sectionType == SectionType.FIELD_ID) {
                return FieldKey.read(smaliReader);
            }
            if (sectionType == SectionType.PROTO_ID) {
                return ProtoKey.read(smaliReader);
            }
            if (sectionType == SectionType.METHOD_ID) {
                return MethodKey.read(smaliReader);
            }
            if (sectionType == SectionType.CALL_SITE_ID) {
                return CallSiteKey.read(smaliReader);
            }
            if (sectionType == SectionType.METHOD_HANDLE) {
                return MethodHandleKey.read(smaliReader);
            }
            throw new SmaliParseException("Undefined section type: " + sectionType, smaliReader);
        }

        public boolean equals(Object obj) {
            if (this == obj) {
                return true;
            }
            if (obj == null || getClass() != obj.getClass()) {
                return false;
            }
            return ObjectsUtil.equals(getKey(), ((SmaliKeyOperand) obj).getKey());
        }

        public int hashCode() {
            return ObjectsUtil.hash(getKey());
        }
    }

    public static class SmaliDualKeyOperand extends SmaliKeyOperand implements DualKeyReference {
        private Key key2;

        public SmaliDualKeyOperand(OperandType operandType) {
            super(operandType);
        }

        @Override // com.reandroid.dex.key.DualKeyReference
        public Key getKey2() {
            return this.key2;
        }

        @Override // com.reandroid.dex.key.DualKeyReference
        public void setKey2(Key key) {
            this.key2 = key;
        }

        @Override // com.reandroid.dex.smali.model.SmaliInstructionOperand.SmaliKeyOperand, com.reandroid.dex.smali.model.SmaliInstructionOperand, com.reandroid.dex.smali.model.Smali, com.reandroid.dex.smali.SmaliFormat
        public void append(SmaliWriter smaliWriter) throws IOException {
            super.append(smaliWriter);
            smaliWriter.append(", ");
            Key key2 = getKey2();
            if (key2 != null) {
                key2.append(smaliWriter);
            }
        }

        @Override // com.reandroid.dex.smali.model.SmaliInstructionOperand.SmaliKeyOperand, com.reandroid.dex.smali.model.SmaliInstructionOperand, com.reandroid.dex.smali.SmaliParser
        public void parse(SmaliReader smaliReader) throws IOException {
            super.parse(smaliReader);
            smaliReader.skipWhitespaces();
            SmaliParseException.expect(smaliReader, ',');
            smaliReader.skipWhitespaces();
            setKey2(parseKey(getOperandType().getSectionType2(), smaliReader));
        }

        @Override // com.reandroid.dex.smali.model.SmaliInstructionOperand.SmaliKeyOperand, com.reandroid.dex.smali.model.SmaliInstructionOperand
        public void parse(Opcode<?> opcode, SmaliReader smaliReader) throws IOException {
            super.parse(opcode, smaliReader);
            smaliReader.skipWhitespaces();
            SmaliParseException.expect(smaliReader, ',');
            smaliReader.skipWhitespaces();
            setKey2(parseKey(opcode.getSectionType2(), smaliReader));
        }

        @Override // com.reandroid.dex.smali.model.SmaliInstructionOperand.SmaliKeyOperand
        public boolean equals(Object obj) {
            if (this == obj) {
                return true;
            }
            if (obj != null && getClass() == obj.getClass()) {
                SmaliDualKeyOperand smaliDualKeyOperand = (SmaliDualKeyOperand) obj;
                if (ObjectsUtil.equals(getKey(), smaliDualKeyOperand.getKey()) && ObjectsUtil.equals(getKey2(), smaliDualKeyOperand.getKey2())) {
                    return true;
                }
            }
            return false;
        }

        @Override // com.reandroid.dex.smali.model.SmaliInstructionOperand.SmaliKeyOperand
        public int hashCode() {
            return ObjectsUtil.hash(getKey(), getKey2());
        }
    }
}
