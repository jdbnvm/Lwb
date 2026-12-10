package androidx.compose.foundation;

import androidx.compose.p000ui.draw.CacheDrawModifierNode;
import androidx.compose.p000ui.draw.CacheDrawScope;
import androidx.compose.p000ui.draw.DrawModifierKt;
import androidx.compose.p000ui.draw.DrawResult;
import androidx.compose.p000ui.geometry.Offset;
import androidx.compose.p000ui.geometry.Rect;
import androidx.compose.p000ui.geometry.RoundRectKt;
import androidx.compose.p000ui.geometry.Size;
import androidx.compose.p000ui.graphics.BlendMode;
import androidx.compose.p000ui.graphics.Brush;
import androidx.compose.p000ui.graphics.Canvas;
import androidx.compose.p000ui.graphics.ClipOp;
import androidx.compose.p000ui.graphics.Color;
import androidx.compose.p000ui.graphics.ColorFilter;
import androidx.compose.p000ui.graphics.ImageBitmap;
import androidx.compose.p000ui.graphics.ImageBitmapConfig;
import androidx.compose.p000ui.graphics.ImageBitmapKt;
import androidx.compose.p000ui.graphics.Outline;
import androidx.compose.p000ui.graphics.Path;
import androidx.compose.p000ui.graphics.PathOperation;
import androidx.compose.p000ui.graphics.Shape;
import androidx.compose.p000ui.graphics.SolidColor;
import androidx.compose.p000ui.graphics.drawscope.CanvasDrawScope;
import androidx.compose.p000ui.graphics.drawscope.ContentDrawScope;
import androidx.compose.p000ui.graphics.drawscope.DrawContext;
import androidx.compose.p000ui.graphics.drawscope.DrawScope;
import androidx.compose.p000ui.graphics.drawscope.Stroke;
import androidx.compose.p000ui.node.DelegatingNode;
import androidx.compose.p000ui.unit.C0723Dp;
import androidx.compose.p000ui.unit.Density;
import androidx.compose.p000ui.unit.IntSize;
import androidx.compose.p000ui.unit.IntSizeKt;
import androidx.compose.p000ui.unit.LayoutDirection;
import com.reandroid.arsc.value.ResTableEntry;
import kotlin.Metadata;
import kotlin.NoWhenBranchMatchedException;
import kotlin.Unit;
import kotlin.jvm.functions.Function1;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;
import kotlin.jvm.internal.Ref;

