package com.reandroid.archive.p010io;

import java.io.IOException;
import java.io.InputStream;

/* loaded from: classes2.dex */
public class SlicedInputStream extends InputStream {
    private final InputStream inputStream;
    private long mCount;
    private boolean mFinished;
    private final long mLength;
    private final long mOffset;
    private boolean mStarted;

    public SlicedInputStream(InputStream inputStream, long j, long j2) {
        this.inputStream = inputStream;
        this.mOffset = j;
        this.mLength = j2;
    }

    @Override // java.io.InputStream
    public int read(byte[] bArr, int i, int i2) throws IOException {
        boolean z;
        if (this.mFinished) {
            return -1;
        }
        checkStarted();
        long j = this.mLength - this.mCount;
        if (j <= 0) {
            onFinished();
            return -1;
        }
        if (i2 > j) {
            i2 = (int) j;
            z = true;
        } else {
            z = false;
        }
        int read = this.inputStream.read(bArr, i, i2);
        this.mCount += read;
        if (z) {
            onFinished();
        }
        return read;
    }

    @Override // java.io.InputStream
    public int read(byte[] bArr) throws IOException {
        return read(bArr, 0, bArr.length);
    }

    @Override // java.io.InputStream
    public int read() throws IOException {
        if (this.mFinished) {
            return -1;
        }
        checkStarted();
        long j = this.mLength - this.mCount;
        if (j <= 0) {
            onFinished();
            return -1;
        }
        int read = this.inputStream.read();
        this.mCount++;
        if (j == 1) {
            onFinished();
        }
        return read;
    }

    @Override // java.io.InputStream
    public long skip(long j) throws IOException {
        checkStarted();
        long skip = this.inputStream.skip(j);
        if (skip > 0) {
            this.mCount += skip;
        }
        return skip;
    }

    @Override // java.io.InputStream, java.io.Closeable, java.lang.AutoCloseable
    public void close() throws IOException {
        onFinished();
    }

    private void onFinished() throws IOException {
        this.mFinished = true;
        this.inputStream.close();
    }

    private void checkStarted() throws IOException {
        if (this.mStarted) {
            return;
        }
        this.mStarted = true;
        this.inputStream.skip(this.mOffset);
        this.mCount = 0L;
    }

    public String toString() {
        return "[" + this.mOffset + "," + this.mLength + "] " + this.mCount;
    }
}
