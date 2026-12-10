package androidx.compose.foundation.lazy.staggeredgrid;

import androidx.compose.foundation.lazy.layout.LazyLayoutMeasureScope;
import androidx.compose.foundation.lazy.layout.ObservableScopeInvalidator;
import androidx.compose.p000ui.graphics.GraphicsContext;
import androidx.compose.p000ui.layout.MeasureScope;
import androidx.compose.p000ui.layout.Placeable;
import androidx.compose.p000ui.unit.Constraints;
import androidx.compose.p000ui.unit.ConstraintsKt;
import androidx.compose.p000ui.unit.IntSize;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.List;
import kotlin.Metadata;
import kotlin.Unit;
import kotlin.collections.ArrayDeque;
import kotlin.collections.ArraysKt;
import kotlin.collections.CollectionsKt;
import kotlin.jvm.functions.Function0;
import kotlin.jvm.functions.Function1;
import kotlin.jvm.functions.Function2;
import kotlin.jvm.internal.Intrinsics;
import kotlin.math.MathKt;
import kotlin.ranges.RangesKt;
import kotlinx.coroutines.CoroutineScope;

/* compiled from: LazyStaggeredGridMeasure.kt */
@Metadata(m216d1 = {"\u0000®\u0001\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\b\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0010\u000e\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0005\n\u0002\u0010\u0011\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0015\n\u0002\b\u0010\n\u0002\u0018\u0002\n\u0002\b\u000b\n\u0002\u0018\u0002\n\u0002\b\u0005\n\u0002\u0018\u0002\n\u0002\b\u0006\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\u0005\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0006\u001a\u0017\u0010\u0004\u001a\u00020\u00052\f\u0010\u0006\u001a\b\u0012\u0004\u0012\u00020\b0\u0007H\u0082\b\u001a5\u0010\t\u001a\u0002H\n\"\u0004\b\u0000\u0010\n2\u0006\u0010\u000b\u001a\u00020\f2\u0017\u0010\r\u001a\u0013\u0012\u0004\u0012\u00020\f\u0012\u0004\u0012\u0002H\n0\u000e¢\u0006\u0002\b\u000fH\u0082\b¢\u0006\u0002\u0010\u0010\u001aR\u0010\u0011\u001a\b\u0012\u0004\u0012\u00020\u00130\u0012*\u00020\u00142\u0012\u0010\u0015\u001a\u000e\u0012\u0004\u0012\u00020\u0013\u0012\u0004\u0012\u00020\u00050\u000e2!\u0010\u0016\u001a\u001d\u0012\u0013\u0012\u00110\u0003¢\u0006\f\b\u0017\u0012\b\b\u0018\u0012\u0004\b\b(\u0019\u0012\u0004\u0012\u00020\u00010\u000e2\u0006\u0010\u001a\u001a\u00020\u0001H\u0082\b\u001aK\u0010\u001b\u001a\b\u0012\u0004\u0012\u00020\u00130\u0012*\u00020\u00142\u0012\u0010\u001c\u001a\u000e\u0012\n\u0012\b\u0012\u0004\u0012\u00020\u00130\u001e0\u001d2\u0006\u0010\u001f\u001a\u00020 2\u0006\u0010!\u001a\u00020\u00032\u0006\u0010\"\u001a\u00020\u00032\u0006\u0010#\u001a\u00020\u0003H\u0002¢\u0006\u0002\u0010$\u001a\u001d\u0010%\u001a\u00020\b*\u000e\u0012\n\u0012\b\u0012\u0004\u0012\u00020\u00130\u001e0\u001dH\u0002¢\u0006\u0002\u0010&\u001a\u001c\u0010'\u001a\u00020\u0005*\u00020\u00142\u0006\u0010(\u001a\u00020 2\u0006\u0010)\u001a\u00020\u0003H\u0002\u001a7\u0010*\u001a\u00020\u0005\"\u0004\b\u0000\u0010\n*\b\u0012\u0004\u0012\u0002H\n0\u00122\b\b\u0002\u0010+\u001a\u00020\u00012\u0012\u0010,\u001a\u000e\u0012\u0004\u0012\u0002H\n\u0012\u0004\u0012\u00020\u00050\u000eH\u0082\b\u001a\u001c\u0010-\u001a\u00020\u0003*\u00020\u00142\u0006\u0010.\u001a\u00020\u00032\u0006\u0010/\u001a\u00020\u0003H\u0002\u001a+\u00100\u001a\u00020\u0005*\u0002012\u0012\u0010\r\u001a\u000e\u0012\u0004\u0012\u00020\u0003\u0012\u0004\u0012\u00020\u00050\u000eH\u0082\bø\u0001\u0000¢\u0006\u0004\b2\u00103\u001a\f\u00104\u001a\u00020\u0003*\u00020 H\u0002\u001a2\u00105\u001a\u00020\u0003\"\u0004\b\u0000\u0010\n*\b\u0012\u0004\u0012\u0002H\n0\u001d2\u0012\u0010\r\u001a\u000e\u0012\u0004\u0012\u0002H\n\u0012\u0004\u0012\u00020\u00030\u000eH\u0082\b¢\u0006\u0002\u00106\u001a\u0016\u00107\u001a\u00020\u0003*\u00020 2\b\b\u0002\u00108\u001a\u00020\u0003H\u0000\u001aG\u00109\u001a\n\u0012\u0004\u0012\u00020\u0013\u0018\u00010\u0012*\u00020\u00142\u0006\u0010:\u001a\u00020\u00032\u0006\u0010;\u001a\u00020\u00032\u0006\u0010<\u001a\u00020\u00012\u0018\u0010\u0015\u001a\u0014\u0012\u0004\u0012\u00020\u0013\u0012\u0004\u0012\u00020\u0003\u0012\u0004\u0012\u00020\u00050=H\u0082\b\u001a\u001e\u0010>\u001a\u00020\u0003*\u00020 2\u0006\u0010?\u001a\u000201H\u0002ø\u0001\u0000¢\u0006\u0004\b@\u0010A\u001a,\u0010B\u001a\u00020C*\u00020\u00142\u0006\u0010D\u001a\u00020\u00032\u0006\u0010E\u001a\u00020 2\u0006\u0010F\u001a\u00020 2\u0006\u0010G\u001a\u00020\u0001H\u0002\u001a¦\u0001\u0010H\u001a\u00020C*\u00020\f2\u0006\u0010I\u001a\u00020J2\f\u0010K\u001a\b\u0012\u0004\u0012\u00020\u00030\u00122\u0006\u0010L\u001a\u00020M2\u0006\u0010N\u001a\u00020O2\u0006\u0010P\u001a\u00020Q2\u0006\u0010R\u001a\u00020\u00012\u0006\u0010S\u001a\u00020\u00012\u0006\u0010T\u001a\u00020U2\u0006\u0010V\u001a\u00020\u00032\u0006\u0010W\u001a\u00020\u00032\u0006\u0010X\u001a\u00020\u00032\u0006\u0010Y\u001a\u00020\u00032\u0006\u0010Z\u001a\u00020[2\u0006\u0010\\\u001a\u00020\u00012\u0006\u0010<\u001a\u00020\u00012\b\u0010]\u001a\u0004\u0018\u00010^2\u0006\u0010_\u001a\u00020`H\u0000ø\u0001\u0000¢\u0006\u0004\ba\u0010b\u001a\u0014\u0010c\u001a\u00020\u0005*\u00020 2\u0006\u0010d\u001a\u00020\u0003H\u0002\u001a!\u0010e\u001a\u00020 *\u00020 2\u0012\u0010\r\u001a\u000e\u0012\u0004\u0012\u00020\u0003\u0012\u0004\u0012\u00020\u00030\u000eH\u0082\b\"\u000e\u0010\u0000\u001a\u00020\u0001X\u0082T¢\u0006\u0002\n\u0000\"\u000e\u0010\u0002\u001a\u00020\u0003X\u0082T¢\u0006\u0002\n\u0000\u0082\u0002\u0007\n\u0005\b¡\u001e0\u0001¨\u0006f"}, m217d2 = {"DebugLoggingEnabled", "", "Unset", "", "debugLog", "", "message", "Lkotlin/Function0;", "", "withDebugLogging", "T", "scope", "Landroidx/compose/foundation/lazy/layout/LazyLayoutMeasureScope;", "block", "Lkotlin/Function1;", "Lkotlin/ExtensionFunctionType;", "(Landroidx/compose/foundation/lazy/layout/LazyLayoutMeasureScope;Lkotlin/jvm/functions/Function1;)Ljava/lang/Object;", "calculateExtraItems", "", "Landroidx/compose/foundation/lazy/staggeredgrid/LazyStaggeredGridMeasuredItem;", "Landroidx/compose/foundation/lazy/staggeredgrid/LazyStaggeredGridMeasureContext;", "position", "filter", "Lkotlin/ParameterName;", "name", "itemIndex", "beforeVisibleBounds", "calculateVisibleItems", "measuredItems", "", "Lkotlin/collections/ArrayDeque;", "itemScrollOffsets", "", "mainAxisLayoutSize", "minOffset", "maxOffset", "(Landroidx/compose/foundation/lazy/staggeredgrid/LazyStaggeredGridMeasureContext;[Lkotlin/collections/ArrayDeque;[IIII)Ljava/util/List;", "debugRender", "([Lkotlin/collections/ArrayDeque;)Ljava/lang/String;", "ensureIndicesInRange", "indices", "itemCount", "fastForEach", "reverse", "action", "findPreviousItemIndex", "item", "lane", "forEach", "Landroidx/compose/foundation/lazy/staggeredgrid/SpanRange;", "forEach-nIS5qE8", "(JLkotlin/jvm/functions/Function1;)V", "indexOfMaxValue", "indexOfMinBy", "([Ljava/lang/Object;Lkotlin/jvm/functions/Function1;)I", "indexOfMinValue", "minBound", "itemsRetainedForLookahead", "lastVisibleItemIndex", "itemsCount", "isLookingAhead", "Lkotlin/Function2;", "maxInRange", "indexRange", "maxInRange-jy6DScQ", "([IJ)I", "measure", "Landroidx/compose/foundation/lazy/staggeredgrid/LazyStaggeredGridMeasureResult;", "initialScrollDelta", "initialItemIndices", "initialItemOffsets", "canRestartMeasure", "measureStaggeredGrid", "state", "Landroidx/compose/foundation/lazy/staggeredgrid/LazyStaggeredGridState;", "pinnedItems", "itemProvider", "Landroidx/compose/foundation/lazy/staggeredgrid/LazyStaggeredGridItemProvider;", "resolvedSlots", "Landroidx/compose/foundation/lazy/staggeredgrid/LazyStaggeredGridSlots;", "constraints", "Landroidx/compose/ui/unit/Constraints;", "isVertical", "reverseLayout", "contentOffset", "Landroidx/compose/ui/unit/IntOffset;", "mainAxisAvailableSize", "mainAxisSpacing", "beforeContentPadding", "afterContentPadding", "coroutineScope", "Lkotlinx/coroutines/CoroutineScope;", "isInLookaheadScope", "approachLayoutInfo", "Landroidx/compose/foundation/lazy/staggeredgrid/LazyStaggeredGridLayoutInfo;", "graphicsContext", "Landroidx/compose/ui/graphics/GraphicsContext;", "measureStaggeredGrid-C6celF4", "(Landroidx/compose/foundation/lazy/layout/LazyLayoutMeasureScope;Landroidx/compose/foundation/lazy/staggeredgrid/LazyStaggeredGridState;Ljava/util/List;Landroidx/compose/foundation/lazy/staggeredgrid/LazyStaggeredGridItemProvider;Landroidx/compose/foundation/lazy/staggeredgrid/LazyStaggeredGridSlots;JZZJIIIILkotlinx/coroutines/CoroutineScope;ZZLandroidx/compose/foundation/lazy/staggeredgrid/LazyStaggeredGridLayoutInfo;Landroidx/compose/ui/graphics/GraphicsContext;)Landroidx/compose/foundation/lazy/staggeredgrid/LazyStaggeredGridMeasureResult;", "offsetBy", "delta", "transform", "foundation_release"}, m218k = 2, m219mv = {1, 9, 0}, m221xi = 48)
/* loaded from: classes.dex */
public final class LazyStaggeredGridMeasureKt {
    private static final boolean DebugLoggingEnabled = false;
    private static final int Unset = Integer.MIN_VALUE;

