package com.reandroid.dex.common;

import com.reandroid.dex.smali.SmaliReader;
import com.reandroid.utils.StringsUtil;
import com.reandroid.utils.collection.ArrayCollection;
import com.reandroid.utils.collection.ArrayIterator;
import com.reandroid.utils.collection.EmptyIterator;
import java.io.IOException;
import java.lang.annotation.ElementType;
import java.util.HashMap;
import java.util.Iterator;
import java.util.NoSuchElementException;
import java.util.function.Predicate;

/* loaded from: classes2.dex */
public class AccessFlag extends Modifier {
    public static final AccessFlag ABSTRACT;
    public static final AccessFlag ANNOTATION;
    public static final AccessFlag BRIDGE;
    public static final AccessFlag CONSTRUCTOR;
    public static final AccessFlag DECLARED_SYNCHRONIZED;
    public static final AccessFlag ENUM;
    public static final AccessFlag FINAL;
    public static final AccessFlag INTERFACE;
    public static final AccessFlag MANDATED;
    private static final int MASK;
    private static final AccessFlag[] METHOD_VALUES;
    public static final AccessFlag NATIVE;
    public static final AccessFlag PRIVATE;
    public static final AccessFlag PROTECTED;
    public static final AccessFlag PUBLIC;
    public static final AccessFlag STATIC;
    public static final AccessFlag STRICTFP;
    public static final AccessFlag SYNCHRONIZED;
    public static final AccessFlag SYNTHETIC;
    public static final AccessFlag TRANSIENT;
    private static final AccessFlag[] VALUES;
    public static final AccessFlag VARARGS;
    public static final AccessFlag VOLATILE;
    private static final HashMap<String, AccessFlag> accessFlagsByName;
    private final boolean validForClass;
    private final boolean validForField;
    private final boolean validForMethod;

    static {
        AccessFlag[] accessFlagArr = {r2, r4, r5, r6, r7, r8, r9, r4, r12, r13, r14, r15, r16, r17, r18, r12, r13, r14};
        VALUES = accessFlagArr;
        AccessFlag accessFlag = new AccessFlag(1, "public", true, true, true);
        PUBLIC = accessFlag;
        AccessFlag accessFlag2 = new AccessFlag(2, "private", true, true, true);
        PRIVATE = accessFlag2;
        AccessFlag accessFlag3 = new AccessFlag(4, "protected", true, true, true);
        PROTECTED = accessFlag3;
        AccessFlag accessFlag4 = new AccessFlag(8, "static", true, true, true);
        STATIC = accessFlag4;
        AccessFlag accessFlag5 = new AccessFlag(16, "final", true, true, true);
        FINAL = accessFlag5;
        AccessFlag accessFlag6 = new AccessFlag(32, "synchronized", false, true, false);
        SYNCHRONIZED = accessFlag6;
        AccessFlag accessFlag7 = new AccessFlag(64, "volatile", false, false, true);
        VOLATILE = accessFlag7;
        AccessFlag accessFlag8 = new AccessFlag(64, "bridge", false, true, false);
        BRIDGE = accessFlag8;
        AccessFlag accessFlag9 = new AccessFlag(128, "transient", false, false, true);
        TRANSIENT = accessFlag9;
        AccessFlag accessFlag10 = new AccessFlag(128, "varargs", false, true, false);
        VARARGS = accessFlag10;
        AccessFlag accessFlag11 = new AccessFlag(256, "native", false, true, false);
        NATIVE = accessFlag11;
        AccessFlag accessFlag12 = new AccessFlag(512, "interface", true, false, false);
        INTERFACE = accessFlag12;
        AccessFlag accessFlag13 = new AccessFlag(1024, "abstract", true, true, false);
        ABSTRACT = accessFlag13;
        AccessFlag accessFlag14 = new AccessFlag(2048, "strictfp", false, true, false);
        STRICTFP = accessFlag14;
        AccessFlag accessFlag15 = new AccessFlag(4096, "synthetic", true, true, true);
        SYNTHETIC = accessFlag15;
        AccessFlag accessFlag16 = new AccessFlag(8192, "annotation", true, false, false);
        ANNOTATION = accessFlag16;
        AccessFlag accessFlag17 = new AccessFlag(16384, "enum", true, false, true);
        ENUM = accessFlag17;
        AccessFlag accessFlag18 = new AccessFlag(32768, "mandated", false, false, false);
        MANDATED = accessFlag18;
        AccessFlag accessFlag19 = new AccessFlag(65536, "constructor", false, true, false);
        CONSTRUCTOR = accessFlag19;
        AccessFlag accessFlag20 = new AccessFlag(131072, "declared-synchronized", false, true, false);
        DECLARED_SYNCHRONIZED = accessFlag20;
        MASK = 262143;
        AccessFlag[] accessFlagArr2 = (AccessFlag[]) accessFlagArr.clone();
        accessFlagArr2[6] = accessFlag8;
        accessFlagArr2[7] = accessFlag10;
        METHOD_VALUES = accessFlagArr2;
        HashMap<String, AccessFlag> hashMap = new HashMap<>(20);
        accessFlagsByName = hashMap;
        for (int i = 0; i < 18; i++) {
            AccessFlag accessFlag21 = accessFlagArr[i];
            hashMap.put(accessFlag21.getName(), accessFlag21);
        }
        AccessFlag accessFlag22 = BRIDGE;
        hashMap.put(accessFlag22.getName(), accessFlag22);
        AccessFlag accessFlag23 = VARARGS;
        hashMap.put(accessFlag23.getName(), accessFlag23);
    }

