package kotlinx.coroutines.flow;

import com.reandroid.arsc.value.ResTableEntry;
import java.util.List;
import java.util.concurrent.atomic.AtomicReferenceFieldUpdater;
import kotlin.Metadata;
import kotlin.ResultKt;
import kotlin.Unit;
import kotlin.collections.CollectionsKt;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.CoroutineContext;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.jvm.internal.Intrinsics;
import kotlinx.coroutines.Job;
import kotlinx.coroutines.JobKt;
import kotlinx.coroutines.channels.BufferOverflow;
import kotlinx.coroutines.flow.internal.AbstractSharedFlow;
import kotlinx.coroutines.flow.internal.AbstractSharedFlowSlot;
import kotlinx.coroutines.flow.internal.FusibleFlow;
import kotlinx.coroutines.flow.internal.NullSurrogateKt;
import kotlinx.coroutines.internal.Symbol;

/* compiled from: StateFlow.kt */
@Metadata(m216d1 = {"\u0000v\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0000\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010 \n\u0002\b\u0003\n\u0002\u0010\b\n\u0002\b\u0005\n\u0002\u0010\u0001\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010\u000b\n\u0002\b\u0005\n\u0002\u0010\u0011\n\u0002\b\u0003\n\u0002\u0010\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0007\b\u0002\u0018\u0000*\u0004\b\u0000\u0010\u00012\b\u0012\u0004\u0012\u00020\u00030\u00022\b\u0012\u0004\u0012\u0002H\u00010\u00042\b\u0012\u0004\u0012\u0002H\u00010\u00052\b\u0012\u0004\u0012\u0002H\u00010\u0006B\r\u0012\u0006\u0010\u0007\u001a\u00020\b¢\u0006\u0002\u0010\tJ\u001c\u0010\u0016\u001a\u00020\u00172\f\u0010\u0018\u001a\b\u0012\u0004\u0012\u00028\u00000\u0019H\u0096@¢\u0006\u0002\u0010\u001aJ\u001d\u0010\u001b\u001a\u00020\u001c2\u0006\u0010\u001d\u001a\u00028\u00002\u0006\u0010\u001e\u001a\u00028\u0000H\u0016¢\u0006\u0002\u0010\u001fJ\b\u0010 \u001a\u00020\u0003H\u0014J\u001d\u0010!\u001a\n\u0012\u0006\u0012\u0004\u0018\u00010\u00030\"2\u0006\u0010#\u001a\u00020\u0011H\u0014¢\u0006\u0002\u0010$J\u0016\u0010%\u001a\u00020&2\u0006\u0010\u0012\u001a\u00028\u0000H\u0096@¢\u0006\u0002\u0010'J&\u0010(\u001a\b\u0012\u0004\u0012\u00028\u00000)2\u0006\u0010*\u001a\u00020+2\u0006\u0010,\u001a\u00020\u00112\u0006\u0010-\u001a\u00020.H\u0016J\b\u0010/\u001a\u00020&H\u0016J\u0015\u00100\u001a\u00020\u001c2\u0006\u0010\u0012\u001a\u00028\u0000H\u0016¢\u0006\u0002\u00101J\u001a\u00102\u001a\u00020\u001c2\b\u00103\u001a\u0004\u0018\u00010\b2\u0006\u00104\u001a\u00020\bH\u0002R\u000f\u0010\n\u001a\b\u0012\u0004\u0012\u00020\b0\u000bX\u0082\u0004R\u001a\u0010\f\u001a\b\u0012\u0004\u0012\u00028\u00000\r8VX\u0096\u0004¢\u0006\u0006\u001a\u0004\b\u000e\u0010\u000fR\u000e\u0010\u0010\u001a\u00020\u0011X\u0082\u000e¢\u0006\u0002\n\u0000R$\u0010\u0012\u001a\u00028\u00002\u0006\u0010\u0012\u001a\u00028\u00008V@VX\u0096\u000e¢\u0006\f\u001a\u0004\b\u0013\u0010\u0014\"\u0004\b\u0015\u0010\t¨\u00065"}, m217d2 = {"Lkotlinx/coroutines/flow/StateFlowImpl;", "T", "Lkotlinx/coroutines/flow/internal/AbstractSharedFlow;", "Lkotlinx/coroutines/flow/StateFlowSlot;", "Lkotlinx/coroutines/flow/MutableStateFlow;", "Lkotlinx/coroutines/flow/CancellableFlow;", "Lkotlinx/coroutines/flow/internal/FusibleFlow;", "initialState", "", "(Ljava/lang/Object;)V", "_state", "Lkotlinx/atomicfu/AtomicRef;", "replayCache", "", "getReplayCache", "()Ljava/util/List;", "sequence", "", ResTableEntry.NAME_value, "getValue", "()Ljava/lang/Object;", "setValue", "collect", "", "collector", "Lkotlinx/coroutines/flow/FlowCollector;", "(Lkotlinx/coroutines/flow/FlowCollector;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "compareAndSet", "", "expect", "update", "(Ljava/lang/Object;Ljava/lang/Object;)Z", "createSlot", "createSlotArray", "", "size", "(I)[Lkotlinx/coroutines/flow/StateFlowSlot;", "emit", "", "(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "fuse", "Lkotlinx/coroutines/flow/Flow;", "context", "Lkotlin/coroutines/CoroutineContext;", "capacity", "onBufferOverflow", "Lkotlinx/coroutines/channels/BufferOverflow;", "resetReplayCache", "tryEmit", "(Ljava/lang/Object;)Z", "updateState", "expectedState", "newState", "kotlinx-coroutines-core"}, m218k = 1, m219mv = {1, 9, 0}, m221xi = 48)
/* loaded from: classes2.dex */
final class StateFlowImpl<T> extends AbstractSharedFlow<StateFlowSlot> implements MutableStateFlow<T>, CancellableFlow<T>, FusibleFlow<T> {
    private static final /* synthetic */ AtomicReferenceFieldUpdater _state$volatile$FU = AtomicReferenceFieldUpdater.newUpdater(StateFlowImpl.class, Object.class, "_state$volatile");
    private volatile /* synthetic */ Object _state$volatile;
    private int sequence;

    private final /* synthetic */ Object get_state$volatile() {
        return this._state$volatile;
    }

    private final /* synthetic */ void set_state$volatile(Object obj) {
        this._state$volatile = obj;
    }

    public StateFlowImpl(Object obj) {
        this._state$volatile = obj;
    }

    @Override // kotlinx.coroutines.flow.MutableStateFlow, kotlinx.coroutines.flow.StateFlow
    public T getValue() {
        Symbol symbol = NullSurrogateKt.NULL;
        T t = (T) _state$volatile$FU.get(this);
        if (t == symbol) {
            return null;
        }
        return t;
    }

    @Override // kotlinx.coroutines.flow.MutableStateFlow
    public void setValue(T t) {
        if (t == null) {
            t = (T) NullSurrogateKt.NULL;
        }
        updateState(null, t);
    }

    @Override // kotlinx.coroutines.flow.MutableStateFlow
    public boolean compareAndSet(T expect, T update) {
        if (expect == null) {
            expect = (T) NullSurrogateKt.NULL;
        }
        if (update == null) {
            update = (T) NullSurrogateKt.NULL;
        }
        return updateState(expect, update);
    }

    @Override // kotlinx.coroutines.flow.SharedFlow
    public List<T> getReplayCache() {
        return CollectionsKt.listOf(getValue());
    }

    @Override // kotlinx.coroutines.flow.MutableSharedFlow
    public boolean tryEmit(T value) {
        setValue(value);
        return true;
    }

    @Override // kotlinx.coroutines.flow.MutableSharedFlow, kotlinx.coroutines.flow.FlowCollector
    public Object emit(T t, Continuation<? super Unit> continuation) {
        setValue(t);
        return Unit.INSTANCE;
    }

    @Override // kotlinx.coroutines.flow.MutableSharedFlow
    public void resetReplayCache() {
        throw new UnsupportedOperationException("MutableStateFlow.resetReplayCache is not supported");
    }

    /* JADX WARN: Code restructure failed: missing block: B:18:0x00bc, code lost:
    
        if (kotlin.jvm.internal.Intrinsics.areEqual(r12, (java.lang.Object) r7) == false) goto L38;
     */
    /* JADX WARN: Code restructure failed: missing block: B:22:0x00f2, code lost:
    
        if (r7 == r1) goto L50;
     */
    /* JADX WARN: Code restructure failed: missing block: B:51:0x0096, code lost:
    
        if (((kotlinx.coroutines.flow.SubscribedFlowCollector) r11).onSubscription(r0) != r1) goto L31;
     */
    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Removed duplicated region for block: B:15:0x00b3 A[Catch: all -> 0x00f5, TryCatch #1 {all -> 0x00f5, blocks: (B:13:0x00a9, B:15:0x00b3, B:17:0x00b8, B:19:0x00dc, B:21:0x00e2, B:25:0x00be, B:28:0x00c5, B:11:0x0075, B:12:0x0098, B:48:0x0083, B:50:0x0087), top: B:7:0x0025 }] */
    /* JADX WARN: Removed duplicated region for block: B:17:0x00b8 A[Catch: all -> 0x00f5, TryCatch #1 {all -> 0x00f5, blocks: (B:13:0x00a9, B:15:0x00b3, B:17:0x00b8, B:19:0x00dc, B:21:0x00e2, B:25:0x00be, B:28:0x00c5, B:11:0x0075, B:12:0x0098, B:48:0x0083, B:50:0x0087), top: B:7:0x0025 }] */
    /* JADX WARN: Removed duplicated region for block: B:21:0x00e2 A[Catch: all -> 0x00f5, TRY_LEAVE, TryCatch #1 {all -> 0x00f5, blocks: (B:13:0x00a9, B:15:0x00b3, B:17:0x00b8, B:19:0x00dc, B:21:0x00e2, B:25:0x00be, B:28:0x00c5, B:11:0x0075, B:12:0x0098, B:48:0x0083, B:50:0x0087), top: B:7:0x0025 }] */
    /* JADX WARN: Removed duplicated region for block: B:27:0x00c2  */
    /* JADX WARN: Removed duplicated region for block: B:30:0x00d7  */
    /* JADX WARN: Removed duplicated region for block: B:32:0x00c4  */
    /* JADX WARN: Removed duplicated region for block: B:47:0x0079  */
    /* JADX WARN: Removed duplicated region for block: B:9:0x0027  */
    /* JADX WARN: Type inference failed for: r2v0, types: [int] */
    /* JADX WARN: Type inference failed for: r2v1 */
    /* JADX WARN: Type inference failed for: r2v19 */
    /* JADX WARN: Type inference failed for: r2v2 */
    /* JADX WARN: Type inference failed for: r2v20 */
    /* JADX WARN: Type inference failed for: r2v21 */
    /* JADX WARN: Type inference failed for: r2v22 */
    /* JADX WARN: Type inference failed for: r2v8, types: [java.lang.Object] */
    /* JADX WARN: Type inference failed for: r7v6, types: [java.lang.Object] */
    /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:20:0x00e0 -> B:13:0x00a9). Please report as a decompilation issue!!! */
    /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:22:0x00f2 -> B:13:0x00a9). Please report as a decompilation issue!!! */
    @Override // kotlinx.coroutines.flow.SharedFlow, kotlinx.coroutines.flow.Flow
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public Object collect(FlowCollector<? super T> flowCollector, Continuation<?> continuation) {
        StateFlowImpl$collect$1 stateFlowImpl$collect$1;
        Object coroutine_suspended;
        ?? r2;
        StateFlowImpl<T> stateFlowImpl;
        Throwable th;
        Job job;
        Object obj;
        StateFlowImpl<T> stateFlowImpl2;
        FlowCollector flowCollector2;
        StateFlowSlot stateFlowSlot;
        Object obj2;
        StateFlowSlot stateFlowSlot2;
        boolean takePending;
        T t;
        StateFlowSlot stateFlowSlot3;
        try {
            if (continuation instanceof StateFlowImpl$collect$1) {
                stateFlowImpl$collect$1 = (StateFlowImpl$collect$1) continuation;
                if ((stateFlowImpl$collect$1.label & Integer.MIN_VALUE) != 0) {
                    stateFlowImpl$collect$1.label -= Integer.MIN_VALUE;
                    Object obj3 = stateFlowImpl$collect$1.result;
                    coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
                    r2 = stateFlowImpl$collect$1.label;
                    if (r2 != 0) {
                        ResultKt.throwOnFailure(obj3);
                        StateFlowSlot allocateSlot = allocateSlot();
                        stateFlowSlot3 = allocateSlot;
                        if (flowCollector instanceof SubscribedFlowCollector) {
                            stateFlowImpl$collect$1.L$0 = this;
                            stateFlowImpl$collect$1.L$1 = flowCollector;
                            stateFlowImpl$collect$1.L$2 = allocateSlot;
                            stateFlowImpl$collect$1.label = 1;
                            stateFlowSlot3 = allocateSlot;
                        }
                    } else {
                        if (r2 != 1) {
                            try {
                                if (r2 == 2) {
                                    obj = stateFlowImpl$collect$1.L$4;
                                    job = (Job) stateFlowImpl$collect$1.L$3;
                                    StateFlowSlot stateFlowSlot4 = (StateFlowSlot) stateFlowImpl$collect$1.L$2;
                                    flowCollector2 = (FlowCollector) stateFlowImpl$collect$1.L$1;
                                    stateFlowImpl2 = (StateFlowImpl) stateFlowImpl$collect$1.L$0;
                                    ResultKt.throwOnFailure(obj3);
                                    stateFlowSlot = stateFlowSlot4;
                                    obj2 = obj;
                                    this = stateFlowImpl2;
                                    stateFlowSlot2 = stateFlowSlot;
                                    takePending = stateFlowSlot2.takePending();
                                    r2 = stateFlowSlot2;
                                    if (!takePending) {
                                    }
                                    ?? r7 = _state$volatile$FU.get(this);
                                    if (job != null) {
                                    }
                                    if (obj2 != null) {
                                    }
                                    if (r7 == NullSurrogateKt.NULL) {
                                    }
                                    stateFlowImpl$collect$1.L$0 = this;
                                    stateFlowImpl$collect$1.L$1 = flowCollector2;
                                    stateFlowImpl$collect$1.L$2 = r2;
                                    stateFlowImpl$collect$1.L$3 = job;
                                    stateFlowImpl$collect$1.L$4 = r7;
                                    stateFlowImpl$collect$1.label = 2;
                                    if (flowCollector2.emit(t, stateFlowImpl$collect$1) != coroutine_suspended) {
                                    }
                                    return coroutine_suspended;
                                }
                                if (r2 != 3) {
                                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                                }
                                Object obj4 = stateFlowImpl$collect$1.L$4;
                                job = (Job) stateFlowImpl$collect$1.L$3;
                                StateFlowSlot stateFlowSlot5 = (StateFlowSlot) stateFlowImpl$collect$1.L$2;
                                flowCollector2 = (FlowCollector) stateFlowImpl$collect$1.L$1;
                                StateFlowImpl<T> stateFlowImpl3 = (StateFlowImpl) stateFlowImpl$collect$1.L$0;
                                ResultKt.throwOnFailure(obj3);
                                obj2 = obj4;
                                this = stateFlowImpl3;
                                r2 = stateFlowSlot5;
                                ?? r72 = _state$volatile$FU.get(this);
                                if (job != null) {
                                    JobKt.ensureActive(job);
                                }
                                if (obj2 != null) {
                                    stateFlowSlot2 = r2;
                                }
                                t = r72 == NullSurrogateKt.NULL ? null : r72;
                                stateFlowImpl$collect$1.L$0 = this;
                                stateFlowImpl$collect$1.L$1 = flowCollector2;
                                stateFlowImpl$collect$1.L$2 = r2;
                                stateFlowImpl$collect$1.L$3 = job;
                                stateFlowImpl$collect$1.L$4 = r72;
                                stateFlowImpl$collect$1.label = 2;
                                if (flowCollector2.emit(t, stateFlowImpl$collect$1) != coroutine_suspended) {
                                    stateFlowImpl2 = this;
                                    obj = r72;
                                    stateFlowSlot = r2;
                                    obj2 = obj;
                                    this = stateFlowImpl2;
                                    stateFlowSlot2 = stateFlowSlot;
                                    takePending = stateFlowSlot2.takePending();
                                    r2 = stateFlowSlot2;
                                    if (!takePending) {
                                        stateFlowImpl$collect$1.L$0 = this;
                                        stateFlowImpl$collect$1.L$1 = flowCollector2;
                                        stateFlowImpl$collect$1.L$2 = stateFlowSlot2;
                                        stateFlowImpl$collect$1.L$3 = job;
                                        stateFlowImpl$collect$1.L$4 = obj2;
                                        stateFlowImpl$collect$1.label = 3;
                                        Object awaitPending = stateFlowSlot2.awaitPending(stateFlowImpl$collect$1);
                                        r2 = stateFlowSlot2;
                                    }
                                    ?? r722 = _state$volatile$FU.get(this);
                                    if (job != null) {
                                    }
                                    if (obj2 != null) {
                                    }
                                    if (r722 == NullSurrogateKt.NULL) {
                                    }
                                    stateFlowImpl$collect$1.L$0 = this;
                                    stateFlowImpl$collect$1.L$1 = flowCollector2;
                                    stateFlowImpl$collect$1.L$2 = r2;
                                    stateFlowImpl$collect$1.L$3 = job;
                                    stateFlowImpl$collect$1.L$4 = r722;
                                    stateFlowImpl$collect$1.label = 2;
                                    if (flowCollector2.emit(t, stateFlowImpl$collect$1) != coroutine_suspended) {
                                    }
                                }
                                return coroutine_suspended;
                            } catch (Throwable th2) {
                                th = th2;
                                stateFlowImpl.freeSlot((AbstractSharedFlowSlot) r2);
                                throw th;
                            }
                        }
                        StateFlowSlot stateFlowSlot6 = (StateFlowSlot) stateFlowImpl$collect$1.L$2;
                        flowCollector = (FlowCollector) stateFlowImpl$collect$1.L$1;
                        this = (StateFlowImpl) stateFlowImpl$collect$1.L$0;
                        ResultKt.throwOnFailure(obj3);
                        stateFlowSlot3 = stateFlowSlot6;
                    }
                    flowCollector2 = flowCollector;
                    job = (Job) stateFlowImpl$collect$1.getContext().get(Job.INSTANCE);
                    obj2 = null;
                    r2 = stateFlowSlot3;
                    ?? r7222 = _state$volatile$FU.get(this);
                    if (job != null) {
                    }
                    if (obj2 != null) {
                    }
                    if (r7222 == NullSurrogateKt.NULL) {
                    }
                    stateFlowImpl$collect$1.L$0 = this;
                    stateFlowImpl$collect$1.L$1 = flowCollector2;
                    stateFlowImpl$collect$1.L$2 = r2;
                    stateFlowImpl$collect$1.L$3 = job;
                    stateFlowImpl$collect$1.L$4 = r7222;
                    stateFlowImpl$collect$1.label = 2;
                    if (flowCollector2.emit(t, stateFlowImpl$collect$1) != coroutine_suspended) {
                    }
                    return coroutine_suspended;
                }
            }
            if (r2 != 0) {
            }
            flowCollector2 = flowCollector;
            job = (Job) stateFlowImpl$collect$1.getContext().get(Job.INSTANCE);
            obj2 = null;
            r2 = stateFlowSlot3;
            ?? r72222 = _state$volatile$FU.get(this);
            if (job != null) {
            }
            if (obj2 != null) {
            }
            if (r72222 == NullSurrogateKt.NULL) {
            }
            stateFlowImpl$collect$1.L$0 = this;
            stateFlowImpl$collect$1.L$1 = flowCollector2;
            stateFlowImpl$collect$1.L$2 = r2;
            stateFlowImpl$collect$1.L$3 = job;
            stateFlowImpl$collect$1.L$4 = r72222;
            stateFlowImpl$collect$1.label = 2;
            if (flowCollector2.emit(t, stateFlowImpl$collect$1) != coroutine_suspended) {
            }
            return coroutine_suspended;
        } catch (Throwable th3) {
            stateFlowImpl = this;
            th = th3;
        }
        stateFlowImpl$collect$1 = new StateFlowImpl$collect$1(this, continuation);
        Object obj32 = stateFlowImpl$collect$1.result;
        coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        r2 = stateFlowImpl$collect$1.label;
    }

    /* JADX INFO: Access modifiers changed from: protected */
    /* JADX WARN: Can't rename method to resolve collision */
    @Override // kotlinx.coroutines.flow.internal.AbstractSharedFlow
    public StateFlowSlot createSlot() {
        return new StateFlowSlot();
    }

    /* JADX INFO: Access modifiers changed from: protected */
    /* JADX WARN: Can't rename method to resolve collision */
    @Override // kotlinx.coroutines.flow.internal.AbstractSharedFlow
    public StateFlowSlot[] createSlotArray(int size) {
        return new StateFlowSlot[size];
    }

    @Override // kotlinx.coroutines.flow.internal.FusibleFlow
    public Flow<T> fuse(CoroutineContext context, int capacity, BufferOverflow onBufferOverflow) {
        return StateFlowKt.fuseStateFlow(this, context, capacity, onBufferOverflow);
    }

    private final boolean updateState(Object expectedState, Object newState) {
        int i;
        StateFlowSlot[] slots;
        synchronized (this) {
            Object obj = _state$volatile$FU.get(this);
            if (expectedState != null && !Intrinsics.areEqual(obj, expectedState)) {
                return false;
            }
            if (Intrinsics.areEqual(obj, newState)) {
                return true;
            }
            _state$volatile$FU.set(this, newState);
            int i2 = this.sequence;
            if ((i2 & 1) == 0) {
                int i3 = i2 + 1;
                this.sequence = i3;
                StateFlowSlot[] slots2 = getSlots();
                Unit unit = Unit.INSTANCE;
                while (true) {
                    StateFlowSlot[] stateFlowSlotArr = slots2;
                    if (stateFlowSlotArr != null) {
                        for (StateFlowSlot stateFlowSlot : stateFlowSlotArr) {
                            if (stateFlowSlot != null) {
                                stateFlowSlot.makePending();
                            }
                        }
                    }
                    synchronized (this) {
                        i = this.sequence;
                        if (i == i3) {
                            this.sequence = i3 + 1;
                            return true;
                        }
                        slots = getSlots();
                        Unit unit2 = Unit.INSTANCE;
                    }
                    slots2 = slots;
                    i3 = i;
                }
            } else {
                this.sequence = i2 + 2;
                return true;
            }
        }
    }
}
