package androidx.compose.material3;

import kotlin.Metadata;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.ContinuationImpl;
import kotlin.coroutines.jvm.internal.DebugMetadata;

/* compiled from: SearchBar.kt */
@Metadata(m218k = 3, m219mv = {2, 0, 0}, m221xi = 48)
@DebugMetadata(m227c = "androidx.compose.material3.EnterAlwaysSearchBarScrollBehavior", m228f = "SearchBar.kt", m229i = {0, 0, 1}, m230l = {972, 986}, m231m = "settleSearchBar-OhffZ5M", m232n = {"remainingVelocity", "scrollFraction", "remainingVelocity"}, m234s = {"L$0", "F$0", "L$0"})
/* loaded from: classes.dex */
final class EnterAlwaysSearchBarScrollBehavior$settleSearchBar$1 extends ContinuationImpl {
    float F$0;
    Object L$0;
    int label;
    /* synthetic */ Object result;
    final /* synthetic */ EnterAlwaysSearchBarScrollBehavior this$0;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    EnterAlwaysSearchBarScrollBehavior$settleSearchBar$1(EnterAlwaysSearchBarScrollBehavior enterAlwaysSearchBarScrollBehavior, Continuation<? super EnterAlwaysSearchBarScrollBehavior$settleSearchBar$1> continuation) {
        super(continuation);
        this.this$0 = enterAlwaysSearchBarScrollBehavior;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object m2263settleSearchBarOhffZ5M;
        this.result = obj;
        this.label |= Integer.MIN_VALUE;
        m2263settleSearchBarOhffZ5M = this.this$0.m2263settleSearchBarOhffZ5M(0.0f, this);
        return m2263settleSearchBarOhffZ5M;
    }
}
