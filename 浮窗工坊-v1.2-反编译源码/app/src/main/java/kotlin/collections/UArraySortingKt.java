package kotlin.collections;

import kotlin.Metadata;
import kotlin.UByte;
import kotlin.UByteArray;
import kotlin.UIntArray;
import kotlin.ULongArray;
import kotlin.UShort;
import kotlin.UShortArray;
import kotlin.jvm.internal.Intrinsics;

/* compiled from: UArraySorting.kt */
@Metadata(m216d1 = {"\u00006\n\u0000\n\u0002\u0010\b\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0002\b\f\u001a-\u0010\u0000\u001a\u00020\u00012\u0006\u0010\u0002\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u00012\u0006\u0010\u0005\u001a\u00020\u0001H\u0083\u0080\u0004b\u0002\b\b¢\u0006\u0004\b\u0006\u0010\u0007\u001a-\u0010\t\u001a\u00020\n2\u0006\u0010\u0002\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u00012\u0006\u0010\u0005\u001a\u00020\u0001H\u0083\u0080\u0004b\u0002\b\b¢\u0006\u0004\b\u000b\u0010\f\u001a-\u0010\u0000\u001a\u00020\u00012\u0006\u0010\u0002\u001a\u00020\r2\u0006\u0010\u0004\u001a\u00020\u00012\u0006\u0010\u0005\u001a\u00020\u0001H\u0083\u0080\u0004b\u0002\b\b¢\u0006\u0004\b\u000e\u0010\u000f\u001a-\u0010\t\u001a\u00020\n2\u0006\u0010\u0002\u001a\u00020\r2\u0006\u0010\u0004\u001a\u00020\u00012\u0006\u0010\u0005\u001a\u00020\u0001H\u0083\u0080\u0004b\u0002\b\b¢\u0006\u0004\b\u0010\u0010\u0011\u001a-\u0010\u0000\u001a\u00020\u00012\u0006\u0010\u0002\u001a\u00020\u00122\u0006\u0010\u0004\u001a\u00020\u00012\u0006\u0010\u0005\u001a\u00020\u0001H\u0083\u0080\u0004b\u0002\b\b¢\u0006\u0004\b\u0013\u0010\u0014\u001a-\u0010\t\u001a\u00020\n2\u0006\u0010\u0002\u001a\u00020\u00122\u0006\u0010\u0004\u001a\u00020\u00012\u0006\u0010\u0005\u001a\u00020\u0001H\u0083\u0080\u0004b\u0002\b\b¢\u0006\u0004\b\u0015\u0010\u0016\u001a-\u0010\u0000\u001a\u00020\u00012\u0006\u0010\u0002\u001a\u00020\u00172\u0006\u0010\u0004\u001a\u00020\u00012\u0006\u0010\u0005\u001a\u00020\u0001H\u0083\u0080\u0004b\u0002\b\b¢\u0006\u0004\b\u0018\u0010\u0019\u001a-\u0010\t\u001a\u00020\n2\u0006\u0010\u0002\u001a\u00020\u00172\u0006\u0010\u0004\u001a\u00020\u00012\u0006\u0010\u0005\u001a\u00020\u0001H\u0083\u0080\u0004b\u0002\b\b¢\u0006\u0004\b\u001a\u0010\u001b\u001a-\u0010\u001c\u001a\u00020\n2\u0006\u0010\u0002\u001a\u00020\u00032\u0006\u0010\u001d\u001a\u00020\u00012\u0006\u0010\u001e\u001a\u00020\u0001H\u0081\u0080\u0004b\u0002\b\b¢\u0006\u0004\b\u001f\u0010\f\u001a-\u0010\u001c\u001a\u00020\n2\u0006\u0010\u0002\u001a\u00020\r2\u0006\u0010\u001d\u001a\u00020\u00012\u0006\u0010\u001e\u001a\u00020\u0001H\u0081\u0080\u0004b\u0002\b\b¢\u0006\u0004\b \u0010\u0011\u001a-\u0010\u001c\u001a\u00020\n2\u0006\u0010\u0002\u001a\u00020\u00122\u0006\u0010\u001d\u001a\u00020\u00012\u0006\u0010\u001e\u001a\u00020\u0001H\u0081\u0080\u0004b\u0002\b\b¢\u0006\u0004\b!\u0010\u0016\u001a-\u0010\u001c\u001a\u00020\n2\u0006\u0010\u0002\u001a\u00020\u00172\u0006\u0010\u001d\u001a\u00020\u00012\u0006\u0010\u001e\u001a\u00020\u0001H\u0081\u0080\u0004b\u0002\b\b¢\u0006\u0004\b\"\u0010\u001b¨\u0006#"}, m217d2 = {"partition", "", "array", "Lkotlin/UByteArray;", "left", "right", "partition-4UcCI2c", "([BII)I", "Lkotlin/ExperimentalUnsignedTypes;", "quickSort", "", "quickSort-4UcCI2c", "([BII)V", "Lkotlin/UShortArray;", "partition-Aa5vz7o", "([SII)I", "quickSort-Aa5vz7o", "([SII)V", "Lkotlin/UIntArray;", "partition-oBK06Vg", "([III)I", "quickSort-oBK06Vg", "([III)V", "Lkotlin/ULongArray;", "partition--nroSd4", "([JII)I", "quickSort--nroSd4", "([JII)V", "sortArray", "fromIndex", "toIndex", "sortArray-4UcCI2c", "sortArray-Aa5vz7o", "sortArray-oBK06Vg", "sortArray--nroSd4", "kotlin-stdlib"}, m218k = 2, m219mv = {2, 4, 0}, m221xi = 48)
/* loaded from: classes2.dex */
public final class UArraySortingKt {
    /* renamed from: partition-4UcCI2c, reason: not valid java name */
    private static final int m8288partition4UcCI2c(byte[] bArr, int i, int i2) {
        int i3;
        byte m7905getw2LRezQ = UByteArray.m7905getw2LRezQ(bArr, (i + i2) / 2);
        while (i <= i2) {
            while (true) {
                int m7905getw2LRezQ2 = UByteArray.m7905getw2LRezQ(bArr, i) & UByte.MAX_VALUE;
                i3 = m7905getw2LRezQ & UByte.MAX_VALUE;
                if (Intrinsics.compare(m7905getw2LRezQ2, i3) >= 0) {
                    break;
                }
                i++;
            }
            while (Intrinsics.compare(UByteArray.m7905getw2LRezQ(bArr, i2) & UByte.MAX_VALUE, i3) > 0) {
                i2--;
            }
            if (i <= i2) {
                byte m7905getw2LRezQ3 = UByteArray.m7905getw2LRezQ(bArr, i);
                UByteArray.m7910setVurrAj0(bArr, i, UByteArray.m7905getw2LRezQ(bArr, i2));
                UByteArray.m7910setVurrAj0(bArr, i2, m7905getw2LRezQ3);
                i++;
                i2--;
            }
        }
        return i;
    }