    private static final void debugLog(Function0<String> function0) {
    }

    private static final <T> T withDebugLogging(LazyLayoutMeasureScope lazyLayoutMeasureScope, Function1<? super LazyLayoutMeasureScope, ? extends T> function1) {
        return function1.invoke(lazyLayoutMeasureScope);
    }

    private static final String debugRender(ArrayDeque<LazyStaggeredGridMeasuredItem>[] arrayDequeArr) {
        return "";
    }

    /* renamed from: measureStaggeredGrid-C6celF4, reason: not valid java name */
    public static final LazyStaggeredGridMeasureResult m1316measureStaggeredGridC6celF4(LazyLayoutMeasureScope lazyLayoutMeasureScope, LazyStaggeredGridState lazyStaggeredGridState, List<Integer> list, LazyStaggeredGridItemProvider lazyStaggeredGridItemProvider, LazyStaggeredGridSlots lazyStaggeredGridSlots, long j, boolean z, boolean z2, long j2, int i, int i2, int i3, int i4, CoroutineScope coroutineScope, boolean z3, boolean z4, LazyStaggeredGridLayoutInfo lazyStaggeredGridLayoutInfo, GraphicsContext graphicsContext) {
        int i5;
        int m1315maxInRangejy6DScQ;
        LazyStaggeredGridMeasureContext lazyStaggeredGridMeasureContext = new LazyStaggeredGridMeasureContext(lazyStaggeredGridState, list, lazyStaggeredGridItemProvider, lazyStaggeredGridSlots, j, z, lazyLayoutMeasureScope, i, j2, i3, i4, z2, i2, coroutineScope, z3, z4, lazyStaggeredGridLayoutInfo, graphicsContext, null);
        int[] updateScrollPositionIfTheFirstItemWasMoved$foundation_release = lazyStaggeredGridState.updateScrollPositionIfTheFirstItemWasMoved$foundation_release(lazyStaggeredGridItemProvider, lazyStaggeredGridState.getScrollPosition().getIndices());
        int[] scrollOffsets = lazyStaggeredGridState.getScrollPosition().getScrollOffsets();
        if (updateScrollPositionIfTheFirstItemWasMoved$foundation_release.length != lazyStaggeredGridMeasureContext.getLaneCount()) {
            lazyStaggeredGridMeasureContext.getLaneInfo().reset();
            int laneCount = lazyStaggeredGridMeasureContext.getLaneCount();
            int[] iArr = new int[laneCount];
            int i6 = 0;
            while (i6 < laneCount) {
                if (i6 >= updateScrollPositionIfTheFirstItemWasMoved$foundation_release.length || (m1315maxInRangejy6DScQ = updateScrollPositionIfTheFirstItemWasMoved$foundation_release[i6]) == -1) {
                    m1315maxInRangejy6DScQ = i6 == 0 ? 0 : m1315maxInRangejy6DScQ(iArr, SpanRange.m1326constructorimpl(0, i6)) + 1;
                }
                iArr[i6] = m1315maxInRangejy6DScQ;
                lazyStaggeredGridMeasureContext.getLaneInfo().setLane(iArr[i6], i6);
                i6++;
            }
            updateScrollPositionIfTheFirstItemWasMoved$foundation_release = iArr;
        }
        if (scrollOffsets.length != lazyStaggeredGridMeasureContext.getLaneCount()) {
            int laneCount2 = lazyStaggeredGridMeasureContext.getLaneCount();
            int[] iArr2 = new int[laneCount2];
            int i7 = 0;
            while (i7 < laneCount2) {
                if (i7 < scrollOffsets.length) {
                    i5 = scrollOffsets[i7];
                } else {
                    i5 = i7 == 0 ? 0 : iArr2[i7 - 1];
                }
                iArr2[i7] = i5;
                i7++;
            }
            scrollOffsets = iArr2;
        }
        return measure(lazyStaggeredGridMeasureContext, Math.round(lazyStaggeredGridState.scrollToBeConsumed$foundation_release(z4)), updateScrollPositionIfTheFirstItemWasMoved$foundation_release, scrollOffsets, true);
    }

