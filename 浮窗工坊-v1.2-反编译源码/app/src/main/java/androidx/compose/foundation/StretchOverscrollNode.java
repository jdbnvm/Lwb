package androidx.compose.foundation;

import android.graphics.RecordingCanvas;
import android.graphics.RenderNode;
import android.widget.EdgeEffect;
import androidx.compose.p000ui.geometry.Size;
import androidx.compose.p000ui.graphics.AndroidCanvas_androidKt;
import androidx.compose.p000ui.graphics.Canvas;
import androidx.compose.p000ui.graphics.drawscope.ContentDrawScope;
import androidx.compose.p000ui.graphics.drawscope.DrawContext;
import androidx.compose.p000ui.graphics.layer.GraphicsLayer;
import androidx.compose.p000ui.node.DelegatableNode;
import androidx.compose.p000ui.node.DelegatingNode;
import androidx.compose.p000ui.node.DrawModifierNode;
import androidx.compose.p000ui.unit.Density;
import androidx.compose.p000ui.unit.LayoutDirection;
import kotlin.Metadata;
import kotlin.math.MathKt;

/* compiled from: AndroidOverscroll.android.kt */
@Metadata(m216d1 = {"\u0000T\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0004\n\u0002\u0010\u000b\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\b\n\u0002\u0010\u0007\n\u0002\b\u0004\n\u0002\u0010\u0002\n\u0002\u0018\u0002\n\u0000\b\u0003\u0018\u00002\u00020\u00012\u00020\u0002B\u001d\u0012\u0006\u0010\u0003\u001a\u00020\u0004\u0012\u0006\u0010\u0005\u001a\u00020\u0006\u0012\u0006\u0010\u0007\u001a\u00020\b¢\u0006\u0002\u0010\tJ\u001c\u0010\u000f\u001a\u00020\u00102\u0006\u0010\u0011\u001a\u00020\u00122\n\u0010\u0013\u001a\u00060\u0014j\u0002`\u0015H\u0002J\u001c\u0010\u0016\u001a\u00020\u00102\u0006\u0010\u0017\u001a\u00020\u00122\n\u0010\u0013\u001a\u00060\u0014j\u0002`\u0015H\u0002J\u001c\u0010\u0018\u001a\u00020\u00102\u0006\u0010\u0019\u001a\u00020\u00122\n\u0010\u0013\u001a\u00060\u0014j\u0002`\u0015H\u0002J\u001c\u0010\u001a\u001a\u00020\u00102\u0006\u0010\u001b\u001a\u00020\u00122\n\u0010\u0013\u001a\u00060\u0014j\u0002`\u0015H\u0002J$\u0010\u001c\u001a\u00020\u00102\u0006\u0010\u001d\u001a\u00020\u001e2\u0006\u0010\u001f\u001a\u00020\u00122\n\u0010\u0013\u001a\u00060\u0014j\u0002`\u0015H\u0002J\b\u0010 \u001a\u00020\u0010H\u0002J\b\u0010!\u001a\u00020\u0010H\u0002J\f\u0010\"\u001a\u00020#*\u00020$H\u0016R\u0010\u0010\n\u001a\u0004\u0018\u00010\u000bX\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010\u0007\u001a\u00020\bX\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\u0005\u001a\u00020\u0006X\u0082\u0004¢\u0006\u0002\n\u0000R\u0014\u0010\f\u001a\u00020\u000b8BX\u0082\u0004¢\u0006\u0006\u001a\u0004\b\r\u0010\u000e¨\u0006%"}, m217d2 = {"Landroidx/compose/foundation/StretchOverscrollNode;", "Landroidx/compose/ui/node/DelegatingNode;", "Landroidx/compose/ui/node/DrawModifierNode;", "pointerInputNode", "Landroidx/compose/ui/node/DelegatableNode;", "overscrollEffect", "Landroidx/compose/foundation/AndroidEdgeEffectOverscrollEffect;", "edgeEffectWrapper", "Landroidx/compose/foundation/EdgeEffectWrapper;", "(Landroidx/compose/ui/node/DelegatableNode;Landroidx/compose/foundation/AndroidEdgeEffectOverscrollEffect;Landroidx/compose/foundation/EdgeEffectWrapper;)V", "_renderNode", "Landroid/graphics/RenderNode;", "renderNode", "getRenderNode", "()Landroid/graphics/RenderNode;", "drawBottomStretch", "", "bottom", "Landroid/widget/EdgeEffect;", "canvas", "Landroid/graphics/Canvas;", "Landroidx/compose/ui/graphics/NativeCanvas;", "drawLeftStretch", "left", "drawRightStretch", "right", "drawTopStretch", "top", "drawWithRotation", "rotationDegrees", "", "edgeEffect", "shouldDrawHorizontalStretch", "shouldDrawVerticalStretch", "draw", "", "Landroidx/compose/ui/graphics/drawscope/ContentDrawScope;", "foundation_release"}, m218k = 1, m219mv = {1, 9, 0}, m221xi = 48)
/* loaded from: classes.dex */
final class StretchOverscrollNode extends DelegatingNode implements DrawModifierNode {
    private RenderNode _renderNode;
    private final EdgeEffectWrapper edgeEffectWrapper;
    private final AndroidEdgeEffectOverscrollEffect overscrollEffect;