/* compiled from: Border.kt */
@Metadata(m216d1 = {"\u0000^\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0007\n\u0002\u0018\u0002\n\u0002\b\f\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\u0007\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0003\b\u0000\u0018\u00002\u00020\u0001B\u001d\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u0012\u0006\u0010\u0006\u001a\u00020\u0007¢\u0006\u0002\u0010\bJ,\u0010\u001e\u001a\u00020\u001f*\u00020 2\u0006\u0010\f\u001a\u00020\u00052\u0006\u0010!\u001a\u00020\"2\u0006\u0010#\u001a\u00020$2\u0006\u0010%\u001a\u00020&H\u0002JF\u0010'\u001a\u00020\u001f*\u00020 2\u0006\u0010\f\u001a\u00020\u00052\u0006\u0010!\u001a\u00020(2\u0006\u0010)\u001a\u00020*2\u0006\u0010+\u001a\u00020,2\u0006\u0010#\u001a\u00020$2\u0006\u0010%\u001a\u00020&H\u0002ø\u0001\u0000¢\u0006\u0004\b-\u0010.R\u0010\u0010\t\u001a\u0004\u0018\u00010\nX\u0082\u000e¢\u0006\u0002\n\u0000R$\u0010\f\u001a\u00020\u00052\u0006\u0010\u000b\u001a\u00020\u0005@FX\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b\r\u0010\u000e\"\u0004\b\u000f\u0010\u0010R\u000e\u0010\u0011\u001a\u00020\u0012X\u0082\u0004¢\u0006\u0002\n\u0000R$\u0010\u0013\u001a\u00020\u00072\u0006\u0010\u000b\u001a\u00020\u0007@FX\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b\u0014\u0010\u0015\"\u0004\b\u0016\u0010\u0017R,\u0010\u0018\u001a\u00020\u00032\u0006\u0010\u000b\u001a\u00020\u0003@FX\u0086\u000eø\u0001\u0000ø\u0001\u0001¢\u0006\u0010\n\u0002\u0010\u001d\u001a\u0004\b\u0019\u0010\u001a\"\u0004\b\u001b\u0010\u001c\u0082\u0002\u000b\n\u0005\b¡\u001e0\u0001\n\u0002\b!¨\u0006/"}, m217d2 = {"Landroidx/compose/foundation/BorderModifierNode;", "Landroidx/compose/ui/node/DelegatingNode;", "widthParameter", "Landroidx/compose/ui/unit/Dp;", "brushParameter", "Landroidx/compose/ui/graphics/Brush;", "shapeParameter", "Landroidx/compose/ui/graphics/Shape;", "(FLandroidx/compose/ui/graphics/Brush;Landroidx/compose/ui/graphics/Shape;Lkotlin/jvm/internal/DefaultConstructorMarker;)V", "borderCache", "Landroidx/compose/foundation/BorderCache;", ResTableEntry.NAME_value, "brush", "getBrush", "()Landroidx/compose/ui/graphics/Brush;", "setBrush", "(Landroidx/compose/ui/graphics/Brush;)V", "drawWithCacheModifierNode", "Landroidx/compose/ui/draw/CacheDrawModifierNode;", "shape", "getShape", "()Landroidx/compose/ui/graphics/Shape;", "setShape", "(Landroidx/compose/ui/graphics/Shape;)V", "width", "getWidth-D9Ej5fM", "()F", "setWidth-0680j_4", "(F)V", "F", "drawGenericBorder", "Landroidx/compose/ui/draw/DrawResult;", "Landroidx/compose/ui/draw/CacheDrawScope;", "outline", "Landroidx/compose/ui/graphics/Outline$Generic;", "fillArea", "", "strokeWidth", "", "drawRoundRectBorder", "Landroidx/compose/ui/graphics/Outline$Rounded;", "topLeft", "Landroidx/compose/ui/geometry/Offset;", "borderSize", "Landroidx/compose/ui/geometry/Size;", "drawRoundRectBorder-JqoCqck", "(Landroidx/compose/ui/draw/CacheDrawScope;Landroidx/compose/ui/graphics/Brush;Landroidx/compose/ui/graphics/Outline$Rounded;JJZF)Landroidx/compose/ui/draw/DrawResult;", "foundation_release"}, m218k = 1, m219mv = {1, 9, 0}, m221xi = 48)
/* loaded from: classes.dex */
public final class BorderModifierNode extends DelegatingNode {
    public static final int $stable = 8;
    private BorderCache borderCache;
    private Brush brush;
    private final CacheDrawModifierNode drawWithCacheModifierNode;
    private Shape shape;
    private float width;

    public /* synthetic */ BorderModifierNode(float f, Brush brush, Shape shape, DefaultConstructorMarker defaultConstructorMarker) {
        this(f, brush, shape);
    }

