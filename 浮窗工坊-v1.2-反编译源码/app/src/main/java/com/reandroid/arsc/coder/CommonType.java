package com.reandroid.arsc.coder;

import com.reandroid.apkeditor.Options;
import com.reandroid.arsc.value.ValueType;
import java.util.HashMap;
import java.util.Map;
import org.antlr.stringtemplate.language.ASTExpr;

/* loaded from: classes2.dex */
public class CommonType {
    public static final CommonType ANIM;
    public static final CommonType ANIMATOR;
    public static final CommonType BOOL;
    public static final CommonType COLOR;
    private static final String[] COMPLEX_TYPES;
    public static final CommonType DIMEN;
    public static final CommonType DRAWABLE;
    public static final CommonType FONT;
    public static final CommonType FRACTION;

    /* renamed from: ID */
    public static final CommonType f313ID;
    public static final CommonType INTEGER;
    public static final CommonType INTERPOLATOR;
    public static final CommonType LAYOUT;
    public static final CommonType MENU;
    public static final CommonType MIPMAP;
    public static final CommonType NAVIGATION;
    public static final CommonType RAW;
    public static final CommonType STRING;
    public static final CommonType TRANSITION;
    private static final Map<String, CommonType> TYPE_MAP;
    private static final CommonType[] VALUES;
    public static final CommonType XML;
    private final int hash;
    private final String name;
    private final ValueType[] valueTypes;

    public boolean equals(Object obj) {
        return obj == this;
    }

    static {
        HashMap hashMap = new HashMap();
        TYPE_MAP = hashMap;
        CommonType commonType = new CommonType("anim", new ValueType[]{ValueType.STRING});
        hashMap.put(commonType.name, commonType);
        ANIM = commonType;
        CommonType commonType2 = new CommonType("animator", new ValueType[]{ValueType.STRING});
        hashMap.put(commonType2.name, commonType2);
        ANIMATOR = commonType2;
        CommonType commonType3 = new CommonType("bool", new ValueType[]{ValueType.BOOLEAN});
        hashMap.put(commonType3.name, commonType3);
        BOOL = commonType3;
        CommonType commonType4 = new CommonType("color", new ValueType[]{ValueType.COLOR_ARGB8, ValueType.COLOR_RGB8, ValueType.COLOR_RGB4, ValueType.COLOR_ARGB4});
        hashMap.put(commonType4.name, commonType4);
        COLOR = commonType4;
        CommonType commonType5 = new CommonType("dimen", new ValueType[]{ValueType.DIMENSION, ValueType.FRACTION, ValueType.FLOAT, ValueType.DEC});
        hashMap.put(commonType5.name, commonType5);
        DIMEN = commonType5;
        CommonType commonType6 = new CommonType("drawable", new ValueType[]{ValueType.COLOR_ARGB8, ValueType.COLOR_RGB8, ValueType.COLOR_RGB4, ValueType.COLOR_ARGB4, ValueType.STRING});
        hashMap.put(commonType6.name, commonType6);
        DRAWABLE = commonType6;
        CommonType commonType7 = new CommonType("fraction", new ValueType[]{ValueType.FRACTION});
        hashMap.put(commonType7.name, commonType7);
        FRACTION = commonType7;
        CommonType commonType8 = new CommonType("font", new ValueType[]{ValueType.STRING});
        hashMap.put(commonType8.name, commonType8);
        FONT = commonType8;
        CommonType commonType9 = new CommonType("id", new ValueType[]{ValueType.BOOLEAN, ValueType.STRING});
        hashMap.put(commonType9.name, commonType9);
        f313ID = commonType9;
        CommonType commonType10 = new CommonType("integer", new ValueType[]{ValueType.DEC, ValueType.HEX});
        hashMap.put(commonType10.name, commonType10);
        INTEGER = commonType10;
        CommonType commonType11 = new CommonType("interpolator", new ValueType[]{ValueType.STRING});
        hashMap.put(commonType11.name, commonType11);
        INTERPOLATOR = commonType11;
        CommonType commonType12 = new CommonType("layout", new ValueType[]{ValueType.STRING});
        hashMap.put(commonType12.name, commonType12);
        LAYOUT = commonType12;
        CommonType commonType13 = new CommonType("menu", new ValueType[]{ValueType.STRING});
        hashMap.put(commonType13.name, commonType13);
        MENU = commonType13;
        CommonType commonType14 = new CommonType("mipmap", new ValueType[]{ValueType.COLOR_ARGB8, ValueType.COLOR_RGB8, ValueType.COLOR_RGB4, ValueType.COLOR_ARGB4, ValueType.STRING});
        hashMap.put(commonType14.name, commonType14);
        MIPMAP = commonType14;
        CommonType commonType15 = new CommonType("navigation", new ValueType[]{ValueType.STRING});
        hashMap.put(commonType15.name, commonType15);
        NAVIGATION = commonType15;
        CommonType commonType16 = new CommonType(Options.TYPE_RAW, new ValueType[]{ValueType.STRING});
        hashMap.put(commonType16.name, commonType16);
        RAW = commonType16;
        CommonType commonType17 = new CommonType("string", new ValueType[]{ValueType.STRING});
        hashMap.put(commonType17.name, commonType17);
        STRING = commonType17;
        CommonType commonType18 = new CommonType("transition", new ValueType[]{ValueType.STRING});
        hashMap.put(commonType18.name, commonType18);
        TRANSITION = commonType18;
        CommonType commonType19 = new CommonType(Options.TYPE_XML, new ValueType[]{ValueType.STRING});
        hashMap.put(commonType19.name, commonType19);
        XML = commonType19;
        VALUES = new CommonType[]{commonType, commonType2, commonType3, commonType4, commonType5, commonType6, commonType7, commonType8, commonType9, commonType10, commonType11, commonType12, commonType13, commonType14, commonType15, commonType16, commonType17, commonType18, commonType19};
        COMPLEX_TYPES = new String[]{ASTExpr.DEFAULT_ATTRIBUTE_NAME_DEPRECATED, "array", "plurals", "style"};
    }