    public StretchOverscrollNode(DelegatableNode delegatableNode, AndroidEdgeEffectOverscrollEffect androidEdgeEffectOverscrollEffect, EdgeEffectWrapper edgeEffectWrapper) {
        this.overscrollEffect = androidEdgeEffectOverscrollEffect;
        this.edgeEffectWrapper = edgeEffectWrapper;
        delegate(delegatableNode);
    }

    private final RenderNode getRenderNode() {
        RenderNode renderNode = this._renderNode;
        if (renderNode != null) {
            return renderNode;
        }
        RenderNode renderNode2 = new RenderNode("AndroidEdgeEffectOverscrollEffect");
        this._renderNode = renderNode2;
        return renderNode2;
    }

    /* JADX WARN: Removed duplicated region for block: B:36:0x014b  */
    /* JADX WARN: Removed duplicated region for block: B:39:0x015e  */
    /* JADX WARN: Removed duplicated region for block: B:49:0x0197  */
    /* JADX WARN: Removed duplicated region for block: B:52:0x01aa  */
    /* JADX WARN: Removed duplicated region for block: B:62:0x01e6  */
    /* JADX WARN: Removed duplicated region for block: B:65:0x01ee  */
    /* JADX WARN: Removed duplicated region for block: B:67:0x01f3  */
    /* JADX WARN: Removed duplicated region for block: B:83:0x01f0  */
    @Override // androidx.compose.p000ui.node.DrawModifierNode
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public void draw(ContentDrawScope contentDrawScope) {
        float f;
        boolean z;
        char c;
        float f2;
        ContentDrawScope contentDrawScope2;
        Canvas Canvas;
        Density density;
        LayoutDirection layoutDirection;
        Canvas canvas;
        long mo5264getSizeNHjbRc;
        GraphicsLayer graphicsLayer;
        float f3;
        float f4;
        this.overscrollEffect.m588updateSizeuvyYCjk$foundation_release(contentDrawScope.mo5343getSizeNHjbRc());
        android.graphics.Canvas nativeCanvas = AndroidCanvas_androidKt.getNativeCanvas(contentDrawScope.getDrawContext().getCanvas());
        this.overscrollEffect.getRedrawSignal$foundation_release().getValue();
        if (Size.m4622isEmptyimpl(contentDrawScope.mo5343getSizeNHjbRc())) {
            contentDrawScope.drawContent();
            return;
        }
        if (!nativeCanvas.isHardwareAccelerated()) {
            this.edgeEffectWrapper.finishAll();
            contentDrawScope.drawContent();
            return;
        }
        float f5 = contentDrawScope.mo749toPx0680j_4(ClipScrollableContainerKt.getMaxSupportedElevation());
        EdgeEffectWrapper edgeEffectWrapper = this.edgeEffectWrapper;
        boolean shouldDrawVerticalStretch = shouldDrawVerticalStretch();
        boolean shouldDrawHorizontalStretch = shouldDrawHorizontalStretch();
        if (shouldDrawVerticalStretch) {
            if (shouldDrawHorizontalStretch) {
                getRenderNode().setPosition(0, 0, nativeCanvas.getWidth(), nativeCanvas.getHeight());
            } else {
                getRenderNode().setPosition(0, 0, nativeCanvas.getWidth() + (MathKt.roundToInt(f5) << 1), nativeCanvas.getHeight());
            }
        } else if (shouldDrawHorizontalStretch) {
            getRenderNode().setPosition(0, 0, nativeCanvas.getWidth(), nativeCanvas.getHeight() + (MathKt.roundToInt(f5) << 1));
        } else {
            contentDrawScope.drawContent();
            return;
        }
        RecordingCanvas beginRecording = getRenderNode().beginRecording();
        if (edgeEffectWrapper.isLeftNegationStretched()) {
            EdgeEffect orCreateLeftEffectNegation = edgeEffectWrapper.getOrCreateLeftEffectNegation();
            drawRightStretch(orCreateLeftEffectNegation, beginRecording);
            orCreateLeftEffectNegation.finish();
        }
        if (edgeEffectWrapper.isLeftAnimating()) {
            EdgeEffect orCreateLeftEffect = edgeEffectWrapper.getOrCreateLeftEffect();
            z = drawLeftStretch(orCreateLeftEffect, beginRecording);
            if (edgeEffectWrapper.isLeftStretched()) {
                f = 1.0f;
                EdgeEffectCompat.INSTANCE.onPullDistanceCompat(edgeEffectWrapper.getOrCreateLeftEffectNegation(), EdgeEffectCompat.INSTANCE.getDistanceCompat(orCreateLeftEffect), 1.0f - Float.intBitsToFloat((int) (this.overscrollEffect.m587displacementF1C5BW0$foundation_release() & 4294967295L)));
            } else {
                f = 1.0f;
            }
        } else {
            f = 1.0f;
            z = false;
        }
        if (edgeEffectWrapper.isTopNegationStretched()) {
            EdgeEffect orCreateTopEffectNegation = edgeEffectWrapper.getOrCreateTopEffectNegation();
            drawBottomStretch(orCreateTopEffectNegation, beginRecording);
            orCreateTopEffectNegation.finish();
        }
        try {
            try {
                if (edgeEffectWrapper.isTopAnimating()) {
                    EdgeEffect orCreateTopEffect = edgeEffectWrapper.getOrCreateTopEffect();
                    z = drawTopStretch(orCreateTopEffect, beginRecording) || z;
                    if (edgeEffectWrapper.isTopStretched()) {
                        c = ' ';
                        EdgeEffectCompat.INSTANCE.onPullDistanceCompat(edgeEffectWrapper.getOrCreateTopEffectNegation(), EdgeEffectCompat.INSTANCE.getDistanceCompat(orCreateTopEffect), Float.intBitsToFloat((int) (this.overscrollEffect.m587displacementF1C5BW0$foundation_release() >> 32)));
                        if (edgeEffectWrapper.isRightNegationStretched()) {
                            EdgeEffect orCreateRightEffectNegation = edgeEffectWrapper.getOrCreateRightEffectNegation();
                            drawLeftStretch(orCreateRightEffectNegation, beginRecording);
                            orCreateRightEffectNegation.finish();
                        }
                        if (edgeEffectWrapper.isRightAnimating()) {
                            EdgeEffect orCreateRightEffect = edgeEffectWrapper.getOrCreateRightEffect();
                            z = drawRightStretch(orCreateRightEffect, beginRecording) || z;
                            if (edgeEffectWrapper.isRightStretched()) {
                                EdgeEffectCompat.INSTANCE.onPullDistanceCompat(edgeEffectWrapper.getOrCreateRightEffectNegation(), EdgeEffectCompat.INSTANCE.getDistanceCompat(orCreateRightEffect), Float.intBitsToFloat((int) (this.overscrollEffect.m587displacementF1C5BW0$foundation_release() & 4294967295L)));
                            }
                        }
                        if (edgeEffectWrapper.isBottomNegationStretched()) {
                            EdgeEffect orCreateBottomEffectNegation = edgeEffectWrapper.getOrCreateBottomEffectNegation();
                            drawTopStretch(orCreateBottomEffectNegation, beginRecording);
                            orCreateBottomEffectNegation.finish();
                        }
                        if (edgeEffectWrapper.isBottomAnimating()) {
                            EdgeEffect orCreateBottomEffect = edgeEffectWrapper.getOrCreateBottomEffect();
                            boolean z2 = drawBottomStretch(orCreateBottomEffect, beginRecording) || z;
                            if (edgeEffectWrapper.isBottomStretched()) {
                                EdgeEffectCompat.INSTANCE.onPullDistanceCompat(edgeEffectWrapper.getOrCreateBottomEffectNegation(), EdgeEffectCompat.INSTANCE.getDistanceCompat(orCreateBottomEffect), f - Float.intBitsToFloat((int) (this.overscrollEffect.m587displacementF1C5BW0$foundation_release() >> c)));
                            }
                            z = z2;
                        }
                        if (z) {
                            this.overscrollEffect.invalidateOverscroll$foundation_release();
                        }
                        f2 = !shouldDrawHorizontalStretch ? 0.0f : f5;
                        if (shouldDrawVerticalStretch) {
                            f5 = 0.0f;
                        }
                        contentDrawScope2 = contentDrawScope;
                        LayoutDirection layoutDirection2 = contentDrawScope.getLayoutDirection();
                        Canvas = AndroidCanvas_androidKt.Canvas(beginRecording);
                        long j = contentDrawScope.mo5343getSizeNHjbRc();
                        density = contentDrawScope2.getDrawContext().getDensity();
                        layoutDirection = contentDrawScope2.getDrawContext().getLayoutDirection();
                        canvas = contentDrawScope2.getDrawContext().getCanvas();
                        mo5264getSizeNHjbRc = contentDrawScope2.getDrawContext().mo5264getSizeNHjbRc();
                        graphicsLayer = contentDrawScope2.getDrawContext().getGraphicsLayer();
                        DrawContext drawContext = contentDrawScope2.getDrawContext();
                        drawContext.setDensity(contentDrawScope);
                        drawContext.setLayoutDirection(layoutDirection2);
                        drawContext.setCanvas(Canvas);
                        drawContext.mo5265setSizeuvyYCjk(j);
                        drawContext.setGraphicsLayer(null);
                        Canvas.save();
                        contentDrawScope2.getDrawContext().getTransform().translate(f2, f5);
                        contentDrawScope.drawContent();
                        Canvas.restore();
                        DrawContext drawContext2 = contentDrawScope2.getDrawContext();
                        drawContext2.setDensity(density);
                        drawContext2.setLayoutDirection(layoutDirection);
                        drawContext2.setCanvas(canvas);
                        drawContext2.mo5265setSizeuvyYCjk(mo5264getSizeNHjbRc);
                        drawContext2.setGraphicsLayer(graphicsLayer);
                        getRenderNode().endRecording();
                        int save = nativeCanvas.save();
                        nativeCanvas.translate(f3, f4);
                        nativeCanvas.drawRenderNode(getRenderNode());
                        nativeCanvas.restoreToCount(save);
                        return;
                    }
                }
                contentDrawScope.drawContent();
                Canvas.restore();
                DrawContext drawContext22 = contentDrawScope2.getDrawContext();
                drawContext22.setDensity(density);
                drawContext22.setLayoutDirection(layoutDirection);
                drawContext22.setCanvas(canvas);
                drawContext22.mo5265setSizeuvyYCjk(mo5264getSizeNHjbRc);
                drawContext22.setGraphicsLayer(graphicsLayer);
                getRenderNode().endRecording();
                int save2 = nativeCanvas.save();
                nativeCanvas.translate(f3, f4);
                nativeCanvas.drawRenderNode(getRenderNode());
                nativeCanvas.restoreToCount(save2);
                return;
            } finally {
                contentDrawScope2.getDrawContext().getTransform().translate(-f2, -f5);
            }
            contentDrawScope2.getDrawContext().getTransform().translate(f2, f5);
        } catch (Throwable th) {
            Canvas.restore();
            DrawContext drawContext3 = contentDrawScope2.getDrawContext();
            drawContext3.setDensity(density);
            drawContext3.setLayoutDirection(layoutDirection);
            drawContext3.setCanvas(canvas);
            drawContext3.mo5265setSizeuvyYCjk(mo5264getSizeNHjbRc);
            drawContext3.setGraphicsLayer(graphicsLayer);
            throw th;
        }
        c = ' ';
        if (edgeEffectWrapper.isRightNegationStretched()) {
        }
        if (edgeEffectWrapper.isRightAnimating()) {
        }
        if (edgeEffectWrapper.isBottomNegationStretched()) {
        }
        if (edgeEffectWrapper.isBottomAnimating()) {
        }
        if (z) {
        }
        if (!shouldDrawHorizontalStretch) {
        }
        if (shouldDrawVerticalStretch) {
        }
        contentDrawScope2 = contentDrawScope;
        LayoutDirection layoutDirection22 = contentDrawScope.getLayoutDirection();
        Canvas = AndroidCanvas_androidKt.Canvas(beginRecording);
        long j2 = contentDrawScope.mo5343getSizeNHjbRc();
        density = contentDrawScope2.getDrawContext().getDensity();
        layoutDirection = contentDrawScope2.getDrawContext().getLayoutDirection();
        canvas = contentDrawScope2.getDrawContext().getCanvas();
        mo5264getSizeNHjbRc = contentDrawScope2.getDrawContext().mo5264getSizeNHjbRc();
        graphicsLayer = contentDrawScope2.getDrawContext().getGraphicsLayer();
        DrawContext drawContext4 = contentDrawScope2.getDrawContext();
        drawContext4.setDensity(contentDrawScope);
        drawContext4.setLayoutDirection(layoutDirection22);
        drawContext4.setCanvas(Canvas);
        drawContext4.mo5265setSizeuvyYCjk(j2);
        drawContext4.setGraphicsLayer(null);
        Canvas.save();
    }

