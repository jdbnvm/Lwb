package androidx.compose.p000ui.spatial;

import androidx.compose.p000ui.geometry.Offset;
import androidx.compose.p000ui.node.DelegatableNode;
import androidx.compose.p000ui.node.DelegatableNodeKt;
import androidx.compose.p000ui.node.LayoutNode;
import androidx.compose.p000ui.node.NodeCoordinator;
import androidx.compose.p000ui.node.NodeKind;
import androidx.compose.p000ui.unit.IntOffset;
import androidx.compose.p000ui.unit.IntOffsetKt;
import kotlin.Metadata;

/* compiled from: ThrottledCallbacks.kt */
@Metadata(m216d1 = {"\u0000&\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\t\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0003\u001aF\u0010\u0000\u001a\u0004\u0018\u00010\u00012\u0006\u0010\u0002\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u00052\u0006\u0010\u0006\u001a\u00020\u00052\u0006\u0010\u0007\u001a\u00020\b2\u0006\u0010\t\u001a\u00020\b2\b\u0010\n\u001a\u0004\u0018\u00010\u000bH\u0000ø\u0001\u0000¢\u0006\u0004\b\f\u0010\r\u0082\u0002\u0007\n\u0005\b¡\u001e0\u0001¨\u0006\u000e"}, m217d2 = {"rectInfoFor", "Landroidx/compose/ui/spatial/RelativeLayoutBounds;", "node", "Landroidx/compose/ui/node/DelegatableNode;", "topLeft", "", "bottomRight", "windowOffset", "Landroidx/compose/ui/unit/IntOffset;", "screenOffset", "viewToWindowMatrix", "Landroidx/compose/ui/graphics/Matrix;", "rectInfoFor-Q-MZNJw", "(Landroidx/compose/ui/node/DelegatableNode;JJJJ[F)Landroidx/compose/ui/spatial/RelativeLayoutBounds;", "ui_release"}, m218k = 2, m219mv = {1, 9, 0}, m221xi = 48)
/* loaded from: classes.dex */
public final class ThrottledCallbacksKt {
    /* renamed from: rectInfoFor-Q-MZNJw, reason: not valid java name */
    public static final RelativeLayoutBounds m6650rectInfoForQMZNJw(DelegatableNode delegatableNode, long j, long j2, long j3, long j4, float[] fArr) {
        NodeCoordinator m6262requireCoordinator64DMado = DelegatableNodeKt.m6262requireCoordinator64DMado(delegatableNode, NodeKind.m6402constructorimpl(2));
        LayoutNode requireLayoutNode = DelegatableNodeKt.requireLayoutNode(delegatableNode);
        if (!requireLayoutNode.isPlaced()) {
            return null;
        }
        if (requireLayoutNode.getOuterCoordinator$ui_release() != m6262requireCoordinator64DMado) {
            long m7499constructorimpl = IntOffset.m7499constructorimpl(j);
            float m7505getXimpl = IntOffset.m7505getXimpl(m7499constructorimpl);
            float m7506getYimpl = IntOffset.m7506getYimpl(m7499constructorimpl);
            long m4543constructorimpl = Offset.m4543constructorimpl((Float.floatToRawIntBits(m7505getXimpl) << 32) | (Float.floatToRawIntBits(m7506getYimpl) & 4294967295L));
            long mo6148getSizeYbymL2g = m6262requireCoordinator64DMado.getCoordinates().mo6148getSizeYbymL2g();
            return new RelativeLayoutBounds(IntOffsetKt.m7522roundk4lQ0M(requireLayoutNode.getOuterCoordinator$ui_release().getCoordinates().mo6149localPositionOfR5De75A(m6262requireCoordinator64DMado, m4543constructorimpl)), IntOffset.m7499constructorimpl(((IntOffset.m7505getXimpl(r0) + ((int) (mo6148getSizeYbymL2g >> 32))) << 32) | ((IntOffset.m7506getYimpl(r0) + ((int) (mo6148getSizeYbymL2g & 4294967295L))) & 4294967295L)), j3, j4, fArr, delegatableNode, null);
        }
        return new RelativeLayoutBounds(j, j2, j3, j4, fArr, delegatableNode, null);
    }
}
