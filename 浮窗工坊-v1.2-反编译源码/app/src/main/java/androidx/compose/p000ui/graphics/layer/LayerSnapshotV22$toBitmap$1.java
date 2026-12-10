package androidx.compose.p000ui.graphics.layer;

import kotlin.Metadata;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.ContinuationImpl;
import kotlin.coroutines.jvm.internal.DebugMetadata;

/* compiled from: LayerSnapshot.android.kt */
@Metadata(m218k = 3, m219mv = {1, 9, 0}, m221xi = 48)
@DebugMetadata(m227c = "androidx.compose.ui.graphics.layer.LayerSnapshotV22", m228f = "LayerSnapshot.android.kt", m229i = {0, 0, 0, 0}, m230l = {225}, m231m = "toBitmap", m232n = {"graphicsLayer", "looper", "reader", "$completion$iv"}, m234s = {"L$0", "L$1", "L$3", "L$4"})
/* loaded from: classes.dex */
final class LayerSnapshotV22$toBitmap$1 extends ContinuationImpl {
    Object L$0;
    Object L$1;
    Object L$2;
    Object L$3;
    Object L$4;
    int label;
    /* synthetic */ Object result;
    final /* synthetic */ LayerSnapshotV22 this$0;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    LayerSnapshotV22$toBitmap$1(LayerSnapshotV22 layerSnapshotV22, Continuation<? super LayerSnapshotV22$toBitmap$1> continuation) {
        super(continuation);
        this.this$0 = layerSnapshotV22;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        this.result = obj;
        this.label |= Integer.MIN_VALUE;
        return this.this$0.toBitmap(null, this);
    }
}
