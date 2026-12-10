package com.reandroid.dex.smali.model;

import com.reandroid.dex.debug.DebugElementType;
import com.reandroid.dex.debug.DebugLineNumberBlock;
import com.reandroid.dex.program.DebugLineNumber;
import com.reandroid.dex.program.InstructionLabelType;
import com.reandroid.dex.smali.SmaliParseException;
import com.reandroid.dex.smali.SmaliReader;
import com.reandroid.dex.smali.SmaliRegion;
import com.reandroid.dex.smali.SmaliWriter;
import java.io.IOException;

/* loaded from: classes2.dex */
public class SmaliLineNumber extends SmaliDebugElement implements DebugLineNumber, SmaliRegion {
    private int number;

    @Override // com.reandroid.dex.program.DebugLineNumber
    public int getLineNumber() {
        return this.number;
    }

    public void setLineNumber(int i) {
        this.number = i;
    }

    @Override // com.reandroid.dex.smali.model.SmaliDebugElement
    public DebugElementType<DebugLineNumberBlock> getDebugElementType() {
        return DebugElementType.LINE_NUMBER;
    }

    @Override // com.reandroid.dex.smali.model.SmaliDebugElement, com.reandroid.dex.program.InstructionLabel
    public InstructionLabelType getLabelType() {
        return InstructionLabelType.LINE;
    }

    @Override // com.reandroid.dex.smali.model.SmaliDebug, com.reandroid.dex.smali.model.Smali, com.reandroid.dex.smali.SmaliFormat
    public void append(SmaliWriter smaliWriter) throws IOException {
        super.append(smaliWriter);
        smaliWriter.appendInteger(getLineNumber());
    }

    @Override // com.reandroid.dex.smali.model.SmaliDebug, com.reandroid.dex.smali.model.SmaliCode, com.reandroid.dex.smali.SmaliParser
    public void parse(SmaliReader smaliReader) throws IOException {
        smaliReader.skipWhitespaces();
        SmaliParseException.expect(smaliReader, getSmaliDirective());
        smaliReader.skipWhitespaces();
        setLineNumber(smaliReader.readInteger());
    }

    @Override // com.reandroid.dex.smali.model.Smali
    public String toString() {
        return DebugLineNumber.formatToString(this);
    }
}