    /* renamed from: quickSort-4UcCI2c, reason: not valid java name */
    private static final void m8292quickSort4UcCI2c(byte[] bArr, int i, int i2) {
        int m8288partition4UcCI2c = m8288partition4UcCI2c(bArr, i, i2);
        int i3 = m8288partition4UcCI2c - 1;
        if (i < i3) {
            m8292quickSort4UcCI2c(bArr, i, i3);
        }
        if (m8288partition4UcCI2c < i2) {
            m8292quickSort4UcCI2c(bArr, m8288partition4UcCI2c, i2);
        }
    }

    /* renamed from: partition-Aa5vz7o, reason: not valid java name */
    private static final int m8289partitionAa5vz7o(short[] sArr, int i, int i2) {
        int i3;
        short m8168getMh2AYeg = UShortArray.m8168getMh2AYeg(sArr, (i + i2) / 2);
        while (i <= i2) {
            while (true) {
                int m8168getMh2AYeg2 = UShortArray.m8168getMh2AYeg(sArr, i) & UShort.MAX_VALUE;
                i3 = m8168getMh2AYeg & UShort.MAX_VALUE;
                if (Intrinsics.compare(m8168getMh2AYeg2, i3) >= 0) {
                    break;
                }
                i++;
            }
            while (Intrinsics.compare(UShortArray.m8168getMh2AYeg(sArr, i2) & UShort.MAX_VALUE, i3) > 0) {
                i2--;
            }
            if (i <= i2) {
                short m8168getMh2AYeg3 = UShortArray.m8168getMh2AYeg(sArr, i);
                UShortArray.m8173set01HTLdE(sArr, i, UShortArray.m8168getMh2AYeg(sArr, i2));
                UShortArray.m8173set01HTLdE(sArr, i2, m8168getMh2AYeg3);
                i++;
                i2--;
            }
        }
        return i;
    }

    /* renamed from: quickSort-Aa5vz7o, reason: not valid java name */
    private static final void m8293quickSortAa5vz7o(short[] sArr, int i, int i2) {
        int m8289partitionAa5vz7o = m8289partitionAa5vz7o(sArr, i, i2);
        int i3 = m8289partitionAa5vz7o - 1;
        if (i < i3) {
            m8293quickSortAa5vz7o(sArr, i, i3);
        }
        if (m8289partitionAa5vz7o < i2) {
            m8293quickSortAa5vz7o(sArr, m8289partitionAa5vz7o, i2);
        }
    }

