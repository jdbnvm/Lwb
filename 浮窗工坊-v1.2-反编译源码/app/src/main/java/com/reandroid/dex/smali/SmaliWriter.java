package com.reandroid.dex.smali;

import androidx.collection.SieveCacheKt;
import com.reandroid.dex.common.DexUtils;
import com.reandroid.dex.common.Modifier;
import com.reandroid.dex.common.RegistersTable;
import com.reandroid.dex.key.MethodKey;
import com.reandroid.dex.key.TypeKey;
import com.reandroid.dex.program.InstructionLabel;
import com.reandroid.dex.smali.formatters.SequentialLabelFactory;
import com.reandroid.utils.HexUtil;
import com.reandroid.utils.StringsUtil;
import com.reandroid.utils.p014io.FileUtil;
import java.io.Closeable;
import java.io.File;
import java.io.IOException;
import java.io.OutputStream;
import java.io.OutputStreamWriter;
import java.io.StringWriter;
import java.io.Writer;
import java.nio.charset.StandardCharsets;
import java.util.Iterator;

/* loaded from: classes2.dex */
public class SmaliWriter implements Appendable, Closeable {
    private static final int INDENT_STEP = 4;
    private int columnNumber;
    private StringBuilder comment;
    private RegistersTable currentRegistersTable;
    private int indent;
    private boolean indentRequested;
    private int lineNumber;
    private OutputStream outputStream;
    private SequentialLabelFactory sequentialLabelFactory;
    private boolean stateWritingFields;
    private boolean stateWritingInstructions;
    private boolean state_new_line;
    private Writer writer;
    private SmaliWriterSetting writerSetting;

    public SmaliWriter(Writer writer) {
        this();
        this.writer = writer;
    }

    public SmaliWriter(SmaliWriterSetting smaliWriterSetting) {
        this();
        this.writerSetting = smaliWriterSetting;
    }

    public SmaliWriter() {
        this.lineNumber = 1;
        this.state_new_line = true;
    }

    public void onWriteClass(TypeKey typeKey) throws IOException {
        SmaliWriterSetting writerSetting = getWriterSetting();
        if (writerSetting == null || !writerSetting.isEnableComments()) {
            return;
        }
        writerSetting.writeClassComment(this, typeKey);
    }

    public void onWriteMethod(MethodKey methodKey) throws IOException {
        SmaliWriterSetting writerSetting = getWriterSetting();
        if (writerSetting == null || !writerSetting.isEnableComments()) {
            return;
        }
        writerSetting.writeMethodComment(this, methodKey);
    }

    public void setWriter(File file) throws IOException {
        setWriter(FileUtil.outputStream(file));
    }

    public void setWriter(OutputStream outputStream) {
        setWriter(new OutputStreamWriter(outputStream, StandardCharsets.UTF_8));
        this.outputStream = outputStream;
    }

    public void setWriter(Writer writer) {
        reset();
        if (writer != this.writer) {
            this.outputStream = null;
        }
        this.writer = writer;
    }

    @Override // java.lang.Appendable
    public SmaliWriter append(CharSequence charSequence) throws IOException {
        write(charSequence, 0, charSequence.length());
        return this;
    }

    @Override // java.lang.Appendable
    public SmaliWriter append(CharSequence charSequence, int i, int i2) throws IOException {
        write(charSequence, i, i2);
        return this;
    }

    @Override // java.lang.Appendable
    public SmaliWriter append(char c) throws IOException {
        write(c);
        return this;
    }

    public void appendRegister(int i) throws IOException {
        RegistersTable currentRegistersTable = getCurrentRegistersTable();
        if (currentRegistersTable == null) {
            throw new IOException("Current registers table not set");
        }
        currentRegistersTable.getRegisterFor(i).append(this);
    }

    public void appendAllWithDoubleNewLine(Iterator<? extends SmaliFormat> it) throws IOException {
        while (it.hasNext()) {
            if (!this.state_new_line) {
                newLine();
            }
            if (this.indent == 0) {
                newLine();
            }
            it.next().append(this);
        }
    }

