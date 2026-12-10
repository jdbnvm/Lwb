package com.reandroid.dex.key;

import com.reandroid.dex.common.DexUtils;
import com.reandroid.dex.smali.SmaliReader;
import com.reandroid.dex.smali.SmaliWriter;
import com.reandroid.utils.HexUtil;
import com.reandroid.utils.NumberX;
import com.reandroid.utils.StringsUtil;
import java.io.IOException;

/* loaded from: classes2.dex */
public abstract class PrimitiveKey implements Key {
    private static PrimitiveKey FALSE_KEY;
    private static PrimitiveKey TRUE_KEY;

    @Override // com.reandroid.dex.key.Key, com.reandroid.dex.smali.SmaliFormat
    public abstract void append(SmaliWriter smaliWriter) throws IOException;

    @Override // com.reandroid.dex.key.Key
    public abstract Object asObject();

    public abstract long getValueAsLong();

    public boolean isBoolean() {
        return false;
    }

    public boolean isByte() {
        return false;
    }

    public boolean isChar() {
        return false;
    }

    public boolean isDouble() {
        return false;
    }

    public boolean isFloat() {
        return false;
    }

    public boolean isInteger() {
        return false;
    }

    public boolean isLong() {
        return false;
    }

    public boolean isNumber() {
        return false;
    }

    public boolean isShort() {
        return false;
    }

    public boolean isX() {
        return false;
    }

    public abstract TypeKey valueType();

    public abstract int width();

    @Override // com.reandroid.dex.key.Key, java.lang.Comparable
    public int compareTo(Object obj) {
        if (obj == this) {
            return 0;
        }
        if (!(obj instanceof PrimitiveKey)) {
            return StringsUtil.compareToString(this, obj);
        }
        return Long.compare(getValueAsLong(), ((PrimitiveKey) obj).getValueAsLong());
    }

    /* renamed from: of */
    public static PrimitiveKey m151of(boolean z) {
        if (z) {
            PrimitiveKey primitiveKey = TRUE_KEY;
            if (primitiveKey != null) {
                return primitiveKey;
            }
            BooleanKey booleanKey = new BooleanKey(true);
            TRUE_KEY = booleanKey;
            return booleanKey;
        }
        PrimitiveKey primitiveKey2 = FALSE_KEY;
        if (primitiveKey2 != null) {
            return primitiveKey2;
        }
        BooleanKey booleanKey2 = new BooleanKey(false);
        FALSE_KEY = booleanKey2;
        return booleanKey2;
    }

    /* renamed from: of */
    public static PrimitiveKey m143of(byte b) {
        return new ByteKey(b);
    }

    /* renamed from: of */
    public static PrimitiveKey m144of(char c) {
        return new CharKey(c);
    }

    /* renamed from: of */
    public static PrimitiveKey m145of(double d) {
        return new DoubleKey(d);
    }

    /* renamed from: of */
    public static PrimitiveKey m146of(float f) {
        return new FloatKey(f);
    }

    /* renamed from: of */
    public static PrimitiveKey m147of(int i) {
        return new IntegerKey(i);
    }

    /* renamed from: of */
    public static PrimitiveKey m149of(long j) {
        return new LongKey(j);
    }

    /* renamed from: of */
    public static PrimitiveKey m150of(short s) {
        return new ShortKey(s);
    }

    /* renamed from: of */
    public static PrimitiveKey m148of(int i, long j) {
        return new NumberXKey(i, j);
    }

    public static PrimitiveKey parse(String str) {
        return PrimitiveKeyHelper.parse(str);
    }

    public static PrimitiveKey readSafe(SmaliReader smaliReader) {
        return PrimitiveKeyHelper.readSafe(smaliReader);
    }

    public static abstract class NumberKey extends PrimitiveKey {
        @Override // com.reandroid.dex.key.PrimitiveKey, com.reandroid.dex.key.Key
        public abstract Number asObject();

        @Override // com.reandroid.dex.key.PrimitiveKey
        public boolean isNumber() {
            return true;
        }

        public String toString() {
            return asObject().toString();
        }
    }

    public static class BooleanKey extends PrimitiveKey {
        private final boolean value;

        @Override // com.reandroid.dex.key.PrimitiveKey
        public boolean isBoolean() {
            return true;
        }

        @Override // com.reandroid.dex.key.PrimitiveKey
        public int width() {
            return 0;
        }

        public BooleanKey(boolean z) {
            this.value = z;
        }

        public boolean value() {
            return this.value;
        }

        @Override // com.reandroid.dex.key.PrimitiveKey, com.reandroid.dex.key.Key
        public Boolean asObject() {
            return Boolean.valueOf(value());
        }

        @Override // com.reandroid.dex.key.PrimitiveKey
        public long getValueAsLong() {
            return value() ? 1L : 0L;
        }

