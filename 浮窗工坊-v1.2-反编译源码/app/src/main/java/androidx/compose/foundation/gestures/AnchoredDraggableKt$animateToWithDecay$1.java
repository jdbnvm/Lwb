package androidx.compose.foundation.gestures;

import kotlin.Metadata;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.ContinuationImpl;
import kotlin.coroutines.jvm.internal.DebugMetadata;

/* compiled from: AnchoredDraggable.kt */
@Metadata(m218k = 3, m219mv = {1, 9, 0}, m221xi = 48)
@DebugMetadata(m227c = "androidx.compose.foundation.gestures.AnchoredDraggableKt", m228f = "AnchoredDraggable.kt", m229i = {0, 0}, m230l = {1380}, m231m = "animateToWithDecay", m232n = {"remainingVelocity", "velocity"}, m234s = {"L$0", "F$0"})
/* loaded from: classes.dex */
final class AnchoredDraggableKt$animateToWithDecay$1<T> extends ContinuationImpl {
    float F$0;
    Object L$0;
    int label;
    /* synthetic */ Object result;

    AnchoredDraggableKt$animateToWithDecay$1(Continuation<? super AnchoredDraggableKt$animateToWithDecay$1> continuation) {
        super(continuation);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        this.result = obj;
        this.label |= Integer.MIN_VALUE;
        return AnchoredDraggableKt.animateToWithDecay(null, null, 0.0f, null, null, this);
    }
}
