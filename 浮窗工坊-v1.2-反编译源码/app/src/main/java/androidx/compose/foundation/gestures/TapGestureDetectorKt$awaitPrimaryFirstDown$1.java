package androidx.compose.foundation.gestures;

import kotlin.Metadata;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.ContinuationImpl;
import kotlin.coroutines.jvm.internal.DebugMetadata;

/* compiled from: TapGestureDetector.kt */
@Metadata(m218k = 3, m219mv = {1, 9, 0}, m221xi = 48)
@DebugMetadata(m227c = "androidx.compose.foundation.gestures.TapGestureDetectorKt", m228f = "TapGestureDetector.kt", m229i = {0, 0, 0}, m230l = {304}, m231m = "awaitPrimaryFirstDown", m232n = {"$this$awaitPrimaryFirstDown", "pass", "requireUnconsumed"}, m234s = {"L$0", "L$1", "Z$0"})
/* loaded from: classes.dex */
final class TapGestureDetectorKt$awaitPrimaryFirstDown$1 extends ContinuationImpl {
    Object L$0;
    Object L$1;
    boolean Z$0;
    int label;
    /* synthetic */ Object result;

    TapGestureDetectorKt$awaitPrimaryFirstDown$1(Continuation<? super TapGestureDetectorKt$awaitPrimaryFirstDown$1> continuation) {
        super(continuation);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        this.result = obj;
        this.label |= Integer.MIN_VALUE;
        return TapGestureDetectorKt.awaitPrimaryFirstDown(null, false, null, this);
    }
}
