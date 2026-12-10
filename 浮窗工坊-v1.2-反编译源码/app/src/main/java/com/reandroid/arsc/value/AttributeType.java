package com.reandroid.arsc.value;

import com.reandroid.utils.StringsUtil;

/* loaded from: classes2.dex */
public enum AttributeType {
    FORMATS(16777216),
    MIN(16777217),
    MAX(16777218),
    L10N(16777219),
    OTHER(16777220),
    ZERO(16777221),
    ONE(16777222),
    TWO(16777223),
    FEW(16777224),
    MANY(16777225);

    private static final AttributeType[] VALUES = values();

    /* renamed from: id */
    private final int f323id;

    AttributeType(int i) {
        this.f323id = i;
    }

    public int getId() {
        return this.f323id;
    }

    public boolean isPlural() {
        int i = this.f323id & 65535;
        return i >= 4 && i <= 9;
    }

    public String getName() {
        return StringsUtil.toLowercase(name());
    }

    @Override // java.lang.Enum
    public String toString() {
        return getName();
    }

    public static AttributeType valueOf(int i) {
        if (i == 0) {
            return null;
        }
        for (AttributeType attributeType : VALUES) {
            if (attributeType.getId() == i) {
                return attributeType;
            }
        }
        return null;
    }

    public static AttributeType fromName(String str) {
        if (str == null) {
            return null;
        }
        String upperCase = str.toUpperCase();
        if ("FORMAT".equals(upperCase)) {
            return FORMATS;
        }
        for (AttributeType attributeType : VALUES) {
            if (upperCase.equals(attributeType.name())) {
                return attributeType;
            }
        }
        return null;
    }
}