    private AccessFlag(int i, String str, boolean z, boolean z2, boolean z3) {
        super(i, str);
        this.validForClass = z;
        this.validForMethod = z2;
        this.validForField = z3;
    }

    public boolean isValidForClass() {
        return this.validForClass;
    }

    public boolean isValidForField() {
        return this.validForField;
    }

    public boolean isValidForMethod() {
        return this.validForMethod;
    }

    @Override // com.reandroid.dex.common.Modifier
    public boolean isSet(int i) {
        return (getValue() & i) != 0;
    }

    public static Iterator<AccessFlag> valuesOf(ElementType elementType, int i) {
        return valuesOf(elementType == ElementType.METHOD, i);
    }

    public static Iterator<AccessFlag> valuesOf(int i) {
        int i2 = i & MASK;
        if (i2 == 0) {
            return EmptyIterator.m187of();
        }
        return new FlagsIterator(VALUES, i2);
    }

    public static Iterator<AccessFlag> valuesOf(boolean z, int i) {
        AccessFlag[] accessFlagArr;
        int i2 = i & MASK;
        if (i2 == 0) {
            return EmptyIterator.m187of();
        }
        if (z) {
            accessFlagArr = METHOD_VALUES;
        } else {
            accessFlagArr = VALUES;
        }
        return new FlagsIterator(accessFlagArr, i2);
    }

    public static AccessFlag valueOf(String str) {
        return accessFlagsByName.get(str);
    }

    public static Iterator<AccessFlag> getValues() {
        return new ArrayIterator(VALUES);
    }

    public static Iterator<AccessFlag> getValues(Predicate<AccessFlag> predicate) {
        return new ArrayIterator(VALUES, predicate);
    }

    public static String toString(int i) {
        return toString(false, i);
    }

    public static String toString(boolean z, int i) {
        int i2 = i & MASK;
        if (i2 == 0) {
            return StringsUtil.EMPTY;
        }
        StringBuilder sb = new StringBuilder();
        try {
            append(z, i2, sb);
        } catch (IOException e) {
            sb.append(" # Unexpected AccessFlags.append: ");
            sb.append(e.getMessage());
        }
        return sb.toString();
    }

    public static void append(int i, Appendable appendable) throws IOException {
        append(false, i, appendable);
    }

    public static void append(boolean z, int i, Appendable appendable) throws IOException {
        AccessFlag[] accessFlagArr;
        int i2 = i & MASK;
        if (i2 != 0) {
            if (z) {
                accessFlagArr = METHOD_VALUES;
            } else {
                accessFlagArr = VALUES;
            }
            int i3 = 0;
            while (i2 != 0) {
                if ((i2 & 1) != 0) {
                    appendable.append(accessFlagArr[i3].getName());
                    appendable.append(' ');
                }
                i2 >>>= 1;
                i3++;
            }
        }
    }

    public static AccessFlag[] parse(SmaliReader smaliReader) {
        int size;
        ArrayCollection arrayCollection = null;
        while (true) {
            AccessFlag parseNext = parseNext(smaliReader);
            if (parseNext == null) {
                break;
            }
            if (arrayCollection == null) {
                arrayCollection = new ArrayCollection();
            }
            arrayCollection.add(parseNext);
        }
        if (arrayCollection == null || (size = arrayCollection.size()) == 0) {
            return null;
        }
        smaliReader.skipWhitespaces();
        return (AccessFlag[]) arrayCollection.toArray(new AccessFlag[size]);
    }

    private static AccessFlag parseNext(SmaliReader smaliReader) {
        smaliReader.skipWhitespaces();
        int indexOf = smaliReader.indexOf(' ');
        if (indexOf < 0) {
            return null;
        }
        int position = smaliReader.position();
        AccessFlag valueOf = valueOf(smaliReader.readString(indexOf - smaliReader.position()));
        if (valueOf == null) {
            smaliReader.position(position);
        }
        return valueOf;
    }

    public static int combineAccessFlags(Iterator<? extends Modifier> it) {
        int i = 0;
        while (it.hasNext()) {
            Modifier next = it.next();
            if (next instanceof AccessFlag) {
                i |= next.getValue();
            }
        }
        return i;
    }

    static class FlagsIterator implements Iterator<AccessFlag> {
        private int flags;
        private int index;
        private final AccessFlag[] values;

        public FlagsIterator(AccessFlag[] accessFlagArr, int i) {
            this.values = accessFlagArr;
            this.flags = i;
        }

        @Override // java.util.Iterator
        public boolean hasNext() {
            return this.flags != 0;
        }

        /* JADX WARN: Can't rename method to resolve collision */
        @Override // java.util.Iterator
        public AccessFlag next() {
            int i = this.flags;
            if (i == 0) {
                throw new NoSuchElementException();
            }
            int i2 = this.index;
            while ((i & 1) == 0) {
                i >>>= 1;
                i2++;
            }
            AccessFlag accessFlag = this.values[i2];
            this.flags = i >>> 1;
            this.index = i2 + 1;
            return accessFlag;
        }
    }
}
