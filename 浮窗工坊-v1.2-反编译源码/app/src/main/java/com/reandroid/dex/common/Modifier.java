package com.reandroid.dex.common;

import com.reandroid.dex.smali.SmaliFormat;
import com.reandroid.dex.smali.SmaliWriter;
import com.reandroid.utils.StringsUtil;
import java.io.IOException;
import java.util.Iterator;

/* loaded from: classes2.dex */
public abstract class Modifier implements SmaliFormat {
    private final int hash;
    private final String name;
    private final int value;

    public boolean equals(Object obj) {
        return obj == this;
    }

    public abstract boolean isSet(int i);

    public Modifier(int i, String str) {
        this.value = i;
        this.name = str;
        this.hash = str.hashCode() + (i * 31);
    }

    public int getValue() {
        return this.value;
    }

    public String getName() {
        return this.name;
    }

    @Override // com.reandroid.dex.smali.SmaliFormat
    public void append(SmaliWriter smaliWriter) throws IOException {
        smaliWriter.append((CharSequence) getName());
        smaliWriter.append(' ');
    }

    public int hashCode() {
        return this.hash;
    }

    public String toString() {
        return getName();
    }

    public static void append(SmaliWriter smaliWriter, Modifier[] modifierArr) throws IOException {
        if (modifierArr != null) {
            for (Modifier modifier : modifierArr) {
                if (modifier != null) {
                    smaliWriter.append((CharSequence) modifier.getName());
                    smaliWriter.append(' ');
                }
            }
        }
    }

    public static void append(SmaliWriter smaliWriter, Iterator<? extends Modifier> it) throws IOException {
        while (it.hasNext()) {
            smaliWriter.append((CharSequence) it.next().getName());
            smaliWriter.append(' ');
        }
    }

    public static boolean contains(Modifier[] modifierArr, Modifier modifier) {
        if (modifierArr != null && modifier != null) {
            for (Modifier modifier2 : modifierArr) {
                if (modifier == modifier2) {
                    return true;
                }
            }
        }
        return false;
    }

    public static String toString(Iterator<? extends Modifier> it) {
        StringBuilder sb = new StringBuilder();
        while (it.hasNext()) {
            sb.append(it.next().getName());
            sb.append(' ');
        }
        return sb.toString();
    }

    public static String toString(Modifier[] modifierArr) {
        if (modifierArr == null) {
            return StringsUtil.EMPTY;
        }
        StringBuilder sb = new StringBuilder();
        for (Modifier modifier : modifierArr) {
            if (modifier != null) {
                sb.append(modifier.getName());
                sb.append(' ');
            }
        }
        return sb.toString();
    }

    public static int combineValues(Modifier[] modifierArr) {
        if (modifierArr == null) {
            return 0;
        }
        int i = 0;
        for (Modifier modifier : modifierArr) {
            if (modifier != null) {
                i |= modifier.getValue();
            }
        }
        return i;
    }
}
