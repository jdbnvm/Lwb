package com.reandroid.apk;

import java.io.File;
import java.io.IOException;

/* loaded from: classes2.dex */
public interface DexProfileDecoder {
    void decodeDexProfile(ApkModule apkModule, File file) throws IOException;
}