        @Override // com.reandroid.dex.key.PrimitiveKey
        public TypeKey valueType() {
            return TypeKey.TYPE_Z;
        }

        public int hashCode() {
            return value() ? 1 : 0;
        }

        public boolean equals(Object obj) {
            if (obj == this) {
                return true;
            }
            return obj != null && obj.getClass() == getClass() && value() == ((BooleanKey) obj).value();
        }

        @Override // com.reandroid.dex.key.PrimitiveKey, com.reandroid.dex.key.Key, com.reandroid.dex.smali.SmaliFormat
        public void append(SmaliWriter smaliWriter) throws IOException {
            smaliWriter.append((CharSequence) (value() ? "true" : "false"));
        }

        public String toString() {
            return value() ? "true" : "false";
        }
    }

    public static class ByteKey extends NumberKey {
        private final byte value;

        @Override // com.reandroid.dex.key.PrimitiveKey
        public boolean isByte() {
            return true;
        }

        @Override // com.reandroid.dex.key.PrimitiveKey
        public int width() {
            return 1;
        }

        public ByteKey(byte b) {
            this.value = b;
        }

        public byte value() {
            return this.value;
        }

        @Override // com.reandroid.dex.key.PrimitiveKey.NumberKey, com.reandroid.dex.key.PrimitiveKey, com.reandroid.dex.key.Key
        public Byte asObject() {
            return Byte.valueOf(this.value);
        }

        @Override // com.reandroid.dex.key.PrimitiveKey
        public long getValueAsLong() {
            return value();
        }

        @Override // com.reandroid.dex.key.PrimitiveKey
        public TypeKey valueType() {
            return TypeKey.TYPE_B;
        }

        public int hashCode() {
            return value();
        }

        public boolean equals(Object obj) {
            if (obj == this) {
                return true;
            }
            return obj != null && obj.getClass() == getClass() && value() == ((ByteKey) obj).value();
        }

        @Override // com.reandroid.dex.key.PrimitiveKey, com.reandroid.dex.key.Key, com.reandroid.dex.smali.SmaliFormat
        public void append(SmaliWriter smaliWriter) throws IOException {
            smaliWriter.appendHex(value());
        }

        @Override // com.reandroid.dex.key.PrimitiveKey.NumberKey
        public String toString() {
            return HexUtil.toSignedHex((int) value()) + "t";
        }
    }

    public static class CharKey extends PrimitiveKey {
        private final char value;

        @Override // com.reandroid.dex.key.PrimitiveKey
        public boolean isChar() {
            return true;
        }

        @Override // com.reandroid.dex.key.PrimitiveKey
        public int width() {
            return 0;
        }

        public CharKey(char c) {
            this.value = c;
        }

        public char value() {
            return this.value;
        }

        @Override // com.reandroid.dex.key.PrimitiveKey, com.reandroid.dex.key.Key
        public Character asObject() {
            return Character.valueOf(this.value);
        }

        @Override // com.reandroid.dex.key.PrimitiveKey
        public long getValueAsLong() {
            return value();
        }

        @Override // com.reandroid.dex.key.PrimitiveKey
        public TypeKey valueType() {
            return TypeKey.TYPE_C;
        }

        public int hashCode() {
            return value();
        }

        public boolean equals(Object obj) {
            if (obj == this) {
                return true;
            }
            return obj != null && obj.getClass() == getClass() && value() == ((CharKey) obj).value();
        }

        @Override // com.reandroid.dex.key.PrimitiveKey, com.reandroid.dex.key.Key, com.reandroid.dex.smali.SmaliFormat
        public void append(SmaliWriter smaliWriter) throws IOException {
            smaliWriter.append((CharSequence) DexUtils.quoteChar(value()));
        }

        public String toString() {
            return DexUtils.quoteChar(value());
        }
    }

    public static class DoubleKey extends NumberKey {
        private final double value;

        @Override // com.reandroid.dex.key.PrimitiveKey
        public boolean isDouble() {
            return true;
        }

        @Override // com.reandroid.dex.key.PrimitiveKey
        public int width() {
            return 8;
        }

        public DoubleKey(double d) {
            this.value = d;
        }

        public double value() {
            return this.value;
        }

        @Override // com.reandroid.dex.key.PrimitiveKey.NumberKey, com.reandroid.dex.key.PrimitiveKey, com.reandroid.dex.key.Key
        public Double asObject() {
            return Double.valueOf(this.value);
        }

        @Override // com.reandroid.dex.key.PrimitiveKey
        public long getValueAsLong() {
            return Double.doubleToLongBits(value());
        }

        @Override // com.reandroid.dex.key.PrimitiveKey
        public TypeKey valueType() {
            return TypeKey.TYPE_D;
        }

