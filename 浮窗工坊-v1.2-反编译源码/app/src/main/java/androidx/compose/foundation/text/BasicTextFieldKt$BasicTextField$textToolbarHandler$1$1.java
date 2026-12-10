package androidx.compose.foundation.text;

import androidx.compose.foundation.text.input.internal.selection.TextFieldSelectionState;
import androidx.compose.foundation.text.input.internal.selection.TextToolbarHandler;
import androidx.compose.foundation.text.input.internal.selection.TextToolbarState;
import androidx.compose.p000ui.geometry.Rect;
import androidx.compose.p000ui.platform.TextToolbar;
import androidx.compose.p000ui.platform.TextToolbarStatus;
import kotlin.Metadata;
import kotlin.ResultKt;
import kotlin.Unit;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.jvm.functions.Function0;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.CoroutineStart;

/* compiled from: BasicTextField.kt */
@Metadata(m216d1 = {"\u0000!\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002*\u0001\u0000\b\n\u0018\u00002\u00020\u0001J\b\u0010\u0002\u001a\u00020\u0003H\u0016J\u001e\u0010\u0004\u001a\u00020\u00032\u0006\u0010\u0005\u001a\u00020\u00062\u0006\u0010\u0007\u001a\u00020\bH\u0096@¢\u0006\u0002\u0010\t¨\u0006\n"}, m217d2 = {"androidx/compose/foundation/text/BasicTextFieldKt$BasicTextField$textToolbarHandler$1$1", "Landroidx/compose/foundation/text/input/internal/selection/TextToolbarHandler;", "hideTextToolbar", "", "showTextToolbar", "selectionState", "Landroidx/compose/foundation/text/input/internal/selection/TextFieldSelectionState;", "rect", "Landroidx/compose/ui/geometry/Rect;", "(Landroidx/compose/foundation/text/input/internal/selection/TextFieldSelectionState;Landroidx/compose/ui/geometry/Rect;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "foundation_release"}, m218k = 1, m219mv = {1, 9, 0}, m221xi = 48)
/* loaded from: classes.dex */
public final class BasicTextFieldKt$BasicTextField$textToolbarHandler$1$1 implements TextToolbarHandler {
    final /* synthetic */ CoroutineScope $coroutineScope;
    final /* synthetic */ TextToolbar $currentTextToolbar;

    BasicTextFieldKt$BasicTextField$textToolbarHandler$1$1(TextToolbar textToolbar, CoroutineScope coroutineScope) {
        this.$currentTextToolbar = textToolbar;
        this.$coroutineScope = coroutineScope;
    }

    /* JADX WARN: Removed duplicated region for block: B:13:0x008d  */
    /* JADX WARN: Removed duplicated region for block: B:16:0x009f  */
    /* JADX WARN: Removed duplicated region for block: B:19:0x00b1  */
    /* JADX WARN: Removed duplicated region for block: B:22:0x00c3  */
    /* JADX WARN: Removed duplicated region for block: B:26:0x00b3  */
    /* JADX WARN: Removed duplicated region for block: B:27:0x00a1  */
    /* JADX WARN: Removed duplicated region for block: B:28:0x008f  */
    /* JADX WARN: Removed duplicated region for block: B:31:0x0050  */
    /* JADX WARN: Removed duplicated region for block: B:8:0x0025  */
    @Override // androidx.compose.foundation.text.input.internal.selection.TextToolbarHandler
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public Object showTextToolbar(final TextFieldSelectionState textFieldSelectionState, Rect rect, Continuation<? super Unit> continuation) {
        C0273x4001b59 c0273x4001b59;
        int i;
        TextToolbar textToolbar;
        Function0<Unit> function0;
        final CoroutineScope coroutineScope;
        final TextFieldSelectionState textFieldSelectionState2;
        if (continuation instanceof C0273x4001b59) {
            c0273x4001b59 = (C0273x4001b59) continuation;
            if ((c0273x4001b59.label & Integer.MIN_VALUE) != 0) {
                c0273x4001b59.label -= Integer.MIN_VALUE;
                Object obj = c0273x4001b59.result;
                Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
                i = c0273x4001b59.label;
                if (i != 0) {
                    ResultKt.throwOnFailure(obj);
                    TextToolbar textToolbar2 = this.$currentTextToolbar;
                    final CoroutineScope coroutineScope2 = this.$coroutineScope;
                    boolean canCopy = textFieldSelectionState.canCopy();
                    final TextToolbarState textToolbarState = TextToolbarState.None;
                    Function0<Unit> function02 = !canCopy ? null : new Function0<Unit>() { // from class: androidx.compose.foundation.text.BasicTextFieldKt$BasicTextField$textToolbarHandler$1$1$showTextToolbar$lambda$5$$inlined$menuItem$1
                        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                        {
                            super(0);
                        }

                        @Override // kotlin.jvm.functions.Function0
                        public /* bridge */ /* synthetic */ Unit invoke() {
                            invoke2();
                            return Unit.INSTANCE;
                        }

                        /* renamed from: invoke, reason: avoid collision after fix types in other method */
                        public final void invoke2() {
                            BuildersKt__Builders_commonKt.launch$default(coroutineScope2, null, CoroutineStart.UNDISPATCHED, new C0274x857ff834(textFieldSelectionState, null), 1, null);
                            TextFieldSelectionState.this.updateTextToolbarState(textToolbarState);
                        }
                    };
                    c0273x4001b59.L$0 = coroutineScope2;
                    c0273x4001b59.L$1 = textFieldSelectionState;
                    c0273x4001b59.L$2 = textFieldSelectionState;
                    c0273x4001b59.L$3 = function02;
                    c0273x4001b59.L$4 = rect;
                    c0273x4001b59.L$5 = textToolbar2;
                    c0273x4001b59.label = 1;
                    Object canPaste = textFieldSelectionState.canPaste(c0273x4001b59);
                    if (canPaste == coroutine_suspended) {
                        return coroutine_suspended;
                    }
                    textToolbar = textToolbar2;
                    obj = canPaste;
                    function0 = function02;
                    coroutineScope = coroutineScope2;
                    textFieldSelectionState2 = textFieldSelectionState;
                } else {
                    if (i != 1) {
                        throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                    }
                    TextToolbar textToolbar3 = (TextToolbar) c0273x4001b59.L$5;
                    rect = (Rect) c0273x4001b59.L$4;
                    Function0<Unit> function03 = (Function0) c0273x4001b59.L$3;
                    TextFieldSelectionState textFieldSelectionState3 = (TextFieldSelectionState) c0273x4001b59.L$2;
                    textFieldSelectionState2 = (TextFieldSelectionState) c0273x4001b59.L$1;
                    coroutineScope = (CoroutineScope) c0273x4001b59.L$0;
                    ResultKt.throwOnFailure(obj);
                    textToolbar = textToolbar3;
                    function0 = function03;
                    textFieldSelectionState = textFieldSelectionState3;
                }
                Rect rect2 = rect;
                boolean booleanValue = ((Boolean) obj).booleanValue();
                final TextToolbarState textToolbarState2 = TextToolbarState.None;
                Function0<Unit> function04 = booleanValue ? null : new Function0<Unit>() { // from class: androidx.compose.foundation.text.BasicTextFieldKt$BasicTextField$textToolbarHandler$1$1$showTextToolbar$lambda$5$$inlined$menuItem$2
                    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                    {
                        super(0);
                    }

                    @Override // kotlin.jvm.functions.Function0
                    public /* bridge */ /* synthetic */ Unit invoke() {
                        invoke2();
                        return Unit.INSTANCE;
                    }

                    /* renamed from: invoke, reason: avoid collision after fix types in other method */
                    public final void invoke2() {
                        BuildersKt__Builders_commonKt.launch$default(coroutineScope, null, CoroutineStart.UNDISPATCHED, new C0275x857ffbf5(textFieldSelectionState2, null), 1, null);
                        TextFieldSelectionState.this.updateTextToolbarState(textToolbarState2);
                    }
                };
                boolean canCut = textFieldSelectionState2.canCut();
                final TextToolbarState textToolbarState3 = TextToolbarState.None;
                Function0<Unit> function05 = canCut ? null : new Function0<Unit>() { // from class: androidx.compose.foundation.text.BasicTextFieldKt$BasicTextField$textToolbarHandler$1$1$showTextToolbar$lambda$5$$inlined$menuItem$3
                    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                    {
                        super(0);
                    }

                    @Override // kotlin.jvm.functions.Function0
                    public /* bridge */ /* synthetic */ Unit invoke() {
                        invoke2();
                        return Unit.INSTANCE;
                    }

                    /* renamed from: invoke, reason: avoid collision after fix types in other method */
                    public final void invoke2() {
                        BuildersKt__Builders_commonKt.launch$default(coroutineScope, null, CoroutineStart.UNDISPATCHED, new C0276x857fffb6(textFieldSelectionState2, null), 1, null);
                        TextFieldSelectionState.this.updateTextToolbarState(textToolbarState3);
                    }
                };
                boolean canSelectAll = textFieldSelectionState2.canSelectAll();
                final TextToolbarState textToolbarState4 = TextToolbarState.Selection;
                Function0<Unit> function06 = canSelectAll ? null : new Function0<Unit>() { // from class: androidx.compose.foundation.text.BasicTextFieldKt$BasicTextField$textToolbarHandler$1$1$showTextToolbar$lambda$5$$inlined$menuItem$4
                    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                    {
                        super(0);
                    }

                    @Override // kotlin.jvm.functions.Function0
                    public /* bridge */ /* synthetic */ Unit invoke() {
                        invoke2();
                        return Unit.INSTANCE;
                    }

                    /* renamed from: invoke, reason: avoid collision after fix types in other method */
                    public final void invoke2() {
                        textFieldSelectionState2.selectAll();
                        TextFieldSelectionState.this.updateTextToolbarState(textToolbarState4);
                    }
                };
                boolean canAutofill = textFieldSelectionState2.canAutofill();
                final TextToolbarState textToolbarState5 = TextToolbarState.None;
                textToolbar.showMenu(rect2, function0, function04, function05, function06, canAutofill ? new Function0<Unit>() { // from class: androidx.compose.foundation.text.BasicTextFieldKt$BasicTextField$textToolbarHandler$1$1$showTextToolbar$lambda$5$$inlined$menuItem$5
                    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                    {
                        super(0);
                    }

                    @Override // kotlin.jvm.functions.Function0
                    public /* bridge */ /* synthetic */ Unit invoke() {
                        invoke2();
                        return Unit.INSTANCE;
                    }

                    /* renamed from: invoke, reason: avoid collision after fix types in other method */
                    public final void invoke2() {
                        textFieldSelectionState2.autofill();
                        TextFieldSelectionState.this.updateTextToolbarState(textToolbarState5);
                    }
                } : null);
                return Unit.INSTANCE;
            }
        }
        c0273x4001b59 = new C0273x4001b59(this, continuation);
        Object obj2 = c0273x4001b59.result;
        Object coroutine_suspended2 = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        i = c0273x4001b59.label;
        if (i != 0) {
        }
        Rect rect22 = rect;
        boolean booleanValue2 = ((Boolean) obj2).booleanValue();
        final TextToolbarState textToolbarState22 = TextToolbarState.None;
        if (booleanValue2) {
        }
        boolean canCut2 = textFieldSelectionState2.canCut();
        final TextToolbarState textToolbarState32 = TextToolbarState.None;
        if (canCut2) {
        }
        boolean canSelectAll2 = textFieldSelectionState2.canSelectAll();
        final TextToolbarState textToolbarState42 = TextToolbarState.Selection;
        if (canSelectAll2) {
        }
        boolean canAutofill2 = textFieldSelectionState2.canAutofill();
        final TextToolbarState textToolbarState52 = TextToolbarState.None;
        textToolbar.showMenu(rect22, function0, function04, function05, function06, canAutofill2 ? new Function0<Unit>() { // from class: androidx.compose.foundation.text.BasicTextFieldKt$BasicTextField$textToolbarHandler$1$1$showTextToolbar$lambda$5$$inlined$menuItem$5
            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            {
                super(0);
            }

            @Override // kotlin.jvm.functions.Function0
            public /* bridge */ /* synthetic */ Unit invoke() {
                invoke2();
                return Unit.INSTANCE;
            }

            /* renamed from: invoke, reason: avoid collision after fix types in other method */
            public final void invoke2() {
                textFieldSelectionState2.autofill();
                TextFieldSelectionState.this.updateTextToolbarState(textToolbarState52);
            }
        } : null);
        return Unit.INSTANCE;
    }

    @Override // androidx.compose.foundation.text.input.internal.selection.TextToolbarHandler
    public void hideTextToolbar() {
        if (this.$currentTextToolbar.getStatus() == TextToolbarStatus.Shown) {
            this.$currentTextToolbar.hide();
        }
    }
}
