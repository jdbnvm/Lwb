package kotlin;

import com.reandroid.arsc.value.ResTableEntry;

/* compiled from: Lazy.kt */
@Metadata(m216d1 = {"\u0000\u0014\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0000\n\u0002\b\u0004\n\u0002\u0010\u000b\n\u0000\bf\u0018\u0000*\u0006\b\u0000\u0010\u0001 \u00012\u00020\u0002J\n\u0010\u0006\u001a\u00020\u0007H¦\u0080\u0004R\u0013\u0010\u0003\u001a\u00028\u0000X¦\u0084\b¢\u0006\u0006\u001a\u0004\b\u0004\u0010\u0005¨\u0006\b"}, m217d2 = {"Lkotlin/Lazy;", "T", "", ResTableEntry.NAME_value, "getValue", "()Ljava/lang/Object;", "isInitialized", "", "kotlin-stdlib"}, m218k = 1, m219mv = {2, 4, 0}, m221xi = 48)
/* loaded from: classes2.dex */
public interface Lazy<T> {
    T getValue();

    boolean isInitialized();
}
