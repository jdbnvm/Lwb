package com.reandroid.dex.common;

/* loaded from: classes2.dex */
public class RegisterType {
    private final String name;
    public static final RegisterType READ = new RegisterType("READ");
    public static final RegisterType WRITE = new RegisterType("WRITE");

    /* renamed from: RW */
    public static final RegisterType f324RW = new RegisterType("RW");

    public boolean equals(Object obj) {
        return obj == this;
    }

    private RegisterType(String str) {
        this.name = str;
    }

    /* renamed from: is */
    public boolean m110is(RegisterType registerType) {
        RegisterType registerType2;
        if (registerType == null) {
            return false;
        }
        return registerType == this || registerType == (registerType2 = f324RW) || this == registerType2;
    }

    public int hashCode() {
        return this.name.hashCode();
    }

    public String toString() {
        return this.name;
    }
}