    private BorderModifierNode(float f, Brush brush, Shape shape) {
        this.width = f;
        this.brush = brush;
        this.shape = shape;
        this.drawWithCacheModifierNode = (CacheDrawModifierNode) delegate(DrawModifierKt.CacheDrawModifierNode(new Function1<CacheDrawScope, DrawResult>() { // from class: androidx.compose.foundation.BorderModifierNode$drawWithCacheModifierNode$1
            {
                super(1);
            }

            @Override // kotlin.jvm.functions.Function1
            public final DrawResult invoke(CacheDrawScope cacheDrawScope) {
                DrawResult drawContentWithoutBorder;
                DrawResult m621drawRectBorderNsqcLGU;
                DrawResult m624drawRoundRectBorderJqoCqck;
                DrawResult drawGenericBorder;
                if (cacheDrawScope.mo749toPx0680j_4(BorderModifierNode.this.getWidth()) < 0.0f || Size.m4619getMinDimensionimpl(cacheDrawScope.m4412getSizeNHjbRc()) <= 0.0f) {
                    drawContentWithoutBorder = BorderKt.drawContentWithoutBorder(cacheDrawScope);
                    return drawContentWithoutBorder;
                }
                float min = Math.min(C0723Dp.m7382equalsimpl0(BorderModifierNode.this.getWidth(), C0723Dp.INSTANCE.m7395getHairlineD9Ej5fM()) ? 1.0f : (float) Math.ceil(cacheDrawScope.mo749toPx0680j_4(BorderModifierNode.this.getWidth())), (float) Math.ceil(Size.m4619getMinDimensionimpl(cacheDrawScope.m4412getSizeNHjbRc()) / 2.0f));
                float f2 = min / 2.0f;
                long m4543constructorimpl = Offset.m4543constructorimpl((Float.floatToRawIntBits(f2) << 32) | (Float.floatToRawIntBits(f2) & 4294967295L));
                long m4611constructorimpl = Size.m4611constructorimpl((Float.floatToRawIntBits(Float.intBitsToFloat((int) (cacheDrawScope.m4412getSizeNHjbRc() >> 32)) - min) << 32) | (Float.floatToRawIntBits(Float.intBitsToFloat((int) (cacheDrawScope.m4412getSizeNHjbRc() & 4294967295L)) - min) & 4294967295L));
                boolean z = 2.0f * min > Size.m4619getMinDimensionimpl(cacheDrawScope.m4412getSizeNHjbRc());
                Outline mo663createOutlinePq9zytI = BorderModifierNode.this.getShape().mo663createOutlinePq9zytI(cacheDrawScope.m4412getSizeNHjbRc(), cacheDrawScope.getLayoutDirection(), cacheDrawScope);
                if (mo663createOutlinePq9zytI instanceof Outline.Generic) {
                    BorderModifierNode borderModifierNode = BorderModifierNode.this;
                    drawGenericBorder = borderModifierNode.drawGenericBorder(cacheDrawScope, borderModifierNode.getBrush(), (Outline.Generic) mo663createOutlinePq9zytI, z, min);
                    return drawGenericBorder;
                }
                if (mo663createOutlinePq9zytI instanceof Outline.Rounded) {
                    BorderModifierNode borderModifierNode2 = BorderModifierNode.this;
                    m624drawRoundRectBorderJqoCqck = borderModifierNode2.m624drawRoundRectBorderJqoCqck(cacheDrawScope, borderModifierNode2.getBrush(), (Outline.Rounded) mo663createOutlinePq9zytI, m4543constructorimpl, m4611constructorimpl, z, min);
                    return m624drawRoundRectBorderJqoCqck;
                }
                if (!(mo663createOutlinePq9zytI instanceof Outline.Rectangle)) {
                    throw new NoWhenBranchMatchedException();
                }
                m621drawRectBorderNsqcLGU = BorderKt.m621drawRectBorderNsqcLGU(cacheDrawScope, BorderModifierNode.this.getBrush(), m4543constructorimpl, m4611constructorimpl, z, min);
                return m621drawRectBorderNsqcLGU;
            }
        }));
    }

    /* renamed from: getWidth-D9Ej5fM, reason: not valid java name and from getter */
    public final float getWidth() {
        return this.width;
    }

    /* renamed from: setWidth-0680j_4, reason: not valid java name */
    public final void m626setWidth0680j_4(float f) {
        if (C0723Dp.m7382equalsimpl0(this.width, f)) {
            return;
        }
        this.width = f;
        this.drawWithCacheModifierNode.invalidateDrawCache();
    }

    public final Brush getBrush() {
        return this.brush;
    }

    public final void setBrush(Brush brush) {
        if (Intrinsics.areEqual(this.brush, brush)) {
            return;
        }
        this.brush = brush;
        this.drawWithCacheModifierNode.invalidateDrawCache();
    }

    public final Shape getShape() {
        return this.shape;
    }