    /* JADX WARN: Code restructure failed: missing block: B:242:0x055e, code lost:
    
        if ((r1 != null ? r1.getIndex() : -1) > r15) goto L261;
     */
    /* JADX WARN: Code restructure failed: missing block: B:307:0x075a, code lost:
    
        if (r8[r1] < r7) goto L352;
     */
    /* JADX WARN: Code restructure failed: missing block: B:423:0x02ef, code lost:
    
        r6 = indexOfMinValue$default(r9, 0, 1, null);
        r7 = indexOfMaxValue(r28);
     */
    /* JADX WARN: Code restructure failed: missing block: B:424:0x02fa, code lost:
    
        if (r6 == r7) goto L148;
     */
    /* JADX WARN: Code restructure failed: missing block: B:426:0x0300, code lost:
    
        if (r9[r6] != r9[r7]) goto L147;
     */
    /* JADX WARN: Code restructure failed: missing block: B:427:0x0302, code lost:
    
        r6 = r7;
     */
    /* JADX WARN: Code restructure failed: missing block: B:428:0x0304, code lost:
    
        r1 = true;
     */
    /* JADX WARN: Code restructure failed: missing block: B:429:0x0305, code lost:
    
        r7 = r28[r6];
     */
    /* JADX WARN: Code restructure failed: missing block: B:430:0x0308, code lost:
    
        if (r7 != (-1)) goto L151;
     */
    /* JADX WARN: Code restructure failed: missing block: B:431:0x030a, code lost:
    
        r7 = r12;
     */
    /* JADX WARN: Code restructure failed: missing block: B:432:0x030b, code lost:
    
        r7 = findPreviousItemIndex(r0, r7, r6);
     */
    /* JADX WARN: Code restructure failed: missing block: B:433:0x030f, code lost:
    
        if (r7 >= 0) goto L167;
     */
    /* JADX WARN: Code restructure failed: missing block: B:434:0x0350, code lost:
    
        r11 = r27;
        r10 = r28;
        r25 = r1;
        r24 = r2;
        r1 = r0.m1311getSpanRangelOCCd4c(r0.getItemProvider(), r7, r6);
        r6 = r0.getLaneInfo();
        r30 = r12;
        r27 = r13;
        r12 = (int) (r1 & 4294967295L);
        r28 = r3;
        r13 = r4;
        r3 = (int) (r1 >> r18);
        r4 = r12 - r3;
     */
    /* JADX WARN: Code restructure failed: missing block: B:435:0x0374, code lost:
    
        if (r4 == 1) goto L170;
     */
    /* JADX WARN: Code restructure failed: missing block: B:436:0x0376, code lost:
    
        r15 = -2;
     */
    /* JADX WARN: Code restructure failed: missing block: B:437:0x0379, code lost:
    
        r6.setLane(r7, r15);
        r6 = r0.getMeasuredItemProvider().m1320getAndMeasurejy6DScQ(r7, r1);
        r1 = m1315maxInRangejy6DScQ(r9, r1);
     */
    /* JADX WARN: Code restructure failed: missing block: B:438:0x0389, code lost:
    
        if (r4 == 1) goto L174;
     */
    /* JADX WARN: Code restructure failed: missing block: B:439:0x038b, code lost:
    
        r2 = r0.getLaneInfo().getGaps(r7);
     */
    /* JADX WARN: Code restructure failed: missing block: B:441:0x0395, code lost:
    
        if (r3 >= r12) goto L500;
     */
    /* JADX WARN: Code restructure failed: missing block: B:443:0x0399, code lost:
    
        if (r9[r3] == r1) goto L179;
     */
    /* JADX WARN: Code restructure failed: missing block: B:444:0x039b, code lost:
    
        r25 = true;
     */
    /* JADX WARN: Code restructure failed: missing block: B:445:0x039d, code lost:
    
        r49[r3].addFirst(r6);
        r10[r3] = r7;
     */
    /* JADX WARN: Code restructure failed: missing block: B:446:0x03a4, code lost:
    
        if (r2 != null) goto L182;
     */
    /* JADX WARN: Code restructure failed: missing block: B:447:0x03a6, code lost:
    
        r4 = 0;
     */
    /* JADX WARN: Code restructure failed: missing block: B:449:0x03aa, code lost:
    
        r9[r3] = (r1 + r6.getMainAxisSizeWithSpacings()) + r4;
        r3 = r3 + 1;
     */
    /* JADX WARN: Code restructure failed: missing block: B:450:0x03a8, code lost:
    
        r4 = r2[r3];
     */
    /* JADX WARN: Code restructure failed: missing block: B:454:0x0394, code lost:
    
        r2 = null;
     */
    /* JADX WARN: Code restructure failed: missing block: B:455:0x0378, code lost:
    
        r15 = r3;
     */
    /* JADX WARN: Code restructure failed: missing block: B:457:0x0311, code lost:
    
        r10 = r28;
     */
    /* JADX WARN: Code restructure failed: missing block: B:458:0x0313, code lost:
    
        if (r1 != false) goto L157;
     */
    /* JADX WARN: Code restructure failed: missing block: B:460:0x0319, code lost:
    
        if (measure$lambda$43$misalignedStart(r10, r0, r9, r6) == false) goto L166;
     */
    /* JADX WARN: Code restructure failed: missing block: B:461:0x0346, code lost:
    
        r11 = r27;
        r24 = r2;
        r28 = r3;
        r30 = r12;
     */
    /* JADX WARN: Code restructure failed: missing block: B:470:0x031b, code lost:
    
        if (r50 == false) goto L166;
     */
    /* JADX WARN: Code restructure failed: missing block: B:471:0x031d, code lost:
    
        r0.getLaneInfo().reset();
        r1 = r10.length;
        r2 = new int[r1];
        r3 = 0;
     */
    /* JADX WARN: Code restructure failed: missing block: B:472:0x0328, code lost:
    
        if (r3 >= r1) goto L504;
     */
    /* JADX WARN: Code restructure failed: missing block: B:473:0x032a, code lost:
    
        r2[r3] = -1;
        r3 = r3 + 1;
     */
    /* JADX WARN: Code restructure failed: missing block: B:475:0x0331, code lost:
    
        r1 = r9.length;
        r3 = new int[r1];
        r4 = 0;
     */
    /* JADX WARN: Code restructure failed: missing block: B:476:0x0335, code lost:
    
        if (r4 >= r1) goto L505;
     */
    /* JADX WARN: Code restructure failed: missing block: B:477:0x0337, code lost:
    
        r3[r4] = r9[r6];
        r4 = r4 + 1;
     */
    /* JADX WARN: Code restructure failed: missing block: B:480:0x0345, code lost:
    
        return measure(r0, r27, r2, r3, false);
     */
    /* JADX WARN: Removed duplicated region for block: B:288:0x0712  */
    /* JADX WARN: Removed duplicated region for block: B:324:0x07ae  */
    /* JADX WARN: Removed duplicated region for block: B:327:0x07c7  */
    /* JADX WARN: Removed duplicated region for block: B:330:0x0823  */
    /* JADX WARN: Removed duplicated region for block: B:346:0x0895  */
    /* JADX WARN: Removed duplicated region for block: B:353:0x08a0 A[SYNTHETIC] */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    private static final LazyStaggeredGridMeasureResult measure(LazyStaggeredGridMeasureContext lazyStaggeredGridMeasureContext, int i, int[] iArr, int[] iArr2, boolean z) {
        char c;
        int i2;
        int i3;
        int i4;
        int i5;
        int i6;
        int[] iArr3;
        int i7;
        int[] iArr4;
        int i8;
        int i9;
        int i10;
        int i11;
        String str;
        int i12;
        int i13;
        int[] iArr5;
        boolean z2;
        int i14;
        int i15;
        int i16;
        int i17;
        String str2;
        int[] iArr6;
        float f;
        int m7347constrainWidthK40F9xA;
        int m7329getMaxHeightimpl;
        int[] iArr7;
        List list;
        List<LazyStaggeredGridMeasuredItem> list2;
        int[] iArr8;
        float f2;
        int[] iArr9;
        ArrayList arrayList;
        int size;
        int i18;
        ArrayList arrayList2;
        ArrayList arrayList3;
        int i19;
        int i20;
        int i21;
        int i22;
        boolean z3;
        List<Integer> list3;
        ArrayList arrayList4;
        int i23;
        int i24;
        LazyStaggeredGridItemInfo lazyStaggeredGridItemInfo;
        int index;
        int min;
        LazyStaggeredGridItemInfo lazyStaggeredGridItemInfo2;
        int i25;
        int[] iArr10;
        LazyStaggeredGridLaneInfo lazyStaggeredGridLaneInfo;
        int i26;
        boolean z4;
        final LazyStaggeredGridMeasureContext lazyStaggeredGridMeasureContext2 = lazyStaggeredGridMeasureContext;
        LazyLayoutMeasureScope measureScope = lazyStaggeredGridMeasureContext2.getMeasureScope();
        int itemCount = lazyStaggeredGridMeasureContext2.getItemProvider().getItemCount();
        if (itemCount <= 0 || lazyStaggeredGridMeasureContext2.getLaneCount() == 0) {
            int m7332getMinWidthimpl = Constraints.m7332getMinWidthimpl(lazyStaggeredGridMeasureContext.getConstraints());
            int m7331getMinHeightimpl = Constraints.m7331getMinHeightimpl(lazyStaggeredGridMeasureContext.getConstraints());
            lazyStaggeredGridMeasureContext.getState().getItemAnimator$foundation_release().onMeasured(0, m7332getMinWidthimpl, m7331getMinHeightimpl, new ArrayList(), lazyStaggeredGridMeasureContext.getMeasuredItemProvider().getKeyIndexMap(), lazyStaggeredGridMeasureContext.getMeasuredItemProvider(), lazyStaggeredGridMeasureContext.getIsVertical(), measureScope.isLookingAhead(), lazyStaggeredGridMeasureContext.getLaneCount(), lazyStaggeredGridMeasureContext.getIsInLookaheadScope(), 0, 0, lazyStaggeredGridMeasureContext.getCoroutineScope(), lazyStaggeredGridMeasureContext.getGraphicsContext());
            if (!measureScope.isLookingAhead()) {
                long m1266getMinSizeToFitDisappearingItemsYbymL2g = lazyStaggeredGridMeasureContext.getState().getItemAnimator$foundation_release().m1266getMinSizeToFitDisappearingItemsYbymL2g();
                if (!IntSize.m7546equalsimpl0(m1266getMinSizeToFitDisappearingItemsYbymL2g, IntSize.INSTANCE.m7553getZeroYbymL2g())) {
                    m7332getMinWidthimpl = ConstraintsKt.m7347constrainWidthK40F9xA(lazyStaggeredGridMeasureContext.getConstraints(), (int) (m1266getMinSizeToFitDisappearingItemsYbymL2g >> 32));
                    m7331getMinHeightimpl = ConstraintsKt.m7346constrainHeightK40F9xA(lazyStaggeredGridMeasureContext.getConstraints(), (int) (m1266getMinSizeToFitDisappearingItemsYbymL2g & 4294967295L));
                }
            }
            return new LazyStaggeredGridMeasureResult(iArr, iArr2, 0.0f, MeasureScope.layout$default(measureScope, m7332getMinWidthimpl, m7331getMinHeightimpl, null, new Function1<Placeable.PlacementScope, Unit>() { // from class: androidx.compose.foundation.lazy.staggeredgrid.LazyStaggeredGridMeasureKt$measure$1$1
                /* renamed from: invoke, reason: avoid collision after fix types in other method */
                public final void invoke2(Placeable.PlacementScope placementScope) {
                }

                @Override // kotlin.jvm.functions.Function1
                public /* bridge */ /* synthetic */ Unit invoke(Placeable.PlacementScope placementScope) {
                    invoke2(placementScope);
                    return Unit.INSTANCE;
                }
            }, 4, null), 0.0f, false, lazyStaggeredGridMeasureContext.getIsVertical(), false, lazyStaggeredGridMeasureContext.getResolvedSlots(), lazyStaggeredGridMeasureContext.getItemProvider().getSpanProvider(), measureScope, itemCount, CollectionsKt.emptyList(), IntSize.m7543constructorimpl((Constraints.m7332getMinWidthimpl(lazyStaggeredGridMeasureContext.getConstraints()) << 32) | (Constraints.m7331getMinHeightimpl(lazyStaggeredGridMeasureContext.getConstraints()) & 4294967295L)), -lazyStaggeredGridMeasureContext.getBeforeContentPadding(), lazyStaggeredGridMeasureContext.getMainAxisAvailableSize() + lazyStaggeredGridMeasureContext.getAfterContentPadding(), lazyStaggeredGridMeasureContext.getBeforeContentPadding(), lazyStaggeredGridMeasureContext.getAfterContentPadding(), lazyStaggeredGridMeasureContext.getMainAxisSpacing(), lazyStaggeredGridMeasureContext.getCoroutineScope(), null);
        }
        int[] copyOf = Arrays.copyOf(iArr, iArr.length);
        String str3 = "copyOf(...)";
        Intrinsics.checkNotNullExpressionValue(copyOf, "copyOf(...)");
        int[] copyOf2 = Arrays.copyOf(iArr2, iArr2.length);
        Intrinsics.checkNotNullExpressionValue(copyOf2, "copyOf(...)");
        ensureIndicesInRange(lazyStaggeredGridMeasureContext2, copyOf, itemCount);
        offsetBy(copyOf2, -i);
        int laneCount = lazyStaggeredGridMeasureContext2.getLaneCount();
        ArrayDeque[] arrayDequeArr = new ArrayDeque[laneCount];
        for (int i27 = 0; i27 < laneCount; i27++) {
            arrayDequeArr[i27] = new ArrayDeque(16);
        }
        offsetBy(copyOf2, -lazyStaggeredGridMeasureContext2.getBeforeContentPadding());
        boolean z5 = false;
        while (true) {
            if (!measure$lambda$43$hasSpaceBeforeFirst(copyOf, copyOf2, lazyStaggeredGridMeasureContext2)) {
                c = ' ';
                i2 = 0;
                i3 = -1;
                break;
            }
            i3 = indexOfMaxValue(copyOf);
            c = ' ';
            int i28 = copyOf[i3];
            int length = copyOf2.length;
            for (int i29 = 0; i29 < length; i29++) {
                if (copyOf[i29] != copyOf[i3]) {
                    int i30 = copyOf2[i29];
                    int i31 = copyOf2[i3];
                    if (i30 < i31) {
                        copyOf2[i29] = i31;
                    }
                }
            }
            i2 = 0;
            int findPreviousItemIndex = findPreviousItemIndex(lazyStaggeredGridMeasureContext2, i28, i3);
            if (findPreviousItemIndex < 0) {
                break;
            }
            long m1311getSpanRangelOCCd4c = lazyStaggeredGridMeasureContext2.m1311getSpanRangelOCCd4c(lazyStaggeredGridMeasureContext2.getItemProvider(), findPreviousItemIndex, i3);
            int i32 = (int) (m1311getSpanRangelOCCd4c & 4294967295L);
            ArrayDeque[] arrayDequeArr2 = arrayDequeArr;
            boolean z6 = z5;
            int i33 = (int) (m1311getSpanRangelOCCd4c >> 32);
            int i34 = i32 - i33;
            lazyStaggeredGridMeasureContext2.getLaneInfo().setLane(findPreviousItemIndex, i34 != 1 ? -2 : i33);
            LazyStaggeredGridMeasuredItem m1320getAndMeasurejy6DScQ = lazyStaggeredGridMeasureContext2.getMeasuredItemProvider().m1320getAndMeasurejy6DScQ(findPreviousItemIndex, m1311getSpanRangelOCCd4c);
            int m1315maxInRangejy6DScQ = m1315maxInRangejy6DScQ(copyOf2, m1311getSpanRangelOCCd4c);
            int[] gaps = i34 != 1 ? lazyStaggeredGridMeasureContext2.getLaneInfo().getGaps(findPreviousItemIndex) : null;
            boolean z7 = z6;
            while (i33 < i32) {
                copyOf[i33] = findPreviousItemIndex;
                int mainAxisSizeWithSpacings = m1315maxInRangejy6DScQ + m1320getAndMeasurejy6DScQ.getMainAxisSizeWithSpacings() + (gaps == null ? 0 : gaps[i33]);
                copyOf2[i33] = mainAxisSizeWithSpacings;
                if (lazyStaggeredGridMeasureContext2.getMainAxisAvailableSize() + mainAxisSizeWithSpacings <= 0) {
                    z7 = true;
                }
                i33++;
            }
            arrayDequeArr = arrayDequeArr2;
            z5 = z7;
        }
        ArrayDeque[] arrayDequeArr3 = arrayDequeArr;
        boolean z8 = z5;
        int i35 = -lazyStaggeredGridMeasureContext2.getBeforeContentPadding();
        int i36 = copyOf2[i2];
        if (i36 < i35) {
            offsetBy(copyOf2, i35 - i36);
            i4 = i - (i35 - i36);
        } else {
            i4 = i;
        }
        offsetBy(copyOf2, lazyStaggeredGridMeasureContext2.getBeforeContentPadding());
        int i37 = -1;
        if (i3 == -1) {
            i3 = ArraysKt.indexOf(copyOf, i2);
        }
        if (i3 != -1 && measure$lambda$43$misalignedStart(copyOf, lazyStaggeredGridMeasureContext2, copyOf2, i3) && z) {
            lazyStaggeredGridMeasureContext2.getLaneInfo().reset();
            int length2 = copyOf.length;
            int[] iArr11 = new int[length2];
            int i38 = 0;
            while (i38 < length2) {
                iArr11[i38] = i37;
                i38++;
                i37 = -1;
            }
            int length3 = copyOf2.length;
            int[] iArr12 = new int[length3];
            for (int i39 = 0; i39 < length3; i39++) {
                iArr12[i39] = copyOf2[i3];
            }
            return measure(lazyStaggeredGridMeasureContext2, i4, iArr11, iArr12, false);
        }
        int[] copyOf3 = Arrays.copyOf(copyOf, copyOf.length);
        Intrinsics.checkNotNullExpressionValue(copyOf3, "copyOf(...)");
        int length4 = copyOf2.length;
        int[] iArr13 = new int[length4];
        for (int i40 = 0; i40 < length4; i40++) {
            iArr13[i40] = -copyOf2[i40];
        }
        int mainAxisSpacing = lazyStaggeredGridMeasureContext2.getMainAxisSpacing() + i35;
        int coerceAtLeast = RangesKt.coerceAtLeast(lazyStaggeredGridMeasureContext2.getMainAxisAvailableSize() + lazyStaggeredGridMeasureContext2.getAfterContentPadding(), 0);
        ArrayDeque[] arrayDequeArr4 = arrayDequeArr3;
        int indexOfMinValue$default = indexOfMinValue$default(copyOf3, 0, 1, null);
        int i41 = 0;
        while (indexOfMinValue$default != -1 && i41 < lazyStaggeredGridMeasureContext2.getLaneCount()) {
            int i42 = copyOf3[indexOfMinValue$default];
            int indexOfMinValue = indexOfMinValue(copyOf3, i42);
            i41++;
            if (i42 >= 0) {
                LazyLayoutMeasureScope lazyLayoutMeasureScope = measureScope;
                int i43 = i4;
                long m1311getSpanRangelOCCd4c2 = lazyStaggeredGridMeasureContext2.m1311getSpanRangelOCCd4c(lazyStaggeredGridMeasureContext2.getItemProvider(), i42, indexOfMinValue$default);
                LazyStaggeredGridMeasuredItem m1320getAndMeasurejy6DScQ2 = lazyStaggeredGridMeasureContext2.getMeasuredItemProvider().m1320getAndMeasurejy6DScQ(i42, m1311getSpanRangelOCCd4c2);
                LazyStaggeredGridLaneInfo laneInfo = lazyStaggeredGridMeasureContext2.getLaneInfo();
                int[] iArr14 = copyOf;
                int[] iArr15 = copyOf2;
                int i44 = (int) (m1311getSpanRangelOCCd4c2 & 4294967295L);
                int i45 = itemCount;
                int i46 = (int) (m1311getSpanRangelOCCd4c2 >> c);
                int i47 = i44 - i46;
                if (i47 != 1) {
                    lazyStaggeredGridLaneInfo = laneInfo;
                    i26 = -2;
                } else {
                    lazyStaggeredGridLaneInfo = laneInfo;
                    i26 = i46;
                }
                lazyStaggeredGridLaneInfo.setLane(i42, i26);
                int m1315maxInRangejy6DScQ2 = m1315maxInRangejy6DScQ(iArr13, m1311getSpanRangelOCCd4c2);
                for (int i48 = i46; i48 < i44; i48++) {
                    iArr13[i48] = m1320getAndMeasurejy6DScQ2.getMainAxisSizeWithSpacings() + m1315maxInRangejy6DScQ2;
                    copyOf3[i48] = i42;
                    arrayDequeArr4[i48].addLast(m1320getAndMeasurejy6DScQ2);
                }
                if (m1315maxInRangejy6DScQ2 >= mainAxisSpacing || iArr13[i46] > mainAxisSpacing) {
                    z4 = z8;
                } else {
                    m1320getAndMeasurejy6DScQ2.setVisible(false);
                    z4 = true;
                }
                if (i47 != 1) {
                    z8 = z4;
                    i41 = lazyStaggeredGridMeasureContext2.getLaneCount();
                    indexOfMinValue$default = indexOfMinValue;
                } else {
                    z8 = z4;
                    indexOfMinValue$default = indexOfMinValue;
                    i41 = i41;
                }
                measureScope = lazyLayoutMeasureScope;
                i4 = i43;
                copyOf = iArr14;
                copyOf2 = iArr15;
                itemCount = i45;
            } else {
                indexOfMinValue$default = indexOfMinValue;
            }
        }
        LazyLayoutMeasureScope lazyLayoutMeasureScope2 = measureScope;
        int i49 = i4;
        int[] iArr16 = copyOf;
        int[] iArr17 = copyOf2;
        int i50 = itemCount;
        loop9: while (true) {
            int i51 = 0;
            while (true) {
                if (i51 < length4) {
                    int i52 = iArr13[i51];
                    if (i52 < coerceAtLeast || i52 <= 0) {
                        break;
                    }
                    i51++;
                } else {
                    for (int i53 = 0; i53 < laneCount; i53++) {
                        if (!arrayDequeArr4[i53].isEmpty()) {
                            i5 = i50;
                            i6 = 1;
                            break loop9;
                        }
                    }
                }
            }
            i6 = 1;
            int indexOfMinValue$default2 = indexOfMinValue$default(iArr13, 0, 1, null);
            int maxOrThrow = ArraysKt.maxOrThrow(copyOf3) + 1;
            i5 = i50;
            if (maxOrThrow >= i5) {
                break;
            }
            int i54 = length4;
            String str4 = str3;
            boolean z9 = z8;
            ArrayDeque[] arrayDequeArr5 = arrayDequeArr4;
            int i55 = coerceAtLeast;
            i50 = i5;
            LazyLayoutMeasureScope lazyLayoutMeasureScope3 = lazyLayoutMeasureScope2;
            int i56 = i49;
            long m1311getSpanRangelOCCd4c3 = lazyStaggeredGridMeasureContext2.m1311getSpanRangelOCCd4c(lazyStaggeredGridMeasureContext2.getItemProvider(), maxOrThrow, indexOfMinValue$default2);
            int[] iArr18 = copyOf3;
            int i57 = (int) (m1311getSpanRangelOCCd4c3 & 4294967295L);
            int i58 = (int) (m1311getSpanRangelOCCd4c3 >> c);
            int i59 = i57 - i58;
            lazyStaggeredGridMeasureContext2.getLaneInfo().setLane(maxOrThrow, i59 != 1 ? -2 : i58);
            LazyStaggeredGridMeasuredItem m1320getAndMeasurejy6DScQ3 = lazyStaggeredGridMeasureContext.getMeasuredItemProvider().m1320getAndMeasurejy6DScQ(maxOrThrow, m1311getSpanRangelOCCd4c3);
            int m1315maxInRangejy6DScQ3 = m1315maxInRangejy6DScQ(iArr13, m1311getSpanRangelOCCd4c3);
            if (i59 != 1) {
                iArr10 = lazyStaggeredGridMeasureContext.getLaneInfo().getGaps(maxOrThrow);
                if (iArr10 == null) {
                    iArr10 = new int[lazyStaggeredGridMeasureContext.getLaneCount()];
                }
            } else {
                iArr10 = null;
            }
            for (int i60 = i58; i60 < i57; i60++) {
                if (iArr10 != null) {
                    iArr10[i60] = m1315maxInRangejy6DScQ3 - iArr13[i60];
                }
                iArr18[i60] = maxOrThrow;
                iArr13[i60] = m1315maxInRangejy6DScQ3 + m1320getAndMeasurejy6DScQ3.getMainAxisSizeWithSpacings();
                arrayDequeArr5[i60].addLast(m1320getAndMeasurejy6DScQ3);
            }
            lazyStaggeredGridMeasureContext.getLaneInfo().setGaps(maxOrThrow, iArr10);
            if (m1315maxInRangejy6DScQ3 < mainAxisSpacing && iArr13[i58] <= mainAxisSpacing) {
                m1320getAndMeasurejy6DScQ3.setVisible(false);
            }
            lazyStaggeredGridMeasureContext2 = lazyStaggeredGridMeasureContext;
            copyOf3 = iArr18;
            arrayDequeArr4 = arrayDequeArr5;
            lazyLayoutMeasureScope2 = lazyLayoutMeasureScope3;
            str3 = str4;
            z8 = z9;
            coerceAtLeast = i55;
            length4 = i54;
            i49 = i56;
        }
        int i61 = 0;
        while (i61 < laneCount) {
            ArrayDeque arrayDeque = arrayDequeArr4[i61];
            while (arrayDeque.size() > i6 && !((LazyStaggeredGridMeasuredItem) arrayDeque.first()).getIsVisible()) {
                LazyStaggeredGridMeasuredItem lazyStaggeredGridMeasuredItem = (LazyStaggeredGridMeasuredItem) arrayDeque.removeFirst();
                int[] gaps2 = lazyStaggeredGridMeasuredItem.getSpan() != i6 ? lazyStaggeredGridMeasureContext2.getLaneInfo().getGaps(lazyStaggeredGridMeasuredItem.getIndex()) : null;
                iArr17[i61] = iArr17[i61] - (lazyStaggeredGridMeasuredItem.getMainAxisSizeWithSpacings() + (gaps2 == null ? 0 : gaps2[i61]));
                i6 = 1;
            }
            LazyStaggeredGridMeasuredItem lazyStaggeredGridMeasuredItem2 = (LazyStaggeredGridMeasuredItem) arrayDeque.firstOrNull();
            iArr16[i61] = lazyStaggeredGridMeasuredItem2 != null ? lazyStaggeredGridMeasuredItem2.getIndex() : -1;
            i61++;
            i6 = 1;
        }
        int length5 = copyOf3.length;
        int i62 = 0;
        while (true) {
            if (i62 >= length5) {
                break;
            }
            if (copyOf3[i62] == i5 - 1) {
                offsetBy(iArr13, -lazyStaggeredGridMeasureContext2.getMainAxisSpacing());
                break;
            }
            i62++;
        }
        int i63 = 0;
        while (true) {
            if (i63 < length4) {
                if (iArr13[i63] >= lazyStaggeredGridMeasureContext2.getMainAxisAvailableSize()) {
                    i9 = i5;
                    i12 = i49;
                    i7 = i12;
                    iArr4 = iArr16;
                    iArr3 = iArr17;
                    i10 = coerceAtLeast;
                    i11 = length4;
                    str = str3;
                    break;
                }
                i63++;
            } else {
                int mainAxisAvailableSize = lazyStaggeredGridMeasureContext2.getMainAxisAvailableSize() - iArr13[indexOfMaxValue(iArr13)];
                iArr3 = iArr17;
                offsetBy(iArr3, -mainAxisAvailableSize);
                offsetBy(iArr13, mainAxisAvailableSize);
                boolean z10 = false;
                loop31: while (true) {
                    int length6 = iArr3.length;
                    int i64 = 0;
                    while (true) {
                        if (i64 >= length6) {
                            i7 = i49;
                            iArr4 = iArr16;
                            i8 = mainAxisAvailableSize;
                            i9 = i5;
                            i10 = coerceAtLeast;
                            break loop31;
                        }
                        if (iArr3[i64] < lazyStaggeredGridMeasureContext2.getBeforeContentPadding()) {
                            break;
                        }
                        i64++;
                        length4 = length4;
                        iArr16 = iArr16;
                        i49 = i49;
                    }
                    str3 = str2;
                    mainAxisAvailableSize = i14;
                    z10 = z2;
                    length4 = i16;
                    coerceAtLeast = i17;
                    i5 = i15;
                    iArr16 = iArr5;
                    i49 = i13;
                }
                i11 = length4;
                str = str3;
                if (z10 && z) {
                    lazyStaggeredGridMeasureContext2.getLaneInfo().reset();
                    return measure(lazyStaggeredGridMeasureContext2, i7, iArr4, iArr3, false);
                }
                i12 = i7 + i8;
                int i65 = iArr3[indexOfMinValue$default(iArr3, 0, 1, null)];
                if (i65 < 0) {
                    i12 += i65;
                    offsetBy(iArr13, i65);
                    offsetBy(iArr3, -i65);
                }
            }
        }
        float scrollToBeConsumed$foundation_release = lazyStaggeredGridMeasureContext2.getState().scrollToBeConsumed$foundation_release(lazyLayoutMeasureScope2.isLookingAhead());
        if (MathKt.getSign(Math.round(scrollToBeConsumed$foundation_release)) != MathKt.getSign(i12) || Math.abs(Math.round(scrollToBeConsumed$foundation_release)) < Math.abs(i12)) {
            iArr6 = iArr4;
            f = scrollToBeConsumed$foundation_release;
        } else {
            iArr6 = iArr4;
            f = i12;
        }
        float f3 = scrollToBeConsumed$foundation_release - f;
        float f4 = 0.0f;
        if (lazyLayoutMeasureScope2.isLookingAhead() && i12 > i7 && f3 <= 0.0f) {
            f4 = (i12 - i7) + f3;
        }
        float f5 = f4;
        int[] copyOf4 = Arrays.copyOf(iArr3, iArr3.length);
        Intrinsics.checkNotNullExpressionValue(copyOf4, str);
        int length7 = copyOf4.length;
        for (int i66 = 0; i66 < length7; i66++) {
            copyOf4[i66] = -copyOf4[i66];
        }
        if (lazyStaggeredGridMeasureContext2.getBeforeContentPadding() > lazyStaggeredGridMeasureContext2.getMainAxisSpacing()) {
            for (int i67 = 0; i67 < laneCount; i67++) {
                ArrayDeque arrayDeque2 = arrayDequeArr4[i67];
                int size2 = arrayDeque2.size();
                int i68 = 0;
                while (i68 < size2) {
                    LazyStaggeredGridMeasuredItem lazyStaggeredGridMeasuredItem3 = (LazyStaggeredGridMeasuredItem) arrayDeque2.get(i68);
                    int[] gaps3 = lazyStaggeredGridMeasureContext2.getLaneInfo().getGaps(lazyStaggeredGridMeasuredItem3.getIndex());
                    int mainAxisSizeWithSpacings2 = lazyStaggeredGridMeasuredItem3.getMainAxisSizeWithSpacings() + (gaps3 == null ? 0 : gaps3[i67]);
                    if (i68 != CollectionsKt.getLastIndex(arrayDeque2) && (i25 = iArr3[i67]) != 0 && i25 >= mainAxisSizeWithSpacings2) {
                        iArr3[i67] = i25 - mainAxisSizeWithSpacings2;
                        i68++;
                        iArr6[i67] = ((LazyStaggeredGridMeasuredItem) arrayDeque2.get(i68)).getIndex();
                    }
                }
            }
        }
        int beforeContentPadding = lazyStaggeredGridMeasureContext2.getBeforeContentPadding() + lazyStaggeredGridMeasureContext2.getAfterContentPadding();
        if (lazyStaggeredGridMeasureContext2.getIsVertical()) {
            m7347constrainWidthK40F9xA = Constraints.m7330getMaxWidthimpl(lazyStaggeredGridMeasureContext2.getConstraints());
        } else {
            m7347constrainWidthK40F9xA = ConstraintsKt.m7347constrainWidthK40F9xA(lazyStaggeredGridMeasureContext2.getConstraints(), ArraysKt.maxOrThrow(iArr13) + beforeContentPadding);
        }
        int i69 = m7347constrainWidthK40F9xA;
        if (lazyStaggeredGridMeasureContext2.getIsVertical()) {
            m7329getMaxHeightimpl = ConstraintsKt.m7346constrainHeightK40F9xA(lazyStaggeredGridMeasureContext2.getConstraints(), ArraysKt.maxOrThrow(iArr13) + beforeContentPadding);
        } else {
            m7329getMaxHeightimpl = Constraints.m7329getMaxHeightimpl(lazyStaggeredGridMeasureContext2.getConstraints());
        }
        int i70 = m7329getMaxHeightimpl;
        int afterContentPadding = lazyStaggeredGridMeasureContext2.getAfterContentPadding() + (Math.min(lazyStaggeredGridMeasureContext2.getIsVertical() ? i70 : i69, lazyStaggeredGridMeasureContext2.getMainAxisAvailableSize()) - lazyStaggeredGridMeasureContext2.getBeforeContentPadding());
        int i71 = copyOf4[0];
        List<Integer> pinnedItems = lazyStaggeredGridMeasureContext2.getPinnedItems();
        int size3 = pinnedItems.size() - 1;
        if (size3 >= 0) {
            int i72 = size3;
            ArrayList arrayList5 = null;
            while (true) {
                int i73 = i72 - 1;
                int intValue = pinnedItems.get(i72).intValue();
                int lane = lazyStaggeredGridMeasureContext2.getLaneInfo().getLane(intValue);
                int i74 = i71;
                if (lane != -2 && lane != -1) {
                    LazyStaggeredGridMeasuredItem lazyStaggeredGridMeasuredItem4 = (LazyStaggeredGridMeasuredItem) arrayDequeArr4[lane].firstOrNull();
                } else {
                    for (int i75 = 0; i75 < laneCount; i75++) {
                        LazyStaggeredGridMeasuredItem lazyStaggeredGridMeasuredItem5 = (LazyStaggeredGridMeasuredItem) arrayDequeArr4[i75].firstOrNull();
                        if ((lazyStaggeredGridMeasuredItem5 != null ? lazyStaggeredGridMeasuredItem5.getIndex() : -1) <= intValue) {
                            i71 = i74;
                            iArr7 = copyOf4;
                            break;
                        }
                    }
                    iArr7 = copyOf4;
                    long m1311getSpanRangelOCCd4c4 = lazyStaggeredGridMeasureContext2.m1311getSpanRangelOCCd4c(lazyStaggeredGridMeasureContext2.getItemProvider(), intValue, 0);
                    if (arrayList5 == null) {
                        arrayList5 = new ArrayList();
                    }
                    LazyStaggeredGridMeasuredItem m1320getAndMeasurejy6DScQ4 = lazyStaggeredGridMeasureContext2.getMeasuredItemProvider().m1320getAndMeasurejy6DScQ(intValue, m1311getSpanRangelOCCd4c4);
                    int mainAxisSizeWithSpacings3 = i74 - m1320getAndMeasurejy6DScQ4.getMainAxisSizeWithSpacings();
                    m1320getAndMeasurejy6DScQ4.position(mainAxisSizeWithSpacings3, 0, afterContentPadding);
                    arrayList5.add(m1320getAndMeasurejy6DScQ4);
                    i71 = mainAxisSizeWithSpacings3;
                }
                if (i73 < 0) {
                    break;
                }
                i72 = i73;
                copyOf4 = iArr7;
            }
            list = arrayList5;
        } else {
            iArr7 = copyOf4;
            list = null;
        }
        if (list == null) {
            list = CollectionsKt.emptyList();
        }
        List list4 = list;
        int[] iArr19 = iArr7;
        int i76 = i10;
        List<LazyStaggeredGridMeasuredItem> calculateVisibleItems = calculateVisibleItems(lazyStaggeredGridMeasureContext2, arrayDequeArr4, iArr19, afterContentPadding, i35, i76);
        int i77 = iArr19[0];
        LazyStaggeredGridMeasuredItem lazyStaggeredGridMeasuredItem6 = (LazyStaggeredGridMeasuredItem) CollectionsKt.lastOrNull((List) calculateVisibleItems);
        int index2 = lazyStaggeredGridMeasuredItem6 != null ? lazyStaggeredGridMeasuredItem6.getIndex() : -1;
        if (lazyLayoutMeasureScope2.isLookingAhead() && lazyStaggeredGridMeasureContext2.getApproachLayoutInfo() != null && !lazyStaggeredGridMeasureContext2.getApproachLayoutInfo().getVisibleItemsInfo().isEmpty()) {
            List<LazyStaggeredGridItemInfo> visibleItemsInfo = lazyStaggeredGridMeasureContext2.getApproachLayoutInfo().getVisibleItemsInfo();
            for (int size4 = visibleItemsInfo.size() - 1; -1 < size4; size4--) {
                if (visibleItemsInfo.get(size4).getIndex() > index2 && (size4 == 0 || visibleItemsInfo.get(size4 - 1).getIndex() <= index2)) {
                    lazyStaggeredGridItemInfo = visibleItemsInfo.get(size4);
                    break;
                }
            }
            lazyStaggeredGridItemInfo = null;
            LazyStaggeredGridItemInfo lazyStaggeredGridItemInfo3 = (LazyStaggeredGridItemInfo) CollectionsKt.last((List) lazyStaggeredGridMeasureContext2.getApproachLayoutInfo().getVisibleItemsInfo());
            if (lazyStaggeredGridItemInfo != null && (index = lazyStaggeredGridItemInfo.getIndex()) <= (min = Math.min(lazyStaggeredGridItemInfo3.getIndex(), i9 - 1))) {
                int i78 = index;
                int i79 = i77;
                ArrayList arrayList6 = null;
                while (true) {
                    if (arrayList6 != null) {
                        int size5 = arrayList6.size();
                        list2 = calculateVisibleItems;
                        int i80 = 0;
                        while (i80 < size5) {
                            int i81 = i80;
                            if (((LazyStaggeredGridMeasuredItem) arrayList6.get(i80)).getIndex() == i78) {
                                iArr8 = iArr6;
                                f2 = f5;
                                iArr9 = iArr3;
                                break;
                            }
                            i80 = i81 + 1;
                        }
                    } else {
                        list2 = calculateVisibleItems;
                    }
                    if (arrayList6 == null) {
                        arrayList6 = new ArrayList();
                    }
                    List<LazyStaggeredGridItemInfo> visibleItemsInfo2 = lazyStaggeredGridMeasureContext2.getApproachLayoutInfo().getVisibleItemsInfo();
                    int size6 = visibleItemsInfo2.size();
                    iArr8 = iArr6;
                    int i82 = 0;
                    while (true) {
                        if (i82 >= size6) {
                            lazyStaggeredGridItemInfo2 = null;
                            break;
                        }
                        LazyStaggeredGridItemInfo lazyStaggeredGridItemInfo4 = visibleItemsInfo2.get(i82);
                        List<LazyStaggeredGridItemInfo> list5 = visibleItemsInfo2;
                        if (lazyStaggeredGridItemInfo4.getIndex() == i78) {
                            lazyStaggeredGridItemInfo2 = lazyStaggeredGridItemInfo4;
                            break;
                        }
                        i82++;
                        visibleItemsInfo2 = list5;
                    }
                    LazyStaggeredGridItemInfo lazyStaggeredGridItemInfo5 = lazyStaggeredGridItemInfo2;
                    int lane2 = lazyStaggeredGridItemInfo5 != null ? lazyStaggeredGridItemInfo5.getLane() : 0;
                    f2 = f5;
                    iArr9 = iArr3;
                    LazyStaggeredGridMeasuredItem m1320getAndMeasurejy6DScQ5 = lazyStaggeredGridMeasureContext2.getMeasuredItemProvider().m1320getAndMeasurejy6DScQ(i78, lazyStaggeredGridMeasureContext2.m1311getSpanRangelOCCd4c(lazyStaggeredGridMeasureContext2.getItemProvider(), i78, lane2));
                    arrayList6.add(m1320getAndMeasurejy6DScQ5);
                    int[] positions = lazyStaggeredGridMeasureContext2.getResolvedSlots().getPositions();
                    m1320getAndMeasurejy6DScQ5.position(i79, positions.length > lane2 ? positions[lane2] : 0, afterContentPadding);
                    i79 += m1320getAndMeasurejy6DScQ5.getMainAxisSizeWithSpacings();
                    if (i78 == min) {
                        break;
                    }
                    i78++;
                    calculateVisibleItems = list2;
                    iArr6 = iArr8;
                    f5 = f2;
                    iArr3 = iArr9;
                }
                arrayList = arrayList6;
                i77 = i79;
                List<Integer> pinnedItems2 = lazyStaggeredGridMeasureContext2.getPinnedItems();
                size = pinnedItems2.size();
                i18 = 0;
                arrayList2 = null;
                while (i18 < size) {
                    int intValue2 = pinnedItems2.get(i18).intValue();
                    int i83 = i9;
                    if (intValue2 >= i83) {
                        arrayList4 = arrayList;
                        list3 = pinnedItems2;
                    } else {
                        if (arrayList != null) {
                            int size7 = arrayList.size();
                            list3 = pinnedItems2;
                            int i84 = 0;
                            while (i84 < size7) {
                                arrayList4 = arrayList;
                                if (((LazyStaggeredGridMeasuredItem) arrayList.get(i84)).getIndex() == intValue2) {
                                    break;
                                }
                                i84++;
                                arrayList = arrayList4;
                            }
                        } else {
                            list3 = pinnedItems2;
                        }
                        arrayList4 = arrayList;
                        int lane3 = lazyStaggeredGridMeasureContext2.getLaneInfo().getLane(intValue2);
                        if (lane3 == -2 || lane3 == -1) {
                            for (int i85 : copyOf3) {
                                if (i85 < intValue2) {
                                }
                            }
                            i23 = size;
                            long m1311getSpanRangelOCCd4c5 = lazyStaggeredGridMeasureContext2.m1311getSpanRangelOCCd4c(lazyStaggeredGridMeasureContext2.getItemProvider(), intValue2, 0);
                            if (arrayList2 == null) {
                                arrayList2 = new ArrayList();
                            }
                            i24 = i18;
                            List list6 = arrayList2;
                            LazyStaggeredGridMeasuredItem m1320getAndMeasurejy6DScQ6 = lazyStaggeredGridMeasureContext2.getMeasuredItemProvider().m1320getAndMeasurejy6DScQ(intValue2, m1311getSpanRangelOCCd4c5);
                            m1320getAndMeasurejy6DScQ6.position(i77, 0, afterContentPadding);
                            i77 += m1320getAndMeasurejy6DScQ6.getMainAxisSizeWithSpacings();
                            list6.add(m1320getAndMeasurejy6DScQ6);
                            arrayList2 = list6;
                        }
                        i18 = i24 + 1;
                        pinnedItems2 = list3;
                        size = i23;
                        arrayList = arrayList4;
                        i9 = i83;
                    }
                    i23 = size;
                    i24 = i18;
                    i18 = i24 + 1;
                    pinnedItems2 = list3;
                    size = i23;
                    arrayList = arrayList4;
                    i9 = i83;
                }
                int i86 = i9;
                arrayList3 = arrayList;
                if (arrayList2 == null) {
                    arrayList2 = CollectionsKt.emptyList();
                }
                final ArrayList arrayList7 = new ArrayList();
                arrayList7.addAll(list4);
                arrayList7.addAll(list2);
                if (arrayList3 != null) {
                    arrayList7.addAll(arrayList3);
                }
                arrayList7.addAll(arrayList2);
                lazyStaggeredGridMeasureContext2.getState().getItemAnimator$foundation_release().onMeasured((int) f, i69, i70, arrayList7, lazyStaggeredGridMeasureContext2.getMeasuredItemProvider().getKeyIndexMap(), lazyStaggeredGridMeasureContext2.getMeasuredItemProvider(), lazyStaggeredGridMeasureContext2.getIsVertical(), lazyLayoutMeasureScope2.isLookingAhead(), lazyStaggeredGridMeasureContext2.getLaneCount(), lazyStaggeredGridMeasureContext2.getIsInLookaheadScope(), ArraysKt.minOrThrow(iArr9), ArraysKt.maxOrThrow(iArr13) + beforeContentPadding, lazyStaggeredGridMeasureContext2.getCoroutineScope(), lazyStaggeredGridMeasureContext2.getGraphicsContext());
                if (!lazyLayoutMeasureScope2.isLookingAhead()) {
                    long m1266getMinSizeToFitDisappearingItemsYbymL2g2 = lazyStaggeredGridMeasureContext2.getState().getItemAnimator$foundation_release().m1266getMinSizeToFitDisappearingItemsYbymL2g();
                    if (!IntSize.m7546equalsimpl0(m1266getMinSizeToFitDisappearingItemsYbymL2g2, IntSize.INSTANCE.m7553getZeroYbymL2g())) {
                        int i87 = lazyStaggeredGridMeasureContext2.getIsVertical() ? i70 : i69;
                        int m7347constrainWidthK40F9xA2 = ConstraintsKt.m7347constrainWidthK40F9xA(lazyStaggeredGridMeasureContext2.getConstraints(), Math.max(i69, (int) (m1266getMinSizeToFitDisappearingItemsYbymL2g2 >> c)));
                        int m7346constrainHeightK40F9xA = ConstraintsKt.m7346constrainHeightK40F9xA(lazyStaggeredGridMeasureContext2.getConstraints(), Math.max(i70, (int) (m1266getMinSizeToFitDisappearingItemsYbymL2g2 & 4294967295L)));
                        int i88 = lazyStaggeredGridMeasureContext2.getIsVertical() ? m7346constrainHeightK40F9xA : m7347constrainWidthK40F9xA2;
                        if (i88 != i87) {
                            int size8 = arrayList7.size();
                            for (int i89 = 0; i89 < size8; i89++) {
                                arrayList7.get(i89).updateMainAxisLayoutSize(i88);
                            }
                        }
                        i19 = m7347constrainWidthK40F9xA2;
                        i20 = m7346constrainHeightK40F9xA;
                        i21 = i11;
                        i22 = 0;
                        while (true) {
                            if (i22 < i21) {
                                if (iArr13[i22] > lazyStaggeredGridMeasureContext2.getMainAxisAvailableSize()) {
                                    break;
                                }
                                i22++;
                            } else {
                                for (int i90 : copyOf3) {
                                    if (i90 >= i86 - 1) {
                                        z3 = false;
                                        break;
                                    }
                                }
                            }
                        }
                        z3 = true;
                        final LazyLayoutMeasureScope lazyLayoutMeasureScope4 = lazyLayoutMeasureScope2;
                        return new LazyStaggeredGridMeasureResult(iArr8, iArr9, f, MeasureScope.layout$default(lazyLayoutMeasureScope2, i19, i20, null, new Function1<Placeable.PlacementScope, Unit>() { // from class: androidx.compose.foundation.lazy.staggeredgrid.LazyStaggeredGridMeasureKt$measure$1$33
                            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                            {
                                super(1);
                            }

                            @Override // kotlin.jvm.functions.Function1
                            public /* bridge */ /* synthetic */ Unit invoke(Placeable.PlacementScope placementScope) {
                                invoke2(placementScope);
                                return Unit.INSTANCE;
                            }

                            /* renamed from: invoke, reason: avoid collision after fix types in other method */
                            public final void invoke2(Placeable.PlacementScope placementScope) {
                                final List<LazyStaggeredGridMeasuredItem> list7 = arrayList7;
                                final LazyStaggeredGridMeasureContext lazyStaggeredGridMeasureContext3 = LazyStaggeredGridMeasureContext.this;
                                final LazyLayoutMeasureScope lazyLayoutMeasureScope5 = lazyLayoutMeasureScope4;
                                placementScope.withMotionFrameOfReferencePlacement(new Function1<Placeable.PlacementScope, Unit>() { // from class: androidx.compose.foundation.lazy.staggeredgrid.LazyStaggeredGridMeasureKt$measure$1$33.1
                                    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                                    {
                                        super(1);
                                    }

                                    @Override // kotlin.jvm.functions.Function1
                                    public /* bridge */ /* synthetic */ Unit invoke(Placeable.PlacementScope placementScope2) {
                                        invoke2(placementScope2);
                                        return Unit.INSTANCE;
                                    }

                                    /* renamed from: invoke, reason: avoid collision after fix types in other method */
                                    public final void invoke2(Placeable.PlacementScope placementScope2) {
                                        List<LazyStaggeredGridMeasuredItem> list8 = list7;
                                        LazyStaggeredGridMeasureContext lazyStaggeredGridMeasureContext4 = lazyStaggeredGridMeasureContext3;
                                        LazyLayoutMeasureScope lazyLayoutMeasureScope6 = lazyLayoutMeasureScope5;
                                        int size9 = list8.size();
                                        for (int i91 = 0; i91 < size9; i91++) {
                                            list8.get(i91).place(placementScope2, lazyStaggeredGridMeasureContext4, lazyLayoutMeasureScope6.isLookingAhead());
                                        }
                                    }
                                });
                                ObservableScopeInvalidator.m1277attachToScopeimpl(LazyStaggeredGridMeasureContext.this.getState().m1324getPlacementScopeInvalidatorzYiylxw$foundation_release());
                            }
                        }, 4, null), f2, z3, lazyStaggeredGridMeasureContext2.getIsVertical(), z8, lazyStaggeredGridMeasureContext2.getResolvedSlots(), lazyStaggeredGridMeasureContext2.getItemProvider().getSpanProvider(), lazyLayoutMeasureScope4, i86, list2, IntSize.m7543constructorimpl((i19 << c) | (i20 & 4294967295L)), i35, i76, lazyStaggeredGridMeasureContext2.getBeforeContentPadding(), lazyStaggeredGridMeasureContext2.getAfterContentPadding(), lazyStaggeredGridMeasureContext2.getMainAxisSpacing(), lazyStaggeredGridMeasureContext2.getCoroutineScope(), null);
                    }
                }
                i19 = i69;
                i20 = i70;
                i21 = i11;
                i22 = 0;
                while (true) {
                    if (i22 < i21) {
                    }
                    i22++;
                }
                z3 = true;
                final LazyLayoutMeasureScope lazyLayoutMeasureScope42 = lazyLayoutMeasureScope2;
                return new LazyStaggeredGridMeasureResult(iArr8, iArr9, f, MeasureScope.layout$default(lazyLayoutMeasureScope2, i19, i20, null, new Function1<Placeable.PlacementScope, Unit>() { // from class: androidx.compose.foundation.lazy.staggeredgrid.LazyStaggeredGridMeasureKt$measure$1$33
                    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                    {
                        super(1);
                    }

                    @Override // kotlin.jvm.functions.Function1
                    public /* bridge */ /* synthetic */ Unit invoke(Placeable.PlacementScope placementScope) {
                        invoke2(placementScope);
                        return Unit.INSTANCE;
                    }

                    /* renamed from: invoke, reason: avoid collision after fix types in other method */
                    public final void invoke2(Placeable.PlacementScope placementScope) {
                        final List<LazyStaggeredGridMeasuredItem> list7 = arrayList7;
                        final LazyStaggeredGridMeasureContext lazyStaggeredGridMeasureContext3 = LazyStaggeredGridMeasureContext.this;
                        final LazyLayoutMeasureScope lazyLayoutMeasureScope5 = lazyLayoutMeasureScope42;
                        placementScope.withMotionFrameOfReferencePlacement(new Function1<Placeable.PlacementScope, Unit>() { // from class: androidx.compose.foundation.lazy.staggeredgrid.LazyStaggeredGridMeasureKt$measure$1$33.1
                            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                            {
                                super(1);
                            }

                            @Override // kotlin.jvm.functions.Function1
                            public /* bridge */ /* synthetic */ Unit invoke(Placeable.PlacementScope placementScope2) {
                                invoke2(placementScope2);
                                return Unit.INSTANCE;
                            }

                            /* renamed from: invoke, reason: avoid collision after fix types in other method */
                            public final void invoke2(Placeable.PlacementScope placementScope2) {
                                List<LazyStaggeredGridMeasuredItem> list8 = list7;
                                LazyStaggeredGridMeasureContext lazyStaggeredGridMeasureContext4 = lazyStaggeredGridMeasureContext3;
                                LazyLayoutMeasureScope lazyLayoutMeasureScope6 = lazyLayoutMeasureScope5;
                                int size9 = list8.size();
                                for (int i91 = 0; i91 < size9; i91++) {
                                    list8.get(i91).place(placementScope2, lazyStaggeredGridMeasureContext4, lazyLayoutMeasureScope6.isLookingAhead());
                                }
                            }
                        });
                        ObservableScopeInvalidator.m1277attachToScopeimpl(LazyStaggeredGridMeasureContext.this.getState().m1324getPlacementScopeInvalidatorzYiylxw$foundation_release());
                    }
                }, 4, null), f2, z3, lazyStaggeredGridMeasureContext2.getIsVertical(), z8, lazyStaggeredGridMeasureContext2.getResolvedSlots(), lazyStaggeredGridMeasureContext2.getItemProvider().getSpanProvider(), lazyLayoutMeasureScope42, i86, list2, IntSize.m7543constructorimpl((i19 << c) | (i20 & 4294967295L)), i35, i76, lazyStaggeredGridMeasureContext2.getBeforeContentPadding(), lazyStaggeredGridMeasureContext2.getAfterContentPadding(), lazyStaggeredGridMeasureContext2.getMainAxisSpacing(), lazyStaggeredGridMeasureContext2.getCoroutineScope(), null);
            }
        }
        list2 = calculateVisibleItems;
        iArr8 = iArr6;
        f2 = f5;
        iArr9 = iArr3;
        arrayList = null;
        List<Integer> pinnedItems22 = lazyStaggeredGridMeasureContext2.getPinnedItems();
        size = pinnedItems22.size();
        i18 = 0;
        arrayList2 = null;
        while (i18 < size) {
        }
        int i862 = i9;
        arrayList3 = arrayList;
        if (arrayList2 == null) {
        }
        final List<LazyStaggeredGridMeasuredItem> arrayList72 = new ArrayList();
        arrayList72.addAll(list4);
        arrayList72.addAll(list2);
        if (arrayList3 != null) {
        }
        arrayList72.addAll(arrayList2);
        lazyStaggeredGridMeasureContext2.getState().getItemAnimator$foundation_release().onMeasured((int) f, i69, i70, arrayList72, lazyStaggeredGridMeasureContext2.getMeasuredItemProvider().getKeyIndexMap(), lazyStaggeredGridMeasureContext2.getMeasuredItemProvider(), lazyStaggeredGridMeasureContext2.getIsVertical(), lazyLayoutMeasureScope2.isLookingAhead(), lazyStaggeredGridMeasureContext2.getLaneCount(), lazyStaggeredGridMeasureContext2.getIsInLookaheadScope(), ArraysKt.minOrThrow(iArr9), ArraysKt.maxOrThrow(iArr13) + beforeContentPadding, lazyStaggeredGridMeasureContext2.getCoroutineScope(), lazyStaggeredGridMeasureContext2.getGraphicsContext());
        if (!lazyLayoutMeasureScope2.isLookingAhead()) {
        }
        i19 = i69;
        i20 = i70;
        i21 = i11;
        i22 = 0;
        while (true) {
            if (i22 < i21) {
            }
            i22++;
        }
        z3 = true;
        final LazyLayoutMeasureScope lazyLayoutMeasureScope422 = lazyLayoutMeasureScope2;
        return new LazyStaggeredGridMeasureResult(iArr8, iArr9, f, MeasureScope.layout$default(lazyLayoutMeasureScope2, i19, i20, null, new Function1<Placeable.PlacementScope, Unit>() { // from class: androidx.compose.foundation.lazy.staggeredgrid.LazyStaggeredGridMeasureKt$measure$1$33
            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            {
                super(1);
            }

            @Override // kotlin.jvm.functions.Function1
            public /* bridge */ /* synthetic */ Unit invoke(Placeable.PlacementScope placementScope) {
                invoke2(placementScope);
                return Unit.INSTANCE;
            }

            /* renamed from: invoke, reason: avoid collision after fix types in other method */
            public final void invoke2(Placeable.PlacementScope placementScope) {
                final List<LazyStaggeredGridMeasuredItem> list7 = arrayList72;
                final LazyStaggeredGridMeasureContext lazyStaggeredGridMeasureContext3 = LazyStaggeredGridMeasureContext.this;
                final LazyLayoutMeasureScope lazyLayoutMeasureScope5 = lazyLayoutMeasureScope422;
                placementScope.withMotionFrameOfReferencePlacement(new Function1<Placeable.PlacementScope, Unit>() { // from class: androidx.compose.foundation.lazy.staggeredgrid.LazyStaggeredGridMeasureKt$measure$1$33.1
                    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                    {
                        super(1);
                    }

                    @Override // kotlin.jvm.functions.Function1
                    public /* bridge */ /* synthetic */ Unit invoke(Placeable.PlacementScope placementScope2) {
                        invoke2(placementScope2);
                        return Unit.INSTANCE;
                    }

                    /* renamed from: invoke, reason: avoid collision after fix types in other method */
                    public final void invoke2(Placeable.PlacementScope placementScope2) {
                        List<LazyStaggeredGridMeasuredItem> list8 = list7;
                        LazyStaggeredGridMeasureContext lazyStaggeredGridMeasureContext4 = lazyStaggeredGridMeasureContext3;
                        LazyLayoutMeasureScope lazyLayoutMeasureScope6 = lazyLayoutMeasureScope5;
                        int size9 = list8.size();
                        for (int i91 = 0; i91 < size9; i91++) {
                            list8.get(i91).place(placementScope2, lazyStaggeredGridMeasureContext4, lazyLayoutMeasureScope6.isLookingAhead());
                        }
                    }
                });
                ObservableScopeInvalidator.m1277attachToScopeimpl(LazyStaggeredGridMeasureContext.this.getState().m1324getPlacementScopeInvalidatorzYiylxw$foundation_release());
            }
        }, 4, null), f2, z3, lazyStaggeredGridMeasureContext2.getIsVertical(), z8, lazyStaggeredGridMeasureContext2.getResolvedSlots(), lazyStaggeredGridMeasureContext2.getItemProvider().getSpanProvider(), lazyLayoutMeasureScope422, i862, list2, IntSize.m7543constructorimpl((i19 << c) | (i20 & 4294967295L)), i35, i76, lazyStaggeredGridMeasureContext2.getBeforeContentPadding(), lazyStaggeredGridMeasureContext2.getAfterContentPadding(), lazyStaggeredGridMeasureContext2.getMainAxisSpacing(), lazyStaggeredGridMeasureContext2.getCoroutineScope(), null);
    }

