package androidx.compose.foundation.layout;

import androidx.compose.foundation.layout.Arrangement;
import androidx.compose.p000ui.Alignment;
import androidx.compose.p000ui.Modifier;
import androidx.compose.p000ui.layout.MeasureResult;
import androidx.compose.p000ui.layout.SubcomposeLayoutKt;
import androidx.compose.p000ui.layout.SubcomposeMeasureScope;
import androidx.compose.p000ui.unit.Constraints;
import androidx.compose.runtime.Composer;
import androidx.compose.runtime.ComposerKt;
import androidx.compose.runtime.RecomposeScopeImplKt;
import androidx.compose.runtime.ScopeUpdateScope;
import androidx.compose.runtime.internal.ComposableLambdaKt;
import androidx.core.view.accessibility.AccessibilityEventCompat;
import androidx.profileinstaller.ProfileVerifier;
import com.android.apksig.internal.apk.AndroidBinXmlParser;
import com.android.apksig.internal.apk.p006v4.V4Signature;
import java.util.ArrayList;
import java.util.List;
import kotlin.Deprecated;
import kotlin.Metadata;
import kotlin.Unit;
import kotlin.jvm.functions.Function2;
import kotlin.jvm.functions.Function4;

/* compiled from: ContextualFlowLayout.kt */
@Metadata(m216d1 = {"\u0000\u0084\u0001\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010\b\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0005\u001a\u008e\u0001\u0010\u0000\u001a\u00020\u00012\u0006\u0010\u0002\u001a\u00020\u00032\b\b\u0002\u0010\u0004\u001a\u00020\u00052\b\b\u0002\u0010\u0006\u001a\u00020\u00072\b\b\u0002\u0010\b\u001a\u00020\t2\b\b\u0002\u0010\n\u001a\u00020\u000b2\b\b\u0002\u0010\f\u001a\u00020\u00032\b\b\u0002\u0010\r\u001a\u00020\u00032\b\b\u0002\u0010\u000e\u001a\u00020\u000f21\u0010\u0010\u001a-\u0012\u0004\u0012\u00020\u0012\u0012\u0013\u0012\u00110\u0003¢\u0006\f\b\u0013\u0012\b\b\u0014\u0012\u0004\b\b(\u0015\u0012\u0004\u0012\u00020\u00010\u0011¢\u0006\u0002\b\u0016¢\u0006\u0002\b\u0017H\u0007¢\u0006\u0002\u0010\u0018\u001a\u008e\u0001\u0010\u0019\u001a\u00020\u00012\u0006\u0010\u0002\u001a\u00020\u00032\b\b\u0002\u0010\u0004\u001a\u00020\u00052\b\b\u0002\u0010\b\u001a\u00020\t2\b\b\u0002\u0010\u0006\u001a\u00020\u00072\b\b\u0002\u0010\u001a\u001a\u00020\u001b2\b\b\u0002\u0010\u001c\u001a\u00020\u00032\b\b\u0002\u0010\r\u001a\u00020\u00032\b\b\u0002\u0010\u000e\u001a\u00020\u001d21\u0010\u0010\u001a-\u0012\u0004\u0012\u00020\u001e\u0012\u0013\u0012\u00110\u0003¢\u0006\f\b\u0013\u0012\b\b\u0014\u0012\u0004\b\b(\u0015\u0012\u0004\u0012\u00020\u00010\u0011¢\u0006\u0002\b\u0016¢\u0006\u0002\b\u0017H\u0007¢\u0006\u0002\u0010\u001f\u001a\u00ad\u0001\u0010 \u001a\u0014\u0012\u0004\u0012\u00020!\u0012\u0004\u0012\u00020\"\u0012\u0004\u0012\u00020#0\u00112\u0006\u0010\u0006\u001a\u00020\u00072\u0006\u0010\b\u001a\u00020\t2\u0006\u0010\n\u001a\u00020\u000b2\u0006\u0010$\u001a\u00020\u00032\u0006\u0010\r\u001a\u00020\u00032\u0006\u0010%\u001a\u00020&2\u0006\u0010\u0002\u001a\u00020\u00032\u0017\u0010'\u001a\u0013\u0012\u000f\u0012\r\u0012\u0004\u0012\u00020\u00010)¢\u0006\u0002\b\u00160(2;\u0010*\u001a7\u0012\u0013\u0012\u00110\u0003¢\u0006\f\b\u0013\u0012\b\b\u0014\u0012\u0004\b\b(\u0015\u0012\u0013\u0012\u00110+¢\u0006\f\b\u0013\u0012\b\b\u0014\u0012\u0004\b\b(,\u0012\u0004\u0012\u00020\u00010\u0011¢\u0006\u0002\b\u0016H\u0001¢\u0006\u0002\u0010-\u001a\u00ad\u0001\u0010.\u001a\u0014\u0012\u0004\u0012\u00020!\u0012\u0004\u0012\u00020\"\u0012\u0004\u0012\u00020#0\u00112\u0006\u0010\b\u001a\u00020\t2\u0006\u0010\u0006\u001a\u00020\u00072\u0006\u0010\u001a\u001a\u00020\u001b2\u0006\u0010$\u001a\u00020\u00032\u0006\u0010\r\u001a\u00020\u00032\u0006\u0010%\u001a\u00020&2\u0006\u0010\u0002\u001a\u00020\u00032\u0017\u0010'\u001a\u0013\u0012\u000f\u0012\r\u0012\u0004\u0012\u00020\u00010)¢\u0006\u0002\b\u00160(2;\u0010*\u001a7\u0012\u0013\u0012\u00110\u0003¢\u0006\f\b\u0013\u0012\b\b\u0014\u0012\u0004\b\b(\u0015\u0012\u0013\u0012\u00110+¢\u0006\f\b\u0013\u0012\b\b\u0014\u0012\u0004\b\b(,\u0012\u0004\u0012\u00020\u00010\u0011¢\u0006\u0002\b\u0016H\u0001¢\u0006\u0002\u0010/¨\u00060"}, m217d2 = {"ContextualFlowColumn", "", "itemCount", "", "modifier", "Landroidx/compose/ui/Modifier;", "verticalArrangement", "Landroidx/compose/foundation/layout/Arrangement$Vertical;", "horizontalArrangement", "Landroidx/compose/foundation/layout/Arrangement$Horizontal;", "itemHorizontalAlignment", "Landroidx/compose/ui/Alignment$Horizontal;", "maxItemsInEachColumn", "maxLines", "overflow", "Landroidx/compose/foundation/layout/ContextualFlowColumnOverflow;", "content", "Lkotlin/Function2;", "Landroidx/compose/foundation/layout/ContextualFlowColumnScope;", "Lkotlin/ParameterName;", "name", "index", "Landroidx/compose/runtime/Composable;", "Lkotlin/ExtensionFunctionType;", "(ILandroidx/compose/ui/Modifier;Landroidx/compose/foundation/layout/Arrangement$Vertical;Landroidx/compose/foundation/layout/Arrangement$Horizontal;Landroidx/compose/ui/Alignment$Horizontal;IILandroidx/compose/foundation/layout/ContextualFlowColumnOverflow;Lkotlin/jvm/functions/Function4;Landroidx/compose/runtime/Composer;II)V", "ContextualFlowRow", "itemVerticalAlignment", "Landroidx/compose/ui/Alignment$Vertical;", "maxItemsInEachRow", "Landroidx/compose/foundation/layout/ContextualFlowRowOverflow;", "Landroidx/compose/foundation/layout/ContextualFlowRowScope;", "(ILandroidx/compose/ui/Modifier;Landroidx/compose/foundation/layout/Arrangement$Horizontal;Landroidx/compose/foundation/layout/Arrangement$Vertical;Landroidx/compose/ui/Alignment$Vertical;IILandroidx/compose/foundation/layout/ContextualFlowRowOverflow;Lkotlin/jvm/functions/Function4;Landroidx/compose/runtime/Composer;II)V", "contextualColumnMeasureHelper", "Landroidx/compose/ui/layout/SubcomposeMeasureScope;", "Landroidx/compose/ui/unit/Constraints;", "Landroidx/compose/ui/layout/MeasureResult;", "maxItemsInMainAxis", "overflowState", "Landroidx/compose/foundation/layout/FlowLayoutOverflowState;", "overflowComposables", "", "Lkotlin/Function0;", "getComposable", "Landroidx/compose/foundation/layout/FlowLineInfo;", "info", "(Landroidx/compose/foundation/layout/Arrangement$Vertical;Landroidx/compose/foundation/layout/Arrangement$Horizontal;Landroidx/compose/ui/Alignment$Horizontal;IILandroidx/compose/foundation/layout/FlowLayoutOverflowState;ILjava/util/List;Lkotlin/jvm/functions/Function4;Landroidx/compose/runtime/Composer;I)Lkotlin/jvm/functions/Function2;", "contextualRowMeasurementHelper", "(Landroidx/compose/foundation/layout/Arrangement$Horizontal;Landroidx/compose/foundation/layout/Arrangement$Vertical;Landroidx/compose/ui/Alignment$Vertical;IILandroidx/compose/foundation/layout/FlowLayoutOverflowState;ILjava/util/List;Lkotlin/jvm/functions/Function4;Landroidx/compose/runtime/Composer;I)Lkotlin/jvm/functions/Function2;", "foundation-layout_release"}, m218k = 2, m219mv = {1, 9, 0}, m221xi = 48)
/* loaded from: classes.dex */
public final class ContextualFlowLayoutKt {
    /* JADX WARN: Code restructure failed: missing block: B:78:0x01b6, code lost:
    
        if (r6 == androidx.compose.runtime.Composer.INSTANCE.getEmpty()) goto L141;
     */
    /* JADX WARN: Removed duplicated region for block: B:100:0x00f4  */
    /* JADX WARN: Removed duplicated region for block: B:109:0x00a4  */
    /* JADX WARN: Removed duplicated region for block: B:10:0x004e  */
    /* JADX WARN: Removed duplicated region for block: B:116:0x0086  */
    /* JADX WARN: Removed duplicated region for block: B:123:0x006d  */
    /* JADX WARN: Removed duplicated region for block: B:130:0x0051  */
    /* JADX WARN: Removed duplicated region for block: B:14:0x006a  */
    /* JADX WARN: Removed duplicated region for block: B:17:0x0083  */
    /* JADX WARN: Removed duplicated region for block: B:21:0x00a1  */
    /* JADX WARN: Removed duplicated region for block: B:24:0x00bd  */
    /* JADX WARN: Removed duplicated region for block: B:32:0x00d8  */
    /* JADX WARN: Removed duplicated region for block: B:40:0x00f1  */
    /* JADX WARN: Removed duplicated region for block: B:43:0x0110  */
    /* JADX WARN: Removed duplicated region for block: B:46:0x011b  */
    /* JADX WARN: Removed duplicated region for block: B:85:0x0230  */
    /* JADX WARN: Removed duplicated region for block: B:88:? A[RETURN, SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:98:0x021c  */
    /* JADX WARN: Removed duplicated region for block: B:99:0x0112  */
    @Deprecated(message = "ContextualFlowLayouts are no longer maintained")
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public static final void ContextualFlowRow(final int i, Modifier modifier, Arrangement.Horizontal horizontal, Arrangement.Vertical vertical, Alignment.Vertical vertical2, int i2, int i3, ContextualFlowRowOverflow contextualFlowRowOverflow, final Function4<? super ContextualFlowRowScope, ? super Integer, ? super Composer, ? super Integer, Unit> function4, Composer composer, final int i4, final int i5) {
        int i6;
        Modifier modifier2;
        int i7;
        Arrangement.Horizontal horizontal2;
        int i8;
        int i9;
        Alignment.Vertical vertical3;
        int i10;
        int i11;
        int i12;
        int i13;
        int i14;
        final Arrangement.Vertical vertical4;
        final int i15;
        final ContextualFlowRowOverflow contextualFlowRowOverflow2;
        final Arrangement.Horizontal horizontal3;
        final int i16;
        ScopeUpdateScope endRestartGroup;
        int i17;
        Arrangement.Vertical vertical5;
        Object obj;
        Composer startRestartGroup = composer.startRestartGroup(253921631);
        ComposerKt.sourceInformation(startRestartGroup, "C(ContextualFlowRow)P(2,6,1,8,3,4,5,7)80@3819L53,82@3926L209,97@4433L335,88@4168L600,107@4773L68:ContextualFlowLayout.kt#2w3rfo");
        if ((i5 & 1) != 0) {
            i6 = i4 | 6;
        } else if ((i4 & 6) == 0) {
            i6 = (startRestartGroup.changed(i) ? 4 : 2) | i4;
        } else {
            i6 = i4;
        }
        int i18 = i5 & 2;
        if (i18 != 0) {
            i6 |= 48;
        } else if ((i4 & 48) == 0) {
            modifier2 = modifier;
            i6 |= startRestartGroup.changed(modifier2) ? 32 : 16;
            i7 = i5 & 4;
            if (i7 == 0) {
                i6 |= AndroidBinXmlParser.Chunk.RES_XML_TYPE_RESOURCE_MAP;
            } else if ((i4 & AndroidBinXmlParser.Chunk.RES_XML_TYPE_RESOURCE_MAP) == 0) {
                horizontal2 = horizontal;
                i6 |= startRestartGroup.changed(horizontal2) ? 256 : 128;
                i8 = i5 & 8;
                if (i8 != 0) {
                    i6 |= 3072;
                } else if ((i4 & 3072) == 0) {
                    i6 |= startRestartGroup.changed(vertical) ? 2048 : 1024;
                }
                i9 = i5 & 16;
                if (i9 != 0) {
                    i6 |= 24576;
                } else if ((i4 & 24576) == 0) {
                    vertical3 = vertical2;
                    i6 |= startRestartGroup.changed(vertical3) ? 16384 : 8192;
                    i10 = i5 & 32;
                    if (i10 == 0) {
                        i6 |= ProfileVerifier.CompilationStatus.f197xf2722a21;
                    } else if ((i4 & ProfileVerifier.CompilationStatus.f197xf2722a21) == 0) {
                        i6 |= startRestartGroup.changed(i2) ? 131072 : 65536;
                    }
                    i11 = i5 & 64;
                    if (i11 == 0) {
                        i12 = (i4 & 1572864) == 0 ? startRestartGroup.changed(i3) ? 1048576 : 524288 : 1572864;
                        i13 = i5 & 128;
                        if (i13 == 0) {
                            i14 = (i4 & 12582912) == 0 ? startRestartGroup.changed(contextualFlowRowOverflow) ? 8388608 : 4194304 : 12582912;
                            if ((i5 & 256) == 0) {
                                i6 |= 100663296;
                            } else if ((i4 & 100663296) == 0) {
                                i6 |= startRestartGroup.changedInstance(function4) ? AccessibilityEventCompat.TYPE_VIEW_TARGETED_BY_SCROLL : 33554432;
                            }
                            if (!startRestartGroup.shouldExecute((38347923 & i6) == 38347922, i6 & 1)) {
                                if (i18 != 0) {
                                    modifier2 = Modifier.INSTANCE;
                                }
                                Arrangement.Horizontal start = i7 != 0 ? Arrangement.INSTANCE.getStart() : horizontal2;
                                if (i8 != 0) {
                                    vertical5 = Arrangement.INSTANCE.getTop();
                                    i17 = i9;
                                } else {
                                    i17 = i9;
                                    vertical5 = vertical;
                                }
                                if (i17 != 0) {
                                    vertical3 = Alignment.INSTANCE.getTop();
                                }
                                int i19 = i10 != 0 ? Integer.MAX_VALUE : i2;
                                int i20 = i11 != 0 ? Integer.MAX_VALUE : i3;
                                ContextualFlowRowOverflow clip = i13 != 0 ? ContextualFlowRowOverflow.INSTANCE.getClip() : contextualFlowRowOverflow;
                                if (ComposerKt.isTraceInProgress()) {
                                    ComposerKt.traceEventStart(253921631, i6, -1, "androidx.compose.foundation.layout.ContextualFlowRow (ContextualFlowLayout.kt:79)");
                                }
                                ComposerKt.sourceInformationMarkerStart(startRestartGroup, 1235066022, "CC(remember):ContextualFlowLayout.kt#9igjgp");
                                int i21 = 29360128 & i6;
                                boolean z = i21 == 8388608;
                                Object rememberedValue = startRestartGroup.rememberedValue();
                                if (z || rememberedValue == Composer.INSTANCE.getEmpty()) {
                                    rememberedValue = clip.createOverflowState$foundation_layout_release();
                                    startRestartGroup.updateRememberedValue(rememberedValue);
                                }
                                FlowLayoutOverflowState flowLayoutOverflowState = (FlowLayoutOverflowState) rememberedValue;
                                ComposerKt.sourceInformationMarkerEnd(startRestartGroup);
                                ComposerKt.sourceInformationMarkerStart(startRestartGroup, 1235069602, "CC(remember):ContextualFlowLayout.kt#9igjgp");
                                boolean z2 = i21 == 8388608;
                                Object rememberedValue2 = startRestartGroup.rememberedValue();
                                if (!z2) {
                                    obj = rememberedValue2;
                                }
                                ArrayList arrayList = new ArrayList();
                                clip.addOverflowComposables$foundation_layout_release(flowLayoutOverflowState, arrayList);
                                startRestartGroup.updateRememberedValue(arrayList);
                                obj = arrayList;
                                ComposerKt.sourceInformationMarkerEnd(startRestartGroup);
                                int i22 = i6 >> 6;
                                SubcomposeLayoutKt.SubcomposeLayout(modifier2, contextualRowMeasurementHelper(start, vertical5, vertical3, i19, i20, flowLayoutOverflowState, i, (List) obj, ComposableLambdaKt.rememberComposableLambda(-1599700159, true, new Function4<Integer, FlowLineInfo, Composer, Integer, Unit>() { // from class: androidx.compose.foundation.layout.ContextualFlowLayoutKt$ContextualFlowRow$measurePolicy$1
                                    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                                    /* JADX WARN: Multi-variable type inference failed */
                                    {
                                        super(4);
                                    }

                                    @Override // kotlin.jvm.functions.Function4
                                    public /* bridge */ /* synthetic */ Unit invoke(Integer num, FlowLineInfo flowLineInfo, Composer composer2, Integer num2) {
                                        invoke(num.intValue(), flowLineInfo, composer2, num2.intValue());
                                        return Unit.INSTANCE;
                                    }

                                    public final void invoke(int i23, FlowLineInfo flowLineInfo, Composer composer2, int i24) {
                                        ComposerKt.sourceInformation(composer2, "C105@4744L14:ContextualFlowLayout.kt#2w3rfo");
                                        if (ComposerKt.isTraceInProgress()) {
                                            ComposerKt.traceEventStart(-1599700159, i24, -1, "androidx.compose.foundation.layout.ContextualFlowRow.<anonymous> (ContextualFlowLayout.kt:98)");
                                        }
                                        function4.invoke(new ContextualFlowRowScopeImpl(flowLineInfo.getLineIndex(), flowLineInfo.getPositionInLine(), flowLineInfo.getMaxMainAxisSize(), flowLineInfo.getMaxCrossAxisSize(), null), Integer.valueOf(i23), composer2, Integer.valueOf((i24 << 3) & 112));
                                        if (ComposerKt.isTraceInProgress()) {
                                            ComposerKt.traceEventEnd();
                                        }
                                    }
                                }, startRestartGroup, 54), startRestartGroup, (i22 & 14) | 100663296 | (i22 & 112) | (i22 & 896) | (i22 & V4Signature.MAX_SIGNING_INFOS_SIZE) | (i22 & 57344) | ((i6 << 18) & 3670016)), startRestartGroup, (i6 >> 3) & 14, 0);
                                if (ComposerKt.isTraceInProgress()) {
                                    ComposerKt.traceEventEnd();
                                }
                                contextualFlowRowOverflow2 = clip;
                                horizontal3 = start;
                                vertical4 = vertical5;
                                i15 = i19;
                                i16 = i20;
                            } else {
                                startRestartGroup.skipToGroupEnd();
                                vertical4 = vertical;
                                i15 = i2;
                                contextualFlowRowOverflow2 = contextualFlowRowOverflow;
                                horizontal3 = horizontal2;
                                i16 = i3;
                            }
                            final Modifier modifier3 = modifier2;
                            final Alignment.Vertical vertical6 = vertical3;
                            endRestartGroup = startRestartGroup.endRestartGroup();
                            if (endRestartGroup == null) {
                                endRestartGroup.updateScope(new Function2<Composer, Integer, Unit>() { // from class: androidx.compose.foundation.layout.ContextualFlowLayoutKt$ContextualFlowRow$1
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

                                    public final void invoke(Composer composer2, int i23) {
                                        ContextualFlowLayoutKt.ContextualFlowRow(i, modifier3, horizontal3, vertical4, vertical6, i15, i16, contextualFlowRowOverflow2, function4, composer2, RecomposeScopeImplKt.updateChangedFlags(i4 | 1), i5);
                                    }
                                });
                                return;
                            }
                            return;
                        }
                        i6 |= i14;
                        if ((i5 & 256) == 0) {
                        }
                        if (!startRestartGroup.shouldExecute((38347923 & i6) == 38347922, i6 & 1)) {
                        }
                        final Modifier modifier32 = modifier2;
                        final Alignment.Vertical vertical62 = vertical3;
                        endRestartGroup = startRestartGroup.endRestartGroup();
                        if (endRestartGroup == null) {
                        }
                    }
                    i6 |= i12;
                    i13 = i5 & 128;
                    if (i13 == 0) {
                    }
                    i6 |= i14;
                    if ((i5 & 256) == 0) {
                    }
                    if (!startRestartGroup.shouldExecute((38347923 & i6) == 38347922, i6 & 1)) {
                    }
                    final Modifier modifier322 = modifier2;
                    final Alignment.Vertical vertical622 = vertical3;
                    endRestartGroup = startRestartGroup.endRestartGroup();
                    if (endRestartGroup == null) {
                    }
                }
                vertical3 = vertical2;
                i10 = i5 & 32;
                if (i10 == 0) {
                }
                i11 = i5 & 64;
                if (i11 == 0) {
                }
                i6 |= i12;
                i13 = i5 & 128;
                if (i13 == 0) {
                }
                i6 |= i14;
                if ((i5 & 256) == 0) {
                }
                if (!startRestartGroup.shouldExecute((38347923 & i6) == 38347922, i6 & 1)) {
                }
                final Modifier modifier3222 = modifier2;
                final Alignment.Vertical vertical6222 = vertical3;
                endRestartGroup = startRestartGroup.endRestartGroup();
                if (endRestartGroup == null) {
                }
            }
            horizontal2 = horizontal;
            i8 = i5 & 8;
            if (i8 != 0) {
            }
            i9 = i5 & 16;
            if (i9 != 0) {
            }
            vertical3 = vertical2;
            i10 = i5 & 32;
            if (i10 == 0) {
            }
            i11 = i5 & 64;
            if (i11 == 0) {
            }
            i6 |= i12;
            i13 = i5 & 128;
            if (i13 == 0) {
            }
            i6 |= i14;
            if ((i5 & 256) == 0) {
            }
            if (!startRestartGroup.shouldExecute((38347923 & i6) == 38347922, i6 & 1)) {
            }
            final Modifier modifier32222 = modifier2;
            final Alignment.Vertical vertical62222 = vertical3;
            endRestartGroup = startRestartGroup.endRestartGroup();
            if (endRestartGroup == null) {
            }
        }
        modifier2 = modifier;
        i7 = i5 & 4;
        if (i7 == 0) {
        }
        horizontal2 = horizontal;
        i8 = i5 & 8;
        if (i8 != 0) {
        }
        i9 = i5 & 16;
        if (i9 != 0) {
        }
        vertical3 = vertical2;
        i10 = i5 & 32;
        if (i10 == 0) {
        }
        i11 = i5 & 64;
        if (i11 == 0) {
        }
        i6 |= i12;
        i13 = i5 & 128;
        if (i13 == 0) {
        }
        i6 |= i14;
        if ((i5 & 256) == 0) {
        }
        if (!startRestartGroup.shouldExecute((38347923 & i6) == 38347922, i6 & 1)) {
        }
        final Modifier modifier322222 = modifier2;
        final Alignment.Vertical vertical622222 = vertical3;
        endRestartGroup = startRestartGroup.endRestartGroup();
        if (endRestartGroup == null) {
        }
    }

