package kotlinx.coroutines.flow;

import kotlin.Metadata;
import kotlin.ResultKt;
import kotlin.Unit;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.Boxing;
import kotlin.coroutines.jvm.internal.ContinuationImpl;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.jvm.functions.Function4;

/* JADX INFO: Add missing generic type declarations: [T] */
/* compiled from: SafeCollector.common.kt */
@Metadata(m216d1 = {"\u0000\u0019\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002*\u0001\u0000\b\n\u0018\u00002\b\u0012\u0004\u0012\u00028\u00000\u0001J\u001c\u0010\u0002\u001a\u00020\u00032\f\u0010\u0004\u001a\b\u0012\u0004\u0012\u00028\u00000\u0005H\u0096@¢\u0006\u0002\u0010\u0006¨\u0006\u0007¸\u0006\u0000"}, m217d2 = {"kotlinx/coroutines/flow/internal/SafeCollector_commonKt$unsafeFlow$1", "Lkotlinx/coroutines/flow/Flow;", "collect", "", "collector", "Lkotlinx/coroutines/flow/FlowCollector;", "(Lkotlinx/coroutines/flow/FlowCollector;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "kotlinx-coroutines-core"}, m218k = 1, m219mv = {1, 9, 0}, m221xi = 48)
/* loaded from: classes2.dex */
public final class FlowKt__ErrorsKt$retryWhen$$inlined$unsafeFlow$1<T> implements Flow<T> {
    final /* synthetic */ Function4 $predicate$inlined;
    final /* synthetic */ Flow $this_retryWhen$inlined;

    /* compiled from: SafeCollector.common.kt */
    @Metadata(m218k = 3, m219mv = {1, 9, 0}, m221xi = 48)
    @DebugMetadata(m227c = "kotlinx.coroutines.flow.FlowKt__ErrorsKt$retryWhen$$inlined$unsafeFlow$1", m228f = "Errors.kt", m229i = {0, 0, 0, 0, 1, 1, 1, 1}, m230l = {116, 118}, m231m = "collect", m232n = {"this", "$this$retryWhen_u24lambda_u242", "attempt", "shallRetry", "this", "$this$retryWhen_u24lambda_u242", "cause", "attempt"}, m234s = {"L$0", "L$1", "J$0", "I$0", "L$0", "L$1", "L$2", "J$0"})
    /* renamed from: kotlinx.coroutines.flow.FlowKt__ErrorsKt$retryWhen$$inlined$unsafeFlow$1$1 */
    public static final class C12131 extends ContinuationImpl {
        int I$0;
        long J$0;
        Object L$0;
        Object L$1;
        Object L$2;
        int label;
        /* synthetic */ Object result;

        public C12131(Continuation continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return FlowKt__ErrorsKt$retryWhen$$inlined$unsafeFlow$1.this.collect(null, this);
        }
    }

    /* JADX WARN: Removed duplicated region for block: B:13:0x00a2  */
    /* JADX WARN: Removed duplicated region for block: B:18:0x0078  */
    /* JADX WARN: Removed duplicated region for block: B:21:0x0080  */
    /* JADX WARN: Removed duplicated region for block: B:26:0x00ae  */
    /* JADX WARN: Removed duplicated region for block: B:28:0x00a7  */
    /* JADX WARN: Removed duplicated region for block: B:32:0x005a  */
    /* JADX WARN: Removed duplicated region for block: B:8:0x0025  */
    /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:20:0x007e -> B:14:0x00a8). Please report as a decompilation issue!!! */
    /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:23:0x0097 -> B:11:0x009a). Please report as a decompilation issue!!! */
    @Override // kotlinx.coroutines.flow.Flow
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public Object collect(FlowCollector<? super T> flowCollector, Continuation<? super Unit> continuation) {
        C12131 c12131;
        int i;
        long j;
        long j2;
        FlowKt__ErrorsKt$retryWhen$$inlined$unsafeFlow$1<T> flowKt__ErrorsKt$retryWhen$$inlined$unsafeFlow$1;
        FlowCollector<? super T> flowCollector2;
        int i2;
        Throwable th;
        if (continuation instanceof C12131) {
            c12131 = (C12131) continuation;
            if ((c12131.label & Integer.MIN_VALUE) != 0) {
                c12131.label -= Integer.MIN_VALUE;
                Object obj = c12131.result;
                Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
                i = c12131.label;
                if (i != 0) {
                    ResultKt.throwOnFailure(obj);
                    j = 0;
                    Flow flow = this.$this_retryWhen$inlined;
                    c12131.L$0 = this;
                    c12131.L$1 = flowCollector;
                    c12131.L$2 = null;
                    c12131.J$0 = j;
                    i2 = 0;
                    c12131.I$0 = 0;
                    c12131.label = 1;
                    obj = FlowKt.catchImpl(flow, flowCollector, c12131);
                    if (obj != coroutine_suspended) {
                    }
                    return coroutine_suspended;
                }
                if (i == 1) {
                    int i3 = c12131.I$0;
                    long j3 = c12131.J$0;
                    FlowCollector<? super T> flowCollector3 = (FlowCollector) c12131.L$1;
                    FlowKt__ErrorsKt$retryWhen$$inlined$unsafeFlow$1<T> flowKt__ErrorsKt$retryWhen$$inlined$unsafeFlow$12 = (FlowKt__ErrorsKt$retryWhen$$inlined$unsafeFlow$1) c12131.L$0;
                    ResultKt.throwOnFailure(obj);
                    i2 = i3;
                    flowCollector2 = flowCollector3;
                    flowKt__ErrorsKt$retryWhen$$inlined$unsafeFlow$1 = flowKt__ErrorsKt$retryWhen$$inlined$unsafeFlow$12;
                    j2 = j3;
                    th = (Throwable) obj;
                    if (th != null) {
                    }
                    long j4 = j2;
                    flowCollector = flowCollector2;
                    this = flowKt__ErrorsKt$retryWhen$$inlined$unsafeFlow$1;
                    j = j4;
                    if (i2 == 0) {
                    }
                    Flow flow2 = this.$this_retryWhen$inlined;
                    c12131.L$0 = this;
                    c12131.L$1 = flowCollector;
                    c12131.L$2 = null;
                    c12131.J$0 = j;
                    i2 = 0;
                    c12131.I$0 = 0;
                    c12131.label = 1;
                    obj = FlowKt.catchImpl(flow2, flowCollector, c12131);
                    if (obj != coroutine_suspended) {
                    }
                    return coroutine_suspended;
                }
                if (i != 2) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                j2 = c12131.J$0;
                Throwable th2 = (Throwable) c12131.L$2;
                flowCollector2 = (FlowCollector) c12131.L$1;
                flowKt__ErrorsKt$retryWhen$$inlined$unsafeFlow$1 = (FlowKt__ErrorsKt$retryWhen$$inlined$unsafeFlow$1) c12131.L$0;
                ResultKt.throwOnFailure(obj);
                if (!((Boolean) obj).booleanValue()) {
                    j2++;
                    i2 = 1;
                    long j42 = j2;
                    flowCollector = flowCollector2;
                    this = flowKt__ErrorsKt$retryWhen$$inlined$unsafeFlow$1;
                    j = j42;
                    if (i2 == 0) {
                        return Unit.INSTANCE;
                    }
                    Flow flow22 = this.$this_retryWhen$inlined;
                    c12131.L$0 = this;
                    c12131.L$1 = flowCollector;
                    c12131.L$2 = null;
                    c12131.J$0 = j;
                    i2 = 0;
                    c12131.I$0 = 0;
                    c12131.label = 1;
                    obj = FlowKt.catchImpl(flow22, flowCollector, c12131);
                    if (obj != coroutine_suspended) {
                        long j5 = j;
                        flowKt__ErrorsKt$retryWhen$$inlined$unsafeFlow$1 = this;
                        flowCollector2 = flowCollector;
                        j2 = j5;
                        th = (Throwable) obj;
                        if (th != null) {
                            Function4 function4 = flowKt__ErrorsKt$retryWhen$$inlined$unsafeFlow$1.$predicate$inlined;
                            Long boxLong = Boxing.boxLong(j2);
                            c12131.L$0 = flowKt__ErrorsKt$retryWhen$$inlined$unsafeFlow$1;
                            c12131.L$1 = flowCollector2;
                            c12131.L$2 = th;
                            c12131.J$0 = j2;
                            c12131.label = 2;
                            Object invoke = function4.invoke(flowCollector2, th, boxLong, c12131);
                            if (invoke != coroutine_suspended) {
                                th2 = th;
                                obj = invoke;
                                if (!((Boolean) obj).booleanValue()) {
                                    throw th2;
                                }
                            }
                        }
                        long j422 = j2;
                        flowCollector = flowCollector2;
                        this = flowKt__ErrorsKt$retryWhen$$inlined$unsafeFlow$1;
                        j = j422;
                        if (i2 == 0) {
                        }
                        Flow flow222 = this.$this_retryWhen$inlined;
                        c12131.L$0 = this;
                        c12131.L$1 = flowCollector;
                        c12131.L$2 = null;
                        c12131.J$0 = j;
                        i2 = 0;
                        c12131.I$0 = 0;
                        c12131.label = 1;
                        obj = FlowKt.catchImpl(flow222, flowCollector, c12131);
                        if (obj != coroutine_suspended) {
                        }
                    }
                    return coroutine_suspended;
                }
            }
        }
        c12131 = new C12131(continuation);
        Object obj2 = c12131.result;
        Object coroutine_suspended2 = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        i = c12131.label;
        if (i != 0) {
        }
    }

    public FlowKt__ErrorsKt$retryWhen$$inlined$unsafeFlow$1(Flow flow, Function4 function4) {
        this.$this_retryWhen$inlined = flow;
        this.$predicate$inlined = function4;
    }
}
