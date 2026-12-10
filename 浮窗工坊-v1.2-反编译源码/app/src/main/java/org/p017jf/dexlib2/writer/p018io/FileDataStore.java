package org.p017jf.dexlib2.writer.p018io;

import java.io.File;
import java.io.FileNotFoundException;
import java.io.IOException;
import java.io.InputStream;
import java.io.OutputStream;
import java.io.RandomAccessFile;
import org.p017jf.util.RandomAccessFileInputStream;
import org.p017jf.util.RandomAccessFileOutputStream;

/* loaded from: classes3.dex */
public class FileDataStore implements DexDataStore {
    private final RandomAccessFile raf;

    public FileDataStore(File file) throws FileNotFoundException, IOException {
        RandomAccessFile randomAccessFile = new RandomAccessFile(file, "rw");
        this.raf = randomAccessFile;
        randomAccessFile.setLength(0L);
    }

    @Override // org.p017jf.dexlib2.writer.p018io.DexDataStore
    public OutputStream outputAt(int i) {
        return new RandomAccessFileOutputStream(this.raf, i);
    }

    @Override // org.p017jf.dexlib2.writer.p018io.DexDataStore
    public InputStream readAt(int i) {
        return new RandomAccessFileInputStream(this.raf, i);
    }

    @Override // org.p017jf.dexlib2.writer.p018io.DexDataStore
    public void close() throws IOException {
        this.raf.close();
    }
}
