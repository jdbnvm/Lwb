package com.reandroid.archive.p010io;

import com.reandroid.utils.p014io.FileUtil;
import java.io.File;
import java.io.IOException;
import java.io.InputStream;
import java.nio.ByteBuffer;
import java.nio.channels.FileChannel;

/* loaded from: classes2.dex */
public class ZipFileOutput extends ZipOutput {
    private final File file;
    private FileChannel fileChannel;
    private FileChannelOutputStream outputStream;

    public ZipFileOutput(File file) throws IOException {
        initFile(file);
        this.file = file;
    }

    public File getFile() {
        return this.file;
    }

    public void write(FileChannel fileChannel, long j) throws IOException {
        FileChannel fileChannel2 = getFileChannel();
        long position = fileChannel2.position();
        long j2 = j;
        long j3 = 0;
        while (j2 > 0) {
            FileChannel fileChannel3 = fileChannel;
            long transferFrom = fileChannel2.transferFrom(fileChannel3, position + j3, j2);
            j3 += transferFrom;
            j2 -= transferFrom;
            fileChannel = fileChannel3;
        }
        fileChannel2.position(position + j3);
    }

    @Override // com.reandroid.archive.p010io.RandomStream
    public long position() throws IOException {
        return getFileChannel().position();
    }

    @Override // com.reandroid.archive.p010io.RandomStream
    public void position(long j) throws IOException {
        getFileChannel().position(j);
    }

    @Override // com.reandroid.archive.p010io.RandomStream, java.nio.channels.Channel, java.io.Closeable, java.lang.AutoCloseable
    public void close() throws IOException {
        FileChannel fileChannel = this.fileChannel;
        if (fileChannel != null) {
            fileChannel.close();
        }
    }

    @Override // com.reandroid.archive.p010io.RandomStream, java.nio.channels.Channel
    public boolean isOpen() {
        FileChannel fileChannel = this.fileChannel;
        if (fileChannel != null) {
            return fileChannel.isOpen();
        }
        return false;
    }

    private FileChannel getFileChannel() throws IOException {
        FileChannel openWriteChannel;
        FileChannel fileChannel = this.fileChannel;
        if (fileChannel != null) {
            return fileChannel;
        }
        synchronized (this) {
            openWriteChannel = FileUtil.openWriteChannel(this.file);
            this.fileChannel = openWriteChannel;
        }
        return openWriteChannel;
    }

    @Override // com.reandroid.archive.p010io.WriteOnlyStream
    public void write(InputStream inputStream) throws IOException {
        FileChannel fileChannel = getFileChannel();
        long position = fileChannel.position();
        byte[] bArr = new byte[10240000];
        long j = 0;
        while (true) {
            int read = inputStream.read(bArr, 0, 10240000);
            if (read > 0) {
                fileChannel.write(ByteBuffer.wrap(bArr, 0, read));
                j += read;
            } else {
                inputStream.close();
                fileChannel.position(position + j);
                return;
            }
        }
    }

    @Override // com.reandroid.archive.p010io.WriteOnlyStream
    public FileChannelOutputStream getOutputStream() throws IOException {
        FileChannelOutputStream fileChannelOutputStream = this.outputStream;
        if (fileChannelOutputStream != null) {
            return fileChannelOutputStream;
        }
        FileChannelOutputStream fileChannelOutputStream2 = new FileChannelOutputStream(getFileChannel());
        this.outputStream = fileChannelOutputStream2;
        return fileChannelOutputStream2;
    }

    private static void initFile(File file) throws IOException {
        if (file.isDirectory()) {
            throw new IOException("Not file: " + file);
        }
        File parentFile = file.getParentFile();
        if (parentFile != null && !parentFile.exists()) {
            parentFile.mkdirs();
        }
        if (file.exists()) {
            file.delete();
        }
        file.createNewFile();
    }
}
