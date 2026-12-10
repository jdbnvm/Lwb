package androidx.compose.material3;

import androidx.compose.foundation.gestures.PressGestureScope;
import androidx.compose.foundation.gestures.TapGestureDetectorKt;
import androidx.compose.p000ui.geometry.Offset;
import androidx.compose.p000ui.input.pointer.PointerInputEventHandler;
import androidx.compose.p000ui.input.pointer.PointerInputScope;
import kotlin.Metadata;
import kotlin.ResultKt;
import kotlin.Unit;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.jvm.functions.Function1;
import kotlin.jvm.functions.Function3;
import org.antlr.stringtemplate.language.ASTExpr;

/* compiled from: Slider.kt */
@Metadata(m218k = 3, m219mv = {2, 0, 0}, m221xi = 48)
/* loaded from: classes.dex */
final class SliderKt$sliderTapModifier$1 implements PointerInputEventHandler {
    final /* synthetic */ SliderState $state;

    SliderKt$sliderTapModifier$1(SliderState sliderState) {
        this.$state = sliderState;
    }

    /* compiled from: Slider.kt */
    @Metadata(m216d1 = {"\u0000\u0010\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u00022\u0006\u0010\u0003\u001a\u00020\u0004H\n"}, m217d2 = {"<anonymous>", "", "Landroidx/compose/foundation/gestures/PressGestureScope;", ASTExpr.DEFAULT_ATTRIBUTE_NAME, "Landroidx/compose/ui/geometry/Offset;"}, m218k = 3, m219mv = {2, 0, 0}, m221xi = 48)
    @DebugMetadata(m227c = "androidx.compose.material3.SliderKt$sliderTapModifier$1$1", m228f = "Slider.kt", m229i = {}, m230l = {}, m231m = "invokeSuspend", m232n = {}, m234s = {})
    /* renamed from: androidx.compose.material3.SliderKt$sliderTapModifier$1$1 */
    static final class C05471 extends SuspendLambda implements Function3<PressGestureScope, Offset, Continuation<? super Unit>, Object> {
        final /* synthetic */ SliderState $state;
        /* synthetic */ long J$0;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        C05471(SliderState sliderState, Continuation<? super C05471> continuation) {
            super(3, continuation);
            this.$state = sliderState;
        }

        @Override // kotlin.jvm.functions.Function3
        public /* bridge */ /* synthetic */ Object invoke(PressGestureScope pressGestureScope, Offset offset, Continuation<? super Unit> continuation) {
            return m2749invoked4ec7I(pressGestureScope, offset.m4561unboximpl(), continuation);
        }

        /* renamed from: invoke-d-4ec7I, reason: not valid java name */
        public final Object m2749invoked4ec7I(PressGestureScope pressGestureScope, long j, Continuation<? super Unit> continuation) {
            C05471 c05471 = new C05471(this.$state, continuation);
            c05471.J$0 = j;
            return c05471.invokeSuspend(Unit.INSTANCE);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            IntrinsicsKt.getCOROUTINE_SUSPENDED();
            if (this.label != 0) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            ResultKt.throwOnFailure(obj);
            this.$state.m2761onPressk4lQ0M$material3(this.J$0);
            return Unit.INSTANCE;
        }
    }

    @Override // androidx.compose.p000ui.input.pointer.PointerInputEventHandler
    public final Object invoke(PointerInputScope pointerInputScope, Continuation<? super Unit> continuation) {
        C05471 c05471 = new C05471(this.$state, null);
        final SliderState sliderState = this.$state;
        Object detectTapGestures$default = TapGestureDetectorKt.detectTapGestures$default(pointerInputScope, null, null, c05471, new Function1() { // from class: androidx.compose.material3.SliderKt$sliderTapModifier$1$$ExternalSyntheticLambda0
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj) {
                return SliderKt$sliderTapModifier$1.invoke$lambda$0(SliderState.this, (Offset) obj);
            }
        }, continuation, 3, null);
        return detectTapGestures$default == IntrinsicsKt.getCOROUTINE_SUSPENDED() ? detectTapGestures$default : Unit.INSTANCE;
    }

    static final Unit invoke$lambda$0(SliderState sliderState, Offset offset) {
        sliderState.dispatchRawDelta(0.0f);
        sliderState.getGestureEndAction$material3().invoke();
        return Unit.INSTANCE;
    }
}
