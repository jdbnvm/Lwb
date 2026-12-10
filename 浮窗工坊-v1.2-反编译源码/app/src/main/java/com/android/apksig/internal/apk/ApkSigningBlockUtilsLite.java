package com.android.apksig.internal.apk;

import androidx.collection.SieveCacheKt;
import com.android.apksig.apk.ApkFormatException;
import com.android.apksig.apk.ApkSigningBlockNotFoundException;
import com.android.apksig.apk.ApkUtilsLite;
import com.android.apksig.internal.util.Pair;
import com.android.apksig.util.DataSource;
import com.android.apksig.zip.ZipSections;
import java.io.IOException;
import java.nio.BufferUnderflowException;
import java.nio.ByteBuffer;
import java.nio.ByteOrder;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Comparator;
import java.util.HashMap;
import java.util.Iterator;
import java.util.List;
import kotlin.UByte;
import org.p017jf.dexlib2.analysis.RegisterType;

/* loaded from: classes2.dex */
public class ApkSigningBlockUtilsLite {
    private static final char[] HEX_DIGITS = "0123456789abcdef".toCharArray();

    private ApkSigningBlockUtilsLite() {
    }

    public static SignatureInfo findSignature(DataSource apk, ZipSections zipSections, int blockId) throws IOException, SignatureNotFoundException {
        try {
            ApkUtilsLite.ApkSigningBlock findApkSigningBlock = ApkUtilsLite.findApkSigningBlock(apk, zipSections);
            long startOffset = findApkSigningBlock.getStartOffset();
            DataSource contents = findApkSigningBlock.getContents();
            ByteBuffer byteBuffer = contents.getByteBuffer(0L, (int) contents.size());
            byteBuffer.order(ByteOrder.LITTLE_ENDIAN);
            return new SignatureInfo(findApkSignatureSchemeBlock(byteBuffer, blockId), startOffset, zipSections.getZipCentralDirectoryOffset(), zipSections.getZipEndOfCentralDirectoryOffset(), zipSections.getZipEndOfCentralDirectory());
        } catch (ApkSigningBlockNotFoundException e) {
            throw new SignatureNotFoundException(e.getMessage(), e);
        }
    }

    public static ByteBuffer findApkSignatureSchemeBlock(ByteBuffer apkSigningBlock, int blockId) throws SignatureNotFoundException {
        checkByteOrderLittleEndian(apkSigningBlock);
        ByteBuffer sliceFromTo = sliceFromTo(apkSigningBlock, 8, apkSigningBlock.capacity() - 24);
        int i = 0;
        while (sliceFromTo.hasRemaining()) {
            i++;
            if (sliceFromTo.remaining() < 8) {
                throw new SignatureNotFoundException("Insufficient data to read size of APK Signing Block entry #" + i);
            }
            long j = sliceFromTo.getLong();
            if (j < 4 || j > SieveCacheKt.NodeLinkMask) {
                throw new SignatureNotFoundException("APK Signing Block entry #" + i + " size out of range: " + j);
            }
            int i2 = (int) j;
            int position = sliceFromTo.position() + i2;
            if (i2 > sliceFromTo.remaining()) {
                throw new SignatureNotFoundException("APK Signing Block entry #" + i + " size out of range: " + i2 + ", available: " + sliceFromTo.remaining());
            }
            if (sliceFromTo.getInt() == blockId) {
                return getByteBuffer(sliceFromTo, i2 - 4);
            }
            sliceFromTo.position(position);
        }
        throw new SignatureNotFoundException("No APK Signature Scheme block in APK Signing Block with ID: " + blockId);
    }

    public static void checkByteOrderLittleEndian(ByteBuffer buffer) {
        if (buffer.order() != ByteOrder.LITTLE_ENDIAN) {
            throw new IllegalArgumentException("ByteBuffer byte order must be little endian");
        }
    }

    public static <T extends ApkSupportedSignature> List<T> getSignaturesToVerify(List<T> signatures, int minSdkVersion, int maxSdkVersion) throws NoApkSupportedSignaturesException {
        return getSignaturesToVerify(signatures, minSdkVersion, maxSdkVersion, false);
    }

