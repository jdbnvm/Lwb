package org.p017jf.dexlib2.formatter;

import java.io.IOException;
import java.io.Writer;
import java.util.Iterator;
import org.p017jf.dexlib2.MethodHandleType;
import org.p017jf.dexlib2.iface.AnnotationElement;
import org.p017jf.dexlib2.iface.reference.CallSiteReference;
import org.p017jf.dexlib2.iface.reference.FieldReference;
import org.p017jf.dexlib2.iface.reference.MethodHandleReference;
import org.p017jf.dexlib2.iface.reference.MethodProtoReference;
import org.p017jf.dexlib2.iface.reference.MethodReference;
import org.p017jf.dexlib2.iface.reference.Reference;
import org.p017jf.dexlib2.iface.reference.StringReference;
import org.p017jf.dexlib2.iface.reference.TypeReference;
import org.p017jf.dexlib2.iface.value.AnnotationEncodedValue;
import org.p017jf.dexlib2.iface.value.ArrayEncodedValue;
import org.p017jf.dexlib2.iface.value.BooleanEncodedValue;
import org.p017jf.dexlib2.iface.value.ByteEncodedValue;
import org.p017jf.dexlib2.iface.value.CharEncodedValue;
import org.p017jf.dexlib2.iface.value.DoubleEncodedValue;
import org.p017jf.dexlib2.iface.value.EncodedValue;
import org.p017jf.dexlib2.iface.value.EnumEncodedValue;
import org.p017jf.dexlib2.iface.value.FieldEncodedValue;
import org.p017jf.dexlib2.iface.value.FloatEncodedValue;
import org.p017jf.dexlib2.iface.value.IntEncodedValue;
import org.p017jf.dexlib2.iface.value.LongEncodedValue;
import org.p017jf.dexlib2.iface.value.MethodEncodedValue;
import org.p017jf.dexlib2.iface.value.MethodHandleEncodedValue;
import org.p017jf.dexlib2.iface.value.MethodTypeEncodedValue;
import org.p017jf.dexlib2.iface.value.ShortEncodedValue;
import org.p017jf.dexlib2.iface.value.StringEncodedValue;
import org.p017jf.dexlib2.iface.value.TypeEncodedValue;

/* loaded from: classes3.dex */
public class DexFormattedWriter extends Writer {
    static final /* synthetic */ boolean $assertionsDisabled = false;
    protected final Writer writer;

    public DexFormattedWriter(Writer writer) {
        this.writer = writer;
    }

    public void writeMethodDescriptor(MethodReference methodReference) throws IOException {
        writeType(methodReference.getDefiningClass());
        this.writer.write("->");
        writeSimpleName(methodReference.getName());
        this.writer.write(40);
        Iterator<? extends CharSequence> it = methodReference.getParameterTypes().iterator();
        while (it.hasNext()) {
            writeType(it.next());
        }
        this.writer.write(41);
        writeType(methodReference.getReturnType());
    }

    public void writeShortMethodDescriptor(MethodReference methodReference) throws IOException {
        writeSimpleName(methodReference.getName());
        this.writer.write(40);
        Iterator<? extends CharSequence> it = methodReference.getParameterTypes().iterator();
        while (it.hasNext()) {
            writeType(it.next());
        }
        this.writer.write(41);
        writeType(methodReference.getReturnType());
    }

    public void writeMethodProtoDescriptor(MethodProtoReference methodProtoReference) throws IOException {
        this.writer.write(40);
        Iterator<? extends CharSequence> it = methodProtoReference.getParameterTypes().iterator();
        while (it.hasNext()) {
            writeType(it.next());
        }
        this.writer.write(41);
        writeType(methodProtoReference.getReturnType());
    }

    public void writeFieldDescriptor(FieldReference fieldReference) throws IOException {
        writeType(fieldReference.getDefiningClass());
        this.writer.write("->");
        writeSimpleName(fieldReference.getName());
        this.writer.write(58);
        writeType(fieldReference.getType());
    }

    public void writeShortFieldDescriptor(FieldReference fieldReference) throws IOException {
        writeSimpleName(fieldReference.getName());
        this.writer.write(58);
        writeType(fieldReference.getType());
    }

    public void writeMethodHandle(MethodHandleReference methodHandleReference) throws IOException {
        this.writer.write(MethodHandleType.toString(methodHandleReference.getMethodHandleType()));
        this.writer.write(64);
        Reference memberReference = methodHandleReference.getMemberReference();
        if (memberReference instanceof MethodReference) {
            writeMethodDescriptor((MethodReference) memberReference);
        } else {
            writeFieldDescriptor((FieldReference) memberReference);
        }
    }

