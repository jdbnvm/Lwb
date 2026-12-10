package com.reandroid.dex.dexopt;

import com.reandroid.arsc.base.Block;
import com.reandroid.arsc.base.Creator;
import com.reandroid.arsc.container.FixedBlockContainer;
import com.reandroid.arsc.item.IntegerItem;
import com.reandroid.arsc.item.IntegerReference;
import com.reandroid.arsc.item.ShortItem;
import com.reandroid.arsc.item.StringReference;
import com.reandroid.arsc.p011io.BlockReader;
import java.io.IOException;

/* loaded from: classes2.dex */
public class ProfileDataHeader extends FixedBlockContainer {
    public static final Creator<ProfileDataHeader> CREATOR = new Creator() { // from class: com.reandroid.dex.dexopt.ProfileDataHeader$$ExternalSyntheticLambda0
        @Override // com.reandroid.arsc.base.Creator, com.reandroid.arsc.base.BlockCreator
        public final Block newInstance() {
            return new ProfileDataHeader();
        }
    };
    public final IntegerReference classSetSize;
    public final IntegerReference dexChecksum;
    public final IntegerReference hotMethodRegionSize;
    public final StringReference name;
    public final IntegerReference numMethodIds;

    public ProfileDataHeader() {
        super(6);
        ShortItem shortItem = new ShortItem();
        ShortItem shortItem2 = new ShortItem();
        this.classSetSize = shortItem2;
        IntegerItem integerItem = new IntegerItem();
        this.hotMethodRegionSize = integerItem;
        IntegerItem integerItem2 = new IntegerItem();
        this.dexChecksum = integerItem2;
        IntegerItem integerItem3 = new IntegerItem();
        this.numMethodIds = integerItem3;
        ProfString profString = new ProfString(shortItem);
        this.name = profString;
        addChild(0, shortItem);
        addChild(1, shortItem2);
        addChild(2, integerItem);
        addChild(3, integerItem2);
        addChild(4, integerItem3);
        addChild(5, profString);
    }

    @Override // com.reandroid.arsc.base.BlockContainer, com.reandroid.arsc.base.Block
    public void onReadBytes(BlockReader blockReader) throws IOException {
        super.onReadBytes(blockReader);
    }

    public String toString() {
        return "ProfileDataHeader{name=" + this.name + ", classSetSize=" + this.classSetSize + ", hotMethodRegionSize=" + this.hotMethodRegionSize + ", dexChecksum=" + this.dexChecksum + ", numMethodIds=" + this.numMethodIds + '}';
    }
}
