package androidx.compose.foundation.pager;

import androidx.compose.foundation.CheckScrollableContainerConstraintsKt;
import androidx.compose.foundation.gestures.Orientation;
import androidx.compose.foundation.gestures.snapping.SnapPosition;
import androidx.compose.foundation.layout.PaddingKt;
import androidx.compose.foundation.layout.PaddingValues;
import androidx.compose.foundation.lazy.layout.LazyLayoutBeyondBoundsStateKt;
import androidx.compose.foundation.lazy.layout.LazyLayoutMeasureScope;
import androidx.compose.foundation.lazy.layout.ObservableScopeInvalidator;
import androidx.compose.p000ui.Alignment;
import androidx.compose.p000ui.layout.MeasureResult;
import androidx.compose.p000ui.layout.Placeable;
import androidx.compose.p000ui.unit.Constraints;
import androidx.compose.p000ui.unit.ConstraintsKt;
import androidx.compose.p000ui.unit.IntOffset;
import androidx.compose.runtime.Composer;
import androidx.compose.runtime.ComposerKt;
import androidx.compose.runtime.snapshots.Snapshot;
import androidx.profileinstaller.ProfileVerifier;
import com.android.apksig.internal.apk.AndroidBinXmlParser;
import com.android.apksig.internal.apk.p006v4.V4Signature;
import com.reandroid.arsc.value.ResConfigBase;
import kotlin.Metadata;
import kotlin.Unit;
import kotlin.collections.MapsKt;
import kotlin.jvm.functions.Function0;
import kotlin.jvm.functions.Function1;
import kotlin.jvm.functions.Function2;
import kotlin.jvm.functions.Function3;
import kotlin.ranges.RangesKt;
import kotlinx.coroutines.CoroutineScope;