        @Override // com.reandroid.dex.key.PrimitiveKey, com.reandroid.dex.key.Key, java.lang.Comparable
        public int compareTo(Object obj) {
            if (obj == this) {
                return 0;
            }
            if (!(obj instanceof DoubleKey)) {
                return StringsUtil.compareToString(this, obj);
            }
            return Double.compare(value(), ((DoubleKey) obj).value());
        }

        public int hashCode() {
            return Double.hashCode(value());
        }

        public boolean equals(Object obj) {
            if (obj == this) {
                return true;
            }
            return obj != null && obj.getClass() == getClass() && Double.doubleToLongBits(value()) == Double.doubleToLongBits(((DoubleKey) obj).value());
        }

        @Override // com.reandroid.dex.key.PrimitiveKey, com.reandroid.dex.key.Key, com.reandroid.dex.smali.SmaliFormat
        public void append(SmaliWriter smaliWriter) throws IOException {
            smaliWriter.append(value());
        }

        @Override // com.reandroid.dex.key.PrimitiveKey.NumberKey
        public String toString() {
            return Double.toString(value());
        }
    }

    public static class FloatKey extends NumberKey {
        private final float value;

        @Override // com.reandroid.dex.key.PrimitiveKey
        public boolean isFloat() {
            return true;
        }

        @Override // com.reandroid.dex.key.PrimitiveKey
        public int width() {
            return 4;
        }

        public FloatKey(float f) {
            this.value = f;
        }

        public float value() {
            return this.value;
        }

        @Override // com.reandroid.dex.key.PrimitiveKey.NumberKey, com.reandroid.dex.key.PrimitiveKey, com.reandroid.dex.key.Key
        public Float asObject() {
            return Float.valueOf(this.value);
        }

        @Override // com.reandroid.dex.key.PrimitiveKey
        public long getValueAsLong() {
            return Float.floatToIntBits(value());
        }

        @Override // com.reandroid.dex.key.PrimitiveKey
        public TypeKey valueType() {
            return TypeKey.TYPE_F;
        }

        @Override // com.reandroid.dex.key.PrimitiveKey, com.reandroid.dex.key.Key, java.lang.Comparable
        public int compareTo(Object obj) {
            if (obj == this) {
                return 0;
            }
            if (!(obj instanceof FloatKey)) {
                return StringsUtil.compareToString(this, obj);
            }
            return Float.compare(value(), ((FloatKey) obj).value());
        }

        public int hashCode() {
            return Float.hashCode(value());
        }

        public boolean equals(Object obj) {
            if (obj == this) {
                return true;
            }
            return obj != null && obj.getClass() == getClass() && Float.floatToIntBits(value()) == Float.floatToIntBits(((FloatKey) obj).value());
        }

        @Override // com.reandroid.dex.key.PrimitiveKey, com.reandroid.dex.key.Key, com.reandroid.dex.smali.SmaliFormat
        public void append(SmaliWriter smaliWriter) throws IOException {
            smaliWriter.append(value());
        }

        @Override // com.reandroid.dex.key.PrimitiveKey.NumberKey
        public String toString() {
            return value() + "f";
        }
    }

    public static class IntegerKey extends NumberKey {
        private final int value;

        @Override // com.reandroid.dex.key.PrimitiveKey
        public boolean isInteger() {
            return true;
        }

        @Override // com.reandroid.dex.key.PrimitiveKey
        public int width() {
            return 4;
        }

        public IntegerKey(int i) {
            this.value = i;
        }

        public int value() {
            return this.value;
        }

        @Override // com.reandroid.dex.key.PrimitiveKey.NumberKey, com.reandroid.dex.key.PrimitiveKey, com.reandroid.dex.key.Key
        public Integer asObject() {
            return Integer.valueOf(value());
        }

        @Override // com.reandroid.dex.key.PrimitiveKey
        public long getValueAsLong() {
            return value();
        }

        @Override // com.reandroid.dex.key.PrimitiveKey
        public TypeKey valueType() {
            return TypeKey.TYPE_I;
        }

        public int hashCode() {
            return value();
        }

        public boolean equals(Object obj) {
            if (obj == this) {
                return true;
            }
            return obj != null && obj.getClass() == getClass() && value() == ((IntegerKey) obj).value();
        }

        @Override // com.reandroid.dex.key.PrimitiveKey, com.reandroid.dex.key.Key, com.reandroid.dex.smali.SmaliFormat
        public void append(SmaliWriter smaliWriter) throws IOException {
            smaliWriter.appendHex(value());
        }

        @Override // com.reandroid.dex.key.PrimitiveKey.NumberKey
        public String toString() {
            return HexUtil.toSignedHex(asObject().intValue());
        }
    }

    public static class LongKey extends NumberKey {
        private final long value;

        @Override // com.reandroid.dex.key.PrimitiveKey
        public boolean isLong() {
            return true;
        }

        @Override // com.reandroid.dex.key.PrimitiveKey
        public int width() {
            return 8;
        }

