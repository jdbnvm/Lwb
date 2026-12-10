package org.p017jf.dexlib2.immutable.value;

import java.util.List;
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
import org.p017jf.util.ExceptionWithContext;
import org.p017jf.util.ImmutableConverter;

/* loaded from: classes3.dex */
public class ImmutableEncodedValueFactory {
    private static final ImmutableConverter<ImmutableEncodedValue, EncodedValue> CONVERTER = new ImmutableConverter<ImmutableEncodedValue, EncodedValue>() { // from class: org.jf.dexlib2.immutable.value.ImmutableEncodedValueFactory.1
        /* JADX INFO: Access modifiers changed from: protected */
        @Override // org.p017jf.util.ImmutableConverter
        public boolean isImmutable(EncodedValue encodedValue) {
            return encodedValue instanceof ImmutableEncodedValue;
        }

        /* JADX INFO: Access modifiers changed from: protected */
        @Override // org.p017jf.util.ImmutableConverter
        public ImmutableEncodedValue makeImmutable(EncodedValue encodedValue) {
            return ImmutableEncodedValueFactory.m341of(encodedValue);
        }
    };

    /* renamed from: of */
    public static ImmutableEncodedValue m341of(EncodedValue encodedValue) {
        int valueType = encodedValue.getValueType();
        if (valueType == 0) {
            return ImmutableByteEncodedValue.m338of((ByteEncodedValue) encodedValue);
        }
        if (valueType == 6) {
            return ImmutableLongEncodedValue.m346of((LongEncodedValue) encodedValue);
        }
        if (valueType == 2) {
            return ImmutableShortEncodedValue.m350of((ShortEncodedValue) encodedValue);
        }
        if (valueType == 3) {
            return ImmutableCharEncodedValue.m339of((CharEncodedValue) encodedValue);
        }
        if (valueType == 4) {
            return ImmutableIntEncodedValue.m345of((IntEncodedValue) encodedValue);
        }
        if (valueType == 16) {
            return ImmutableFloatEncodedValue.m344of((FloatEncodedValue) encodedValue);
        }
        if (valueType == 17) {
            return ImmutableDoubleEncodedValue.m340of((DoubleEncodedValue) encodedValue);
        }
        switch (valueType) {
            case 21:
                return ImmutableMethodTypeEncodedValue.m349of((MethodTypeEncodedValue) encodedValue);
            case 22:
                return ImmutableMethodHandleEncodedValue.m348of((MethodHandleEncodedValue) encodedValue);
            case 23:
                return ImmutableStringEncodedValue.m351of((StringEncodedValue) encodedValue);
            case 24:
                return ImmutableTypeEncodedValue.m352of((TypeEncodedValue) encodedValue);
            case 25:
                return ImmutableFieldEncodedValue.m343of((FieldEncodedValue) encodedValue);
            case 26:
                return ImmutableMethodEncodedValue.m347of((MethodEncodedValue) encodedValue);
            case 27:
                return ImmutableEnumEncodedValue.m342of((EnumEncodedValue) encodedValue);
            case 28:
                return ImmutableArrayEncodedValue.m336of((ArrayEncodedValue) encodedValue);
            case 29:
                return ImmutableAnnotationEncodedValue.m335of((AnnotationEncodedValue) encodedValue);
            case 30:
                return ImmutableNullEncodedValue.INSTANCE;
            case 31:
                return ImmutableBooleanEncodedValue.m337of((BooleanEncodedValue) encodedValue);
            default:
                return null;
        }
    }

    public static EncodedValue defaultValueForType(String str) {
        char charAt = str.charAt(0);
        if (charAt == 'F') {
            return new ImmutableFloatEncodedValue(0.0f);
        }
        if (charAt != 'L') {
            if (charAt == 'S') {
                return new ImmutableShortEncodedValue((short) 0);
            }
            if (charAt == 'I') {
                return new ImmutableIntEncodedValue(0);
            }
            if (charAt == 'J') {
                return new ImmutableLongEncodedValue(0L);
            }
            if (charAt == 'Z') {
                return ImmutableBooleanEncodedValue.FALSE_VALUE;
            }
            if (charAt != '[') {
                switch (charAt) {
                    case 'B':
                        return new ImmutableByteEncodedValue((byte) 0);
                    case 'C':
                        return new ImmutableCharEncodedValue((char) 0);
                    case 'D':
                        return new ImmutableDoubleEncodedValue(0.0d);
                    default:
                        throw new ExceptionWithContext("Unrecognized type: %s", str);
                }
            }
        }
        return ImmutableNullEncodedValue.INSTANCE;
    }

    public static ImmutableEncodedValue ofNullable(EncodedValue encodedValue) {
        if (encodedValue == null) {
            return null;
        }
        return m341of(encodedValue);
    }

    public static List<ImmutableEncodedValue> immutableListOf(Iterable<? extends EncodedValue> iterable) {
        return CONVERTER.toList(iterable);
    }
}
