package androidx.compose.foundation.text.input.internal.selection;

import kotlin.Metadata;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.ContinuationImpl;
import kotlin.coroutines.jvm.internal.DebugMetadata;

/* compiled from: TextFieldSelectionState.kt */
@Metadata(m218k = 3, m219mv = {1, 9, 0}, m221xi = 48)
@DebugMetadata(m227c = "androidx.compose.foundation.text.input.internal.selection.TextFieldSelectionState", m228f = "TextFieldSelectionState.kt", m229i = {0}, m230l = {1365}, m231m = "pasteAsPlainText", m232n = {"this"}, m234s = {"L$0"})
/* loaded from: classes.dex */
final class TextFieldSelectionState$pasteAsPlainText$1 extends ContinuationImpl {
    Object L$0;
    int label;
    /* synthetic */ Object result;
    final /* synthetic */ TextFieldSelectionState this$0;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    TextFieldSelectionState$pasteAsPlainText$1(TextFieldSelectionState textFieldSelectionState, Continuation<? super TextFieldSelectionState$pasteAsPlainText$1> continuation) {
        super(continuation);
        this.this$0 = textFieldSelectionState;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object pasteAsPlainText;
        this.result = obj;
        this.label |= Integer.MIN_VALUE;
        pasteAsPlainText = this.this$0.pasteAsPlainText(this);
        return pasteAsPlainText;
    }
}
