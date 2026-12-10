package androidx.compose.foundation.lazy.grid;

import androidx.compose.foundation.CheckScrollableContainerConstraintsKt;
import androidx.compose.foundation.OverscrollEffect;
import androidx.compose.foundation.ScrollingContainerKt;
import androidx.compose.foundation.gestures.FlingBehavior;
import androidx.compose.foundation.gestures.Orientation;
import androidx.compose.foundation.gestures.ScrollableDefaults;
import androidx.compose.foundation.internal.InlineClassHelperKt;
import androidx.compose.foundation.layout.Arrangement;
import androidx.compose.foundation.layout.PaddingKt;
import androidx.compose.foundation.layout.PaddingValues;
import androidx.compose.foundation.lazy.grid.LazyGridSpanLayoutProvider;
import androidx.compose.foundation.lazy.layout.LazyLayoutBeyondBoundsModifierLocalKt;
import androidx.compose.foundation.lazy.layout.LazyLayoutBeyondBoundsStateKt;
import androidx.compose.foundation.lazy.layout.LazyLayoutKt;
import androidx.compose.foundation.lazy.layout.LazyLayoutMeasureScope;
import androidx.compose.foundation.lazy.layout.LazyLayoutSemanticState;
import androidx.compose.foundation.lazy.layout.LazyLayoutSemanticsKt;
import androidx.compose.foundation.lazy.layout.ObservableScopeInvalidator;
import androidx.compose.foundation.lazy.layout.StickyItemsPlacement;
import androidx.compose.p000ui.Modifier;
import androidx.compose.p000ui.graphics.GraphicsContext;
import androidx.compose.p000ui.layout.MeasureResult;
import androidx.compose.p000ui.layout.Placeable;
import androidx.compose.p000ui.platform.CompositionLocalsKt;
import androidx.compose.p000ui.unit.C0723Dp;
import androidx.compose.p000ui.unit.Constraints;
import androidx.compose.p000ui.unit.ConstraintsKt;
import androidx.compose.p000ui.unit.IntOffset;
import androidx.compose.runtime.Composer;
import androidx.compose.runtime.ComposerKt;
import androidx.compose.runtime.CompositionLocal;
import androidx.compose.runtime.EffectsKt;
import androidx.compose.runtime.ProvidableCompositionLocal;
import androidx.compose.runtime.RecomposeScopeImplKt;
import androidx.compose.runtime.ScopeUpdateScope;
import androidx.compose.runtime.snapshots.Snapshot;
import androidx.core.view.accessibility.AccessibilityEventCompat;
import androidx.profileinstaller.ProfileVerifier;
import com.android.apksig.internal.apk.AndroidBinXmlParser;
import com.android.apksig.internal.apk.p006v4.V4Signature;
import java.util.ArrayList;
import java.util.List;
import kotlin.KotlinNothingValueException;
import kotlin.Metadata;
import kotlin.Pair;
import kotlin.TuplesKt;
import kotlin.Unit;
import kotlin.collections.MapsKt;
import kotlin.coroutines.EmptyCoroutineContext;
import kotlin.jvm.functions.Function0;
import kotlin.jvm.functions.Function1;
import kotlin.jvm.functions.Function2;
import kotlin.jvm.functions.Function3;
import kotlinx.coroutines.CoroutineScope;