    private CommonType(String str, ValueType[] valueTypeArr) {
        this.name = str;
        this.valueTypes = valueTypeArr;
        int hashCode = str.hashCode();
        this.hash = (hashCode * 31) + hashCode;
    }

    public String name() {
        return this.name;
    }

    public ValueType[] valueTypes() {
        return this.valueTypes;
    }

    public boolean isDifferent(ValueType valueType) {
        if (valueType == null || valueType == ValueType.NULL || valueType.isReference()) {
            return false;
        }
        return !contains(valueType);
    }

    public boolean contains(ValueType valueType) {
        for (ValueType valueType2 : this.valueTypes) {
            if (valueType2 == valueType) {
                return true;
            }
        }
        return false;
    }

    public int hashCode() {
        return this.hash;
    }

    public String toString() {
        StringBuilder sb = new StringBuilder();
        sb.append(this.name);
        sb.append(", types = [");
        ValueType[] valueTypeArr = this.valueTypes;
        for (int i = 0; i < valueTypeArr.length; i++) {
            if (i != 0) {
                sb.append(", ");
            }
            sb.append(valueTypeArr[i]);
        }
        sb.append(']');
        return sb.toString();
    }

    public static CommonType[] getValues() {
        return (CommonType[]) VALUES.clone();
    }

    public static CommonType valueOf(String str) {
        return TYPE_MAP.get(str);
    }

    public static ValueType[] getExpectedTypes(String str) {
        CommonType valueOf = valueOf(str);
        if (valueOf != null) {
            return valueOf.valueTypes();
        }
        return null;
    }

    public static boolean isCommonTypeName(String str) {
        return TYPE_MAP.containsKey(str) || isComplexTypeName(str);
    }

    public static boolean isComplexTypeName(String str) {
        for (String str2 : COMPLEX_TYPES) {
            if (str2.equals(str)) {
                return true;
            }
        }
        return false;
    }
}