    public void appendAllWithIndent(Iterator<? extends SmaliFormat> it) throws IOException {
        boolean z = false;
        while (it.hasNext()) {
            if (!z) {
                indentPlus();
            }
            newLine();
            it.next().append(this);
            z = true;
        }
        if (z) {
            indentMinus();
        }
    }

    public void appendAll(Iterator<? extends SmaliFormat> it) throws IOException {
        appendAll(it, true);
    }

    public void appendAll(Iterator<? extends SmaliFormat> it, boolean z) throws IOException {
        boolean z2 = false;
        while (it.hasNext()) {
            if (z && z2) {
                newLine();
            }
            it.next().append(this);
            z2 = true;
        }
    }

    public void appendModifiers(Iterator<? extends Modifier> it) throws IOException {
        while (it.hasNext()) {
            it.next().append(this);
        }
    }

    public boolean appendOptional(SmaliFormat smaliFormat) throws IOException {
        if (smaliFormat == null) {
            return false;
        }
        smaliFormat.append(this);
        return true;
    }

    public boolean appendOptional(SmaliFormat smaliFormat, String str) throws IOException {
        if (smaliFormat == null) {
            return false;
        }
        newLine();
        appendCommentNewLine(str);
        smaliFormat.append(this);
        return true;
    }

    public void appendRequired(SmaliFormat smaliFormat) throws IOException {
        if (smaliFormat == null) {
            throw new IOException("Null SmaliFormat");
        }
        smaliFormat.append(this);
    }

    public void append(double d) throws IOException {
        append((CharSequence) Double.toString(d));
    }

    public void append(float f) throws IOException {
        append((CharSequence) Float.toString(f));
        append('f');
    }

    public void appendInteger(int i) throws IOException {
        append((CharSequence) Integer.toString(i));
    }

    public void appendHex(byte b) throws IOException {
        append((CharSequence) HexUtil.toSignedHex((int) b));
        append('t');
    }

    public void appendHex(short s) throws IOException {
        append((CharSequence) HexUtil.toSignedHex((int) s));
        append('S');
    }

    public void appendHex(int i) throws IOException {
        append((CharSequence) HexUtil.toSignedHex(i));
        appendResourceIdComment(i);
    }

    public void appendHex(long j) throws IOException {
        append((CharSequence) HexUtil.toSignedHex(j));
        append('L');
        appendResourceIdComment(j);
    }

    public void appendHex(int i, long j) throws IOException {
        append((CharSequence) HexUtil.toSignedHex(j));
        if (i == 1) {
            append('t');
        } else if (i == 2) {
            append('S');
        } else if (i == 8 && (SieveCacheKt.NodeMetaAndPreviousMask & j) != 0) {
            append('L');
        }
        appendResourceIdComment(j);
    }

    public void appendResourceIdComment(long j) throws IOException {
        SmaliWriterSetting writerSetting = getWriterSetting();
        if (writerSetting != null) {
            writerSetting.writeResourceIdComment(this, j);
        }
    }

    public void appendResourceIdComment(int i) throws IOException {
        SmaliWriterSetting writerSetting = getWriterSetting();
        if (writerSetting != null) {
            writerSetting.writeResourceIdComment(this, i);
        }
    }

    public void appendLabelName(String str) throws IOException {
        SequentialLabelFactory sequentialLabelFactory = getSequentialLabelFactory();
        if (sequentialLabelFactory != null) {
            str = sequentialLabelFactory.get(str);
        }
        append((CharSequence) str);
    }

    public void newLineDouble() throws IOException {
        newLine(2);
    }

    public void newLine() throws IOException {
        newLine(1);
    }

    public void newLine(int i) throws IOException {
        if ((this.lineNumber == 1 && this.columnNumber == 0) || i == 0) {
            return;
        }
        flushComment();
        for (int i2 = 0; i2 < i; i2++) {
            this.writer.append('\n');
        }
        this.columnNumber = 0;
        this.lineNumber += i;
        this.state_new_line = true;
        this.indentRequested = true;
    }

    private void flushIndent() throws IOException {
        if (this.indentRequested) {
            writeIndent();
        }
    }