    public static <T extends ApkSupportedSignature> List<T> getSignaturesToVerify(List<T> signatures, int minSdkVersion, int maxSdkVersion, boolean onlyRequireJcaSupport) throws NoApkSupportedSignaturesException {
        int minSdkVersion2;
        HashMap hashMap = new HashMap();
        int i = Integer.MAX_VALUE;
        for (T t : signatures) {
            SignatureAlgorithm signatureAlgorithm = t.algorithm;
            if (onlyRequireJcaSupport) {
                minSdkVersion2 = signatureAlgorithm.getJcaSigAlgMinSdkVersion();
            } else {
                minSdkVersion2 = signatureAlgorithm.getMinSdkVersion();
            }
            if (minSdkVersion2 <= maxSdkVersion) {
                if (minSdkVersion2 < i) {
                    i = minSdkVersion2;
                }
                ApkSupportedSignature apkSupportedSignature = (ApkSupportedSignature) hashMap.get(Integer.valueOf(minSdkVersion2));
                if (apkSupportedSignature == null || compareSignatureAlgorithm(signatureAlgorithm, apkSupportedSignature.algorithm) > 0) {
                    hashMap.put(Integer.valueOf(minSdkVersion2), t);
                }
            }
        }
        if (minSdkVersion < i) {
            throw new NoApkSupportedSignaturesException("Minimum provided signature version " + i + " > minSdkVersion " + minSdkVersion);
        }
        if (hashMap.isEmpty()) {
            throw new NoApkSupportedSignaturesException("No supported signature");
        }
        ArrayList arrayList = new ArrayList(hashMap.values());
        Collections.sort(arrayList, new Comparator() { // from class: com.android.apksig.internal.apk.ApkSigningBlockUtilsLite$$ExternalSyntheticLambda0
            @Override // java.util.Comparator
            public final int compare(Object obj, Object obj2) {
                int compare;
                compare = Integer.compare(((ApkSupportedSignature) obj).algorithm.getId(), ((ApkSupportedSignature) obj2).algorithm.getId());
                return compare;
            }
        });
        return arrayList;
    }

    public static int compareSignatureAlgorithm(SignatureAlgorithm alg1, SignatureAlgorithm alg2) {
        return compareContentDigestAlgorithm(alg1.getContentDigestAlgorithm(), alg2.getContentDigestAlgorithm());
    }

    private static int compareContentDigestAlgorithm(ContentDigestAlgorithm alg1, ContentDigestAlgorithm alg2) {
        int i = C08661.f238x5cfc638a[alg1.ordinal()];
        if (i == 1) {
            int i2 = C08661.f238x5cfc638a[alg2.ordinal()];
            if (i2 == 1) {
                return 0;
            }
            if (i2 == 2 || i2 == 3) {
                return -1;
            }
            throw new IllegalArgumentException("Unknown alg2: " + alg2);
        }
        if (i == 2) {
            int i3 = C08661.f238x5cfc638a[alg2.ordinal()];
            if (i3 != 1) {
                if (i3 == 2) {
                    return 0;
                }
                if (i3 != 3) {
                    throw new IllegalArgumentException("Unknown alg2: " + alg2);
                }
            }
            return 1;
        }
        if (i == 3) {
            int i4 = C08661.f238x5cfc638a[alg2.ordinal()];
            if (i4 == 1) {
                return 1;
            }
            if (i4 == 2) {
                return -1;
            }
            if (i4 == 3) {
                return 0;
            }
            throw new IllegalArgumentException("Unknown alg2: " + alg2);
        }
        throw new IllegalArgumentException("Unknown alg1: " + alg1);
    }

