package com.p007bo.injector;

import androidx.compose.foundation.gestures.DragGestureDetectorKt;
import androidx.compose.p000ui.geometry.Offset;
import androidx.compose.p000ui.input.pointer.PointerInputChange;
import androidx.compose.p000ui.input.pointer.PointerInputEventHandler;
import androidx.compose.p000ui.input.pointer.PointerInputScope;
import androidx.compose.runtime.MutableState;
import kotlin.Metadata;
import kotlin.Unit;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.jvm.functions.Function2;
import kotlin.jvm.internal.Intrinsics;

/* compiled from: MainActivity.kt */
@Metadata(m218k = 3, m219mv = {2, 4, 0}, m221xi = 1328)
/* loaded from: classes2.dex */
final class MainActivityKt$PreviewLayer$1$2$1 implements PointerInputEventHandler {
    final /* synthetic */ MutableState<Offset> $pos$delegate;

    MainActivityKt$PreviewLayer$1$2$1(MutableState<Offset> mutableState) {
        this.$pos$delegate = mutableState;
    }

    @Override // androidx.compose.p000ui.input.pointer.PointerInputEventHandler
    public final Object invoke(PointerInputScope pointerInputScope, Continuation<? super Unit> continuation) {
        final MutableState<Offset> mutableState = this.$pos$delegate;
        Object detectDragGestures$default = DragGestureDetectorKt.detectDragGestures$default(pointerInputScope, null, null, null, new Function2() { // from class: com.bo.injector.MainActivityKt$PreviewLayer$1$2$1$$ExternalSyntheticLambda0
            @Override // kotlin.jvm.functions.Function2
            public final Object invoke(Object obj, Object obj2) {
                return MainActivityKt$PreviewLayer$1$2$1.invoke$lambda$0(MutableState.this, (PointerInputChange) obj, (Offset) obj2);
            }
        }, continuation, 7, null);
        return detectDragGestures$default == IntrinsicsKt.getCOROUTINE_SUSPENDED() ? detectDragGestures$default : Unit.INSTANCE;
    }

    static final Unit invoke$lambda$0(MutableState mutableState, PointerInputChange change, Offset offset) {
        long PreviewLayer$lambda$4;
        long PreviewLayer$lambda$42;
        Intrinsics.checkNotNullParameter(change, "change");
        change.consume();
        PreviewLayer$lambda$4 = MainActivityKt.PreviewLayer$lambda$4(mutableState);
        float intBitsToFloat = Float.intBitsToFloat((int) (PreviewLayer$lambda$4 >> 32)) + Float.intBitsToFloat((int) (offset.m4561unboximpl() >> 32));
        PreviewLayer$lambda$42 = MainActivityKt.PreviewLayer$lambda$4(mutableState);
        float intBitsToFloat2 = Float.intBitsToFloat((int) (PreviewLayer$lambda$42 & 4294967295L)) + Float.intBitsToFloat((int) (offset.m4561unboximpl() & 4294967295L));
        MainActivityKt.PreviewLayer$lambda$5(mutableState, Offset.m4543constructorimpl((Float.floatToRawIntBits(intBitsToFloat) << 32) | (Float.floatToRawIntBits(intBitsToFloat2) & 4294967295L)));
        return Unit.INSTANCE;
    }
}