    /* JADX WARN: Code restructure failed: missing block: B:78:0x01b6, code lost:
    
        if (r6 == androidx.compose.runtime.Composer.INSTANCE.getEmpty()) goto L141;
     */
    /* JADX WARN: Removed duplicated region for block: B:100:0x00f4  */
    /* JADX WARN: Removed duplicated region for block: B:109:0x00a4  */
    /* JADX WARN: Removed duplicated region for block: B:10:0x004e  */
    /* JADX WARN: Removed duplicated region for block: B:116:0x0086  */
    /* JADX WARN: Removed duplicated region for block: B:123:0x006d  */
    /* JADX WARN: Removed duplicated region for block: B:130:0x0051  */
    /* JADX WARN: Removed duplicated region for block: B:14:0x006a  */
    /* JADX WARN: Removed duplicated region for block: B:17:0x0083  */
    /* JADX WARN: Removed duplicated region for block: B:21:0x00a1  */
    /* JADX WARN: Removed duplicated region for block: B:24:0x00bd  */
    /* JADX WARN: Removed duplicated region for block: B:32:0x00d8  */
    /* JADX WARN: Removed duplicated region for block: B:40:0x00f1  */
    /* JADX WARN: Removed duplicated region for block: B:43:0x0110  */
    /* JADX WARN: Removed duplicated region for block: B:46:0x011b  */
    /* JADX WARN: Removed duplicated region for block: B:85:0x0230  */
    /* JADX WARN: Removed duplicated region for block: B:88:? A[RETURN, SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:98:0x021c  */
    /* JADX WARN: Removed duplicated region for block: B:99:0x0112  */
    @Deprecated(message = "ContextualFlowLayouts are no longer maintained")
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public static final void ContextualFlowColumn(final int i, Modifier modifier, Arrangement.Vertical vertical, Arrangement.Horizontal horizontal, Alignment.Horizontal horizontal2, int i2, int i3, ContextualFlowColumnOverflow contextualFlowColumnOverflow, final Function4<? super ContextualFlowColumnScope, ? super Integer, ? super Composer, ? super Integer, Unit> function4, Composer composer, final int i4, final int i5) {
        int i6;
        Modifier modifier2;
        int i7;
        Arrangement.Vertical vertical2;
        int i8;
        int i9;
        Alignment.Horizontal horizontal3;
        int i10;
        int i11;
        int i12;
        int i13;
        int i14;
        final Arrangement.Horizontal horizontal4;
        final int i15;
        final ContextualFlowColumnOverflow contextualFlowColumnOverflow2;
        final Arrangement.Vertical vertical3;
        final int i16;
        ScopeUpdateScope endRestartGroup;
        int i17;
        Arrangement.Horizontal horizontal5;
        Object obj;
        Composer startRestartGroup = composer.startRestartGroup(1048542435);
        ComposerKt.sourceInformation(startRestartGroup, "C(ContextualFlowColumn)P(2,6,8,1,3,4,5,7)155@7413L53,157@7520L209,172@8032L338,163@7762L608,183@8376L68:ContextualFlowLayout.kt#2w3rfo");
        if ((i5 & 1) != 0) {
            i6 = i4 | 6;
        } else if ((i4 & 6) == 0) {
            i6 = (startRestartGroup.changed(i) ? 4 : 2) | i4;
        } else {
            i6 = i4;
        }
        int i18 = i5 & 2;
        if (i18 != 0) {
            i6 |= 48;
        } else if ((i4 & 48) == 0) {
            modifier2 = modifier;
            i6 |= startRestartGroup.changed(modifier2) ? 32 : 16;
            i7 = i5 & 4;
            if (i7 == 0) {
                i6 |= AndroidBinXmlParser.Chunk.RES_XML_TYPE_RESOURCE_MAP;
            } else if ((i4 & AndroidBinXmlParser.Chunk.RES_XML_TYPE_RESOURCE_MAP) == 0) {
                vertical2 = vertical;
                i6 |= startRestartGroup.changed(vertical2) ? 256 : 128;
                i8 = i5 & 8;
                if (i8 != 0) {
                    i6 |= 3072;
                } else if ((i4 & 3072) == 0) {
                    i6 |= startRestartGroup.changed(horizontal) ? 2048 : 1024;
                }
                i9 = i5 & 16;
                if (i9 != 0) {
                    i6 |= 24576;
                } else if ((i4 & 24576) == 0) {
                    horizontal3 = horizontal2;
                    i6 |= startRestartGroup.changed(horizontal3) ? 16384 : 8192;
                    i10 = i5 & 32;
                    if (i10 == 0) {
                        i6 |= ProfileVerifier.CompilationStatus.f197xf2722a21;
                    } else if ((i4 & ProfileVerifier.CompilationStatus.f197xf2722a21) == 0) {
                        i6 |= startRestartGroup.changed(i2) ? 131072 : 65536;
                    }
                    i11 = i5 & 64;
                    if (i11 == 0) {
                        i12 = (i4 & 1572864) == 0 ? startRestartGroup.changed(i3) ? 1048576 : 524288 : 1572864;
                        i13 = i5 & 128;
                        if (i13 == 0) {
                            i14 = (i4 & 12582912) == 0 ? startRestartGroup.changed(contextualFlowColumnOverflow) ? 8388608 : 4194304 : 12582912;
                            if ((i5 & 256) == 0) {
                                i6 |= 100663296;
                            } else if ((i4 & 100663296) == 0) {
                                i6 |= startRestartGroup.changedInstance(function4) ? AccessibilityEventCompat.TYPE_VIEW_TARGETED_BY_SCROLL : 33554432;
                            }
                            if (!startRestartGroup.shouldExecute((38347923 & i6) == 38347922, i6 & 1)) {
                                if (i18 != 0) {
                                    modifier2 = Modifier.INSTANCE;
                                }
                                Arrangement.Vertical top = i7 != 0 ? Arrangement.INSTANCE.getTop() : vertical2;
                                if (i8 != 0) {
                                    horizontal5 = Arrangement.INSTANCE.getStart();
                                    i17 = i9;
                                } else {
                                    i17 = i9;
                                    horizontal5 = horizontal;
                                }
                                if (i17 != 0) {
                                    horizontal3 = Alignment.INSTANCE.getStart();
                                }
                                int i19 = i10 != 0 ? Integer.MAX_VALUE : i2;
                                int i20 = i11 != 0 ? Integer.MAX_VALUE : i3;
                                ContextualFlowColumnOverflow clip = i13 != 0 ? ContextualFlowColumnOverflow.INSTANCE.getClip() : contextualFlowColumnOverflow;
                                if (ComposerKt.isTraceInProgress()) {
                                    ComposerKt.traceEventStart(1048542435, i6, -1, "androidx.compose.foundation.layout.ContextualFlowColumn (ContextualFlowLayout.kt:154)");
                                }
                                ComposerKt.sourceInformationMarkerStart(startRestartGroup, -1055903340, "CC(remember):ContextualFlowLayout.kt#9igjgp");
                                int i21 = 29360128 & i6;
                                boolean z = i21 == 8388608;
                                Object rememberedValue = startRestartGroup.rememberedValue();
                                if (z || rememberedValue == Composer.INSTANCE.getEmpty()) {
                                    rememberedValue = clip.createOverflowState$foundation_layout_release();
                                    startRestartGroup.updateRememberedValue(rememberedValue);
                                }
                                FlowLayoutOverflowState flowLayoutOverflowState = (FlowLayoutOverflowState) rememberedValue;
                                ComposerKt.sourceInformationMarkerEnd(startRestartGroup);
                                ComposerKt.sourceInformationMarkerStart(startRestartGroup, -1055899760, "CC(remember):ContextualFlowLayout.kt#9igjgp");
                                boolean z2 = i21 == 8388608;
                                Object rememberedValue2 = startRestartGroup.rememberedValue();
                                if (!z2) {
                                    obj = rememberedValue2;
                                }
                                ArrayList arrayList = new ArrayList();
                                clip.addOverflowComposables$foundation_layout_release(flowLayoutOverflowState, arrayList);
                                startRestartGroup.updateRememberedValue(arrayList);
                                obj = arrayList;
                                ComposerKt.sourceInformationMarkerEnd(startRestartGroup);
                                int i22 = i6 >> 6;
                                SubcomposeLayoutKt.SubcomposeLayout(modifier2, contextualColumnMeasureHelper(top, horizontal5, horizontal3, i19, i20, flowLayoutOverflowState, i, (List) obj, ComposableLambdaKt.rememberComposableLambda(1048264111, true, new Function4<Integer, FlowLineInfo, Composer, Integer, Unit>() { // from class: androidx.compose.foundation.layout.ContextualFlowLayoutKt$ContextualFlowColumn$measurePolicy$1
                                    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                                    /* JADX WARN: Multi-variable type inference failed */
                                    {
                                        super(4);
                                    }

                                    @Override // kotlin.jvm.functions.Function4
                                    public /* bridge */ /* synthetic */ Unit invoke(Integer num, FlowLineInfo flowLineInfo, Composer composer2, Integer num2) {
                                        invoke(num.intValue(), flowLineInfo, composer2, num2.intValue());
                                        return Unit.INSTANCE;
                                    }

                                    public final void invoke(int i23, FlowLineInfo flowLineInfo, Composer composer2, int i24) {
                                        ComposerKt.sourceInformation(composer2, "C180@8346L14:ContextualFlowLayout.kt#2w3rfo");
                                        if (ComposerKt.isTraceInProgress()) {
                                            ComposerKt.traceEventStart(1048264111, i24, -1, "androidx.compose.foundation.layout.ContextualFlowColumn.<anonymous> (ContextualFlowLayout.kt:173)");
                                        }
                                        function4.invoke(new ContextualFlowColumnScopeImpl(flowLineInfo.getLineIndex(), flowLineInfo.getPositionInLine(), flowLineInfo.getMaxCrossAxisSize(), flowLineInfo.getMaxMainAxisSize(), null), Integer.valueOf(i23), composer2, Integer.valueOf((i24 << 3) & 112));
                                        if (ComposerKt.isTraceInProgress()) {
                                            ComposerKt.traceEventEnd();
                                        }
                                    }
                                }, startRestartGroup, 54), startRestartGroup, (i22 & 14) | 100663296 | (i22 & 112) | (i22 & 896) | (i22 & V4Signature.MAX_SIGNING_INFOS_SIZE) | (i22 & 57344) | ((i6 << 18) & 3670016)), startRestartGroup, (i6 >> 3) & 14, 0);
                                if (ComposerKt.isTraceInProgress()) {
                                    ComposerKt.traceEventEnd();
                                }
                                contextualFlowColumnOverflow2 = clip;
                                vertical3 = top;
                                horizontal4 = horizontal5;
                                i15 = i19;
                                i16 = i20;
                            } else {
                                startRestartGroup.skipToGroupEnd();
                                horizontal4 = horizontal;
                                i15 = i2;
                                contextualFlowColumnOverflow2 = contextualFlowColumnOverflow;
                                vertical3 = vertical2;
                                i16 = i3;
                            }
                            final Modifier modifier3 = modifier2;
                            final Alignment.Horizontal horizontal6 = horizontal3;
                            endRestartGroup = startRestartGroup.endRestartGroup();
                            if (endRestartGroup == null) {
                                endRestartGroup.updateScope(new Function2<Composer, Integer, Unit>() { // from class: androidx.compose.foundation.layout.ContextualFlowLayoutKt$ContextualFlowColumn$1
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

                                    public final void invoke(Composer composer2, int i23) {
                                        ContextualFlowLayoutKt.ContextualFlowColumn(i, modifier3, vertical3, horizontal4, horizontal6, i15, i16, contextualFlowColumnOverflow2, function4, composer2, RecomposeScopeImplKt.updateChangedFlags(i4 | 1), i5);
                                    }
                                });
                                return;
                            }
                            return;
                        }
                        i6 |= i14;
                        if ((i5 & 256) == 0) {
                        }
                        if (!startRestartGroup.shouldExecute((38347923 & i6) == 38347922, i6 & 1)) {
                        }
                        final Modifier modifier32 = modifier2;
                        final Alignment.Horizontal horizontal62 = horizontal3;
                        endRestartGroup = startRestartGroup.endRestartGroup();
                        if (endRestartGroup == null) {
                        }
                    }
                    i6 |= i12;
                    i13 = i5 & 128;
                    if (i13 == 0) {
                    }
                    i6 |= i14;
                    if ((i5 & 256) == 0) {
                    }
                    if (!startRestartGroup.shouldExecute((38347923 & i6) == 38347922, i6 & 1)) {
                    }
                    final Modifier modifier322 = modifier2;
                    final Alignment.Horizontal horizontal622 = horizontal3;
                    endRestartGroup = startRestartGroup.endRestartGroup();
                    if (endRestartGroup == null) {
                    }
                }
                horizontal3 = horizontal2;
                i10 = i5 & 32;
                if (i10 == 0) {
                }
                i11 = i5 & 64;
                if (i11 == 0) {
                }
                i6 |= i12;
                i13 = i5 & 128;
                if (i13 == 0) {
                }
                i6 |= i14;
                if ((i5 & 256) == 0) {
                }
                if (!startRestartGroup.shouldExecute((38347923 & i6) == 38347922, i6 & 1)) {
                }
                final Modifier modifier3222 = modifier2;
                final Alignment.Horizontal horizontal6222 = horizontal3;
                endRestartGroup = startRestartGroup.endRestartGroup();
                if (endRestartGroup == null) {
                }
            }
            vertical2 = vertical;
            i8 = i5 & 8;
            if (i8 != 0) {
            }
            i9 = i5 & 16;
            if (i9 != 0) {
            }
            horizontal3 = horizontal2;
            i10 = i5 & 32;
            if (i10 == 0) {
            }
            i11 = i5 & 64;
            if (i11 == 0) {
            }
            i6 |= i12;
            i13 = i5 & 128;
            if (i13 == 0) {
            }
            i6 |= i14;
            if ((i5 & 256) == 0) {
            }
            if (!startRestartGroup.shouldExecute((38347923 & i6) == 38347922, i6 & 1)) {
            }
            final Modifier modifier32222 = modifier2;
            final Alignment.Horizontal horizontal62222 = horizontal3;
            endRestartGroup = startRestartGroup.endRestartGroup();
            if (endRestartGroup == null) {
            }
        }
        modifier2 = modifier;
        i7 = i5 & 4;
        if (i7 == 0) {
        }
        vertical2 = vertical;
        i8 = i5 & 8;
        if (i8 != 0) {
        }
        i9 = i5 & 16;
        if (i9 != 0) {
        }
        horizontal3 = horizontal2;
        i10 = i5 & 32;
        if (i10 == 0) {
        }
        i11 = i5 & 64;
        if (i11 == 0) {
        }
        i6 |= i12;
        i13 = i5 & 128;
        if (i13 == 0) {
        }
        i6 |= i14;
        if ((i5 & 256) == 0) {
        }
        if (!startRestartGroup.shouldExecute((38347923 & i6) == 38347922, i6 & 1)) {
        }
        final Modifier modifier322222 = modifier2;
        final Alignment.Horizontal horizontal622222 = horizontal3;
        endRestartGroup = startRestartGroup.endRestartGroup();
        if (endRestartGroup == null) {
        }
    }

