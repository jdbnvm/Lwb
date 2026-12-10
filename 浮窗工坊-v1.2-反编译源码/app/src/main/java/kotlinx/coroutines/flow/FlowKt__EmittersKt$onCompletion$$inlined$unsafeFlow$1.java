package kotlinx.coroutines.flow;

import kotlin.Metadata;
import kotlin.ResultKt;
import kotlin.Unit;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.ContinuationImpl;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.jvm.functions.Function3;
import kotlinx.coroutines.flow.internal.SafeCollector;

/* JADX INFO: Add missing generic type declarations: [T] */
/* compiled from: SafeCollector.common.kt */
@Metadata(m216d1 = {"\u0000\u0019\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002*\u0001\u0000\b\n\u0018\u00002\b\u0012\u0004\u0012\u00028\u00000\u0001J\u001c\u0010\u0002\u001a\u00020\u00032\f\u0010\u0004\u001a\b\u0012\u0004\u0012\u00028\u00000\u0005H\u0096@¢\u0006\u0002\u0010\u0006¨\u0006\u0007¸\u0006\u0000"}, m217d2 = {"kotlinx/coroutines/flow/internal/SafeCollector_commonKt$unsafeFlow$1", "Lkotlinx/coroutines/flow/Flow;", "collect", "", "collector", "Lkotlinx/coroutines/flow/FlowCollector;", "(Lkotlinx/coroutines/flow/FlowCollector;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "kotlinx-coroutines-core"}, m218k = 1, m219mv = {1, 9, 0}, m221xi = 48)
/* loaded from: classes2.dex */
public final class FlowKt__EmittersKt$onCompletion$$inlined$unsafeFlow$1<T> implements Flow<T> {
    final /* synthetic */ Function3 $action$inlined;
    final /* synthetic */ Flow $this_onCompletion$inlined;

    /* compiled from: SafeCollector.common.kt */
    @Metadata(m218k = 3, m219mv = {1, 9, 0}, m221xi = 48)
    @DebugMetadata(m227c = "kotlinx.coroutines.flow.FlowKt__EmittersKt$onCompletion$$inlined$unsafeFlow$1", m228f = "Emitters.kt", m229i = {0, 0, 1, 2}, m230l = {113, 120, 127}, m231m = "collect", m232n = {"this", "$this$onCompletion_u24lambda_u242", "e", "sc"}, m234s = {"L$0", "L$1", "L$0", "L$0"})
    /* renamed from: kotlinx.coroutines.flow.FlowKt__EmittersKt$onCompletion$$inlined$unsafeFlow$1$1 */
    public static final class C12071 extends ContinuationImpl {
        Object L$0;
        Object L$1;
        int label;
        /* synthetic */ Object result;

        public C12071(Continuation continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return FlowKt__EmittersKt$onCompletion$$inlined$unsafeFlow$1.this.collect(null, this);
        }
    }

    /* JADX WARN: Can't wrap try/catch for region: R(13:0|1|(2:3|(9:5|6|7|(1:(1:(1:(5:12|13|14|15|16)(2:22|23))(2:24|25))(2:26|27))(2:38|39)|28|29|30|(3:32|15|16)|33))|45|6|7|(0)(0)|28|29|30|(0)|33|(1:(0))) */
    /* JADX WARN: Code restructure failed: missing block: B:40:0x0066, code lost:
    
        if (r10.collect(r9, r0) != r1) goto L27;
     */
    /* JADX WARN: Code restructure failed: missing block: B:41:0x008c, code lost:
    
        r9 = move-exception;
     */
    /* JADX WARN: Code restructure failed: missing block: B:42:0x008d, code lost:
    
        r10 = new kotlinx.coroutines.flow.ThrowingCollector(r9);
        r9 = r8.$action$inlined;
        r0.L$0 = r9;
        r0.L$1 = null;
        r0.label = 2;
        r9 = kotlinx.coroutines.flow.FlowKt__EmittersKt.invokeSafely$FlowKt__EmittersKt(r10, r9, r9, r0);
     */
    /* JADX WARN: Code restructure failed: missing block: B:43:0x00a3, code lost:
    
        if (r9 == r1) goto L40;
     */
    /* JADX WARN: Code restructure failed: missing block: B:44:?, code lost:
    
        throw r9;
     */
    /* JADX WARN: Removed duplicated region for block: B:32:0x007f  */
    /* JADX WARN: Removed duplicated region for block: B:38:0x0054  */
    /* JADX WARN: Removed duplicated region for block: B:9:0x0027  */
    @Override // kotlinx.coroutines.flow.Flow
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public Object collect(FlowCollector<? super T> flowCollector, Continuation<? super Unit> continuation) {
        C12071 c12071;
        Object coroutine_suspended;
        int i;
        SafeCollector safeCollector;
        SafeCollector safeCollector2;
        Function3 function3;
        try {
            if (continuation instanceof C12071) {
                c12071 = (C12071) continuation;
                if ((c12071.label & Integer.MIN_VALUE) != 0) {
                    c12071.label -= Integer.MIN_VALUE;
                    Object obj = c12071.result;
                    coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
                    i = c12071.label;
                    if (i != 0) {
                        ResultKt.throwOnFailure(obj);
                        Flow flow = this.$this_onCompletion$inlined;
                        c12071.L$0 = this;
                        c12071.L$1 = flowCollector;
                        c12071.label = 1;
                    } else {
                        if (i != 1) {
                            if (i == 2) {
                                Throwable th = (Throwable) c12071.L$0;
                                ResultKt.throwOnFailure(obj);
                                throw th;
                            }
                            if (i != 3) {
                                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                            }
                            safeCollector2 = (SafeCollector) c12071.L$0;
                            try {
                                ResultKt.throwOnFailure(obj);
                                safeCollector2.releaseIntercepted();
                                return Unit.INSTANCE;
                            } catch (Throwable th2) {
                                th = th2;
                                safeCollector2.releaseIntercepted();
                                throw th;
                            }
                        }
                        flowCollector = (FlowCollector) c12071.L$1;
                        this = (FlowKt__EmittersKt$onCompletion$$inlined$unsafeFlow$1) c12071.L$0;
                        ResultKt.throwOnFailure(obj);
                    }
                    safeCollector = new SafeCollector(flowCollector, c12071.getContext());
                    function3 = this.$action$inlined;
                    c12071.L$0 = safeCollector;
                    c12071.L$1 = null;
                    c12071.label = 3;
                    if (function3.invoke(safeCollector, null, c12071) != coroutine_suspended) {
                        safeCollector2 = safeCollector;
                        safeCollector2.releaseIntercepted();
                        return Unit.INSTANCE;
                    }
                    return coroutine_suspended;
                }
            }
            function3 = this.$action$inlined;
            c12071.L$0 = safeCollector;
            c12071.L$1 = null;
            c12071.label = 3;
            if (function3.invoke(safeCollector, null, c12071) != coroutine_suspended) {
            }
            return coroutine_suspended;
        } catch (Throwable th3) {
            th = th3;
            safeCollector2 = safeCollector;
            safeCollector2.releaseIntercepted();
            throw th;
        }
        c12071 = new C12071(continuation);
        Object obj2 = c12071.result;
        coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        i = c12071.label;
        if (i != 0) {
        }
        safeCollector = new SafeCollector(flowCollector, c12071.getContext());
    }

    public FlowKt__EmittersKt$onCompletion$$inlined$unsafeFlow$1(Flow flow, Function3 function3) {
        this.$this_onCompletion$inlined = flow;
        this.$action$inlined = function3;
    }
}
