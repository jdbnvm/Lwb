package com.reandroid.dex.dexopt;

import com.reandroid.arsc.base.Block;
import com.reandroid.arsc.item.BlockItem;
import com.reandroid.arsc.item.IntegerReference;
import com.reandroid.arsc.p011io.BlockReader;
import com.reandroid.utils.HexUtil;
import com.reandroid.utils.ObjectsUtil;
import java.io.IOException;

/* loaded from: classes2.dex */
public class ProfileMagic extends BlockItem implements IntegerReference {
    public static final int MAGIC_PROF = ObjectsUtil.m171of(7303792);
    public static final int MAGIC_PROFM = ObjectsUtil.m171of(7172720);

    public ProfileMagic(int i) {
        super(4);
        set(i);
    }

    public ProfileMagic() {
        this(MAGIC_PROF);
    }

    public boolean isProf() {
        return MAGIC_PROF == get();
    }

    public boolean isProfM() {
        return MAGIC_PROFM == get();
    }

    @Override // com.reandroid.arsc.item.IntegerReference
    public int get() {
        return Block.getInteger(getBytesInternal(), 0);
    }

    @Override // com.reandroid.arsc.item.IntegerReference
    public void set(int i) {
        Block.putInteger(getBytesInternal(), 0, i);
    }

    @Override // com.reandroid.arsc.item.BlockItem, com.reandroid.arsc.base.Block
    public void onReadBytes(BlockReader blockReader) throws IOException {
        super.onReadBytes(blockReader);
        int i = get();
        if ((i == MAGIC_PROF) == (getParentInstance(ProfileDataFile.class) == null)) {
            throw new IOException("Invalid magic: " + HexUtil.toHex8(i));
        }
    }

    public String toString() {
        int i = get();
        if (i == MAGIC_PROF) {
            return "pro\\0";
        }
        if (i == MAGIC_PROFM) {
            return "prm\\0";
        }
        return HexUtil.toHexString(getBytesInternal());
    }
}
