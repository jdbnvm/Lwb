package kotlin.collections;

import com.reandroid.arsc.value.ResTableEntry;
import kotlin.Metadata;
import kotlin.UByte;

/* compiled from: UByteValueSet.kt */
@Metadata(m216d1 = {"\u0000 \n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0003\n\u0002\u0010\u0016\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0003\b\u0000\u0018\u00002\u00020\u0001B\t\bF¢\u0006\u0004\b\u0002\u0010\u0003J\u0019\u0010\u0006\u001a\u00020\u00072\u0006\u0010\b\u001a\u00020\tH\u0086\u0080\u0004¢\u0006\u0004\b\n\u0010\u000bR\u000f\u0010\u0004\u001a\u00020\u0005X\u0082\u0084\b¢\u0006\u0002\n\u0000¨\u0006\f"}, m217d2 = {"Lkotlin/collections/UByteValueSet;", "", "<init>", "()V", "words", "", "add", "", ResTableEntry.NAME_value, "Lkotlin/UByte;", "add-7apg3OU", "(B)Z", "kotlin-stdlib"}, m218k = 1, m219mv = {2, 4, 0}, m221xi = 48)
/* loaded from: classes2.dex */
public final class UByteValueSet {
    private final long[] words = new long[4];

    /* renamed from: add-7apg3OU, reason: not valid java name */
    public final boolean m8299add7apg3OU(byte value) {
        long j = 1 << (value & 63);
        int i = (value & UByte.MAX_VALUE) >> 6;
        long[] jArr = this.words;
        long j2 = jArr[i];
        if ((j2 & j) != 0) {
            return false;
        }
        jArr[i] = j2 | j;
        return true;
    }
}
