package com.reandroid.dex.program;

import com.reandroid.utils.StringsUtil;

/* loaded from: classes2.dex */
public class ProgramType {
    private final String name;
    public static final ProgramType DEX = new ProgramType("DEX");
    public static final ProgramType SMALI = new ProgramType("SMALI");
    public static final ProgramType JAR = new ProgramType("JAR");
    public static final ProgramType KEY = new ProgramType("KEY");
    public static final ProgramType REFLECTION = new ProgramType("REFLECTION");
    public static final ProgramType UNKNOWN = new ProgramType("UNKNOWN");

    public boolean equals(Object obj) {
        return obj == this;
    }

    private ProgramType(String str) {
        this.name = str;
    }

    public String name() {
        return this.name;
    }

    public int hashCode() {
        return this.name.hashCode();
    }

    public String toString() {
        return this.name;
    }

    public static ProgramType valueOf(String str) {
        String upperCase = StringsUtil.toUpperCase(str);
        if ("DEX".equals(upperCase)) {
            return DEX;
        }
        if ("SMALI".equals(upperCase)) {
            return SMALI;
        }
        if ("JAR".equals(upperCase)) {
            return JAR;
        }
        if ("KEY".equals(upperCase)) {
            return KEY;
        }
        if ("REFLECTION".equals(upperCase)) {
            return REFLECTION;
        }
        return UNKNOWN;
    }
}