/* compiled from: PagerMeasurePolicy.kt */
@Metadata(m216d1 = {"\u0000f\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\b\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0004\u001a¡\u0001\u0010\u0000\u001a\u0019\u0012\u0004\u0012\u00020\u0002\u0012\u0004\u0012\u00020\u0003\u0012\u0004\u0012\u00020\u00040\u0001¢\u0006\u0002\b\u00052\f\u0010\u0006\u001a\b\u0012\u0004\u0012\u00020\b0\u00072\u0006\u0010\t\u001a\u00020\n2\u0006\u0010\u000b\u001a\u00020\f2\u0006\u0010\r\u001a\u00020\u000e2\u0006\u0010\u000f\u001a\u00020\u00102\u0006\u0010\u0011\u001a\u00020\u00122\u0006\u0010\u0013\u001a\u00020\u00142\u0006\u0010\u0015\u001a\u00020\u00162\b\u0010\u0017\u001a\u0004\u0018\u00010\u00182\b\u0010\u0019\u001a\u0004\u0018\u00010\u001a2\u0006\u0010\u001b\u001a\u00020\u001c2\u0006\u0010\u001d\u001a\u00020\u001e2\f\u0010\u001f\u001a\b\u0012\u0004\u0012\u00020\u00120\u0007H\u0001ø\u0001\u0000¢\u0006\u0004\b \u0010!\u0082\u0002\u0007\n\u0005\b¡\u001e0\u0001¨\u0006\""}, m217d2 = {"rememberPagerMeasurePolicy", "Lkotlin/Function2;", "Landroidx/compose/foundation/lazy/layout/LazyLayoutMeasureScope;", "Landroidx/compose/ui/unit/Constraints;", "Landroidx/compose/ui/layout/MeasureResult;", "Lkotlin/ExtensionFunctionType;", "itemProviderLambda", "Lkotlin/Function0;", "Landroidx/compose/foundation/pager/PagerLazyLayoutItemProvider;", "state", "Landroidx/compose/foundation/pager/PagerState;", "contentPadding", "Landroidx/compose/foundation/layout/PaddingValues;", "reverseLayout", "", ResConfigBase.NAME_orientation, "Landroidx/compose/foundation/gestures/Orientation;", "beyondViewportPageCount", "", "pageSpacing", "Landroidx/compose/ui/unit/Dp;", "pageSize", "Landroidx/compose/foundation/pager/PageSize;", "horizontalAlignment", "Landroidx/compose/ui/Alignment$Horizontal;", "verticalAlignment", "Landroidx/compose/ui/Alignment$Vertical;", "snapPosition", "Landroidx/compose/foundation/gestures/snapping/SnapPosition;", "coroutineScope", "Lkotlinx/coroutines/CoroutineScope;", "pageCount", "rememberPagerMeasurePolicy-8u0NR3k", "(Lkotlin/jvm/functions/Function0;Landroidx/compose/foundation/pager/PagerState;Landroidx/compose/foundation/layout/PaddingValues;ZLandroidx/compose/foundation/gestures/Orientation;IFLandroidx/compose/foundation/pager/PageSize;Landroidx/compose/ui/Alignment$Horizontal;Landroidx/compose/ui/Alignment$Vertical;Landroidx/compose/foundation/gestures/snapping/SnapPosition;Lkotlinx/coroutines/CoroutineScope;Lkotlin/jvm/functions/Function0;Landroidx/compose/runtime/Composer;II)Lkotlin/jvm/functions/Function2;", "foundation_release"}, m218k = 2, m219mv = {1, 9, 0}, m221xi = 48)
/* loaded from: classes.dex */
public final class PagerMeasurePolicyKt {
    /* JADX WARN: Code restructure failed: missing block: B:22:0x0078, code lost:
    
        if (r34.changed(r4) == false) goto L35;
     */
    /* JADX WARN: Code restructure failed: missing block: B:27:0x0095, code lost:
    
        if (r34.changed(r9) == false) goto L45;
     */
    /* JADX WARN: Code restructure failed: missing block: B:32:0x00b1, code lost:
    
        if (r34.changed(r12) == false) goto L55;
     */
    /* JADX WARN: Code restructure failed: missing block: B:37:0x00cd, code lost:
    
        if (r34.changed(r13) == false) goto L65;
     */
    /* JADX WARN: Code restructure failed: missing block: B:42:0x00e9, code lost:
    
        if (r34.changed(r14) == false) goto L75;
     */
    /* JADX WARN: Code restructure failed: missing block: B:47:0x0102, code lost:
    
        if (r34.changed(r5) == false) goto L85;
     */
    /* JADX WARN: Code restructure failed: missing block: B:57:0x0135, code lost:
    
        if (r34.changed(r2) == false) goto L103;
     */
    /* JADX WARN: Removed duplicated region for block: B:26:0x008f  */
    /* JADX WARN: Removed duplicated region for block: B:31:0x00ab  */
    /* JADX WARN: Removed duplicated region for block: B:36:0x00c7  */
    /* JADX WARN: Removed duplicated region for block: B:41:0x00e3  */
    /* JADX WARN: Removed duplicated region for block: B:46:0x00fc  */
    /* JADX WARN: Removed duplicated region for block: B:51:0x0117  */
    /* JADX WARN: Removed duplicated region for block: B:56:0x012f  */
    /* JADX WARN: Removed duplicated region for block: B:61:0x0155  */
    /* JADX WARN: Removed duplicated region for block: B:65:0x0182  */
    /* JADX WARN: Removed duplicated region for block: B:72:0x0144  */
    /* JADX WARN: Removed duplicated region for block: B:73:0x0138  */
    /* JADX WARN: Removed duplicated region for block: B:79:0x010d  */
    /* JADX WARN: Removed duplicated region for block: B:80:0x0105  */
    /* JADX WARN: Removed duplicated region for block: B:83:0x00f3  */
    /* JADX WARN: Removed duplicated region for block: B:84:0x00ec  */
    /* JADX WARN: Removed duplicated region for block: B:87:0x00d7  */
    /* JADX WARN: Removed duplicated region for block: B:88:0x00d0  */
    /* JADX WARN: Removed duplicated region for block: B:91:0x00bb  */
    /* JADX WARN: Removed duplicated region for block: B:92:0x00b4  */
    /* JADX WARN: Removed duplicated region for block: B:95:0x009f  */
    /* JADX WARN: Removed duplicated region for block: B:96:0x0098  */
    /* renamed from: rememberPagerMeasurePolicy-8u0NR3k, reason: not valid java name */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public static final Function2<LazyLayoutMeasureScope, Constraints, MeasureResult> m1350rememberPagerMeasurePolicy8u0NR3k(final Function0<PagerLazyLayoutItemProvider> function0, final PagerState pagerState, final PaddingValues paddingValues, final boolean z, Orientation orientation, int i, float f, PageSize pageSize, Alignment.Horizontal horizontal, Alignment.Vertical vertical, SnapPosition snapPosition, final CoroutineScope coroutineScope, final Function0<Integer> function02, Composer composer, int i2, int i3) {
        Orientation orientation2;
        boolean z2;
        Alignment.Horizontal horizontal2;
        boolean z3;
        Alignment.Vertical vertical2;
        boolean z4;
        float f2;
        boolean z5;
        PageSize pageSize2;
        boolean z6;
        SnapPosition snapPosition2;
        boolean z7;
        int i4;
        boolean z8;
        boolean changed;
        Object rememberedValue;
        ComposerKt.sourceInformationMarkerStart(composer, 1391419623, "C(rememberPagerMeasurePolicy)P(4,11,1,9,5!1,8:c#ui.unit.Dp,7,3,12,10)57@2305L7411:PagerMeasurePolicy.kt#g6yjnt");
        if (ComposerKt.isTraceInProgress()) {
            ComposerKt.traceEventStart(1391419623, i2, i3, "androidx.compose.foundation.pager.rememberPagerMeasurePolicy (PagerMeasurePolicy.kt:57)");
        }
        ComposerKt.sourceInformationMarkerStart(composer, 35233522, "CC(remember):PagerMeasurePolicy.kt#9igjgp");
        boolean z9 = ((((i2 & 112) ^ 48) > 32 && composer.changed(pagerState)) || (i2 & 48) == 32) | ((((i2 & 896) ^ AndroidBinXmlParser.Chunk.RES_XML_TYPE_RESOURCE_MAP) > 256 && composer.changed(paddingValues)) || (i2 & AndroidBinXmlParser.Chunk.RES_XML_TYPE_RESOURCE_MAP) == 256) | ((((i2 & V4Signature.MAX_SIGNING_INFOS_SIZE) ^ 3072) > 2048 && composer.changed(z)) || (i2 & 3072) == 2048);
        if (((57344 & i2) ^ 24576) > 16384) {
            orientation2 = orientation;
        } else {
            orientation2 = orientation;
        }
        if ((i2 & 24576) != 16384) {
            z2 = false;
            boolean z10 = z9 | z2;
            if (((234881024 & i2) ^ 100663296) <= 67108864) {
                horizontal2 = horizontal;
            } else {
                horizontal2 = horizontal;
            }
            if ((100663296 & i2) != 67108864) {
                z3 = false;
                boolean z11 = z10 | z3;
                if (((1879048192 & i2) ^ 805306368) > 536870912) {
                    vertical2 = vertical;
                } else {
                    vertical2 = vertical;
                }
                if ((805306368 & i2) != 536870912) {
                    z4 = false;
                    boolean z12 = z11 | z4;
                    if (((3670016 & i2) ^ 1572864) <= 1048576) {
                        f2 = f;
                    } else {
                        f2 = f;
                    }
                    if ((1572864 & i2) != 1048576) {
                        z5 = false;
                        boolean z13 = z12 | z5;
                        if (((29360128 & i2) ^ 12582912) > 8388608) {
                            pageSize2 = pageSize;
                        } else {
                            pageSize2 = pageSize;
                        }
                        if ((12582912 & i2) != 8388608) {
                            z6 = false;
                            boolean z14 = z13 | z6;
                            if (((i3 & 14) ^ 6) <= 4) {
                                snapPosition2 = snapPosition;
                            } else {
                                snapPosition2 = snapPosition;
                            }
                            if ((i3 & 6) != 4) {
                                z7 = false;
                                boolean z15 = z14 | z7 | ((((i3 & 896) ^ AndroidBinXmlParser.Chunk.RES_XML_TYPE_RESOURCE_MAP) <= 256 && composer.changed(function02)) || (i3 & AndroidBinXmlParser.Chunk.RES_XML_TYPE_RESOURCE_MAP) == 256);
                                if (((458752 & i2) ^ ProfileVerifier.CompilationStatus.f197xf2722a21) > 131072) {
                                    i4 = i;
                                } else {
                                    i4 = i;
                                }
                                if ((i2 & ProfileVerifier.CompilationStatus.f197xf2722a21) != 131072) {
                                    z8 = false;
                                    changed = z15 | z8 | composer.changed(coroutineScope);
                                    rememberedValue = composer.rememberedValue();
                                    if (!changed || rememberedValue == Composer.INSTANCE.getEmpty()) {
                                        final int i5 = i4;
                                        final SnapPosition snapPosition3 = snapPosition2;
                                        final Alignment.Horizontal horizontal3 = horizontal2;
                                        final Alignment.Vertical vertical3 = vertical2;
                                        final float f3 = f2;
                                        final PageSize pageSize3 = pageSize2;
                                        final Orientation orientation3 = orientation2;
                                        rememberedValue = (Function2) new Function2<LazyLayoutMeasureScope, Constraints, PagerMeasureResult>() { // from class: androidx.compose.foundation.pager.PagerMeasurePolicyKt$rememberPagerMeasurePolicy$1$1
                                            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                                            {
                                                super(2);
                                            }

                                            @Override // kotlin.jvm.functions.Function2
                                            public /* bridge */ /* synthetic */ PagerMeasureResult invoke(LazyLayoutMeasureScope lazyLayoutMeasureScope, Constraints constraints) {
                                                return m1351invoke0kLqBqw(lazyLayoutMeasureScope, constraints.getValue());
                                            }

                                            /* renamed from: invoke-0kLqBqw, reason: not valid java name */
                                            public final PagerMeasureResult m1351invoke0kLqBqw(final LazyLayoutMeasureScope lazyLayoutMeasureScope, final long j) {
                                                int i6;
                                                int i7;
                                                int i8;
                                                int m7330getMaxWidthimpl;
                                                int i9;
                                                long m7499constructorimpl;
                                                ObservableScopeInvalidator.m1277attachToScopeimpl(PagerState.this.m1352getMeasurementScopeInvalidatorzYiylxw$foundation_release());
                                                boolean z16 = orientation3 == Orientation.Vertical;
                                                CheckScrollableContainerConstraintsKt.m635checkScrollableContainerConstraintsK40F9xA(j, z16 ? Orientation.Vertical : Orientation.Horizontal);
                                                PaddingValues paddingValues2 = paddingValues;
                                                if (z16) {
                                                    i6 = lazyLayoutMeasureScope.mo743roundToPx0680j_4(paddingValues2.mo1048calculateLeftPaddingu2uoSUM(lazyLayoutMeasureScope.getLayoutDirection()));
                                                    i7 = lazyLayoutMeasureScope.mo743roundToPx0680j_4(paddingValues.mo1049calculateRightPaddingu2uoSUM(lazyLayoutMeasureScope.getLayoutDirection()));
                                                } else {
                                                    i6 = lazyLayoutMeasureScope.mo743roundToPx0680j_4(PaddingKt.calculateStartPadding(paddingValues2, lazyLayoutMeasureScope.getLayoutDirection()));
                                                    i7 = lazyLayoutMeasureScope.mo743roundToPx0680j_4(PaddingKt.calculateEndPadding(paddingValues, lazyLayoutMeasureScope.getLayoutDirection()));
                                                }
                                                int i10 = lazyLayoutMeasureScope.mo743roundToPx0680j_4(paddingValues.getTop());
                                                int i11 = lazyLayoutMeasureScope.mo743roundToPx0680j_4(paddingValues.getBottom());
                                                final int i12 = i10 + i11;
                                                final int i13 = i6 + i7;
                                                int i14 = z16 ? i12 : i13;
                                                boolean z17 = z;
                                                if (!z16) {
                                                    if (!z17) {
                                                        i8 = i6;
                                                    }
                                                    i8 = i7;
                                                } else if (z17) {
                                                    if (z17) {
                                                        i8 = i11;
                                                    }
                                                    i8 = i7;
                                                } else {
                                                    i8 = i10;
                                                }
                                                int i15 = i14 - i8;
                                                long m7349offsetNN6EwU = ConstraintsKt.m7349offsetNN6EwU(j, -i13, -i12);
                                                LazyLayoutMeasureScope lazyLayoutMeasureScope2 = lazyLayoutMeasureScope;
                                                PagerState.this.setDensity$foundation_release(lazyLayoutMeasureScope2);
                                                int i16 = lazyLayoutMeasureScope.mo743roundToPx0680j_4(f3);
                                                if (z16) {
                                                    m7330getMaxWidthimpl = Constraints.m7329getMaxHeightimpl(j) - i12;
                                                } else {
                                                    m7330getMaxWidthimpl = Constraints.m7330getMaxWidthimpl(j) - i13;
                                                }
                                                if (!z || m7330getMaxWidthimpl > 0) {
                                                    i9 = i16;
                                                    m7499constructorimpl = IntOffset.m7499constructorimpl((i6 << 32) | (i10 & 4294967295L));
                                                } else {
                                                    if (z16) {
                                                        i10 += m7330getMaxWidthimpl;
                                                    } else {
                                                        i6 += m7330getMaxWidthimpl;
                                                    }
                                                    i9 = i16;
                                                    m7499constructorimpl = IntOffset.m7499constructorimpl((i6 << 32) | (i10 & 4294967295L));
                                                }
                                                long j2 = m7499constructorimpl;
                                                int coerceAtLeast = RangesKt.coerceAtLeast(pageSize3.calculateMainAxisPageSize(lazyLayoutMeasureScope2, m7330getMaxWidthimpl, i9), 0);
                                                PagerState.this.m1356setPremeasureConstraintsBRTryo0$foundation_release(ConstraintsKt.Constraints$default(0, orientation3 == Orientation.Vertical ? Constraints.m7330getMaxWidthimpl(m7349offsetNN6EwU) : coerceAtLeast, 0, orientation3 != Orientation.Vertical ? Constraints.m7329getMaxHeightimpl(m7349offsetNN6EwU) : coerceAtLeast, 5, null));
                                                PagerLazyLayoutItemProvider invoke = function0.invoke();
                                                int i17 = m7330getMaxWidthimpl + i8 + i15;
                                                Snapshot.Companion companion = Snapshot.INSTANCE;
                                                PagerState pagerState2 = PagerState.this;
                                                int i18 = m7330getMaxWidthimpl;
                                                SnapPosition snapPosition4 = snapPosition3;
                                                Snapshot currentThreadSnapshot = companion.getCurrentThreadSnapshot();
                                                Function1<Object, Unit> readObserver = currentThreadSnapshot != null ? currentThreadSnapshot.getReadObserver() : null;
                                                Snapshot makeCurrentNonObservable = companion.makeCurrentNonObservable(currentThreadSnapshot);
                                                try {
                                                    int matchScrollPositionWithKey$foundation_release = pagerState2.matchScrollPositionWithKey$foundation_release(invoke, pagerState2.getCurrentPage());
                                                    int i19 = i9;
                                                    int currentPageOffset = PagerKt.currentPageOffset(snapPosition4, i17, coerceAtLeast, i19, i8, i15, pagerState2.getCurrentPage(), pagerState2.getCurrentPageOffsetFraction(), pagerState2.getPageCount());
                                                    Unit unit = Unit.INSTANCE;
                                                    companion.restoreNonObservable(currentThreadSnapshot, makeCurrentNonObservable, readObserver);
                                                    PagerMeasureResult m1349measurePagerbmk8ZPk = PagerMeasureKt.m1349measurePagerbmk8ZPk(lazyLayoutMeasureScope, function02.invoke().intValue(), invoke, i18, i8, i15, i19, matchScrollPositionWithKey$foundation_release, currentPageOffset, m7349offsetNN6EwU, orientation3, vertical3, horizontal3, z, j2, coerceAtLeast, i5, LazyLayoutBeyondBoundsStateKt.calculateLazyLayoutPinnedIndices(invoke, PagerState.this.getPinnedPages(), PagerState.this.getBeyondBoundsInfo()), snapPosition3, PagerState.this.m1353getPlacementScopeInvalidatorzYiylxw$foundation_release(), coroutineScope, new Function3<Integer, Integer, Function1<? super Placeable.PlacementScope, ? extends Unit>, MeasureResult>() { // from class: androidx.compose.foundation.pager.PagerMeasurePolicyKt$rememberPagerMeasurePolicy$1$1$measureResult$1
                                                        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                                                        {
                                                            super(3);
                                                        }

                                                        @Override // kotlin.jvm.functions.Function3
                                                        public /* bridge */ /* synthetic */ MeasureResult invoke(Integer num, Integer num2, Function1<? super Placeable.PlacementScope, ? extends Unit> function1) {
                                                            return invoke(num.intValue(), num2.intValue(), (Function1<? super Placeable.PlacementScope, Unit>) function1);
                                                        }

                                                        public final MeasureResult invoke(int i20, int i21, Function1<? super Placeable.PlacementScope, Unit> function1) {
                                                            return LazyLayoutMeasureScope.this.layout(ConstraintsKt.m7347constrainWidthK40F9xA(j, i20 + i13), ConstraintsKt.m7346constrainHeightK40F9xA(j, i21 + i12), MapsKt.emptyMap(), function1);
                                                        }
                                                    });
                                                    PagerState.applyMeasureResult$foundation_release$default(PagerState.this, m1349measurePagerbmk8ZPk, lazyLayoutMeasureScope.isLookingAhead(), false, 4, null);
                                                    return m1349measurePagerbmk8ZPk;
                                                } catch (Throwable th) {
                                                    companion.restoreNonObservable(currentThreadSnapshot, makeCurrentNonObservable, readObserver);
                                                    throw th;
                                                }
                                            }
                                        };
                                        composer.updateRememberedValue(rememberedValue);
                                    }
                                    Function2<LazyLayoutMeasureScope, Constraints, MeasureResult> function2 = (Function2) rememberedValue;
                                    ComposerKt.sourceInformationMarkerEnd(composer);
                                    if (ComposerKt.isTraceInProgress()) {
                                        ComposerKt.traceEventEnd();
                                    }
                                    ComposerKt.sourceInformationMarkerEnd(composer);
                                    return function2;
                                }
                                z8 = true;
                                changed = z15 | z8 | composer.changed(coroutineScope);
                                rememberedValue = composer.rememberedValue();
                                if (!changed) {
                                }
                                final int i52 = i4;
                                final SnapPosition snapPosition32 = snapPosition2;
                                final Alignment.Horizontal horizontal32 = horizontal2;
                                final Alignment.Vertical vertical32 = vertical2;
                                final float f32 = f2;
                                final PageSize pageSize32 = pageSize2;
                                final Orientation orientation32 = orientation2;
                                rememberedValue = (Function2) new Function2<LazyLayoutMeasureScope, Constraints, PagerMeasureResult>() { // from class: androidx.compose.foundation.pager.PagerMeasurePolicyKt$rememberPagerMeasurePolicy$1$1
                                    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                                    {
                                        super(2);
                                    }

                                    @Override // kotlin.jvm.functions.Function2
                                    public /* bridge */ /* synthetic */ PagerMeasureResult invoke(LazyLayoutMeasureScope lazyLayoutMeasureScope, Constraints constraints) {
                                        return m1351invoke0kLqBqw(lazyLayoutMeasureScope, constraints.getValue());
                                    }

                                    /* renamed from: invoke-0kLqBqw, reason: not valid java name */
                                    public final PagerMeasureResult m1351invoke0kLqBqw(final LazyLayoutMeasureScope lazyLayoutMeasureScope, final long j) {
                                        int i6;
                                        int i7;
                                        int i8;
                                        int m7330getMaxWidthimpl;
                                        int i9;
                                        long m7499constructorimpl;
                                        ObservableScopeInvalidator.m1277attachToScopeimpl(PagerState.this.m1352getMeasurementScopeInvalidatorzYiylxw$foundation_release());
                                        boolean z16 = orientation32 == Orientation.Vertical;
                                        CheckScrollableContainerConstraintsKt.m635checkScrollableContainerConstraintsK40F9xA(j, z16 ? Orientation.Vertical : Orientation.Horizontal);
                                        PaddingValues paddingValues2 = paddingValues;
                                        if (z16) {
                                            i6 = lazyLayoutMeasureScope.mo743roundToPx0680j_4(paddingValues2.mo1048calculateLeftPaddingu2uoSUM(lazyLayoutMeasureScope.getLayoutDirection()));
                                            i7 = lazyLayoutMeasureScope.mo743roundToPx0680j_4(paddingValues.mo1049calculateRightPaddingu2uoSUM(lazyLayoutMeasureScope.getLayoutDirection()));
                                        } else {
                                            i6 = lazyLayoutMeasureScope.mo743roundToPx0680j_4(PaddingKt.calculateStartPadding(paddingValues2, lazyLayoutMeasureScope.getLayoutDirection()));
                                            i7 = lazyLayoutMeasureScope.mo743roundToPx0680j_4(PaddingKt.calculateEndPadding(paddingValues, lazyLayoutMeasureScope.getLayoutDirection()));
                                        }
                                        int i10 = lazyLayoutMeasureScope.mo743roundToPx0680j_4(paddingValues.getTop());
                                        int i11 = lazyLayoutMeasureScope.mo743roundToPx0680j_4(paddingValues.getBottom());
                                        final int i12 = i10 + i11;
                                        final int i13 = i6 + i7;
                                        int i14 = z16 ? i12 : i13;
                                        boolean z17 = z;
                                        if (!z16) {
                                            if (!z17) {
                                                i8 = i6;
                                            }
                                            i8 = i7;
                                        } else if (z17) {
                                            if (z17) {
                                                i8 = i11;
                                            }
                                            i8 = i7;
                                        } else {
                                            i8 = i10;
                                        }
                                        int i15 = i14 - i8;
                                        long m7349offsetNN6EwU = ConstraintsKt.m7349offsetNN6EwU(j, -i13, -i12);
                                        LazyLayoutMeasureScope lazyLayoutMeasureScope2 = lazyLayoutMeasureScope;
                                        PagerState.this.setDensity$foundation_release(lazyLayoutMeasureScope2);
                                        int i16 = lazyLayoutMeasureScope.mo743roundToPx0680j_4(f32);
                                        if (z16) {
                                            m7330getMaxWidthimpl = Constraints.m7329getMaxHeightimpl(j) - i12;
                                        } else {
                                            m7330getMaxWidthimpl = Constraints.m7330getMaxWidthimpl(j) - i13;
                                        }
                                        if (!z || m7330getMaxWidthimpl > 0) {
                                            i9 = i16;
                                            m7499constructorimpl = IntOffset.m7499constructorimpl((i6 << 32) | (i10 & 4294967295L));
                                        } else {
                                            if (z16) {
                                                i10 += m7330getMaxWidthimpl;
                                            } else {
                                                i6 += m7330getMaxWidthimpl;
                                            }
                                            i9 = i16;
                                            m7499constructorimpl = IntOffset.m7499constructorimpl((i6 << 32) | (i10 & 4294967295L));
                                        }
                                        long j2 = m7499constructorimpl;
                                        int coerceAtLeast = RangesKt.coerceAtLeast(pageSize32.calculateMainAxisPageSize(lazyLayoutMeasureScope2, m7330getMaxWidthimpl, i9), 0);
                                        PagerState.this.m1356setPremeasureConstraintsBRTryo0$foundation_release(ConstraintsKt.Constraints$default(0, orientation32 == Orientation.Vertical ? Constraints.m7330getMaxWidthimpl(m7349offsetNN6EwU) : coerceAtLeast, 0, orientation32 != Orientation.Vertical ? Constraints.m7329getMaxHeightimpl(m7349offsetNN6EwU) : coerceAtLeast, 5, null));
                                        PagerLazyLayoutItemProvider invoke = function0.invoke();
                                        int i17 = m7330getMaxWidthimpl + i8 + i15;
                                        Snapshot.Companion companion = Snapshot.INSTANCE;
                                        PagerState pagerState2 = PagerState.this;
                                        int i18 = m7330getMaxWidthimpl;
                                        SnapPosition snapPosition4 = snapPosition32;
                                        Snapshot currentThreadSnapshot = companion.getCurrentThreadSnapshot();
                                        Function1<Object, Unit> readObserver = currentThreadSnapshot != null ? currentThreadSnapshot.getReadObserver() : null;
                                        Snapshot makeCurrentNonObservable = companion.makeCurrentNonObservable(currentThreadSnapshot);
                                        try {
                                            int matchScrollPositionWithKey$foundation_release = pagerState2.matchScrollPositionWithKey$foundation_release(invoke, pagerState2.getCurrentPage());
                                            int i19 = i9;
                                            int currentPageOffset = PagerKt.currentPageOffset(snapPosition4, i17, coerceAtLeast, i19, i8, i15, pagerState2.getCurrentPage(), pagerState2.getCurrentPageOffsetFraction(), pagerState2.getPageCount());
                                            Unit unit = Unit.INSTANCE;
                                            companion.restoreNonObservable(currentThreadSnapshot, makeCurrentNonObservable, readObserver);
                                            PagerMeasureResult m1349measurePagerbmk8ZPk = PagerMeasureKt.m1349measurePagerbmk8ZPk(lazyLayoutMeasureScope, function02.invoke().intValue(), invoke, i18, i8, i15, i19, matchScrollPositionWithKey$foundation_release, currentPageOffset, m7349offsetNN6EwU, orientation32, vertical32, horizontal32, z, j2, coerceAtLeast, i52, LazyLayoutBeyondBoundsStateKt.calculateLazyLayoutPinnedIndices(invoke, PagerState.this.getPinnedPages(), PagerState.this.getBeyondBoundsInfo()), snapPosition32, PagerState.this.m1353getPlacementScopeInvalidatorzYiylxw$foundation_release(), coroutineScope, new Function3<Integer, Integer, Function1<? super Placeable.PlacementScope, ? extends Unit>, MeasureResult>() { // from class: androidx.compose.foundation.pager.PagerMeasurePolicyKt$rememberPagerMeasurePolicy$1$1$measureResult$1
                                                /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                                                {
                                                    super(3);
                                                }

                                                @Override // kotlin.jvm.functions.Function3
                                                public /* bridge */ /* synthetic */ MeasureResult invoke(Integer num, Integer num2, Function1<? super Placeable.PlacementScope, ? extends Unit> function1) {
                                                    return invoke(num.intValue(), num2.intValue(), (Function1<? super Placeable.PlacementScope, Unit>) function1);
                                                }

                                                public final MeasureResult invoke(int i20, int i21, Function1<? super Placeable.PlacementScope, Unit> function1) {
                                                    return LazyLayoutMeasureScope.this.layout(ConstraintsKt.m7347constrainWidthK40F9xA(j, i20 + i13), ConstraintsKt.m7346constrainHeightK40F9xA(j, i21 + i12), MapsKt.emptyMap(), function1);
                                                }
                                            });
                                            PagerState.applyMeasureResult$foundation_release$default(PagerState.this, m1349measurePagerbmk8ZPk, lazyLayoutMeasureScope.isLookingAhead(), false, 4, null);
                                            return m1349measurePagerbmk8ZPk;
                                        } catch (Throwable th) {
                                            companion.restoreNonObservable(currentThreadSnapshot, makeCurrentNonObservable, readObserver);
                                            throw th;
                                        }
                                    }
                                };
                                composer.updateRememberedValue(rememberedValue);
                                Function2<LazyLayoutMeasureScope, Constraints, MeasureResult> function22 = (Function2) rememberedValue;
                                ComposerKt.sourceInformationMarkerEnd(composer);
                                if (ComposerKt.isTraceInProgress()) {
                                }
                                ComposerKt.sourceInformationMarkerEnd(composer);
                                return function22;
                            }
                            z7 = true;
                            boolean z152 = z14 | z7 | ((((i3 & 896) ^ AndroidBinXmlParser.Chunk.RES_XML_TYPE_RESOURCE_MAP) <= 256 && composer.changed(function02)) || (i3 & AndroidBinXmlParser.Chunk.RES_XML_TYPE_RESOURCE_MAP) == 256);
                            if (((458752 & i2) ^ ProfileVerifier.CompilationStatus.f197xf2722a21) > 131072) {
                            }
                            if ((i2 & ProfileVerifier.CompilationStatus.f197xf2722a21) != 131072) {
                            }
                            z8 = true;
                            changed = z152 | z8 | composer.changed(coroutineScope);
                            rememberedValue = composer.rememberedValue();
                            if (!changed) {
                            }
                            final int i522 = i4;
                            final SnapPosition snapPosition322 = snapPosition2;
                            final Alignment.Horizontal horizontal322 = horizontal2;
                            final Alignment.Vertical vertical322 = vertical2;
                            final float f322 = f2;
                            final PageSize pageSize322 = pageSize2;
                            final Orientation orientation322 = orientation2;
                            rememberedValue = (Function2) new Function2<LazyLayoutMeasureScope, Constraints, PagerMeasureResult>() { // from class: androidx.compose.foundation.pager.PagerMeasurePolicyKt$rememberPagerMeasurePolicy$1$1
                                /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                                {
                                    super(2);
                                }

                                @Override // kotlin.jvm.functions.Function2
                                public /* bridge */ /* synthetic */ PagerMeasureResult invoke(LazyLayoutMeasureScope lazyLayoutMeasureScope, Constraints constraints) {
                                    return m1351invoke0kLqBqw(lazyLayoutMeasureScope, constraints.getValue());
                                }

                                /* renamed from: invoke-0kLqBqw, reason: not valid java name */
                                public final PagerMeasureResult m1351invoke0kLqBqw(final LazyLayoutMeasureScope lazyLayoutMeasureScope, final long j) {
                                    int i6;
                                    int i7;
                                    int i8;
                                    int m7330getMaxWidthimpl;
                                    int i9;
                                    long m7499constructorimpl;
                                    ObservableScopeInvalidator.m1277attachToScopeimpl(PagerState.this.m1352getMeasurementScopeInvalidatorzYiylxw$foundation_release());
                                    boolean z16 = orientation322 == Orientation.Vertical;
                                    CheckScrollableContainerConstraintsKt.m635checkScrollableContainerConstraintsK40F9xA(j, z16 ? Orientation.Vertical : Orientation.Horizontal);
                                    PaddingValues paddingValues2 = paddingValues;
                                    if (z16) {
                                        i6 = lazyLayoutMeasureScope.mo743roundToPx0680j_4(paddingValues2.mo1048calculateLeftPaddingu2uoSUM(lazyLayoutMeasureScope.getLayoutDirection()));
                                        i7 = lazyLayoutMeasureScope.mo743roundToPx0680j_4(paddingValues.mo1049calculateRightPaddingu2uoSUM(lazyLayoutMeasureScope.getLayoutDirection()));
                                    } else {
                                        i6 = lazyLayoutMeasureScope.mo743roundToPx0680j_4(PaddingKt.calculateStartPadding(paddingValues2, lazyLayoutMeasureScope.getLayoutDirection()));
                                        i7 = lazyLayoutMeasureScope.mo743roundToPx0680j_4(PaddingKt.calculateEndPadding(paddingValues, lazyLayoutMeasureScope.getLayoutDirection()));
                                    }
                                    int i10 = lazyLayoutMeasureScope.mo743roundToPx0680j_4(paddingValues.getTop());
                                    int i11 = lazyLayoutMeasureScope.mo743roundToPx0680j_4(paddingValues.getBottom());
                                    final int i12 = i10 + i11;
                                    final int i13 = i6 + i7;
                                    int i14 = z16 ? i12 : i13;
                                    boolean z17 = z;
                                    if (!z16) {
                                        if (!z17) {
                                            i8 = i6;
                                        }
                                        i8 = i7;
                                    } else if (z17) {
                                        if (z17) {
                                            i8 = i11;
                                        }
                                        i8 = i7;
                                    } else {
                                        i8 = i10;
                                    }
                                    int i15 = i14 - i8;
                                    long m7349offsetNN6EwU = ConstraintsKt.m7349offsetNN6EwU(j, -i13, -i12);
                                    LazyLayoutMeasureScope lazyLayoutMeasureScope2 = lazyLayoutMeasureScope;
                                    PagerState.this.setDensity$foundation_release(lazyLayoutMeasureScope2);
                                    int i16 = lazyLayoutMeasureScope.mo743roundToPx0680j_4(f322);
                                    if (z16) {
                                        m7330getMaxWidthimpl = Constraints.m7329getMaxHeightimpl(j) - i12;
                                    } else {
                                        m7330getMaxWidthimpl = Constraints.m7330getMaxWidthimpl(j) - i13;
                                    }
                                    if (!z || m7330getMaxWidthimpl > 0) {
                                        i9 = i16;
                                        m7499constructorimpl = IntOffset.m7499constructorimpl((i6 << 32) | (i10 & 4294967295L));
                                    } else {
                                        if (z16) {
                                            i10 += m7330getMaxWidthimpl;
                                        } else {
                                            i6 += m7330getMaxWidthimpl;
                                        }
                                        i9 = i16;
                                        m7499constructorimpl = IntOffset.m7499constructorimpl((i6 << 32) | (i10 & 4294967295L));
                                    }
                                    long j2 = m7499constructorimpl;
                                    int coerceAtLeast = RangesKt.coerceAtLeast(pageSize322.calculateMainAxisPageSize(lazyLayoutMeasureScope2, m7330getMaxWidthimpl, i9), 0);
                                    PagerState.this.m1356setPremeasureConstraintsBRTryo0$foundation_release(ConstraintsKt.Constraints$default(0, orientation322 == Orientation.Vertical ? Constraints.m7330getMaxWidthimpl(m7349offsetNN6EwU) : coerceAtLeast, 0, orientation322 != Orientation.Vertical ? Constraints.m7329getMaxHeightimpl(m7349offsetNN6EwU) : coerceAtLeast, 5, null));
                                    PagerLazyLayoutItemProvider invoke = function0.invoke();
                                    int i17 = m7330getMaxWidthimpl + i8 + i15;
                                    Snapshot.Companion companion = Snapshot.INSTANCE;
                                    PagerState pagerState2 = PagerState.this;
                                    int i18 = m7330getMaxWidthimpl;
                                    SnapPosition snapPosition4 = snapPosition322;
                                    Snapshot currentThreadSnapshot = companion.getCurrentThreadSnapshot();
                                    Function1<Object, Unit> readObserver = currentThreadSnapshot != null ? currentThreadSnapshot.getReadObserver() : null;
                                    Snapshot makeCurrentNonObservable = companion.makeCurrentNonObservable(currentThreadSnapshot);
                                    try {
                                        int matchScrollPositionWithKey$foundation_release = pagerState2.matchScrollPositionWithKey$foundation_release(invoke, pagerState2.getCurrentPage());
                                        int i19 = i9;
                                        int currentPageOffset = PagerKt.currentPageOffset(snapPosition4, i17, coerceAtLeast, i19, i8, i15, pagerState2.getCurrentPage(), pagerState2.getCurrentPageOffsetFraction(), pagerState2.getPageCount());
                                        Unit unit = Unit.INSTANCE;
                                        companion.restoreNonObservable(currentThreadSnapshot, makeCurrentNonObservable, readObserver);
                                        PagerMeasureResult m1349measurePagerbmk8ZPk = PagerMeasureKt.m1349measurePagerbmk8ZPk(lazyLayoutMeasureScope, function02.invoke().intValue(), invoke, i18, i8, i15, i19, matchScrollPositionWithKey$foundation_release, currentPageOffset, m7349offsetNN6EwU, orientation322, vertical322, horizontal322, z, j2, coerceAtLeast, i522, LazyLayoutBeyondBoundsStateKt.calculateLazyLayoutPinnedIndices(invoke, PagerState.this.getPinnedPages(), PagerState.this.getBeyondBoundsInfo()), snapPosition322, PagerState.this.m1353getPlacementScopeInvalidatorzYiylxw$foundation_release(), coroutineScope, new Function3<Integer, Integer, Function1<? super Placeable.PlacementScope, ? extends Unit>, MeasureResult>() { // from class: androidx.compose.foundation.pager.PagerMeasurePolicyKt$rememberPagerMeasurePolicy$1$1$measureResult$1
                                            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                                            {
                                                super(3);
                                            }

                                            @Override // kotlin.jvm.functions.Function3
                                            public /* bridge */ /* synthetic */ MeasureResult invoke(Integer num, Integer num2, Function1<? super Placeable.PlacementScope, ? extends Unit> function1) {
                                                return invoke(num.intValue(), num2.intValue(), (Function1<? super Placeable.PlacementScope, Unit>) function1);
                                            }

                                            public final MeasureResult invoke(int i20, int i21, Function1<? super Placeable.PlacementScope, Unit> function1) {
                                                return LazyLayoutMeasureScope.this.layout(ConstraintsKt.m7347constrainWidthK40F9xA(j, i20 + i13), ConstraintsKt.m7346constrainHeightK40F9xA(j, i21 + i12), MapsKt.emptyMap(), function1);
                                            }
                                        });
                                        PagerState.applyMeasureResult$foundation_release$default(PagerState.this, m1349measurePagerbmk8ZPk, lazyLayoutMeasureScope.isLookingAhead(), false, 4, null);
                                        return m1349measurePagerbmk8ZPk;
                                    } catch (Throwable th) {
                                        companion.restoreNonObservable(currentThreadSnapshot, makeCurrentNonObservable, readObserver);
                                        throw th;
                                    }
                                }
                            };
                            composer.updateRememberedValue(rememberedValue);
                            Function2<LazyLayoutMeasureScope, Constraints, MeasureResult> function222 = (Function2) rememberedValue;
                            ComposerKt.sourceInformationMarkerEnd(composer);
                            if (ComposerKt.isTraceInProgress()) {
                            }
                            ComposerKt.sourceInformationMarkerEnd(composer);
                            return function222;
                        }
                        z6 = true;
                        boolean z142 = z13 | z6;
                        if (((i3 & 14) ^ 6) <= 4) {
                        }
                        if ((i3 & 6) != 4) {
                        }
                        z7 = true;
                        boolean z1522 = z142 | z7 | ((((i3 & 896) ^ AndroidBinXmlParser.Chunk.RES_XML_TYPE_RESOURCE_MAP) <= 256 && composer.changed(function02)) || (i3 & AndroidBinXmlParser.Chunk.RES_XML_TYPE_RESOURCE_MAP) == 256);
                        if (((458752 & i2) ^ ProfileVerifier.CompilationStatus.f197xf2722a21) > 131072) {
                        }
                        if ((i2 & ProfileVerifier.CompilationStatus.f197xf2722a21) != 131072) {
                        }
                        z8 = true;
                        changed = z1522 | z8 | composer.changed(coroutineScope);
                        rememberedValue = composer.rememberedValue();
                        if (!changed) {
                        }
                        final int i5222 = i4;
                        final SnapPosition snapPosition3222 = snapPosition2;
                        final Alignment.Horizontal horizontal3222 = horizontal2;
                        final Alignment.Vertical vertical3222 = vertical2;
                        final float f3222 = f2;
                        final PageSize pageSize3222 = pageSize2;
                        final Orientation orientation3222 = orientation2;
                        rememberedValue = (Function2) new Function2<LazyLayoutMeasureScope, Constraints, PagerMeasureResult>() { // from class: androidx.compose.foundation.pager.PagerMeasurePolicyKt$rememberPagerMeasurePolicy$1$1
                            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                            {
                                super(2);
                            }

                            @Override // kotlin.jvm.functions.Function2
                            public /* bridge */ /* synthetic */ PagerMeasureResult invoke(LazyLayoutMeasureScope lazyLayoutMeasureScope, Constraints constraints) {
                                return m1351invoke0kLqBqw(lazyLayoutMeasureScope, constraints.getValue());
                            }

                            /* renamed from: invoke-0kLqBqw, reason: not valid java name */
                            public final PagerMeasureResult m1351invoke0kLqBqw(final LazyLayoutMeasureScope lazyLayoutMeasureScope, final long j) {
                                int i6;
                                int i7;
                                int i8;
                                int m7330getMaxWidthimpl;
                                int i9;
                                long m7499constructorimpl;
                                ObservableScopeInvalidator.m1277attachToScopeimpl(PagerState.this.m1352getMeasurementScopeInvalidatorzYiylxw$foundation_release());
                                boolean z16 = orientation3222 == Orientation.Vertical;
                                CheckScrollableContainerConstraintsKt.m635checkScrollableContainerConstraintsK40F9xA(j, z16 ? Orientation.Vertical : Orientation.Horizontal);
                                PaddingValues paddingValues2 = paddingValues;
                                if (z16) {
                                    i6 = lazyLayoutMeasureScope.mo743roundToPx0680j_4(paddingValues2.mo1048calculateLeftPaddingu2uoSUM(lazyLayoutMeasureScope.getLayoutDirection()));
                                    i7 = lazyLayoutMeasureScope.mo743roundToPx0680j_4(paddingValues.mo1049calculateRightPaddingu2uoSUM(lazyLayoutMeasureScope.getLayoutDirection()));
                                } else {
                                    i6 = lazyLayoutMeasureScope.mo743roundToPx0680j_4(PaddingKt.calculateStartPadding(paddingValues2, lazyLayoutMeasureScope.getLayoutDirection()));
                                    i7 = lazyLayoutMeasureScope.mo743roundToPx0680j_4(PaddingKt.calculateEndPadding(paddingValues, lazyLayoutMeasureScope.getLayoutDirection()));
                                }
                                int i10 = lazyLayoutMeasureScope.mo743roundToPx0680j_4(paddingValues.getTop());
                                int i11 = lazyLayoutMeasureScope.mo743roundToPx0680j_4(paddingValues.getBottom());
                                final int i12 = i10 + i11;
                                final int i13 = i6 + i7;
                                int i14 = z16 ? i12 : i13;
                                boolean z17 = z;
                                if (!z16) {
                                    if (!z17) {
                                        i8 = i6;
                                    }
                                    i8 = i7;
                                } else if (z17) {
                                    if (z17) {
                                        i8 = i11;
                                    }
                                    i8 = i7;
                                } else {
                                    i8 = i10;
                                }
                                int i15 = i14 - i8;
                                long m7349offsetNN6EwU = ConstraintsKt.m7349offsetNN6EwU(j, -i13, -i12);
                                LazyLayoutMeasureScope lazyLayoutMeasureScope2 = lazyLayoutMeasureScope;
                                PagerState.this.setDensity$foundation_release(lazyLayoutMeasureScope2);
                                int i16 = lazyLayoutMeasureScope.mo743roundToPx0680j_4(f3222);
                                if (z16) {
                                    m7330getMaxWidthimpl = Constraints.m7329getMaxHeightimpl(j) - i12;
                                } else {
                                    m7330getMaxWidthimpl = Constraints.m7330getMaxWidthimpl(j) - i13;
                                }
                                if (!z || m7330getMaxWidthimpl > 0) {
                                    i9 = i16;
                                    m7499constructorimpl = IntOffset.m7499constructorimpl((i6 << 32) | (i10 & 4294967295L));
                                } else {
                                    if (z16) {
                                        i10 += m7330getMaxWidthimpl;
                                    } else {
                                        i6 += m7330getMaxWidthimpl;
                                    }
                                    i9 = i16;
                                    m7499constructorimpl = IntOffset.m7499constructorimpl((i6 << 32) | (i10 & 4294967295L));
                                }
                                long j2 = m7499constructorimpl;
                                int coerceAtLeast = RangesKt.coerceAtLeast(pageSize3222.calculateMainAxisPageSize(lazyLayoutMeasureScope2, m7330getMaxWidthimpl, i9), 0);
                                PagerState.this.m1356setPremeasureConstraintsBRTryo0$foundation_release(ConstraintsKt.Constraints$default(0, orientation3222 == Orientation.Vertical ? Constraints.m7330getMaxWidthimpl(m7349offsetNN6EwU) : coerceAtLeast, 0, orientation3222 != Orientation.Vertical ? Constraints.m7329getMaxHeightimpl(m7349offsetNN6EwU) : coerceAtLeast, 5, null));
                                PagerLazyLayoutItemProvider invoke = function0.invoke();
                                int i17 = m7330getMaxWidthimpl + i8 + i15;
                                Snapshot.Companion companion = Snapshot.INSTANCE;
                                PagerState pagerState2 = PagerState.this;
                                int i18 = m7330getMaxWidthimpl;
                                SnapPosition snapPosition4 = snapPosition3222;
                                Snapshot currentThreadSnapshot = companion.getCurrentThreadSnapshot();
                                Function1<Object, Unit> readObserver = currentThreadSnapshot != null ? currentThreadSnapshot.getReadObserver() : null;
                                Snapshot makeCurrentNonObservable = companion.makeCurrentNonObservable(currentThreadSnapshot);
                                try {
                                    int matchScrollPositionWithKey$foundation_release = pagerState2.matchScrollPositionWithKey$foundation_release(invoke, pagerState2.getCurrentPage());
                                    int i19 = i9;
                                    int currentPageOffset = PagerKt.currentPageOffset(snapPosition4, i17, coerceAtLeast, i19, i8, i15, pagerState2.getCurrentPage(), pagerState2.getCurrentPageOffsetFraction(), pagerState2.getPageCount());
                                    Unit unit = Unit.INSTANCE;
                                    companion.restoreNonObservable(currentThreadSnapshot, makeCurrentNonObservable, readObserver);
                                    PagerMeasureResult m1349measurePagerbmk8ZPk = PagerMeasureKt.m1349measurePagerbmk8ZPk(lazyLayoutMeasureScope, function02.invoke().intValue(), invoke, i18, i8, i15, i19, matchScrollPositionWithKey$foundation_release, currentPageOffset, m7349offsetNN6EwU, orientation3222, vertical3222, horizontal3222, z, j2, coerceAtLeast, i5222, LazyLayoutBeyondBoundsStateKt.calculateLazyLayoutPinnedIndices(invoke, PagerState.this.getPinnedPages(), PagerState.this.getBeyondBoundsInfo()), snapPosition3222, PagerState.this.m1353getPlacementScopeInvalidatorzYiylxw$foundation_release(), coroutineScope, new Function3<Integer, Integer, Function1<? super Placeable.PlacementScope, ? extends Unit>, MeasureResult>() { // from class: androidx.compose.foundation.pager.PagerMeasurePolicyKt$rememberPagerMeasurePolicy$1$1$measureResult$1
                                        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                                        {
                                            super(3);
                                        }

                                        @Override // kotlin.jvm.functions.Function3
                                        public /* bridge */ /* synthetic */ MeasureResult invoke(Integer num, Integer num2, Function1<? super Placeable.PlacementScope, ? extends Unit> function1) {
                                            return invoke(num.intValue(), num2.intValue(), (Function1<? super Placeable.PlacementScope, Unit>) function1);
                                        }

                                        public final MeasureResult invoke(int i20, int i21, Function1<? super Placeable.PlacementScope, Unit> function1) {
                                            return LazyLayoutMeasureScope.this.layout(ConstraintsKt.m7347constrainWidthK40F9xA(j, i20 + i13), ConstraintsKt.m7346constrainHeightK40F9xA(j, i21 + i12), MapsKt.emptyMap(), function1);
                                        }
                                    });
                                    PagerState.applyMeasureResult$foundation_release$default(PagerState.this, m1349measurePagerbmk8ZPk, lazyLayoutMeasureScope.isLookingAhead(), false, 4, null);
                                    return m1349measurePagerbmk8ZPk;
                                } catch (Throwable th) {
                                    companion.restoreNonObservable(currentThreadSnapshot, makeCurrentNonObservable, readObserver);
                                    throw th;
                                }
                            }
                        };
                        composer.updateRememberedValue(rememberedValue);
                        Function2<LazyLayoutMeasureScope, Constraints, MeasureResult> function2222 = (Function2) rememberedValue;
                        ComposerKt.sourceInformationMarkerEnd(composer);
                        if (ComposerKt.isTraceInProgress()) {
                        }
                        ComposerKt.sourceInformationMarkerEnd(composer);
                        return function2222;
                    }
                    z5 = true;
                    boolean z132 = z12 | z5;
                    if (((29360128 & i2) ^ 12582912) > 8388608) {
                    }
                    if ((12582912 & i2) != 8388608) {
                    }
                    z6 = true;
                    boolean z1422 = z132 | z6;
                    if (((i3 & 14) ^ 6) <= 4) {
                    }
                    if ((i3 & 6) != 4) {
                    }
                    z7 = true;
                    boolean z15222 = z1422 | z7 | ((((i3 & 896) ^ AndroidBinXmlParser.Chunk.RES_XML_TYPE_RESOURCE_MAP) <= 256 && composer.changed(function02)) || (i3 & AndroidBinXmlParser.Chunk.RES_XML_TYPE_RESOURCE_MAP) == 256);
                    if (((458752 & i2) ^ ProfileVerifier.CompilationStatus.f197xf2722a21) > 131072) {
                    }
                    if ((i2 & ProfileVerifier.CompilationStatus.f197xf2722a21) != 131072) {
                    }
                    z8 = true;
                    changed = z15222 | z8 | composer.changed(coroutineScope);
                    rememberedValue = composer.rememberedValue();
                    if (!changed) {
                    }
                    final int i52222 = i4;
                    final SnapPosition snapPosition32222 = snapPosition2;
                    final Alignment.Horizontal horizontal32222 = horizontal2;
                    final Alignment.Vertical vertical32222 = vertical2;
                    final float f32222 = f2;
                    final PageSize pageSize32222 = pageSize2;
                    final Orientation orientation32222 = orientation2;
                    rememberedValue = (Function2) new Function2<LazyLayoutMeasureScope, Constraints, PagerMeasureResult>() { // from class: androidx.compose.foundation.pager.PagerMeasurePolicyKt$rememberPagerMeasurePolicy$1$1
                        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                        {
                            super(2);
                        }

                        @Override // kotlin.jvm.functions.Function2
                        public /* bridge */ /* synthetic */ PagerMeasureResult invoke(LazyLayoutMeasureScope lazyLayoutMeasureScope, Constraints constraints) {
                            return m1351invoke0kLqBqw(lazyLayoutMeasureScope, constraints.getValue());
                        }

                        /* renamed from: invoke-0kLqBqw, reason: not valid java name */
                        public final PagerMeasureResult m1351invoke0kLqBqw(final LazyLayoutMeasureScope lazyLayoutMeasureScope, final long j) {
                            int i6;
                            int i7;
                            int i8;
                            int m7330getMaxWidthimpl;
                            int i9;
                            long m7499constructorimpl;
                            ObservableScopeInvalidator.m1277attachToScopeimpl(PagerState.this.m1352getMeasurementScopeInvalidatorzYiylxw$foundation_release());
                            boolean z16 = orientation32222 == Orientation.Vertical;
                            CheckScrollableContainerConstraintsKt.m635checkScrollableContainerConstraintsK40F9xA(j, z16 ? Orientation.Vertical : Orientation.Horizontal);
                            PaddingValues paddingValues2 = paddingValues;
                            if (z16) {
                                i6 = lazyLayoutMeasureScope.mo743roundToPx0680j_4(paddingValues2.mo1048calculateLeftPaddingu2uoSUM(lazyLayoutMeasureScope.getLayoutDirection()));
                                i7 = lazyLayoutMeasureScope.mo743roundToPx0680j_4(paddingValues.mo1049calculateRightPaddingu2uoSUM(lazyLayoutMeasureScope.getLayoutDirection()));
                            } else {
                                i6 = lazyLayoutMeasureScope.mo743roundToPx0680j_4(PaddingKt.calculateStartPadding(paddingValues2, lazyLayoutMeasureScope.getLayoutDirection()));
                                i7 = lazyLayoutMeasureScope.mo743roundToPx0680j_4(PaddingKt.calculateEndPadding(paddingValues, lazyLayoutMeasureScope.getLayoutDirection()));
                            }
                            int i10 = lazyLayoutMeasureScope.mo743roundToPx0680j_4(paddingValues.getTop());
                            int i11 = lazyLayoutMeasureScope.mo743roundToPx0680j_4(paddingValues.getBottom());
                            final int i12 = i10 + i11;
                            final int i13 = i6 + i7;
                            int i14 = z16 ? i12 : i13;
                            boolean z17 = z;
                            if (!z16) {
                                if (!z17) {
                                    i8 = i6;
                                }
                                i8 = i7;
                            } else if (z17) {
                                if (z17) {
                                    i8 = i11;
                                }
                                i8 = i7;
                            } else {
                                i8 = i10;
                            }
                            int i15 = i14 - i8;
                            long m7349offsetNN6EwU = ConstraintsKt.m7349offsetNN6EwU(j, -i13, -i12);
                            LazyLayoutMeasureScope lazyLayoutMeasureScope2 = lazyLayoutMeasureScope;
                            PagerState.this.setDensity$foundation_release(lazyLayoutMeasureScope2);
                            int i16 = lazyLayoutMeasureScope.mo743roundToPx0680j_4(f32222);
                            if (z16) {
                                m7330getMaxWidthimpl = Constraints.m7329getMaxHeightimpl(j) - i12;
                            } else {
                                m7330getMaxWidthimpl = Constraints.m7330getMaxWidthimpl(j) - i13;
                            }
                            if (!z || m7330getMaxWidthimpl > 0) {
                                i9 = i16;
                                m7499constructorimpl = IntOffset.m7499constructorimpl((i6 << 32) | (i10 & 4294967295L));
                            } else {
                                if (z16) {
                                    i10 += m7330getMaxWidthimpl;
                                } else {
                                    i6 += m7330getMaxWidthimpl;
                                }
                                i9 = i16;
                                m7499constructorimpl = IntOffset.m7499constructorimpl((i6 << 32) | (i10 & 4294967295L));
                            }
                            long j2 = m7499constructorimpl;
                            int coerceAtLeast = RangesKt.coerceAtLeast(pageSize32222.calculateMainAxisPageSize(lazyLayoutMeasureScope2, m7330getMaxWidthimpl, i9), 0);
                            PagerState.this.m1356setPremeasureConstraintsBRTryo0$foundation_release(ConstraintsKt.Constraints$default(0, orientation32222 == Orientation.Vertical ? Constraints.m7330getMaxWidthimpl(m7349offsetNN6EwU) : coerceAtLeast, 0, orientation32222 != Orientation.Vertical ? Constraints.m7329getMaxHeightimpl(m7349offsetNN6EwU) : coerceAtLeast, 5, null));
                            PagerLazyLayoutItemProvider invoke = function0.invoke();
                            int i17 = m7330getMaxWidthimpl + i8 + i15;
                            Snapshot.Companion companion = Snapshot.INSTANCE;
                            PagerState pagerState2 = PagerState.this;
                            int i18 = m7330getMaxWidthimpl;
                            SnapPosition snapPosition4 = snapPosition32222;
                            Snapshot currentThreadSnapshot = companion.getCurrentThreadSnapshot();
                            Function1<Object, Unit> readObserver = currentThreadSnapshot != null ? currentThreadSnapshot.getReadObserver() : null;
                            Snapshot makeCurrentNonObservable = companion.makeCurrentNonObservable(currentThreadSnapshot);
                            try {
                                int matchScrollPositionWithKey$foundation_release = pagerState2.matchScrollPositionWithKey$foundation_release(invoke, pagerState2.getCurrentPage());
                                int i19 = i9;
                                int currentPageOffset = PagerKt.currentPageOffset(snapPosition4, i17, coerceAtLeast, i19, i8, i15, pagerState2.getCurrentPage(), pagerState2.getCurrentPageOffsetFraction(), pagerState2.getPageCount());
                                Unit unit = Unit.INSTANCE;
                                companion.restoreNonObservable(currentThreadSnapshot, makeCurrentNonObservable, readObserver);
                                PagerMeasureResult m1349measurePagerbmk8ZPk = PagerMeasureKt.m1349measurePagerbmk8ZPk(lazyLayoutMeasureScope, function02.invoke().intValue(), invoke, i18, i8, i15, i19, matchScrollPositionWithKey$foundation_release, currentPageOffset, m7349offsetNN6EwU, orientation32222, vertical32222, horizontal32222, z, j2, coerceAtLeast, i52222, LazyLayoutBeyondBoundsStateKt.calculateLazyLayoutPinnedIndices(invoke, PagerState.this.getPinnedPages(), PagerState.this.getBeyondBoundsInfo()), snapPosition32222, PagerState.this.m1353getPlacementScopeInvalidatorzYiylxw$foundation_release(), coroutineScope, new Function3<Integer, Integer, Function1<? super Placeable.PlacementScope, ? extends Unit>, MeasureResult>() { // from class: androidx.compose.foundation.pager.PagerMeasurePolicyKt$rememberPagerMeasurePolicy$1$1$measureResult$1
                                    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                                    {
                                        super(3);
                                    }

                                    @Override // kotlin.jvm.functions.Function3
                                    public /* bridge */ /* synthetic */ MeasureResult invoke(Integer num, Integer num2, Function1<? super Placeable.PlacementScope, ? extends Unit> function1) {
                                        return invoke(num.intValue(), num2.intValue(), (Function1<? super Placeable.PlacementScope, Unit>) function1);
                                    }

                                    public final MeasureResult invoke(int i20, int i21, Function1<? super Placeable.PlacementScope, Unit> function1) {
                                        return LazyLayoutMeasureScope.this.layout(ConstraintsKt.m7347constrainWidthK40F9xA(j, i20 + i13), ConstraintsKt.m7346constrainHeightK40F9xA(j, i21 + i12), MapsKt.emptyMap(), function1);
                                    }
                                });
                                PagerState.applyMeasureResult$foundation_release$default(PagerState.this, m1349measurePagerbmk8ZPk, lazyLayoutMeasureScope.isLookingAhead(), false, 4, null);
                                return m1349measurePagerbmk8ZPk;
                            } catch (Throwable th) {
                                companion.restoreNonObservable(currentThreadSnapshot, makeCurrentNonObservable, readObserver);
                                throw th;
                            }
                        }
                    };
                    composer.updateRememberedValue(rememberedValue);
                    Function2<LazyLayoutMeasureScope, Constraints, MeasureResult> function22222 = (Function2) rememberedValue;
                    ComposerKt.sourceInformationMarkerEnd(composer);
                    if (ComposerKt.isTraceInProgress()) {
                    }
                    ComposerKt.sourceInformationMarkerEnd(composer);
                    return function22222;
                }
                z4 = true;
                boolean z122 = z11 | z4;
                if (((3670016 & i2) ^ 1572864) <= 1048576) {
                }
                if ((1572864 & i2) != 1048576) {
                }
                z5 = true;
                boolean z1322 = z122 | z5;
                if (((29360128 & i2) ^ 12582912) > 8388608) {
                }
                if ((12582912 & i2) != 8388608) {
                }
                z6 = true;
                boolean z14222 = z1322 | z6;
                if (((i3 & 14) ^ 6) <= 4) {
                }
                if ((i3 & 6) != 4) {
                }
                z7 = true;
                boolean z152222 = z14222 | z7 | ((((i3 & 896) ^ AndroidBinXmlParser.Chunk.RES_XML_TYPE_RESOURCE_MAP) <= 256 && composer.changed(function02)) || (i3 & AndroidBinXmlParser.Chunk.RES_XML_TYPE_RESOURCE_MAP) == 256);
                if (((458752 & i2) ^ ProfileVerifier.CompilationStatus.f197xf2722a21) > 131072) {
                }
                if ((i2 & ProfileVerifier.CompilationStatus.f197xf2722a21) != 131072) {
                }
                z8 = true;
                changed = z152222 | z8 | composer.changed(coroutineScope);
                rememberedValue = composer.rememberedValue();
                if (!changed) {
                }
                final int i522222 = i4;
                final SnapPosition snapPosition322222 = snapPosition2;
                final Alignment.Horizontal horizontal322222 = horizontal2;
                final Alignment.Vertical vertical322222 = vertical2;
                final float f322222 = f2;
                final PageSize pageSize322222 = pageSize2;
                final Orientation orientation322222 = orientation2;
                rememberedValue = (Function2) new Function2<LazyLayoutMeasureScope, Constraints, PagerMeasureResult>() { // from class: androidx.compose.foundation.pager.PagerMeasurePolicyKt$rememberPagerMeasurePolicy$1$1
                    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                    {
                        super(2);
                    }

                    @Override // kotlin.jvm.functions.Function2
                    public /* bridge */ /* synthetic */ PagerMeasureResult invoke(LazyLayoutMeasureScope lazyLayoutMeasureScope, Constraints constraints) {
                        return m1351invoke0kLqBqw(lazyLayoutMeasureScope, constraints.getValue());
                    }

                    /* renamed from: invoke-0kLqBqw, reason: not valid java name */
                    public final PagerMeasureResult m1351invoke0kLqBqw(final LazyLayoutMeasureScope lazyLayoutMeasureScope, final long j) {
                        int i6;
                        int i7;
                        int i8;
                        int m7330getMaxWidthimpl;
                        int i9;
                        long m7499constructorimpl;
                        ObservableScopeInvalidator.m1277attachToScopeimpl(PagerState.this.m1352getMeasurementScopeInvalidatorzYiylxw$foundation_release());
                        boolean z16 = orientation322222 == Orientation.Vertical;
                        CheckScrollableContainerConstraintsKt.m635checkScrollableContainerConstraintsK40F9xA(j, z16 ? Orientation.Vertical : Orientation.Horizontal);
                        PaddingValues paddingValues2 = paddingValues;
                        if (z16) {
                            i6 = lazyLayoutMeasureScope.mo743roundToPx0680j_4(paddingValues2.mo1048calculateLeftPaddingu2uoSUM(lazyLayoutMeasureScope.getLayoutDirection()));
                            i7 = lazyLayoutMeasureScope.mo743roundToPx0680j_4(paddingValues.mo1049calculateRightPaddingu2uoSUM(lazyLayoutMeasureScope.getLayoutDirection()));
                        } else {
                            i6 = lazyLayoutMeasureScope.mo743roundToPx0680j_4(PaddingKt.calculateStartPadding(paddingValues2, lazyLayoutMeasureScope.getLayoutDirection()));
                            i7 = lazyLayoutMeasureScope.mo743roundToPx0680j_4(PaddingKt.calculateEndPadding(paddingValues, lazyLayoutMeasureScope.getLayoutDirection()));
                        }
                        int i10 = lazyLayoutMeasureScope.mo743roundToPx0680j_4(paddingValues.getTop());
                        int i11 = lazyLayoutMeasureScope.mo743roundToPx0680j_4(paddingValues.getBottom());
                        final int i12 = i10 + i11;
                        final int i13 = i6 + i7;
                        int i14 = z16 ? i12 : i13;
                        boolean z17 = z;
                        if (!z16) {
                            if (!z17) {
                                i8 = i6;
                            }
                            i8 = i7;
                        } else if (z17) {
                            if (z17) {
                                i8 = i11;
                            }
                            i8 = i7;
                        } else {
                            i8 = i10;
                        }
                        int i15 = i14 - i8;
                        long m7349offsetNN6EwU = ConstraintsKt.m7349offsetNN6EwU(j, -i13, -i12);
                        LazyLayoutMeasureScope lazyLayoutMeasureScope2 = lazyLayoutMeasureScope;
                        PagerState.this.setDensity$foundation_release(lazyLayoutMeasureScope2);
                        int i16 = lazyLayoutMeasureScope.mo743roundToPx0680j_4(f322222);
                        if (z16) {
                            m7330getMaxWidthimpl = Constraints.m7329getMaxHeightimpl(j) - i12;
                        } else {
                            m7330getMaxWidthimpl = Constraints.m7330getMaxWidthimpl(j) - i13;
                        }
                        if (!z || m7330getMaxWidthimpl > 0) {
                            i9 = i16;
                            m7499constructorimpl = IntOffset.m7499constructorimpl((i6 << 32) | (i10 & 4294967295L));
                        } else {
                            if (z16) {
                                i10 += m7330getMaxWidthimpl;
                            } else {
                                i6 += m7330getMaxWidthimpl;
                            }
                            i9 = i16;
                            m7499constructorimpl = IntOffset.m7499constructorimpl((i6 << 32) | (i10 & 4294967295L));
                        }
                        long j2 = m7499constructorimpl;
                        int coerceAtLeast = RangesKt.coerceAtLeast(pageSize322222.calculateMainAxisPageSize(lazyLayoutMeasureScope2, m7330getMaxWidthimpl, i9), 0);
                        PagerState.this.m1356setPremeasureConstraintsBRTryo0$foundation_release(ConstraintsKt.Constraints$default(0, orientation322222 == Orientation.Vertical ? Constraints.m7330getMaxWidthimpl(m7349offsetNN6EwU) : coerceAtLeast, 0, orientation322222 != Orientation.Vertical ? Constraints.m7329getMaxHeightimpl(m7349offsetNN6EwU) : coerceAtLeast, 5, null));
                        PagerLazyLayoutItemProvider invoke = function0.invoke();
                        int i17 = m7330getMaxWidthimpl + i8 + i15;
                        Snapshot.Companion companion = Snapshot.INSTANCE;
                        PagerState pagerState2 = PagerState.this;
                        int i18 = m7330getMaxWidthimpl;
                        SnapPosition snapPosition4 = snapPosition322222;
                        Snapshot currentThreadSnapshot = companion.getCurrentThreadSnapshot();
                        Function1<Object, Unit> readObserver = currentThreadSnapshot != null ? currentThreadSnapshot.getReadObserver() : null;
                        Snapshot makeCurrentNonObservable = companion.makeCurrentNonObservable(currentThreadSnapshot);
                        try {
                            int matchScrollPositionWithKey$foundation_release = pagerState2.matchScrollPositionWithKey$foundation_release(invoke, pagerState2.getCurrentPage());
                            int i19 = i9;
                            int currentPageOffset = PagerKt.currentPageOffset(snapPosition4, i17, coerceAtLeast, i19, i8, i15, pagerState2.getCurrentPage(), pagerState2.getCurrentPageOffsetFraction(), pagerState2.getPageCount());
                            Unit unit = Unit.INSTANCE;
                            companion.restoreNonObservable(currentThreadSnapshot, makeCurrentNonObservable, readObserver);
                            PagerMeasureResult m1349measurePagerbmk8ZPk = PagerMeasureKt.m1349measurePagerbmk8ZPk(lazyLayoutMeasureScope, function02.invoke().intValue(), invoke, i18, i8, i15, i19, matchScrollPositionWithKey$foundation_release, currentPageOffset, m7349offsetNN6EwU, orientation322222, vertical322222, horizontal322222, z, j2, coerceAtLeast, i522222, LazyLayoutBeyondBoundsStateKt.calculateLazyLayoutPinnedIndices(invoke, PagerState.this.getPinnedPages(), PagerState.this.getBeyondBoundsInfo()), snapPosition322222, PagerState.this.m1353getPlacementScopeInvalidatorzYiylxw$foundation_release(), coroutineScope, new Function3<Integer, Integer, Function1<? super Placeable.PlacementScope, ? extends Unit>, MeasureResult>() { // from class: androidx.compose.foundation.pager.PagerMeasurePolicyKt$rememberPagerMeasurePolicy$1$1$measureResult$1
                                /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                                {
                                    super(3);
                                }

                                @Override // kotlin.jvm.functions.Function3
                                public /* bridge */ /* synthetic */ MeasureResult invoke(Integer num, Integer num2, Function1<? super Placeable.PlacementScope, ? extends Unit> function1) {
                                    return invoke(num.intValue(), num2.intValue(), (Function1<? super Placeable.PlacementScope, Unit>) function1);
                                }

                                public final MeasureResult invoke(int i20, int i21, Function1<? super Placeable.PlacementScope, Unit> function1) {
                                    return LazyLayoutMeasureScope.this.layout(ConstraintsKt.m7347constrainWidthK40F9xA(j, i20 + i13), ConstraintsKt.m7346constrainHeightK40F9xA(j, i21 + i12), MapsKt.emptyMap(), function1);
                                }
                            });
                            PagerState.applyMeasureResult$foundation_release$default(PagerState.this, m1349measurePagerbmk8ZPk, lazyLayoutMeasureScope.isLookingAhead(), false, 4, null);
                            return m1349measurePagerbmk8ZPk;
                        } catch (Throwable th) {
                            companion.restoreNonObservable(currentThreadSnapshot, makeCurrentNonObservable, readObserver);
                            throw th;
                        }
                    }
                };
                composer.updateRememberedValue(rememberedValue);
                Function2<LazyLayoutMeasureScope, Constraints, MeasureResult> function222222 = (Function2) rememberedValue;
                ComposerKt.sourceInformationMarkerEnd(composer);
                if (ComposerKt.isTraceInProgress()) {
                }
                ComposerKt.sourceInformationMarkerEnd(composer);
                return function222222;
            }
            z3 = true;
            boolean z112 = z10 | z3;
            if (((1879048192 & i2) ^ 805306368) > 536870912) {
            }
            if ((805306368 & i2) != 536870912) {
            }
            z4 = true;
            boolean z1222 = z112 | z4;
            if (((3670016 & i2) ^ 1572864) <= 1048576) {
            }
            if ((1572864 & i2) != 1048576) {
            }
            z5 = true;
            boolean z13222 = z1222 | z5;
            if (((29360128 & i2) ^ 12582912) > 8388608) {
            }
            if ((12582912 & i2) != 8388608) {
            }
            z6 = true;
            boolean z142222 = z13222 | z6;
            if (((i3 & 14) ^ 6) <= 4) {
            }
            if ((i3 & 6) != 4) {
            }
            z7 = true;
            boolean z1522222 = z142222 | z7 | ((((i3 & 896) ^ AndroidBinXmlParser.Chunk.RES_XML_TYPE_RESOURCE_MAP) <= 256 && composer.changed(function02)) || (i3 & AndroidBinXmlParser.Chunk.RES_XML_TYPE_RESOURCE_MAP) == 256);
            if (((458752 & i2) ^ ProfileVerifier.CompilationStatus.f197xf2722a21) > 131072) {
            }
            if ((i2 & ProfileVerifier.CompilationStatus.f197xf2722a21) != 131072) {
            }
            z8 = true;
            changed = z1522222 | z8 | composer.changed(coroutineScope);
            rememberedValue = composer.rememberedValue();
            if (!changed) {
            }
            final int i5222222 = i4;
            final SnapPosition snapPosition3222222 = snapPosition2;
            final Alignment.Horizontal horizontal3222222 = horizontal2;
            final Alignment.Vertical vertical3222222 = vertical2;
            final float f3222222 = f2;
            final PageSize pageSize3222222 = pageSize2;
            final Orientation orientation3222222 = orientation2;
            rememberedValue = (Function2) new Function2<LazyLayoutMeasureScope, Constraints, PagerMeasureResult>() { // from class: androidx.compose.foundation.pager.PagerMeasurePolicyKt$rememberPagerMeasurePolicy$1$1
                /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                {
                    super(2);
                }

                @Override // kotlin.jvm.functions.Function2
                public /* bridge */ /* synthetic */ PagerMeasureResult invoke(LazyLayoutMeasureScope lazyLayoutMeasureScope, Constraints constraints) {
                    return m1351invoke0kLqBqw(lazyLayoutMeasureScope, constraints.getValue());
                }

                /* renamed from: invoke-0kLqBqw, reason: not valid java name */
                public final PagerMeasureResult m1351invoke0kLqBqw(final LazyLayoutMeasureScope lazyLayoutMeasureScope, final long j) {
                    int i6;
                    int i7;
                    int i8;
                    int m7330getMaxWidthimpl;
                    int i9;
                    long m7499constructorimpl;
                    ObservableScopeInvalidator.m1277attachToScopeimpl(PagerState.this.m1352getMeasurementScopeInvalidatorzYiylxw$foundation_release());
                    boolean z16 = orientation3222222 == Orientation.Vertical;
                    CheckScrollableContainerConstraintsKt.m635checkScrollableContainerConstraintsK40F9xA(j, z16 ? Orientation.Vertical : Orientation.Horizontal);
                    PaddingValues paddingValues2 = paddingValues;
                    if (z16) {
                        i6 = lazyLayoutMeasureScope.mo743roundToPx0680j_4(paddingValues2.mo1048calculateLeftPaddingu2uoSUM(lazyLayoutMeasureScope.getLayoutDirection()));
                        i7 = lazyLayoutMeasureScope.mo743roundToPx0680j_4(paddingValues.mo1049calculateRightPaddingu2uoSUM(lazyLayoutMeasureScope.getLayoutDirection()));
                    } else {
                        i6 = lazyLayoutMeasureScope.mo743roundToPx0680j_4(PaddingKt.calculateStartPadding(paddingValues2, lazyLayoutMeasureScope.getLayoutDirection()));
                        i7 = lazyLayoutMeasureScope.mo743roundToPx0680j_4(PaddingKt.calculateEndPadding(paddingValues, lazyLayoutMeasureScope.getLayoutDirection()));
                    }
                    int i10 = lazyLayoutMeasureScope.mo743roundToPx0680j_4(paddingValues.getTop());
                    int i11 = lazyLayoutMeasureScope.mo743roundToPx0680j_4(paddingValues.getBottom());
                    final int i12 = i10 + i11;
                    final int i13 = i6 + i7;
                    int i14 = z16 ? i12 : i13;
                    boolean z17 = z;
                    if (!z16) {
                        if (!z17) {
                            i8 = i6;
                        }
                        i8 = i7;
                    } else if (z17) {
                        if (z17) {
                            i8 = i11;
                        }
                        i8 = i7;
                    } else {
                        i8 = i10;
                    }
                    int i15 = i14 - i8;
                    long m7349offsetNN6EwU = ConstraintsKt.m7349offsetNN6EwU(j, -i13, -i12);
                    LazyLayoutMeasureScope lazyLayoutMeasureScope2 = lazyLayoutMeasureScope;
                    PagerState.this.setDensity$foundation_release(lazyLayoutMeasureScope2);
                    int i16 = lazyLayoutMeasureScope.mo743roundToPx0680j_4(f3222222);
                    if (z16) {
                        m7330getMaxWidthimpl = Constraints.m7329getMaxHeightimpl(j) - i12;
                    } else {
                        m7330getMaxWidthimpl = Constraints.m7330getMaxWidthimpl(j) - i13;
                    }
                    if (!z || m7330getMaxWidthimpl > 0) {
                        i9 = i16;
                        m7499constructorimpl = IntOffset.m7499constructorimpl((i6 << 32) | (i10 & 4294967295L));
                    } else {
                        if (z16) {
                            i10 += m7330getMaxWidthimpl;
                        } else {
                            i6 += m7330getMaxWidthimpl;
                        }
                        i9 = i16;
                        m7499constructorimpl = IntOffset.m7499constructorimpl((i6 << 32) | (i10 & 4294967295L));
                    }
                    long j2 = m7499constructorimpl;
                    int coerceAtLeast = RangesKt.coerceAtLeast(pageSize3222222.calculateMainAxisPageSize(lazyLayoutMeasureScope2, m7330getMaxWidthimpl, i9), 0);
                    PagerState.this.m1356setPremeasureConstraintsBRTryo0$foundation_release(ConstraintsKt.Constraints$default(0, orientation3222222 == Orientation.Vertical ? Constraints.m7330getMaxWidthimpl(m7349offsetNN6EwU) : coerceAtLeast, 0, orientation3222222 != Orientation.Vertical ? Constraints.m7329getMaxHeightimpl(m7349offsetNN6EwU) : coerceAtLeast, 5, null));
                    PagerLazyLayoutItemProvider invoke = function0.invoke();
                    int i17 = m7330getMaxWidthimpl + i8 + i15;
                    Snapshot.Companion companion = Snapshot.INSTANCE;
                    PagerState pagerState2 = PagerState.this;
                    int i18 = m7330getMaxWidthimpl;
                    SnapPosition snapPosition4 = snapPosition3222222;
                    Snapshot currentThreadSnapshot = companion.getCurrentThreadSnapshot();
                    Function1<Object, Unit> readObserver = currentThreadSnapshot != null ? currentThreadSnapshot.getReadObserver() : null;
                    Snapshot makeCurrentNonObservable = companion.makeCurrentNonObservable(currentThreadSnapshot);
                    try {
                        int matchScrollPositionWithKey$foundation_release = pagerState2.matchScrollPositionWithKey$foundation_release(invoke, pagerState2.getCurrentPage());
                        int i19 = i9;
                        int currentPageOffset = PagerKt.currentPageOffset(snapPosition4, i17, coerceAtLeast, i19, i8, i15, pagerState2.getCurrentPage(), pagerState2.getCurrentPageOffsetFraction(), pagerState2.getPageCount());
                        Unit unit = Unit.INSTANCE;
                        companion.restoreNonObservable(currentThreadSnapshot, makeCurrentNonObservable, readObserver);
                        PagerMeasureResult m1349measurePagerbmk8ZPk = PagerMeasureKt.m1349measurePagerbmk8ZPk(lazyLayoutMeasureScope, function02.invoke().intValue(), invoke, i18, i8, i15, i19, matchScrollPositionWithKey$foundation_release, currentPageOffset, m7349offsetNN6EwU, orientation3222222, vertical3222222, horizontal3222222, z, j2, coerceAtLeast, i5222222, LazyLayoutBeyondBoundsStateKt.calculateLazyLayoutPinnedIndices(invoke, PagerState.this.getPinnedPages(), PagerState.this.getBeyondBoundsInfo()), snapPosition3222222, PagerState.this.m1353getPlacementScopeInvalidatorzYiylxw$foundation_release(), coroutineScope, new Function3<Integer, Integer, Function1<? super Placeable.PlacementScope, ? extends Unit>, MeasureResult>() { // from class: androidx.compose.foundation.pager.PagerMeasurePolicyKt$rememberPagerMeasurePolicy$1$1$measureResult$1
                            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                            {
                                super(3);
                            }

                            @Override // kotlin.jvm.functions.Function3
                            public /* bridge */ /* synthetic */ MeasureResult invoke(Integer num, Integer num2, Function1<? super Placeable.PlacementScope, ? extends Unit> function1) {
                                return invoke(num.intValue(), num2.intValue(), (Function1<? super Placeable.PlacementScope, Unit>) function1);
                            }

                            public final MeasureResult invoke(int i20, int i21, Function1<? super Placeable.PlacementScope, Unit> function1) {
                                return LazyLayoutMeasureScope.this.layout(ConstraintsKt.m7347constrainWidthK40F9xA(j, i20 + i13), ConstraintsKt.m7346constrainHeightK40F9xA(j, i21 + i12), MapsKt.emptyMap(), function1);
                            }
                        });
                        PagerState.applyMeasureResult$foundation_release$default(PagerState.this, m1349measurePagerbmk8ZPk, lazyLayoutMeasureScope.isLookingAhead(), false, 4, null);
                        return m1349measurePagerbmk8ZPk;
                    } catch (Throwable th) {
                        companion.restoreNonObservable(currentThreadSnapshot, makeCurrentNonObservable, readObserver);
                        throw th;
                    }
                }
            };
            composer.updateRememberedValue(rememberedValue);
            Function2<LazyLayoutMeasureScope, Constraints, MeasureResult> function2222222 = (Function2) rememberedValue;
            ComposerKt.sourceInformationMarkerEnd(composer);
            if (ComposerKt.isTraceInProgress()) {
            }
            ComposerKt.sourceInformationMarkerEnd(composer);
            return function2222222;
        }
        z2 = true;
        boolean z102 = z9 | z2;
        if (((234881024 & i2) ^ 100663296) <= 67108864) {
        }
        if ((100663296 & i2) != 67108864) {
        }
        z3 = true;
        boolean z1122 = z102 | z3;
        if (((1879048192 & i2) ^ 805306368) > 536870912) {
        }
        if ((805306368 & i2) != 536870912) {
        }
        z4 = true;
        boolean z12222 = z1122 | z4;
        if (((3670016 & i2) ^ 1572864) <= 1048576) {
        }
        if ((1572864 & i2) != 1048576) {
        }
        z5 = true;
        boolean z132222 = z12222 | z5;
        if (((29360128 & i2) ^ 12582912) > 8388608) {
        }
        if ((12582912 & i2) != 8388608) {
        }
        z6 = true;
        boolean z1422222 = z132222 | z6;
        if (((i3 & 14) ^ 6) <= 4) {
        }
        if ((i3 & 6) != 4) {
        }
        z7 = true;
        boolean z15222222 = z1422222 | z7 | ((((i3 & 896) ^ AndroidBinXmlParser.Chunk.RES_XML_TYPE_RESOURCE_MAP) <= 256 && composer.changed(function02)) || (i3 & AndroidBinXmlParser.Chunk.RES_XML_TYPE_RESOURCE_MAP) == 256);
        if (((458752 & i2) ^ ProfileVerifier.CompilationStatus.f197xf2722a21) > 131072) {
        }
        if ((i2 & ProfileVerifier.CompilationStatus.f197xf2722a21) != 131072) {
        }
        z8 = true;
        changed = z15222222 | z8 | composer.changed(coroutineScope);
        rememberedValue = composer.rememberedValue();
        if (!changed) {
        }
        final int i52222222 = i4;
        final SnapPosition snapPosition32222222 = snapPosition2;
        final Alignment.Horizontal horizontal32222222 = horizontal2;
        final Alignment.Vertical vertical32222222 = vertical2;
        final float f32222222 = f2;
        final PageSize pageSize32222222 = pageSize2;
        final Orientation orientation32222222 = orientation2;
        rememberedValue = (Function2) new Function2<LazyLayoutMeasureScope, Constraints, PagerMeasureResult>() { // from class: androidx.compose.foundation.pager.PagerMeasurePolicyKt$rememberPagerMeasurePolicy$1$1
            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            {
                super(2);
            }

            @Override // kotlin.jvm.functions.Function2
            public /* bridge */ /* synthetic */ PagerMeasureResult invoke(LazyLayoutMeasureScope lazyLayoutMeasureScope, Constraints constraints) {
                return m1351invoke0kLqBqw(lazyLayoutMeasureScope, constraints.getValue());
            }

            /* renamed from: invoke-0kLqBqw, reason: not valid java name */
            public final PagerMeasureResult m1351invoke0kLqBqw(final LazyLayoutMeasureScope lazyLayoutMeasureScope, final long j) {
                int i6;
                int i7;
                int i8;
                int m7330getMaxWidthimpl;
                int i9;
                long m7499constructorimpl;
                ObservableScopeInvalidator.m1277attachToScopeimpl(PagerState.this.m1352getMeasurementScopeInvalidatorzYiylxw$foundation_release());
                boolean z16 = orientation32222222 == Orientation.Vertical;
                CheckScrollableContainerConstraintsKt.m635checkScrollableContainerConstraintsK40F9xA(j, z16 ? Orientation.Vertical : Orientation.Horizontal);
                PaddingValues paddingValues2 = paddingValues;
                if (z16) {
                    i6 = lazyLayoutMeasureScope.mo743roundToPx0680j_4(paddingValues2.mo1048calculateLeftPaddingu2uoSUM(lazyLayoutMeasureScope.getLayoutDirection()));
                    i7 = lazyLayoutMeasureScope.mo743roundToPx0680j_4(paddingValues.mo1049calculateRightPaddingu2uoSUM(lazyLayoutMeasureScope.getLayoutDirection()));
                } else {
                    i6 = lazyLayoutMeasureScope.mo743roundToPx0680j_4(PaddingKt.calculateStartPadding(paddingValues2, lazyLayoutMeasureScope.getLayoutDirection()));
                    i7 = lazyLayoutMeasureScope.mo743roundToPx0680j_4(PaddingKt.calculateEndPadding(paddingValues, lazyLayoutMeasureScope.getLayoutDirection()));
                }
                int i10 = lazyLayoutMeasureScope.mo743roundToPx0680j_4(paddingValues.getTop());
                int i11 = lazyLayoutMeasureScope.mo743roundToPx0680j_4(paddingValues.getBottom());
                final int i12 = i10 + i11;
                final int i13 = i6 + i7;
                int i14 = z16 ? i12 : i13;
                boolean z17 = z;
                if (!z16) {
                    if (!z17) {
                        i8 = i6;
                    }
                    i8 = i7;
                } else if (z17) {
                    if (z17) {
                        i8 = i11;
                    }
                    i8 = i7;
                } else {
                    i8 = i10;
                }
                int i15 = i14 - i8;
                long m7349offsetNN6EwU = ConstraintsKt.m7349offsetNN6EwU(j, -i13, -i12);
                LazyLayoutMeasureScope lazyLayoutMeasureScope2 = lazyLayoutMeasureScope;
                PagerState.this.setDensity$foundation_release(lazyLayoutMeasureScope2);
                int i16 = lazyLayoutMeasureScope.mo743roundToPx0680j_4(f32222222);
                if (z16) {
                    m7330getMaxWidthimpl = Constraints.m7329getMaxHeightimpl(j) - i12;
                } else {
                    m7330getMaxWidthimpl = Constraints.m7330getMaxWidthimpl(j) - i13;
                }
                if (!z || m7330getMaxWidthimpl > 0) {
                    i9 = i16;
                    m7499constructorimpl = IntOffset.m7499constructorimpl((i6 << 32) | (i10 & 4294967295L));
                } else {
                    if (z16) {
                        i10 += m7330getMaxWidthimpl;
                    } else {
                        i6 += m7330getMaxWidthimpl;
                    }
                    i9 = i16;
                    m7499constructorimpl = IntOffset.m7499constructorimpl((i6 << 32) | (i10 & 4294967295L));
                }
                long j2 = m7499constructorimpl;
                int coerceAtLeast = RangesKt.coerceAtLeast(pageSize32222222.calculateMainAxisPageSize(lazyLayoutMeasureScope2, m7330getMaxWidthimpl, i9), 0);
                PagerState.this.m1356setPremeasureConstraintsBRTryo0$foundation_release(ConstraintsKt.Constraints$default(0, orientation32222222 == Orientation.Vertical ? Constraints.m7330getMaxWidthimpl(m7349offsetNN6EwU) : coerceAtLeast, 0, orientation32222222 != Orientation.Vertical ? Constraints.m7329getMaxHeightimpl(m7349offsetNN6EwU) : coerceAtLeast, 5, null));
                PagerLazyLayoutItemProvider invoke = function0.invoke();
                int i17 = m7330getMaxWidthimpl + i8 + i15;
                Snapshot.Companion companion = Snapshot.INSTANCE;
                PagerState pagerState2 = PagerState.this;
                int i18 = m7330getMaxWidthimpl;
                SnapPosition snapPosition4 = snapPosition32222222;
                Snapshot currentThreadSnapshot = companion.getCurrentThreadSnapshot();
                Function1<Object, Unit> readObserver = currentThreadSnapshot != null ? currentThreadSnapshot.getReadObserver() : null;
                Snapshot makeCurrentNonObservable = companion.makeCurrentNonObservable(currentThreadSnapshot);
                try {
                    int matchScrollPositionWithKey$foundation_release = pagerState2.matchScrollPositionWithKey$foundation_release(invoke, pagerState2.getCurrentPage());
                    int i19 = i9;
                    int currentPageOffset = PagerKt.currentPageOffset(snapPosition4, i17, coerceAtLeast, i19, i8, i15, pagerState2.getCurrentPage(), pagerState2.getCurrentPageOffsetFraction(), pagerState2.getPageCount());
                    Unit unit = Unit.INSTANCE;
                    companion.restoreNonObservable(currentThreadSnapshot, makeCurrentNonObservable, readObserver);
                    PagerMeasureResult m1349measurePagerbmk8ZPk = PagerMeasureKt.m1349measurePagerbmk8ZPk(lazyLayoutMeasureScope, function02.invoke().intValue(), invoke, i18, i8, i15, i19, matchScrollPositionWithKey$foundation_release, currentPageOffset, m7349offsetNN6EwU, orientation32222222, vertical32222222, horizontal32222222, z, j2, coerceAtLeast, i52222222, LazyLayoutBeyondBoundsStateKt.calculateLazyLayoutPinnedIndices(invoke, PagerState.this.getPinnedPages(), PagerState.this.getBeyondBoundsInfo()), snapPosition32222222, PagerState.this.m1353getPlacementScopeInvalidatorzYiylxw$foundation_release(), coroutineScope, new Function3<Integer, Integer, Function1<? super Placeable.PlacementScope, ? extends Unit>, MeasureResult>() { // from class: androidx.compose.foundation.pager.PagerMeasurePolicyKt$rememberPagerMeasurePolicy$1$1$measureResult$1
                        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                        {
                            super(3);
                        }

                        @Override // kotlin.jvm.functions.Function3
                        public /* bridge */ /* synthetic */ MeasureResult invoke(Integer num, Integer num2, Function1<? super Placeable.PlacementScope, ? extends Unit> function1) {
                            return invoke(num.intValue(), num2.intValue(), (Function1<? super Placeable.PlacementScope, Unit>) function1);
                        }

                        public final MeasureResult invoke(int i20, int i21, Function1<? super Placeable.PlacementScope, Unit> function1) {
                            return LazyLayoutMeasureScope.this.layout(ConstraintsKt.m7347constrainWidthK40F9xA(j, i20 + i13), ConstraintsKt.m7346constrainHeightK40F9xA(j, i21 + i12), MapsKt.emptyMap(), function1);
                        }
                    });
                    PagerState.applyMeasureResult$foundation_release$default(PagerState.this, m1349measurePagerbmk8ZPk, lazyLayoutMeasureScope.isLookingAhead(), false, 4, null);
                    return m1349measurePagerbmk8ZPk;
                } catch (Throwable th) {
                    companion.restoreNonObservable(currentThreadSnapshot, makeCurrentNonObservable, readObserver);
                    throw th;
                }
            }
        };
        composer.updateRememberedValue(rememberedValue);
        Function2<LazyLayoutMeasureScope, Constraints, MeasureResult> function22222222 = (Function2) rememberedValue;
        ComposerKt.sourceInformationMarkerEnd(composer);
        if (ComposerKt.isTraceInProgress()) {
        }
        ComposerKt.sourceInformationMarkerEnd(composer);
        return function22222222;
    }
}
