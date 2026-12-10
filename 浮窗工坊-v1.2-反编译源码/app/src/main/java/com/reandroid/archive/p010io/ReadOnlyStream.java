package com.reandroid.archive.p010io;

import java.io.IOException;
import java.io.InputStream;

/* loaded from: classes2.dex */
public interface ReadOnlyStream extends RandomStream {
    InputStream getInputStream(long j, long j2) throws IOException;

    long getLength() throws IOException;
}