/* compiled from: LazyGrid.kt */
@Metadata(m216d1 = {"\u0000\u0082\u0001\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\u001a\u0088\u0001\u0010\u0000\u001a\u00020\u00012\b\b\u0002\u0010\u0002\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u00052\u0006\u0010\u0006\u001a\u00020\u00072\b\b\u0002\u0010\b\u001a\u00020\t2\b\b\u0002\u0010\n\u001a\u00020\u000b2\u0006\u0010\f\u001a\u00020\u000b2\b\b\u0002\u0010\r\u001a\u00020\u000e2\u0006\u0010\u000f\u001a\u00020\u000b2\b\u0010\u0010\u001a\u0004\u0018\u00010\u00112\u0006\u0010\u0012\u001a\u00020\u00132\u0006\u0010\u0014\u001a\u00020\u00152\u0017\u0010\u0016\u001a\u0013\u0012\u0004\u0012\u00020\u0018\u0012\u0004\u0012\u00020\u00010\u0017¢\u0006\u0002\b\u0019H\u0001¢\u0006\u0002\u0010\u001a\u001a\u0088\u0001\u0010\u001b\u001a\u0019\u0012\u0004\u0012\u00020\u001d\u0012\u0004\u0012\u00020\u001e\u0012\u0004\u0012\u00020\u001f0\u001c¢\u0006\u0002\b\u00192\f\u0010 \u001a\b\u0012\u0004\u0012\u00020\"0!2\u0006\u0010\u0004\u001a\u00020\u00052\u0006\u0010\u0006\u001a\u00020\u00072\u0006\u0010\b\u001a\u00020\t2\u0006\u0010\n\u001a\u00020\u000b2\u0006\u0010\f\u001a\u00020\u000b2\b\u0010\u0014\u001a\u0004\u0018\u00010\u00152\b\u0010\u0012\u001a\u0004\u0018\u00010\u00132\u0006\u0010#\u001a\u00020$2\u0006\u0010%\u001a\u00020&2\b\u0010'\u001a\u0004\u0018\u00010(H\u0003¢\u0006\u0002\u0010)¨\u0006*"}, m217d2 = {"LazyGrid", "", "modifier", "Landroidx/compose/ui/Modifier;", "state", "Landroidx/compose/foundation/lazy/grid/LazyGridState;", "slots", "Landroidx/compose/foundation/lazy/grid/LazyGridSlotsProvider;", "contentPadding", "Landroidx/compose/foundation/layout/PaddingValues;", "reverseLayout", "", "isVertical", "flingBehavior", "Landroidx/compose/foundation/gestures/FlingBehavior;", "userScrollEnabled", "overscrollEffect", "Landroidx/compose/foundation/OverscrollEffect;", "verticalArrangement", "Landroidx/compose/foundation/layout/Arrangement$Vertical;", "horizontalArrangement", "Landroidx/compose/foundation/layout/Arrangement$Horizontal;", "content", "Lkotlin/Function1;", "Landroidx/compose/foundation/lazy/grid/LazyGridScope;", "Lkotlin/ExtensionFunctionType;", "(Landroidx/compose/ui/Modifier;Landroidx/compose/foundation/lazy/grid/LazyGridState;Landroidx/compose/foundation/lazy/grid/LazyGridSlotsProvider;Landroidx/compose/foundation/layout/PaddingValues;ZZLandroidx/compose/foundation/gestures/FlingBehavior;ZLandroidx/compose/foundation/OverscrollEffect;Landroidx/compose/foundation/layout/Arrangement$Vertical;Landroidx/compose/foundation/layout/Arrangement$Horizontal;Lkotlin/jvm/functions/Function1;Landroidx/compose/runtime/Composer;III)V", "rememberLazyGridMeasurePolicy", "Lkotlin/Function2;", "Landroidx/compose/foundation/lazy/layout/LazyLayoutMeasureScope;", "Landroidx/compose/ui/unit/Constraints;", "Landroidx/compose/ui/layout/MeasureResult;", "itemProviderLambda", "Lkotlin/Function0;", "Landroidx/compose/foundation/lazy/grid/LazyGridItemProvider;", "coroutineScope", "Lkotlinx/coroutines/CoroutineScope;", "graphicsContext", "Landroidx/compose/ui/graphics/GraphicsContext;", "stickyItemsScrollBehavior", "Landroidx/compose/foundation/lazy/layout/StickyItemsPlacement;", "(Lkotlin/jvm/functions/Function0;Landroidx/compose/foundation/lazy/grid/LazyGridState;Landroidx/compose/foundation/lazy/grid/LazyGridSlotsProvider;Landroidx/compose/foundation/layout/PaddingValues;ZZLandroidx/compose/foundation/layout/Arrangement$Horizontal;Landroidx/compose/foundation/layout/Arrangement$Vertical;Lkotlinx/coroutines/CoroutineScope;Landroidx/compose/ui/graphics/GraphicsContext;Landroidx/compose/foundation/lazy/layout/StickyItemsPlacement;Landroidx/compose/runtime/Composer;II)Lkotlin/jvm/functions/Function2;", "foundation_release"}, m218k = 2, m219mv = {1, 9, 0}, m221xi = 48)
/* loaded from: classes.dex */
public final class LazyGridKt {
    /* JADX WARN: Removed duplicated region for block: B:110:0x0340  */
    /* JADX WARN: Removed duplicated region for block: B:112:0x0154  */
    /* JADX WARN: Removed duplicated region for block: B:118:0x0137  */
    /* JADX WARN: Removed duplicated region for block: B:128:0x00ec  */
    /* JADX WARN: Removed duplicated region for block: B:136:0x00e1  */
    /* JADX WARN: Removed duplicated region for block: B:137:0x00b6  */
    /* JADX WARN: Removed duplicated region for block: B:144:0x0097  */
    /* JADX WARN: Removed duplicated region for block: B:16:0x0094  */
    /* JADX WARN: Removed duplicated region for block: B:20:0x00b3  */
    /* JADX WARN: Removed duplicated region for block: B:23:0x00cd  */
    /* JADX WARN: Removed duplicated region for block: B:31:0x00e9  */
    /* JADX WARN: Removed duplicated region for block: B:34:0x0102  */
    /* JADX WARN: Removed duplicated region for block: B:42:0x011b  */
    /* JADX WARN: Removed duplicated region for block: B:50:0x0132  */
    /* JADX WARN: Removed duplicated region for block: B:53:0x0151  */
    /* JADX WARN: Removed duplicated region for block: B:56:0x0170  */
    /* JADX WARN: Removed duplicated region for block: B:61:0x017f  */
    /* JADX WARN: Removed duplicated region for block: B:90:0x034d  */
    /* JADX WARN: Removed duplicated region for block: B:93:? A[RETURN, SYNTHETIC] */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public static final void LazyGrid(Modifier modifier, final LazyGridState lazyGridState, final LazyGridSlotsProvider lazyGridSlotsProvider, PaddingValues paddingValues, boolean z, final boolean z2, FlingBehavior flingBehavior, final boolean z3, final OverscrollEffect overscrollEffect, final Arrangement.Vertical vertical, final Arrangement.Horizontal horizontal, final Function1<? super LazyGridScope, Unit> function1, Composer composer, final int i, final int i2, final int i3) {
        Modifier modifier2;
        int i4;
        PaddingValues paddingValues2;
        int i5;
        boolean z4;
        FlingBehavior flingBehavior2;
        int i6;
        int i7;
        int i8;
        int i9;
        final PaddingValues paddingValues3;
        final boolean z5;
        final Modifier modifier3;
        final FlingBehavior flingBehavior3;
        ScopeUpdateScope endRestartGroup;
        Modifier.Companion companion;
        PaddingValues m1091PaddingValues0680j_4;
        boolean z6;
        boolean z7;
        int i10;
        FlingBehavior flingBehavior4;
        Modifier.Companion companion2;
        Modifier scrollingContainer;
        Composer startRestartGroup = composer.startRestartGroup(708740370);
        ComposerKt.sourceInformation(startRestartGroup, "C(LazyGrid)P(5,9,8,1,7,4,2,10,6,11,3)83@3963L50,85@4039L51,87@4117L24,88@4189L7,89@4258L7,92@4299L403,125@5367L302,120@5198L1174:LazyGrid.kt#7791vq");
        int i11 = i3 & 1;
        if (i11 != 0) {
            i4 = i | 6;
            modifier2 = modifier;
        } else if ((i & 6) == 0) {
            modifier2 = modifier;
            i4 = (startRestartGroup.changed(modifier2) ? 4 : 2) | i;
        } else {
            modifier2 = modifier;
            i4 = i;
        }
        if ((i3 & 2) != 0) {
            i4 |= 48;
        } else if ((i & 48) == 0) {
            i4 |= startRestartGroup.changed(lazyGridState) ? 32 : 16;
        }
        if ((i3 & 4) != 0) {
            i4 |= AndroidBinXmlParser.Chunk.RES_XML_TYPE_RESOURCE_MAP;
        } else if ((i & AndroidBinXmlParser.Chunk.RES_XML_TYPE_RESOURCE_MAP) == 0) {
            i4 |= (i & 512) == 0 ? startRestartGroup.changed(lazyGridSlotsProvider) : startRestartGroup.changedInstance(lazyGridSlotsProvider) ? 256 : 128;
        }
        int i12 = i3 & 8;
        if (i12 != 0) {
            i4 |= 3072;
        } else if ((i & 3072) == 0) {
            paddingValues2 = paddingValues;
            i4 |= startRestartGroup.changed(paddingValues2) ? 2048 : 1024;
            i5 = i3 & 16;
            if (i5 == 0) {
                i4 |= 24576;
            } else if ((i & 24576) == 0) {
                z4 = z;
                i4 |= startRestartGroup.changed(z4) ? 16384 : 8192;
                if ((i3 & 32) != 0) {
                    i4 |= ProfileVerifier.CompilationStatus.f197xf2722a21;
                } else if ((i & ProfileVerifier.CompilationStatus.f197xf2722a21) == 0) {
                    i4 |= startRestartGroup.changed(z2) ? 131072 : 65536;
                }
                if ((i & 1572864) == 0) {
                    flingBehavior2 = flingBehavior;
                    i4 |= ((i3 & 64) == 0 && startRestartGroup.changed(flingBehavior2)) ? 1048576 : 524288;
                } else {
                    flingBehavior2 = flingBehavior;
                }
                if ((i3 & 128) != 0) {
                    i4 |= 12582912;
                } else if ((i & 12582912) == 0) {
                    i4 |= startRestartGroup.changed(z3) ? 8388608 : 4194304;
                }
                if ((i3 & 256) == 0) {
                    i6 = (i & 100663296) == 0 ? startRestartGroup.changed(overscrollEffect) ? AccessibilityEventCompat.TYPE_VIEW_TARGETED_BY_SCROLL : 33554432 : 100663296;
                    if ((i3 & 512) == 0) {
                        i7 = (i & 805306368) == 0 ? startRestartGroup.changed(vertical) ? 536870912 : 268435456 : 805306368;
                        if ((i3 & 1024) != 0) {
                            i8 = i2 | 6;
                        } else if ((i2 & 6) == 0) {
                            i8 = i2 | (startRestartGroup.changed(horizontal) ? 4 : 2);
                        } else {
                            i8 = i2;
                        }
                        if ((i3 & 2048) != 0) {
                            i8 |= 48;
                        } else if ((i2 & 48) == 0) {
                            i8 |= startRestartGroup.changedInstance(function1) ? 32 : 16;
                        }
                        i9 = i8;
                        if (startRestartGroup.shouldExecute((i4 & 306783379) == 306783378 || (i9 & 19) != 18, i4 & 1)) {
                            startRestartGroup.startDefaults();
                            ComposerKt.sourceInformation(startRestartGroup, "71@3432L15");
                            if ((i & 1) == 0 || startRestartGroup.getDefaultsInvalid()) {
                                companion = i11 != 0 ? Modifier.INSTANCE : modifier2;
                                m1091PaddingValues0680j_4 = i12 != 0 ? PaddingKt.m1091PaddingValues0680j_4(C0723Dp.m7377constructorimpl(0.0f)) : paddingValues2;
                                boolean z8 = i5 != 0 ? false : z4;
                                if ((i3 & 64) != 0) {
                                    flingBehavior4 = ScrollableDefaults.INSTANCE.flingBehavior(startRestartGroup, 6);
                                    z6 = 18;
                                    z7 = z8;
                                    i10 = i4 & (-3670017);
                                } else {
                                    z6 = 18;
                                    z7 = z8;
                                    i10 = i4;
                                    flingBehavior4 = flingBehavior2;
                                }
                            } else {
                                startRestartGroup.skipToGroupEnd();
                                if ((i3 & 64) != 0) {
                                    i4 &= -3670017;
                                }
                                m1091PaddingValues0680j_4 = paddingValues2;
                                companion = modifier2;
                                i10 = i4;
                                flingBehavior4 = flingBehavior2;
                                z6 = 18;
                                z7 = z4;
                            }
                            startRestartGroup.endDefaults();
                            if (ComposerKt.isTraceInProgress()) {
                                ComposerKt.traceEventStart(708740370, i10, i9, "androidx.compose.foundation.lazy.grid.LazyGrid (LazyGrid.kt:82)");
                            }
                            int i13 = (i10 >> 3) & 14;
                            Function0<LazyGridItemProvider> rememberLazyGridItemProviderLambda = LazyGridItemProviderKt.rememberLazyGridItemProviderLambda(lazyGridState, function1, startRestartGroup, (i9 & 112) | i13);
                            int i14 = i10 >> 9;
                            LazyLayoutSemanticState rememberLazyGridSemanticState = LazySemanticsKt.rememberLazyGridSemanticState(lazyGridState, z7, startRestartGroup, (i14 & 112) | i13);
                            ComposerKt.sourceInformationMarkerStart(startRestartGroup, 773894976, "CC(rememberCoroutineScope)558@25470L68:Effects.kt#9igjgp");
                            ComposerKt.sourceInformationMarkerStart(startRestartGroup, -954203484, "CC(remember):Effects.kt#9igjgp");
                            Object rememberedValue = startRestartGroup.rememberedValue();
                            if (rememberedValue == Composer.INSTANCE.getEmpty()) {
                                rememberedValue = EffectsKt.createCompositionCoroutineScope(EmptyCoroutineContext.INSTANCE, startRestartGroup);
                                startRestartGroup.updateRememberedValue(rememberedValue);
                            }
                            CoroutineScope coroutineScope = (CoroutineScope) rememberedValue;
                            ComposerKt.sourceInformationMarkerEnd(startRestartGroup);
                            ComposerKt.sourceInformationMarkerEnd(startRestartGroup);
                            ProvidableCompositionLocal<GraphicsContext> localGraphicsContext = CompositionLocalsKt.getLocalGraphicsContext();
                            ComposerKt.sourceInformationMarkerStart(startRestartGroup, 2023513938, "CC(<get-current>):CompositionLocal.kt#9igjgp");
                            Object consume = startRestartGroup.consume(localGraphicsContext);
                            ComposerKt.sourceInformationMarkerEnd(startRestartGroup);
                            GraphicsContext graphicsContext = (GraphicsContext) consume;
                            CompositionLocal<Boolean> localScrollCaptureInProgress = CompositionLocalsKt.getLocalScrollCaptureInProgress();
                            ComposerKt.sourceInformationMarkerStart(startRestartGroup, 2023513938, "CC(<get-current>):CompositionLocal.kt#9igjgp");
                            Object consume2 = startRestartGroup.consume(localScrollCaptureInProgress);
                            ComposerKt.sourceInformationMarkerEnd(startRestartGroup);
                            Modifier modifier4 = companion;
                            int i15 = i10;
                            Function2<LazyLayoutMeasureScope, Constraints, MeasureResult> rememberLazyGridMeasurePolicy = rememberLazyGridMeasurePolicy(rememberLazyGridItemProviderLambda, lazyGridState, lazyGridSlotsProvider, m1091PaddingValues0680j_4, z7, z2, horizontal, vertical, coroutineScope, graphicsContext, !((Boolean) consume2).booleanValue() ? StickyItemsPlacement.INSTANCE.getStickToTopPlacement() : null, startRestartGroup, (524272 & i10) | ((i9 << 18) & 3670016) | ((i10 >> 6) & 29360128), 0);
                            PaddingValues paddingValues4 = m1091PaddingValues0680j_4;
                            Orientation orientation = z2 ? Orientation.Vertical : Orientation.Horizontal;
                            if (z3) {
                                startRestartGroup.startReplaceGroup(-1614890700);
                                ComposerKt.sourceInformation(startRestartGroup, "111@4933L48");
                                companion2 = LazyLayoutBeyondBoundsModifierLocalKt.lazyLayoutBeyondBoundsModifier(Modifier.INSTANCE, LazyGridBeyondBoundsModifierKt.rememberLazyGridBeyondBoundsState(lazyGridState, startRestartGroup, i13), lazyGridState.getBeyondBoundsInfo(), z7, orientation);
                                startRestartGroup.endReplaceGroup();
                            } else {
                                startRestartGroup.startReplaceGroup(-1614595456);
                                startRestartGroup.endReplaceGroup();
                                companion2 = Modifier.INSTANCE;
                            }
                            boolean z9 = z7;
                            FlingBehavior flingBehavior5 = flingBehavior4;
                            scrollingContainer = ScrollingContainerKt.scrollingContainer(LazyLayoutSemanticsKt.lazyLayoutSemantics(modifier4.then(lazyGridState.getRemeasurementModifier()).then(lazyGridState.getAwaitLayoutModifier()), rememberLazyGridItemProviderLambda, rememberLazyGridSemanticState, orientation, z3, z9, startRestartGroup, (i14 & 57344) | ((i15 << 3) & 458752)).then(companion2).then(lazyGridState.getItemAnimator$foundation_release().getModifier()), lazyGridState, orientation, z3, z9, flingBehavior5, lazyGridState.getInternalInteractionSource(), false, overscrollEffect, (r21 & 256) != 0 ? null : null);
                            LazyLayoutKt.LazyLayout(rememberLazyGridItemProviderLambda, scrollingContainer, lazyGridState.getPrefetchState(), rememberLazyGridMeasurePolicy, startRestartGroup, 0, 0);
                            startRestartGroup = startRestartGroup;
                            if (ComposerKt.isTraceInProgress()) {
                                ComposerKt.traceEventEnd();
                            }
                            flingBehavior3 = flingBehavior5;
                            z5 = z9;
                            modifier3 = modifier4;
                            paddingValues3 = paddingValues4;
                        } else {
                            startRestartGroup.skipToGroupEnd();
                            paddingValues3 = paddingValues2;
                            z5 = z4;
                            modifier3 = modifier2;
                            flingBehavior3 = flingBehavior2;
                        }
                        endRestartGroup = startRestartGroup.endRestartGroup();
                        if (endRestartGroup != null) {
                            endRestartGroup.updateScope(new Function2<Composer, Integer, Unit>() { // from class: androidx.compose.foundation.lazy.grid.LazyGridKt$LazyGrid$1
                                /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                                /* JADX WARN: Multi-variable type inference failed */
                                {
                                    super(2);
                                }

                                @Override // kotlin.jvm.functions.Function2
                                public /* bridge */ /* synthetic */ Unit invoke(Composer composer2, Integer num) {
                                    invoke(composer2, num.intValue());
                                    return Unit.INSTANCE;
                                }

                                public final void invoke(Composer composer2, int i16) {
                                    LazyGridKt.LazyGrid(Modifier.this, lazyGridState, lazyGridSlotsProvider, paddingValues3, z5, z2, flingBehavior3, z3, overscrollEffect, vertical, horizontal, function1, composer2, RecomposeScopeImplKt.updateChangedFlags(i | 1), RecomposeScopeImplKt.updateChangedFlags(i2), i3);
                                }
                            });
                            return;
                        }
                        return;
                    }
                    i4 |= i7;
                    if ((i3 & 1024) != 0) {
                    }
                    if ((i3 & 2048) != 0) {
                    }
                    i9 = i8;
                    if (startRestartGroup.shouldExecute((i4 & 306783379) == 306783378 || (i9 & 19) != 18, i4 & 1)) {
                    }
                    endRestartGroup = startRestartGroup.endRestartGroup();
                    if (endRestartGroup != null) {
                    }
                }
                i4 |= i6;
                if ((i3 & 512) == 0) {
                }
                i4 |= i7;
                if ((i3 & 1024) != 0) {
                }
                if ((i3 & 2048) != 0) {
                }
                i9 = i8;
                if (startRestartGroup.shouldExecute((i4 & 306783379) == 306783378 || (i9 & 19) != 18, i4 & 1)) {
                }
                endRestartGroup = startRestartGroup.endRestartGroup();
                if (endRestartGroup != null) {
                }
            }
            z4 = z;
            if ((i3 & 32) != 0) {
            }
            if ((i & 1572864) == 0) {
            }
            if ((i3 & 128) != 0) {
            }
            if ((i3 & 256) == 0) {
            }
            i4 |= i6;
            if ((i3 & 512) == 0) {
            }
            i4 |= i7;
            if ((i3 & 1024) != 0) {
            }
            if ((i3 & 2048) != 0) {
            }
            i9 = i8;
            if (startRestartGroup.shouldExecute((i4 & 306783379) == 306783378 || (i9 & 19) != 18, i4 & 1)) {
            }
            endRestartGroup = startRestartGroup.endRestartGroup();
            if (endRestartGroup != null) {
            }
        }
        paddingValues2 = paddingValues;
        i5 = i3 & 16;
        if (i5 == 0) {
        }
        z4 = z;
        if ((i3 & 32) != 0) {
        }
        if ((i & 1572864) == 0) {
        }
        if ((i3 & 128) != 0) {
        }
        if ((i3 & 256) == 0) {
        }
        i4 |= i6;
        if ((i3 & 512) == 0) {
        }
        i4 |= i7;
        if ((i3 & 1024) != 0) {
        }
        if ((i3 & 2048) != 0) {
        }
        i9 = i8;
        if (startRestartGroup.shouldExecute((i4 & 306783379) == 306783378 || (i9 & 19) != 18, i4 & 1)) {
        }
        endRestartGroup = startRestartGroup.endRestartGroup();
        if (endRestartGroup != null) {
        }
    }