        public LongKey(long j) {
            this.value = j;
        }

        public long value() {
            return this.value;
        }

        @Override // com.reandroid.dex.key.PrimitiveKey.NumberKey, com.reandroid.dex.key.PrimitiveKey, com.reandroid.dex.key.Key
        public Long asObject() {
            return Long.valueOf(this.value);
        }

        @Override // com.reandroid.dex.key.PrimitiveKey
        public long getValueAsLong() {
            return value();
        }

        @Override // com.reandroid.dex.key.PrimitiveKey
        public TypeKey valueType() {
            return TypeKey.TYPE_J;
        }

        public int hashCode() {
            return Long.hashCode(value());
        }

        public boolean equals(Object obj) {
            if (obj == this) {
                return true;
            }
            return obj != null && obj.getClass() == getClass() && value() == ((LongKey) obj).value();
        }

        @Override // com.reandroid.dex.key.PrimitiveKey, com.reandroid.dex.key.Key, com.reandroid.dex.smali.SmaliFormat
        public void append(SmaliWriter smaliWriter) throws IOException {
            smaliWriter.appendHex(value());
        }

        @Override // com.reandroid.dex.key.PrimitiveKey.NumberKey
        public String toString() {
            return HexUtil.toSignedHex(asObject().longValue());
        }
    }

    public static class ShortKey extends NumberKey {
        private final short value;

        @Override // com.reandroid.dex.key.PrimitiveKey
        public boolean isShort() {
            return true;
        }

        @Override // com.reandroid.dex.key.PrimitiveKey
        public int width() {
            return 2;
        }

        public ShortKey(short s) {
            this.value = s;
        }

        public short value() {
            return this.value;
        }

        @Override // com.reandroid.dex.key.PrimitiveKey.NumberKey, com.reandroid.dex.key.PrimitiveKey, com.reandroid.dex.key.Key
        public Short asObject() {
            return Short.valueOf(this.value);
        }

        @Override // com.reandroid.dex.key.PrimitiveKey
        public long getValueAsLong() {
            return value();
        }

        @Override // com.reandroid.dex.key.PrimitiveKey
        public TypeKey valueType() {
            return TypeKey.TYPE_S;
        }

        public int hashCode() {
            return value();
        }

        public boolean equals(Object obj) {
            if (obj == this) {
                return true;
            }
            return obj != null && obj.getClass() == getClass() && value() == ((ShortKey) obj).value();
        }

        @Override // com.reandroid.dex.key.PrimitiveKey, com.reandroid.dex.key.Key, com.reandroid.dex.smali.SmaliFormat
        public void append(SmaliWriter smaliWriter) throws IOException {
            smaliWriter.appendHex(value());
        }

        @Override // com.reandroid.dex.key.PrimitiveKey.NumberKey
        public String toString() {
            return HexUtil.toSignedHex((int) value()) + "S";
        }
    }

    public static class NumberXKey extends NumberKey {
        private final long value;
        private final int width;

        @Override // com.reandroid.dex.key.PrimitiveKey
        public boolean isX() {
            return true;
        }

        @Override // com.reandroid.dex.key.PrimitiveKey
        public TypeKey valueType() {
            return null;
        }

        public NumberXKey(int i, long j) {
            this.width = i;
            this.value = j;
        }

        public long value() {
            return this.value;
        }

        @Override // com.reandroid.dex.key.PrimitiveKey.NumberKey, com.reandroid.dex.key.PrimitiveKey, com.reandroid.dex.key.Key
        public Number asObject() {
            int width = width();
            long value = value();
            if (width == 1) {
                return Byte.valueOf((byte) value);
            }
            if (width == 2) {
                return Short.valueOf((short) value);
            }
            if (width == 4) {
                return Integer.valueOf((int) value);
            }
            if (width == 8) {
                return Long.valueOf(value);
            }
            return NumberX.valueOf(width(), value());
        }

        @Override // com.reandroid.dex.key.PrimitiveKey
        public int width() {
            return this.width;
        }

        @Override // com.reandroid.dex.key.PrimitiveKey
        public long getValueAsLong() {
            return value();
        }

        public int hashCode() {
            return Long.hashCode(value());
        }

        public boolean equals(Object obj) {
            if (obj == this) {
                return true;
            }
            return obj != null && obj.getClass() == getClass() && value() == ((NumberXKey) obj).value();
        }

        @Override // com.reandroid.dex.key.PrimitiveKey, com.reandroid.dex.key.Key, com.reandroid.dex.smali.SmaliFormat
        public void append(SmaliWriter smaliWriter) throws IOException {
            smaliWriter.appendHex(value());
        }

        @Override // com.reandroid.dex.key.PrimitiveKey.NumberKey
        public String toString() {
            return NumberX.toHexString(width(), value());
        }
    }
}