    private static final boolean measure$lambda$43$hasSpaceBeforeFirst(int[] iArr, int[] iArr2, LazyStaggeredGridMeasureContext lazyStaggeredGridMeasureContext) {
        int length = iArr.length;
        for (int i = 0; i < length; i++) {
            int i2 = iArr[i];
            if (iArr2[i] < Math.max(-lazyStaggeredGridMeasureContext.getMainAxisSpacing(), 0) && i2 > 0) {
                return true;
            }
        }
        return false;
    }

    private static final boolean measure$lambda$43$misalignedStart(int[] iArr, LazyStaggeredGridMeasureContext lazyStaggeredGridMeasureContext, int[] iArr2, int i) {
        int length = iArr.length;
        for (int i2 = 0; i2 < length; i2++) {
            if (findPreviousItemIndex(lazyStaggeredGridMeasureContext, iArr[i2], i2) == -1 && iArr2[i2] != iArr2[i]) {
                return true;
            }
        }
        int length2 = iArr.length;
        for (int i3 = 0; i3 < length2; i3++) {
            if (findPreviousItemIndex(lazyStaggeredGridMeasureContext, iArr[i3], i3) != -1 && iArr2[i3] >= iArr2[i]) {
                return true;
            }
        }
        int lane = lazyStaggeredGridMeasureContext.getLaneInfo().getLane(0);
        return (lane == 0 || lane == -1 || lane == -2) ? false : true;
    }

