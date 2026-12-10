package com.reandroid.dex.sections;

import com.reandroid.arsc.base.Creator;
import com.reandroid.arsc.p011io.BlockReader;
import com.reandroid.dex.base.IntegerPair;
import com.reandroid.dex.data.StringData;
import com.reandroid.utils.ObjectsUtil;
import com.reandroid.utils.collection.Swappable;
import java.io.IOException;
import java.util.Comparator;

/* loaded from: classes2.dex */
public class StringDataArray extends DataSectionArray<StringData> {
    @Override // com.reandroid.dex.base.BlockListArray, com.reandroid.arsc.base.BlockArray, com.reandroid.arsc.base.Block
    public void onReadBytes(BlockReader blockReader) throws IOException {
    }

    @Override // com.reandroid.dex.base.BlockListArray, com.reandroid.arsc.container.BlockList
    public void readChildes(BlockReader blockReader) throws IOException {
    }

    public StringDataArray(IntegerPair integerPair, Creator<StringData> creator) {
        super(integerPair, creator);
    }

    @Override // com.reandroid.arsc.container.BlockList
    public boolean sort(Comparator<? super StringData> comparator) {
        return sort(comparator, null);
    }

    @Override // com.reandroid.arsc.container.BlockList
    public boolean sort(Comparator<? super StringData> comparator, Swappable swappable) {
        StringIdArray stringIdArray = getStringIdArray();
        if (stringIdArray != null) {
            return super.sort(comparator, stringIdArray);
        }
        return false;
    }

    @Override // com.reandroid.arsc.container.BlockList
    public void moveTo(StringData stringData, int i) {
        super.moveTo((StringDataArray) stringData, i);
        getStringIdArray().moveTo(stringData.getOffsetReference(), i);
    }

    @Override // com.reandroid.arsc.container.BlockList
    public boolean swap(StringData stringData, StringData stringData2) {
        boolean swap = super.swap(stringData, stringData2);
        getStringIdArray().swap(stringData.getOffsetReference(), stringData2.getOffsetReference());
        return swap;
    }

    private StringIdArray getStringIdArray() {
        StringIdSection stringIdSection;
        SectionList sectionList = (SectionList) getParent(SectionList.class);
        if (sectionList != null && (stringIdSection = (StringIdSection) sectionList.getSection(SectionType.STRING_ID)) != null) {
            return stringIdSection.getItemArray();
        }
        return (StringIdArray) ObjectsUtil.getNull();
    }
}
