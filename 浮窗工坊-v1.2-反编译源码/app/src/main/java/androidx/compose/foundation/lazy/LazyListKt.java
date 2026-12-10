package androidx.compose.foundation.lazy;

import androidx.compose.foundation.CheckScrollableContainerConstraintsKt;
import androidx.compose.foundation.OverscrollEffect;
import androidx.compose.foundation.ScrollingContainerKt;
import androidx.compose.foundation.gestures.FlingBehavior;
import androidx.compose.foundation.gestures.Orientation;
import androidx.compose.foundation.internal.InlineClassHelperKt;
import androidx.compose.foundation.layout.Arrangement;
import androidx.compose.foundation.layout.PaddingKt;
import androidx.compose.foundation.layout.PaddingValues;
import androidx.compose.foundation.lazy.layout.LazyLayoutBeyondBoundsModifierLocalKt;
import androidx.compose.foundation.lazy.layout.LazyLayoutBeyondBoundsStateKt;
import androidx.compose.foundation.lazy.layout.LazyLayoutKt;
import androidx.compose.foundation.lazy.layout.LazyLayoutMeasureScope;
import androidx.compose.foundation.lazy.layout.LazyLayoutSemanticState;
import androidx.compose.foundation.lazy.layout.LazyLayoutSemanticsKt;
import androidx.compose.foundation.lazy.layout.ObservableScopeInvalidator;
import androidx.compose.foundation.lazy.layout.StickyItemsPlacement;
import androidx.compose.p000ui.Alignment;
import androidx.compose.p000ui.Modifier;
import androidx.compose.p000ui.graphics.GraphicsContext;
import androidx.compose.p000ui.layout.MeasureResult;
import androidx.compose.p000ui.layout.Placeable;
import androidx.compose.p000ui.platform.CompositionLocalsKt;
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
import java.util.List;
import kotlin.KotlinNothingValueException;
import kotlin.Metadata;
import kotlin.Unit;
import kotlin.collections.MapsKt;
import kotlin.coroutines.EmptyCoroutineContext;
import kotlin.jvm.functions.Function0;
import kotlin.jvm.functions.Function1;
import kotlin.jvm.functions.Function2;
import kotlin.jvm.functions.Function3;
import kotlinx.coroutines.CoroutineScope;

/* compiled from: LazyList.kt */
@Metadata(m216d1 = {"\u0000\u008e\u0001\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\b\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\u001a¢\u0001\u0010\u0000\u001a\u00020\u00012\u0006\u0010\u0002\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u00052\u0006\u0010\u0006\u001a\u00020\u00072\u0006\u0010\b\u001a\u00020\t2\u0006\u0010\n\u001a\u00020\t2\u0006\u0010\u000b\u001a\u00020\f2\u0006\u0010\r\u001a\u00020\t2\b\u0010\u000e\u001a\u0004\u0018\u00010\u000f2\b\b\u0002\u0010\u0010\u001a\u00020\u00112\n\b\u0002\u0010\u0012\u001a\u0004\u0018\u00010\u00132\n\b\u0002\u0010\u0014\u001a\u0004\u0018\u00010\u00152\n\b\u0002\u0010\u0016\u001a\u0004\u0018\u00010\u00172\n\b\u0002\u0010\u0018\u001a\u0004\u0018\u00010\u00192\u0017\u0010\u001a\u001a\u0013\u0012\u0004\u0012\u00020\u001c\u0012\u0004\u0012\u00020\u00010\u001b¢\u0006\u0002\b\u001dH\u0001¢\u0006\u0002\u0010\u001e\u001a\u009c\u0001\u0010\u001f\u001a\u0019\u0012\u0004\u0012\u00020!\u0012\u0004\u0012\u00020\"\u0012\u0004\u0012\u00020#0 ¢\u0006\u0002\b\u001d2\f\u0010$\u001a\b\u0012\u0004\u0012\u00020&0%2\u0006\u0010\u0004\u001a\u00020\u00052\u0006\u0010\u0006\u001a\u00020\u00072\u0006\u0010\b\u001a\u00020\t2\u0006\u0010\n\u001a\u00020\t2\u0006\u0010\u0010\u001a\u00020\u00112\b\u0010\u0012\u001a\u0004\u0018\u00010\u00132\b\u0010\u0016\u001a\u0004\u0018\u00010\u00172\b\u0010\u0018\u001a\u0004\u0018\u00010\u00192\b\u0010\u0014\u001a\u0004\u0018\u00010\u00152\u0006\u0010'\u001a\u00020(2\u0006\u0010)\u001a\u00020*2\b\u0010+\u001a\u0004\u0018\u00010,H\u0003¢\u0006\u0002\u0010-¨\u0006."}, m217d2 = {"LazyList", "", "modifier", "Landroidx/compose/ui/Modifier;", "state", "Landroidx/compose/foundation/lazy/LazyListState;", "contentPadding", "Landroidx/compose/foundation/layout/PaddingValues;", "reverseLayout", "", "isVertical", "flingBehavior", "Landroidx/compose/foundation/gestures/FlingBehavior;", "userScrollEnabled", "overscrollEffect", "Landroidx/compose/foundation/OverscrollEffect;", "beyondBoundsItemCount", "", "horizontalAlignment", "Landroidx/compose/ui/Alignment$Horizontal;", "verticalArrangement", "Landroidx/compose/foundation/layout/Arrangement$Vertical;", "verticalAlignment", "Landroidx/compose/ui/Alignment$Vertical;", "horizontalArrangement", "Landroidx/compose/foundation/layout/Arrangement$Horizontal;", "content", "Lkotlin/Function1;", "Landroidx/compose/foundation/lazy/LazyListScope;", "Lkotlin/ExtensionFunctionType;", "(Landroidx/compose/ui/Modifier;Landroidx/compose/foundation/lazy/LazyListState;Landroidx/compose/foundation/layout/PaddingValues;ZZLandroidx/compose/foundation/gestures/FlingBehavior;ZLandroidx/compose/foundation/OverscrollEffect;ILandroidx/compose/ui/Alignment$Horizontal;Landroidx/compose/foundation/layout/Arrangement$Vertical;Landroidx/compose/ui/Alignment$Vertical;Landroidx/compose/foundation/layout/Arrangement$Horizontal;Lkotlin/jvm/functions/Function1;Landroidx/compose/runtime/Composer;III)V", "rememberLazyListMeasurePolicy", "Lkotlin/Function2;", "Landroidx/compose/foundation/lazy/layout/LazyLayoutMeasureScope;", "Landroidx/compose/ui/unit/Constraints;", "Landroidx/compose/ui/layout/MeasureResult;", "itemProviderLambda", "Lkotlin/Function0;", "Landroidx/compose/foundation/lazy/LazyListItemProvider;", "coroutineScope", "Lkotlinx/coroutines/CoroutineScope;", "graphicsContext", "Landroidx/compose/ui/graphics/GraphicsContext;", "stickyItemsPlacement", "Landroidx/compose/foundation/lazy/layout/StickyItemsPlacement;", "(Lkotlin/jvm/functions/Function0;Landroidx/compose/foundation/lazy/LazyListState;Landroidx/compose/foundation/layout/PaddingValues;ZZILandroidx/compose/ui/Alignment$Horizontal;Landroidx/compose/ui/Alignment$Vertical;Landroidx/compose/foundation/layout/Arrangement$Horizontal;Landroidx/compose/foundation/layout/Arrangement$Vertical;Lkotlinx/coroutines/CoroutineScope;Landroidx/compose/ui/graphics/GraphicsContext;Landroidx/compose/foundation/lazy/layout/StickyItemsPlacement;Landroidx/compose/runtime/Composer;II)Lkotlin/jvm/functions/Function2;", "foundation_release"}, m218k = 2, m219mv = {1, 9, 0}, m221xi = 48)
/* loaded from: classes.dex */
public final class LazyListKt {
    /* JADX WARN: Removed duplicated region for block: B:106:0x0367  */
    /* JADX WARN: Removed duplicated region for block: B:108:0x0193  */
    /* JADX WARN: Removed duplicated region for block: B:114:0x0176  */
    /* JADX WARN: Removed duplicated region for block: B:121:0x0158  */
    /* JADX WARN: Removed duplicated region for block: B:127:0x0137  */
    /* JADX WARN: Removed duplicated region for block: B:135:0x0116  */
    /* JADX WARN: Removed duplicated region for block: B:13:0x0079  */
    /* JADX WARN: Removed duplicated region for block: B:142:0x00fa  */
    /* JADX WARN: Removed duplicated region for block: B:150:0x00c5  */
    /* JADX WARN: Removed duplicated region for block: B:158:0x0093  */
    /* JADX WARN: Removed duplicated region for block: B:165:0x007c  */
    /* JADX WARN: Removed duplicated region for block: B:16:0x0090  */
    /* JADX WARN: Removed duplicated region for block: B:19:0x00a9  */
    /* JADX WARN: Removed duplicated region for block: B:27:0x00c2  */
    /* JADX WARN: Removed duplicated region for block: B:30:0x00dc  */
    /* JADX WARN: Removed duplicated region for block: B:38:0x00f5  */
    /* JADX WARN: Removed duplicated region for block: B:41:0x0113  */
    /* JADX WARN: Removed duplicated region for block: B:45:0x0132  */
    /* JADX WARN: Removed duplicated region for block: B:48:0x0155  */
    /* JADX WARN: Removed duplicated region for block: B:52:0x0173  */
    /* JADX WARN: Removed duplicated region for block: B:55:0x0190  */
    /* JADX WARN: Removed duplicated region for block: B:58:0x01aa  */
    /* JADX WARN: Removed duplicated region for block: B:63:0x01bb  */
    /* JADX WARN: Removed duplicated region for block: B:94:0x037a  */
    /* JADX WARN: Removed duplicated region for block: B:97:? A[RETURN, SYNTHETIC] */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public static final void LazyList(final Modifier modifier, LazyListState lazyListState, final PaddingValues paddingValues, final boolean z, final boolean z2, final FlingBehavior flingBehavior, final boolean z3, final OverscrollEffect overscrollEffect, int i, Alignment.Horizontal horizontal, Arrangement.Vertical vertical, Alignment.Vertical vertical2, Arrangement.Horizontal horizontal2, final Function1<? super LazyListScope, Unit> function1, Composer composer, final int i2, final int i3, final int i4) {
        int i5;
        PaddingValues paddingValues2;
        int i6;
        int i7;
        int i8;
        final int i9;
        int i10;
        int i11;
        int i12;
        int i13;
        int i14;
        int i15;
        int i16;
        int i17;
        int i18;
        Composer composer2;
        LazyListState lazyListState2;
        final Alignment.Horizontal horizontal3;
        final Arrangement.Vertical vertical3;
        final Alignment.Vertical vertical4;
        final Arrangement.Horizontal horizontal4;
        ScopeUpdateScope endRestartGroup;
        Modifier.Companion companion;
        Modifier scrollingContainer;
        Composer startRestartGroup = composer.startRestartGroup(924924659);
        ComposerKt.sourceInformation(startRestartGroup, "C(LazyList)P(7,10,2,9,6,3,11,8!1,4,13,12,5)85@4100L50,87@4176L48,88@4250L24,89@4322L7,90@4391L7,93@4432L483,132@5717L302,127@5548L1174:LazyList.kt#428nma");
        if ((i4 & 1) != 0) {
            i5 = i2 | 6;
        } else if ((i2 & 6) == 0) {
            i5 = (startRestartGroup.changed(modifier) ? 4 : 2) | i2;
        } else {
            i5 = i2;
        }
        if ((i4 & 2) != 0) {
            i5 |= 48;
        } else if ((i2 & 48) == 0) {
            i5 |= startRestartGroup.changed(lazyListState) ? 32 : 16;
        }
        if ((i4 & 4) != 0) {
            i5 |= AndroidBinXmlParser.Chunk.RES_XML_TYPE_RESOURCE_MAP;
        } else if ((i2 & AndroidBinXmlParser.Chunk.RES_XML_TYPE_RESOURCE_MAP) == 0) {
            paddingValues2 = paddingValues;
            i5 |= startRestartGroup.changed(paddingValues2) ? 256 : 128;
            if ((i4 & 8) == 0) {
                i5 |= 3072;
            } else if ((i2 & 3072) == 0) {
                i5 |= startRestartGroup.changed(z) ? 2048 : 1024;
            }
            if ((i4 & 16) == 0) {
                i5 |= 24576;
            } else if ((i2 & 24576) == 0) {
                i5 |= startRestartGroup.changed(z2) ? 16384 : 8192;
            }
            i6 = i4 & 32;
            int i19 = ProfileVerifier.CompilationStatus.f197xf2722a21;
            if (i6 == 0) {
                if ((i2 & ProfileVerifier.CompilationStatus.f197xf2722a21) == 0) {
                    i19 = startRestartGroup.changed(flingBehavior) ? 131072 : 65536;
                }
                if ((i4 & 64) != 0) {
                    i5 |= 1572864;
                } else if ((i2 & 1572864) == 0) {
                    i5 |= startRestartGroup.changed(z3) ? 1048576 : 524288;
                }
                if ((i4 & 128) == 0) {
                    i7 = (i2 & 12582912) == 0 ? startRestartGroup.changed(overscrollEffect) ? 8388608 : 4194304 : 12582912;
                    i8 = i4 & 256;
                    if (i8 == 0) {
                        i5 |= 100663296;
                        i9 = i;
                    } else {
                        i9 = i;
                        if ((i2 & 100663296) == 0) {
                            i5 |= startRestartGroup.changed(i9) ? AccessibilityEventCompat.TYPE_VIEW_TARGETED_BY_SCROLL : 33554432;
                        }
                    }
                    i10 = i4 & 512;
                    if (i10 == 0) {
                        i5 |= 805306368;
                    } else if ((i2 & 805306368) == 0) {
                        i11 = i10;
                        i5 |= startRestartGroup.changed(horizontal) ? 536870912 : 268435456;
                        i12 = i4 & 1024;
                        if (i12 != 0) {
                            i14 = i3 | 6;
                            i13 = i12;
                        } else if ((i3 & 6) == 0) {
                            i13 = i12;
                            i14 = i3 | (startRestartGroup.changed(vertical) ? 4 : 2);
                        } else {
                            i13 = i12;
                            i14 = i3;
                        }
                        i15 = i4 & 2048;
                        if (i15 != 0) {
                            i14 |= 48;
                        } else if ((i3 & 48) == 0) {
                            i16 = i15;
                            i14 |= startRestartGroup.changed(vertical2) ? 32 : 16;
                            int i20 = i14;
                            i17 = i4 & 4096;
                            if (i17 == 0) {
                                i18 = i20 | AndroidBinXmlParser.Chunk.RES_XML_TYPE_RESOURCE_MAP;
                            } else {
                                int i21 = i20;
                                if ((i3 & AndroidBinXmlParser.Chunk.RES_XML_TYPE_RESOURCE_MAP) == 0) {
                                    i21 |= startRestartGroup.changed(horizontal2) ? 256 : 128;
                                }
                                i18 = i21;
                            }
                            if ((i4 & 8192) == 0) {
                                i18 |= 3072;
                            } else if ((i3 & 3072) == 0) {
                                i18 |= startRestartGroup.changedInstance(function1) ? 2048 : 1024;
                            }
                            if (!startRestartGroup.shouldExecute((306783379 & i5) == 306783378 || (i18 & 1171) != 1170, i5 & 1)) {
                                int i22 = i8 != 0 ? 0 : i9;
                                Alignment.Horizontal horizontal5 = i11 != 0 ? null : horizontal;
                                Arrangement.Vertical vertical5 = i13 != 0 ? null : vertical;
                                Alignment.Vertical vertical6 = i16 != 0 ? null : vertical2;
                                Arrangement.Horizontal horizontal6 = i17 != 0 ? null : horizontal2;
                                if (ComposerKt.isTraceInProgress()) {
                                    ComposerKt.traceEventStart(924924659, i5, i18, "androidx.compose.foundation.lazy.LazyList (LazyList.kt:84)");
                                }
                                int i23 = (i5 >> 3) & 14;
                                Function0<LazyListItemProvider> rememberLazyListItemProviderLambda = LazyListItemProviderKt.rememberLazyListItemProviderLambda(lazyListState, function1, startRestartGroup, i23 | ((i18 >> 6) & 112));
                                int i24 = i5 >> 9;
                                int i25 = i18;
                                LazyLayoutSemanticState rememberLazyListSemanticState = LazyListSemanticsKt.rememberLazyListSemanticState(lazyListState, z2, startRestartGroup, i23 | (i24 & 112));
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
                                int i26 = i25 << 18;
                                int i27 = (65520 & i5) | (458752 & i24) | (i24 & 3670016) | (29360128 & i26) | (i26 & 234881024) | ((i25 << 27) & 1879048192);
                                StickyItemsPlacement stickToTopPlacement = !((Boolean) consume2).booleanValue() ? StickyItemsPlacement.INSTANCE.getStickToTopPlacement() : null;
                                int i28 = i5;
                                Arrangement.Horizontal horizontal7 = horizontal6;
                                Function2<LazyLayoutMeasureScope, Constraints, MeasureResult> rememberLazyListMeasurePolicy = rememberLazyListMeasurePolicy(rememberLazyListItemProviderLambda, lazyListState, paddingValues2, z, z2, i22, horizontal5, vertical6, horizontal7, vertical5, coroutineScope, graphicsContext, stickToTopPlacement, startRestartGroup, i27, 0);
                                Alignment.Horizontal horizontal8 = horizontal5;
                                Alignment.Vertical vertical7 = vertical6;
                                Arrangement.Vertical vertical8 = vertical5;
                                lazyListState2 = lazyListState;
                                int i29 = i22;
                                Orientation orientation = z2 ? Orientation.Vertical : Orientation.Horizontal;
                                if (z3) {
                                    startRestartGroup.startReplaceGroup(-1513147781);
                                    ComposerKt.sourceInformation(startRestartGroup, "115@5166L165");
                                    companion = LazyLayoutBeyondBoundsModifierLocalKt.lazyLayoutBeyondBoundsModifier(Modifier.INSTANCE, LazyListBeyondBoundsModifierKt.rememberLazyListBeyondBoundsState(lazyListState2, i29, startRestartGroup, i23 | ((i28 >> 21) & 112)), lazyListState2.getBeyondBoundsInfo(), z, orientation);
                                    startRestartGroup.endReplaceGroup();
                                } else {
                                    startRestartGroup.startReplaceGroup(-1512720880);
                                    startRestartGroup.endReplaceGroup();
                                    companion = Modifier.INSTANCE;
                                }
                                scrollingContainer = ScrollingContainerKt.scrollingContainer(LazyLayoutSemanticsKt.lazyLayoutSemantics(modifier.then(lazyListState2.getRemeasurementModifier()).then(lazyListState2.getAwaitLayoutModifier()), rememberLazyListItemProviderLambda, rememberLazyListSemanticState, orientation, z3, z, startRestartGroup, ((i28 >> 6) & 57344) | ((i28 << 6) & 458752)).then(companion).then(lazyListState2.getItemAnimator$foundation_release().getModifier()), lazyListState2, orientation, z3, z, flingBehavior, lazyListState2.getInternalInteractionSource(), false, overscrollEffect, (r21 & 256) != 0 ? null : null);
                                composer2 = startRestartGroup;
                                LazyLayoutKt.LazyLayout(rememberLazyListItemProviderLambda, scrollingContainer, lazyListState2.getPrefetchState(), rememberLazyListMeasurePolicy, composer2, 0, 0);
                                if (ComposerKt.isTraceInProgress()) {
                                    ComposerKt.traceEventEnd();
                                }
                                i9 = i29;
                                horizontal3 = horizontal8;
                                vertical4 = vertical7;
                                horizontal4 = horizontal7;
                                vertical3 = vertical8;
                            } else {
                                composer2 = startRestartGroup;
                                lazyListState2 = lazyListState;
                                composer2.skipToGroupEnd();
                                horizontal3 = horizontal;
                                vertical3 = vertical;
                                vertical4 = vertical2;
                                horizontal4 = horizontal2;
                            }
                            endRestartGroup = composer2.endRestartGroup();
                            if (endRestartGroup == null) {
                                final LazyListState lazyListState3 = lazyListState2;
                                endRestartGroup.updateScope(new Function2<Composer, Integer, Unit>() { // from class: androidx.compose.foundation.lazy.LazyListKt$LazyList$1
                                    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                                    /* JADX WARN: Multi-variable type inference failed */
                                    {
                                        super(2);
                                    }

                                    @Override // kotlin.jvm.functions.Function2
                                    public /* bridge */ /* synthetic */ Unit invoke(Composer composer3, Integer num) {
                                        invoke(composer3, num.intValue());
                                        return Unit.INSTANCE;
                                    }

                                    public final void invoke(Composer composer3, int i30) {
                                        LazyListKt.LazyList(Modifier.this, lazyListState3, paddingValues, z, z2, flingBehavior, z3, overscrollEffect, i9, horizontal3, vertical3, vertical4, horizontal4, function1, composer3, RecomposeScopeImplKt.updateChangedFlags(i2 | 1), RecomposeScopeImplKt.updateChangedFlags(i3), i4);
                                    }
                                });
                                return;
                            }
                            return;
                        }
                        i16 = i15;
                        int i202 = i14;
                        i17 = i4 & 4096;
                        if (i17 == 0) {
                        }
                        if ((i4 & 8192) == 0) {
                        }
                        if (!startRestartGroup.shouldExecute((306783379 & i5) == 306783378 || (i18 & 1171) != 1170, i5 & 1)) {
                        }
                        endRestartGroup = composer2.endRestartGroup();
                        if (endRestartGroup == null) {
                        }
                    }
                    i11 = i10;
                    i12 = i4 & 1024;
                    if (i12 != 0) {
                    }
                    i15 = i4 & 2048;
                    if (i15 != 0) {
                    }
                    i16 = i15;
                    int i2022 = i14;
                    i17 = i4 & 4096;
                    if (i17 == 0) {
                    }
                    if ((i4 & 8192) == 0) {
                    }
                    if (!startRestartGroup.shouldExecute((306783379 & i5) == 306783378 || (i18 & 1171) != 1170, i5 & 1)) {
                    }
                    endRestartGroup = composer2.endRestartGroup();
                    if (endRestartGroup == null) {
                    }
                }
                i5 |= i7;
                i8 = i4 & 256;
                if (i8 == 0) {
                }
                i10 = i4 & 512;
                if (i10 == 0) {
                }
                i11 = i10;
                i12 = i4 & 1024;
                if (i12 != 0) {
                }
                i15 = i4 & 2048;
                if (i15 != 0) {
                }
                i16 = i15;
                int i20222 = i14;
                i17 = i4 & 4096;
                if (i17 == 0) {
                }
                if ((i4 & 8192) == 0) {
                }
                if (!startRestartGroup.shouldExecute((306783379 & i5) == 306783378 || (i18 & 1171) != 1170, i5 & 1)) {
                }
                endRestartGroup = composer2.endRestartGroup();
                if (endRestartGroup == null) {
                }
            }
            i5 |= i19;
            if ((i4 & 64) != 0) {
            }
            if ((i4 & 128) == 0) {
            }
            i5 |= i7;
            i8 = i4 & 256;
            if (i8 == 0) {
            }
            i10 = i4 & 512;
            if (i10 == 0) {
            }
            i11 = i10;
            i12 = i4 & 1024;
            if (i12 != 0) {
            }
            i15 = i4 & 2048;
            if (i15 != 0) {
            }
            i16 = i15;
            int i202222 = i14;
            i17 = i4 & 4096;
            if (i17 == 0) {
            }
            if ((i4 & 8192) == 0) {
            }
            if (!startRestartGroup.shouldExecute((306783379 & i5) == 306783378 || (i18 & 1171) != 1170, i5 & 1)) {
            }
            endRestartGroup = composer2.endRestartGroup();
            if (endRestartGroup == null) {
            }
        }
        paddingValues2 = paddingValues;
        if ((i4 & 8) == 0) {
        }
        if ((i4 & 16) == 0) {
        }
        i6 = i4 & 32;
        int i192 = ProfileVerifier.CompilationStatus.f197xf2722a21;
        if (i6 == 0) {
        }
        i5 |= i192;
        if ((i4 & 64) != 0) {
        }
        if ((i4 & 128) == 0) {
        }
        i5 |= i7;
        i8 = i4 & 256;
        if (i8 == 0) {
        }
        i10 = i4 & 512;
        if (i10 == 0) {
        }
        i11 = i10;
        i12 = i4 & 1024;
        if (i12 != 0) {
        }
        i15 = i4 & 2048;
        if (i15 != 0) {
        }
        i16 = i15;
        int i2022222 = i14;
        i17 = i4 & 4096;
        if (i17 == 0) {
        }
        if ((i4 & 8192) == 0) {
        }
        if (!startRestartGroup.shouldExecute((306783379 & i5) == 306783378 || (i18 & 1171) != 1170, i5 & 1)) {
        }
        endRestartGroup = composer2.endRestartGroup();
        if (endRestartGroup == null) {
        }
    }

