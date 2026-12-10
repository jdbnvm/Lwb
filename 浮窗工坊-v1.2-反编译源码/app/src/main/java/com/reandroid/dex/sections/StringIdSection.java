package com.reandroid.dex.sections;

import com.reandroid.dex.base.IntegerPair;
import com.reandroid.dex.common.SectionItem;
import com.reandroid.dex.key.Key;
import com.reandroid.dex.key.StringKey;
import com.reandroid.dex.key.TypeKey;
import com.reandroid.dex.p012id.StringId;
import com.reandroid.dex.p012id.TypeId;
import com.reandroid.utils.collection.CollectionUtil;

/* loaded from: classes2.dex */
public class StringIdSection extends IdSection<StringId> {
    StringIdSection(IntegerPair integerPair, SectionType<StringId> sectionType) {
        super(sectionType, new StringIdArray(integerPair, sectionType.getCreator()));
    }

    @Override // com.reandroid.dex.sections.Section
    public StringIdArray getItemArray() {
        return (StringIdArray) super.getItemArray();
    }

    @Override // com.reandroid.dex.sections.IdSection, com.reandroid.dex.sections.Section, com.reandroid.arsc.base.BlockContainer
    protected void onPreRefresh() {
        CollectionUtil.walk(Marker.parse(this));
        super.onPreRefresh();
    }

    @Override // com.reandroid.dex.sections.Section
    boolean keyChanged(SectionItem sectionItem, Key key) {
        char charAt;
        boolean keyChanged = super.keyChanged(sectionItem, key);
        if (key instanceof StringKey) {
            String string = ((StringKey) key).getString();
            if (string.length() > 0 && ((charAt = string.charAt(0)) == 'L' || charAt == '[')) {
                updateTypeId(new TypeKey(string));
            }
        }
        return keyChanged;
    }

    private void updateTypeId(TypeKey typeKey) {
        TypeId typeId;
        SectionList sectionList = getSectionList();
        if (sectionList == null || (typeId = (TypeId) sectionList.getSectionItem(SectionType.TYPE_ID, typeKey)) == null) {
            return;
        }
        typeId.getKey();
    }
}
