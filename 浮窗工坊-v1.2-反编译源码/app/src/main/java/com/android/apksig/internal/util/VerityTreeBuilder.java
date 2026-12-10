package com.android.apksig.internal.util;

import com.android.apksig.internal.zip.ZipUtils;
import com.android.apksig.util.DataSink;
import com.android.apksig.util.DataSource;
import com.android.apksig.util.DataSources;
import java.io.IOException;
import java.nio.ByteBuffer;
import java.nio.ByteOrder;
import java.security.MessageDigest;
import java.security.NoSuchAlgorithmException;
import java.util.ArrayList;
import java.util.concurrent.ArrayBlockingQueue;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Phaser;
import java.util.concurrent.ThreadPoolExecutor;
import java.util.concurrent.TimeUnit;

/* loaded from: classes2.dex */
public class VerityTreeBuilder implements AutoCloseable {
    private static final int CHUNK_SIZE = 4096;
    private static final int DIGEST_PARALLELISM = Math.min(32, Runtime.getRuntime().availableProcessors());
    private static final String JCA_ALGORITHM = "SHA-256";
    private static final int MAX_OUTSTANDING_CHUNKS = 4;
    private static final int MAX_PREFETCH_CHUNKS = 1024;
    private static final int MIN_CHUNKS_PER_WORKER = 8;
    private final ExecutorService mExecutor;
    private final MessageDigest mMd;
    private final byte[] mSalt;

    public VerityTreeBuilder(byte[] salt) throws NoSuchAlgorithmException {
        int i = DIGEST_PARALLELISM;
        this.mExecutor = new ThreadPoolExecutor(i, i, 0L, TimeUnit.MILLISECONDS, new ArrayBlockingQueue(4), new ThreadPoolExecutor.CallerRunsPolicy());
        this.mSalt = salt;
        this.mMd = getNewMessageDigest();
    }

    @Override // java.lang.AutoCloseable
    public void close() {
        this.mExecutor.shutdownNow();
    }

    public byte[] generateVerityTreeRootHash(DataSource beforeApkSigningBlock, DataSource centralDir, DataSource eocd) throws IOException {
        if (beforeApkSigningBlock.size() % 4096 != 0) {
            throw new IllegalStateException("APK Signing Block size not a multiple of 4096: " + beforeApkSigningBlock.size());
        }
        long size = beforeApkSigningBlock.size();
        ByteBuffer allocate = ByteBuffer.allocate((int) eocd.size());
        allocate.order(ByteOrder.LITTLE_ENDIAN);
        eocd.copyTo(0L, (int) eocd.size(), allocate);
        allocate.flip();
        ZipUtils.setZipEocdCentralDirectoryOffset(allocate, size);
        return generateVerityTreeRootHash(new ChainedDataSource(beforeApkSigningBlock, centralDir, DataSources.asDataSource(allocate)));
    }

    public byte[] generateVerityTreeRootHash(DataSource fileSource) throws IOException {
        return getRootHashFromTree(generateVerityTree(fileSource));
    }

    public ByteBuffer generateVerityTree(DataSource fileSource) throws IOException {
        DataSource asDataSource;
        int digestLength = this.mMd.getDigestLength();
        int[] calculateLevelOffset = calculateLevelOffset(fileSource.size(), digestLength);
        ByteBuffer allocate = ByteBuffer.allocate(calculateLevelOffset[calculateLevelOffset.length - 1]);
        for (int length = calculateLevelOffset.length - 2; length >= 0; length--) {
            int i = length + 1;
            ByteBufferSink byteBufferSink = new ByteBufferSink(slice(allocate, calculateLevelOffset[length], calculateLevelOffset[i]));
            if (length == calculateLevelOffset.length - 2) {
                digestDataByChunks(fileSource, byteBufferSink);
                asDataSource = fileSource;
            } else {
                asDataSource = DataSources.asDataSource(slice(allocate.asReadOnlyBuffer(), calculateLevelOffset[i], calculateLevelOffset[length + 2]));
                digestDataByChunks(asDataSource, byteBufferSink);
            }
            int divideRoundup = (int) ((divideRoundup(asDataSource.size(), 4096L) * digestLength) % 4096);
            if (divideRoundup > 0) {
                int i2 = 4096 - divideRoundup;
                byteBufferSink.consume(new byte[i2], 0, i2);
            }
        }
        return allocate;
    }