    /* JADX WARN: Code restructure failed: missing block: B:22:0x0079, code lost:
    
        if (r34.changed(r4) == false) goto L35;
     */
    /* JADX WARN: Code restructure failed: missing block: B:27:0x0096, code lost:
    
        if (r34.changed(r9) == false) goto L45;
     */
    /* JADX WARN: Code restructure failed: missing block: B:32:0x00b2, code lost:
    
        if (r34.changed(r12) == false) goto L55;
     */
    /* JADX WARN: Code restructure failed: missing block: B:37:0x00ce, code lost:
    
        if (r34.changed(r13) == false) goto L65;
     */
    /* JADX WARN: Code restructure failed: missing block: B:42:0x00ea, code lost:
    
        if (r34.changed(r14) == false) goto L75;
     */
    /* JADX WARN: Code restructure failed: missing block: B:47:0x0109, code lost:
    
        if (r34.changed(r5) == false) goto L85;
     */
    /* JADX WARN: Removed duplicated region for block: B:26:0x0090  */
    /* JADX WARN: Removed duplicated region for block: B:31:0x00ac  */
    /* JADX WARN: Removed duplicated region for block: B:36:0x00c8  */
    /* JADX WARN: Removed duplicated region for block: B:41:0x00e4  */
    /* JADX WARN: Removed duplicated region for block: B:46:0x0103  */
    /* JADX WARN: Removed duplicated region for block: B:51:0x011f  */
    /* JADX WARN: Removed duplicated region for block: B:55:0x014f  */
    /* JADX WARN: Removed duplicated region for block: B:62:0x0115  */
    /* JADX WARN: Removed duplicated region for block: B:63:0x010c  */
    /* JADX WARN: Removed duplicated region for block: B:66:0x00f4  */
    /* JADX WARN: Removed duplicated region for block: B:67:0x00ed  */
    /* JADX WARN: Removed duplicated region for block: B:70:0x00d8  */
    /* JADX WARN: Removed duplicated region for block: B:71:0x00d1  */
    /* JADX WARN: Removed duplicated region for block: B:74:0x00bc  */
    /* JADX WARN: Removed duplicated region for block: B:75:0x00b5  */
    /* JADX WARN: Removed duplicated region for block: B:78:0x00a0  */
    /* JADX WARN: Removed duplicated region for block: B:79:0x0099  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    private static final Function2<LazyLayoutMeasureScope, Constraints, MeasureResult> rememberLazyListMeasurePolicy(final Function0<? extends LazyListItemProvider> function0, final LazyListState lazyListState, final PaddingValues paddingValues, final boolean z, boolean z2, final int i, Alignment.Horizontal horizontal, Alignment.Vertical vertical, Arrangement.Horizontal horizontal2, Arrangement.Vertical vertical2, final CoroutineScope coroutineScope, final GraphicsContext graphicsContext, StickyItemsPlacement stickyItemsPlacement, Composer composer, int i2, int i3) {
        boolean z3;
        boolean z4;
        Alignment.Horizontal horizontal3;
        boolean z5;
        Alignment.Vertical vertical3;
        boolean z6;
        Arrangement.Horizontal horizontal4;
        boolean z7;
        Arrangement.Vertical vertical4;
        boolean z8;
        StickyItemsPlacement stickyItemsPlacement2;
        boolean z9;
        boolean z10;
        Object rememberedValue;
        ComposerKt.sourceInformationMarkerStart(composer, -739270660, "C(rememberLazyListMeasurePolicy)P(7,9,1,8,6!1,4,11,5,12)187@7988L9562:LazyList.kt#428nma");
        if (ComposerKt.isTraceInProgress()) {
            ComposerKt.traceEventStart(-739270660, i2, i3, "androidx.compose.foundation.lazy.rememberLazyListMeasurePolicy (LazyList.kt:187)");
        }
        ComposerKt.sourceInformationMarkerStart(composer, 581144747, "CC(remember):LazyList.kt#9igjgp");
        boolean z11 = ((((i2 & 112) ^ 48) > 32 && composer.changed(lazyListState)) || (i2 & 48) == 32) | ((((i2 & 896) ^ AndroidBinXmlParser.Chunk.RES_XML_TYPE_RESOURCE_MAP) > 256 && composer.changed(paddingValues)) || (i2 & AndroidBinXmlParser.Chunk.RES_XML_TYPE_RESOURCE_MAP) == 256) | ((((i2 & V4Signature.MAX_SIGNING_INFOS_SIZE) ^ 3072) > 2048 && composer.changed(z)) || (i2 & 3072) == 2048);
        if (((57344 & i2) ^ 24576) > 16384) {
            z3 = z2;
        } else {
            z3 = z2;
        }
        if ((i2 & 24576) != 16384) {
            z4 = false;
            boolean z12 = z11 | z4;
            if (((3670016 & i2) ^ 1572864) <= 1048576) {
                horizontal3 = horizontal;
            } else {
                horizontal3 = horizontal;
            }
            if ((1572864 & i2) != 1048576) {
                z5 = false;
                boolean z13 = z12 | z5;
                if (((29360128 & i2) ^ 12582912) > 8388608) {
                    vertical3 = vertical;
                } else {
                    vertical3 = vertical;
                }
                if ((12582912 & i2) != 8388608) {
                    z6 = false;
                    boolean z14 = z13 | z6;
                    if (((234881024 & i2) ^ 100663296) <= 67108864) {
                        horizontal4 = horizontal2;
                    } else {
                        horizontal4 = horizontal2;
                    }
                    if ((100663296 & i2) != 67108864) {
                        z7 = false;
                        boolean z15 = z14 | z7;
                        if (((1879048192 & i2) ^ 805306368) > 536870912) {
                            vertical4 = vertical2;
                        } else {
                            vertical4 = vertical2;
                        }
                        if ((i2 & 805306368) != 536870912) {
                            z8 = false;
                            boolean changed = z15 | z8 | composer.changed(graphicsContext);
                            if (((i3 & 896) ^ AndroidBinXmlParser.Chunk.RES_XML_TYPE_RESOURCE_MAP) <= 256) {
                                stickyItemsPlacement2 = stickyItemsPlacement;
                            } else {
                                stickyItemsPlacement2 = stickyItemsPlacement;
                            }
                            if ((i3 & AndroidBinXmlParser.Chunk.RES_XML_TYPE_RESOURCE_MAP) != 256) {
                                z9 = false;
                                z10 = changed | z9;
                                rememberedValue = composer.rememberedValue();
                                if (!z10 || rememberedValue == Composer.INSTANCE.getEmpty()) {
                                    final Arrangement.Vertical vertical5 = vertical4;
                                    final Arrangement.Horizontal horizontal5 = horizontal4;
                                    final StickyItemsPlacement stickyItemsPlacement3 = stickyItemsPlacement2;
                                    final Alignment.Horizontal horizontal6 = horizontal3;
                                    final Alignment.Vertical vertical6 = vertical3;
                                    final boolean z16 = z3;
                                    rememberedValue = (Function2) new Function2<LazyLayoutMeasureScope, Constraints, LazyListMeasureResult>() { // from class: androidx.compose.foundation.lazy.LazyListKt$rememberLazyListMeasurePolicy$1$1
                                        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                                        /* JADX WARN: Multi-variable type inference failed */
                                        {
                                            super(2);
                                        }

