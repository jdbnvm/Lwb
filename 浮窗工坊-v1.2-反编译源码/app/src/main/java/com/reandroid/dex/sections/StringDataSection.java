package com.reandroid.dex.sections;

import com.reandroid.dex.base.IntegerPair;
import com.reandroid.dex.common.SectionItem;
import com.reandroid.dex.data.StringData;
import com.reandroid.dex.key.Key;
import com.reandroid.dex.pool.StringDataPool;

/* loaded from: classes2.dex */
public class StringDataSection extends DataSection<StringData> {
    @Override // com.reandroid.dex.sections.DataSection, com.reandroid.dex.sections.Section
    int clearUnused() {
        return 0;
    }

    public StringDataSection(IntegerPair integerPair, SectionType<StringData> sectionType) {
        super(sectionType, new StringDataArray(integerPair, sectionType.getCreator()));
    }

    @Override // com.reandroid.dex.sections.Section
    boolean keyChanged(SectionItem sectionItem, Key key) {
        return super.keyChanged(sectionItem, key);
    }

    @Override // com.reandroid.dex.sections.DataSection, com.reandroid.dex.sections.Section
    public StringDataArray getItemArray() {
        return (StringDataArray) super.getItemArray();
    }

    @Override // com.reandroid.dex.sections.DataSection, com.reandroid.dex.sections.Section
    public StringDataPool getPool() {
        return (StringDataPool) super.getPool();
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    @Override // com.reandroid.dex.sections.DataSection, com.reandroid.dex.sections.Section
    public StringDataPool createPool() {
        return new StringDataPool(this);
    }
}