    /* JADX WARN: Code restructure failed: missing block: B:27:0x0094, code lost:
    
        if (r29.changed(r3) == false) goto L43;
     */
    /* JADX WARN: Removed duplicated region for block: B:41:0x00de  */
    /* JADX WARN: Removed duplicated region for block: B:45:0x0105  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    private static final Function2<LazyLayoutMeasureScope, Constraints, MeasureResult> rememberLazyGridMeasurePolicy(final Function0<? extends LazyGridItemProvider> function0, final LazyGridState lazyGridState, final LazyGridSlotsProvider lazyGridSlotsProvider, final PaddingValues paddingValues, final boolean z, boolean z2, final Arrangement.Horizontal horizontal, final Arrangement.Vertical vertical, final CoroutineScope coroutineScope, final GraphicsContext graphicsContext, final StickyItemsPlacement stickyItemsPlacement, Composer composer, int i, int i2) {
        boolean z3;
        boolean z4;
        boolean changed;
        Object rememberedValue;
        ComposerKt.sourceInformationMarkerStart(composer, -2025385037, "C(rememberLazyGridMeasurePolicy)P(5,8,7!1,6,4,3,10)179@7592L11578:LazyGrid.kt#7791vq");
        if (ComposerKt.isTraceInProgress()) {
            ComposerKt.traceEventStart(-2025385037, i, i2, "androidx.compose.foundation.lazy.grid.rememberLazyGridMeasurePolicy (LazyGrid.kt:179)");
        }
        ComposerKt.sourceInformationMarkerStart(composer, 1026611131, "CC(remember):LazyGrid.kt#9igjgp");
        boolean z5 = ((((i & 112) ^ 48) > 32 && composer.changed(lazyGridState)) || (i & 48) == 32) | ((((i & 896) ^ AndroidBinXmlParser.Chunk.RES_XML_TYPE_RESOURCE_MAP) > 256 && composer.changed(lazyGridSlotsProvider)) || (i & AndroidBinXmlParser.Chunk.RES_XML_TYPE_RESOURCE_MAP) == 256) | ((((i & V4Signature.MAX_SIGNING_INFOS_SIZE) ^ 3072) > 2048 && composer.changed(paddingValues)) || (i & 3072) == 2048) | ((((57344 & i) ^ 24576) > 16384 && composer.changed(z)) || (i & 24576) == 16384);
        if (((458752 & i) ^ ProfileVerifier.CompilationStatus.f197xf2722a21) > 131072) {
            z3 = z2;
        } else {
            z3 = z2;
        }
        if ((196608 & i) != 131072) {
            z4 = false;
            changed = z5 | z4 | ((((3670016 & i) ^ 1572864) <= 1048576 && composer.changed(horizontal)) || (i & 1572864) == 1048576) | ((((29360128 & i) ^ 12582912) > 8388608 && composer.changed(vertical)) || (i & 12582912) == 8388608) | composer.changed(graphicsContext);
            rememberedValue = composer.rememberedValue();
            if (!changed || rememberedValue == Composer.INSTANCE.getEmpty()) {
                final boolean z6 = z3;
                rememberedValue = (Function2) new Function2<LazyLayoutMeasureScope, Constraints, LazyGridMeasureResult>() { // from class: androidx.compose.foundation.lazy.grid.LazyGridKt$rememberLazyGridMeasurePolicy$1$1
                    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                    /* JADX WARN: Multi-variable type inference failed */
                    {
                        super(2);
                    }

