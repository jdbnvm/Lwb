package androidx.compose.foundation.gestures;

import com.reandroid.arsc.value.ResConfigBase;
import kotlin.Metadata;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.ContinuationImpl;
import kotlin.coroutines.jvm.internal.DebugMetadata;

/* compiled from: DragGestureDetector.kt */
@Metadata(m218k = 3, m219mv = {1, 9, 0}, m221xi = 176)
@DebugMetadata(m227c = "androidx.compose.foundation.gestures.DragGestureDetectorKt", m228f = "DragGestureDetector.kt", m229i = {0, 0, 0, 0, 0, 0}, m230l = {1048}, m231m = "drag-VnAYq1g", m232n = {"$this$drag_u2dVnAYq1g", "onDrag", ResConfigBase.NAME_orientation, "motionConsumed", "$this$awaitDragOrUp_u2djO51t88$iv", "pointer$iv"}, m234s = {"L$0", "L$1", "L$2", "L$3", "L$4", "L$5"})
/* loaded from: classes.dex */
final class DragGestureDetectorKt$drag$2 extends ContinuationImpl {
    Object L$0;
    Object L$1;
    Object L$2;
    Object L$3;
    Object L$4;
    Object L$5;
    int label;
    /* synthetic */ Object result;

    DragGestureDetectorKt$drag$2(Continuation<? super DragGestureDetectorKt$drag$2> continuation) {
        super(continuation);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        this.result = obj;
        this.label |= Integer.MIN_VALUE;
        return DragGestureDetectorKt.m803dragVnAYq1g(null, 0L, null, null, null, this);
    }
}