    private static final List<LazyStaggeredGridMeasuredItem> calculateVisibleItems(LazyStaggeredGridMeasureContext lazyStaggeredGridMeasureContext, ArrayDeque<LazyStaggeredGridMeasuredItem>[] arrayDequeArr, int[] iArr, int i, int i2, int i3) {
        int i4 = 0;
        for (ArrayDeque<LazyStaggeredGridMeasuredItem> arrayDeque : arrayDequeArr) {
            i4 += arrayDeque.size();
        }
        ArrayList arrayList = new ArrayList(i4);
        while (true) {
            for (ArrayDeque<LazyStaggeredGridMeasuredItem> arrayDeque2 : arrayDequeArr) {
                if (!arrayDeque2.isEmpty()) {
                    int length = arrayDequeArr.length;
                    int i5 = -1;
                    int i6 = Integer.MAX_VALUE;
                    for (int i7 = 0; i7 < length; i7++) {
                        LazyStaggeredGridMeasuredItem firstOrNull = arrayDequeArr[i7].firstOrNull();
                        int index = firstOrNull != null ? firstOrNull.getIndex() : Integer.MAX_VALUE;
                        if (i6 > index) {
                            i5 = i7;
                            i6 = index;
                        }
                    }
                    LazyStaggeredGridMeasuredItem removeFirst = arrayDequeArr[i5].removeFirst();
                    if (removeFirst.getLane() == i5) {
                        long m1326constructorimpl = SpanRange.m1326constructorimpl(removeFirst.getLane(), removeFirst.getSpan());
                        int m1315maxInRangejy6DScQ = m1315maxInRangejy6DScQ(iArr, m1326constructorimpl);
                        int i8 = lazyStaggeredGridMeasureContext.getResolvedSlots().getPositions()[i5];
                        if (removeFirst.getMainAxisSize() + m1315maxInRangejy6DScQ >= i2 && m1315maxInRangejy6DScQ <= i3) {
                            removeFirst.position(m1315maxInRangejy6DScQ, i8, i);
                            arrayList.add(removeFirst);
                        }
                        int i9 = (int) (m1326constructorimpl & 4294967295L);
                        for (int i10 = (int) (m1326constructorimpl >> 32); i10 < i9; i10++) {
                            iArr[i10] = removeFirst.getMainAxisSizeWithSpacings() + m1315maxInRangejy6DScQ;
                        }
                    }
                }
            }
            return arrayList;
        }
    }

