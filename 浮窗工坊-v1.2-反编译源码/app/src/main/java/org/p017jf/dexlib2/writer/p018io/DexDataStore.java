package org.p017jf.dexlib2.writer.p018io;

import java.io.IOException;
import java.io.InputStream;
import java.io.OutputStream;

/* loaded from: classes3.dex */
public interface DexDataStore {
    void close() throws IOException;

    OutputStream outputAt(int i);

    InputStream readAt(int i);
}
