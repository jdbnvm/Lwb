package androidx.compose.foundation;

import androidx.compose.p000ui.focus.FocusTargetModifierNodeKt;
import androidx.compose.p000ui.focus.Focusability;
import androidx.compose.p000ui.node.DelegatingNode;
import kotlin.Metadata;

/* compiled from: Focusable.kt */
@Metadata(m216d1 = {"\u0000\f\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\b\u0002\u0018\u00002\u00020\u0001B\u0005¢\u0006\u0002\u0010\u0002¨\u0006\u0003"}, m217d2 = {"Landroidx/compose/foundation/FocusGroupNode;", "Landroidx/compose/ui/node/DelegatingNode;", "()V", "foundation_release"}, m218k = 1, m219mv = {1, 9, 0}, m221xi = 48)
/* loaded from: classes.dex */
final class FocusGroupNode extends DelegatingNode {
    public FocusGroupNode() {
        delegate(FocusTargetModifierNodeKt.m4469FocusTargetModifierNodePYyLHbc$default(Focusability.INSTANCE.m4488getNeverLCbbffg(), null, 2, null));
    }
}
