package com.reandroid.dex.common;

import com.reandroid.dex.p012id.IdItem;
import com.reandroid.dex.sections.SectionType;

/* loaded from: classes2.dex */
public class OperandType {
    private final String name;
    private final SectionType<? extends IdItem> sectionType;
    private final SectionType<? extends IdItem> sectionType2;
    public static final OperandType NONE = new OperandType("NONE");
    public static final OperandType HEX = new OperandType("HEX");
    public static final OperandType DECIMAL = new OperandType("DECIMAL");
    public static final OperandType LABEL = new OperandType("LABEL");
    public static final OperandType STRING = new OperandType("STRING", SectionType.STRING_ID);
    public static final OperandType TYPE = new OperandType("TYPE", SectionType.TYPE_ID);
    public static final OperandType FIELD = new OperandType("FIELD", SectionType.FIELD_ID);
    public static final OperandType PROTO = new OperandType("PROTO", SectionType.PROTO_ID);
    public static final OperandType METHOD = new OperandType("METHOD", SectionType.METHOD_ID);
    public static final OperandType METHOD_HANDLE = new OperandType("METHOD_HANDLE", SectionType.METHOD_HANDLE);
    public static final OperandType CALL_SITE = new OperandType("CALL_SITE", SectionType.CALL_SITE_ID);
    public static final OperandType METHOD_AND_PROTO = new OperandType("METHOD_AND_PROTO", SectionType.METHOD_ID, SectionType.PROTO_ID);

    public boolean equals(Object obj) {
        return obj == this;
    }

    private OperandType(String str) {
        this(str, null, null);
    }

    private OperandType(String str, SectionType<? extends IdItem> sectionType) {
        this(str, sectionType, null);
    }

    private OperandType(String str, SectionType<? extends IdItem> sectionType, SectionType<? extends IdItem> sectionType2) {
        this.name = str;
        this.sectionType = sectionType;
        this.sectionType2 = sectionType2;
    }

    public SectionType<? extends IdItem> getSectionType() {
        return this.sectionType;
    }

    public SectionType<? extends IdItem> getSectionType2() {
        return this.sectionType2;
    }

    public boolean hasSectionId() {
        return this.sectionType != null;
    }

    public boolean hasSectionId2() {
        return this.sectionType2 != null;
    }

    public int hashCode() {
        return this.name.hashCode();
    }

    public String toString() {
        return this.name;
    }
}
