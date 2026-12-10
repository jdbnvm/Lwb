package com.reandroid.dex.reference;

import com.reandroid.dex.common.SectionItem;
import com.reandroid.dex.key.StringKey;
import com.reandroid.dex.p012id.StringId;
import com.reandroid.dex.sections.SectionType;

/* loaded from: classes2.dex */
public class IndirectStringReference extends IdItemIndirectReference<StringId> {
    public IndirectStringReference(SectionItem sectionItem, int i, int i2) {
        super(SectionType.STRING_ID, sectionItem, i, i2);
    }

    @Override // com.reandroid.dex.reference.IdItemIndirectReference, com.reandroid.dex.key.KeyItem
    public StringKey getKey() {
        return (StringKey) super.getKey();
    }

    public String getString() {
        StringId stringId = (StringId) getItem();
        if (stringId != null) {
            return stringId.getString();
        }
        return null;
    }

    public void setString(String str) {
        setKey(StringKey.create(str));
    }

    public static boolean equals(IndirectStringReference indirectStringReference, IndirectStringReference indirectStringReference2) {
        if (indirectStringReference == indirectStringReference2) {
            return true;
        }
        if (indirectStringReference == null) {
            return false;
        }
        return StringId.equals((StringId) indirectStringReference.getItem(), (StringId) indirectStringReference2.getItem());
    }
}
