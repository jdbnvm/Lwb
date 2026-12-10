package androidx.compose.material3.pulltorefresh;

import kotlin.Metadata;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.ContinuationImpl;
import kotlin.coroutines.jvm.internal.DebugMetadata;

/* compiled from: PullToRefresh.kt */
@Metadata(m218k = 3, m219mv = {2, 0, 0}, m221xi = 48)
@DebugMetadata(m227c = "androidx.compose.material3.pulltorefresh.PullToRefreshModifierNode", m228f = "PullToRefresh.kt", m229i = {}, m230l = {371}, m231m = "animateToThreshold", m232n = {}, m234s = {})
/* loaded from: classes.dex */
final class PullToRefreshModifierNode$animateToThreshold$1 extends ContinuationImpl {
    int label;
    /* synthetic */ Object result;
    final /* synthetic */ PullToRefreshModifierNode this$0;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    PullToRefreshModifierNode$animateToThreshold$1(PullToRefreshModifierNode pullToRefreshModifierNode, Continuation<? super PullToRefreshModifierNode$animateToThreshold$1> continuation) {
        super(continuation);
        this.this$0 = pullToRefreshModifierNode;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object animateToThreshold;
        this.result = obj;
        this.label |= Integer.MIN_VALUE;
        animateToThreshold = this.this$0.animateToThreshold(this);
        return animateToThreshold;
    }
}
