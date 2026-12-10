package androidx.compose.foundation.gestures;

import kotlin.Metadata;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.ContinuationImpl;
import kotlin.coroutines.jvm.internal.DebugMetadata;

/* compiled from: DragGestureDetector.kt */
@Metadata(m218k = 3, m219mv = {1, 9, 0}, m221xi = 48)
@DebugMetadata(m227c = "androidx.compose.foundation.gestures.DragGestureDetectorKt", m228f = "DragGestureDetector.kt", m229i = {0, 0, 0, 0, 0, 0}, m230l = {851}, m231m = "awaitAllPointersUpWithSlopDetection", m232n = {"$this$awaitAllPointersUpWithSlopDetection", "pass", "pointer", "touchSlopDetector", "pointerSlopReached", "touchSlop"}, m234s = {"L$0", "L$1", "L$2", "L$3", "I$0", "F$0"})
/* loaded from: classes.dex */
final class DragGestureDetectorKt$awaitAllPointersUpWithSlopDetection$1 extends ContinuationImpl {
    float F$0;
    int I$0;
    Object L$0;
    Object L$1;
    Object L$2;
    Object L$3;
    int label;
    /* synthetic */ Object result;

    DragGestureDetectorKt$awaitAllPointersUpWithSlopDetection$1(Continuation<? super DragGestureDetectorKt$awaitAllPointersUpWithSlopDetection$1> continuation) {
        super(continuation);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        this.result = obj;
        this.label |= Integer.MIN_VALUE;
        return DragGestureDetectorKt.awaitAllPointersUpWithSlopDetection(null, null, null, this);
    }
}
