package com.reandroid.archive.p010io;

import java.io.IOException;
import java.io.InputStream;
import java.io.OutputStream;

/* loaded from: classes2.dex */
public interface WriteOnlyStream extends RandomStream {
    OutputStream getOutputStream() throws IOException;

    void write(InputStream inputStream) throws IOException;
}
