package androidx.compose.p000ui.platform;

import androidx.compose.p000ui.focus.FocusDirection;
import kotlin.Metadata;
import kotlin.jvm.functions.Function1;
import kotlin.jvm.internal.FunctionReferenceImpl;

/* compiled from: AndroidComposeView.android.kt */
@Metadata(m218k = 3, m219mv = {1, 9, 0}, m221xi = 48)
/* loaded from: classes.dex */
/* synthetic */ class AndroidComposeView$focusOwner$3 extends FunctionReferenceImpl implements Function1<FocusDirection, Boolean> {
    AndroidComposeView$focusOwner$3(Object obj) {
        super(1, obj, AndroidComposeView.class, "onMoveFocusInChildren", "onMoveFocusInChildren-3ESFkO8(I)Z", 0);
    }

    @Override // kotlin.jvm.functions.Function1
    public /* bridge */ /* synthetic */ Boolean invoke(FocusDirection focusDirection) {
        return m6515invoke3ESFkO8(focusDirection.getValue());
    }

    /* renamed from: invoke-3ESFkO8, reason: not valid java name */
    public final Boolean m6515invoke3ESFkO8(int i) {
        boolean m6507onMoveFocusInChildren3ESFkO8;
        m6507onMoveFocusInChildren3ESFkO8 = ((AndroidComposeView) this.receiver).m6507onMoveFocusInChildren3ESFkO8(i);
        return Boolean.valueOf(m6507onMoveFocusInChildren3ESFkO8);
    }
}