    /* JADX WARN: Code restructure failed: missing block: B:16:0x0046, code lost:
    
        r8 = r10.get(r1);
     */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    private static final List<LazyStaggeredGridMeasuredItem> itemsRetainedForLookahead(LazyStaggeredGridMeasureContext lazyStaggeredGridMeasureContext, int i, int i2, boolean z, Function2<? super LazyStaggeredGridMeasuredItem, ? super Integer, Unit> function2) {
        LazyStaggeredGridItemInfo lazyStaggeredGridItemInfo;
        int index;
        int min;
        LazyStaggeredGridItemInfo lazyStaggeredGridItemInfo2;
        if (z && lazyStaggeredGridMeasureContext.getApproachLayoutInfo() != null && !lazyStaggeredGridMeasureContext.getApproachLayoutInfo().getVisibleItemsInfo().isEmpty()) {
            List<LazyStaggeredGridItemInfo> visibleItemsInfo = lazyStaggeredGridMeasureContext.getApproachLayoutInfo().getVisibleItemsInfo();
            int size = visibleItemsInfo.size();
            while (true) {
                size--;
                if (-1 >= size) {
                    lazyStaggeredGridItemInfo = null;
                    break;
                }
                if (visibleItemsInfo.get(size).getIndex() <= i || (size != 0 && visibleItemsInfo.get(size - 1).getIndex() > i)) {
                }
            }
            LazyStaggeredGridItemInfo lazyStaggeredGridItemInfo3 = (LazyStaggeredGridItemInfo) CollectionsKt.last((List) lazyStaggeredGridMeasureContext.getApproachLayoutInfo().getVisibleItemsInfo());
            if (lazyStaggeredGridItemInfo != null && (index = lazyStaggeredGridItemInfo.getIndex()) <= (min = Math.min(lazyStaggeredGridItemInfo3.getIndex(), i2 - 1))) {
                ArrayList arrayList = null;
                while (true) {
                    if (arrayList != null) {
                        int size2 = arrayList.size();
                        for (int i3 = 0; i3 < size2; i3++) {
                            if (arrayList.get(i3).getIndex() == index) {
                                break;
                            }
                        }
                    }
                    if (arrayList == null) {
                        arrayList = new ArrayList();
                    }
                    List<LazyStaggeredGridItemInfo> visibleItemsInfo2 = lazyStaggeredGridMeasureContext.getApproachLayoutInfo().getVisibleItemsInfo();
                    int size3 = visibleItemsInfo2.size();
                    int i4 = 0;
                    while (true) {
                        if (i4 >= size3) {
                            lazyStaggeredGridItemInfo2 = null;
                            break;
                        }
                        lazyStaggeredGridItemInfo2 = visibleItemsInfo2.get(i4);
                        if (lazyStaggeredGridItemInfo2.getIndex() == index) {
                            break;
                        }
                        i4++;
                    }
                    LazyStaggeredGridItemInfo lazyStaggeredGridItemInfo4 = lazyStaggeredGridItemInfo2;
                    int lane = lazyStaggeredGridItemInfo4 != null ? lazyStaggeredGridItemInfo4.getLane() : 0;
                    LazyStaggeredGridMeasuredItem m1320getAndMeasurejy6DScQ = lazyStaggeredGridMeasureContext.getMeasuredItemProvider().m1320getAndMeasurejy6DScQ(index, lazyStaggeredGridMeasureContext.m1311getSpanRangelOCCd4c(lazyStaggeredGridMeasureContext.getItemProvider(), index, lane));
                    arrayList.add(m1320getAndMeasurejy6DScQ);
                    int[] positions = lazyStaggeredGridMeasureContext.getResolvedSlots().getPositions();
                    function2.invoke(m1320getAndMeasurejy6DScQ, Integer.valueOf(positions.length > lane ? positions[lane] : 0));
                    if (index == min) {
                        return arrayList;
                    }
                    index++;
                }
            }
        }
        return null;
    }