    public byte[] getRootHashFromTree(ByteBuffer verityBuffer) throws IOException {
        return saltedDigest(slice(verityBuffer.asReadOnlyBuffer(), 0, 4096));
    }

    private static int[] calculateLevelOffset(long dataSize, int digestSize) {
        ArrayList arrayList = new ArrayList();
        do {
            dataSize = divideRoundup(dataSize, 4096L) * digestSize;
            arrayList.add(Long.valueOf(divideRoundup(dataSize, 4096L) << 12));
        } while (dataSize > 4096);
        int[] iArr = new int[arrayList.size() + 1];
        int i = 0;
        iArr[0] = 0;
        while (i < arrayList.size()) {
            int i2 = i + 1;
            iArr[i2] = iArr[i] + Math.toIntExact(((Long) arrayList.get((arrayList.size() - i) - 1)).longValue());
            i = i2;
        }
        return iArr;
    }

    private void digestDataByChunks(DataSource dataSource, DataSink dataSink) throws IOException {
        long size = dataSource.size();
        long j = 4096;
        int divideRoundup = (int) divideRoundup(size, 4096L);
        final byte[][] bArr = new byte[divideRoundup][];
        final Phaser phaser = new Phaser(1);
        long j2 = 0;
        final int i = 0;
        while (j2 < size) {
            int min = (int) (Math.min(4194304 + j2, size) - j2);
            long j3 = min;
            int divideRoundup2 = (int) divideRoundup(j3, j);
            final ByteBuffer allocate = ByteBuffer.allocate(divideRoundup2 << 12);
            dataSource.copyTo(j2, min, allocate);
            allocate.rewind();
            Runnable runnable = new Runnable() { // from class: com.android.apksig.internal.util.VerityTreeBuilder$$ExternalSyntheticLambda0
                @Override // java.lang.Runnable
                public final void run() {
                    VerityTreeBuilder.this.m87x53c710b9(allocate, i, bArr, phaser);
                }
            };
            phaser.register();
            this.mExecutor.execute(runnable);
            i += divideRoundup2;
            j2 += j3;
            j = 4096;
        }
        phaser.arriveAndAwaitAdvance();
        for (int i2 = 0; i2 < divideRoundup; i2++) {
            byte[] bArr2 = bArr[i2];
            dataSink.consume(bArr2, 0, bArr2.length);
        }
    }

    /* renamed from: lambda$digestDataByChunks$0$com-android-apksig-internal-util-VerityTreeBuilder */
    /* synthetic */ void m87x53c710b9(ByteBuffer byteBuffer, int i, byte[][] bArr, Phaser phaser) {
        MessageDigest cloneMessageDigest = cloneMessageDigest();
        int capacity = byteBuffer.capacity();
        int i2 = 0;
        while (i2 < capacity) {
            int i3 = i2 + 4096;
            bArr[i] = saltedDigest(cloneMessageDigest, slice(byteBuffer, i2, i3));
            i++;
            i2 = i3;
        }
        phaser.arriveAndDeregister();
    }

    private byte[] saltedDigest(ByteBuffer data) {
        return saltedDigest(this.mMd, data);
    }

    private byte[] saltedDigest(MessageDigest md, ByteBuffer data) {
        md.reset();
        byte[] bArr = this.mSalt;
        if (bArr != null) {
            md.update(bArr);
        }
        md.update(data);
        return md.digest();
    }

    private static long divideRoundup(long dividend, long divisor) {
        return ((dividend + divisor) - 1) / divisor;
    }

    private static ByteBuffer slice(ByteBuffer buffer, int begin, int end) {
        ByteBuffer duplicate = buffer.duplicate();
        duplicate.position(0);
        duplicate.limit(end);
        duplicate.position(begin);
        return duplicate.slice();
    }

    private static MessageDigest getNewMessageDigest() throws NoSuchAlgorithmException {
        return MessageDigest.getInstance(JCA_ALGORITHM);
    }

    private MessageDigest cloneMessageDigest() {
        try {
            try {
                return (MessageDigest) this.mMd.clone();
            } catch (CloneNotSupportedException unused) {
                return getNewMessageDigest();
            }
        } catch (NoSuchAlgorithmException e) {
            throw new IllegalStateException("Failed to obtain an instance of a previously available message digest", e);
        }
    }
}
