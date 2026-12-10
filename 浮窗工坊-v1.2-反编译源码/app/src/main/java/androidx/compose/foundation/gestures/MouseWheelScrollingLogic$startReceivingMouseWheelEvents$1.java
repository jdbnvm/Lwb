package androidx.compose.foundation.gestures;

import androidx.compose.foundation.gestures.MouseWheelScrollingLogic;
import androidx.compose.p000ui.unit.Density;
import kotlin.Metadata;
import kotlin.ResultKt;
import kotlin.Unit;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.jvm.functions.Function2;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.JobKt;
import kotlinx.coroutines.channels.Channel;

/* compiled from: MouseWheelScrollable.kt */
@Metadata(m216d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\u008a@"}, m217d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, m218k = 3, m219mv = {1, 9, 0}, m221xi = 48)
@DebugMetadata(m227c = "androidx.compose.foundation.gestures.MouseWheelScrollingLogic$startReceivingMouseWheelEvents$1", m228f = "MouseWheelScrollable.kt", m229i = {0, 1}, m230l = {107, 110}, m231m = "invokeSuspend", m232n = {"$this$launch", "$this$launch"}, m234s = {"L$0", "L$0"})
/* loaded from: classes.dex */
final class MouseWheelScrollingLogic$startReceivingMouseWheelEvents$1 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
    private /* synthetic */ Object L$0;
    int label;
    final /* synthetic */ MouseWheelScrollingLogic this$0;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    MouseWheelScrollingLogic$startReceivingMouseWheelEvents$1(MouseWheelScrollingLogic mouseWheelScrollingLogic, Continuation<? super MouseWheelScrollingLogic$startReceivingMouseWheelEvents$1> continuation) {
        super(2, continuation);
        this.this$0 = mouseWheelScrollingLogic;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
        MouseWheelScrollingLogic$startReceivingMouseWheelEvents$1 mouseWheelScrollingLogic$startReceivingMouseWheelEvents$1 = new MouseWheelScrollingLogic$startReceivingMouseWheelEvents$1(this.this$0, continuation);
        mouseWheelScrollingLogic$startReceivingMouseWheelEvents$1.L$0 = obj;
        return mouseWheelScrollingLogic$startReceivingMouseWheelEvents$1;
    }

    @Override // kotlin.jvm.functions.Function2
    public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
        return ((MouseWheelScrollingLogic$startReceivingMouseWheelEvents$1) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
    }

    /* JADX WARN: Code restructure failed: missing block: B:15:0x007e, code lost:
    
        if (r13 != r0) goto L23;
     */
    /* JADX WARN: Removed duplicated region for block: B:11:0x0038 A[Catch: all -> 0x008b, TryCatch #0 {all -> 0x008b, blocks: (B:7:0x0013, B:9:0x002e, B:11:0x0038, B:14:0x004e, B:24:0x0023), top: B:2:0x0009 }] */
    /* JADX WARN: Removed duplicated region for block: B:18:0x0083  */
    /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:15:0x007e -> B:8:0x0081). Please report as a decompilation issue!!! */
    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public final Object invokeSuspend(Object obj) {
        CoroutineScope coroutineScope;
        CoroutineScope coroutineScope2;
        Density density;
        float f;
        Density density2;
        float f2;
        ScrollingLogic scrollingLogic;
        Object dispatchMouseWheelScroll;
        Channel channel;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i = this.label;
        try {
            if (i == 0) {
                ResultKt.throwOnFailure(obj);
                coroutineScope = (CoroutineScope) this.L$0;
                if (!JobKt.isActive(coroutineScope.getCoroutineContext())) {
                }
            } else {
                if (i != 1) {
                    if (i != 2) {
                        throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                    }
                    coroutineScope2 = (CoroutineScope) this.L$0;
                    ResultKt.throwOnFailure(obj);
                    coroutineScope = coroutineScope2;
                    if (!JobKt.isActive(coroutineScope.getCoroutineContext())) {
                        channel = this.this$0.channel;
                        this.L$0 = coroutineScope;
                        this.label = 1;
                        Object receive = channel.receive(this);
                        if (receive != coroutine_suspended) {
                            coroutineScope2 = coroutineScope;
                            obj = receive;
                            MouseWheelScrollingLogic.MouseWheelScrollDelta mouseWheelScrollDelta = (MouseWheelScrollingLogic.MouseWheelScrollDelta) obj;
                            density = this.this$0.density;
                            f = MouseWheelScrollableKt.AnimationThreshold;
                            float mo749toPx0680j_4 = density.mo749toPx0680j_4(f);
                            density2 = this.this$0.density;
                            f2 = MouseWheelScrollableKt.AnimationSpeed;
                            float mo749toPx0680j_42 = density2.mo749toPx0680j_4(f2);
                            MouseWheelScrollingLogic mouseWheelScrollingLogic = this.this$0;
                            scrollingLogic = mouseWheelScrollingLogic.scrollingLogic;
                            this.L$0 = coroutineScope2;
                            this.label = 2;
                            dispatchMouseWheelScroll = mouseWheelScrollingLogic.dispatchMouseWheelScroll(scrollingLogic, mouseWheelScrollDelta, mo749toPx0680j_4, mo749toPx0680j_42, this);
                        }
                        return coroutine_suspended;
                    }
                    this.this$0.receivingMouseWheelEventsJob = null;
                    return Unit.INSTANCE;
                }
                coroutineScope2 = (CoroutineScope) this.L$0;
                ResultKt.throwOnFailure(obj);
                MouseWheelScrollingLogic.MouseWheelScrollDelta mouseWheelScrollDelta2 = (MouseWheelScrollingLogic.MouseWheelScrollDelta) obj;
                density = this.this$0.density;
                f = MouseWheelScrollableKt.AnimationThreshold;
                float mo749toPx0680j_43 = density.mo749toPx0680j_4(f);
                density2 = this.this$0.density;
                f2 = MouseWheelScrollableKt.AnimationSpeed;
                float mo749toPx0680j_422 = density2.mo749toPx0680j_4(f2);
                MouseWheelScrollingLogic mouseWheelScrollingLogic2 = this.this$0;
                scrollingLogic = mouseWheelScrollingLogic2.scrollingLogic;
                this.L$0 = coroutineScope2;
                this.label = 2;
                dispatchMouseWheelScroll = mouseWheelScrollingLogic2.dispatchMouseWheelScroll(scrollingLogic, mouseWheelScrollDelta2, mo749toPx0680j_43, mo749toPx0680j_422, this);
            }
        } catch (Throwable th) {
            this.this$0.receivingMouseWheelEventsJob = null;
            throw th;
        }
    }
}
