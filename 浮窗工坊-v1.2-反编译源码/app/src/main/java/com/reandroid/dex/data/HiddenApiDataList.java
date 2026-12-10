package com.reandroid.dex.data;

import com.reandroid.arsc.container.BlockList;
import com.reandroid.arsc.container.SingleBlockContainer;
import com.reandroid.arsc.p011io.BlockReader;
import com.reandroid.utils.CompareUtil;
import java.io.IOException;
import java.util.Comparator;
import java.util.Iterator;

/* loaded from: classes2.dex */
class HiddenApiDataList extends SingleBlockContainer<BlockList<HiddenApiData>> implements Iterable<HiddenApiData> {
    private final BlockList<HiddenApiData> dataList;

    public HiddenApiDataList() {
        BlockList<HiddenApiData> blockList = new BlockList<>();
        this.dataList = blockList;
        setItem(blockList);
    }

    public HiddenApiData getAtOffset(int i) {
        BlockList<HiddenApiData> blockList = this.dataList;
        int size = blockList.size();
        for (int i2 = 0; i2 < size; i2++) {
            HiddenApiData hiddenApiData = blockList.get(i2);
            if (i == hiddenApiData.getOffset()) {
                return hiddenApiData;
            }
        }
        return null;
    }

    @Override // java.lang.Iterable
    public Iterator<HiddenApiData> iterator() {
        return this.dataList.iterator();
    }

    HiddenApiData getLast() {
        return this.dataList.getLast();
    }

    private void add(HiddenApiData hiddenApiData) {
        this.dataList.add(hiddenApiData);
    }

    HiddenApiData createNext() {
        HiddenApiData hiddenApiData = new HiddenApiData();
        add(hiddenApiData);
        return hiddenApiData;
    }

    @Override // com.reandroid.arsc.container.SingleBlockContainer, com.reandroid.arsc.base.BlockContainer
    protected void onRefreshed() {
        super.onRefreshed();
        updateOffsets();
    }

    private void updateOffsets() {
        int offsetStart = getOffsetStart();
        Iterator<HiddenApiData> it = iterator();
        while (it.hasNext()) {
            HiddenApiData next = it.next();
            next.setOffset(offsetStart);
            offsetStart += next.countBytes();
        }
    }

    @Override // com.reandroid.arsc.container.SingleBlockContainer, com.reandroid.arsc.base.BlockContainer, com.reandroid.arsc.base.Block
    public void onReadBytes(BlockReader blockReader) throws IOException {
        Iterator<HiddenApiIndex> hiddenApis = getHiddenApiList().getHiddenApis();
        while (hiddenApis.hasNext()) {
            HiddenApiIndex next = hiddenApis.next();
            HiddenApiData hiddenApiData = new HiddenApiData();
            add(hiddenApiData);
            next.linkData(hiddenApiData);
            hiddenApiData.onReadBytes(blockReader);
        }
        this.dataList.sort(new Comparator() { // from class: com.reandroid.dex.data.HiddenApiDataList$$ExternalSyntheticLambda0
            @Override // java.util.Comparator
            public final int compare(Object obj, Object obj2) {
                int compare;
                compare = CompareUtil.compare(((HiddenApiData) obj).getOffset(), ((HiddenApiData) obj2).getOffset());
                return compare;
            }
        });
    }

    private int getOffsetStart() {
        return ((HiddenApiRestrictions) getParentInstance(HiddenApiRestrictions.class)).getHiddenApiDataListOffset();
    }

    private HiddenApiIndexList getHiddenApiList() {
        return ((HiddenApiRestrictions) getParentInstance(HiddenApiRestrictions.class)).getHiddenApiIndexList();
    }
}