    private final boolean shouldDrawVerticalStretch() {
        EdgeEffectWrapper edgeEffectWrapper = this.edgeEffectWrapper;
        return edgeEffectWrapper.isTopAnimating() || edgeEffectWrapper.isTopNegationStretched() || edgeEffectWrapper.isBottomAnimating() || edgeEffectWrapper.isBottomNegationStretched();
    }

    private final boolean shouldDrawHorizontalStretch() {
        EdgeEffectWrapper edgeEffectWrapper = this.edgeEffectWrapper;
        return edgeEffectWrapper.isLeftAnimating() || edgeEffectWrapper.isLeftNegationStretched() || edgeEffectWrapper.isRightAnimating() || edgeEffectWrapper.isRightNegationStretched();
    }

    private final boolean drawLeftStretch(EdgeEffect left, android.graphics.Canvas canvas) {
        return drawWithRotation(270.0f, left, canvas);
    }

    private final boolean drawTopStretch(EdgeEffect top, android.graphics.Canvas canvas) {
        return drawWithRotation(0.0f, top, canvas);
    }

    private final boolean drawRightStretch(EdgeEffect right, android.graphics.Canvas canvas) {
        return drawWithRotation(90.0f, right, canvas);
    }

    private final boolean drawBottomStretch(EdgeEffect bottom, android.graphics.Canvas canvas) {
        return drawWithRotation(180.0f, bottom, canvas);
    }

    private final boolean drawWithRotation(float rotationDegrees, EdgeEffect edgeEffect, android.graphics.Canvas canvas) {
        if (rotationDegrees == 0.0f) {
            return edgeEffect.draw(canvas);
        }
        int save = canvas.save();
        canvas.rotate(rotationDegrees);
        boolean draw = edgeEffect.draw(canvas);
        canvas.restoreToCount(save);
        return draw;
    }
}