    public void writeCallSite(CallSiteReference callSiteReference) throws IOException {
        writeSimpleName(callSiteReference.getName());
        this.writer.write(40);
        writeQuotedString(callSiteReference.getMethodName());
        this.writer.write(", ");
        writeMethodProtoDescriptor(callSiteReference.getMethodProto());
        for (EncodedValue encodedValue : callSiteReference.getExtraArguments()) {
            this.writer.write(", ");
            writeEncodedValue(encodedValue);
        }
        this.writer.write(")@");
        if (callSiteReference.getMethodHandle().getMethodHandleType() != 4) {
            throw new IllegalArgumentException("The linker method handle for a call site must be of type invoke-static");
        }
        writeMethodDescriptor((MethodReference) callSiteReference.getMethodHandle().getMemberReference());
    }

    public void writeType(CharSequence charSequence) throws IOException {
        for (int i = 0; i < charSequence.length(); i++) {
            char charAt = charSequence.charAt(i);
            if (charAt == 'L') {
                writeClass(charSequence.subSequence(i, charSequence.length()));
                return;
            }
            if (charAt != '[') {
                if (charAt == 'Z' || charAt == 'B' || charAt == 'S' || charAt == 'C' || charAt == 'I' || charAt == 'J' || charAt == 'F' || charAt == 'D' || charAt == 'V') {
                    this.writer.write(charAt);
                    if (i != charSequence.length() - 1) {
                        throw new IllegalArgumentException(String.format("Invalid type string: %s", charSequence));
                    }
                    return;
                }
                throw new IllegalArgumentException(String.format("Invalid type string: %s", charSequence));
            }
            this.writer.write(charAt);
        }
        throw new IllegalArgumentException(String.format("Invalid type string: %s", charSequence));
    }

    /* JADX WARN: Code restructure failed: missing block: B:19:0x006d, code lost:
    
        if (r1 != (r8.length() - 1)) goto L22;
     */
    /* JADX WARN: Code restructure failed: missing block: B:21:0x0073, code lost:
    
        if (r8.charAt(r1) != ';') goto L22;
     */
    /* JADX WARN: Code restructure failed: missing block: B:22:0x0075, code lost:
    
        return;
     */
    /* JADX WARN: Code restructure failed: missing block: B:24:0x0083, code lost:
    
        throw new java.lang.IllegalArgumentException(java.lang.String.format("Invalid type string: %s", r8));
     */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    protected void writeClass(CharSequence charSequence) throws IOException {
        this.writer.write(charSequence.charAt(0));
        int i = 1;
        int i2 = 1;
        while (true) {
            if (i >= charSequence.length()) {
                break;
            }
            char charAt = charSequence.charAt(i);
            if (charAt == '/') {
                if (i == i2) {
                    throw new IllegalArgumentException(String.format("Invalid type string: %s", charSequence));
                }
                writeSimpleName(charSequence.subSequence(i2, i));
                this.writer.write(charSequence.charAt(i));
                i2 = i + 1;
            } else if (charAt == ';') {
                if (i == i2) {
                    throw new IllegalArgumentException(String.format("Invalid type string: %s", charSequence));
                }
                writeSimpleName(charSequence.subSequence(i2, i));
                this.writer.write(charSequence.charAt(i));
            }
            i++;
        }
    }

    protected void writeSimpleName(CharSequence charSequence) throws IOException {
        this.writer.append(charSequence);
    }

    public void writeQuotedString(CharSequence charSequence) throws IOException {
        this.writer.write(34);
        String obj = charSequence.toString();
        for (int i = 0; i < obj.length(); i++) {
            char charAt = obj.charAt(i);
            if (charAt >= ' ' && charAt < 127) {
                if (charAt == '\'' || charAt == '\"' || charAt == '\\') {
                    this.writer.write(92);
                }
                this.writer.write(charAt);
            } else {
                if (charAt <= 127) {
                    if (charAt == '\t') {
                        this.writer.write("\\t");
                    } else if (charAt == '\n') {
                        this.writer.write("\\n");
                    } else if (charAt == '\r') {
                        this.writer.write("\\r");
                    }
                }
                this.writer.write("\\u");
                this.writer.write(Character.forDigit(charAt >> '\f', 16));
                this.writer.write(Character.forDigit((charAt >> '\b') & 15, 16));
                this.writer.write(Character.forDigit((charAt >> 4) & 15, 16));
                this.writer.write(Character.forDigit(charAt & 15, 16));
            }
        }
        this.writer.write(34);
    }

