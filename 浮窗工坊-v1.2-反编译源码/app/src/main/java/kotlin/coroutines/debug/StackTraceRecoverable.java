package kotlin.coroutines.debug;

import com.reandroid.dex.sections.Marker;
import java.lang.Throwable;
import kotlin.Metadata;
import kotlin.coroutines.debug.StackTraceRecoverable;

/* compiled from: StackTraceRecoverable.kt */
@Metadata(m216d1 = {"\u0000\u001e\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0003\n\u0002\u0010\u0000\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\bg\u0018\u0000*\u0012\b\u0000\u0010\u0001*\u00020\u0002*\b\u0012\u0004\u0012\u0002H\u00010\u00002\u00020\u0003J\u0011\u0010\u0004\u001a\u0004\u0018\u00018\u0000H¦\u0080\u0004¢\u0006\u0002\u0010\u0005Ê\u0001\f\b\u0007\u0012\b\b\b\u0012\u0004\b\b(\tÊ\u0001\u0002\b\n¨\u0006\u0006"}, m217d2 = {"Lkotlin/coroutines/debug/StackTraceRecoverable;", "T", "", "", "copyForStackTraceRecovery", "()Ljava/lang/Throwable;", "kotlin-stdlib", "Lkotlin/SinceKotlin;", Marker.VERSION, "2.4", "Lkotlin/coroutines/ExperimentalStdlibCoroutineSupportApi;"}, m218k = 1, m219mv = {2, 4, 0}, m221xi = 48)
/* loaded from: classes2.dex */
public interface StackTraceRecoverable<T extends Throwable & StackTraceRecoverable<T>> {
    T copyForStackTraceRecovery();
}
