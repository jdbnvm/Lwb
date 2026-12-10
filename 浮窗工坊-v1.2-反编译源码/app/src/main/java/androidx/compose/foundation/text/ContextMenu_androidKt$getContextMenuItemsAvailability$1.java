package androidx.compose.foundation.text;

import androidx.compose.foundation.text.input.internal.selection.TextFieldSelectionState;
import kotlin.Metadata;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.ContinuationImpl;
import kotlin.coroutines.jvm.internal.DebugMetadata;

/* compiled from: ContextMenu.android.kt */
@Metadata(m218k = 3, m219mv = {1, 9, 0}, m221xi = 48)
@DebugMetadata(m227c = "androidx.compose.foundation.text.ContextMenu_androidKt", m228f = "ContextMenu.android.kt", m229i = {0}, m230l = {154}, m231m = "getContextMenuItemsAvailability", m232n = {"$this$getContextMenuItemsAvailability"}, m234s = {"L$0"})
/* loaded from: classes.dex */
final class ContextMenu_androidKt$getContextMenuItemsAvailability$1 extends ContinuationImpl {
    Object L$0;
    boolean Z$0;
    int label;
    /* synthetic */ Object result;

    ContextMenu_androidKt$getContextMenuItemsAvailability$1(Continuation<? super ContextMenu_androidKt$getContextMenuItemsAvailability$1> continuation) {
        super(continuation);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        this.result = obj;
        this.label |= Integer.MIN_VALUE;
        return ContextMenu_androidKt.getContextMenuItemsAvailability((TextFieldSelectionState) null, this);
    }
}
