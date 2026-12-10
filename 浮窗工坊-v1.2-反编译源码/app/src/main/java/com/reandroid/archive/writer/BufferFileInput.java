package com.reandroid.archive.writer;

import com.reandroid.archive.p010io.ZipFileInput;
import java.io.File;
import java.io.IOException;
import java.nio.channels.FileChannel;

/* loaded from: classes2.dex */
public class BufferFileInput extends ZipFileInput {
    private boolean unlocked;

    public BufferFileInput(File file) {
        super(file);
    }

    public void unlock() {
        this.unlocked = true;
    }

    @Override // com.reandroid.archive.p010io.ZipFileInput
    public FileChannel getFileChannel() throws IOException {
        if (this.unlocked) {
            return super.getFileChannel();
        }
        throw new IOException("File locked!");
    }

    @Override // com.reandroid.archive.p010io.ZipFileInput, com.reandroid.archive.p010io.RandomStream, java.nio.channels.Channel, java.io.Closeable, java.lang.AutoCloseable
    public void close() throws IOException {
        super.close();
        if (this.unlocked) {
            File file = super.getFile();
            if (file.isFile()) {
                file.delete();
            }
            this.unlocked = false;
        }
    }
}
