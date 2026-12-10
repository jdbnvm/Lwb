package com.reandroid.archive.p010io;

import com.reandroid.common.BytesOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.io.OutputStream;

/* loaded from: classes2.dex */
public class ZipByteOutput extends ZipOutput {
    private final BytesOutputStream bis = new BytesOutputStream();

    @Override // com.reandroid.archive.p010io.RandomStream, java.nio.channels.Channel
    public boolean isOpen() {
        return true;
    }

    public byte[] toByteArray() {
        return this.bis.toByteArray();
    }

    @Override // com.reandroid.archive.p010io.RandomStream
    public long position() throws IOException {
        return this.bis.position();
    }

    @Override // com.reandroid.archive.p010io.RandomStream
    public void position(long j) throws IOException {
        throw new IOException("Not used");
    }

    @Override // com.reandroid.archive.p010io.RandomStream, java.nio.channels.Channel, java.io.Closeable, java.lang.AutoCloseable
    public void close() throws IOException {
        this.bis.close();
    }

    @Override // com.reandroid.archive.p010io.WriteOnlyStream
    public void write(InputStream inputStream) throws IOException {
        this.bis.write(inputStream);
    }

    public void write(byte[] bArr) throws IOException {
        this.bis.write(bArr);
    }

    @Override // com.reandroid.archive.p010io.WriteOnlyStream
    public OutputStream getOutputStream() {
        return this.bis;
    }
}