    public final void setShape(Shape shape) {
        if (Intrinsics.areEqual(this.shape, shape)) {
            return;
        }
        this.shape = shape;
        this.drawWithCacheModifierNode.invalidateDrawCache();
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Code restructure failed: missing block: B:22:0x00f7, code lost:
    
        if (androidx.compose.p000ui.graphics.ImageBitmapConfig.m5006equalsimpl(r8, r6 != null ? androidx.compose.p000ui.graphics.ImageBitmapConfig.m5004boximpl(r6.mo4659getConfig_sVssgQ()) : null) != false) goto L26;
     */
    /* JADX WARN: Type inference failed for: r11v4, types: [T, androidx.compose.ui.graphics.ImageBitmap] */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public final DrawResult drawGenericBorder(CacheDrawScope cacheDrawScope, final Brush brush, final Outline.Generic generic, boolean z, float f) {
        int m5012getArgb8888_sVssgQ;
        ColorFilter colorFilter;
        float f2;
        float f3;
        DrawContext drawContext;
        long j;
        if (z) {
            return cacheDrawScope.onDrawWithContent(new Function1<ContentDrawScope, Unit>() { // from class: androidx.compose.foundation.BorderModifierNode$drawGenericBorder$1
                /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                {
                    super(1);
                }

                @Override // kotlin.jvm.functions.Function1
                public /* bridge */ /* synthetic */ Unit invoke(ContentDrawScope contentDrawScope) {
                    invoke2(contentDrawScope);
                    return Unit.INSTANCE;
                }

                /* renamed from: invoke, reason: avoid collision after fix types in other method */
                public final void invoke2(ContentDrawScope contentDrawScope) {
                    contentDrawScope.drawContent();
                    DrawScope.m5332drawPathGBMwjPU$default(contentDrawScope, Outline.Generic.this.getPath(), brush, 0.0f, null, null, 0, 60, null);
                }
            });
        }
        if (brush instanceof SolidColor) {
            m5012getArgb8888_sVssgQ = ImageBitmapConfig.INSTANCE.m5011getAlpha8_sVssgQ();
            colorFilter = ColorFilter.Companion.m4833tintxETnrds$default(ColorFilter.INSTANCE, Color.m4791copywmQWz5c$default(((SolidColor) brush).getValue(), 1.0f, 0.0f, 0.0f, 0.0f, 14, null), 0, 2, null);
        } else {
            m5012getArgb8888_sVssgQ = ImageBitmapConfig.INSTANCE.m5012getArgb8888_sVssgQ();
            colorFilter = null;
        }
        int i = m5012getArgb8888_sVssgQ;
        final Rect bounds = generic.getPath().getBounds();
        BorderCache borderCache = this.borderCache;
        if (borderCache == null) {
            BorderCache borderCache2 = new BorderCache(null, null, null, null, 15, null);
            this.borderCache = borderCache2;
            borderCache = borderCache2;
        }
        Intrinsics.checkNotNull(borderCache);
        Path obtainPath = borderCache.obtainPath();
        obtainPath.reset();
        Path.addRect$default(obtainPath, bounds, null, 2, null);
        obtainPath.mo4684opN5in7k0(obtainPath, generic.getPath(), PathOperation.INSTANCE.m5084getDifferenceb3I0S0c());
        final Ref.ObjectRef objectRef = new Ref.ObjectRef();
        final long m7543constructorimpl = IntSize.m7543constructorimpl((((int) Math.ceil(bounds.getRight() - bounds.getLeft())) << 32) | (((int) Math.ceil(bounds.getBottom() - bounds.getTop())) & 4294967295L));
        BorderCache borderCache3 = this.borderCache;
        Intrinsics.checkNotNull(borderCache3);
        ImageBitmap imageBitmap = borderCache3.imageBitmap;
        Canvas canvas = borderCache3.canvas;
        ImageBitmapConfig m5004boximpl = imageBitmap != null ? ImageBitmapConfig.m5004boximpl(imageBitmap.mo4659getConfig_sVssgQ()) : null;
        boolean z2 = false;
        if (!(m5004boximpl == null ? false : ImageBitmapConfig.m5007equalsimpl0(m5004boximpl.m5010unboximpl(), ImageBitmapConfig.INSTANCE.m5012getArgb8888_sVssgQ()))) {
        }
        z2 = true;
        if (imageBitmap == null || canvas == null || Float.intBitsToFloat((int) (cacheDrawScope.m4412getSizeNHjbRc() >> 32)) > imageBitmap.getWidth() || Float.intBitsToFloat((int) (cacheDrawScope.m4412getSizeNHjbRc() & 4294967295L)) > imageBitmap.getHeight() || !z2) {
            imageBitmap = ImageBitmapKt.m5017ImageBitmapx__hDU$default((int) (m7543constructorimpl >> 32), (int) (m7543constructorimpl & 4294967295L), i, false, null, 24, null);
            borderCache3.imageBitmap = imageBitmap;
            canvas = androidx.compose.p000ui.graphics.CanvasKt.Canvas(imageBitmap);
            borderCache3.canvas = canvas;
        }
        ?? r11 = imageBitmap;
        Canvas canvas2 = canvas;
        CanvasDrawScope canvasDrawScope = borderCache3.canvasDrawScope;
        if (canvasDrawScope == null) {
            canvasDrawScope = new CanvasDrawScope();
            borderCache3.canvasDrawScope = canvasDrawScope;
        }
        CanvasDrawScope canvasDrawScope2 = canvasDrawScope;
        long m7560toSizeozmzZPI = IntSizeKt.m7560toSizeozmzZPI(m7543constructorimpl);
        LayoutDirection layoutDirection = cacheDrawScope.getLayoutDirection();
        CanvasDrawScope.DrawParams drawParams = canvasDrawScope2.getDrawParams();
        Density density = drawParams.getDensity();
        LayoutDirection layoutDirection2 = drawParams.getLayoutDirection();
        Canvas canvas3 = drawParams.getCanvas();
        long size = drawParams.getSize();
        CanvasDrawScope.DrawParams drawParams2 = canvasDrawScope2.getDrawParams();
        drawParams2.setDensity(cacheDrawScope);
        drawParams2.setLayoutDirection(layoutDirection);
        drawParams2.setCanvas(canvas2);
        drawParams2.m5263setSizeuvyYCjk(m7560toSizeozmzZPI);
        canvas2.save();
        CanvasDrawScope canvasDrawScope3 = canvasDrawScope2;
        DrawScope.m5337drawRectnJ9OG0$default(canvasDrawScope3, Color.INSTANCE.m4818getBlack0d7_KjU(), 0L, m7560toSizeozmzZPI, 0.0f, null, null, BlendMode.INSTANCE.m4707getClear0nO6VwU(), 58, null);
        float f4 = -bounds.getLeft();
        float f5 = -bounds.getTop();
        canvasDrawScope3.getDrawContext().getTransform().translate(f4, f5);
        try {
            f2 = f4;
            f3 = f5;
            final ColorFilter colorFilter2 = colorFilter;
            try {
                DrawScope.m5332drawPathGBMwjPU$default(canvasDrawScope3, generic.getPath(), brush, 0.0f, new Stroke(f * 2.0f, 0.0f, 0, 0, null, 30, null), null, 0, 52, null);
                float intBitsToFloat = (Float.intBitsToFloat((int) (canvasDrawScope3.mo5343getSizeNHjbRc() >> 32)) + 1.0f) / Float.intBitsToFloat((int) (canvasDrawScope3.mo5343getSizeNHjbRc() >> 32));
                float intBitsToFloat2 = (Float.intBitsToFloat((int) (canvasDrawScope3.mo5343getSizeNHjbRc() & 4294967295L)) + 1.0f) / Float.intBitsToFloat((int) (canvasDrawScope3.mo5343getSizeNHjbRc() & 4294967295L));
                long mo5342getCenterF1C5BW0 = canvasDrawScope3.mo5342getCenterF1C5BW0();
                DrawContext drawContext2 = canvasDrawScope3.getDrawContext();
                long mo5264getSizeNHjbRc = drawContext2.mo5264getSizeNHjbRc();
                drawContext2.getCanvas().save();
                try {
                    drawContext2.getTransform().mo5271scale0AR0LA0(intBitsToFloat, intBitsToFloat2, mo5342getCenterF1C5BW0);
                    j = mo5264getSizeNHjbRc;
                    try {
                        DrawScope.m5332drawPathGBMwjPU$default(canvasDrawScope3, obtainPath, brush, 0.0f, null, null, BlendMode.INSTANCE.m4707getClear0nO6VwU(), 28, null);
                        drawContext2.getCanvas().restore();
                        drawContext2.mo5265setSizeuvyYCjk(j);
                        canvasDrawScope3.getDrawContext().getTransform().translate(-f2, -f3);
                        canvas2.restore();
                        CanvasDrawScope.DrawParams drawParams3 = canvasDrawScope2.getDrawParams();
                        drawParams3.setDensity(density);
                        drawParams3.setLayoutDirection(layoutDirection2);
                        drawParams3.setCanvas(canvas3);
                        drawParams3.m5263setSizeuvyYCjk(size);
                        r11.prepareToDraw();
                        objectRef.element = r11;
                        return cacheDrawScope.onDrawWithContent(new Function1<ContentDrawScope, Unit>() { // from class: androidx.compose.foundation.BorderModifierNode$drawGenericBorder$3
                            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                            {
                                super(1);
                            }

                            @Override // kotlin.jvm.functions.Function1
                            public /* bridge */ /* synthetic */ Unit invoke(ContentDrawScope contentDrawScope) {
                                invoke2(contentDrawScope);
                                return Unit.INSTANCE;
                            }

                            /* renamed from: invoke, reason: avoid collision after fix types in other method */
                            public final void invoke2(ContentDrawScope contentDrawScope) {
                                float f6;
                                contentDrawScope.drawContent();
                                ContentDrawScope contentDrawScope2 = contentDrawScope;
                                float left = Rect.this.getLeft();
                                float top = Rect.this.getTop();
                                Ref.ObjectRef<ImageBitmap> objectRef2 = objectRef;
                                long j2 = m7543constructorimpl;
                                ColorFilter colorFilter3 = colorFilter2;
                                contentDrawScope2.getDrawContext().getTransform().translate(left, top);
                                try {
                                } catch (Throwable th) {
                                    th = th;
                                    f6 = top;
                                }
                                try {
                                    DrawScope.m5326drawImageAZ2fEMs$default(contentDrawScope2, objectRef2.element, 0L, j2, 0L, 0L, 0.0f, null, colorFilter3, 0, 0, 890, null);
                                    contentDrawScope2.getDrawContext().getTransform().translate(-left, -top);
                                } catch (Throwable th2) {
                                    th = th2;
                                    left = left;
                                    f6 = top;
                                    contentDrawScope2.getDrawContext().getTransform().translate(-left, -f6);
                                    throw th;
                                }
                            }
                        });
                    } catch (Throwable th) {
                        th = th;
                        drawContext = drawContext2;
                        drawContext.getCanvas().restore();
                        drawContext.mo5265setSizeuvyYCjk(j);
                        throw th;
                    }
                } catch (Throwable th2) {
                    th = th2;
                    drawContext = drawContext2;
                    j = mo5264getSizeNHjbRc;
                }
            } catch (Throwable th3) {
                th = th3;
                canvasDrawScope3.getDrawContext().getTransform().translate(-f2, -f3);
                throw th;
            }
        } catch (Throwable th4) {
            th = th4;
            f2 = f4;
            f3 = f5;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* renamed from: drawRoundRectBorder-JqoCqck, reason: not valid java name */
    public final DrawResult m624drawRoundRectBorderJqoCqck(CacheDrawScope cacheDrawScope, final Brush brush, Outline.Rounded rounded, final long j, final long j2, final boolean z, final float f) {
        final Path createRoundRectPath;
        if (RoundRectKt.isSimple(rounded.getRoundRect())) {
            final long m4601getTopLeftCornerRadiuskKHJgLs = rounded.getRoundRect().m4601getTopLeftCornerRadiuskKHJgLs();
            final float f2 = f / 2.0f;
            final Stroke stroke = new Stroke(f, 0.0f, 0, 0, null, 30, null);
            return cacheDrawScope.onDrawWithContent(new Function1<ContentDrawScope, Unit>() { // from class: androidx.compose.foundation.BorderModifierNode$drawRoundRectBorder$1
                /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                {
                    super(1);
                }

                @Override // kotlin.jvm.functions.Function1
                public /* bridge */ /* synthetic */ Unit invoke(ContentDrawScope contentDrawScope) {
                    invoke2(contentDrawScope);
                    return Unit.INSTANCE;
                }

                /* renamed from: invoke, reason: avoid collision after fix types in other method */
                public final void invoke2(ContentDrawScope contentDrawScope) {
                    long m622shrinkKibmq7A;
                    DrawContext drawContext;
                    long j3;
                    contentDrawScope.drawContent();
                    if (z) {
                        DrawScope.m5338drawRoundRectZuiqVtQ$default(contentDrawScope, brush, 0L, 0L, m4601getTopLeftCornerRadiuskKHJgLs, 0.0f, null, null, 0, 246, null);
                        return;
                    }
                    float intBitsToFloat = Float.intBitsToFloat((int) (m4601getTopLeftCornerRadiuskKHJgLs >> 32));
                    float f3 = f2;
                    if (intBitsToFloat < f3) {
                        ContentDrawScope contentDrawScope2 = contentDrawScope;
                        float f4 = f;
                        float intBitsToFloat2 = Float.intBitsToFloat((int) (contentDrawScope.mo5343getSizeNHjbRc() >> 32)) - f;
                        float intBitsToFloat3 = Float.intBitsToFloat((int) (contentDrawScope.mo5343getSizeNHjbRc() & 4294967295L)) - f;
                        int m4780getDifferencertfAjoo = ClipOp.INSTANCE.m4780getDifferencertfAjoo();
                        Brush brush2 = brush;
                        long j4 = m4601getTopLeftCornerRadiuskKHJgLs;
                        DrawContext drawContext2 = contentDrawScope2.getDrawContext();
                        long mo5264getSizeNHjbRc = drawContext2.mo5264getSizeNHjbRc();
                        drawContext2.getCanvas().save();
                        try {
                            drawContext2.getTransform().mo5267clipRectN_I0leg(f4, f4, intBitsToFloat2, intBitsToFloat3, m4780getDifferencertfAjoo);
                            drawContext = drawContext2;
                            j3 = mo5264getSizeNHjbRc;
                            try {
                                DrawScope.m5338drawRoundRectZuiqVtQ$default(contentDrawScope2, brush2, 0L, 0L, j4, 0.0f, null, null, 0, 246, null);
                                drawContext.getCanvas().restore();
                                drawContext.mo5265setSizeuvyYCjk(j3);
                            } catch (Throwable th) {
                                th = th;
                                drawContext.getCanvas().restore();
                                drawContext.mo5265setSizeuvyYCjk(j3);
                                throw th;
                            }
                        } catch (Throwable th2) {
                            th = th2;
                            drawContext = drawContext2;
                            j3 = mo5264getSizeNHjbRc;
                        }
                    } else {
                        Brush brush3 = brush;
                        long j5 = j;
                        long j6 = j2;
                        m622shrinkKibmq7A = BorderKt.m622shrinkKibmq7A(m4601getTopLeftCornerRadiuskKHJgLs, f3);
                        DrawScope.m5338drawRoundRectZuiqVtQ$default(contentDrawScope, brush3, j5, j6, m622shrinkKibmq7A, 0.0f, stroke, null, 0, 208, null);
                    }
                }
            });
        }
        BorderCache borderCache = this.borderCache;
        if (borderCache == null) {
            BorderCache borderCache2 = new BorderCache(null, null, null, null, 15, null);
            this.borderCache = borderCache2;
            borderCache = borderCache2;
        }
        Intrinsics.checkNotNull(borderCache);
        createRoundRectPath = BorderKt.createRoundRectPath(borderCache.obtainPath(), rounded.getRoundRect(), f, z);
        return cacheDrawScope.onDrawWithContent(new Function1<ContentDrawScope, Unit>() { // from class: androidx.compose.foundation.BorderModifierNode$drawRoundRectBorder$2
            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            {
                super(1);
            }

            @Override // kotlin.jvm.functions.Function1
            public /* bridge */ /* synthetic */ Unit invoke(ContentDrawScope contentDrawScope) {
                invoke2(contentDrawScope);
                return Unit.INSTANCE;
            }

            /* renamed from: invoke, reason: avoid collision after fix types in other method */
            public final void invoke2(ContentDrawScope contentDrawScope) {
                contentDrawScope.drawContent();
                DrawScope.m5332drawPathGBMwjPU$default(contentDrawScope, Path.this, brush, 0.0f, null, null, 0, 60, null);
            }
        });
    }
}
