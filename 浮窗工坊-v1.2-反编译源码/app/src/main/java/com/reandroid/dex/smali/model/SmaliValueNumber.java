package com.reandroid.dex.smali.model;

import com.reandroid.dex.key.Key;
import com.reandroid.dex.key.PrimitiveKey;
import com.reandroid.dex.smali.SmaliParseException;
import com.reandroid.dex.smali.SmaliReader;
import com.reandroid.utils.NumberX;
import com.reandroid.utils.ObjectsUtil;
import java.io.IOException;
import java.lang.Number;

/* loaded from: classes2.dex */
public abstract class SmaliValueNumber<T extends Number> extends SmaliValue {
    @Override // com.reandroid.dex.smali.model.SmaliValue, com.reandroid.dex.key.KeyItem
    public abstract PrimitiveKey getKey();

    public abstract T getNumber();

    public abstract long getValueAsLong();

    public abstract int getWidth();

    @Override // com.reandroid.dex.smali.model.SmaliValue, com.reandroid.dex.key.KeyReference
    public abstract void setKey(Key key);

    public abstract void setNumber(T t);

    public boolean equals(Object obj) {
        if (obj == this) {
            return true;
        }
        if (obj == null || getClass() != obj.getClass()) {
            return false;
        }
        return ObjectsUtil.equals(getKey(), ((SmaliValueNumber) obj).getKey());
    }

    public int hashCode() {
        return ObjectsUtil.hash(getKey());
    }

    public static <T1 extends Number> SmaliValueNumber<T1> createFor(T1 t1) {
        return (SmaliValueNumber<T1>) createUnchecked(t1);
    }

    private static SmaliValueNumber<?> createUnchecked(Number number) {
        number.getClass();
        if (number instanceof Byte) {
            return new SmaliValueByte(((Byte) number).byteValue());
        }
        if (number instanceof Short) {
            return new SmaliValueShort(((Short) number).shortValue());
        }
        if (number instanceof Integer) {
            return new SmaliValueInteger(((Integer) number).intValue());
        }
        if (number instanceof Long) {
            return new SmaliValueLong(((Long) number).longValue());
        }
        if (number instanceof Float) {
            return new SmaliValueFloat(((Float) number).floatValue());
        }
        if (number instanceof Double) {
            return new SmaliValueDouble(((Double) number).doubleValue());
        }
        if (number instanceof NumberX) {
            return new SmaliValueX((NumberX) number);
        }
        throw new RuntimeException("Unrecognized number class: " + number.getClass());
    }

    public static SmaliValueNumber<?> createNumber(SmaliReader smaliReader) throws IOException {
        smaliReader.skipSpaces();
        int position = smaliReader.position();
        byte b = smaliReader.get(position);
        if (b == 45 || b == 43) {
            position++;
            b = smaliReader.get(position);
        }
        if (b == 48 && smaliReader.get(position + 1) == 120) {
            byte b2 = smaliReader.get(smaliReader.indexOfWhiteSpaceOrComment() - 1);
            if (b2 == 116) {
                return new SmaliValueByte();
            }
            if (b2 == 83 || b2 == 115) {
                return new SmaliValueShort();
            }
            if (b2 == 76) {
                return new SmaliValueLong();
            }
            return new SmaliValueInteger();
        }
        if (smaliReader.startsWith(new byte[]{73, 110, 102, 105, 110, 105, 116, 121}, position)) {
            if (smaliReader.get(8 + position) == 102) {
                return new SmaliValueFloat();
            }
            return new SmaliValueDouble();
        }
        if (smaliReader.startsWith(new byte[]{78, 97, 78}, position)) {
            if (smaliReader.get(3 + position) == 102) {
                return new SmaliValueFloat();
            }
            return new SmaliValueDouble();
        }
        if (b > 57 || b < 48) {
            if (b == 39) {
                return new SmaliValueChar();
            }
            throw new SmaliParseException("Unrecognized number format", smaliReader);
        }
        int indexOfWhiteSpaceOrComment = smaliReader.indexOfWhiteSpaceOrComment();
        byte b3 = smaliReader.get(indexOfWhiteSpaceOrComment - 1);
        int indexOfBeforeLineEnd = smaliReader.indexOfBeforeLineEnd('.');
        if (indexOfBeforeLineEnd <= 0 || indexOfBeforeLineEnd >= indexOfWhiteSpaceOrComment) {
            if (b3 == 76) {
                return new SmaliValueLong();
            }
            return new SmaliValueInteger();
        }
        if (b3 == 102) {
            return new SmaliValueFloat();
        }
        return new SmaliValueDouble();
    }
}
