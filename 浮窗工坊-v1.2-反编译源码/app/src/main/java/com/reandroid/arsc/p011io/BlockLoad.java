package com.reandroid.arsc.p011io;

import com.reandroid.arsc.base.Block;
import java.io.IOException;

/* loaded from: classes2.dex */
public interface BlockLoad {
    void onBlockLoaded(BlockReader blockReader, Block block) throws IOException;
}