    private void writeIndent() throws IOException {
        this.indentRequested = false;
        Writer writer = this.writer;
        int i = this.indent;
        for (int i2 = 0; i2 < i; i2++) {
            writer.append(' ');
        }
    }

    public void appendCommentNewLine(String str) {
        appendComment(str, true);
    }

    public void appendComment(String str) {
        appendComment(str, false);
    }

    public void appendComment(String str, boolean z) {
        if (StringsUtil.isEmpty(str) || !isEnableComments()) {
            return;
        }
        if (z) {
            try {
                newLine();
            } catch (IOException unused) {
            }
        }
        StringBuilder sb = this.comment;
        if (sb == null || sb.length() == 0) {
            sb = new StringBuilder();
            this.comment = sb;
            if (this.indent != 0 || this.columnNumber != 0) {
                sb.append("    ");
            }
            sb.append('#');
            sb.append(' ');
            this.columnNumber += 2;
        } else {
            sb.append(' ');
            this.columnNumber++;
        }
        int length = sb.length();
        escapeCommentCharacters(sb, str);
        this.columnNumber += sb.length() - length;
    }

    private void escapeCommentCharacters(StringBuilder sb, String str) {
        int length = str.length();
        for (int i = 0; i < length; i++) {
            char charAt = str.charAt(i);
            if (charAt == '\n') {
                sb.append('\\');
                sb.append('n');
            } else if (charAt == '\t') {
                sb.append('\\');
                sb.append('t');
            } else if (charAt == '\r') {
                sb.append('\\');
                sb.append('r');
            } else if (charAt == '\b') {
                sb.append('\\');
                sb.append('b');
            } else if (charAt == '\f') {
                sb.append('\\');
                sb.append('f');
            } else if (charAt == ' ') {
                sb.append(' ');
            } else if (charAt < ' ' || !Character.isDefined(charAt)) {
                DexUtils.encodeToHexChar(sb, charAt);
            } else if (charAt == 133 || charAt == 8232 || charAt == 8233) {
                DexUtils.encodeToHexChar(sb, charAt);
            } else {
                sb.append(charAt);
            }
        }
    }

    public Appendable getCommentAppender() {
        if (!isEnableComments()) {
            return null;
        }
        StringBuilder sb = this.comment;
        if (sb == null) {
            sb = new StringBuilder();
            this.comment = sb;
            if (this.indent != 0 || this.columnNumber != 0) {
                sb.append("    ");
            }
            sb.append('#');
            sb.append(' ');
            this.columnNumber += 2;
        }
        return sb;
    }

    private void flushComment() throws IOException {
        StringBuilder sb = this.comment;
        if (sb == null) {
            return;
        }
        append((CharSequence) sb.toString());
        this.comment = null;
    }

    public int getLineNumber() {
        return this.lineNumber;
    }

    public int getColumnNumber() {
        return this.columnNumber;
    }

    public void indentPlus() {
        this.indent += 4;
    }

    public void indentMinus() {
        int i = this.indent - 4;
        this.indent = i;
        if (i < 0) {
            this.indent = 0;
        }
    }

    public void indentReset() {
        this.indent = 0;
    }

    private void write(CharSequence charSequence, int i, int i2) throws IOException {
        while (i < i2) {
            write(charSequence.charAt(i));
            i++;
        }
    }

    private void write(char c) throws IOException {
        flushIndent();
        this.writer.append(c);
        this.columnNumber++;
        this.state_new_line = false;
    }

    public SmaliWriterSetting getWriterSetting() {
        return this.writerSetting;
    }

    public void setWriterSetting(SmaliWriterSetting smaliWriterSetting) {
        this.writerSetting = smaliWriterSetting;
    }

    public boolean isLocalRegistersCount() {
        SmaliWriterSetting writerSetting = getWriterSetting();
        if (writerSetting != null) {
            return writerSetting.isLocalRegistersCount();
        }
        return true;
    }

    public boolean isEnableComments() {
        SmaliWriterSetting writerSetting = getWriterSetting();
        if (writerSetting != null) {
            return writerSetting.isEnableComments();
        }
        return true;
    }

    public SequentialLabelFactory getSequentialLabelFactory() {
        return this.sequentialLabelFactory;
    }

