package androidx.compose.foundation.gestures;

import kotlin.Metadata;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.ContinuationImpl;
import kotlin.coroutines.jvm.internal.DebugMetadata;

/* compiled from: Transformable.kt */
@Metadata(m218k = 3, m219mv = {1, 9, 0}, m221xi = 48)
@DebugMetadata(m227c = "androidx.compose.foundation.gestures.TransformableKt", m228f = "Transformable.kt", m229i = {0, 0}, m230l = {299}, m231m = "awaitFirstCtrlMouseScroll", m232n = {"$this$awaitFirstCtrlMouseScroll", "scrollConfig"}, m234s = {"L$0", "L$1"})
/* loaded from: classes.dex */
final class TransformableKt$awaitFirstCtrlMouseScroll$1 extends ContinuationImpl {
    Object L$0;
    Object L$1;
    int label;
    /* synthetic */ Object result;

    TransformableKt$awaitFirstCtrlMouseScroll$1(Continuation<? super TransformableKt$awaitFirstCtrlMouseScroll$1> continuation) {
        super(continuation);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object awaitFirstCtrlMouseScroll;
        this.result = obj;
        this.label |= Integer.MIN_VALUE;
        awaitFirstCtrlMouseScroll = TransformableKt.awaitFirstCtrlMouseScroll(null, null, this);
        return awaitFirstCtrlMouseScroll;
    }
}
