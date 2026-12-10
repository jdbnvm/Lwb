package com.reandroid.dex.dexopt;

import com.reandroid.dex.model.DexFile;
import java.util.Iterator;

/* loaded from: classes2.dex */
public interface LinkableProfileItem {
    void link(DexFile dexFile);

    void update(DexFile dexFile);

    static void linkAll(DexFile dexFile, Iterator<? extends LinkableProfileItem> it) {
        while (it.hasNext()) {
            it.next().link(dexFile);
        }
    }

    static void updateAll(DexFile dexFile, Iterator<? extends LinkableProfileItem> it) {
        while (it.hasNext()) {
            it.next().update(dexFile);
        }
    }
}
