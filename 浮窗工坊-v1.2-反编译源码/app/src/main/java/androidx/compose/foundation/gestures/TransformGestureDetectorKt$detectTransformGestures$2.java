package androidx.compose.foundation.gestures;

import androidx.compose.p000ui.geometry.Offset;
import androidx.compose.p000ui.input.pointer.AwaitPointerEventScope;
import androidx.compose.p000ui.input.pointer.PointerEvent;
import androidx.compose.p000ui.input.pointer.PointerEventKt;
import androidx.compose.p000ui.input.pointer.PointerInputChange;
import java.util.List;
import kotlin.Metadata;
import kotlin.ResultKt;
import kotlin.Unit;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.Boxing;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.RestrictedSuspendLambda;
import kotlin.jvm.functions.Function2;
import kotlin.jvm.functions.Function4;

/* compiled from: TransformGestureDetector.kt */
@Metadata(m216d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\u008a@"}, m217d2 = {"<anonymous>", "", "Landroidx/compose/ui/input/pointer/AwaitPointerEventScope;"}, m218k = 3, m219mv = {1, 9, 0}, m221xi = 48)
@DebugMetadata(m227c = "androidx.compose.foundation.gestures.TransformGestureDetectorKt$detectTransformGestures$2", m228f = "TransformGestureDetector.kt", m229i = {0, 0, 0, 0, 0, 0, 0, 1, 1, 1, 1, 1, 1, 1}, m230l = {60, 62}, m231m = "invokeSuspend", m232n = {"$this$awaitEachGesture", "rotation", "zoom", "pan", "pastTouchSlop", "touchSlop", "lockedToPanZoom", "$this$awaitEachGesture", "rotation", "zoom", "pan", "pastTouchSlop", "touchSlop", "lockedToPanZoom"}, m234s = {"L$0", "F$0", "F$1", "J$0", "I$0", "F$2", "I$1", "L$0", "F$0", "F$1", "J$0", "I$0", "F$2", "I$1"})
/* loaded from: classes.dex */
final class TransformGestureDetectorKt$detectTransformGestures$2 extends RestrictedSuspendLambda implements Function2<AwaitPointerEventScope, Continuation<? super Unit>, Object> {
    final /* synthetic */ Function4<Offset, Offset, Float, Float, Unit> $onGesture;
    final /* synthetic */ boolean $panZoomLock;
    float F$0;
    float F$1;
    float F$2;
    int I$0;
    int I$1;
    long J$0;
    private /* synthetic */ Object L$0;
    int label;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    /* JADX WARN: Multi-variable type inference failed */
    TransformGestureDetectorKt$detectTransformGestures$2(boolean z, Function4<? super Offset, ? super Offset, ? super Float, ? super Float, Unit> function4, Continuation<? super TransformGestureDetectorKt$detectTransformGestures$2> continuation) {
        super(2, continuation);
        this.$panZoomLock = z;
        this.$onGesture = function4;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
        TransformGestureDetectorKt$detectTransformGestures$2 transformGestureDetectorKt$detectTransformGestures$2 = new TransformGestureDetectorKt$detectTransformGestures$2(this.$panZoomLock, this.$onGesture, continuation);
        transformGestureDetectorKt$detectTransformGestures$2.L$0 = obj;
        return transformGestureDetectorKt$detectTransformGestures$2;
    }

    @Override // kotlin.jvm.functions.Function2
    public final Object invoke(AwaitPointerEventScope awaitPointerEventScope, Continuation<? super Unit> continuation) {
        return ((TransformGestureDetectorKt$detectTransformGestures$2) create(awaitPointerEventScope, continuation)).invokeSuspend(Unit.INSTANCE);
    }

    /* JADX WARN: Code restructure failed: missing block: B:38:0x0132, code lost:
    
        if (androidx.compose.p000ui.geometry.Offset.m4548equalsimpl0(r7, androidx.compose.p000ui.geometry.Offset.INSTANCE.m4567getZeroF1C5BW0()) == false) goto L51;
     */
    /* JADX WARN: Code restructure failed: missing block: B:58:0x0099, code lost:
    
        if (r3 == r1) goto L15;
     */
    /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:51:0x0099 -> B:6:0x009c). Please report as a decompilation issue!!! */
    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public final Object invokeSuspend(Object obj) {
        float f;
        float f2;
        int i;
        long j;
        AwaitPointerEventScope awaitPointerEventScope;
        float f3;
        int i2;
        Object awaitPointerEvent$default;
        int i3;
        Object obj2;
        float f4;
        int i4;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i5 = this.label;
        int i6 = 2;
        float f5 = 1.0f;
        float f6 = 0.0f;
        int i7 = 1;
        if (i5 == 0) {
            ResultKt.throwOnFailure(obj);
            AwaitPointerEventScope awaitPointerEventScope2 = (AwaitPointerEventScope) this.L$0;
            long m4567getZeroF1C5BW0 = Offset.INSTANCE.m4567getZeroF1C5BW0();
            float touchSlop = awaitPointerEventScope2.getViewConfiguration().getTouchSlop();
            this.L$0 = awaitPointerEventScope2;
            this.F$0 = 0.0f;
            this.F$1 = 1.0f;
            this.J$0 = m4567getZeroF1C5BW0;
            this.I$0 = 0;
            this.F$2 = touchSlop;
            this.I$1 = 0;
            this.label = 1;
            if (TapGestureDetectorKt.awaitFirstDown$default(awaitPointerEventScope2, false, null, this, 2, null) != coroutine_suspended) {
                f = 1.0f;
                f2 = 0.0f;
                i = 0;
                j = m4567getZeroF1C5BW0;
                awaitPointerEventScope = awaitPointerEventScope2;
                f3 = touchSlop;
                i2 = 0;
            }
            return coroutine_suspended;
        }
        if (i5 != 1) {
            if (i5 != 2) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            i2 = this.I$1;
            f3 = this.F$2;
            i = this.I$0;
            j = this.J$0;
            f = this.F$1;
            f2 = this.F$0;
            awaitPointerEventScope = (AwaitPointerEventScope) this.L$0;
            ResultKt.throwOnFailure(obj);
            awaitPointerEvent$default = obj;
            PointerEvent pointerEvent = (PointerEvent) awaitPointerEvent$default;
            List<PointerInputChange> changes = pointerEvent.getChanges();
            float f7 = f5;
            int size = changes.size();
            float f8 = f6;
            int i8 = 0;
            while (true) {
                if (i8 >= size) {
                    i3 = 0;
                    break;
                }
                if (changes.get(i8).isConsumed()) {
                    i3 = i7;
                    break;
                }
                i8++;
            }
            if (i3 == 0) {
                float calculateZoom = TransformGestureDetectorKt.calculateZoom(pointerEvent);
                float calculateRotation = TransformGestureDetectorKt.calculateRotation(pointerEvent);
                f4 = f3;
                long calculatePan = TransformGestureDetectorKt.calculatePan(pointerEvent);
                if (i == 0) {
                    f *= calculateZoom;
                    f2 += calculateRotation;
                    j = Offset.m4556plusMKHz9U(j, calculatePan);
                    float calculateCentroidSize = TransformGestureDetectorKt.calculateCentroidSize(pointerEvent, false);
                    float abs = Math.abs(f7 - f) * calculateCentroidSize;
                    float abs2 = Math.abs(((3.1415927f * f2) * calculateCentroidSize) / 180.0f);
                    float m4549getDistanceimpl = Offset.m4549getDistanceimpl(j);
                    if (abs > f4 || abs2 > f4 || m4549getDistanceimpl > f4) {
                        i2 = (!this.$panZoomLock || abs2 >= f4) ? 0 : 1;
                        i = 1;
                    }
                }
                if (i != 0) {
                    long calculateCentroid = TransformGestureDetectorKt.calculateCentroid(pointerEvent, false);
                    if (i2 != 0) {
                        calculateRotation = f8;
                    }
                    if (calculateRotation == f8 && calculateZoom == f7) {
                        obj2 = coroutine_suspended;
                        i4 = i2;
                    } else {
                        obj2 = coroutine_suspended;
                        i4 = i2;
                    }
                    this.$onGesture.invoke(Offset.m4540boximpl(calculateCentroid), Offset.m4540boximpl(calculatePan), Boxing.boxFloat(calculateZoom), Boxing.boxFloat(calculateRotation));
                    List<PointerInputChange> changes2 = pointerEvent.getChanges();
                    int size2 = changes2.size();
                    for (int i9 = 0; i9 < size2; i9++) {
                        PointerInputChange pointerInputChange = changes2.get(i9);
                        if (PointerEventKt.positionChanged(pointerInputChange)) {
                            pointerInputChange.consume();
                        }
                    }
                } else {
                    obj2 = coroutine_suspended;
                    i4 = i2;
                }
                i2 = i4;
            } else {
                obj2 = coroutine_suspended;
                f4 = f3;
            }
            if (i3 == 0) {
                List<PointerInputChange> changes3 = pointerEvent.getChanges();
                int size3 = changes3.size();
                for (int i10 = 0; i10 < size3; i10++) {
                    if (changes3.get(i10).getPressed()) {
                        f3 = f4;
                        f6 = f8;
                        f5 = f7;
                        coroutine_suspended = obj2;
                        i6 = 2;
                        i7 = 1;
                    }
                }
            }
            return Unit.INSTANCE;
        }
        i2 = this.I$1;
        f3 = this.F$2;
        i = this.I$0;
        j = this.J$0;
        f = this.F$1;
        f2 = this.F$0;
        awaitPointerEventScope = (AwaitPointerEventScope) this.L$0;
        ResultKt.throwOnFailure(obj);
        this.L$0 = awaitPointerEventScope;
        this.F$0 = f2;
        this.F$1 = f;
        this.J$0 = j;
        this.I$0 = i;
        this.F$2 = f3;
        this.I$1 = i2;
        this.label = i6;
        awaitPointerEvent$default = AwaitPointerEventScope.awaitPointerEvent$default(awaitPointerEventScope, null, this, i7, null);
    }
}
