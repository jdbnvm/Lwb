package com.reandroid.archive.p010io;

import java.io.IOException;

/* loaded from: classes2.dex */
public abstract class ZipInput implements ReadOnlyStream {
    public abstract byte[] getFooter(int i) throws IOException;
}
