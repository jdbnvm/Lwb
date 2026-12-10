package com.reandroid.dex.data;

import com.reandroid.arsc.item.IntegerItem;
import com.reandroid.arsc.p011io.BlockReader;
import com.reandroid.dex.base.UsageMarker;
import com.reandroid.dex.key.Key;
import com.reandroid.dex.p012id.ClassId;
import com.reandroid.dex.sections.Section;
import com.reandroid.dex.sections.SectionType;
import java.io.IOException;

/* loaded from: classes2.dex */
public class HiddenApiRestrictions extends DataItem {
    private final HiddenApiDataList hiddenApiDataList;
    private final HiddenApiIndexList hiddenApiIndexList;
    private final IntegerItem sizeReference;

    public HiddenApiRestrictions() {
        super(3);
        IntegerItem integerItem = new IntegerItem();
        this.sizeReference = integerItem;
        HiddenApiIndexList hiddenApiIndexList = new HiddenApiIndexList();
        this.hiddenApiIndexList = hiddenApiIndexList;
        HiddenApiDataList hiddenApiDataList = new HiddenApiDataList();
        this.hiddenApiDataList = hiddenApiDataList;
        addChildBlock(0, integerItem);
        addChildBlock(1, hiddenApiIndexList);
        addChildBlock(2, hiddenApiDataList);
    }

    public HiddenApiFlagValue getFlagValue(Key key) {
        return getHiddenApiIndexList().getFlagValue(key);
    }

    public HiddenApiIndexList getHiddenApiIndexList() {
        return this.hiddenApiIndexList;
    }

    public HiddenApiDataList getHiddenApiDataList() {
        return this.hiddenApiDataList;
    }

    HiddenApiIndex createNew(ClassId classId) {
        return getHiddenApiIndexList().createNext(classId, getHiddenApiDataList().createNext());
    }

    public boolean isAllNoRestrictions() {
        return getHiddenApiIndexList().isAllNoRestrictions();
    }

    public void removeIfAllNoRestrictions() {
        Section section = getSection(SectionType.HIDDEN_API);
        if (section == null || !isAllNoRestrictions()) {
            return;
        }
        getHiddenApiIndexList().clearChildes();
        HiddenApiDataList hiddenApiDataList = getHiddenApiDataList();
        hiddenApiDataList.setItem(null);
        hiddenApiDataList.setParent(null);
        removeSelf();
        section.removeSelf();
    }

    @Override // com.reandroid.dex.data.DataItem, com.reandroid.dex.common.SectionItemContainer
    protected void onRefreshed() {
        super.onRefreshed();
        updateSizeFast();
        updateUsageType();
    }

    private void updateUsageType() {
        Section section;
        if (getIndex() != 0 || getUsageType() != UsageMarker.USAGE_NONE || (section = getSection(SectionType.CLASS_ID)) == null || section.isEmpty()) {
            return;
        }
        addUsageType(UsageMarker.USAGE_DEFINITION);
    }

    private void updateSizeFast() {
        int i;
        HiddenApiData last = this.hiddenApiDataList.getLast();
        if (last != null) {
            i = last.getOffset();
            if (i != 0) {
                i += last.countBytes();
            }
        } else {
            i = 0;
        }
        if (i == 0 || i != this.sizeReference.get()) {
            i = countBytes();
        }
        this.sizeReference.set(i);
    }

    int getHiddenApiDataListOffset() {
        return this.sizeReference.countBytes() + this.hiddenApiIndexList.countBytes();
    }

    @Override // com.reandroid.dex.common.SectionItemContainer, com.reandroid.arsc.item.BlockItem, com.reandroid.arsc.base.Block
    public void onReadBytes(BlockReader blockReader) throws IOException {
        this.sizeReference.readBytes(blockReader);
        blockReader.offset(-this.sizeReference.countBytes());
        int i = this.sizeReference.get();
        BlockReader create = blockReader.create(i);
        create.offset(this.sizeReference.countBytes());
        this.hiddenApiIndexList.onReadBytes(create);
        this.hiddenApiDataList.onReadBytes(create);
        create.close();
        blockReader.seek(i);
    }

    @Override // com.reandroid.dex.common.SectionItem
    public SectionType<HiddenApiRestrictions> getSectionType() {
        return SectionType.HIDDEN_API;
    }

    public String toString() {
        return "index = " + this.hiddenApiIndexList + ", data = " + this.hiddenApiDataList;
    }
}
