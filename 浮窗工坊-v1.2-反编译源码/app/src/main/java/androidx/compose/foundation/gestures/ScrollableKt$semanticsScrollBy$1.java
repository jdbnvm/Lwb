package androidx.compose.foundation.gestures;

import kotlin.Metadata;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.ContinuationImpl;
import kotlin.coroutines.jvm.internal.DebugMetadata;

/* compiled from: Scrollable.kt */
@Metadata(m218k = 3, m219mv = {1, 9, 0}, m221xi = 48)
@DebugMetadata(m227c = "androidx.compose.foundation.gestures.ScrollableKt", m228f = "Scrollable.kt", m229i = {0, 0}, m230l = {1023}, m231m = "semanticsScrollBy-d-4ec7I", m232n = {"$this$semanticsScrollBy_u2dd_u2d4ec7I", "previousValue"}, m234s = {"L$0", "L$1"})
/* loaded from: classes.dex */
final class ScrollableKt$semanticsScrollBy$1 extends ContinuationImpl {
    Object L$0;
    Object L$1;
    int label;
    /* synthetic */ Object result;

    ScrollableKt$semanticsScrollBy$1(Continuation<? super ScrollableKt$semanticsScrollBy$1> continuation) {
        super(continuation);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object m868semanticsScrollByd4ec7I;
        this.result = obj;
        this.label |= Integer.MIN_VALUE;
        m868semanticsScrollByd4ec7I = ScrollableKt.m868semanticsScrollByd4ec7I(null, 0L, this);
        return m868semanticsScrollByd4ec7I;
    }
}
