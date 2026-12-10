package com.reandroid.utils;

import com.reandroid.utils.p014io.FileUtil;
import java.io.File;
import java.io.FileNotFoundException;
import java.io.IOException;
import java.io.InputStream;
import kotlin.UByte;

/* loaded from: classes2.dex */
public class Crc32 extends Checksum {
    private static final long[] CRC_TABLE;
    private long mCrc = 4294967295L;
    private long mLength;

    static {
        long[] jArr = new long[256];
        CRC_TABLE = jArr;
        for (int i = 0; i < 256; i++) {
            long j = i;
            for (int i2 = 0; i2 < 8; i2++) {
                j = (j & 1) == 1 ? (j >> 1) ^ 3988292384L : j >> 1;
            }
            jArr[i] = j;
        }
    }

    @Override // com.reandroid.utils.Checksum
    public long getValue() {
        return this.mCrc ^ 4294967295L;
    }

    public long getLength() {
        return this.mLength;
    }

    @Override // com.reandroid.utils.Checksum
    public void reset() {
        this.mCrc = 4294967295L;
        this.mLength = 0L;
    }

    @Override // com.reandroid.utils.Checksum
    public void update(byte[] bArr, int i, int i2) {
        long j = this.mCrc;
        int i3 = i + i2;
        long[] jArr = CRC_TABLE;
        while (i < i3) {
            j = (j >> 8) ^ jArr[(int) (((bArr[i] & UByte.MAX_VALUE) ^ j) & 255)];
            i++;
        }
        this.mCrc = j;
        this.mLength += i2;
    }

    /* renamed from: of */
    public static long m166of(byte[] bArr) {
        return m167of(bArr, 0, bArr.length);
    }

    /* renamed from: of */
    public static long m167of(byte[] bArr, int i, int i2) {
        Crc32 crc32 = new Crc32();
        crc32.update(bArr, i, i2);
        return crc32.getValue();
    }

    /* renamed from: of */
    public static long m164of(File file) throws IOException {
        if (!file.isFile()) {
            throw new FileNotFoundException("No such file: " + file);
        }
        long length = file.length();
        if (length > 52428800) {
            length = -1;
        }
        return m163of((int) length, FileUtil.inputStream(file));
    }

    /* renamed from: of */
    public static long m165of(InputStream inputStream) throws IOException {
        return m163of(-1, inputStream);
    }

    /* renamed from: of */
    public static long m163of(int i, InputStream inputStream) throws IOException {
        if (((-16777216) & i) != 0) {
            i = 4194304;
        }
        byte[] bArr = new byte[i];
        Crc32 crc32 = new Crc32();
        while (true) {
            int read = inputStream.read(bArr, 0, i);
            if (read != -1) {
                crc32.update(bArr, 0, read);
            } else {
                inputStream.close();
                return crc32.getValue();
            }
        }
    }
}