    /* renamed from: partition-oBK06Vg, reason: not valid java name */
    private static final int m8290partitionoBK06Vg(int[] iArr, int i, int i2) {
        int m7984getpVg5ArA = UIntArray.m7984getpVg5ArA(iArr, (i + i2) / 2);
        while (i <= i2) {
            while (Integer.compareUnsigned(UIntArray.m7984getpVg5ArA(iArr, i), m7984getpVg5ArA) < 0) {
                i++;
            }
            while (Integer.compareUnsigned(UIntArray.m7984getpVg5ArA(iArr, i2), m7984getpVg5ArA) > 0) {
                i2--;
            }
            if (i <= i2) {
                int m7984getpVg5ArA2 = UIntArray.m7984getpVg5ArA(iArr, i);
                UIntArray.m7989setVXSXFK8(iArr, i, UIntArray.m7984getpVg5ArA(iArr, i2));
                UIntArray.m7989setVXSXFK8(iArr, i2, m7984getpVg5ArA2);
                i++;
                i2--;
            }
        }
        return i;
    }

    /* renamed from: quickSort-oBK06Vg, reason: not valid java name */
    private static final void m8294quickSortoBK06Vg(int[] iArr, int i, int i2) {
        int m8290partitionoBK06Vg = m8290partitionoBK06Vg(iArr, i, i2);
        int i3 = m8290partitionoBK06Vg - 1;
        if (i < i3) {
            m8294quickSortoBK06Vg(iArr, i, i3);
        }
        if (m8290partitionoBK06Vg < i2) {
            m8294quickSortoBK06Vg(iArr, m8290partitionoBK06Vg, i2);
        }
    }

    /* renamed from: partition--nroSd4, reason: not valid java name */
    private static final int m8287partitionnroSd4(long[] jArr, int i, int i2) {
        long m8063getsVKNKU = ULongArray.m8063getsVKNKU(jArr, (i + i2) / 2);
        while (i <= i2) {
            while (Long.compareUnsigned(ULongArray.m8063getsVKNKU(jArr, i), m8063getsVKNKU) < 0) {
                i++;
            }
            while (Long.compareUnsigned(ULongArray.m8063getsVKNKU(jArr, i2), m8063getsVKNKU) > 0) {
                i2--;
            }
            if (i <= i2) {
                long m8063getsVKNKU2 = ULongArray.m8063getsVKNKU(jArr, i);
                ULongArray.m8068setk8EXiF4(jArr, i, ULongArray.m8063getsVKNKU(jArr, i2));
                ULongArray.m8068setk8EXiF4(jArr, i2, m8063getsVKNKU2);
                i++;
                i2--;
            }
        }
        return i;
    }

    /* renamed from: quickSort--nroSd4, reason: not valid java name */
    private static final void m8291quickSortnroSd4(long[] jArr, int i, int i2) {
        int m8287partitionnroSd4 = m8287partitionnroSd4(jArr, i, i2);
        int i3 = m8287partitionnroSd4 - 1;
        if (i < i3) {
            m8291quickSortnroSd4(jArr, i, i3);
        }
        if (m8287partitionnroSd4 < i2) {
            m8291quickSortnroSd4(jArr, m8287partitionnroSd4, i2);
        }
    }

    /* renamed from: sortArray-4UcCI2c, reason: not valid java name */
    public static final void m8296sortArray4UcCI2c(byte[] array, int i, int i2) {
        Intrinsics.checkNotNullParameter(array, "array");
        m8292quickSort4UcCI2c(array, i, i2 - 1);
    }

    /* renamed from: sortArray-Aa5vz7o, reason: not valid java name */
    public static final void m8297sortArrayAa5vz7o(short[] array, int i, int i2) {
        Intrinsics.checkNotNullParameter(array, "array");
        m8293quickSortAa5vz7o(array, i, i2 - 1);
    }

    /* renamed from: sortArray-oBK06Vg, reason: not valid java name */
    public static final void m8298sortArrayoBK06Vg(int[] array, int i, int i2) {
        Intrinsics.checkNotNullParameter(array, "array");
        m8294quickSortoBK06Vg(array, i, i2 - 1);
    }

    /* renamed from: sortArray--nroSd4, reason: not valid java name */
    public static final void m8295sortArraynroSd4(long[] array, int i, int i2) {
        Intrinsics.checkNotNullParameter(array, "array");
        m8291quickSortnroSd4(array, i, i2 - 1);
    }
}
