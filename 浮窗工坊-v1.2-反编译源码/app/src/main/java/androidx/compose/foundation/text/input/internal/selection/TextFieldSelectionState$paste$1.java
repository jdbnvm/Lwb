package androidx.compose.foundation.text.input.internal.selection;

import kotlin.Metadata;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.ContinuationImpl;
import kotlin.coroutines.jvm.internal.DebugMetadata;

/* compiled from: TextFieldSelectionState.kt */
@Metadata(m218k = 3, m219mv = {1, 9, 0}, m221xi = 48)
@DebugMetadata(m227c = "androidx.compose.foundation.text.input.internal.selection.TextFieldSelectionState", m228f = "TextFieldSelectionState.kt", m229i = {1, 1}, m230l = {1332, 1334, 1334}, m231m = "paste", m232n = {"this", "receiveContentConfiguration"}, m234s = {"L$0", "L$1"})
/* loaded from: classes.dex */
final class TextFieldSelectionState$paste$1 extends ContinuationImpl {
    Object L$0;
    Object L$1;
    int label;
    /* synthetic */ Object result;
    final /* synthetic */ TextFieldSelectionState this$0;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    TextFieldSelectionState$paste$1(TextFieldSelectionState textFieldSelectionState, Continuation<? super TextFieldSelectionState$paste$1> continuation) {
        super(continuation);
        this.this$0 = textFieldSelectionState;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        this.result = obj;
        this.label |= Integer.MIN_VALUE;
        return this.this$0.paste(this);
    }
}