    private static final List<LazyStaggeredGridMeasuredItem> calculateExtraItems(LazyStaggeredGridMeasureContext lazyStaggeredGridMeasureContext, Function1<? super LazyStaggeredGridMeasuredItem, Unit> function1, Function1<? super Integer, Boolean> function12, boolean z) {
        List<Integer> pinnedItems = lazyStaggeredGridMeasureContext.getPinnedItems();
        ArrayList arrayList = null;
        if (z) {
            int size = pinnedItems.size() - 1;
            if (size >= 0) {
                while (true) {
                    int i = size - 1;
                    int intValue = pinnedItems.get(size).intValue();
                    if (function12.invoke(Integer.valueOf(intValue)).booleanValue()) {
                        long m1311getSpanRangelOCCd4c = lazyStaggeredGridMeasureContext.m1311getSpanRangelOCCd4c(lazyStaggeredGridMeasureContext.getItemProvider(), intValue, 0);
                        if (arrayList == null) {
                            arrayList = new ArrayList();
                        }
                        LazyStaggeredGridMeasuredItem m1320getAndMeasurejy6DScQ = lazyStaggeredGridMeasureContext.getMeasuredItemProvider().m1320getAndMeasurejy6DScQ(intValue, m1311getSpanRangelOCCd4c);
                        function1.invoke(m1320getAndMeasurejy6DScQ);
                        arrayList.add(m1320getAndMeasurejy6DScQ);
                    }
                    if (i < 0) {
                        break;
                    }
                    size = i;
                }
            }
        } else {
            int size2 = pinnedItems.size();
            for (int i2 = 0; i2 < size2; i2++) {
                int intValue2 = pinnedItems.get(i2).intValue();
                if (function12.invoke(Integer.valueOf(intValue2)).booleanValue()) {
                    long m1311getSpanRangelOCCd4c2 = lazyStaggeredGridMeasureContext.m1311getSpanRangelOCCd4c(lazyStaggeredGridMeasureContext.getItemProvider(), intValue2, 0);
                    if (arrayList == null) {
                        arrayList = new ArrayList();
                    }
                    LazyStaggeredGridMeasuredItem m1320getAndMeasurejy6DScQ2 = lazyStaggeredGridMeasureContext.getMeasuredItemProvider().m1320getAndMeasurejy6DScQ(intValue2, m1311getSpanRangelOCCd4c2);
                    function1.invoke(m1320getAndMeasurejy6DScQ2);
                    arrayList.add(m1320getAndMeasurejy6DScQ2);
                }
            }
        }
        return arrayList == null ? CollectionsKt.emptyList() : arrayList;
    }

