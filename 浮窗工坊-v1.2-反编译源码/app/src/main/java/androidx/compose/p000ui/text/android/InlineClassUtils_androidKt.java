package androidx.compose.p000ui.text.android;

import com.reandroid.arsc.value.ResTableEntry;
import kotlin.Metadata;

/* compiled from: InlineClassUtils.android.kt */
@Metadata(m216d1 = {"\u0000\u0010\n\u0000\n\u0002\u0010\t\n\u0000\n\u0002\u0010\b\n\u0002\b\u0005\u001a\u0019\u0010\u0000\u001a\u00020\u00012\u0006\u0010\u0002\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u0003H\u0080\b\u001a\u0011\u0010\u0005\u001a\u00020\u00032\u0006\u0010\u0006\u001a\u00020\u0001H\u0080\b\u001a\u0011\u0010\u0007\u001a\u00020\u00032\u0006\u0010\u0006\u001a\u00020\u0001H\u0080\b¨\u0006\b"}, m217d2 = {"packInts", "", "val1", "", "val2", "unpackInt1", ResTableEntry.NAME_value, "unpackInt2", "ui-text_release"}, m218k = 2, m219mv = {1, 9, 0}, m221xi = 48)
/* loaded from: classes.dex */
public final class InlineClassUtils_androidKt {
    public static final long packInts(int i, int i2) {
        return (i << 32) | (i2 & 4294967295L);
    }

    public static final int unpackInt1(long j) {
        return (int) (j >> 32);
    }

    public static final int unpackInt2(long j) {
        return (int) (j & 4294967295L);
    }
}