    /* renamed from: com.android.apksig.internal.apk.ApkSigningBlockUtilsLite$1 */
    static /* synthetic */ class C08661 {

        /* renamed from: $SwitchMap$com$android$apksig$internal$apk$ContentDigestAlgorithm */
        static final /* synthetic */ int[] f238x5cfc638a;

        static {
            int[] iArr = new int[ContentDigestAlgorithm.values().length];
            f238x5cfc638a = iArr;
            try {
                iArr[ContentDigestAlgorithm.CHUNKED_SHA256.ordinal()] = 1;
            } catch (NoSuchFieldError unused) {
            }
            try {
                f238x5cfc638a[ContentDigestAlgorithm.CHUNKED_SHA512.ordinal()] = 2;
            } catch (NoSuchFieldError unused2) {
            }
            try {
                f238x5cfc638a[ContentDigestAlgorithm.VERITY_CHUNKED_SHA256.ordinal()] = 3;
            } catch (NoSuchFieldError unused3) {
            }
        }
    }

    private static ByteBuffer sliceFromTo(ByteBuffer source, int start, int end) {
        if (start < 0) {
            throw new IllegalArgumentException("start: " + start);
        }
        if (end < start) {
            throw new IllegalArgumentException("end < start: " + end + " < " + start);
        }
        int capacity = source.capacity();
        if (end > source.capacity()) {
            throw new IllegalArgumentException("end > capacity: " + end + " > " + capacity);
        }
        int limit = source.limit();
        int position = source.position();
        try {
            source.position(0);
            source.limit(end);
            source.position(start);
            ByteBuffer slice = source.slice();
            slice.order(source.order());
            return slice;
        } finally {
            source.position(0);
            source.limit(limit);
            source.position(position);
        }
    }

    private static ByteBuffer getByteBuffer(ByteBuffer source, int size) {
        if (size < 0) {
            throw new IllegalArgumentException("size: " + size);
        }
        int limit = source.limit();
        int position = source.position();
        int i = size + position;
        if (i < position || i > limit) {
            throw new BufferUnderflowException();
        }
        source.limit(i);
        try {
            ByteBuffer slice = source.slice();
            slice.order(source.order());
            source.position(i);
            return slice;
        } finally {
            source.limit(limit);
        }
    }

    public static String toHex(byte[] value) {
        StringBuilder sb = new StringBuilder(value.length << 1);
        for (byte b : value) {
            int i = (b & UByte.MAX_VALUE) >>> 4;
            int i2 = b & RegisterType.DOUBLE_HI;
            char[] cArr = HEX_DIGITS;
            sb.append(cArr[i]).append(cArr[i2]);
        }
        return sb.toString();
    }

    public static ByteBuffer getLengthPrefixedSlice(ByteBuffer source) throws ApkFormatException {
        if (source.remaining() < 4) {
            throw new ApkFormatException("Remaining buffer too short to contain length of length-prefixed field. Remaining: " + source.remaining());
        }
        int i = source.getInt();
        if (i < 0) {
            throw new IllegalArgumentException("Negative length");
        }
        if (i > source.remaining()) {
            throw new ApkFormatException("Length-prefixed field longer than remaining buffer. Field length: " + i + ", remaining: " + source.remaining());
        }
        return getByteBuffer(source, i);
    }

    public static byte[] readLengthPrefixedByteArray(ByteBuffer buf) throws ApkFormatException {
        int i = buf.getInt();
        if (i < 0) {
            throw new ApkFormatException("Negative length");
        }
        if (i > buf.remaining()) {
            throw new ApkFormatException("Underflow while reading length-prefixed value. Length: " + i + ", available: " + buf.remaining());
        }
        byte[] bArr = new byte[i];
        buf.get(bArr);
        return bArr;
    }

    public static byte[] encodeAsSequenceOfLengthPrefixedPairsOfIntAndLengthPrefixedBytes(List<Pair<Integer, byte[]>> sequence) {
        Iterator<Pair<Integer, byte[]>> it = sequence.iterator();
        int i = 0;
        while (it.hasNext()) {
            i += it.next().getSecond().length + 12;
        }
        ByteBuffer allocate = ByteBuffer.allocate(i);
        allocate.order(ByteOrder.LITTLE_ENDIAN);
        for (Pair<Integer, byte[]> pair : sequence) {
            byte[] second = pair.getSecond();
            allocate.putInt(second.length + 8);
            allocate.putInt(pair.getFirst().intValue());
            allocate.putInt(second.length);
            allocate.put(second);
        }
        return allocate.array();
    }
}
