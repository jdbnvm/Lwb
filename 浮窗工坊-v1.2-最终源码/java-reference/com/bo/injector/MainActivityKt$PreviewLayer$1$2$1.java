package com.bo.injector;

import androidx.compose.foundation.gestures.DragGestureDetectorKt;
import androidx.compose.runtime.MutableState;
import androidx.compose.ui.geometry.Offset;
import androidx.compose.ui.input.pointer.PointerInputChange;
import androidx.compose.ui.input.pointer.PointerInputEventHandler;
import androidx.compose.ui.input.pointer.PointerInputScope;
import kotlin.Metadata;
import kotlin.Unit;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.jvm.functions.Function2;
import kotlin.jvm.internal.Intrinsics;

/* compiled from: MainActivity.kt */
@Metadata(k = 3, mv = {2, 4, 0}, xi = 1328)
/* loaded from: classes2.dex */
final class MainActivityKt$PreviewLayer$1$2$1 implements PointerInputEventHandler {
    final /* synthetic */ MutableState<Offset> $pos$delegate;

    MainActivityKt$PreviewLayer$1$2$1(MutableState<Offset> mutableState) {
        this.$pos$delegate = mutableState;
    }

    @Override // androidx.compose.ui.input.pointer.PointerInputEventHandler
    public final Object invoke(PointerInputScope pointerInputScope, Continuation<? super Unit> continuation) {
        final MutableState<Offset> mutableState = this.$pos$delegate;
        Object objDetectDragGestures$default = DragGestureDetectorKt.detectDragGestures$default(pointerInputScope, null, null, null, new Function2() { // from class: com.bo.injector.MainActivityKt$PreviewLayer$1$2$1$$ExternalSyntheticLambda0
            @Override // kotlin.jvm.functions.Function2
            public final Object invoke(Object obj, Object obj2) {
                return MainActivityKt$PreviewLayer$1$2$1.invoke$lambda$0(mutableState, (PointerInputChange) obj, (Offset) obj2);
            }
        }, continuation, 7, null);
        return objDetectDragGestures$default == IntrinsicsKt.getCOROUTINE_SUSPENDED() ? objDetectDragGestures$default : Unit.INSTANCE;
    }

    static final Unit invoke$lambda$0(MutableState mutableState, PointerInputChange change, Offset offset) {
        Intrinsics.checkNotNullParameter(change, "change");
        change.consume();
        float fIntBitsToFloat = Float.intBitsToFloat((int) (MainActivityKt.PreviewLayer$lambda$4(mutableState) >> 32)) + Float.intBitsToFloat((int) (offset.m4188unboximpl() >> 32));
        float fIntBitsToFloat2 = Float.intBitsToFloat((int) (MainActivityKt.PreviewLayer$lambda$4(mutableState) & 4294967295L)) + Float.intBitsToFloat((int) (offset.m4188unboximpl() & 4294967295L));
        MainActivityKt.PreviewLayer$lambda$5(mutableState, Offset.m4170constructorimpl((Float.floatToRawIntBits(fIntBitsToFloat) << 32) | (Float.floatToRawIntBits(fIntBitsToFloat2) & 4294967295L)));
        return Unit.INSTANCE;
    }
}