                                        @Override // kotlin.jvm.functions.Function2
                                        public /* bridge */ /* synthetic */ LazyListMeasureResult invoke(LazyLayoutMeasureScope lazyLayoutMeasureScope, Constraints constraints) {
                                            return m1202invoke0kLqBqw(lazyLayoutMeasureScope, constraints.getValue());
                                        }

                                        /* renamed from: invoke-0kLqBqw, reason: not valid java name */
                                        public final LazyListMeasureResult m1202invoke0kLqBqw(final LazyLayoutMeasureScope lazyLayoutMeasureScope, final long j) {
                                            int i4;
                                            int i5;
                                            final int i6;
                                            float spacing;
                                            int m7330getMaxWidthimpl;
                                            long m7499constructorimpl;
                                            float scrollToBeConsumed;
                                            ObservableScopeInvalidator.m1277attachToScopeimpl(LazyListState.this.m1217getMeasurementScopeInvalidatorzYiylxw$foundation_release());
                                            boolean z17 = LazyListState.this.getHasLookaheadOccurred() || lazyLayoutMeasureScope.isLookingAhead();
                                            CheckScrollableContainerConstraintsKt.m635checkScrollableContainerConstraintsK40F9xA(j, z16 ? Orientation.Vertical : Orientation.Horizontal);
                                            boolean z18 = z16;
                                            PaddingValues paddingValues2 = paddingValues;
                                            if (z18) {
                                                i4 = lazyLayoutMeasureScope.mo743roundToPx0680j_4(paddingValues2.mo1048calculateLeftPaddingu2uoSUM(lazyLayoutMeasureScope.getLayoutDirection()));
                                            } else {
                                                i4 = lazyLayoutMeasureScope.mo743roundToPx0680j_4(PaddingKt.calculateStartPadding(paddingValues2, lazyLayoutMeasureScope.getLayoutDirection()));
                                            }
                                            boolean z19 = z16;
                                            PaddingValues paddingValues3 = paddingValues;
                                            if (z19) {
                                                i5 = lazyLayoutMeasureScope.mo743roundToPx0680j_4(paddingValues3.mo1049calculateRightPaddingu2uoSUM(lazyLayoutMeasureScope.getLayoutDirection()));
                                            } else {
                                                i5 = lazyLayoutMeasureScope.mo743roundToPx0680j_4(PaddingKt.calculateEndPadding(paddingValues3, lazyLayoutMeasureScope.getLayoutDirection()));
                                            }
                                            int i7 = lazyLayoutMeasureScope.mo743roundToPx0680j_4(paddingValues.getTop());
                                            int i8 = lazyLayoutMeasureScope.mo743roundToPx0680j_4(paddingValues.getBottom());
                                            final int i9 = i7 + i8;
                                            final int i10 = i4 + i5;
                                            boolean z20 = z16;
                                            int i11 = z20 ? i9 : i10;
                                            if (z20 && !z) {
                                                i6 = i7;
                                            } else if (z20 && z) {
                                                i6 = i8;
                                            } else {
                                                i6 = (z20 || z) ? i5 : i4;
                                            }
                                            final int i12 = i11 - i6;
                                            final long m7349offsetNN6EwU = ConstraintsKt.m7349offsetNN6EwU(j, -i10, -i9);
                                            final LazyListItemProvider invoke = function0.invoke();
                                            invoke.getItemScope().setMaxSize(Constraints.m7330getMaxWidthimpl(m7349offsetNN6EwU), Constraints.m7329getMaxHeightimpl(m7349offsetNN6EwU));
                                            if (z16) {
                                                Arrangement.Vertical vertical7 = vertical5;
                                                if (vertical7 != null) {
                                                    spacing = vertical7.getSpacing();
                                                } else {
                                                    InlineClassHelperKt.throwIllegalArgumentExceptionForNullCheck("null verticalArrangement when isVertical == true");
                                                    throw new KotlinNothingValueException();
                                                }
                                            } else {
                                                Arrangement.Horizontal horizontal7 = horizontal5;
                                                if (horizontal7 != null) {
                                                    spacing = horizontal7.getSpacing();
                                                } else {
                                                    InlineClassHelperKt.throwIllegalArgumentExceptionForNullCheck("null horizontalAlignment when isVertical == false");
                                                    throw new KotlinNothingValueException();
                                                }
                                            }
                                            final int i13 = lazyLayoutMeasureScope.mo743roundToPx0680j_4(spacing);
                                            final int itemCount = invoke.getItemCount();
                                            if (z16) {
                                                m7330getMaxWidthimpl = Constraints.m7329getMaxHeightimpl(j) - i9;
                                            } else {
                                                m7330getMaxWidthimpl = Constraints.m7330getMaxWidthimpl(j) - i10;
                                            }
                                            int i14 = m7330getMaxWidthimpl;
                                            if (z && i14 <= 0) {
                                                boolean z21 = z16;
                                                if (!z21) {
                                                    i4 += i14;
                                                }
                                                if (z21) {
                                                    i7 += i14;
                                                }
                                                m7499constructorimpl = IntOffset.m7499constructorimpl((i7 & 4294967295L) | (i4 << 32));
                                            } else {
                                                m7499constructorimpl = IntOffset.m7499constructorimpl((i7 & 4294967295L) | (i4 << 32));
                                            }
                                            final boolean z22 = z16;
                                            final Alignment.Horizontal horizontal8 = horizontal6;
                                            final long j2 = m7499constructorimpl;
                                            final Alignment.Vertical vertical8 = vertical6;
                                            final boolean z23 = z;
                                            final LazyListState lazyListState2 = LazyListState.this;
                                            LazyListMeasuredItemProvider lazyListMeasuredItemProvider = new LazyListMeasuredItemProvider(m7349offsetNN6EwU, z22, invoke, lazyLayoutMeasureScope, itemCount, i13, horizontal8, vertical8, z23, i6, i12, j2, lazyListState2) { // from class: androidx.compose.foundation.lazy.LazyListKt$rememberLazyListMeasurePolicy$1$1$measuredItemProvider$1
                                                final /* synthetic */ int $afterContentPadding;
                                                final /* synthetic */ int $beforeContentPadding;
                                                final /* synthetic */ Alignment.Horizontal $horizontalAlignment;
                                                final /* synthetic */ boolean $isVertical;
                                                final /* synthetic */ int $itemsCount;
                                                final /* synthetic */ boolean $reverseLayout;
                                                final /* synthetic */ int $spaceBetweenItems;
                                                final /* synthetic */ LazyListState $state;
                                                final /* synthetic */ LazyLayoutMeasureScope $this_null;
                                                final /* synthetic */ Alignment.Vertical $verticalAlignment;
                                                final /* synthetic */ long $visualItemOffset;

                                                {
                                                    this.$isVertical = z22;
                                                    this.$this_null = lazyLayoutMeasureScope;
                                                    this.$itemsCount = itemCount;
                                                    this.$spaceBetweenItems = i13;
                                                    this.$horizontalAlignment = horizontal8;
                                                    this.$verticalAlignment = vertical8;
                                                    this.$reverseLayout = z23;
                                                    this.$beforeContentPadding = i6;
                                                    this.$afterContentPadding = i12;
                                                    this.$visualItemOffset = j2;
                                                    this.$state = lazyListState2;
                                                }

                                                @Override // androidx.compose.foundation.lazy.LazyListMeasuredItemProvider
                                                /* renamed from: createItem-X9ElhV4, reason: not valid java name */
                                                public LazyListMeasuredItem mo1203createItemX9ElhV4(int index, Object key, Object contentType, List<? extends Placeable> placeables, long constraints) {
                                                    return new LazyListMeasuredItem(index, placeables, this.$isVertical, this.$horizontalAlignment, this.$verticalAlignment, this.$this_null.getLayoutDirection(), this.$reverseLayout, this.$beforeContentPadding, this.$afterContentPadding, index == this.$itemsCount + (-1) ? 0 : this.$spaceBetweenItems, this.$visualItemOffset, key, contentType, this.$state.getItemAnimator$foundation_release(), constraints, null);
                                                }
                                            };
                                            Snapshot.Companion companion = Snapshot.INSTANCE;
                                            LazyListState lazyListState3 = LazyListState.this;
                                            Snapshot currentThreadSnapshot = companion.getCurrentThreadSnapshot();
                                            Function1<Object, Unit> readObserver = currentThreadSnapshot != null ? currentThreadSnapshot.getReadObserver() : null;
                                            Snapshot makeCurrentNonObservable = companion.makeCurrentNonObservable(currentThreadSnapshot);
                                            try {
                                                int updateScrollPositionIfTheFirstItemWasMoved$foundation_release = lazyListState3.updateScrollPositionIfTheFirstItemWasMoved$foundation_release(invoke, lazyListState3.getFirstVisibleItemIndex());
                                                int firstVisibleItemScrollOffset = lazyListState3.getFirstVisibleItemScrollOffset();
                                                Unit unit = Unit.INSTANCE;
                                                companion.restoreNonObservable(currentThreadSnapshot, makeCurrentNonObservable, readObserver);
                                                List<Integer> calculateLazyLayoutPinnedIndices = LazyLayoutBeyondBoundsStateKt.calculateLazyLayoutPinnedIndices(invoke, LazyListState.this.getPinnedItems(), LazyListState.this.getBeyondBoundsInfo());
                                                if (lazyLayoutMeasureScope.isLookingAhead() || !z17) {
                                                    scrollToBeConsumed = LazyListState.this.getScrollToBeConsumed();
                                                } else {
                                                    scrollToBeConsumed = LazyListState.this.getScrollDeltaBetweenPasses$foundation_release();
                                                }
                                                LazyListMeasureResult m1207measureLazyListLCrQqZ4 = LazyListMeasureKt.m1207measureLazyListLCrQqZ4(itemCount, lazyListMeasuredItemProvider, i14, i6, i12, i13, updateScrollPositionIfTheFirstItemWasMoved$foundation_release, firstVisibleItemScrollOffset, scrollToBeConsumed, m7349offsetNN6EwU, z16, vertical5, horizontal5, z, lazyLayoutMeasureScope, LazyListState.this.getItemAnimator$foundation_release(), i, calculateLazyLayoutPinnedIndices, z17, lazyLayoutMeasureScope.isLookingAhead(), LazyListState.this.getApproachLayoutInfo(), coroutineScope, LazyListState.this.m1218getPlacementScopeInvalidatorzYiylxw$foundation_release(), graphicsContext, stickyItemsPlacement3, new Function3<Integer, Integer, Function1<? super Placeable.PlacementScope, ? extends Unit>, MeasureResult>() { // from class: androidx.compose.foundation.lazy.LazyListKt$rememberLazyListMeasurePolicy$1$1$measureResult$1
                                                    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                                                    {
                                                        super(3);
                                                    }

                                                    @Override // kotlin.jvm.functions.Function3
                                                    public /* bridge */ /* synthetic */ MeasureResult invoke(Integer num, Integer num2, Function1<? super Placeable.PlacementScope, ? extends Unit> function1) {
                                                        return invoke(num.intValue(), num2.intValue(), (Function1<? super Placeable.PlacementScope, Unit>) function1);
                                                    }

                                                    public final MeasureResult invoke(int i15, int i16, Function1<? super Placeable.PlacementScope, Unit> function1) {
                                                        return LazyLayoutMeasureScope.this.layout(ConstraintsKt.m7347constrainWidthK40F9xA(j, i15 + i10), ConstraintsKt.m7346constrainHeightK40F9xA(j, i16 + i9), MapsKt.emptyMap(), function1);
                                                    }
                                                });
                                                LazyListState.applyMeasureResult$foundation_release$default(LazyListState.this, m1207measureLazyListLCrQqZ4, lazyLayoutMeasureScope.isLookingAhead(), false, 4, null);
                                                return m1207measureLazyListLCrQqZ4;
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
                            z9 = true;
                            z10 = changed | z9;
                            rememberedValue = composer.rememberedValue();
                            if (!z10) {
                            }
                            final Arrangement.Vertical vertical52 = vertical4;
                            final Arrangement.Horizontal horizontal52 = horizontal4;
                            final StickyItemsPlacement stickyItemsPlacement32 = stickyItemsPlacement2;
                            final Alignment.Horizontal horizontal62 = horizontal3;
                            final Alignment.Vertical vertical62 = vertical3;
                            final boolean z162 = z3;
                            rememberedValue = (Function2) new Function2<LazyLayoutMeasureScope, Constraints, LazyListMeasureResult>() { // from class: androidx.compose.foundation.lazy.LazyListKt$rememberLazyListMeasurePolicy$1$1
                                /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                                /* JADX WARN: Multi-variable type inference failed */
                                {
                                    super(2);
                                }

                                @Override // kotlin.jvm.functions.Function2
                                public /* bridge */ /* synthetic */ LazyListMeasureResult invoke(LazyLayoutMeasureScope lazyLayoutMeasureScope, Constraints constraints) {
                                    return m1202invoke0kLqBqw(lazyLayoutMeasureScope, constraints.getValue());
                                }

                                /* renamed from: invoke-0kLqBqw, reason: not valid java name */
                                public final LazyListMeasureResult m1202invoke0kLqBqw(final LazyLayoutMeasureScope lazyLayoutMeasureScope, final long j) {
                                    int i4;
                                    int i5;
                                    final int i6;
                                    float spacing;
                                    int m7330getMaxWidthimpl;
                                    long m7499constructorimpl;
                                    float scrollToBeConsumed;
                                    ObservableScopeInvalidator.m1277attachToScopeimpl(LazyListState.this.m1217getMeasurementScopeInvalidatorzYiylxw$foundation_release());
                                    boolean z17 = LazyListState.this.getHasLookaheadOccurred() || lazyLayoutMeasureScope.isLookingAhead();
                                    CheckScrollableContainerConstraintsKt.m635checkScrollableContainerConstraintsK40F9xA(j, z162 ? Orientation.Vertical : Orientation.Horizontal);
                                    boolean z18 = z162;
                                    PaddingValues paddingValues2 = paddingValues;
                                    if (z18) {
                                        i4 = lazyLayoutMeasureScope.mo743roundToPx0680j_4(paddingValues2.mo1048calculateLeftPaddingu2uoSUM(lazyLayoutMeasureScope.getLayoutDirection()));
                                    } else {
                                        i4 = lazyLayoutMeasureScope.mo743roundToPx0680j_4(PaddingKt.calculateStartPadding(paddingValues2, lazyLayoutMeasureScope.getLayoutDirection()));
                                    }
                                    boolean z19 = z162;
                                    PaddingValues paddingValues3 = paddingValues;
                                    if (z19) {
                                        i5 = lazyLayoutMeasureScope.mo743roundToPx0680j_4(paddingValues3.mo1049calculateRightPaddingu2uoSUM(lazyLayoutMeasureScope.getLayoutDirection()));
                                    } else {
                                        i5 = lazyLayoutMeasureScope.mo743roundToPx0680j_4(PaddingKt.calculateEndPadding(paddingValues3, lazyLayoutMeasureScope.getLayoutDirection()));
                                    }
                                    int i7 = lazyLayoutMeasureScope.mo743roundToPx0680j_4(paddingValues.getTop());
                                    int i8 = lazyLayoutMeasureScope.mo743roundToPx0680j_4(paddingValues.getBottom());
                                    final int i9 = i7 + i8;
                                    final int i10 = i4 + i5;
                                    boolean z20 = z162;
                                    int i11 = z20 ? i9 : i10;
                                    if (z20 && !z) {
                                        i6 = i7;
                                    } else if (z20 && z) {
                                        i6 = i8;
                                    } else {
                                        i6 = (z20 || z) ? i5 : i4;
                                    }
                                    final int i12 = i11 - i6;
                                    final long m7349offsetNN6EwU = ConstraintsKt.m7349offsetNN6EwU(j, -i10, -i9);
                                    final LazyListItemProvider invoke = function0.invoke();
                                    invoke.getItemScope().setMaxSize(Constraints.m7330getMaxWidthimpl(m7349offsetNN6EwU), Constraints.m7329getMaxHeightimpl(m7349offsetNN6EwU));
                                    if (z162) {
                                        Arrangement.Vertical vertical7 = vertical52;
                                        if (vertical7 != null) {
                                            spacing = vertical7.getSpacing();
                                        } else {
                                            InlineClassHelperKt.throwIllegalArgumentExceptionForNullCheck("null verticalArrangement when isVertical == true");
                                            throw new KotlinNothingValueException();
                                        }
                                    } else {
                                        Arrangement.Horizontal horizontal7 = horizontal52;
                                        if (horizontal7 != null) {
                                            spacing = horizontal7.getSpacing();
                                        } else {
                                            InlineClassHelperKt.throwIllegalArgumentExceptionForNullCheck("null horizontalAlignment when isVertical == false");
                                            throw new KotlinNothingValueException();
                                        }
                                    }
                                    final int i13 = lazyLayoutMeasureScope.mo743roundToPx0680j_4(spacing);
                                    final int itemCount = invoke.getItemCount();
                                    if (z162) {
                                        m7330getMaxWidthimpl = Constraints.m7329getMaxHeightimpl(j) - i9;
                                    } else {
                                        m7330getMaxWidthimpl = Constraints.m7330getMaxWidthimpl(j) - i10;
                                    }
                                    int i14 = m7330getMaxWidthimpl;
                                    if (z && i14 <= 0) {
                                        boolean z21 = z162;
                                        if (!z21) {
                                            i4 += i14;
                                        }
                                        if (z21) {
                                            i7 += i14;
                                        }
                                        m7499constructorimpl = IntOffset.m7499constructorimpl((i7 & 4294967295L) | (i4 << 32));
                                    } else {
                                        m7499constructorimpl = IntOffset.m7499constructorimpl((i7 & 4294967295L) | (i4 << 32));
                                    }
                                    final boolean z22 = z162;
                                    final Alignment.Horizontal horizontal8 = horizontal62;
                                    final long j2 = m7499constructorimpl;
                                    final Alignment.Vertical vertical8 = vertical62;
                                    final boolean z23 = z;
                                    final LazyListState lazyListState2 = LazyListState.this;
                                    LazyListMeasuredItemProvider lazyListMeasuredItemProvider = new LazyListMeasuredItemProvider(m7349offsetNN6EwU, z22, invoke, lazyLayoutMeasureScope, itemCount, i13, horizontal8, vertical8, z23, i6, i12, j2, lazyListState2) { // from class: androidx.compose.foundation.lazy.LazyListKt$rememberLazyListMeasurePolicy$1$1$measuredItemProvider$1
                                        final /* synthetic */ int $afterContentPadding;
                                        final /* synthetic */ int $beforeContentPadding;
                                        final /* synthetic */ Alignment.Horizontal $horizontalAlignment;
                                        final /* synthetic */ boolean $isVertical;
                                        final /* synthetic */ int $itemsCount;
                                        final /* synthetic */ boolean $reverseLayout;
                                        final /* synthetic */ int $spaceBetweenItems;
                                        final /* synthetic */ LazyListState $state;
                                        final /* synthetic */ LazyLayoutMeasureScope $this_null;
                                        final /* synthetic */ Alignment.Vertical $verticalAlignment;
                                        final /* synthetic */ long $visualItemOffset;

                                        {
                                            this.$isVertical = z22;
                                            this.$this_null = lazyLayoutMeasureScope;
                                            this.$itemsCount = itemCount;
                                            this.$spaceBetweenItems = i13;
                                            this.$horizontalAlignment = horizontal8;
                                            this.$verticalAlignment = vertical8;
                                            this.$reverseLayout = z23;
                                            this.$beforeContentPadding = i6;
                                            this.$afterContentPadding = i12;
                                            this.$visualItemOffset = j2;
                                            this.$state = lazyListState2;
                                        }

                                        @Override // androidx.compose.foundation.lazy.LazyListMeasuredItemProvider
                                        /* renamed from: createItem-X9ElhV4, reason: not valid java name */
                                        public LazyListMeasuredItem mo1203createItemX9ElhV4(int index, Object key, Object contentType, List<? extends Placeable> placeables, long constraints) {
                                            return new LazyListMeasuredItem(index, placeables, this.$isVertical, this.$horizontalAlignment, this.$verticalAlignment, this.$this_null.getLayoutDirection(), this.$reverseLayout, this.$beforeContentPadding, this.$afterContentPadding, index == this.$itemsCount + (-1) ? 0 : this.$spaceBetweenItems, this.$visualItemOffset, key, contentType, this.$state.getItemAnimator$foundation_release(), constraints, null);
                                        }
                                    };
                                    Snapshot.Companion companion = Snapshot.INSTANCE;
                                    LazyListState lazyListState3 = LazyListState.this;
                                    Snapshot currentThreadSnapshot = companion.getCurrentThreadSnapshot();
                                    Function1<Object, Unit> readObserver = currentThreadSnapshot != null ? currentThreadSnapshot.getReadObserver() : null;
                                    Snapshot makeCurrentNonObservable = companion.makeCurrentNonObservable(currentThreadSnapshot);
                                    try {
                                        int updateScrollPositionIfTheFirstItemWasMoved$foundation_release = lazyListState3.updateScrollPositionIfTheFirstItemWasMoved$foundation_release(invoke, lazyListState3.getFirstVisibleItemIndex());
                                        int firstVisibleItemScrollOffset = lazyListState3.getFirstVisibleItemScrollOffset();
                                        Unit unit = Unit.INSTANCE;
                                        companion.restoreNonObservable(currentThreadSnapshot, makeCurrentNonObservable, readObserver);
                                        List<Integer> calculateLazyLayoutPinnedIndices = LazyLayoutBeyondBoundsStateKt.calculateLazyLayoutPinnedIndices(invoke, LazyListState.this.getPinnedItems(), LazyListState.this.getBeyondBoundsInfo());
                                        if (lazyLayoutMeasureScope.isLookingAhead() || !z17) {
                                            scrollToBeConsumed = LazyListState.this.getScrollToBeConsumed();
                                        } else {
                                            scrollToBeConsumed = LazyListState.this.getScrollDeltaBetweenPasses$foundation_release();
                                        }
                                        LazyListMeasureResult m1207measureLazyListLCrQqZ4 = LazyListMeasureKt.m1207measureLazyListLCrQqZ4(itemCount, lazyListMeasuredItemProvider, i14, i6, i12, i13, updateScrollPositionIfTheFirstItemWasMoved$foundation_release, firstVisibleItemScrollOffset, scrollToBeConsumed, m7349offsetNN6EwU, z162, vertical52, horizontal52, z, lazyLayoutMeasureScope, LazyListState.this.getItemAnimator$foundation_release(), i, calculateLazyLayoutPinnedIndices, z17, lazyLayoutMeasureScope.isLookingAhead(), LazyListState.this.getApproachLayoutInfo(), coroutineScope, LazyListState.this.m1218getPlacementScopeInvalidatorzYiylxw$foundation_release(), graphicsContext, stickyItemsPlacement32, new Function3<Integer, Integer, Function1<? super Placeable.PlacementScope, ? extends Unit>, MeasureResult>() { // from class: androidx.compose.foundation.lazy.LazyListKt$rememberLazyListMeasurePolicy$1$1$measureResult$1
                                            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                                            {
                                                super(3);
                                            }

                                            @Override // kotlin.jvm.functions.Function3
                                            public /* bridge */ /* synthetic */ MeasureResult invoke(Integer num, Integer num2, Function1<? super Placeable.PlacementScope, ? extends Unit> function1) {
                                                return invoke(num.intValue(), num2.intValue(), (Function1<? super Placeable.PlacementScope, Unit>) function1);
                                            }

                                            public final MeasureResult invoke(int i15, int i16, Function1<? super Placeable.PlacementScope, Unit> function1) {
                                                return LazyLayoutMeasureScope.this.layout(ConstraintsKt.m7347constrainWidthK40F9xA(j, i15 + i10), ConstraintsKt.m7346constrainHeightK40F9xA(j, i16 + i9), MapsKt.emptyMap(), function1);
                                            }
                                        });
                                        LazyListState.applyMeasureResult$foundation_release$default(LazyListState.this, m1207measureLazyListLCrQqZ4, lazyLayoutMeasureScope.isLookingAhead(), false, 4, null);
                                        return m1207measureLazyListLCrQqZ4;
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
                        z8 = true;
                        boolean changed2 = z15 | z8 | composer.changed(graphicsContext);
                        if (((i3 & 896) ^ AndroidBinXmlParser.Chunk.RES_XML_TYPE_RESOURCE_MAP) <= 256) {
                        }
                        if ((i3 & AndroidBinXmlParser.Chunk.RES_XML_TYPE_RESOURCE_MAP) != 256) {
                        }
                        z9 = true;
                        z10 = changed2 | z9;
                        rememberedValue = composer.rememberedValue();
                        if (!z10) {
                        }
                        final Arrangement.Vertical vertical522 = vertical4;
                        final Arrangement.Horizontal horizontal522 = horizontal4;
                        final StickyItemsPlacement stickyItemsPlacement322 = stickyItemsPlacement2;
                        final Alignment.Horizontal horizontal622 = horizontal3;
                        final Alignment.Vertical vertical622 = vertical3;
                        final boolean z1622 = z3;
                        rememberedValue = (Function2) new Function2<LazyLayoutMeasureScope, Constraints, LazyListMeasureResult>() { // from class: androidx.compose.foundation.lazy.LazyListKt$rememberLazyListMeasurePolicy$1$1
                            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                            /* JADX WARN: Multi-variable type inference failed */
                            {
                                super(2);
                            }

                            @Override // kotlin.jvm.functions.Function2
                            public /* bridge */ /* synthetic */ LazyListMeasureResult invoke(LazyLayoutMeasureScope lazyLayoutMeasureScope, Constraints constraints) {
                                return m1202invoke0kLqBqw(lazyLayoutMeasureScope, constraints.getValue());
                            }

                            /* renamed from: invoke-0kLqBqw, reason: not valid java name */
                            public final LazyListMeasureResult m1202invoke0kLqBqw(final LazyLayoutMeasureScope lazyLayoutMeasureScope, final long j) {
                                int i4;
                                int i5;
                                final int i6;
                                float spacing;
                                int m7330getMaxWidthimpl;
                                long m7499constructorimpl;
                                float scrollToBeConsumed;
                                ObservableScopeInvalidator.m1277attachToScopeimpl(LazyListState.this.m1217getMeasurementScopeInvalidatorzYiylxw$foundation_release());
                                boolean z17 = LazyListState.this.getHasLookaheadOccurred() || lazyLayoutMeasureScope.isLookingAhead();
                                CheckScrollableContainerConstraintsKt.m635checkScrollableContainerConstraintsK40F9xA(j, z1622 ? Orientation.Vertical : Orientation.Horizontal);
                                boolean z18 = z1622;
                                PaddingValues paddingValues2 = paddingValues;
                                if (z18) {
                                    i4 = lazyLayoutMeasureScope.mo743roundToPx0680j_4(paddingValues2.mo1048calculateLeftPaddingu2uoSUM(lazyLayoutMeasureScope.getLayoutDirection()));
                                } else {
                                    i4 = lazyLayoutMeasureScope.mo743roundToPx0680j_4(PaddingKt.calculateStartPadding(paddingValues2, lazyLayoutMeasureScope.getLayoutDirection()));
                                }
                                boolean z19 = z1622;
                                PaddingValues paddingValues3 = paddingValues;
                                if (z19) {
                                    i5 = lazyLayoutMeasureScope.mo743roundToPx0680j_4(paddingValues3.mo1049calculateRightPaddingu2uoSUM(lazyLayoutMeasureScope.getLayoutDirection()));
                                } else {
                                    i5 = lazyLayoutMeasureScope.mo743roundToPx0680j_4(PaddingKt.calculateEndPadding(paddingValues3, lazyLayoutMeasureScope.getLayoutDirection()));
                                }
                                int i7 = lazyLayoutMeasureScope.mo743roundToPx0680j_4(paddingValues.getTop());
                                int i8 = lazyLayoutMeasureScope.mo743roundToPx0680j_4(paddingValues.getBottom());
                                final int i9 = i7 + i8;
                                final int i10 = i4 + i5;
                                boolean z20 = z1622;
                                int i11 = z20 ? i9 : i10;
                                if (z20 && !z) {
                                    i6 = i7;
                                } else if (z20 && z) {
                                    i6 = i8;
                                } else {
                                    i6 = (z20 || z) ? i5 : i4;
                                }
                                final int i12 = i11 - i6;
                                final long m7349offsetNN6EwU = ConstraintsKt.m7349offsetNN6EwU(j, -i10, -i9);
                                final LazyListItemProvider invoke = function0.invoke();
                                invoke.getItemScope().setMaxSize(Constraints.m7330getMaxWidthimpl(m7349offsetNN6EwU), Constraints.m7329getMaxHeightimpl(m7349offsetNN6EwU));
                                if (z1622) {
                                    Arrangement.Vertical vertical7 = vertical522;
                                    if (vertical7 != null) {
                                        spacing = vertical7.getSpacing();
                                    } else {
                                        InlineClassHelperKt.throwIllegalArgumentExceptionForNullCheck("null verticalArrangement when isVertical == true");
                                        throw new KotlinNothingValueException();
                                    }
                                } else {
                                    Arrangement.Horizontal horizontal7 = horizontal522;
                                    if (horizontal7 != null) {
                                        spacing = horizontal7.getSpacing();
                                    } else {
                                        InlineClassHelperKt.throwIllegalArgumentExceptionForNullCheck("null horizontalAlignment when isVertical == false");
                                        throw new KotlinNothingValueException();
                                    }
                                }
                                final int i13 = lazyLayoutMeasureScope.mo743roundToPx0680j_4(spacing);
                                final int itemCount = invoke.getItemCount();
                                if (z1622) {
                                    m7330getMaxWidthimpl = Constraints.m7329getMaxHeightimpl(j) - i9;
                                } else {
                                    m7330getMaxWidthimpl = Constraints.m7330getMaxWidthimpl(j) - i10;
                                }
                                int i14 = m7330getMaxWidthimpl;
                                if (z && i14 <= 0) {
                                    boolean z21 = z1622;
                                    if (!z21) {
                                        i4 += i14;
                                    }
                                    if (z21) {
                                        i7 += i14;
                                    }
                                    m7499constructorimpl = IntOffset.m7499constructorimpl((i7 & 4294967295L) | (i4 << 32));
                                } else {
                                    m7499constructorimpl = IntOffset.m7499constructorimpl((i7 & 4294967295L) | (i4 << 32));
                                }
                                final boolean z22 = z1622;
                                final Alignment.Horizontal horizontal8 = horizontal622;
                                final long j2 = m7499constructorimpl;
                                final Alignment.Vertical vertical8 = vertical622;
                                final boolean z23 = z;
                                final LazyListState lazyListState2 = LazyListState.this;
                                LazyListMeasuredItemProvider lazyListMeasuredItemProvider = new LazyListMeasuredItemProvider(m7349offsetNN6EwU, z22, invoke, lazyLayoutMeasureScope, itemCount, i13, horizontal8, vertical8, z23, i6, i12, j2, lazyListState2) { // from class: androidx.compose.foundation.lazy.LazyListKt$rememberLazyListMeasurePolicy$1$1$measuredItemProvider$1
                                    final /* synthetic */ int $afterContentPadding;
                                    final /* synthetic */ int $beforeContentPadding;
                                    final /* synthetic */ Alignment.Horizontal $horizontalAlignment;
                                    final /* synthetic */ boolean $isVertical;
                                    final /* synthetic */ int $itemsCount;
                                    final /* synthetic */ boolean $reverseLayout;
                                    final /* synthetic */ int $spaceBetweenItems;
                                    final /* synthetic */ LazyListState $state;
                                    final /* synthetic */ LazyLayoutMeasureScope $this_null;
                                    final /* synthetic */ Alignment.Vertical $verticalAlignment;
                                    final /* synthetic */ long $visualItemOffset;

                                    {
                                        this.$isVertical = z22;
                                        this.$this_null = lazyLayoutMeasureScope;
                                        this.$itemsCount = itemCount;
                                        this.$spaceBetweenItems = i13;
                                        this.$horizontalAlignment = horizontal8;
                                        this.$verticalAlignment = vertical8;
                                        this.$reverseLayout = z23;
                                        this.$beforeContentPadding = i6;
                                        this.$afterContentPadding = i12;
                                        this.$visualItemOffset = j2;
                                        this.$state = lazyListState2;
                                    }

                                    @Override // androidx.compose.foundation.lazy.LazyListMeasuredItemProvider
                                    /* renamed from: createItem-X9ElhV4, reason: not valid java name */
                                    public LazyListMeasuredItem mo1203createItemX9ElhV4(int index, Object key, Object contentType, List<? extends Placeable> placeables, long constraints) {
                                        return new LazyListMeasuredItem(index, placeables, this.$isVertical, this.$horizontalAlignment, this.$verticalAlignment, this.$this_null.getLayoutDirection(), this.$reverseLayout, this.$beforeContentPadding, this.$afterContentPadding, index == this.$itemsCount + (-1) ? 0 : this.$spaceBetweenItems, this.$visualItemOffset, key, contentType, this.$state.getItemAnimator$foundation_release(), constraints, null);
                                    }
                                };
                                Snapshot.Companion companion = Snapshot.INSTANCE;
                                LazyListState lazyListState3 = LazyListState.this;
                                Snapshot currentThreadSnapshot = companion.getCurrentThreadSnapshot();
                                Function1<Object, Unit> readObserver = currentThreadSnapshot != null ? currentThreadSnapshot.getReadObserver() : null;
                                Snapshot makeCurrentNonObservable = companion.makeCurrentNonObservable(currentThreadSnapshot);
                                try {
                                    int updateScrollPositionIfTheFirstItemWasMoved$foundation_release = lazyListState3.updateScrollPositionIfTheFirstItemWasMoved$foundation_release(invoke, lazyListState3.getFirstVisibleItemIndex());
                                    int firstVisibleItemScrollOffset = lazyListState3.getFirstVisibleItemScrollOffset();
                                    Unit unit = Unit.INSTANCE;
                                    companion.restoreNonObservable(currentThreadSnapshot, makeCurrentNonObservable, readObserver);
                                    List<Integer> calculateLazyLayoutPinnedIndices = LazyLayoutBeyondBoundsStateKt.calculateLazyLayoutPinnedIndices(invoke, LazyListState.this.getPinnedItems(), LazyListState.this.getBeyondBoundsInfo());
                                    if (lazyLayoutMeasureScope.isLookingAhead() || !z17) {
                                        scrollToBeConsumed = LazyListState.this.getScrollToBeConsumed();
                                    } else {
                                        scrollToBeConsumed = LazyListState.this.getScrollDeltaBetweenPasses$foundation_release();
                                    }
                                    LazyListMeasureResult m1207measureLazyListLCrQqZ4 = LazyListMeasureKt.m1207measureLazyListLCrQqZ4(itemCount, lazyListMeasuredItemProvider, i14, i6, i12, i13, updateScrollPositionIfTheFirstItemWasMoved$foundation_release, firstVisibleItemScrollOffset, scrollToBeConsumed, m7349offsetNN6EwU, z1622, vertical522, horizontal522, z, lazyLayoutMeasureScope, LazyListState.this.getItemAnimator$foundation_release(), i, calculateLazyLayoutPinnedIndices, z17, lazyLayoutMeasureScope.isLookingAhead(), LazyListState.this.getApproachLayoutInfo(), coroutineScope, LazyListState.this.m1218getPlacementScopeInvalidatorzYiylxw$foundation_release(), graphicsContext, stickyItemsPlacement322, new Function3<Integer, Integer, Function1<? super Placeable.PlacementScope, ? extends Unit>, MeasureResult>() { // from class: androidx.compose.foundation.lazy.LazyListKt$rememberLazyListMeasurePolicy$1$1$measureResult$1
                                        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                                        {
                                            super(3);
                                        }

                                        @Override // kotlin.jvm.functions.Function3
                                        public /* bridge */ /* synthetic */ MeasureResult invoke(Integer num, Integer num2, Function1<? super Placeable.PlacementScope, ? extends Unit> function1) {
                                            return invoke(num.intValue(), num2.intValue(), (Function1<? super Placeable.PlacementScope, Unit>) function1);
                                        }

                                        public final MeasureResult invoke(int i15, int i16, Function1<? super Placeable.PlacementScope, Unit> function1) {
                                            return LazyLayoutMeasureScope.this.layout(ConstraintsKt.m7347constrainWidthK40F9xA(j, i15 + i10), ConstraintsKt.m7346constrainHeightK40F9xA(j, i16 + i9), MapsKt.emptyMap(), function1);
                                        }
                                    });
                                    LazyListState.applyMeasureResult$foundation_release$default(LazyListState.this, m1207measureLazyListLCrQqZ4, lazyLayoutMeasureScope.isLookingAhead(), false, 4, null);
                                    return m1207measureLazyListLCrQqZ4;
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
                    z7 = true;
                    boolean z152 = z14 | z7;
                    if (((1879048192 & i2) ^ 805306368) > 536870912) {
                    }
                    if ((i2 & 805306368) != 536870912) {
                    }
                    z8 = true;
                    boolean changed22 = z152 | z8 | composer.changed(graphicsContext);
                    if (((i3 & 896) ^ AndroidBinXmlParser.Chunk.RES_XML_TYPE_RESOURCE_MAP) <= 256) {
                    }
                    if ((i3 & AndroidBinXmlParser.Chunk.RES_XML_TYPE_RESOURCE_MAP) != 256) {
                    }
                    z9 = true;
                    z10 = changed22 | z9;
                    rememberedValue = composer.rememberedValue();
                    if (!z10) {
                    }
                    final Arrangement.Vertical vertical5222 = vertical4;
                    final Arrangement.Horizontal horizontal5222 = horizontal4;
                    final StickyItemsPlacement stickyItemsPlacement3222 = stickyItemsPlacement2;
                    final Alignment.Horizontal horizontal6222 = horizontal3;
                    final Alignment.Vertical vertical6222 = vertical3;
                    final boolean z16222 = z3;
                    rememberedValue = (Function2) new Function2<LazyLayoutMeasureScope, Constraints, LazyListMeasureResult>() { // from class: androidx.compose.foundation.lazy.LazyListKt$rememberLazyListMeasurePolicy$1$1
                        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                        /* JADX WARN: Multi-variable type inference failed */
                        {
                            super(2);
                        }

                        @Override // kotlin.jvm.functions.Function2
                        public /* bridge */ /* synthetic */ LazyListMeasureResult invoke(LazyLayoutMeasureScope lazyLayoutMeasureScope, Constraints constraints) {
                            return m1202invoke0kLqBqw(lazyLayoutMeasureScope, constraints.getValue());
                        }

                        /* renamed from: invoke-0kLqBqw, reason: not valid java name */
                        public final LazyListMeasureResult m1202invoke0kLqBqw(final LazyLayoutMeasureScope lazyLayoutMeasureScope, final long j) {
                            int i4;
                            int i5;
                            final int i6;
                            float spacing;
                            int m7330getMaxWidthimpl;
                            long m7499constructorimpl;
                            float scrollToBeConsumed;
                            ObservableScopeInvalidator.m1277attachToScopeimpl(LazyListState.this.m1217getMeasurementScopeInvalidatorzYiylxw$foundation_release());
                            boolean z17 = LazyListState.this.getHasLookaheadOccurred() || lazyLayoutMeasureScope.isLookingAhead();
                            CheckScrollableContainerConstraintsKt.m635checkScrollableContainerConstraintsK40F9xA(j, z16222 ? Orientation.Vertical : Orientation.Horizontal);
                            boolean z18 = z16222;
                            PaddingValues paddingValues2 = paddingValues;
                            if (z18) {
                                i4 = lazyLayoutMeasureScope.mo743roundToPx0680j_4(paddingValues2.mo1048calculateLeftPaddingu2uoSUM(lazyLayoutMeasureScope.getLayoutDirection()));
                            } else {
                                i4 = lazyLayoutMeasureScope.mo743roundToPx0680j_4(PaddingKt.calculateStartPadding(paddingValues2, lazyLayoutMeasureScope.getLayoutDirection()));
                            }
                            boolean z19 = z16222;
                            PaddingValues paddingValues3 = paddingValues;
                            if (z19) {
                                i5 = lazyLayoutMeasureScope.mo743roundToPx0680j_4(paddingValues3.mo1049calculateRightPaddingu2uoSUM(lazyLayoutMeasureScope.getLayoutDirection()));
                            } else {
                                i5 = lazyLayoutMeasureScope.mo743roundToPx0680j_4(PaddingKt.calculateEndPadding(paddingValues3, lazyLayoutMeasureScope.getLayoutDirection()));
                            }
                            int i7 = lazyLayoutMeasureScope.mo743roundToPx0680j_4(paddingValues.getTop());
                            int i8 = lazyLayoutMeasureScope.mo743roundToPx0680j_4(paddingValues.getBottom());
                            final int i9 = i7 + i8;
                            final int i10 = i4 + i5;
                            boolean z20 = z16222;
                            int i11 = z20 ? i9 : i10;
                            if (z20 && !z) {
                                i6 = i7;
                            } else if (z20 && z) {
                                i6 = i8;
                            } else {
                                i6 = (z20 || z) ? i5 : i4;
                            }
                            final int i12 = i11 - i6;
                            final long m7349offsetNN6EwU = ConstraintsKt.m7349offsetNN6EwU(j, -i10, -i9);
                            final LazyListItemProvider invoke = function0.invoke();
                            invoke.getItemScope().setMaxSize(Constraints.m7330getMaxWidthimpl(m7349offsetNN6EwU), Constraints.m7329getMaxHeightimpl(m7349offsetNN6EwU));
                            if (z16222) {
                                Arrangement.Vertical vertical7 = vertical5222;
                                if (vertical7 != null) {
                                    spacing = vertical7.getSpacing();
                                } else {
                                    InlineClassHelperKt.throwIllegalArgumentExceptionForNullCheck("null verticalArrangement when isVertical == true");
                                    throw new KotlinNothingValueException();
                                }
                            } else {
                                Arrangement.Horizontal horizontal7 = horizontal5222;
                                if (horizontal7 != null) {
                                    spacing = horizontal7.getSpacing();
                                } else {
                                    InlineClassHelperKt.throwIllegalArgumentExceptionForNullCheck("null horizontalAlignment when isVertical == false");
                                    throw new KotlinNothingValueException();
                                }
                            }
                            final int i13 = lazyLayoutMeasureScope.mo743roundToPx0680j_4(spacing);
                            final int itemCount = invoke.getItemCount();
                            if (z16222) {
                                m7330getMaxWidthimpl = Constraints.m7329getMaxHeightimpl(j) - i9;
                            } else {
                                m7330getMaxWidthimpl = Constraints.m7330getMaxWidthimpl(j) - i10;
                            }
                            int i14 = m7330getMaxWidthimpl;
                            if (z && i14 <= 0) {
                                boolean z21 = z16222;
                                if (!z21) {
                                    i4 += i14;
                                }
                                if (z21) {
                                    i7 += i14;
                                }
                                m7499constructorimpl = IntOffset.m7499constructorimpl((i7 & 4294967295L) | (i4 << 32));
                            } else {
                                m7499constructorimpl = IntOffset.m7499constructorimpl((i7 & 4294967295L) | (i4 << 32));
                            }
                            final boolean z22 = z16222;
                            final Alignment.Horizontal horizontal8 = horizontal6222;
                            final long j2 = m7499constructorimpl;
                            final Alignment.Vertical vertical8 = vertical6222;
                            final boolean z23 = z;
                            final LazyListState lazyListState2 = LazyListState.this;
                            LazyListMeasuredItemProvider lazyListMeasuredItemProvider = new LazyListMeasuredItemProvider(m7349offsetNN6EwU, z22, invoke, lazyLayoutMeasureScope, itemCount, i13, horizontal8, vertical8, z23, i6, i12, j2, lazyListState2) { // from class: androidx.compose.foundation.lazy.LazyListKt$rememberLazyListMeasurePolicy$1$1$measuredItemProvider$1
                                final /* synthetic */ int $afterContentPadding;
                                final /* synthetic */ int $beforeContentPadding;
                                final /* synthetic */ Alignment.Horizontal $horizontalAlignment;
                                final /* synthetic */ boolean $isVertical;
                                final /* synthetic */ int $itemsCount;
                                final /* synthetic */ boolean $reverseLayout;
                                final /* synthetic */ int $spaceBetweenItems;
                                final /* synthetic */ LazyListState $state;
                                final /* synthetic */ LazyLayoutMeasureScope $this_null;
                                final /* synthetic */ Alignment.Vertical $verticalAlignment;
                                final /* synthetic */ long $visualItemOffset;

                                {
                                    this.$isVertical = z22;
                                    this.$this_null = lazyLayoutMeasureScope;
                                    this.$itemsCount = itemCount;
                                    this.$spaceBetweenItems = i13;
                                    this.$horizontalAlignment = horizontal8;
                                    this.$verticalAlignment = vertical8;
                                    this.$reverseLayout = z23;
                                    this.$beforeContentPadding = i6;
                                    this.$afterContentPadding = i12;
                                    this.$visualItemOffset = j2;
                                    this.$state = lazyListState2;
                                }

                                @Override // androidx.compose.foundation.lazy.LazyListMeasuredItemProvider
                                /* renamed from: createItem-X9ElhV4, reason: not valid java name */
                                public LazyListMeasuredItem mo1203createItemX9ElhV4(int index, Object key, Object contentType, List<? extends Placeable> placeables, long constraints) {
                                    return new LazyListMeasuredItem(index, placeables, this.$isVertical, this.$horizontalAlignment, this.$verticalAlignment, this.$this_null.getLayoutDirection(), this.$reverseLayout, this.$beforeContentPadding, this.$afterContentPadding, index == this.$itemsCount + (-1) ? 0 : this.$spaceBetweenItems, this.$visualItemOffset, key, contentType, this.$state.getItemAnimator$foundation_release(), constraints, null);
                                }
                            };
                            Snapshot.Companion companion = Snapshot.INSTANCE;
                            LazyListState lazyListState3 = LazyListState.this;
                            Snapshot currentThreadSnapshot = companion.getCurrentThreadSnapshot();
                            Function1<Object, Unit> readObserver = currentThreadSnapshot != null ? currentThreadSnapshot.getReadObserver() : null;
                            Snapshot makeCurrentNonObservable = companion.makeCurrentNonObservable(currentThreadSnapshot);
                            try {
                                int updateScrollPositionIfTheFirstItemWasMoved$foundation_release = lazyListState3.updateScrollPositionIfTheFirstItemWasMoved$foundation_release(invoke, lazyListState3.getFirstVisibleItemIndex());
                                int firstVisibleItemScrollOffset = lazyListState3.getFirstVisibleItemScrollOffset();
                                Unit unit = Unit.INSTANCE;
                                companion.restoreNonObservable(currentThreadSnapshot, makeCurrentNonObservable, readObserver);
                                List<Integer> calculateLazyLayoutPinnedIndices = LazyLayoutBeyondBoundsStateKt.calculateLazyLayoutPinnedIndices(invoke, LazyListState.this.getPinnedItems(), LazyListState.this.getBeyondBoundsInfo());
                                if (lazyLayoutMeasureScope.isLookingAhead() || !z17) {
                                    scrollToBeConsumed = LazyListState.this.getScrollToBeConsumed();
                                } else {
                                    scrollToBeConsumed = LazyListState.this.getScrollDeltaBetweenPasses$foundation_release();
                                }
                                LazyListMeasureResult m1207measureLazyListLCrQqZ4 = LazyListMeasureKt.m1207measureLazyListLCrQqZ4(itemCount, lazyListMeasuredItemProvider, i14, i6, i12, i13, updateScrollPositionIfTheFirstItemWasMoved$foundation_release, firstVisibleItemScrollOffset, scrollToBeConsumed, m7349offsetNN6EwU, z16222, vertical5222, horizontal5222, z, lazyLayoutMeasureScope, LazyListState.this.getItemAnimator$foundation_release(), i, calculateLazyLayoutPinnedIndices, z17, lazyLayoutMeasureScope.isLookingAhead(), LazyListState.this.getApproachLayoutInfo(), coroutineScope, LazyListState.this.m1218getPlacementScopeInvalidatorzYiylxw$foundation_release(), graphicsContext, stickyItemsPlacement3222, new Function3<Integer, Integer, Function1<? super Placeable.PlacementScope, ? extends Unit>, MeasureResult>() { // from class: androidx.compose.foundation.lazy.LazyListKt$rememberLazyListMeasurePolicy$1$1$measureResult$1
                                    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                                    {
                                        super(3);
                                    }

                                    @Override // kotlin.jvm.functions.Function3
                                    public /* bridge */ /* synthetic */ MeasureResult invoke(Integer num, Integer num2, Function1<? super Placeable.PlacementScope, ? extends Unit> function1) {
                                        return invoke(num.intValue(), num2.intValue(), (Function1<? super Placeable.PlacementScope, Unit>) function1);
                                    }

                                    public final MeasureResult invoke(int i15, int i16, Function1<? super Placeable.PlacementScope, Unit> function1) {
                                        return LazyLayoutMeasureScope.this.layout(ConstraintsKt.m7347constrainWidthK40F9xA(j, i15 + i10), ConstraintsKt.m7346constrainHeightK40F9xA(j, i16 + i9), MapsKt.emptyMap(), function1);
                                    }
                                });
                                LazyListState.applyMeasureResult$foundation_release$default(LazyListState.this, m1207measureLazyListLCrQqZ4, lazyLayoutMeasureScope.isLookingAhead(), false, 4, null);
                                return m1207measureLazyListLCrQqZ4;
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
                z6 = true;
                boolean z142 = z13 | z6;
                if (((234881024 & i2) ^ 100663296) <= 67108864) {
                }
                if ((100663296 & i2) != 67108864) {
                }
                z7 = true;
                boolean z1522 = z142 | z7;
                if (((1879048192 & i2) ^ 805306368) > 536870912) {
                }
                if ((i2 & 805306368) != 536870912) {
                }
                z8 = true;
                boolean changed222 = z1522 | z8 | composer.changed(graphicsContext);
                if (((i3 & 896) ^ AndroidBinXmlParser.Chunk.RES_XML_TYPE_RESOURCE_MAP) <= 256) {
                }
                if ((i3 & AndroidBinXmlParser.Chunk.RES_XML_TYPE_RESOURCE_MAP) != 256) {
                }
                z9 = true;
                z10 = changed222 | z9;
                rememberedValue = composer.rememberedValue();
                if (!z10) {
                }
                final Arrangement.Vertical vertical52222 = vertical4;
                final Arrangement.Horizontal horizontal52222 = horizontal4;
                final StickyItemsPlacement stickyItemsPlacement32222 = stickyItemsPlacement2;
                final Alignment.Horizontal horizontal62222 = horizontal3;
                final Alignment.Vertical vertical62222 = vertical3;
                final boolean z162222 = z3;
                rememberedValue = (Function2) new Function2<LazyLayoutMeasureScope, Constraints, LazyListMeasureResult>() { // from class: androidx.compose.foundation.lazy.LazyListKt$rememberLazyListMeasurePolicy$1$1
                    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                    /* JADX WARN: Multi-variable type inference failed */
                    {
                        super(2);
                    }

                    @Override // kotlin.jvm.functions.Function2
                    public /* bridge */ /* synthetic */ LazyListMeasureResult invoke(LazyLayoutMeasureScope lazyLayoutMeasureScope, Constraints constraints) {
                        return m1202invoke0kLqBqw(lazyLayoutMeasureScope, constraints.getValue());
                    }

                    /* renamed from: invoke-0kLqBqw, reason: not valid java name */
                    public final LazyListMeasureResult m1202invoke0kLqBqw(final LazyLayoutMeasureScope lazyLayoutMeasureScope, final long j) {
                        int i4;
                        int i5;
                        final int i6;
                        float spacing;
                        int m7330getMaxWidthimpl;
                        long m7499constructorimpl;
                        float scrollToBeConsumed;
                        ObservableScopeInvalidator.m1277attachToScopeimpl(LazyListState.this.m1217getMeasurementScopeInvalidatorzYiylxw$foundation_release());
                        boolean z17 = LazyListState.this.getHasLookaheadOccurred() || lazyLayoutMeasureScope.isLookingAhead();
                        CheckScrollableContainerConstraintsKt.m635checkScrollableContainerConstraintsK40F9xA(j, z162222 ? Orientation.Vertical : Orientation.Horizontal);
                        boolean z18 = z162222;
                        PaddingValues paddingValues2 = paddingValues;
                        if (z18) {
                            i4 = lazyLayoutMeasureScope.mo743roundToPx0680j_4(paddingValues2.mo1048calculateLeftPaddingu2uoSUM(lazyLayoutMeasureScope.getLayoutDirection()));
                        } else {
                            i4 = lazyLayoutMeasureScope.mo743roundToPx0680j_4(PaddingKt.calculateStartPadding(paddingValues2, lazyLayoutMeasureScope.getLayoutDirection()));
                        }
                        boolean z19 = z162222;
                        PaddingValues paddingValues3 = paddingValues;
                        if (z19) {
                            i5 = lazyLayoutMeasureScope.mo743roundToPx0680j_4(paddingValues3.mo1049calculateRightPaddingu2uoSUM(lazyLayoutMeasureScope.getLayoutDirection()));
                        } else {
                            i5 = lazyLayoutMeasureScope.mo743roundToPx0680j_4(PaddingKt.calculateEndPadding(paddingValues3, lazyLayoutMeasureScope.getLayoutDirection()));
                        }
                        int i7 = lazyLayoutMeasureScope.mo743roundToPx0680j_4(paddingValues.getTop());
                        int i8 = lazyLayoutMeasureScope.mo743roundToPx0680j_4(paddingValues.getBottom());
                        final int i9 = i7 + i8;
                        final int i10 = i4 + i5;
                        boolean z20 = z162222;
                        int i11 = z20 ? i9 : i10;
                        if (z20 && !z) {
                            i6 = i7;
                        } else if (z20 && z) {
                            i6 = i8;
                        } else {
                            i6 = (z20 || z) ? i5 : i4;
                        }
                        final int i12 = i11 - i6;
                        final long m7349offsetNN6EwU = ConstraintsKt.m7349offsetNN6EwU(j, -i10, -i9);
                        final LazyListItemProvider invoke = function0.invoke();
                        invoke.getItemScope().setMaxSize(Constraints.m7330getMaxWidthimpl(m7349offsetNN6EwU), Constraints.m7329getMaxHeightimpl(m7349offsetNN6EwU));
                        if (z162222) {
                            Arrangement.Vertical vertical7 = vertical52222;
                            if (vertical7 != null) {
                                spacing = vertical7.getSpacing();
                            } else {
                                InlineClassHelperKt.throwIllegalArgumentExceptionForNullCheck("null verticalArrangement when isVertical == true");
                                throw new KotlinNothingValueException();
                            }
                        } else {
                            Arrangement.Horizontal horizontal7 = horizontal52222;
                            if (horizontal7 != null) {
                                spacing = horizontal7.getSpacing();
                            } else {
                                InlineClassHelperKt.throwIllegalArgumentExceptionForNullCheck("null horizontalAlignment when isVertical == false");
                                throw new KotlinNothingValueException();
                            }
                        }
                        final int i13 = lazyLayoutMeasureScope.mo743roundToPx0680j_4(spacing);
                        final int itemCount = invoke.getItemCount();
                        if (z162222) {
                            m7330getMaxWidthimpl = Constraints.m7329getMaxHeightimpl(j) - i9;
                        } else {
                            m7330getMaxWidthimpl = Constraints.m7330getMaxWidthimpl(j) - i10;
                        }
                        int i14 = m7330getMaxWidthimpl;
                        if (z && i14 <= 0) {
                            boolean z21 = z162222;
                            if (!z21) {
                                i4 += i14;
                            }
                            if (z21) {
                                i7 += i14;
                            }
                            m7499constructorimpl = IntOffset.m7499constructorimpl((i7 & 4294967295L) | (i4 << 32));
                        } else {
                            m7499constructorimpl = IntOffset.m7499constructorimpl((i7 & 4294967295L) | (i4 << 32));
                        }
                        final boolean z22 = z162222;
                        final Alignment.Horizontal horizontal8 = horizontal62222;
                        final long j2 = m7499constructorimpl;
                        final Alignment.Vertical vertical8 = vertical62222;
                        final boolean z23 = z;
                        final LazyListState lazyListState2 = LazyListState.this;
                        LazyListMeasuredItemProvider lazyListMeasuredItemProvider = new LazyListMeasuredItemProvider(m7349offsetNN6EwU, z22, invoke, lazyLayoutMeasureScope, itemCount, i13, horizontal8, vertical8, z23, i6, i12, j2, lazyListState2) { // from class: androidx.compose.foundation.lazy.LazyListKt$rememberLazyListMeasurePolicy$1$1$measuredItemProvider$1
                            final /* synthetic */ int $afterContentPadding;
                            final /* synthetic */ int $beforeContentPadding;
                            final /* synthetic */ Alignment.Horizontal $horizontalAlignment;
                            final /* synthetic */ boolean $isVertical;
                            final /* synthetic */ int $itemsCount;
                            final /* synthetic */ boolean $reverseLayout;
                            final /* synthetic */ int $spaceBetweenItems;
                            final /* synthetic */ LazyListState $state;
                            final /* synthetic */ LazyLayoutMeasureScope $this_null;
                            final /* synthetic */ Alignment.Vertical $verticalAlignment;
                            final /* synthetic */ long $visualItemOffset;

                            {
                                this.$isVertical = z22;
                                this.$this_null = lazyLayoutMeasureScope;
                                this.$itemsCount = itemCount;
                                this.$spaceBetweenItems = i13;
                                this.$horizontalAlignment = horizontal8;
                                this.$verticalAlignment = vertical8;
                                this.$reverseLayout = z23;
                                this.$beforeContentPadding = i6;
                                this.$afterContentPadding = i12;
                                this.$visualItemOffset = j2;
                                this.$state = lazyListState2;
                            }

                            @Override // androidx.compose.foundation.lazy.LazyListMeasuredItemProvider
                            /* renamed from: createItem-X9ElhV4, reason: not valid java name */
                            public LazyListMeasuredItem mo1203createItemX9ElhV4(int index, Object key, Object contentType, List<? extends Placeable> placeables, long constraints) {
                                return new LazyListMeasuredItem(index, placeables, this.$isVertical, this.$horizontalAlignment, this.$verticalAlignment, this.$this_null.getLayoutDirection(), this.$reverseLayout, this.$beforeContentPadding, this.$afterContentPadding, index == this.$itemsCount + (-1) ? 0 : this.$spaceBetweenItems, this.$visualItemOffset, key, contentType, this.$state.getItemAnimator$foundation_release(), constraints, null);
                            }
                        };
                        Snapshot.Companion companion = Snapshot.INSTANCE;
                        LazyListState lazyListState3 = LazyListState.this;
                        Snapshot currentThreadSnapshot = companion.getCurrentThreadSnapshot();
                        Function1<Object, Unit> readObserver = currentThreadSnapshot != null ? currentThreadSnapshot.getReadObserver() : null;
                        Snapshot makeCurrentNonObservable = companion.makeCurrentNonObservable(currentThreadSnapshot);
                        try {
                            int updateScrollPositionIfTheFirstItemWasMoved$foundation_release = lazyListState3.updateScrollPositionIfTheFirstItemWasMoved$foundation_release(invoke, lazyListState3.getFirstVisibleItemIndex());
                            int firstVisibleItemScrollOffset = lazyListState3.getFirstVisibleItemScrollOffset();
                            Unit unit = Unit.INSTANCE;
                            companion.restoreNonObservable(currentThreadSnapshot, makeCurrentNonObservable, readObserver);
                            List<Integer> calculateLazyLayoutPinnedIndices = LazyLayoutBeyondBoundsStateKt.calculateLazyLayoutPinnedIndices(invoke, LazyListState.this.getPinnedItems(), LazyListState.this.getBeyondBoundsInfo());
                            if (lazyLayoutMeasureScope.isLookingAhead() || !z17) {
                                scrollToBeConsumed = LazyListState.this.getScrollToBeConsumed();
                            } else {
                                scrollToBeConsumed = LazyListState.this.getScrollDeltaBetweenPasses$foundation_release();
                            }
                            LazyListMeasureResult m1207measureLazyListLCrQqZ4 = LazyListMeasureKt.m1207measureLazyListLCrQqZ4(itemCount, lazyListMeasuredItemProvider, i14, i6, i12, i13, updateScrollPositionIfTheFirstItemWasMoved$foundation_release, firstVisibleItemScrollOffset, scrollToBeConsumed, m7349offsetNN6EwU, z162222, vertical52222, horizontal52222, z, lazyLayoutMeasureScope, LazyListState.this.getItemAnimator$foundation_release(), i, calculateLazyLayoutPinnedIndices, z17, lazyLayoutMeasureScope.isLookingAhead(), LazyListState.this.getApproachLayoutInfo(), coroutineScope, LazyListState.this.m1218getPlacementScopeInvalidatorzYiylxw$foundation_release(), graphicsContext, stickyItemsPlacement32222, new Function3<Integer, Integer, Function1<? super Placeable.PlacementScope, ? extends Unit>, MeasureResult>() { // from class: androidx.compose.foundation.lazy.LazyListKt$rememberLazyListMeasurePolicy$1$1$measureResult$1
                                /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                                {
                                    super(3);
                                }

                                @Override // kotlin.jvm.functions.Function3
                                public /* bridge */ /* synthetic */ MeasureResult invoke(Integer num, Integer num2, Function1<? super Placeable.PlacementScope, ? extends Unit> function1) {
                                    return invoke(num.intValue(), num2.intValue(), (Function1<? super Placeable.PlacementScope, Unit>) function1);
                                }

                                public final MeasureResult invoke(int i15, int i16, Function1<? super Placeable.PlacementScope, Unit> function1) {
                                    return LazyLayoutMeasureScope.this.layout(ConstraintsKt.m7347constrainWidthK40F9xA(j, i15 + i10), ConstraintsKt.m7346constrainHeightK40F9xA(j, i16 + i9), MapsKt.emptyMap(), function1);
                                }
                            });
                            LazyListState.applyMeasureResult$foundation_release$default(LazyListState.this, m1207measureLazyListLCrQqZ4, lazyLayoutMeasureScope.isLookingAhead(), false, 4, null);
                            return m1207measureLazyListLCrQqZ4;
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
            z5 = true;
            boolean z132 = z12 | z5;
            if (((29360128 & i2) ^ 12582912) > 8388608) {
            }
            if ((12582912 & i2) != 8388608) {
            }
            z6 = true;
            boolean z1422 = z132 | z6;
            if (((234881024 & i2) ^ 100663296) <= 67108864) {
            }
            if ((100663296 & i2) != 67108864) {
            }
            z7 = true;
            boolean z15222 = z1422 | z7;
            if (((1879048192 & i2) ^ 805306368) > 536870912) {
            }
            if ((i2 & 805306368) != 536870912) {
            }
            z8 = true;
            boolean changed2222 = z15222 | z8 | composer.changed(graphicsContext);
            if (((i3 & 896) ^ AndroidBinXmlParser.Chunk.RES_XML_TYPE_RESOURCE_MAP) <= 256) {
            }
            if ((i3 & AndroidBinXmlParser.Chunk.RES_XML_TYPE_RESOURCE_MAP) != 256) {
            }
            z9 = true;
            z10 = changed2222 | z9;
            rememberedValue = composer.rememberedValue();
            if (!z10) {
            }
            final Arrangement.Vertical vertical522222 = vertical4;
            final Arrangement.Horizontal horizontal522222 = horizontal4;
            final StickyItemsPlacement stickyItemsPlacement322222 = stickyItemsPlacement2;
            final Alignment.Horizontal horizontal622222 = horizontal3;
            final Alignment.Vertical vertical622222 = vertical3;
            final boolean z1622222 = z3;
            rememberedValue = (Function2) new Function2<LazyLayoutMeasureScope, Constraints, LazyListMeasureResult>() { // from class: androidx.compose.foundation.lazy.LazyListKt$rememberLazyListMeasurePolicy$1$1
                /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                /* JADX WARN: Multi-variable type inference failed */
                {
                    super(2);
                }

                @Override // kotlin.jvm.functions.Function2
                public /* bridge */ /* synthetic */ LazyListMeasureResult invoke(LazyLayoutMeasureScope lazyLayoutMeasureScope, Constraints constraints) {
                    return m1202invoke0kLqBqw(lazyLayoutMeasureScope, constraints.getValue());
                }

                /* renamed from: invoke-0kLqBqw, reason: not valid java name */
                public final LazyListMeasureResult m1202invoke0kLqBqw(final LazyLayoutMeasureScope lazyLayoutMeasureScope, final long j) {
                    int i4;
                    int i5;
                    final int i6;
                    float spacing;
                    int m7330getMaxWidthimpl;
                    long m7499constructorimpl;
                    float scrollToBeConsumed;
                    ObservableScopeInvalidator.m1277attachToScopeimpl(LazyListState.this.m1217getMeasurementScopeInvalidatorzYiylxw$foundation_release());
                    boolean z17 = LazyListState.this.getHasLookaheadOccurred() || lazyLayoutMeasureScope.isLookingAhead();
                    CheckScrollableContainerConstraintsKt.m635checkScrollableContainerConstraintsK40F9xA(j, z1622222 ? Orientation.Vertical : Orientation.Horizontal);
                    boolean z18 = z1622222;
                    PaddingValues paddingValues2 = paddingValues;
                    if (z18) {
                        i4 = lazyLayoutMeasureScope.mo743roundToPx0680j_4(paddingValues2.mo1048calculateLeftPaddingu2uoSUM(lazyLayoutMeasureScope.getLayoutDirection()));
                    } else {
                        i4 = lazyLayoutMeasureScope.mo743roundToPx0680j_4(PaddingKt.calculateStartPadding(paddingValues2, lazyLayoutMeasureScope.getLayoutDirection()));
                    }
                    boolean z19 = z1622222;
                    PaddingValues paddingValues3 = paddingValues;
                    if (z19) {
                        i5 = lazyLayoutMeasureScope.mo743roundToPx0680j_4(paddingValues3.mo1049calculateRightPaddingu2uoSUM(lazyLayoutMeasureScope.getLayoutDirection()));
                    } else {
                        i5 = lazyLayoutMeasureScope.mo743roundToPx0680j_4(PaddingKt.calculateEndPadding(paddingValues3, lazyLayoutMeasureScope.getLayoutDirection()));
                    }
                    int i7 = lazyLayoutMeasureScope.mo743roundToPx0680j_4(paddingValues.getTop());
                    int i8 = lazyLayoutMeasureScope.mo743roundToPx0680j_4(paddingValues.getBottom());
                    final int i9 = i7 + i8;
                    final int i10 = i4 + i5;
                    boolean z20 = z1622222;
                    int i11 = z20 ? i9 : i10;
                    if (z20 && !z) {
                        i6 = i7;
                    } else if (z20 && z) {
                        i6 = i8;
                    } else {
                        i6 = (z20 || z) ? i5 : i4;
                    }
                    final int i12 = i11 - i6;
                    final long m7349offsetNN6EwU = ConstraintsKt.m7349offsetNN6EwU(j, -i10, -i9);
                    final LazyListItemProvider invoke = function0.invoke();
                    invoke.getItemScope().setMaxSize(Constraints.m7330getMaxWidthimpl(m7349offsetNN6EwU), Constraints.m7329getMaxHeightimpl(m7349offsetNN6EwU));
                    if (z1622222) {
                        Arrangement.Vertical vertical7 = vertical522222;
                        if (vertical7 != null) {
                            spacing = vertical7.getSpacing();
                        } else {
                            InlineClassHelperKt.throwIllegalArgumentExceptionForNullCheck("null verticalArrangement when isVertical == true");
                            throw new KotlinNothingValueException();
                        }
                    } else {
                        Arrangement.Horizontal horizontal7 = horizontal522222;
                        if (horizontal7 != null) {
                            spacing = horizontal7.getSpacing();
                        } else {
                            InlineClassHelperKt.throwIllegalArgumentExceptionForNullCheck("null horizontalAlignment when isVertical == false");
                            throw new KotlinNothingValueException();
                        }
                    }
                    final int i13 = lazyLayoutMeasureScope.mo743roundToPx0680j_4(spacing);
                    final int itemCount = invoke.getItemCount();
                    if (z1622222) {
                        m7330getMaxWidthimpl = Constraints.m7329getMaxHeightimpl(j) - i9;
                    } else {
                        m7330getMaxWidthimpl = Constraints.m7330getMaxWidthimpl(j) - i10;
                    }
                    int i14 = m7330getMaxWidthimpl;
                    if (z && i14 <= 0) {
                        boolean z21 = z1622222;
                        if (!z21) {
                            i4 += i14;
                        }
                        if (z21) {
                            i7 += i14;
                        }
                        m7499constructorimpl = IntOffset.m7499constructorimpl((i7 & 4294967295L) | (i4 << 32));
                    } else {
                        m7499constructorimpl = IntOffset.m7499constructorimpl((i7 & 4294967295L) | (i4 << 32));
                    }
                    final boolean z22 = z1622222;
                    final Alignment.Horizontal horizontal8 = horizontal622222;
                    final long j2 = m7499constructorimpl;
                    final Alignment.Vertical vertical8 = vertical622222;
                    final boolean z23 = z;
                    final LazyListState lazyListState2 = LazyListState.this;
                    LazyListMeasuredItemProvider lazyListMeasuredItemProvider = new LazyListMeasuredItemProvider(m7349offsetNN6EwU, z22, invoke, lazyLayoutMeasureScope, itemCount, i13, horizontal8, vertical8, z23, i6, i12, j2, lazyListState2) { // from class: androidx.compose.foundation.lazy.LazyListKt$rememberLazyListMeasurePolicy$1$1$measuredItemProvider$1
                        final /* synthetic */ int $afterContentPadding;
                        final /* synthetic */ int $beforeContentPadding;
                        final /* synthetic */ Alignment.Horizontal $horizontalAlignment;
                        final /* synthetic */ boolean $isVertical;
                        final /* synthetic */ int $itemsCount;
                        final /* synthetic */ boolean $reverseLayout;
                        final /* synthetic */ int $spaceBetweenItems;
                        final /* synthetic */ LazyListState $state;
                        final /* synthetic */ LazyLayoutMeasureScope $this_null;
                        final /* synthetic */ Alignment.Vertical $verticalAlignment;
                        final /* synthetic */ long $visualItemOffset;

                        {
                            this.$isVertical = z22;
                            this.$this_null = lazyLayoutMeasureScope;
                            this.$itemsCount = itemCount;
                            this.$spaceBetweenItems = i13;
                            this.$horizontalAlignment = horizontal8;
                            this.$verticalAlignment = vertical8;
                            this.$reverseLayout = z23;
                            this.$beforeContentPadding = i6;
                            this.$afterContentPadding = i12;
                            this.$visualItemOffset = j2;
                            this.$state = lazyListState2;
                        }

                        @Override // androidx.compose.foundation.lazy.LazyListMeasuredItemProvider
                        /* renamed from: createItem-X9ElhV4, reason: not valid java name */
                        public LazyListMeasuredItem mo1203createItemX9ElhV4(int index, Object key, Object contentType, List<? extends Placeable> placeables, long constraints) {
                            return new LazyListMeasuredItem(index, placeables, this.$isVertical, this.$horizontalAlignment, this.$verticalAlignment, this.$this_null.getLayoutDirection(), this.$reverseLayout, this.$beforeContentPadding, this.$afterContentPadding, index == this.$itemsCount + (-1) ? 0 : this.$spaceBetweenItems, this.$visualItemOffset, key, contentType, this.$state.getItemAnimator$foundation_release(), constraints, null);
                        }
                    };
                    Snapshot.Companion companion = Snapshot.INSTANCE;
                    LazyListState lazyListState3 = LazyListState.this;
                    Snapshot currentThreadSnapshot = companion.getCurrentThreadSnapshot();
                    Function1<Object, Unit> readObserver = currentThreadSnapshot != null ? currentThreadSnapshot.getReadObserver() : null;
                    Snapshot makeCurrentNonObservable = companion.makeCurrentNonObservable(currentThreadSnapshot);
                    try {
                        int updateScrollPositionIfTheFirstItemWasMoved$foundation_release = lazyListState3.updateScrollPositionIfTheFirstItemWasMoved$foundation_release(invoke, lazyListState3.getFirstVisibleItemIndex());
                        int firstVisibleItemScrollOffset = lazyListState3.getFirstVisibleItemScrollOffset();
                        Unit unit = Unit.INSTANCE;
                        companion.restoreNonObservable(currentThreadSnapshot, makeCurrentNonObservable, readObserver);
                        List<Integer> calculateLazyLayoutPinnedIndices = LazyLayoutBeyondBoundsStateKt.calculateLazyLayoutPinnedIndices(invoke, LazyListState.this.getPinnedItems(), LazyListState.this.getBeyondBoundsInfo());
                        if (lazyLayoutMeasureScope.isLookingAhead() || !z17) {
                            scrollToBeConsumed = LazyListState.this.getScrollToBeConsumed();
                        } else {
                            scrollToBeConsumed = LazyListState.this.getScrollDeltaBetweenPasses$foundation_release();
                        }
                        LazyListMeasureResult m1207measureLazyListLCrQqZ4 = LazyListMeasureKt.m1207measureLazyListLCrQqZ4(itemCount, lazyListMeasuredItemProvider, i14, i6, i12, i13, updateScrollPositionIfTheFirstItemWasMoved$foundation_release, firstVisibleItemScrollOffset, scrollToBeConsumed, m7349offsetNN6EwU, z1622222, vertical522222, horizontal522222, z, lazyLayoutMeasureScope, LazyListState.this.getItemAnimator$foundation_release(), i, calculateLazyLayoutPinnedIndices, z17, lazyLayoutMeasureScope.isLookingAhead(), LazyListState.this.getApproachLayoutInfo(), coroutineScope, LazyListState.this.m1218getPlacementScopeInvalidatorzYiylxw$foundation_release(), graphicsContext, stickyItemsPlacement322222, new Function3<Integer, Integer, Function1<? super Placeable.PlacementScope, ? extends Unit>, MeasureResult>() { // from class: androidx.compose.foundation.lazy.LazyListKt$rememberLazyListMeasurePolicy$1$1$measureResult$1
                            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                            {
                                super(3);
                            }

                            @Override // kotlin.jvm.functions.Function3
                            public /* bridge */ /* synthetic */ MeasureResult invoke(Integer num, Integer num2, Function1<? super Placeable.PlacementScope, ? extends Unit> function1) {
                                return invoke(num.intValue(), num2.intValue(), (Function1<? super Placeable.PlacementScope, Unit>) function1);
                            }

                            public final MeasureResult invoke(int i15, int i16, Function1<? super Placeable.PlacementScope, Unit> function1) {
                                return LazyLayoutMeasureScope.this.layout(ConstraintsKt.m7347constrainWidthK40F9xA(j, i15 + i10), ConstraintsKt.m7346constrainHeightK40F9xA(j, i16 + i9), MapsKt.emptyMap(), function1);
                            }
                        });
                        LazyListState.applyMeasureResult$foundation_release$default(LazyListState.this, m1207measureLazyListLCrQqZ4, lazyLayoutMeasureScope.isLookingAhead(), false, 4, null);
                        return m1207measureLazyListLCrQqZ4;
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
        if (((234881024 & i2) ^ 100663296) <= 67108864) {
        }
        if ((100663296 & i2) != 67108864) {
        }
        z7 = true;
        boolean z152222 = z14222 | z7;
        if (((1879048192 & i2) ^ 805306368) > 536870912) {
        }
        if ((i2 & 805306368) != 536870912) {
        }
        z8 = true;
        boolean changed22222 = z152222 | z8 | composer.changed(graphicsContext);
        if (((i3 & 896) ^ AndroidBinXmlParser.Chunk.RES_XML_TYPE_RESOURCE_MAP) <= 256) {
        }
        if ((i3 & AndroidBinXmlParser.Chunk.RES_XML_TYPE_RESOURCE_MAP) != 256) {
        }
        z9 = true;
        z10 = changed22222 | z9;
        rememberedValue = composer.rememberedValue();
        if (!z10) {
        }
        final Arrangement.Vertical vertical5222222 = vertical4;
        final Arrangement.Horizontal horizontal5222222 = horizontal4;
        final StickyItemsPlacement stickyItemsPlacement3222222 = stickyItemsPlacement2;
        final Alignment.Horizontal horizontal6222222 = horizontal3;
        final Alignment.Vertical vertical6222222 = vertical3;
        final boolean z16222222 = z3;
        rememberedValue = (Function2) new Function2<LazyLayoutMeasureScope, Constraints, LazyListMeasureResult>() { // from class: androidx.compose.foundation.lazy.LazyListKt$rememberLazyListMeasurePolicy$1$1
            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            /* JADX WARN: Multi-variable type inference failed */
            {
                super(2);
            }

            @Override // kotlin.jvm.functions.Function2
            public /* bridge */ /* synthetic */ LazyListMeasureResult invoke(LazyLayoutMeasureScope lazyLayoutMeasureScope, Constraints constraints) {
                return m1202invoke0kLqBqw(lazyLayoutMeasureScope, constraints.getValue());
            }

            /* renamed from: invoke-0kLqBqw, reason: not valid java name */
            public final LazyListMeasureResult m1202invoke0kLqBqw(final LazyLayoutMeasureScope lazyLayoutMeasureScope, final long j) {
                int i4;
                int i5;
                final int i6;
                float spacing;
                int m7330getMaxWidthimpl;
                long m7499constructorimpl;
                float scrollToBeConsumed;
                ObservableScopeInvalidator.m1277attachToScopeimpl(LazyListState.this.m1217getMeasurementScopeInvalidatorzYiylxw$foundation_release());
                boolean z17 = LazyListState.this.getHasLookaheadOccurred() || lazyLayoutMeasureScope.isLookingAhead();
                CheckScrollableContainerConstraintsKt.m635checkScrollableContainerConstraintsK40F9xA(j, z16222222 ? Orientation.Vertical : Orientation.Horizontal);
                boolean z18 = z16222222;
                PaddingValues paddingValues2 = paddingValues;
                if (z18) {
                    i4 = lazyLayoutMeasureScope.mo743roundToPx0680j_4(paddingValues2.mo1048calculateLeftPaddingu2uoSUM(lazyLayoutMeasureScope.getLayoutDirection()));
                } else {
                    i4 = lazyLayoutMeasureScope.mo743roundToPx0680j_4(PaddingKt.calculateStartPadding(paddingValues2, lazyLayoutMeasureScope.getLayoutDirection()));
                }
                boolean z19 = z16222222;
                PaddingValues paddingValues3 = paddingValues;
                if (z19) {
                    i5 = lazyLayoutMeasureScope.mo743roundToPx0680j_4(paddingValues3.mo1049calculateRightPaddingu2uoSUM(lazyLayoutMeasureScope.getLayoutDirection()));
                } else {
                    i5 = lazyLayoutMeasureScope.mo743roundToPx0680j_4(PaddingKt.calculateEndPadding(paddingValues3, lazyLayoutMeasureScope.getLayoutDirection()));
                }
                int i7 = lazyLayoutMeasureScope.mo743roundToPx0680j_4(paddingValues.getTop());
                int i8 = lazyLayoutMeasureScope.mo743roundToPx0680j_4(paddingValues.getBottom());
                final int i9 = i7 + i8;
                final int i10 = i4 + i5;
                boolean z20 = z16222222;
                int i11 = z20 ? i9 : i10;
                if (z20 && !z) {
                    i6 = i7;
                } else if (z20 && z) {
                    i6 = i8;
                } else {
                    i6 = (z20 || z) ? i5 : i4;
                }
                final int i12 = i11 - i6;
                final long m7349offsetNN6EwU = ConstraintsKt.m7349offsetNN6EwU(j, -i10, -i9);
                final LazyListItemProvider invoke = function0.invoke();
                invoke.getItemScope().setMaxSize(Constraints.m7330getMaxWidthimpl(m7349offsetNN6EwU), Constraints.m7329getMaxHeightimpl(m7349offsetNN6EwU));
                if (z16222222) {
                    Arrangement.Vertical vertical7 = vertical5222222;
                    if (vertical7 != null) {
                        spacing = vertical7.getSpacing();
                    } else {
                        InlineClassHelperKt.throwIllegalArgumentExceptionForNullCheck("null verticalArrangement when isVertical == true");
                        throw new KotlinNothingValueException();
                    }
                } else {
                    Arrangement.Horizontal horizontal7 = horizontal5222222;
                    if (horizontal7 != null) {
                        spacing = horizontal7.getSpacing();
                    } else {
                        InlineClassHelperKt.throwIllegalArgumentExceptionForNullCheck("null horizontalAlignment when isVertical == false");
                        throw new KotlinNothingValueException();
                    }
                }
                final int i13 = lazyLayoutMeasureScope.mo743roundToPx0680j_4(spacing);
                final int itemCount = invoke.getItemCount();
                if (z16222222) {
                    m7330getMaxWidthimpl = Constraints.m7329getMaxHeightimpl(j) - i9;
                } else {
                    m7330getMaxWidthimpl = Constraints.m7330getMaxWidthimpl(j) - i10;
                }
                int i14 = m7330getMaxWidthimpl;
                if (z && i14 <= 0) {
                    boolean z21 = z16222222;
                    if (!z21) {
                        i4 += i14;
                    }
                    if (z21) {
                        i7 += i14;
                    }
                    m7499constructorimpl = IntOffset.m7499constructorimpl((i7 & 4294967295L) | (i4 << 32));
                } else {
                    m7499constructorimpl = IntOffset.m7499constructorimpl((i7 & 4294967295L) | (i4 << 32));
                }
                final boolean z22 = z16222222;
                final Alignment.Horizontal horizontal8 = horizontal6222222;
                final long j2 = m7499constructorimpl;
                final Alignment.Vertical vertical8 = vertical6222222;
                final boolean z23 = z;
                final LazyListState lazyListState2 = LazyListState.this;
                LazyListMeasuredItemProvider lazyListMeasuredItemProvider = new LazyListMeasuredItemProvider(m7349offsetNN6EwU, z22, invoke, lazyLayoutMeasureScope, itemCount, i13, horizontal8, vertical8, z23, i6, i12, j2, lazyListState2) { // from class: androidx.compose.foundation.lazy.LazyListKt$rememberLazyListMeasurePolicy$1$1$measuredItemProvider$1
                    final /* synthetic */ int $afterContentPadding;
                    final /* synthetic */ int $beforeContentPadding;
                    final /* synthetic */ Alignment.Horizontal $horizontalAlignment;
                    final /* synthetic */ boolean $isVertical;
                    final /* synthetic */ int $itemsCount;
                    final /* synthetic */ boolean $reverseLayout;
                    final /* synthetic */ int $spaceBetweenItems;
                    final /* synthetic */ LazyListState $state;
                    final /* synthetic */ LazyLayoutMeasureScope $this_null;
                    final /* synthetic */ Alignment.Vertical $verticalAlignment;
                    final /* synthetic */ long $visualItemOffset;

                    {
                        this.$isVertical = z22;
                        this.$this_null = lazyLayoutMeasureScope;
                        this.$itemsCount = itemCount;
                        this.$spaceBetweenItems = i13;
                        this.$horizontalAlignment = horizontal8;
                        this.$verticalAlignment = vertical8;
                        this.$reverseLayout = z23;
                        this.$beforeContentPadding = i6;
                        this.$afterContentPadding = i12;
                        this.$visualItemOffset = j2;
                        this.$state = lazyListState2;
                    }

                    @Override // androidx.compose.foundation.lazy.LazyListMeasuredItemProvider
                    /* renamed from: createItem-X9ElhV4, reason: not valid java name */
                    public LazyListMeasuredItem mo1203createItemX9ElhV4(int index, Object key, Object contentType, List<? extends Placeable> placeables, long constraints) {
                        return new LazyListMeasuredItem(index, placeables, this.$isVertical, this.$horizontalAlignment, this.$verticalAlignment, this.$this_null.getLayoutDirection(), this.$reverseLayout, this.$beforeContentPadding, this.$afterContentPadding, index == this.$itemsCount + (-1) ? 0 : this.$spaceBetweenItems, this.$visualItemOffset, key, contentType, this.$state.getItemAnimator$foundation_release(), constraints, null);
                    }
                };
                Snapshot.Companion companion = Snapshot.INSTANCE;
                LazyListState lazyListState3 = LazyListState.this;
                Snapshot currentThreadSnapshot = companion.getCurrentThreadSnapshot();
                Function1<Object, Unit> readObserver = currentThreadSnapshot != null ? currentThreadSnapshot.getReadObserver() : null;
                Snapshot makeCurrentNonObservable = companion.makeCurrentNonObservable(currentThreadSnapshot);
                try {
                    int updateScrollPositionIfTheFirstItemWasMoved$foundation_release = lazyListState3.updateScrollPositionIfTheFirstItemWasMoved$foundation_release(invoke, lazyListState3.getFirstVisibleItemIndex());
                    int firstVisibleItemScrollOffset = lazyListState3.getFirstVisibleItemScrollOffset();
                    Unit unit = Unit.INSTANCE;
                    companion.restoreNonObservable(currentThreadSnapshot, makeCurrentNonObservable, readObserver);
                    List<Integer> calculateLazyLayoutPinnedIndices = LazyLayoutBeyondBoundsStateKt.calculateLazyLayoutPinnedIndices(invoke, LazyListState.this.getPinnedItems(), LazyListState.this.getBeyondBoundsInfo());
                    if (lazyLayoutMeasureScope.isLookingAhead() || !z17) {
                        scrollToBeConsumed = LazyListState.this.getScrollToBeConsumed();
                    } else {
                        scrollToBeConsumed = LazyListState.this.getScrollDeltaBetweenPasses$foundation_release();
                    }
                    LazyListMeasureResult m1207measureLazyListLCrQqZ4 = LazyListMeasureKt.m1207measureLazyListLCrQqZ4(itemCount, lazyListMeasuredItemProvider, i14, i6, i12, i13, updateScrollPositionIfTheFirstItemWasMoved$foundation_release, firstVisibleItemScrollOffset, scrollToBeConsumed, m7349offsetNN6EwU, z16222222, vertical5222222, horizontal5222222, z, lazyLayoutMeasureScope, LazyListState.this.getItemAnimator$foundation_release(), i, calculateLazyLayoutPinnedIndices, z17, lazyLayoutMeasureScope.isLookingAhead(), LazyListState.this.getApproachLayoutInfo(), coroutineScope, LazyListState.this.m1218getPlacementScopeInvalidatorzYiylxw$foundation_release(), graphicsContext, stickyItemsPlacement3222222, new Function3<Integer, Integer, Function1<? super Placeable.PlacementScope, ? extends Unit>, MeasureResult>() { // from class: androidx.compose.foundation.lazy.LazyListKt$rememberLazyListMeasurePolicy$1$1$measureResult$1
                        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                        {
                            super(3);
                        }

                        @Override // kotlin.jvm.functions.Function3
                        public /* bridge */ /* synthetic */ MeasureResult invoke(Integer num, Integer num2, Function1<? super Placeable.PlacementScope, ? extends Unit> function1) {
                            return invoke(num.intValue(), num2.intValue(), (Function1<? super Placeable.PlacementScope, Unit>) function1);
                        }

                        public final MeasureResult invoke(int i15, int i16, Function1<? super Placeable.PlacementScope, Unit> function1) {
                            return LazyLayoutMeasureScope.this.layout(ConstraintsKt.m7347constrainWidthK40F9xA(j, i15 + i10), ConstraintsKt.m7346constrainHeightK40F9xA(j, i16 + i9), MapsKt.emptyMap(), function1);
                        }
                    });
                    LazyListState.applyMeasureResult$foundation_release$default(LazyListState.this, m1207measureLazyListLCrQqZ4, lazyLayoutMeasureScope.isLookingAhead(), false, 4, null);
                    return m1207measureLazyListLCrQqZ4;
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
}