    /* renamed from: forEach-nIS5qE8, reason: not valid java name */
    private static final void m1314forEachnIS5qE8(long j, Function1<? super Integer, Unit> function1) {
        int i = (int) (j & 4294967295L);
        for (int i2 = (int) (j >> 32); i2 < i; i2++) {
            function1.invoke(Integer.valueOf(i2));
        }
    }

    private static final void offsetBy(int[] iArr, int i) {
        int length = iArr.length;
        for (int i2 = 0; i2 < length; i2++) {
            iArr[i2] = iArr[i2] + i;
        }
    }

    /* renamed from: maxInRange-jy6DScQ, reason: not valid java name */
    private static final int m1315maxInRangejy6DScQ(int[] iArr, long j) {
        int i = (int) (j & 4294967295L);
        int i2 = Integer.MIN_VALUE;
        for (int i3 = (int) (j >> 32); i3 < i; i3++) {
            i2 = Math.max(i2, iArr[i3]);
        }
        return i2;
    }

    public static /* synthetic */ int indexOfMinValue$default(int[] iArr, int i, int i2, Object obj) {
        if ((i2 & 1) != 0) {
            i = Integer.MIN_VALUE;
        }
        return indexOfMinValue(iArr, i);
    }

    public static final int indexOfMinValue(int[] iArr, int i) {
        int length = iArr.length;
        int i2 = -1;
        int i3 = Integer.MAX_VALUE;
        for (int i4 = 0; i4 < length; i4++) {
            int i5 = i + 1;
            int i6 = iArr[i4];
            if (i5 <= i6 && i6 < i3) {
                i2 = i4;
                i3 = i6;
            }
        }
        return i2;
    }

    private static final <T> int indexOfMinBy(T[] tArr, Function1<? super T, Integer> function1) {
        int length = tArr.length;
        int i = -1;
        int i2 = Integer.MAX_VALUE;
        for (int i3 = 0; i3 < length; i3++) {
            int intValue = function1.invoke(tArr[i3]).intValue();
            if (i2 > intValue) {
                i = i3;
                i2 = intValue;
            }
        }
        return i;
    }

    private static final int indexOfMaxValue(int[] iArr) {
        int length = iArr.length;
        int i = -1;
        int i2 = Integer.MIN_VALUE;
        for (int i3 = 0; i3 < length; i3++) {
            int i4 = iArr[i3];
            if (i2 < i4) {
                i = i3;
                i2 = i4;
            }
        }
        return i;
    }

    private static final int[] transform(int[] iArr, Function1<? super Integer, Integer> function1) {
        int length = iArr.length;
        for (int i = 0; i < length; i++) {
            iArr[i] = function1.invoke(Integer.valueOf(iArr[i])).intValue();
        }
        return iArr;
    }

    private static final void ensureIndicesInRange(LazyStaggeredGridMeasureContext lazyStaggeredGridMeasureContext, int[] iArr, int i) {
        int length = iArr.length - 1;
        if (length < 0) {
            return;
        }
        while (true) {
            int i2 = length - 1;
            while (true) {
                if (iArr[length] < i && lazyStaggeredGridMeasureContext.getLaneInfo().assignedToLane(iArr[length], length)) {
                    break;
                } else {
                    iArr[length] = findPreviousItemIndex(lazyStaggeredGridMeasureContext, iArr[length], length);
                }
            }
            if (iArr[length] >= 0 && !lazyStaggeredGridMeasureContext.isFullSpan(lazyStaggeredGridMeasureContext.getItemProvider(), iArr[length])) {
                lazyStaggeredGridMeasureContext.getLaneInfo().setLane(iArr[length], length);
            }
            if (i2 < 0) {
                return;
            } else {
                length = i2;
            }
        }
    }

    private static final int findPreviousItemIndex(LazyStaggeredGridMeasureContext lazyStaggeredGridMeasureContext, int i, int i2) {
        return lazyStaggeredGridMeasureContext.getLaneInfo().findPreviousItemIndex(i, i2);
    }

    private static final <T> void fastForEach(List<? extends T> list, boolean z, Function1<? super T, Unit> function1) {
        if (z) {
            int size = list.size() - 1;
            if (size < 0) {
                return;
            }
            while (true) {
                int i = size - 1;
                function1.invoke(list.get(size));
                if (i < 0) {
                    return;
                } else {
                    size = i;
                }
            }
        } else {
            int size2 = list.size();
            for (int i2 = 0; i2 < size2; i2++) {
                function1.invoke(list.get(i2));
            }
        }
    }

    static /* synthetic */ void fastForEach$default(List list, boolean z, Function1 function1, int i, Object obj) {
        if ((i & 1) != 0) {
            z = false;
        }
        if (z) {
            int size = list.size() - 1;
            if (size < 0) {
                return;
            }
            while (true) {
                int i2 = size - 1;
                function1.invoke(list.get(size));
                if (i2 < 0) {
                    return;
                } else {
                    size = i2;
                }
            }
        } else {
            int size2 = list.size();
            for (int i3 = 0; i3 < size2; i3++) {
                function1.invoke(list.get(i3));
            }
        }
    }
}