                    @Override // kotlin.jvm.functions.Function2
                    public /* bridge */ /* synthetic */ LazyGridMeasureResult invoke(LazyLayoutMeasureScope lazyLayoutMeasureScope, Constraints constraints) {
                        return m1239invoke0kLqBqw(lazyLayoutMeasureScope, constraints.getValue());
                    }

                    /* JADX WARN: Type inference failed for: r21v1, types: [androidx.compose.foundation.lazy.grid.LazyGridKt$rememberLazyGridMeasurePolicy$1$1$measuredLineProvider$1] */
                    /* JADX WARN: Type inference failed for: r26v0, types: [androidx.compose.foundation.lazy.grid.LazyGridKt$rememberLazyGridMeasurePolicy$1$1$measuredItemProvider$1] */
                    /* renamed from: invoke-0kLqBqw, reason: not valid java name */
                    public final LazyGridMeasureResult m1239invoke0kLqBqw(final LazyLayoutMeasureScope lazyLayoutMeasureScope, final long j) {
                        int i3;
                        int i4;
                        int i5;
                        float spacing;
                        int m7330getMaxWidthimpl;
                        int i6;
                        long m7499constructorimpl;
                        int lineIndexOfItem;
                        int firstVisibleItemScrollOffset;
                        float scrollToBeConsumed;
                        ObservableScopeInvalidator.m1277attachToScopeimpl(LazyGridState.this.m1247getMeasurementScopeInvalidatorzYiylxw$foundation_release());
                        boolean z7 = LazyGridState.this.getHasLookaheadOccurred() || lazyLayoutMeasureScope.isLookingAhead();
                        CheckScrollableContainerConstraintsKt.m635checkScrollableContainerConstraintsK40F9xA(j, z6 ? Orientation.Vertical : Orientation.Horizontal);
                        boolean z8 = z6;
                        PaddingValues paddingValues2 = paddingValues;
                        if (z8) {
                            i3 = lazyLayoutMeasureScope.mo743roundToPx0680j_4(paddingValues2.mo1048calculateLeftPaddingu2uoSUM(lazyLayoutMeasureScope.getLayoutDirection()));
                        } else {
                            i3 = lazyLayoutMeasureScope.mo743roundToPx0680j_4(PaddingKt.calculateStartPadding(paddingValues2, lazyLayoutMeasureScope.getLayoutDirection()));
                        }
                        boolean z9 = z6;
                        PaddingValues paddingValues3 = paddingValues;
                        if (z9) {
                            i4 = lazyLayoutMeasureScope.mo743roundToPx0680j_4(paddingValues3.mo1049calculateRightPaddingu2uoSUM(lazyLayoutMeasureScope.getLayoutDirection()));
                        } else {
                            i4 = lazyLayoutMeasureScope.mo743roundToPx0680j_4(PaddingKt.calculateEndPadding(paddingValues3, lazyLayoutMeasureScope.getLayoutDirection()));
                        }
                        int i7 = lazyLayoutMeasureScope.mo743roundToPx0680j_4(paddingValues.getTop());
                        int i8 = lazyLayoutMeasureScope.mo743roundToPx0680j_4(paddingValues.getBottom());
                        int i9 = i7 + i8;
                        final int i10 = i3 + i4;
                        boolean z10 = z6;
                        int i11 = z10 ? i9 : i10;
                        if (z10 && !z) {
                            i5 = i7;
                        } else if (z10 && z) {
                            i5 = i8;
                        } else {
                            i5 = (z10 || z) ? i4 : i3;
                        }
                        final int i12 = i11 - i5;
                        long m7349offsetNN6EwU = ConstraintsKt.m7349offsetNN6EwU(j, -i10, -i9);
                        final LazyGridItemProvider invoke = function0.invoke();
                        final LazyGridSpanLayoutProvider spanLayoutProvider = invoke.getSpanLayoutProvider();
                        LazyLayoutMeasureScope lazyLayoutMeasureScope2 = lazyLayoutMeasureScope;
                        final LazyGridSlots mo1227invoke0kLqBqw = lazyGridSlotsProvider.mo1227invoke0kLqBqw(lazyLayoutMeasureScope2, m7349offsetNN6EwU);
                        int length = mo1227invoke0kLqBqw.getSizes().length;
                        spanLayoutProvider.setSlotsPerLine(length);
                        if (z6) {
                            Arrangement.Vertical vertical2 = vertical;
                            if (vertical2 != null) {
                                spacing = vertical2.getSpacing();
                            } else {
                                InlineClassHelperKt.throwIllegalArgumentExceptionForNullCheck("null verticalArrangement when isVertical == true");
                                throw new KotlinNothingValueException();
                            }
                        } else {
                            Arrangement.Horizontal horizontal2 = horizontal;
                            if (horizontal2 != null) {
                                spacing = horizontal2.getSpacing();
                            } else {
                                InlineClassHelperKt.throwIllegalArgumentExceptionForNullCheck("null horizontalArrangement when isVertical == false");
                                throw new KotlinNothingValueException();
                            }
                        }
                        final int i13 = lazyLayoutMeasureScope.mo743roundToPx0680j_4(spacing);
                        final int itemCount = invoke.getItemCount();
                        if (z6) {
                            m7330getMaxWidthimpl = Constraints.m7329getMaxHeightimpl(j) - i9;
                        } else {
                            m7330getMaxWidthimpl = Constraints.m7330getMaxWidthimpl(j) - i10;
                        }
                        int i14 = m7330getMaxWidthimpl;
                        if (z && i14 <= 0) {
                            boolean z11 = z6;
                            if (!z11) {
                                i3 += i14;
                            }
                            if (z11) {
                                i7 += i14;
                            }
                            i6 = i9;
                            m7499constructorimpl = IntOffset.m7499constructorimpl((i3 << 32) | (i7 & 4294967295L));
                        } else {
                            i6 = i9;
                            m7499constructorimpl = IntOffset.m7499constructorimpl((i3 << 32) | (i7 & 4294967295L));
                        }
                        final LazyGridState lazyGridState2 = LazyGridState.this;
                        final boolean z12 = z6;
                        final boolean z13 = z;
                        final int i15 = i5;
                        final long j2 = m7499constructorimpl;
                        final ?? r26 = new LazyGridMeasuredItemProvider(invoke, lazyLayoutMeasureScope, i13, lazyGridState2, z12, z13, i15, i12, j2) { // from class: androidx.compose.foundation.lazy.grid.LazyGridKt$rememberLazyGridMeasurePolicy$1$1$measuredItemProvider$1
                            final /* synthetic */ int $afterContentPadding;
                            final /* synthetic */ int $beforeContentPadding;
                            final /* synthetic */ boolean $isVertical;
                            final /* synthetic */ boolean $reverseLayout;
                            final /* synthetic */ LazyGridState $state;
                            final /* synthetic */ LazyLayoutMeasureScope $this_null;
                            final /* synthetic */ long $visualItemOffset;

                            {
                                this.$this_null = lazyLayoutMeasureScope;
                                this.$state = lazyGridState2;
                                this.$isVertical = z12;
                                this.$reverseLayout = z13;
                                this.$beforeContentPadding = i15;
                                this.$afterContentPadding = i12;
                                this.$visualItemOffset = j2;
                            }

                            @Override // androidx.compose.foundation.lazy.grid.LazyGridMeasuredItemProvider
                            /* renamed from: createItem-O3s9Psw, reason: not valid java name */
                            public LazyGridMeasuredItem mo1240createItemO3s9Psw(int index, Object key, Object contentType, int crossAxisSize, int mainAxisSpacing, List<? extends Placeable> placeables, long constraints, int lane, int span) {
                                return new LazyGridMeasuredItem(index, key, this.$isVertical, crossAxisSize, mainAxisSpacing, this.$reverseLayout, this.$this_null.getLayoutDirection(), this.$beforeContentPadding, this.$afterContentPadding, placeables, this.$visualItemOffset, contentType, this.$state.getItemAnimator$foundation_release(), constraints, lane, span, null);
                            }
                        };
                        final boolean z14 = z6;
                        final ?? r21 = new LazyGridMeasuredLineProvider(z14, mo1227invoke0kLqBqw, itemCount, i13, r26, spanLayoutProvider) { // from class: androidx.compose.foundation.lazy.grid.LazyGridKt$rememberLazyGridMeasurePolicy$1$1$measuredLineProvider$1
                            final /* synthetic */ boolean $isVertical;
                            final /* synthetic */ LazyGridSlots $resolvedSlots;

                            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                            {
                                super(z14, mo1227invoke0kLqBqw, itemCount, i13, r26, spanLayoutProvider);
                                this.$isVertical = z14;
                                this.$resolvedSlots = mo1227invoke0kLqBqw;
                            }

                            @Override // androidx.compose.foundation.lazy.grid.LazyGridMeasuredLineProvider
                            public LazyGridMeasuredLine createLine(int index, LazyGridMeasuredItem[] items, List<GridItemSpan> spans, int mainAxisSpacing) {
                                return new LazyGridMeasuredLine(index, items, this.$resolvedSlots, spans, this.$isVertical, mainAxisSpacing);
                            }
                        };
                        Function1<Integer, ArrayList<Pair<? extends Integer, ? extends Constraints>>> function1 = new Function1<Integer, ArrayList<Pair<? extends Integer, ? extends Constraints>>>() { // from class: androidx.compose.foundation.lazy.grid.LazyGridKt$rememberLazyGridMeasurePolicy$1$1$prefetchInfoRetriever$1
                            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                            {
                                super(1);
                            }

                            @Override // kotlin.jvm.functions.Function1
                            public /* bridge */ /* synthetic */ ArrayList<Pair<? extends Integer, ? extends Constraints>> invoke(Integer num) {
                                return invoke(num.intValue());
                            }

                            public final ArrayList<Pair<Integer, Constraints>> invoke(int i16) {
                                LazyGridSpanLayoutProvider.LineConfiguration lineConfiguration = LazyGridSpanLayoutProvider.this.getLineConfiguration(i16);
                                int firstItemIndex = lineConfiguration.getFirstItemIndex();
                                ArrayList<Pair<Integer, Constraints>> arrayList = new ArrayList<>(lineConfiguration.getSpans().size());
                                List<GridItemSpan> spans = lineConfiguration.getSpans();
                                C0217xaa796ba c0217xaa796ba = r21;
                                int size = spans.size();
                                int i17 = 0;
                                for (int i18 = 0; i18 < size; i18++) {
                                    int m1223getCurrentLineSpanimpl = GridItemSpan.m1223getCurrentLineSpanimpl(spans.get(i18).getPackedValue());
                                    arrayList.add(TuplesKt.m224to(Integer.valueOf(firstItemIndex), Constraints.m7317boximpl(c0217xaa796ba.m1246childConstraintsJhjzzOo$foundation_release(i17, m1223getCurrentLineSpanimpl))));
                                    firstItemIndex++;
                                    i17 += m1223getCurrentLineSpanimpl;
                                }
                                return arrayList;
                            }
                        };
                        Snapshot.Companion companion = Snapshot.INSTANCE;
                        LazyGridState lazyGridState3 = LazyGridState.this;
                        Snapshot currentThreadSnapshot = companion.getCurrentThreadSnapshot();
                        Function1<Object, Unit> readObserver = currentThreadSnapshot != null ? currentThreadSnapshot.getReadObserver() : null;
                        Snapshot makeCurrentNonObservable = companion.makeCurrentNonObservable(currentThreadSnapshot);
                        try {
                            int updateScrollPositionIfTheFirstItemWasMoved$foundation_release = lazyGridState3.updateScrollPositionIfTheFirstItemWasMoved$foundation_release(invoke, lazyGridState3.getFirstVisibleItemIndex());
                            if (updateScrollPositionIfTheFirstItemWasMoved$foundation_release < itemCount || itemCount <= 0) {
                                lineIndexOfItem = spanLayoutProvider.getLineIndexOfItem(updateScrollPositionIfTheFirstItemWasMoved$foundation_release);
                                firstVisibleItemScrollOffset = lazyGridState3.getFirstVisibleItemScrollOffset();
                            } else {
                                lineIndexOfItem = spanLayoutProvider.getLineIndexOfItem(itemCount - 1);
                                firstVisibleItemScrollOffset = 0;
                            }
                            int i16 = lineIndexOfItem;
                            Unit unit = Unit.INSTANCE;
                            companion.restoreNonObservable(currentThreadSnapshot, makeCurrentNonObservable, readObserver);
                            List<Integer> calculateLazyLayoutPinnedIndices = LazyLayoutBeyondBoundsStateKt.calculateLazyLayoutPinnedIndices(invoke, LazyGridState.this.getPinnedItems(), LazyGridState.this.getBeyondBoundsInfo());
                            if (lazyLayoutMeasureScope.isLookingAhead() || !z7) {
                                scrollToBeConsumed = LazyGridState.this.getScrollToBeConsumed();
                            } else {
                                scrollToBeConsumed = LazyGridState.this.getScrollDeltaBetweenPasses$foundation_release();
                            }
                            final int i17 = i6;
                            LazyGridMeasureResult m1242measureLazyGridGyuLg2I = LazyGridMeasureKt.m1242measureLazyGridGyuLg2I(itemCount, (LazyGridMeasuredLineProvider) r21, (LazyGridMeasuredItemProvider) r26, i14, i5, i12, i13, i16, firstVisibleItemScrollOffset, scrollToBeConsumed, m7349offsetNN6EwU, z6, vertical, horizontal, z, lazyLayoutMeasureScope2, LazyGridState.this.getItemAnimator$foundation_release(), length, calculateLazyLayoutPinnedIndices, z7, lazyLayoutMeasureScope.isLookingAhead(), LazyGridState.this.getApproachLayoutInfo(), coroutineScope, LazyGridState.this.m1248getPlacementScopeInvalidatorzYiylxw$foundation_release(), graphicsContext, function1, stickyItemsPlacement, new Function3<Integer, Integer, Function1<? super Placeable.PlacementScope, ? extends Unit>, MeasureResult>() { // from class: androidx.compose.foundation.lazy.grid.LazyGridKt$rememberLazyGridMeasurePolicy$1$1$measureResult$1
                                /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                                {
                                    super(3);
                                }

                                @Override // kotlin.jvm.functions.Function3
                                public /* bridge */ /* synthetic */ MeasureResult invoke(Integer num, Integer num2, Function1<? super Placeable.PlacementScope, ? extends Unit> function12) {
                                    return invoke(num.intValue(), num2.intValue(), (Function1<? super Placeable.PlacementScope, Unit>) function12);
                                }

                                public final MeasureResult invoke(int i18, int i19, Function1<? super Placeable.PlacementScope, Unit> function12) {
                                    return LazyLayoutMeasureScope.this.layout(ConstraintsKt.m7347constrainWidthK40F9xA(j, i18 + i10), ConstraintsKt.m7346constrainHeightK40F9xA(j, i19 + i17), MapsKt.emptyMap(), function12);
                                }
                            });
                            LazyGridState.applyMeasureResult$foundation_release$default(LazyGridState.this, m1242measureLazyGridGyuLg2I, lazyLayoutMeasureScope.isLookingAhead(), false, 4, null);
                            return m1242measureLazyGridGyuLg2I;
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
        z4 = true;
        if (((29360128 & i) ^ 12582912) > 8388608) {
            changed = z5 | z4 | ((((3670016 & i) ^ 1572864) <= 1048576 && composer.changed(horizontal)) || (i & 1572864) == 1048576) | ((((29360128 & i) ^ 12582912) > 8388608 && composer.changed(vertical)) || (i & 12582912) == 8388608) | composer.changed(graphicsContext);
            rememberedValue = composer.rememberedValue();
            if (!changed) {
            }
            final boolean z62 = z3;
            rememberedValue = (Function2) new Function2<LazyLayoutMeasureScope, Constraints, LazyGridMeasureResult>() { // from class: androidx.compose.foundation.lazy.grid.LazyGridKt$rememberLazyGridMeasurePolicy$1$1
                /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                /* JADX WARN: Multi-variable type inference failed */
                {
                    super(2);
                }

                @Override // kotlin.jvm.functions.Function2
                public /* bridge */ /* synthetic */ LazyGridMeasureResult invoke(LazyLayoutMeasureScope lazyLayoutMeasureScope, Constraints constraints) {
                    return m1239invoke0kLqBqw(lazyLayoutMeasureScope, constraints.getValue());
                }

                /* JADX WARN: Type inference failed for: r21v1, types: [androidx.compose.foundation.lazy.grid.LazyGridKt$rememberLazyGridMeasurePolicy$1$1$measuredLineProvider$1] */
                /* JADX WARN: Type inference failed for: r26v0, types: [androidx.compose.foundation.lazy.grid.LazyGridKt$rememberLazyGridMeasurePolicy$1$1$measuredItemProvider$1] */
                /* renamed from: invoke-0kLqBqw, reason: not valid java name */
                public final LazyGridMeasureResult m1239invoke0kLqBqw(final LazyLayoutMeasureScope lazyLayoutMeasureScope, final long j) {
                    int i3;
                    int i4;
                    int i5;
                    float spacing;
                    int m7330getMaxWidthimpl;
                    int i6;
                    long m7499constructorimpl;
                    int lineIndexOfItem;
                    int firstVisibleItemScrollOffset;
                    float scrollToBeConsumed;
                    ObservableScopeInvalidator.m1277attachToScopeimpl(LazyGridState.this.m1247getMeasurementScopeInvalidatorzYiylxw$foundation_release());
                    boolean z7 = LazyGridState.this.getHasLookaheadOccurred() || lazyLayoutMeasureScope.isLookingAhead();
                    CheckScrollableContainerConstraintsKt.m635checkScrollableContainerConstraintsK40F9xA(j, z62 ? Orientation.Vertical : Orientation.Horizontal);
                    boolean z8 = z62;
                    PaddingValues paddingValues2 = paddingValues;
                    if (z8) {
                        i3 = lazyLayoutMeasureScope.mo743roundToPx0680j_4(paddingValues2.mo1048calculateLeftPaddingu2uoSUM(lazyLayoutMeasureScope.getLayoutDirection()));
                    } else {
                        i3 = lazyLayoutMeasureScope.mo743roundToPx0680j_4(PaddingKt.calculateStartPadding(paddingValues2, lazyLayoutMeasureScope.getLayoutDirection()));
                    }
                    boolean z9 = z62;
                    PaddingValues paddingValues3 = paddingValues;
                    if (z9) {
                        i4 = lazyLayoutMeasureScope.mo743roundToPx0680j_4(paddingValues3.mo1049calculateRightPaddingu2uoSUM(lazyLayoutMeasureScope.getLayoutDirection()));
                    } else {
                        i4 = lazyLayoutMeasureScope.mo743roundToPx0680j_4(PaddingKt.calculateEndPadding(paddingValues3, lazyLayoutMeasureScope.getLayoutDirection()));
                    }
                    int i7 = lazyLayoutMeasureScope.mo743roundToPx0680j_4(paddingValues.getTop());
                    int i8 = lazyLayoutMeasureScope.mo743roundToPx0680j_4(paddingValues.getBottom());
                    int i9 = i7 + i8;
                    final int i10 = i3 + i4;
                    boolean z10 = z62;
                    int i11 = z10 ? i9 : i10;
                    if (z10 && !z) {
                        i5 = i7;
                    } else if (z10 && z) {
                        i5 = i8;
                    } else {
                        i5 = (z10 || z) ? i4 : i3;
                    }
                    final int i12 = i11 - i5;
                    long m7349offsetNN6EwU = ConstraintsKt.m7349offsetNN6EwU(j, -i10, -i9);
                    final LazyGridItemProvider invoke = function0.invoke();
                    final LazyGridSpanLayoutProvider spanLayoutProvider = invoke.getSpanLayoutProvider();
                    LazyLayoutMeasureScope lazyLayoutMeasureScope2 = lazyLayoutMeasureScope;
                    final LazyGridSlots mo1227invoke0kLqBqw = lazyGridSlotsProvider.mo1227invoke0kLqBqw(lazyLayoutMeasureScope2, m7349offsetNN6EwU);
                    int length = mo1227invoke0kLqBqw.getSizes().length;
                    spanLayoutProvider.setSlotsPerLine(length);
                    if (z62) {
                        Arrangement.Vertical vertical2 = vertical;
                        if (vertical2 != null) {
                            spacing = vertical2.getSpacing();
                        } else {
                            InlineClassHelperKt.throwIllegalArgumentExceptionForNullCheck("null verticalArrangement when isVertical == true");
                            throw new KotlinNothingValueException();
                        }
                    } else {
                        Arrangement.Horizontal horizontal2 = horizontal;
                        if (horizontal2 != null) {
                            spacing = horizontal2.getSpacing();
                        } else {
                            InlineClassHelperKt.throwIllegalArgumentExceptionForNullCheck("null horizontalArrangement when isVertical == false");
                            throw new KotlinNothingValueException();
                        }
                    }
                    final int i13 = lazyLayoutMeasureScope.mo743roundToPx0680j_4(spacing);
                    final int itemCount = invoke.getItemCount();
                    if (z62) {
                        m7330getMaxWidthimpl = Constraints.m7329getMaxHeightimpl(j) - i9;
                    } else {
                        m7330getMaxWidthimpl = Constraints.m7330getMaxWidthimpl(j) - i10;
                    }
                    int i14 = m7330getMaxWidthimpl;
                    if (z && i14 <= 0) {
                        boolean z11 = z62;
                        if (!z11) {
                            i3 += i14;
                        }
                        if (z11) {
                            i7 += i14;
                        }
                        i6 = i9;
                        m7499constructorimpl = IntOffset.m7499constructorimpl((i3 << 32) | (i7 & 4294967295L));
                    } else {
                        i6 = i9;
                        m7499constructorimpl = IntOffset.m7499constructorimpl((i3 << 32) | (i7 & 4294967295L));
                    }
                    final LazyGridState lazyGridState2 = LazyGridState.this;
                    final boolean z12 = z62;
                    final boolean z13 = z;
                    final int i15 = i5;
                    final long j2 = m7499constructorimpl;
                    final C0216x6964719 r26 = new LazyGridMeasuredItemProvider(invoke, lazyLayoutMeasureScope, i13, lazyGridState2, z12, z13, i15, i12, j2) { // from class: androidx.compose.foundation.lazy.grid.LazyGridKt$rememberLazyGridMeasurePolicy$1$1$measuredItemProvider$1
                        final /* synthetic */ int $afterContentPadding;
                        final /* synthetic */ int $beforeContentPadding;
                        final /* synthetic */ boolean $isVertical;
                        final /* synthetic */ boolean $reverseLayout;
                        final /* synthetic */ LazyGridState $state;
                        final /* synthetic */ LazyLayoutMeasureScope $this_null;
                        final /* synthetic */ long $visualItemOffset;

                        {
                            this.$this_null = lazyLayoutMeasureScope;
                            this.$state = lazyGridState2;
                            this.$isVertical = z12;
                            this.$reverseLayout = z13;
                            this.$beforeContentPadding = i15;
                            this.$afterContentPadding = i12;
                            this.$visualItemOffset = j2;
                        }

                        @Override // androidx.compose.foundation.lazy.grid.LazyGridMeasuredItemProvider
                        /* renamed from: createItem-O3s9Psw, reason: not valid java name */
                        public LazyGridMeasuredItem mo1240createItemO3s9Psw(int index, Object key, Object contentType, int crossAxisSize, int mainAxisSpacing, List<? extends Placeable> placeables, long constraints, int lane, int span) {
                            return new LazyGridMeasuredItem(index, key, this.$isVertical, crossAxisSize, mainAxisSpacing, this.$reverseLayout, this.$this_null.getLayoutDirection(), this.$beforeContentPadding, this.$afterContentPadding, placeables, this.$visualItemOffset, contentType, this.$state.getItemAnimator$foundation_release(), constraints, lane, span, null);
                        }
                    };
                    final boolean z14 = z62;
                    final C0217xaa796ba r21 = new LazyGridMeasuredLineProvider(z14, mo1227invoke0kLqBqw, itemCount, i13, r26, spanLayoutProvider) { // from class: androidx.compose.foundation.lazy.grid.LazyGridKt$rememberLazyGridMeasurePolicy$1$1$measuredLineProvider$1
                        final /* synthetic */ boolean $isVertical;
                        final /* synthetic */ LazyGridSlots $resolvedSlots;

                        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                        {
                            super(z14, mo1227invoke0kLqBqw, itemCount, i13, r26, spanLayoutProvider);
                            this.$isVertical = z14;
                            this.$resolvedSlots = mo1227invoke0kLqBqw;
                        }

                        @Override // androidx.compose.foundation.lazy.grid.LazyGridMeasuredLineProvider
                        public LazyGridMeasuredLine createLine(int index, LazyGridMeasuredItem[] items, List<GridItemSpan> spans, int mainAxisSpacing) {
                            return new LazyGridMeasuredLine(index, items, this.$resolvedSlots, spans, this.$isVertical, mainAxisSpacing);
                        }
                    };
                    Function1<Integer, ArrayList<Pair<? extends Integer, ? extends Constraints>>> function1 = new Function1<Integer, ArrayList<Pair<? extends Integer, ? extends Constraints>>>() { // from class: androidx.compose.foundation.lazy.grid.LazyGridKt$rememberLazyGridMeasurePolicy$1$1$prefetchInfoRetriever$1
                        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                        {
                            super(1);
                        }

                        @Override // kotlin.jvm.functions.Function1
                        public /* bridge */ /* synthetic */ ArrayList<Pair<? extends Integer, ? extends Constraints>> invoke(Integer num) {
                            return invoke(num.intValue());
                        }

                        public final ArrayList<Pair<Integer, Constraints>> invoke(int i16) {
                            LazyGridSpanLayoutProvider.LineConfiguration lineConfiguration = LazyGridSpanLayoutProvider.this.getLineConfiguration(i16);
                            int firstItemIndex = lineConfiguration.getFirstItemIndex();
                            ArrayList<Pair<Integer, Constraints>> arrayList = new ArrayList<>(lineConfiguration.getSpans().size());
                            List<GridItemSpan> spans = lineConfiguration.getSpans();
                            C0217xaa796ba c0217xaa796ba = r21;
                            int size = spans.size();
                            int i17 = 0;
                            for (int i18 = 0; i18 < size; i18++) {
                                int m1223getCurrentLineSpanimpl = GridItemSpan.m1223getCurrentLineSpanimpl(spans.get(i18).getPackedValue());
                                arrayList.add(TuplesKt.m224to(Integer.valueOf(firstItemIndex), Constraints.m7317boximpl(c0217xaa796ba.m1246childConstraintsJhjzzOo$foundation_release(i17, m1223getCurrentLineSpanimpl))));
                                firstItemIndex++;
                                i17 += m1223getCurrentLineSpanimpl;
                            }
                            return arrayList;
                        }
                    };
                    Snapshot.Companion companion = Snapshot.INSTANCE;
                    LazyGridState lazyGridState3 = LazyGridState.this;
                    Snapshot currentThreadSnapshot = companion.getCurrentThreadSnapshot();
                    Function1<Object, Unit> readObserver = currentThreadSnapshot != null ? currentThreadSnapshot.getReadObserver() : null;
                    Snapshot makeCurrentNonObservable = companion.makeCurrentNonObservable(currentThreadSnapshot);
                    try {
                        int updateScrollPositionIfTheFirstItemWasMoved$foundation_release = lazyGridState3.updateScrollPositionIfTheFirstItemWasMoved$foundation_release(invoke, lazyGridState3.getFirstVisibleItemIndex());
                        if (updateScrollPositionIfTheFirstItemWasMoved$foundation_release < itemCount || itemCount <= 0) {
                            lineIndexOfItem = spanLayoutProvider.getLineIndexOfItem(updateScrollPositionIfTheFirstItemWasMoved$foundation_release);
                            firstVisibleItemScrollOffset = lazyGridState3.getFirstVisibleItemScrollOffset();
                        } else {
                            lineIndexOfItem = spanLayoutProvider.getLineIndexOfItem(itemCount - 1);
                            firstVisibleItemScrollOffset = 0;
                        }
                        int i16 = lineIndexOfItem;
                        Unit unit = Unit.INSTANCE;
                        companion.restoreNonObservable(currentThreadSnapshot, makeCurrentNonObservable, readObserver);
                        List<Integer> calculateLazyLayoutPinnedIndices = LazyLayoutBeyondBoundsStateKt.calculateLazyLayoutPinnedIndices(invoke, LazyGridState.this.getPinnedItems(), LazyGridState.this.getBeyondBoundsInfo());
                        if (lazyLayoutMeasureScope.isLookingAhead() || !z7) {
                            scrollToBeConsumed = LazyGridState.this.getScrollToBeConsumed();
                        } else {
                            scrollToBeConsumed = LazyGridState.this.getScrollDeltaBetweenPasses$foundation_release();
                        }
                        final int i17 = i6;
                        LazyGridMeasureResult m1242measureLazyGridGyuLg2I = LazyGridMeasureKt.m1242measureLazyGridGyuLg2I(itemCount, (LazyGridMeasuredLineProvider) r21, (LazyGridMeasuredItemProvider) r26, i14, i5, i12, i13, i16, firstVisibleItemScrollOffset, scrollToBeConsumed, m7349offsetNN6EwU, z62, vertical, horizontal, z, lazyLayoutMeasureScope2, LazyGridState.this.getItemAnimator$foundation_release(), length, calculateLazyLayoutPinnedIndices, z7, lazyLayoutMeasureScope.isLookingAhead(), LazyGridState.this.getApproachLayoutInfo(), coroutineScope, LazyGridState.this.m1248getPlacementScopeInvalidatorzYiylxw$foundation_release(), graphicsContext, function1, stickyItemsPlacement, new Function3<Integer, Integer, Function1<? super Placeable.PlacementScope, ? extends Unit>, MeasureResult>() { // from class: androidx.compose.foundation.lazy.grid.LazyGridKt$rememberLazyGridMeasurePolicy$1$1$measureResult$1
                            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                            {
                                super(3);
                            }

                            @Override // kotlin.jvm.functions.Function3
                            public /* bridge */ /* synthetic */ MeasureResult invoke(Integer num, Integer num2, Function1<? super Placeable.PlacementScope, ? extends Unit> function12) {
                                return invoke(num.intValue(), num2.intValue(), (Function1<? super Placeable.PlacementScope, Unit>) function12);
                            }

                            public final MeasureResult invoke(int i18, int i19, Function1<? super Placeable.PlacementScope, Unit> function12) {
                                return LazyLayoutMeasureScope.this.layout(ConstraintsKt.m7347constrainWidthK40F9xA(j, i18 + i10), ConstraintsKt.m7346constrainHeightK40F9xA(j, i19 + i17), MapsKt.emptyMap(), function12);
                            }
                        });
                        LazyGridState.applyMeasureResult$foundation_release$default(LazyGridState.this, m1242measureLazyGridGyuLg2I, lazyLayoutMeasureScope.isLookingAhead(), false, 4, null);
                        return m1242measureLazyGridGyuLg2I;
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
        changed = z5 | z4 | ((((3670016 & i) ^ 1572864) <= 1048576 && composer.changed(horizontal)) || (i & 1572864) == 1048576) | ((((29360128 & i) ^ 12582912) > 8388608 && composer.changed(vertical)) || (i & 12582912) == 8388608) | composer.changed(graphicsContext);
        rememberedValue = composer.rememberedValue();
        if (!changed) {
        }
        final boolean z622 = z3;
        rememberedValue = (Function2) new Function2<LazyLayoutMeasureScope, Constraints, LazyGridMeasureResult>() { // from class: androidx.compose.foundation.lazy.grid.LazyGridKt$rememberLazyGridMeasurePolicy$1$1
            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            /* JADX WARN: Multi-variable type inference failed */
            {
                super(2);
            }

            @Override // kotlin.jvm.functions.Function2
            public /* bridge */ /* synthetic */ LazyGridMeasureResult invoke(LazyLayoutMeasureScope lazyLayoutMeasureScope, Constraints constraints) {
                return m1239invoke0kLqBqw(lazyLayoutMeasureScope, constraints.getValue());
            }

            /* JADX WARN: Type inference failed for: r21v1, types: [androidx.compose.foundation.lazy.grid.LazyGridKt$rememberLazyGridMeasurePolicy$1$1$measuredLineProvider$1] */
            /* JADX WARN: Type inference failed for: r26v0, types: [androidx.compose.foundation.lazy.grid.LazyGridKt$rememberLazyGridMeasurePolicy$1$1$measuredItemProvider$1] */
            /* renamed from: invoke-0kLqBqw, reason: not valid java name */
            public final LazyGridMeasureResult m1239invoke0kLqBqw(final LazyLayoutMeasureScope lazyLayoutMeasureScope, final long j) {
                int i3;
                int i4;
                int i5;
                float spacing;
                int m7330getMaxWidthimpl;
                int i6;
                long m7499constructorimpl;
                int lineIndexOfItem;
                int firstVisibleItemScrollOffset;
                float scrollToBeConsumed;
                ObservableScopeInvalidator.m1277attachToScopeimpl(LazyGridState.this.m1247getMeasurementScopeInvalidatorzYiylxw$foundation_release());
                boolean z7 = LazyGridState.this.getHasLookaheadOccurred() || lazyLayoutMeasureScope.isLookingAhead();
                CheckScrollableContainerConstraintsKt.m635checkScrollableContainerConstraintsK40F9xA(j, z622 ? Orientation.Vertical : Orientation.Horizontal);
                boolean z8 = z622;
                PaddingValues paddingValues2 = paddingValues;
                if (z8) {
                    i3 = lazyLayoutMeasureScope.mo743roundToPx0680j_4(paddingValues2.mo1048calculateLeftPaddingu2uoSUM(lazyLayoutMeasureScope.getLayoutDirection()));
                } else {
                    i3 = lazyLayoutMeasureScope.mo743roundToPx0680j_4(PaddingKt.calculateStartPadding(paddingValues2, lazyLayoutMeasureScope.getLayoutDirection()));
                }
                boolean z9 = z622;
                PaddingValues paddingValues3 = paddingValues;
                if (z9) {
                    i4 = lazyLayoutMeasureScope.mo743roundToPx0680j_4(paddingValues3.mo1049calculateRightPaddingu2uoSUM(lazyLayoutMeasureScope.getLayoutDirection()));
                } else {
                    i4 = lazyLayoutMeasureScope.mo743roundToPx0680j_4(PaddingKt.calculateEndPadding(paddingValues3, lazyLayoutMeasureScope.getLayoutDirection()));
                }
                int i7 = lazyLayoutMeasureScope.mo743roundToPx0680j_4(paddingValues.getTop());
                int i8 = lazyLayoutMeasureScope.mo743roundToPx0680j_4(paddingValues.getBottom());
                int i9 = i7 + i8;
                final int i10 = i3 + i4;
                boolean z10 = z622;
                int i11 = z10 ? i9 : i10;
                if (z10 && !z) {
                    i5 = i7;
                } else if (z10 && z) {
                    i5 = i8;
                } else {
                    i5 = (z10 || z) ? i4 : i3;
                }
                final int i12 = i11 - i5;
                long m7349offsetNN6EwU = ConstraintsKt.m7349offsetNN6EwU(j, -i10, -i9);
                final LazyGridItemProvider invoke = function0.invoke();
                final LazyGridSpanLayoutProvider spanLayoutProvider = invoke.getSpanLayoutProvider();
                LazyLayoutMeasureScope lazyLayoutMeasureScope2 = lazyLayoutMeasureScope;
                final LazyGridSlots mo1227invoke0kLqBqw = lazyGridSlotsProvider.mo1227invoke0kLqBqw(lazyLayoutMeasureScope2, m7349offsetNN6EwU);
                int length = mo1227invoke0kLqBqw.getSizes().length;
                spanLayoutProvider.setSlotsPerLine(length);
                if (z622) {
                    Arrangement.Vertical vertical2 = vertical;
                    if (vertical2 != null) {
                        spacing = vertical2.getSpacing();
                    } else {
                        InlineClassHelperKt.throwIllegalArgumentExceptionForNullCheck("null verticalArrangement when isVertical == true");
                        throw new KotlinNothingValueException();
                    }
                } else {
                    Arrangement.Horizontal horizontal2 = horizontal;
                    if (horizontal2 != null) {
                        spacing = horizontal2.getSpacing();
                    } else {
                        InlineClassHelperKt.throwIllegalArgumentExceptionForNullCheck("null horizontalArrangement when isVertical == false");
                        throw new KotlinNothingValueException();
                    }
                }
                final int i13 = lazyLayoutMeasureScope.mo743roundToPx0680j_4(spacing);
                final int itemCount = invoke.getItemCount();
                if (z622) {
                    m7330getMaxWidthimpl = Constraints.m7329getMaxHeightimpl(j) - i9;
                } else {
                    m7330getMaxWidthimpl = Constraints.m7330getMaxWidthimpl(j) - i10;
                }
                int i14 = m7330getMaxWidthimpl;
                if (z && i14 <= 0) {
                    boolean z11 = z622;
                    if (!z11) {
                        i3 += i14;
                    }
                    if (z11) {
                        i7 += i14;
                    }
                    i6 = i9;
                    m7499constructorimpl = IntOffset.m7499constructorimpl((i3 << 32) | (i7 & 4294967295L));
                } else {
                    i6 = i9;
                    m7499constructorimpl = IntOffset.m7499constructorimpl((i3 << 32) | (i7 & 4294967295L));
                }
                final LazyGridState lazyGridState2 = LazyGridState.this;
                final boolean z12 = z622;
                final boolean z13 = z;
                final int i15 = i5;
                final long j2 = m7499constructorimpl;
                final C0216x6964719 r26 = new LazyGridMeasuredItemProvider(invoke, lazyLayoutMeasureScope, i13, lazyGridState2, z12, z13, i15, i12, j2) { // from class: androidx.compose.foundation.lazy.grid.LazyGridKt$rememberLazyGridMeasurePolicy$1$1$measuredItemProvider$1
                    final /* synthetic */ int $afterContentPadding;
                    final /* synthetic */ int $beforeContentPadding;
                    final /* synthetic */ boolean $isVertical;
                    final /* synthetic */ boolean $reverseLayout;
                    final /* synthetic */ LazyGridState $state;
                    final /* synthetic */ LazyLayoutMeasureScope $this_null;
                    final /* synthetic */ long $visualItemOffset;

                    {
                        this.$this_null = lazyLayoutMeasureScope;
                        this.$state = lazyGridState2;
                        this.$isVertical = z12;
                        this.$reverseLayout = z13;
                        this.$beforeContentPadding = i15;
                        this.$afterContentPadding = i12;
                        this.$visualItemOffset = j2;
                    }

                    @Override // androidx.compose.foundation.lazy.grid.LazyGridMeasuredItemProvider
                    /* renamed from: createItem-O3s9Psw, reason: not valid java name */
                    public LazyGridMeasuredItem mo1240createItemO3s9Psw(int index, Object key, Object contentType, int crossAxisSize, int mainAxisSpacing, List<? extends Placeable> placeables, long constraints, int lane, int span) {
                        return new LazyGridMeasuredItem(index, key, this.$isVertical, crossAxisSize, mainAxisSpacing, this.$reverseLayout, this.$this_null.getLayoutDirection(), this.$beforeContentPadding, this.$afterContentPadding, placeables, this.$visualItemOffset, contentType, this.$state.getItemAnimator$foundation_release(), constraints, lane, span, null);
                    }
                };
                final boolean z14 = z622;
                final C0217xaa796ba r21 = new LazyGridMeasuredLineProvider(z14, mo1227invoke0kLqBqw, itemCount, i13, r26, spanLayoutProvider) { // from class: androidx.compose.foundation.lazy.grid.LazyGridKt$rememberLazyGridMeasurePolicy$1$1$measuredLineProvider$1
                    final /* synthetic */ boolean $isVertical;
                    final /* synthetic */ LazyGridSlots $resolvedSlots;

                    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                    {
                        super(z14, mo1227invoke0kLqBqw, itemCount, i13, r26, spanLayoutProvider);
                        this.$isVertical = z14;
                        this.$resolvedSlots = mo1227invoke0kLqBqw;
                    }

                    @Override // androidx.compose.foundation.lazy.grid.LazyGridMeasuredLineProvider
                    public LazyGridMeasuredLine createLine(int index, LazyGridMeasuredItem[] items, List<GridItemSpan> spans, int mainAxisSpacing) {
                        return new LazyGridMeasuredLine(index, items, this.$resolvedSlots, spans, this.$isVertical, mainAxisSpacing);
                    }
                };
                Function1<Integer, ArrayList<Pair<? extends Integer, ? extends Constraints>>> function1 = new Function1<Integer, ArrayList<Pair<? extends Integer, ? extends Constraints>>>() { // from class: androidx.compose.foundation.lazy.grid.LazyGridKt$rememberLazyGridMeasurePolicy$1$1$prefetchInfoRetriever$1
                    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                    {
                        super(1);
                    }

                    @Override // kotlin.jvm.functions.Function1
                    public /* bridge */ /* synthetic */ ArrayList<Pair<? extends Integer, ? extends Constraints>> invoke(Integer num) {
                        return invoke(num.intValue());
                    }

                    public final ArrayList<Pair<Integer, Constraints>> invoke(int i16) {
                        LazyGridSpanLayoutProvider.LineConfiguration lineConfiguration = LazyGridSpanLayoutProvider.this.getLineConfiguration(i16);
                        int firstItemIndex = lineConfiguration.getFirstItemIndex();
                        ArrayList<Pair<Integer, Constraints>> arrayList = new ArrayList<>(lineConfiguration.getSpans().size());
                        List<GridItemSpan> spans = lineConfiguration.getSpans();
                        C0217xaa796ba c0217xaa796ba = r21;
                        int size = spans.size();
                        int i17 = 0;
                        for (int i18 = 0; i18 < size; i18++) {
                            int m1223getCurrentLineSpanimpl = GridItemSpan.m1223getCurrentLineSpanimpl(spans.get(i18).getPackedValue());
                            arrayList.add(TuplesKt.m224to(Integer.valueOf(firstItemIndex), Constraints.m7317boximpl(c0217xaa796ba.m1246childConstraintsJhjzzOo$foundation_release(i17, m1223getCurrentLineSpanimpl))));
                            firstItemIndex++;
                            i17 += m1223getCurrentLineSpanimpl;
                        }
                        return arrayList;
                    }
                };
                Snapshot.Companion companion = Snapshot.INSTANCE;
                LazyGridState lazyGridState3 = LazyGridState.this;
                Snapshot currentThreadSnapshot = companion.getCurrentThreadSnapshot();
                Function1<Object, Unit> readObserver = currentThreadSnapshot != null ? currentThreadSnapshot.getReadObserver() : null;
                Snapshot makeCurrentNonObservable = companion.makeCurrentNonObservable(currentThreadSnapshot);
                try {
                    int updateScrollPositionIfTheFirstItemWasMoved$foundation_release = lazyGridState3.updateScrollPositionIfTheFirstItemWasMoved$foundation_release(invoke, lazyGridState3.getFirstVisibleItemIndex());
                    if (updateScrollPositionIfTheFirstItemWasMoved$foundation_release < itemCount || itemCount <= 0) {
                        lineIndexOfItem = spanLayoutProvider.getLineIndexOfItem(updateScrollPositionIfTheFirstItemWasMoved$foundation_release);
                        firstVisibleItemScrollOffset = lazyGridState3.getFirstVisibleItemScrollOffset();
                    } else {
                        lineIndexOfItem = spanLayoutProvider.getLineIndexOfItem(itemCount - 1);
                        firstVisibleItemScrollOffset = 0;
                    }
                    int i16 = lineIndexOfItem;
                    Unit unit = Unit.INSTANCE;
                    companion.restoreNonObservable(currentThreadSnapshot, makeCurrentNonObservable, readObserver);
                    List<Integer> calculateLazyLayoutPinnedIndices = LazyLayoutBeyondBoundsStateKt.calculateLazyLayoutPinnedIndices(invoke, LazyGridState.this.getPinnedItems(), LazyGridState.this.getBeyondBoundsInfo());
                    if (lazyLayoutMeasureScope.isLookingAhead() || !z7) {
                        scrollToBeConsumed = LazyGridState.this.getScrollToBeConsumed();
                    } else {
                        scrollToBeConsumed = LazyGridState.this.getScrollDeltaBetweenPasses$foundation_release();
                    }
                    final int i17 = i6;
                    LazyGridMeasureResult m1242measureLazyGridGyuLg2I = LazyGridMeasureKt.m1242measureLazyGridGyuLg2I(itemCount, (LazyGridMeasuredLineProvider) r21, (LazyGridMeasuredItemProvider) r26, i14, i5, i12, i13, i16, firstVisibleItemScrollOffset, scrollToBeConsumed, m7349offsetNN6EwU, z622, vertical, horizontal, z, lazyLayoutMeasureScope2, LazyGridState.this.getItemAnimator$foundation_release(), length, calculateLazyLayoutPinnedIndices, z7, lazyLayoutMeasureScope.isLookingAhead(), LazyGridState.this.getApproachLayoutInfo(), coroutineScope, LazyGridState.this.m1248getPlacementScopeInvalidatorzYiylxw$foundation_release(), graphicsContext, function1, stickyItemsPlacement, new Function3<Integer, Integer, Function1<? super Placeable.PlacementScope, ? extends Unit>, MeasureResult>() { // from class: androidx.compose.foundation.lazy.grid.LazyGridKt$rememberLazyGridMeasurePolicy$1$1$measureResult$1
                        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                        {
                            super(3);
                        }

                        @Override // kotlin.jvm.functions.Function3
                        public /* bridge */ /* synthetic */ MeasureResult invoke(Integer num, Integer num2, Function1<? super Placeable.PlacementScope, ? extends Unit> function12) {
                            return invoke(num.intValue(), num2.intValue(), (Function1<? super Placeable.PlacementScope, Unit>) function12);
                        }

                        public final MeasureResult invoke(int i18, int i19, Function1<? super Placeable.PlacementScope, Unit> function12) {
                            return LazyLayoutMeasureScope.this.layout(ConstraintsKt.m7347constrainWidthK40F9xA(j, i18 + i10), ConstraintsKt.m7346constrainHeightK40F9xA(j, i19 + i17), MapsKt.emptyMap(), function12);
                        }
                    });
                    LazyGridState.applyMeasureResult$foundation_release$default(LazyGridState.this, m1242measureLazyGridGyuLg2I, lazyLayoutMeasureScope.isLookingAhead(), false, 4, null);
                    return m1242measureLazyGridGyuLg2I;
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
}
