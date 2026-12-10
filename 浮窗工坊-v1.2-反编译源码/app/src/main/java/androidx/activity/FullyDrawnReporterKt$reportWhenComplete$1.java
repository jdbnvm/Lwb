package androidx.activity;

import kotlin.Metadata;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.ContinuationImpl;
import kotlin.coroutines.jvm.internal.DebugMetadata;

/* compiled from: FullyDrawnReporter.kt */
@Metadata(m218k = 3, m219mv = {1, 8, 0}, m221xi = 176)
@DebugMetadata(m227c = "androidx.activity.FullyDrawnReporterKt", m228f = "FullyDrawnReporter.kt", m229i = {0}, m230l = {185}, m231m = "reportWhenComplete", m232n = {"$this$reportWhenComplete"}, m234s = {"L$0"})
/* loaded from: classes.dex */
final class FullyDrawnReporterKt$reportWhenComplete$1 extends ContinuationImpl {
    Object L$0;
    int label;
    /* synthetic */ Object result;

    FullyDrawnReporterKt$reportWhenComplete$1(Continuation<? super FullyDrawnReporterKt$reportWhenComplete$1> continuation) {
        super(continuation);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        this.result = obj;
        this.label |= Integer.MIN_VALUE;
        return FullyDrawnReporterKt.reportWhenComplete(null, null, this);
    }
}
