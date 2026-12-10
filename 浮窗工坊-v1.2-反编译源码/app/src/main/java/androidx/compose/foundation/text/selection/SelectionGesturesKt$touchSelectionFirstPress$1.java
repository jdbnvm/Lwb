package androidx.compose.foundation.text.selection;

import kotlin.Metadata;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.ContinuationImpl;
import kotlin.coroutines.jvm.internal.DebugMetadata;

/* compiled from: SelectionGestures.kt */
@Metadata(m218k = 3, m219mv = {1, 9, 0}, m221xi = 48)
@DebugMetadata(m227c = "androidx.compose.foundation.text.selection.SelectionGesturesKt", m228f = "SelectionGestures.kt", m229i = {0, 0, 0, 1, 1}, m230l = {238, 242}, m231m = "touchSelectionFirstPress", m232n = {"$this$touchSelectionFirstPress", "observer", "firstDown", "$this$touchSelectionFirstPress", "observer"}, m234s = {"L$0", "L$1", "L$2", "L$0", "L$1"})
/* loaded from: classes.dex */
final class SelectionGesturesKt$touchSelectionFirstPress$1 extends ContinuationImpl {
    Object L$0;
    Object L$1;
    Object L$2;
    int label;
    /* synthetic */ Object result;

    SelectionGesturesKt$touchSelectionFirstPress$1(Continuation<? super SelectionGesturesKt$touchSelectionFirstPress$1> continuation) {
        super(continuation);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object obj2;
        this.result = obj;
        this.label |= Integer.MIN_VALUE;
        obj2 = SelectionGesturesKt.touchSelectionFirstPress(null, null, null, this);
        return obj2;
    }
}
