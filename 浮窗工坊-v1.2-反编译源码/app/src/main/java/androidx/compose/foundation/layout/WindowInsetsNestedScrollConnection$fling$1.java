package androidx.compose.foundation.layout;

import kotlin.Metadata;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.ContinuationImpl;
import kotlin.coroutines.jvm.internal.DebugMetadata;

/* compiled from: WindowInsetsConnection.android.kt */
@Metadata(m218k = 3, m219mv = {1, 9, 0}, m221xi = 48)
@DebugMetadata(m227c = "androidx.compose.foundation.layout.WindowInsetsNestedScrollConnection", m228f = "WindowInsetsConnection.android.kt", m229i = {0, 0, 0, 1, 1, 1, 2, 2}, m230l = {301, 327, 352}, m231m = "fling-huYlsQE", m232n = {"this", "available", "flingAmount", "this", "endVelocity", "available", "this", "available"}, m234s = {"L$0", "J$0", "F$0", "L$0", "L$1", "J$0", "L$0", "J$0"})
/* loaded from: classes.dex */
final class WindowInsetsNestedScrollConnection$fling$1 extends ContinuationImpl {
    float F$0;
    long J$0;
    Object L$0;
    Object L$1;
    int label;
    /* synthetic */ Object result;
    final /* synthetic */ WindowInsetsNestedScrollConnection this$0;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    WindowInsetsNestedScrollConnection$fling$1(WindowInsetsNestedScrollConnection windowInsetsNestedScrollConnection, Continuation<? super WindowInsetsNestedScrollConnection$fling$1> continuation) {
        super(continuation);
        this.this$0 = windowInsetsNestedScrollConnection;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object m1173flinghuYlsQE;
        this.result = obj;
        this.label |= Integer.MIN_VALUE;
        m1173flinghuYlsQE = this.this$0.m1173flinghuYlsQE(0L, 0.0f, false, this);
        return m1173flinghuYlsQE;
    }
}