    private SequentialLabelFactory getOrCreateSequentialLabelFactory() {
        SequentialLabelFactory sequentialLabelFactory = this.sequentialLabelFactory;
        SmaliWriterSetting writerSetting = getWriterSetting();
        if (writerSetting != null) {
            if (!writerSetting.isSequentialLabel()) {
                return null;
            }
            if (sequentialLabelFactory == null) {
                SequentialLabelFactory sequentialLabelFactory2 = new SequentialLabelFactory();
                this.sequentialLabelFactory = sequentialLabelFactory2;
                return sequentialLabelFactory2;
            }
        }
        return sequentialLabelFactory;
    }

    public void setSequentialLabelFactory(SequentialLabelFactory sequentialLabelFactory) {
        this.sequentialLabelFactory = sequentialLabelFactory;
    }

    public boolean isCommentUnicodeStrings() {
        SmaliWriterSetting writerSetting = getWriterSetting();
        if (writerSetting != null && writerSetting.isEnableComments() && writerSetting.isCommentUnicodeStrings()) {
            return this.stateWritingFields || this.stateWritingInstructions;
        }
        return false;
    }

    @Override // java.io.Closeable, java.lang.AutoCloseable
    public void close() throws IOException {
        Writer writer = this.writer;
        if (writer != null) {
            flushComment();
            this.writer = null;
            writer.close();
            OutputStream outputStream = this.outputStream;
            this.outputStream = null;
            if (outputStream != null) {
                outputStream.close();
            }
        }
    }

    public void reset() {
        this.indent = 0;
        this.lineNumber = 1;
        this.columnNumber = 0;
        this.comment = null;
        this.indentRequested = false;
    }

    public RegistersTable getCurrentRegistersTable() {
        return this.currentRegistersTable;
    }

    public void setCurrentRegistersTable(RegistersTable registersTable) {
        this.currentRegistersTable = registersTable;
        if (registersTable == null) {
            clearSequentialLabels();
        }
    }

    public void setStateWritingFields(boolean z) {
        this.stateWritingFields = z;
    }

    public void setStateWritingInstructions(boolean z) {
        this.stateWritingInstructions = z;
    }

    public void buildLabels(Iterator<? extends InstructionLabel> it) {
        SequentialLabelFactory orCreateSequentialLabelFactory = getOrCreateSequentialLabelFactory();
        if (orCreateSequentialLabelFactory != null) {
            orCreateSequentialLabelFactory.build(it);
        }
    }

    public void clearSequentialLabels() {
        SequentialLabelFactory sequentialLabelFactory = getSequentialLabelFactory();
        if (sequentialLabelFactory != null) {
            sequentialLabelFactory.reset();
        }
    }

    public String toString() {
        return "line = " + getLineNumber() + ", column = " + getColumnNumber();
    }

    public static String toString(SmaliFormat smaliFormat) throws IOException {
        return toString(new SmaliWriter(), smaliFormat);
    }

    public static String toString(SmaliWriter smaliWriter, SmaliFormat smaliFormat) throws IOException {
        StringWriter stringWriter = new StringWriter();
        smaliWriter.setWriter(stringWriter);
        smaliFormat.append(smaliWriter);
        smaliWriter.close();
        return stringWriter.toString();
    }

    public static String toStringSafe(SmaliFormat smaliFormat) {
        return toStringSafe(smaliFormat, true);
    }

    public static String toStringSafe(SmaliFormat smaliFormat, boolean z) {
        if (smaliFormat == null) {
            return "# null";
        }
        StringWriter stringWriter = new StringWriter();
        SmaliWriter smaliWriter = new SmaliWriter(stringWriter);
        if (!z && smaliWriter.getWriterSetting() == null) {
            SmaliWriterSetting smaliWriterSetting = new SmaliWriterSetting();
            smaliWriterSetting.setEnableComments(false);
            smaliWriter.setWriterSetting(smaliWriterSetting);
        }
        try {
            smaliFormat.append(smaliWriter);
            smaliWriter.close();
            return stringWriter.toString();
        } catch (IOException e) {
            return "# " + e.toString();
        }
    }
}