    /* JADX WARN: Code restructure failed: missing block: B:22:0x0076, code lost:
    
        if (r30.changed(r4) == false) goto L35;
     */
    /* JADX WARN: Removed duplicated region for block: B:41:0x00db  */
    /* JADX WARN: Removed duplicated region for block: B:45:0x0113  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public static final Function2<SubcomposeMeasureScope, Constraints, MeasureResult> contextualRowMeasurementHelper(Arrangement.Horizontal horizontal, Arrangement.Vertical vertical, Alignment.Vertical vertical2, int i, int i2, FlowLayoutOverflowState flowLayoutOverflowState, int i3, List<? extends Function2<? super Composer, ? super Integer, Unit>> list, Function4<? super Integer, ? super FlowLineInfo, ? super Composer, ? super Integer, Unit> function4, Composer composer, int i4) {
        int i5;
        boolean z;
        boolean changed;
        Object rememberedValue;
        ComposerKt.sourceInformationMarkerStart(composer, 785825072, "C(contextualRowMeasurementHelper)P(1,8,3,4,5,7,2,6)395@16763L969:ContextualFlowLayout.kt#2w3rfo");
        if (ComposerKt.isTraceInProgress()) {
            ComposerKt.traceEventStart(785825072, i4, -1, "androidx.compose.foundation.layout.contextualRowMeasurementHelper (ContextualFlowLayout.kt:394)");
        }
        ComposerKt.sourceInformationMarkerStart(composer, 1139059380, "CC(remember):ContextualFlowLayout.kt#9igjgp");
        boolean z2 = ((((i4 & 14) ^ 6) > 4 && composer.changed(horizontal)) || (i4 & 6) == 4) | ((((i4 & 112) ^ 48) > 32 && composer.changed(vertical)) || (i4 & 48) == 32) | ((((i4 & 896) ^ AndroidBinXmlParser.Chunk.RES_XML_TYPE_RESOURCE_MAP) > 256 && composer.changed(vertical2)) || (i4 & AndroidBinXmlParser.Chunk.RES_XML_TYPE_RESOURCE_MAP) == 256);
        if (((i4 & V4Signature.MAX_SIGNING_INFOS_SIZE) ^ 3072) > 2048) {
            i5 = i;
        } else {
            i5 = i;
        }
        if ((i4 & 3072) != 2048) {
            z = false;
            changed = z2 | z | ((((57344 & i4) ^ 24576) <= 16384 && composer.changed(i2)) || (i4 & 24576) == 16384) | composer.changed(flowLayoutOverflowState) | ((((3670016 & i4) ^ 1572864) <= 1048576 && composer.changed(i3)) || (i4 & 1572864) == 1048576) | ((((234881024 & i4) ^ 100663296) > 67108864 && composer.changed(function4)) || (i4 & 100663296) == 67108864);
            rememberedValue = composer.rememberedValue();
            if (!changed || rememberedValue == Composer.INSTANCE.getEmpty()) {
                rememberedValue = new FlowMeasureLazyPolicy(true, horizontal, vertical, horizontal.getSpacing(), CrossAxisAlignment.INSTANCE.vertical$foundation_layout_release(vertical2), vertical.getSpacing(), i3, i2, i5, flowLayoutOverflowState, list, function4, null).getMeasurePolicy();
                composer.updateRememberedValue(rememberedValue);
            }
            Function2<SubcomposeMeasureScope, Constraints, MeasureResult> function2 = (Function2) rememberedValue;
            ComposerKt.sourceInformationMarkerEnd(composer);
            if (ComposerKt.isTraceInProgress()) {
                ComposerKt.traceEventEnd();
            }
            ComposerKt.sourceInformationMarkerEnd(composer);
            return function2;
        }
        z = true;
        if (((234881024 & i4) ^ 100663296) > 67108864) {
            changed = z2 | z | ((((57344 & i4) ^ 24576) <= 16384 && composer.changed(i2)) || (i4 & 24576) == 16384) | composer.changed(flowLayoutOverflowState) | ((((3670016 & i4) ^ 1572864) <= 1048576 && composer.changed(i3)) || (i4 & 1572864) == 1048576) | ((((234881024 & i4) ^ 100663296) > 67108864 && composer.changed(function4)) || (i4 & 100663296) == 67108864);
            rememberedValue = composer.rememberedValue();
            if (!changed) {
            }
            rememberedValue = new FlowMeasureLazyPolicy(true, horizontal, vertical, horizontal.getSpacing(), CrossAxisAlignment.INSTANCE.vertical$foundation_layout_release(vertical2), vertical.getSpacing(), i3, i2, i5, flowLayoutOverflowState, list, function4, null).getMeasurePolicy();
            composer.updateRememberedValue(rememberedValue);
            Function2<SubcomposeMeasureScope, Constraints, MeasureResult> function22 = (Function2) rememberedValue;
            ComposerKt.sourceInformationMarkerEnd(composer);
            if (ComposerKt.isTraceInProgress()) {
            }
            ComposerKt.sourceInformationMarkerEnd(composer);
            return function22;
        }
        changed = z2 | z | ((((57344 & i4) ^ 24576) <= 16384 && composer.changed(i2)) || (i4 & 24576) == 16384) | composer.changed(flowLayoutOverflowState) | ((((3670016 & i4) ^ 1572864) <= 1048576 && composer.changed(i3)) || (i4 & 1572864) == 1048576) | ((((234881024 & i4) ^ 100663296) > 67108864 && composer.changed(function4)) || (i4 & 100663296) == 67108864);
        rememberedValue = composer.rememberedValue();
        if (!changed) {
        }
        rememberedValue = new FlowMeasureLazyPolicy(true, horizontal, vertical, horizontal.getSpacing(), CrossAxisAlignment.INSTANCE.vertical$foundation_layout_release(vertical2), vertical.getSpacing(), i3, i2, i5, flowLayoutOverflowState, list, function4, null).getMeasurePolicy();
        composer.updateRememberedValue(rememberedValue);
        Function2<SubcomposeMeasureScope, Constraints, MeasureResult> function222 = (Function2) rememberedValue;
        ComposerKt.sourceInformationMarkerEnd(composer);
        if (ComposerKt.isTraceInProgress()) {
        }
        ComposerKt.sourceInformationMarkerEnd(composer);
        return function222;
    }

    /* JADX WARN: Code restructure failed: missing block: B:22:0x0076, code lost:
    
        if (r30.changed(r4) == false) goto L35;
     */
    /* JADX WARN: Removed duplicated region for block: B:41:0x00db  */
    /* JADX WARN: Removed duplicated region for block: B:45:0x0113  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public static final Function2<SubcomposeMeasureScope, Constraints, MeasureResult> contextualColumnMeasureHelper(Arrangement.Vertical vertical, Arrangement.Horizontal horizontal, Alignment.Horizontal horizontal2, int i, int i2, FlowLayoutOverflowState flowLayoutOverflowState, int i3, List<? extends Function2<? super Composer, ? super Integer, Unit>> list, Function4<? super Integer, ? super FlowLineInfo, ? super Composer, ? super Integer, Unit> function4, Composer composer, int i4) {
        int i5;
        boolean z;
        boolean changed;
        Object rememberedValue;
        ComposerKt.sourceInformationMarkerStart(composer, -1985535130, "C(contextualColumnMeasureHelper)P(8,1,3,4,5,7,2,6)435@18251L976:ContextualFlowLayout.kt#2w3rfo");
        if (ComposerKt.isTraceInProgress()) {
            ComposerKt.traceEventStart(-1985535130, i4, -1, "androidx.compose.foundation.layout.contextualColumnMeasureHelper (ContextualFlowLayout.kt:434)");
        }
        ComposerKt.sourceInformationMarkerStart(composer, -1978145909, "CC(remember):ContextualFlowLayout.kt#9igjgp");
        boolean z2 = ((((i4 & 14) ^ 6) > 4 && composer.changed(vertical)) || (i4 & 6) == 4) | ((((i4 & 112) ^ 48) > 32 && composer.changed(horizontal)) || (i4 & 48) == 32) | ((((i4 & 896) ^ AndroidBinXmlParser.Chunk.RES_XML_TYPE_RESOURCE_MAP) > 256 && composer.changed(horizontal2)) || (i4 & AndroidBinXmlParser.Chunk.RES_XML_TYPE_RESOURCE_MAP) == 256);
        if (((i4 & V4Signature.MAX_SIGNING_INFOS_SIZE) ^ 3072) > 2048) {
            i5 = i;
        } else {
            i5 = i;
        }
        if ((i4 & 3072) != 2048) {
            z = false;
            changed = z2 | z | ((((57344 & i4) ^ 24576) <= 16384 && composer.changed(i2)) || (i4 & 24576) == 16384) | composer.changed(flowLayoutOverflowState) | ((((3670016 & i4) ^ 1572864) <= 1048576 && composer.changed(i3)) || (i4 & 1572864) == 1048576) | ((((234881024 & i4) ^ 100663296) > 67108864 && composer.changed(function4)) || (i4 & 100663296) == 67108864);
            rememberedValue = composer.rememberedValue();
            if (!changed || rememberedValue == Composer.INSTANCE.getEmpty()) {
                rememberedValue = new FlowMeasureLazyPolicy(false, horizontal, vertical, vertical.getSpacing(), CrossAxisAlignment.INSTANCE.horizontal$foundation_layout_release(horizontal2), horizontal.getSpacing(), i3, i2, i5, flowLayoutOverflowState, list, function4, null).getMeasurePolicy();
                composer.updateRememberedValue(rememberedValue);
            }
            Function2<SubcomposeMeasureScope, Constraints, MeasureResult> function2 = (Function2) rememberedValue;
            ComposerKt.sourceInformationMarkerEnd(composer);
            if (ComposerKt.isTraceInProgress()) {
                ComposerKt.traceEventEnd();
            }
            ComposerKt.sourceInformationMarkerEnd(composer);
            return function2;
        }
        z = true;
        if (((234881024 & i4) ^ 100663296) > 67108864) {
            changed = z2 | z | ((((57344 & i4) ^ 24576) <= 16384 && composer.changed(i2)) || (i4 & 24576) == 16384) | composer.changed(flowLayoutOverflowState) | ((((3670016 & i4) ^ 1572864) <= 1048576 && composer.changed(i3)) || (i4 & 1572864) == 1048576) | ((((234881024 & i4) ^ 100663296) > 67108864 && composer.changed(function4)) || (i4 & 100663296) == 67108864);
            rememberedValue = composer.rememberedValue();
            if (!changed) {
            }
            rememberedValue = new FlowMeasureLazyPolicy(false, horizontal, vertical, vertical.getSpacing(), CrossAxisAlignment.INSTANCE.horizontal$foundation_layout_release(horizontal2), horizontal.getSpacing(), i3, i2, i5, flowLayoutOverflowState, list, function4, null).getMeasurePolicy();
            composer.updateRememberedValue(rememberedValue);
            Function2<SubcomposeMeasureScope, Constraints, MeasureResult> function22 = (Function2) rememberedValue;
            ComposerKt.sourceInformationMarkerEnd(composer);
            if (ComposerKt.isTraceInProgress()) {
            }
            ComposerKt.sourceInformationMarkerEnd(composer);
            return function22;
        }
        changed = z2 | z | ((((57344 & i4) ^ 24576) <= 16384 && composer.changed(i2)) || (i4 & 24576) == 16384) | composer.changed(flowLayoutOverflowState) | ((((3670016 & i4) ^ 1572864) <= 1048576 && composer.changed(i3)) || (i4 & 1572864) == 1048576) | ((((234881024 & i4) ^ 100663296) > 67108864 && composer.changed(function4)) || (i4 & 100663296) == 67108864);
        rememberedValue = composer.rememberedValue();
        if (!changed) {
        }
        rememberedValue = new FlowMeasureLazyPolicy(false, horizontal, vertical, vertical.getSpacing(), CrossAxisAlignment.INSTANCE.horizontal$foundation_layout_release(horizontal2), horizontal.getSpacing(), i3, i2, i5, flowLayoutOverflowState, list, function4, null).getMeasurePolicy();
        composer.updateRememberedValue(rememberedValue);
        Function2<SubcomposeMeasureScope, Constraints, MeasureResult> function222 = (Function2) rememberedValue;
        ComposerKt.sourceInformationMarkerEnd(composer);
        if (ComposerKt.isTraceInProgress()) {
        }
        ComposerKt.sourceInformationMarkerEnd(composer);
        return function222;
    }
}
