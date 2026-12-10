package com.android.apksig.internal.util;

import com.android.apksig.util.DataSink;
import com.android.apksig.util.DataSource;
import java.io.IOException;
import java.nio.BufferOverflowException;
import java.nio.ByteBuffer;
import java.nio.channels.FileChannel;

/* loaded from: classes2.dex */
public class FileChannelDataSource implements DataSource {
    private static final int MAX_READ_CHUNK_SIZE = 1048576;
    private final FileChannel mChannel;
    private final long mOffset;
    private final long mSize;

    public FileChannelDataSource(FileChannel channel) {
        this.mChannel = channel;
        this.mOffset = 0L;
        this.mSize = -1L;
    }

    public FileChannelDataSource(FileChannel channel, long offset, long size) {
        if (offset < 0) {
            throw new IndexOutOfBoundsException("offset: " + size);
        }
        if (size < 0) {
            throw new IndexOutOfBoundsException("size: " + size);
        }
        this.mChannel = channel;
        this.mOffset = offset;
        this.mSize = size;
    }

    @Override // com.android.apksig.util.DataSource
    public long size() {
        long j = this.mSize;
        if (j != -1) {
            return j;
        }
        try {
            return this.mChannel.size();
        } catch (IOException unused) {
            return 0L;
        }
    }

    @Override // com.android.apksig.util.DataSource
    public FileChannelDataSource slice(long offset, long size) {
        long size2 = size();
        checkChunkValid(offset, size, size2);
        return (offset == 0 && size == size2) ? this : new FileChannelDataSource(this.mChannel, this.mOffset + offset, size);
    }

    @Override // com.android.apksig.util.DataSource
    public void feed(long offset, long size, DataSink sink) throws IOException {
        checkChunkValid(offset, size, size());
        if (size != 0) {
            long j = this.mOffset + offset;
            ByteBuffer allocateDirect = ByteBuffer.allocateDirect((int) Math.min(size, 1048576L));
            long j2 = j;
            long j3 = size;
            while (j3 > 0) {
                int min = (int) Math.min(j3, allocateDirect.capacity());
                allocateDirect.limit(min);
                synchronized (this.mChannel) {
                    this.mChannel.position(j2);
                    int i = min;
                    while (i > 0) {
                        int read = this.mChannel.read(allocateDirect);
                        if (read < 0) {
                            throw new IOException("Unexpected EOF encountered");
                        }
                        i -= read;
                    }
                }
                allocateDirect.flip();
                sink.consume(allocateDirect);
                allocateDirect.clear();
                long j4 = min;
                j2 += j4;
                j3 -= j4;
            }
        }
    }

    @Override // com.android.apksig.util.DataSource
    public void copyTo(long offset, int size, ByteBuffer dest) throws IOException {
        int read;
        checkChunkValid(offset, size, size());
        if (size == 0) {
            return;
        }
        if (size > dest.remaining()) {
            throw new BufferOverflowException();
        }
        long j = this.mOffset + offset;
        int limit = dest.limit();
        try {
            dest.limit(dest.position() + size);
            while (size > 0) {
                synchronized (this.mChannel) {
                    this.mChannel.position(j);
                    read = this.mChannel.read(dest);
                }
                j += read;
                size -= read;
            }
        } finally {
            dest.limit(limit);
        }
    }

    @Override // com.android.apksig.util.DataSource
    public ByteBuffer getByteBuffer(long offset, int size) throws IOException {
        if (size < 0) {
            throw new IndexOutOfBoundsException("size: " + size);
        }
        ByteBuffer allocate = ByteBuffer.allocate(size);
        copyTo(offset, size, allocate);
        allocate.flip();
        return allocate;
    }

    private static void checkChunkValid(long offset, long size, long sourceSize) {
        if (offset < 0) {
            throw new IndexOutOfBoundsException("offset: " + offset);
        }
        if (size < 0) {
            throw new IndexOutOfBoundsException("size: " + size);
        }
        if (offset > sourceSize) {
            throw new IndexOutOfBoundsException("offset (" + offset + ") > source size (" + sourceSize + ")");
        }
        long j = offset + size;
        if (j < offset) {
            throw new IndexOutOfBoundsException("offset (" + offset + ") + size (" + size + ") overflow");
        }
        if (j > sourceSize) {
            throw new IndexOutOfBoundsException("offset (" + offset + ") + size (" + size + ") > source size (" + sourceSize + ")");
        }
    }
}
