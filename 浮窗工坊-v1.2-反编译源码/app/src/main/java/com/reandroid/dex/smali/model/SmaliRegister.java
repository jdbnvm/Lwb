package com.reandroid.dex.smali.model;

import com.reandroid.dex.common.Register;
import com.reandroid.dex.common.RegisterFormat;
import com.reandroid.dex.common.RegistersTable;
import com.reandroid.dex.smali.SmaliParseException;
import com.reandroid.dex.smali.SmaliReader;
import com.reandroid.dex.smali.SmaliWriter;
import java.io.IOException;

/* loaded from: classes2.dex */
public class SmaliRegister extends Smali {
    private int number;
    private boolean parameter;

    public Register toRegister() {
        return toRegister(null);
    }

    public Register toRegister(RegistersTable registersTable) {
        return new Register(getNumber(), isParameter(), registersTable);
    }

    public boolean isParameter() {
        return this.parameter;
    }

    public void setParameter(boolean z) {
        this.parameter = z;
    }

    public int getNumber() {
        return this.number;
    }

    public void setNumber(int i) {
        this.number = i;
    }

    @Override // com.reandroid.dex.smali.model.Smali, com.reandroid.dex.smali.SmaliFormat
    public void append(SmaliWriter smaliWriter) throws IOException {
        if (isParameter()) {
            smaliWriter.append('p');
        } else {
            smaliWriter.append('v');
        }
        smaliWriter.appendInteger(getNumber());
    }

    @Override // com.reandroid.dex.smali.SmaliParser
    public void parse(SmaliReader smaliReader) throws IOException {
        smaliReader.skipSpaces();
        int position = smaliReader.position();
        setParameter(SmaliParseException.expect(smaliReader, 'v', 'p') == 'p');
        setNumber(smaliReader.readInteger());
        if (smaliReader.isValidateRegisters()) {
            validate(smaliReader, position);
        }
    }

    private void validate(SmaliReader smaliReader, int i) throws IOException {
        RegistersTable registersTable;
        int i2;
        SmaliRegisterSet smaliRegisterSet = (SmaliRegisterSet) getParentInstance(SmaliRegisterSet.class);
        if (smaliRegisterSet == null || (registersTable = smaliRegisterSet.getRegistersTable()) == null) {
            return;
        }
        int number = getNumber();
        if (number < 0) {
            throw new IOException(smaliReader.getOrigin(i) + " Negative register " + toString());
        }
        if (number > 65535) {
            throw new IOException(smaliReader.getOrigin(i) + " Register " + toString() + " out of range");
        }
        int registersCount = registersTable.getRegistersCount();
        int localRegistersCount = registersTable.getLocalRegistersCount();
        boolean isParameter = isParameter();
        if (isParameter) {
            number += localRegistersCount;
        }
        if (number >= registersCount) {
            throw new IOException(smaliReader.getOrigin(i) + " Register " + toString() + "(r" + number + ") is out of bounds (check .local/.registers definition)");
        }
        if (number < localRegistersCount) {
            if (isParameter) {
                throw new IOException(smaliReader.getOrigin(i) + " Register " + toString() + "(r" + number + ") is NOT parameter (p) (check .locals definition)");
            }
        } else if (!isParameter) {
            throw new IOException(smaliReader.getOrigin(i) + " Register " + toString() + "(r" + number + ") is NOT local register (v) (check .locals definition)");
        }
        RegisterFormat format = smaliRegisterSet.getFormat();
        int indexOfIdentity = smaliRegisterSet.indexOfIdentity(this);
        if (format.isOut() && indexOfIdentity > 4) {
            throw new IOException(smaliReader.getOrigin(i) + " A list of registers can only have a maximum of 5 registers. Use the <op>/range alternate opcode instead.");
        }
        int limit = format.limit(indexOfIdentity);
        if (number > limit) {
            throw new IOException(smaliReader.getOrigin(i) + " Invalid register: " + toString() + ". Must be between v0 and v" + limit + ", inclusive.");
        }
        if (format.isWide(indexOfIdentity) && (i2 = number + 1) >= registersCount) {
            throw new IOException(smaliReader.getOrigin(i) + " Wide high register " + toString() + "(r" + number + ", r" + i2 + ") is out of bounds (check .local/.registers definition)");
        }
    }

    @Override // com.reandroid.dex.smali.model.Smali
    public String toString() {
        return (isParameter() ? "p" : "v") + getNumber();
    }
}
