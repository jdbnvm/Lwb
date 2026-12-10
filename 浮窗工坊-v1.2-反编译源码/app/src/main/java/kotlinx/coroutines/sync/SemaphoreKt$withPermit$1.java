package kotlinx.coroutines.sync;

import kotlin.Metadata;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.ContinuationImpl;
import kotlin.coroutines.jvm.internal.DebugMetadata;

/* compiled from: Semaphore.kt */
@Metadata(m218k = 3, m219mv = {1, 9, 0}, m221xi = 176)
@DebugMetadata(m227c = "kotlinx.coroutines.sync.SemaphoreKt", m228f = "Semaphore.kt", m229i = {0, 0}, m230l = {81}, m231m = "withPermit", m232n = {"$this$withPermit", "action"}, m234s = {"L$0", "L$1"})
/* loaded from: classes2.dex */
final class SemaphoreKt$withPermit$1<T> extends ContinuationImpl {
    Object L$0;
    Object L$1;
    int label;
    /* synthetic */ Object result;

    SemaphoreKt$withPermit$1(Continuation<? super SemaphoreKt$withPermit$1> continuation) {
        super(continuation);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        this.result = obj;
        this.label |= Integer.MIN_VALUE;
        return SemaphoreKt.withPermit(null, null, this);
    }
}