    public void writeEncodedValue(EncodedValue encodedValue) throws IOException {
        int valueType = encodedValue.getValueType();
        if (valueType == 0) {
            this.writer.write(String.format("0x%x", Byte.valueOf(((ByteEncodedValue) encodedValue).getValue())));
            return;
        }
        if (valueType == 6) {
            this.writer.write(String.format("0x%x", Long.valueOf(((LongEncodedValue) encodedValue).getValue())));
            return;
        }
        if (valueType == 2) {
            this.writer.write(String.format("0x%x", Short.valueOf(((ShortEncodedValue) encodedValue).getValue())));
            return;
        }
        if (valueType == 3) {
            this.writer.write(String.format("0x%x", Integer.valueOf(((CharEncodedValue) encodedValue).getValue())));
            return;
        }
        if (valueType == 4) {
            this.writer.write(String.format("0x%x", Integer.valueOf(((IntEncodedValue) encodedValue).getValue())));
            return;
        }
        if (valueType == 16) {
            this.writer.write(Float.toString(((FloatEncodedValue) encodedValue).getValue()));
            return;
        }
        if (valueType == 17) {
            this.writer.write(Double.toString(((DoubleEncodedValue) encodedValue).getValue()));
            return;
        }
        switch (valueType) {
            case 21:
                writeMethodProtoDescriptor(((MethodTypeEncodedValue) encodedValue).getValue());
                return;
            case 22:
                writeMethodHandle(((MethodHandleEncodedValue) encodedValue).getValue());
                return;
            case 23:
                writeQuotedString(((StringEncodedValue) encodedValue).getValue());
                return;
            case 24:
                writeType(((TypeEncodedValue) encodedValue).getValue());
                return;
            case 25:
                writeFieldDescriptor(((FieldEncodedValue) encodedValue).getValue());
                return;
            case 26:
                writeMethodDescriptor(((MethodEncodedValue) encodedValue).getValue());
                return;
            case 27:
                writeFieldDescriptor(((EnumEncodedValue) encodedValue).getValue());
                return;
            case 28:
                writeArray((ArrayEncodedValue) encodedValue);
                return;
            case 29:
                writeAnnotation((AnnotationEncodedValue) encodedValue);
                return;
            case 30:
                this.writer.write("null");
                return;
            case 31:
                this.writer.write(Boolean.toString(((BooleanEncodedValue) encodedValue).getValue()));
                return;
            default:
                throw new IllegalArgumentException("Unknown encoded value type");
        }
    }

    protected void writeAnnotation(AnnotationEncodedValue annotationEncodedValue) throws IOException {
        this.writer.write("Annotation[");
        writeType(annotationEncodedValue.getType());
        for (AnnotationElement annotationElement : annotationEncodedValue.getElements()) {
            this.writer.write(", ");
            writeSimpleName(annotationElement.getName());
            this.writer.write(61);
            writeEncodedValue(annotationElement.getValue());
        }
        this.writer.write(93);
    }

    protected void writeArray(ArrayEncodedValue arrayEncodedValue) throws IOException {
        this.writer.write("Array[");
        boolean z = true;
        for (EncodedValue encodedValue : arrayEncodedValue.getValue()) {
            if (z) {
                z = false;
            } else {
                this.writer.write(", ");
            }
            writeEncodedValue(encodedValue);
        }
        this.writer.write(93);
    }

    public void writeReference(Reference reference) throws IOException {
        if (reference instanceof StringReference) {
            writeQuotedString((StringReference) reference);
            return;
        }
        if (reference instanceof TypeReference) {
            writeType((TypeReference) reference);
            return;
        }
        if (reference instanceof FieldReference) {
            writeFieldDescriptor((FieldReference) reference);
            return;
        }
        if (reference instanceof MethodReference) {
            writeMethodDescriptor((MethodReference) reference);
            return;
        }
        if (reference instanceof MethodProtoReference) {
            writeMethodProtoDescriptor((MethodProtoReference) reference);
        } else if (reference instanceof MethodHandleReference) {
            writeMethodHandle((MethodHandleReference) reference);
        } else {
            if (reference instanceof CallSiteReference) {
                writeCallSite((CallSiteReference) reference);
                return;
            }
            throw new IllegalArgumentException(String.format("Not a known reference type: %s", reference.getClass()));
        }
    }

    @Override // java.io.Writer
    public void write(int i) throws IOException {
        this.writer.write(i);
    }

    @Override // java.io.Writer
    public void write(char[] cArr) throws IOException {
        this.writer.write(cArr);
    }

    @Override // java.io.Writer
    public void write(char[] cArr, int i, int i2) throws IOException {
        this.writer.write(cArr, i, i2);
    }

    @Override // java.io.Writer
    public void write(String str) throws IOException {
        this.writer.write(str);
    }

    @Override // java.io.Writer
    public void write(String str, int i, int i2) throws IOException {
        this.writer.write(str, i, i2);
    }

    @Override // java.io.Writer, java.lang.Appendable
    public Writer append(CharSequence charSequence) throws IOException {
        return this.writer.append(charSequence);
    }

    @Override // java.io.Writer, java.lang.Appendable
    public Writer append(CharSequence charSequence, int i, int i2) throws IOException {
        return this.writer.append(charSequence, i, i2);
    }

    @Override // java.io.Writer, java.lang.Appendable
    public Writer append(char c) throws IOException {
        return this.writer.append(c);
    }

    @Override // java.io.Writer, java.io.Flushable
    public void flush() throws IOException {
        this.writer.flush();
    }

    @Override // java.io.Writer, java.io.Closeable, java.lang.AutoCloseable
    public void close() throws IOException {
        this.writer.close();
    }
}
