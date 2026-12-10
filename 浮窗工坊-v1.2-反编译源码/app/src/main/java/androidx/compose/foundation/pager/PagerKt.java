package androidx.compose.foundation.pager;

import androidx.compose.foundation.OverscrollEffect;
import androidx.compose.foundation.OverscrollKt;
import androidx.compose.foundation.gestures.Orientation;
import androidx.compose.foundation.gestures.TargetedFlingBehavior;
import androidx.compose.foundation.gestures.snapping.SnapPosition;
import androidx.compose.foundation.layout.PaddingKt;
import androidx.compose.foundation.layout.PaddingValues;
import androidx.compose.foundation.pager.PageSize;
import androidx.compose.p000ui.Alignment;
import androidx.compose.p000ui.Modifier;
import androidx.compose.p000ui.input.nestedscroll.NestedScrollConnection;
import androidx.compose.p000ui.semantics.SemanticsModifierKt;
import androidx.compose.p000ui.semantics.SemanticsPropertiesKt;
import androidx.compose.p000ui.semantics.SemanticsPropertyReceiver;
import androidx.compose.p000ui.unit.C0723Dp;
import androidx.compose.runtime.Composer;
import androidx.compose.runtime.ComposerKt;
import androidx.compose.runtime.RecomposeScopeImplKt;
import androidx.compose.runtime.ScopeUpdateScope;
import androidx.core.view.accessibility.AccessibilityEventCompat;
import androidx.profileinstaller.ProfileVerifier;
import com.android.apksig.internal.apk.AndroidBinXmlParser;
import com.android.apksig.internal.apk.p006v4.V4Signature;
import kotlin.Deprecated;
import kotlin.DeprecationLevel;
import kotlin.Metadata;
import kotlin.Unit;
import kotlin.jvm.functions.Function0;
import kotlin.jvm.functions.Function1;
import kotlin.jvm.functions.Function2;
import kotlin.jvm.functions.Function4;
import kotlin.math.MathKt;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineScope;
import org.antlr.stringtemplate.language.ASTExpr;

/* compiled from: Pager.kt */
@Metadata(m216d1 = {"\u0000\u009e\u0001\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\b\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0002\b\u0006\n\u0002\u0018\u0002\n\u0002\u0010\u000e\n\u0002\b\u0007\n\u0002\u0010\u0007\n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0000\u001aâ\u0001\u0010\u0000\u001a\u00020\u00012\u0006\u0010\u0002\u001a\u00020\u00032\b\b\u0002\u0010\u0004\u001a\u00020\u00052\b\b\u0002\u0010\u0006\u001a\u00020\u00072\b\b\u0002\u0010\b\u001a\u00020\t2\b\b\u0002\u0010\n\u001a\u00020\u000b2\b\b\u0002\u0010\f\u001a\u00020\r2\b\b\u0002\u0010\u000e\u001a\u00020\u000f2\b\b\u0002\u0010\u0010\u001a\u00020\u00112\b\b\u0002\u0010\u0012\u001a\u00020\u00132\b\b\u0002\u0010\u0014\u001a\u00020\u00132%\b\u0002\u0010\u0015\u001a\u001f\u0012\u0013\u0012\u00110\u000b¢\u0006\f\b\u0017\u0012\b\b\u0018\u0012\u0004\b\b(\u0019\u0012\u0004\u0012\u00020\u001a\u0018\u00010\u00162\b\b\u0002\u0010\u001b\u001a\u00020\u001c2\b\b\u0002\u0010\u001d\u001a\u00020\u001e21\u0010\u001f\u001a-\u0012\u0004\u0012\u00020!\u0012\u0013\u0012\u00110\u000b¢\u0006\f\b\u0017\u0012\b\b\u0018\u0012\u0004\b\b(\"\u0012\u0004\u0012\u00020\u00010 ¢\u0006\u0002\b#¢\u0006\u0002\b$H\u0007ø\u0001\u0000¢\u0006\u0004\b%\u0010&\u001aî\u0001\u0010\u0000\u001a\u00020\u00012\u0006\u0010\u0002\u001a\u00020\u00032\b\b\u0002\u0010\u0004\u001a\u00020\u00052\b\b\u0002\u0010\u0006\u001a\u00020\u00072\b\b\u0002\u0010\b\u001a\u00020\t2\b\b\u0002\u0010\n\u001a\u00020\u000b2\b\b\u0002\u0010\f\u001a\u00020\r2\b\b\u0002\u0010\u000e\u001a\u00020\u000f2\b\b\u0002\u0010\u0010\u001a\u00020\u00112\b\b\u0002\u0010\u0012\u001a\u00020\u00132\b\b\u0002\u0010\u0014\u001a\u00020\u00132%\b\u0002\u0010\u0015\u001a\u001f\u0012\u0013\u0012\u00110\u000b¢\u0006\f\b\u0017\u0012\b\b\u0018\u0012\u0004\b\b(\u0019\u0012\u0004\u0012\u00020\u001a\u0018\u00010\u00162\b\b\u0002\u0010\u001b\u001a\u00020\u001c2\b\b\u0002\u0010\u001d\u001a\u00020\u001e2\n\b\u0002\u0010'\u001a\u0004\u0018\u00010(21\u0010\u001f\u001a-\u0012\u0004\u0012\u00020!\u0012\u0013\u0012\u00110\u000b¢\u0006\f\b\u0017\u0012\b\b\u0018\u0012\u0004\b\b(\"\u0012\u0004\u0012\u00020\u00010 ¢\u0006\u0002\b#¢\u0006\u0002\b$H\u0007ø\u0001\u0000¢\u0006\u0004\b)\u0010*\u001aâ\u0001\u0010+\u001a\u00020\u00012\u0006\u0010\u0002\u001a\u00020\u00032\b\b\u0002\u0010\u0004\u001a\u00020\u00052\b\b\u0002\u0010\u0006\u001a\u00020\u00072\b\b\u0002\u0010\b\u001a\u00020\t2\b\b\u0002\u0010\n\u001a\u00020\u000b2\b\b\u0002\u0010\f\u001a\u00020\r2\b\b\u0002\u0010,\u001a\u00020-2\b\b\u0002\u0010\u0010\u001a\u00020\u00112\b\b\u0002\u0010\u0012\u001a\u00020\u00132\b\b\u0002\u0010\u0014\u001a\u00020\u00132%\b\u0002\u0010\u0015\u001a\u001f\u0012\u0013\u0012\u00110\u000b¢\u0006\f\b\u0017\u0012\b\b\u0018\u0012\u0004\b\b(\u0019\u0012\u0004\u0012\u00020\u001a\u0018\u00010\u00162\b\b\u0002\u0010\u001b\u001a\u00020\u001c2\b\b\u0002\u0010\u001d\u001a\u00020\u001e21\u0010\u001f\u001a-\u0012\u0004\u0012\u00020!\u0012\u0013\u0012\u00110\u000b¢\u0006\f\b\u0017\u0012\b\b\u0018\u0012\u0004\b\b(\"\u0012\u0004\u0012\u00020\u00010 ¢\u0006\u0002\b#¢\u0006\u0002\b$H\u0007ø\u0001\u0000¢\u0006\u0004\b.\u0010/\u001aî\u0001\u0010+\u001a\u00020\u00012\u0006\u0010\u0002\u001a\u00020\u00032\b\b\u0002\u0010\u0004\u001a\u00020\u00052\b\b\u0002\u0010\u0006\u001a\u00020\u00072\b\b\u0002\u0010\b\u001a\u00020\t2\b\b\u0002\u0010\n\u001a\u00020\u000b2\b\b\u0002\u0010\f\u001a\u00020\r2\b\b\u0002\u0010,\u001a\u00020-2\b\b\u0002\u0010\u0010\u001a\u00020\u00112\b\b\u0002\u0010\u0012\u001a\u00020\u00132\b\b\u0002\u0010\u0014\u001a\u00020\u00132%\b\u0002\u0010\u0015\u001a\u001f\u0012\u0013\u0012\u00110\u000b¢\u0006\f\b\u0017\u0012\b\b\u0018\u0012\u0004\b\b(\u0019\u0012\u0004\u0012\u00020\u001a\u0018\u00010\u00162\b\b\u0002\u0010\u001b\u001a\u00020\u001c2\b\b\u0002\u0010\u001d\u001a\u00020\u001e2\n\b\u0002\u0010'\u001a\u0004\u0018\u00010(21\u0010\u001f\u001a-\u0012\u0004\u0012\u00020!\u0012\u0013\u0012\u00110\u000b¢\u0006\f\b\u0017\u0012\b\b\u0018\u0012\u0004\b\b(\"\u0012\u0004\u0012\u00020\u00010 ¢\u0006\u0002\b#¢\u0006\u0002\b$H\u0007ø\u0001\u0000¢\u0006\u0004\b0\u00101\u001a\u0017\u00102\u001a\u00020\u00012\f\u00103\u001a\b\u0012\u0004\u0012\u00020504H\u0082\b\u001aL\u00106\u001a\u00020\u000b*\u00020\u001e2\u0006\u00107\u001a\u00020\u000b2\u0006\u0010\b\u001a\u00020\u000b2\u0006\u00108\u001a\u00020\u000b2\u0006\u00109\u001a\u00020\u000b2\u0006\u0010:\u001a\u00020\u000b2\u0006\u0010;\u001a\u00020\u000b2\u0006\u0010<\u001a\u00020=2\u0006\u0010>\u001a\u00020\u000bH\u0000\u001a,\u0010?\u001a\u00020\u0005*\u00020\u00052\u0006\u0010\u0002\u001a\u00020\u00032\u0006\u0010@\u001a\u00020\u00132\u0006\u0010A\u001a\u00020B2\u0006\u0010\u0012\u001a\u00020\u0013H\u0000\u0082\u0002\u0007\n\u0005\b¡\u001e0\u0001¨\u0006C"}, m217d2 = {"HorizontalPager", "", "state", "Landroidx/compose/foundation/pager/PagerState;", "modifier", "Landroidx/compose/ui/Modifier;", "contentPadding", "Landroidx/compose/foundation/layout/PaddingValues;", "pageSize", "Landroidx/compose/foundation/pager/PageSize;", "beyondViewportPageCount", "", "pageSpacing", "Landroidx/compose/ui/unit/Dp;", "verticalAlignment", "Landroidx/compose/ui/Alignment$Vertical;", "flingBehavior", "Landroidx/compose/foundation/gestures/TargetedFlingBehavior;", "userScrollEnabled", "", "reverseLayout", ASTExpr.DEFAULT_MAP_KEY_NAME, "Lkotlin/Function1;", "Lkotlin/ParameterName;", "name", "index", "", "pageNestedScrollConnection", "Landroidx/compose/ui/input/nestedscroll/NestedScrollConnection;", "snapPosition", "Landroidx/compose/foundation/gestures/snapping/SnapPosition;", "pageContent", "Lkotlin/Function2;", "Landroidx/compose/foundation/pager/PagerScope;", "page", "Landroidx/compose/runtime/Composable;", "Lkotlin/ExtensionFunctionType;", "HorizontalPager-oI3XNZo", "(Landroidx/compose/foundation/pager/PagerState;Landroidx/compose/ui/Modifier;Landroidx/compose/foundation/layout/PaddingValues;Landroidx/compose/foundation/pager/PageSize;IFLandroidx/compose/ui/Alignment$Vertical;Landroidx/compose/foundation/gestures/TargetedFlingBehavior;ZZLkotlin/jvm/functions/Function1;Landroidx/compose/ui/input/nestedscroll/NestedScrollConnection;Landroidx/compose/foundation/gestures/snapping/SnapPosition;Lkotlin/jvm/functions/Function4;Landroidx/compose/runtime/Composer;III)V", "overscrollEffect", "Landroidx/compose/foundation/OverscrollEffect;", "HorizontalPager--8jOkeI", "(Landroidx/compose/foundation/pager/PagerState;Landroidx/compose/ui/Modifier;Landroidx/compose/foundation/layout/PaddingValues;Landroidx/compose/foundation/pager/PageSize;IFLandroidx/compose/ui/Alignment$Vertical;Landroidx/compose/foundation/gestures/TargetedFlingBehavior;ZZLkotlin/jvm/functions/Function1;Landroidx/compose/ui/input/nestedscroll/NestedScrollConnection;Landroidx/compose/foundation/gestures/snapping/SnapPosition;Landroidx/compose/foundation/OverscrollEffect;Lkotlin/jvm/functions/Function4;Landroidx/compose/runtime/Composer;III)V", "VerticalPager", "horizontalAlignment", "Landroidx/compose/ui/Alignment$Horizontal;", "VerticalPager-oI3XNZo", "(Landroidx/compose/foundation/pager/PagerState;Landroidx/compose/ui/Modifier;Landroidx/compose/foundation/layout/PaddingValues;Landroidx/compose/foundation/pager/PageSize;IFLandroidx/compose/ui/Alignment$Horizontal;Landroidx/compose/foundation/gestures/TargetedFlingBehavior;ZZLkotlin/jvm/functions/Function1;Landroidx/compose/ui/input/nestedscroll/NestedScrollConnection;Landroidx/compose/foundation/gestures/snapping/SnapPosition;Lkotlin/jvm/functions/Function4;Landroidx/compose/runtime/Composer;III)V", "VerticalPager--8jOkeI", "(Landroidx/compose/foundation/pager/PagerState;Landroidx/compose/ui/Modifier;Landroidx/compose/foundation/layout/PaddingValues;Landroidx/compose/foundation/pager/PageSize;IFLandroidx/compose/ui/Alignment$Horizontal;Landroidx/compose/foundation/gestures/TargetedFlingBehavior;ZZLkotlin/jvm/functions/Function1;Landroidx/compose/ui/input/nestedscroll/NestedScrollConnection;Landroidx/compose/foundation/gestures/snapping/SnapPosition;Landroidx/compose/foundation/OverscrollEffect;Lkotlin/jvm/functions/Function4;Landroidx/compose/runtime/Composer;III)V", "debugLog", "generateMsg", "Lkotlin/Function0;", "", "currentPageOffset", "layoutSize", "spaceBetweenPages", "beforeContentPadding", "afterContentPadding", "currentPage", "currentPageOffsetFraction", "", "pageCount", "pagerSemantics", "isVertical", "scope", "Lkotlinx/coroutines/CoroutineScope;", "foundation_release"}, m218k = 2, m219mv = {1, 9, 0}, m221xi = 48)
/* loaded from: classes.dex */
public final class PagerKt {
    private static final void debugLog(Function0<String> function0) {
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Removed duplicated region for block: B:101:? A[RETURN, SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:10:0x004d  */
    /* JADX WARN: Removed duplicated region for block: B:13:0x006b  */
    /* JADX WARN: Removed duplicated region for block: B:142:0x03a6  */
    /* JADX WARN: Removed duplicated region for block: B:144:0x01b2  */
    /* JADX WARN: Removed duplicated region for block: B:150:0x0180  */
    /* JADX WARN: Removed duplicated region for block: B:158:0x0173  */
    /* JADX WARN: Removed duplicated region for block: B:159:0x0143  */
    /* JADX WARN: Removed duplicated region for block: B:167:0x0122  */
    /* JADX WARN: Removed duplicated region for block: B:16:0x0089  */
    /* JADX WARN: Removed duplicated region for block: B:179:0x00fa  */
    /* JADX WARN: Removed duplicated region for block: B:180:0x00cb  */
    /* JADX WARN: Removed duplicated region for block: B:187:0x00ad  */
    /* JADX WARN: Removed duplicated region for block: B:194:0x008c  */
    /* JADX WARN: Removed duplicated region for block: B:201:0x006e  */
    /* JADX WARN: Removed duplicated region for block: B:208:0x0050  */
    /* JADX WARN: Removed duplicated region for block: B:20:0x00a8  */
    /* JADX WARN: Removed duplicated region for block: B:23:0x00c6  */
    /* JADX WARN: Removed duplicated region for block: B:26:0x00e4  */
    /* JADX WARN: Removed duplicated region for block: B:34:0x0102  */
    /* JADX WARN: Removed duplicated region for block: B:42:0x011b  */
    /* JADX WARN: Removed duplicated region for block: B:45:0x0140  */
    /* JADX WARN: Removed duplicated region for block: B:48:0x015d  */
    /* JADX WARN: Removed duplicated region for block: B:56:0x017b  */
    /* JADX WARN: Removed duplicated region for block: B:59:0x0199  */
    /* JADX WARN: Removed duplicated region for block: B:67:0x01af  */
    /* JADX WARN: Removed duplicated region for block: B:70:0x01d1  */
    /* JADX WARN: Removed duplicated region for block: B:75:0x01e3  */
    /* JADX WARN: Removed duplicated region for block: B:98:0x03c5  */
    /* JADX WARN: Type inference failed for: r4v10 */
    /* JADX WARN: Type inference failed for: r4v3 */
    /* JADX WARN: Type inference failed for: r4v4, types: [int] */
    /* renamed from: HorizontalPager--8jOkeI, reason: not valid java name */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public static final void m1342HorizontalPager8jOkeI(final PagerState pagerState, Modifier modifier, PaddingValues paddingValues, PageSize pageSize, int i, float f, Alignment.Vertical vertical, TargetedFlingBehavior targetedFlingBehavior, boolean z, boolean z2, Function1<? super Integer, ? extends Object> function1, NestedScrollConnection nestedScrollConnection, SnapPosition snapPosition, OverscrollEffect overscrollEffect, final Function4<? super PagerScope, ? super Integer, ? super Composer, ? super Integer, Unit> function4, Composer composer, final int i2, final int i3, final int i4) {
        int i5;
        Modifier modifier2;
        int i6;
        int i7;
        int i8;
        final int i9;
        int i10;
        float f2;
        int i11;
        Alignment.Vertical vertical2;
        TargetedFlingBehavior targetedFlingBehavior2;
        int i12;
        int i13;
        int i14;
        int i15;
        int i16;
        int i17;
        int i18;
        int i19;
        int i20;
        int i21;
        int i22;
        Composer composer2;
        final PaddingValues paddingValues2;
        final PageSize pageSize2;
        final boolean z3;
        final boolean z4;
        final Function1<? super Integer, ? extends Object> function12;
        final NestedScrollConnection nestedScrollConnection2;
        final SnapPosition snapPosition2;
        final float f3;
        final Modifier modifier3;
        final Alignment.Vertical vertical3;
        final TargetedFlingBehavior targetedFlingBehavior3;
        final OverscrollEffect overscrollEffect2;
        ScopeUpdateScope endRestartGroup;
        PagerState pagerState2;
        ?? r4;
        int i23;
        int i24;
        NestedScrollConnection nestedScrollConnection3;
        int i25;
        Function1<? super Integer, ? extends Object> function13;
        NestedScrollConnection nestedScrollConnection4;
        int i26;
        PaddingValues paddingValues3;
        TargetedFlingBehavior targetedFlingBehavior4;
        PageSize pageSize3;
        boolean z5;
        int i27;
        float f4;
        int i28;
        boolean z6;
        SnapPosition snapPosition3;
        Modifier modifier4;
        OverscrollEffect overscrollEffect3;
        int i29;
        Composer startRestartGroup = composer.startRestartGroup(-1372972868);
        ComposerKt.sourceInformation(startRestartGroup, "C(HorizontalPager)P(12,4,1,8!1,9:c#ui.unit.Dp,14!1,13,10!1,7,11)130@7467L706:Pager.kt#g6yjnt");
        if ((i4 & 1) != 0) {
            i5 = i2 | 6;
        } else if ((i2 & 6) == 0) {
            i5 = (startRestartGroup.changed(pagerState) ? 4 : 2) | i2;
        } else {
            i5 = i2;
        }
        int i30 = i4 & 2;
        if (i30 != 0) {
            i5 |= 48;
        } else if ((i2 & 48) == 0) {
            modifier2 = modifier;
            i5 |= startRestartGroup.changed(modifier2) ? 32 : 16;
            i6 = i4 & 4;
            if (i6 == 0) {
                i5 |= AndroidBinXmlParser.Chunk.RES_XML_TYPE_RESOURCE_MAP;
            } else if ((i2 & AndroidBinXmlParser.Chunk.RES_XML_TYPE_RESOURCE_MAP) == 0) {
                i5 |= startRestartGroup.changed(paddingValues) ? 256 : 128;
            }
            i7 = i4 & 8;
            int i31 = 1024;
            if (i7 == 0) {
                i5 |= 3072;
            } else if ((i2 & 3072) == 0) {
                i5 |= startRestartGroup.changed(pageSize) ? 2048 : 1024;
            }
            i8 = i4 & 16;
            if (i8 == 0) {
                i5 |= 24576;
            } else if ((i2 & 24576) == 0) {
                i9 = i;
                i5 |= startRestartGroup.changed(i9) ? 16384 : 8192;
                i10 = i4 & 32;
                if (i10 != 0) {
                    i5 |= ProfileVerifier.CompilationStatus.f197xf2722a21;
                    f2 = f;
                } else {
                    f2 = f;
                    if ((i2 & ProfileVerifier.CompilationStatus.f197xf2722a21) == 0) {
                        i5 |= startRestartGroup.changed(f2) ? 131072 : 65536;
                    }
                }
                i11 = i4 & 64;
                if (i11 != 0) {
                    i5 |= 1572864;
                    vertical2 = vertical;
                } else {
                    vertical2 = vertical;
                    if ((i2 & 1572864) == 0) {
                        i5 |= startRestartGroup.changed(vertical2) ? 1048576 : 524288;
                    }
                }
                if ((i2 & 12582912) == 0) {
                    if ((i4 & 128) == 0) {
                        targetedFlingBehavior2 = targetedFlingBehavior;
                        if (startRestartGroup.changed(targetedFlingBehavior2)) {
                            i29 = 8388608;
                            i5 |= i29;
                        }
                    } else {
                        targetedFlingBehavior2 = targetedFlingBehavior;
                    }
                    i29 = 4194304;
                    i5 |= i29;
                } else {
                    targetedFlingBehavior2 = targetedFlingBehavior;
                }
                i12 = i4 & 256;
                if (i12 == 0) {
                    i13 = (i2 & 100663296) == 0 ? startRestartGroup.changed(z) ? AccessibilityEventCompat.TYPE_VIEW_TARGETED_BY_SCROLL : 33554432 : 100663296;
                    i14 = i4 & 512;
                    if (i14 == 0) {
                        i16 = i5 | 805306368;
                        i15 = i14;
                    } else {
                        if ((i2 & 805306368) == 0) {
                            i15 = i14;
                            i5 |= startRestartGroup.changed(z2) ? 536870912 : 268435456;
                        } else {
                            i15 = i14;
                        }
                        i16 = i5;
                    }
                    i17 = i4 & 1024;
                    if (i17 == 0) {
                        i18 = i3 | 6;
                    } else if ((i3 & 6) == 0) {
                        i18 = i3 | (startRestartGroup.changedInstance(function1) ? 4 : 2);
                    } else {
                        i18 = i3;
                    }
                    if ((i3 & 48) != 0) {
                        i19 = i17;
                        i18 |= ((i4 & 2048) == 0 && startRestartGroup.changedInstance(nestedScrollConnection)) ? 32 : 16;
                    } else {
                        i19 = i17;
                    }
                    int i32 = i18;
                    i20 = i4 & 4096;
                    if (i20 == 0) {
                        i21 = i32 | AndroidBinXmlParser.Chunk.RES_XML_TYPE_RESOURCE_MAP;
                    } else {
                        i21 = i32;
                        if ((i3 & AndroidBinXmlParser.Chunk.RES_XML_TYPE_RESOURCE_MAP) == 0) {
                            i21 |= startRestartGroup.changed(snapPosition) ? 256 : 128;
                        }
                    }
                    if ((i3 & 3072) == 0) {
                        if ((i4 & 8192) == 0 && startRestartGroup.changed(overscrollEffect)) {
                            i31 = 2048;
                        }
                        i21 |= i31;
                    }
                    i22 = i21;
                    if ((i4 & 16384) == 0) {
                        i22 |= 24576;
                    } else if ((i3 & 24576) == 0) {
                        i22 |= startRestartGroup.changedInstance(function4) ? 16384 : 8192;
                    }
                    if (!startRestartGroup.shouldExecute((i16 & 306783379) == 306783378 || (i22 & 9363) != 9362, i16 & 1)) {
                        startRestartGroup.startDefaults();
                        ComposerKt.sourceInformation(startRestartGroup, "120@6993L28,125@7217L57,127@7371L26");
                        if ((i2 & 1) == 0 || startRestartGroup.getDefaultsInvalid()) {
                            Modifier modifier5 = i30 != 0 ? Modifier.INSTANCE : modifier2;
                            PaddingValues m1091PaddingValues0680j_4 = i6 != 0 ? PaddingKt.m1091PaddingValues0680j_4(C0723Dp.m7377constructorimpl(0.0f)) : paddingValues;
                            PageSize pageSize4 = i7 != 0 ? PageSize.Fill.INSTANCE : pageSize;
                            int i33 = i8 != 0 ? 0 : i9;
                            float m7377constructorimpl = i10 != 0 ? C0723Dp.m7377constructorimpl(0.0f) : f2;
                            if (i11 != 0) {
                                vertical2 = Alignment.INSTANCE.getCenterVertically();
                            }
                            if ((i4 & 128) != 0) {
                                i23 = i20;
                                i24 = i22;
                                pagerState2 = pagerState;
                                TargetedFlingBehavior flingBehavior = PagerDefaults.INSTANCE.flingBehavior(pagerState2, null, null, null, 0.0f, startRestartGroup, (i16 & 14) | ProfileVerifier.CompilationStatus.f197xf2722a21, 30);
                                i16 &= -29360129;
                                r4 = 0;
                                targetedFlingBehavior2 = flingBehavior;
                            } else {
                                pagerState2 = pagerState;
                                r4 = 0;
                                i23 = i20;
                                i24 = i22;
                            }
                            boolean z7 = i12 == 0 ? z : true;
                            boolean z8 = i15 != 0 ? r4 : z2;
                            Function1<? super Integer, ? extends Object> function14 = i19 != 0 ? null : function1;
                            if ((i4 & 2048) != 0) {
                                nestedScrollConnection3 = PagerDefaults.INSTANCE.pageNestedScrollConnection(pagerState2, Orientation.Horizontal, startRestartGroup, (i16 & 14) | 432);
                                i25 = i24 & (-113);
                            } else {
                                nestedScrollConnection3 = nestedScrollConnection;
                                i25 = i24;
                            }
                            SnapPosition.Start start = i23 != 0 ? SnapPosition.Start.INSTANCE : snapPosition;
                            if ((i4 & 8192) != 0) {
                                SnapPosition snapPosition4 = start;
                                overscrollEffect3 = OverscrollKt.rememberOverscrollEffect(startRestartGroup, r4);
                                i26 = i25 & (-7169);
                                targetedFlingBehavior4 = targetedFlingBehavior2;
                                snapPosition3 = snapPosition4;
                                function13 = function14;
                                nestedScrollConnection4 = nestedScrollConnection3;
                                composer2 = startRestartGroup;
                                paddingValues3 = m1091PaddingValues0680j_4;
                                pageSize3 = pageSize4;
                                z5 = z7;
                                i27 = i33;
                                f4 = m7377constructorimpl;
                                i28 = i16;
                                z6 = z8;
                                modifier4 = modifier5;
                            } else {
                                function13 = function14;
                                nestedScrollConnection4 = nestedScrollConnection3;
                                i26 = i25;
                                composer2 = startRestartGroup;
                                paddingValues3 = m1091PaddingValues0680j_4;
                                targetedFlingBehavior4 = targetedFlingBehavior2;
                                pageSize3 = pageSize4;
                                z5 = z7;
                                i27 = i33;
                                f4 = m7377constructorimpl;
                                i28 = i16;
                                z6 = z8;
                                snapPosition3 = start;
                                modifier4 = modifier5;
                                overscrollEffect3 = overscrollEffect;
                            }
                        } else {
                            startRestartGroup.skipToGroupEnd();
                            if ((i4 & 128) != 0) {
                                i16 &= -29360129;
                            }
                            if ((i4 & 2048) != 0) {
                                i22 &= -113;
                            }
                            if ((i4 & 8192) != 0) {
                                i22 &= -7169;
                            }
                            paddingValues3 = paddingValues;
                            pageSize3 = pageSize;
                            z6 = z2;
                            function13 = function1;
                            nestedScrollConnection4 = nestedScrollConnection;
                            i26 = i22;
                            composer2 = startRestartGroup;
                            f4 = f2;
                            modifier4 = modifier2;
                            i28 = i16;
                            z5 = z;
                            overscrollEffect3 = overscrollEffect;
                            i27 = i9;
                            targetedFlingBehavior4 = targetedFlingBehavior2;
                            snapPosition3 = snapPosition;
                        }
                        composer2.endDefaults();
                        Modifier modifier6 = modifier4;
                        if (ComposerKt.isTraceInProgress()) {
                            ComposerKt.traceEventStart(-1372972868, i28, i26, "androidx.compose.foundation.pager.HorizontalPager (Pager.kt:129)");
                        }
                        int i34 = i26;
                        Orientation orientation = Orientation.Horizontal;
                        Alignment.Horizontal centerHorizontally = Alignment.INSTANCE.getCenterHorizontally();
                        int i35 = i28 >> 6;
                        int i36 = i28 << 12;
                        int i37 = ((i28 >> 3) & 14) | 24576 | ((i28 << 3) & 112) | (i28 & 896) | ((i28 >> 18) & V4Signature.MAX_SIGNING_INFOS_SIZE) | (i35 & 458752) | (i35 & 3670016) | ((i34 << 12) & 29360128) | (i36 & 234881024) | (i36 & 1879048192);
                        int i38 = ((i28 >> 9) & 14) | 3072 | (i34 & 112);
                        int i39 = i34 << 6;
                        LazyLayoutPagerKt.m1338PagereLwUrMk(modifier6, pagerState, paddingValues3, z6, orientation, targetedFlingBehavior4, z5, overscrollEffect3, i27, f4, pageSize3, nestedScrollConnection4, function13, centerHorizontally, vertical2, snapPosition3, function4, composer2, i37, i38 | (i39 & 896) | (i35 & 57344) | ((i34 << 9) & 458752) | (i39 & 3670016), 0);
                        if (ComposerKt.isTraceInProgress()) {
                            ComposerKt.traceEventEnd();
                        }
                        int i40 = i27;
                        targetedFlingBehavior3 = targetedFlingBehavior4;
                        i9 = i40;
                        float f5 = f4;
                        z3 = z5;
                        f3 = f5;
                        Alignment.Vertical vertical4 = vertical2;
                        overscrollEffect2 = overscrollEffect3;
                        vertical3 = vertical4;
                        Function1<? super Integer, ? extends Object> function15 = function13;
                        nestedScrollConnection2 = nestedScrollConnection4;
                        function12 = function15;
                        pageSize2 = pageSize3;
                        snapPosition2 = snapPosition3;
                        z4 = z6;
                        paddingValues2 = paddingValues3;
                        modifier3 = modifier6;
                    } else {
                        composer2 = startRestartGroup;
                        composer2.skipToGroupEnd();
                        paddingValues2 = paddingValues;
                        pageSize2 = pageSize;
                        z3 = z;
                        z4 = z2;
                        function12 = function1;
                        nestedScrollConnection2 = nestedScrollConnection;
                        snapPosition2 = snapPosition;
                        f3 = f2;
                        modifier3 = modifier2;
                        vertical3 = vertical2;
                        targetedFlingBehavior3 = targetedFlingBehavior2;
                        overscrollEffect2 = overscrollEffect;
                    }
                    endRestartGroup = composer2.endRestartGroup();
                    if (endRestartGroup == null) {
                        endRestartGroup.updateScope(new Function2<Composer, Integer, Unit>() { // from class: androidx.compose.foundation.pager.PagerKt$HorizontalPager$1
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

                            public final void invoke(Composer composer3, int i41) {
                                PagerKt.m1342HorizontalPager8jOkeI(PagerState.this, modifier3, paddingValues2, pageSize2, i9, f3, vertical3, targetedFlingBehavior3, z3, z4, function12, nestedScrollConnection2, snapPosition2, overscrollEffect2, function4, composer3, RecomposeScopeImplKt.updateChangedFlags(i2 | 1), RecomposeScopeImplKt.updateChangedFlags(i3), i4);
                            }
                        });
                        return;
                    }
                    return;
                }
                i5 |= i13;
                i14 = i4 & 512;
                if (i14 == 0) {
                }
                i17 = i4 & 1024;
                if (i17 == 0) {
                }
                if ((i3 & 48) != 0) {
                }
                int i322 = i18;
                i20 = i4 & 4096;
                if (i20 == 0) {
                }
                if ((i3 & 3072) == 0) {
                }
                i22 = i21;
                if ((i4 & 16384) == 0) {
                }
                if (!startRestartGroup.shouldExecute((i16 & 306783379) == 306783378 || (i22 & 9363) != 9362, i16 & 1)) {
                }
                endRestartGroup = composer2.endRestartGroup();
                if (endRestartGroup == null) {
                }
            }
            i9 = i;
            i10 = i4 & 32;
            if (i10 != 0) {
            }
            i11 = i4 & 64;
            if (i11 != 0) {
            }
            if ((i2 & 12582912) == 0) {
            }
            i12 = i4 & 256;
            if (i12 == 0) {
            }
            i5 |= i13;
            i14 = i4 & 512;
            if (i14 == 0) {
            }
            i17 = i4 & 1024;
            if (i17 == 0) {
            }
            if ((i3 & 48) != 0) {
            }
            int i3222 = i18;
            i20 = i4 & 4096;
            if (i20 == 0) {
            }
            if ((i3 & 3072) == 0) {
            }
            i22 = i21;
            if ((i4 & 16384) == 0) {
            }
            if (!startRestartGroup.shouldExecute((i16 & 306783379) == 306783378 || (i22 & 9363) != 9362, i16 & 1)) {
            }
            endRestartGroup = composer2.endRestartGroup();
            if (endRestartGroup == null) {
            }
        }
        modifier2 = modifier;
        i6 = i4 & 4;
        if (i6 == 0) {
        }
        i7 = i4 & 8;
        int i312 = 1024;
        if (i7 == 0) {
        }
        i8 = i4 & 16;
        if (i8 == 0) {
        }
        i9 = i;
        i10 = i4 & 32;
        if (i10 != 0) {
        }
        i11 = i4 & 64;
        if (i11 != 0) {
        }
        if ((i2 & 12582912) == 0) {
        }
        i12 = i4 & 256;
        if (i12 == 0) {
        }
        i5 |= i13;
        i14 = i4 & 512;
        if (i14 == 0) {
        }
        i17 = i4 & 1024;
        if (i17 == 0) {
        }
        if ((i3 & 48) != 0) {
        }
        int i32222 = i18;
        i20 = i4 & 4096;
        if (i20 == 0) {
        }
        if ((i3 & 3072) == 0) {
        }
        i22 = i21;
        if ((i4 & 16384) == 0) {
        }
        if (!startRestartGroup.shouldExecute((i16 & 306783379) == 306783378 || (i22 & 9363) != 9362, i16 & 1)) {
        }
        endRestartGroup = composer2.endRestartGroup();
        if (endRestartGroup == null) {
        }
    }

    /* JADX WARN: Removed duplicated region for block: B:10:0x004d  */
    /* JADX WARN: Removed duplicated region for block: B:129:0x0300  */
    /* JADX WARN: Removed duplicated region for block: B:131:0x0198  */
    /* JADX WARN: Removed duplicated region for block: B:137:0x017a  */
    /* JADX WARN: Removed duplicated region for block: B:13:0x006b  */
    /* JADX WARN: Removed duplicated region for block: B:146:0x016f  */
    /* JADX WARN: Removed duplicated region for block: B:147:0x013f  */
    /* JADX WARN: Removed duplicated region for block: B:155:0x011e  */
    /* JADX WARN: Removed duplicated region for block: B:167:0x00f6  */
    /* JADX WARN: Removed duplicated region for block: B:168:0x00c7  */
    /* JADX WARN: Removed duplicated region for block: B:16:0x0085  */
    /* JADX WARN: Removed duplicated region for block: B:175:0x00a9  */
    /* JADX WARN: Removed duplicated region for block: B:182:0x0088  */
    /* JADX WARN: Removed duplicated region for block: B:189:0x006e  */
    /* JADX WARN: Removed duplicated region for block: B:196:0x0050  */
    /* JADX WARN: Removed duplicated region for block: B:20:0x00a4  */
    /* JADX WARN: Removed duplicated region for block: B:23:0x00c2  */
    /* JADX WARN: Removed duplicated region for block: B:26:0x00e0  */
    /* JADX WARN: Removed duplicated region for block: B:34:0x00fe  */
    /* JADX WARN: Removed duplicated region for block: B:42:0x0117  */
    /* JADX WARN: Removed duplicated region for block: B:45:0x013c  */
    /* JADX WARN: Removed duplicated region for block: B:48:0x0159  */
    /* JADX WARN: Removed duplicated region for block: B:56:0x0177  */
    /* JADX WARN: Removed duplicated region for block: B:59:0x0195  */
    /* JADX WARN: Removed duplicated region for block: B:62:0x01b7  */
    /* JADX WARN: Removed duplicated region for block: B:67:0x01c9  */
    /* JADX WARN: Removed duplicated region for block: B:87:0x031a  */
    /* JADX WARN: Removed duplicated region for block: B:90:? A[RETURN, SYNTHETIC] */
    @Deprecated(level = DeprecationLevel.HIDDEN, message = "Use the non deprecated overload")
    /* renamed from: HorizontalPager-oI3XNZo, reason: not valid java name */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public static final /* synthetic */ void m1343HorizontalPageroI3XNZo(final PagerState pagerState, Modifier modifier, PaddingValues paddingValues, PageSize pageSize, int i, float f, Alignment.Vertical vertical, TargetedFlingBehavior targetedFlingBehavior, boolean z, boolean z2, Function1 function1, NestedScrollConnection nestedScrollConnection, SnapPosition snapPosition, final Function4 function4, Composer composer, final int i2, final int i3, final int i4) {
        int i5;
        Modifier modifier2;
        int i6;
        int i7;
        int i8;
        final int i9;
        int i10;
        final float f2;
        int i11;
        Alignment.Vertical vertical2;
        TargetedFlingBehavior targetedFlingBehavior2;
        int i12;
        int i13;
        int i14;
        int i15;
        int i16;
        int i17;
        int i18;
        int i19;
        int i20;
        int i21;
        final PaddingValues paddingValues2;
        final PageSize pageSize2;
        final boolean z3;
        final boolean z4;
        final Function1 function12;
        final NestedScrollConnection nestedScrollConnection2;
        final Modifier modifier3;
        final Alignment.Vertical vertical3;
        final TargetedFlingBehavior targetedFlingBehavior3;
        final SnapPosition snapPosition2;
        ScopeUpdateScope endRestartGroup;
        Modifier modifier4;
        int i22;
        PagerState pagerState2;
        int i23;
        Composer composer2;
        int i24;
        NestedScrollConnection nestedScrollConnection3;
        SnapPosition snapPosition3;
        boolean z5;
        Function1 function13;
        NestedScrollConnection nestedScrollConnection4;
        TargetedFlingBehavior targetedFlingBehavior4;
        PageSize pageSize3;
        boolean z6;
        PaddingValues paddingValues3;
        float f3;
        int i25;
        int i26;
        Composer startRestartGroup = composer.startRestartGroup(1870896258);
        ComposerKt.sourceInformation(startRestartGroup, "C(HorizontalPager)P(11,4,1,7!1,8:c#ui.unit.Dp,13!1,12,9!1,6,10)184@9633L26,170@9080L620:Pager.kt#g6yjnt");
        if ((i4 & 1) != 0) {
            i5 = i2 | 6;
        } else if ((i2 & 6) == 0) {
            i5 = (startRestartGroup.changed(pagerState) ? 4 : 2) | i2;
        } else {
            i5 = i2;
        }
        int i27 = i4 & 2;
        if (i27 != 0) {
            i5 |= 48;
        } else if ((i2 & 48) == 0) {
            modifier2 = modifier;
            i5 |= startRestartGroup.changed(modifier2) ? 32 : 16;
            i6 = i4 & 4;
            if (i6 == 0) {
                i5 |= AndroidBinXmlParser.Chunk.RES_XML_TYPE_RESOURCE_MAP;
            } else if ((i2 & AndroidBinXmlParser.Chunk.RES_XML_TYPE_RESOURCE_MAP) == 0) {
                i5 |= startRestartGroup.changed(paddingValues) ? 256 : 128;
            }
            i7 = i4 & 8;
            if (i7 == 0) {
                i5 |= 3072;
            } else if ((i2 & 3072) == 0) {
                i5 |= startRestartGroup.changed(pageSize) ? 2048 : 1024;
            }
            i8 = i4 & 16;
            if (i8 == 0) {
                i5 |= 24576;
            } else if ((i2 & 24576) == 0) {
                i9 = i;
                i5 |= startRestartGroup.changed(i9) ? 16384 : 8192;
                i10 = i4 & 32;
                if (i10 != 0) {
                    i5 |= ProfileVerifier.CompilationStatus.f197xf2722a21;
                    f2 = f;
                } else {
                    f2 = f;
                    if ((i2 & ProfileVerifier.CompilationStatus.f197xf2722a21) == 0) {
                        i5 |= startRestartGroup.changed(f2) ? 131072 : 65536;
                    }
                }
                i11 = i4 & 64;
                if (i11 != 0) {
                    i5 |= 1572864;
                    vertical2 = vertical;
                } else {
                    vertical2 = vertical;
                    if ((i2 & 1572864) == 0) {
                        i5 |= startRestartGroup.changed(vertical2) ? 1048576 : 524288;
                    }
                }
                if ((i2 & 12582912) == 0) {
                    if ((i4 & 128) == 0) {
                        targetedFlingBehavior2 = targetedFlingBehavior;
                        if (startRestartGroup.changed(targetedFlingBehavior2)) {
                            i26 = 8388608;
                            i5 |= i26;
                        }
                    } else {
                        targetedFlingBehavior2 = targetedFlingBehavior;
                    }
                    i26 = 4194304;
                    i5 |= i26;
                } else {
                    targetedFlingBehavior2 = targetedFlingBehavior;
                }
                i12 = i4 & 256;
                if (i12 == 0) {
                    i13 = (i2 & 100663296) == 0 ? startRestartGroup.changed(z) ? AccessibilityEventCompat.TYPE_VIEW_TARGETED_BY_SCROLL : 33554432 : 100663296;
                    i14 = i4 & 512;
                    if (i14 == 0) {
                        i16 = i5 | 805306368;
                        i15 = i14;
                    } else {
                        if ((i2 & 805306368) == 0) {
                            i15 = i14;
                            i5 |= startRestartGroup.changed(z2) ? 536870912 : 268435456;
                        } else {
                            i15 = i14;
                        }
                        i16 = i5;
                    }
                    i17 = i4 & 1024;
                    if (i17 == 0) {
                        i18 = i3 | 6;
                    } else if ((i3 & 6) == 0) {
                        i18 = i3 | (startRestartGroup.changedInstance(function1) ? 4 : 2);
                    } else {
                        i18 = i3;
                    }
                    if ((i3 & 48) != 0) {
                        i19 = i17;
                        i18 |= ((i4 & 2048) == 0 && startRestartGroup.changedInstance(nestedScrollConnection)) ? 32 : 16;
                    } else {
                        i19 = i17;
                    }
                    int i28 = i18;
                    i20 = i4 & 4096;
                    if (i20 == 0) {
                        i21 = i28 | AndroidBinXmlParser.Chunk.RES_XML_TYPE_RESOURCE_MAP;
                    } else {
                        int i29 = i28;
                        if ((i3 & AndroidBinXmlParser.Chunk.RES_XML_TYPE_RESOURCE_MAP) == 0) {
                            i29 |= startRestartGroup.changed(snapPosition) ? 256 : 128;
                        }
                        i21 = i29;
                    }
                    if ((i4 & 8192) == 0) {
                        i21 |= 3072;
                    } else if ((i3 & 3072) == 0) {
                        i21 |= startRestartGroup.changedInstance(function4) ? 2048 : 1024;
                    }
                    if (!startRestartGroup.shouldExecute((i16 & 306783379) == 306783378 || (i21 & 1171) != 1170, i16 & 1)) {
                        startRestartGroup.startDefaults();
                        ComposerKt.sourceInformation(startRestartGroup, "161@8676L28,166@8900L57");
                        if ((i2 & 1) == 0 || startRestartGroup.getDefaultsInvalid()) {
                            modifier4 = i27 != 0 ? Modifier.INSTANCE : modifier2;
                            PaddingValues m1091PaddingValues0680j_4 = i6 != 0 ? PaddingKt.m1091PaddingValues0680j_4(C0723Dp.m7377constructorimpl(0.0f)) : paddingValues;
                            PageSize pageSize4 = i7 != 0 ? PageSize.Fill.INSTANCE : pageSize;
                            i22 = i8 != 0 ? 0 : i9;
                            float m7377constructorimpl = i10 != 0 ? C0723Dp.m7377constructorimpl(0.0f) : f2;
                            if (i11 != 0) {
                                vertical2 = Alignment.INSTANCE.getCenterVertically();
                            }
                            if ((i4 & 128) != 0) {
                                composer2 = startRestartGroup;
                                i24 = i21;
                                pagerState2 = pagerState;
                                TargetedFlingBehavior flingBehavior = PagerDefaults.INSTANCE.flingBehavior(pagerState2, null, null, null, 0.0f, composer2, (i16 & 14) | ProfileVerifier.CompilationStatus.f197xf2722a21, 30);
                                i16 &= -29360129;
                                i23 = 0;
                                targetedFlingBehavior2 = flingBehavior;
                            } else {
                                pagerState2 = pagerState;
                                i23 = 0;
                                composer2 = startRestartGroup;
                                i24 = i21;
                            }
                            boolean z7 = i12 == 0 ? z : true;
                            boolean z8 = i15 != 0 ? i23 == true ? 1 : 0 : z2;
                            Function1 function14 = i19 != 0 ? null : function1;
                            if ((i4 & 2048) != 0) {
                                nestedScrollConnection3 = PagerDefaults.INSTANCE.pageNestedScrollConnection(pagerState2, Orientation.Horizontal, composer2, (i16 & 14) | 432);
                                i24 &= -113;
                            } else {
                                nestedScrollConnection3 = nestedScrollConnection;
                            }
                            if (i20 != 0) {
                                z5 = z8;
                                function13 = function14;
                                nestedScrollConnection4 = nestedScrollConnection3;
                                snapPosition3 = SnapPosition.Start.INSTANCE;
                            } else {
                                snapPosition3 = snapPosition;
                                z5 = z8;
                                function13 = function14;
                                nestedScrollConnection4 = nestedScrollConnection3;
                            }
                            targetedFlingBehavior4 = targetedFlingBehavior2;
                            i21 = i24;
                            pageSize3 = pageSize4;
                            z6 = z7;
                            paddingValues3 = m1091PaddingValues0680j_4;
                            f3 = m7377constructorimpl;
                            i25 = i16;
                        } else {
                            startRestartGroup.skipToGroupEnd();
                            if ((i4 & 128) != 0) {
                                i16 &= -29360129;
                            }
                            if ((i4 & 2048) != 0) {
                                i21 &= -113;
                            }
                            pagerState2 = pagerState;
                            paddingValues3 = paddingValues;
                            z6 = z;
                            z5 = z2;
                            function13 = function1;
                            nestedScrollConnection4 = nestedScrollConnection;
                            snapPosition3 = snapPosition;
                            i23 = 0;
                            i22 = i9;
                            f3 = f2;
                            modifier4 = modifier2;
                            targetedFlingBehavior4 = targetedFlingBehavior2;
                            composer2 = startRestartGroup;
                            i25 = i16;
                            pageSize3 = pageSize;
                        }
                        composer2.endDefaults();
                        if (ComposerKt.isTraceInProgress()) {
                            ComposerKt.traceEventStart(1870896258, i25, i21, "androidx.compose.foundation.pager.HorizontalPager (Pager.kt:169)");
                            i23 = 0;
                        }
                        int i30 = (i21 & 1022) | ((i21 << 3) & 57344);
                        PagerState pagerState3 = pagerState2;
                        startRestartGroup = composer2;
                        Alignment.Vertical vertical4 = vertical2;
                        Modifier modifier5 = modifier4;
                        int i31 = i22;
                        m1342HorizontalPager8jOkeI(pagerState3, modifier5, paddingValues3, pageSize3, i31, f3, vertical4, targetedFlingBehavior4, z6, z5, function13, nestedScrollConnection4, snapPosition3, OverscrollKt.rememberOverscrollEffect(composer2, i23), function4, startRestartGroup, i25 & 2147483646, i30, 0);
                        if (ComposerKt.isTraceInProgress()) {
                            ComposerKt.traceEventEnd();
                        }
                        snapPosition2 = snapPosition3;
                        nestedScrollConnection2 = nestedScrollConnection4;
                        function12 = function13;
                        z4 = z5;
                        z3 = z6;
                        targetedFlingBehavior3 = targetedFlingBehavior4;
                        vertical3 = vertical4;
                        f2 = f3;
                        i9 = i31;
                        pageSize2 = pageSize3;
                        paddingValues2 = paddingValues3;
                        modifier3 = modifier5;
                    } else {
                        startRestartGroup.skipToGroupEnd();
                        paddingValues2 = paddingValues;
                        pageSize2 = pageSize;
                        z3 = z;
                        z4 = z2;
                        function12 = function1;
                        nestedScrollConnection2 = nestedScrollConnection;
                        modifier3 = modifier2;
                        vertical3 = vertical2;
                        targetedFlingBehavior3 = targetedFlingBehavior2;
                        snapPosition2 = snapPosition;
                    }
                    endRestartGroup = startRestartGroup.endRestartGroup();
                    if (endRestartGroup == null) {
                        endRestartGroup.updateScope(new Function2<Composer, Integer, Unit>() { // from class: androidx.compose.foundation.pager.PagerKt$HorizontalPager$2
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

                            public final void invoke(Composer composer3, int i32) {
                                PagerKt.m1343HorizontalPageroI3XNZo(PagerState.this, modifier3, paddingValues2, pageSize2, i9, f2, vertical3, targetedFlingBehavior3, z3, z4, function12, nestedScrollConnection2, snapPosition2, function4, composer3, RecomposeScopeImplKt.updateChangedFlags(i2 | 1), RecomposeScopeImplKt.updateChangedFlags(i3), i4);
                            }
                        });
                        return;
                    }
                    return;
                }
                i5 |= i13;
                i14 = i4 & 512;
                if (i14 == 0) {
                }
                i17 = i4 & 1024;
                if (i17 == 0) {
                }
                if ((i3 & 48) != 0) {
                }
                int i282 = i18;
                i20 = i4 & 4096;
                if (i20 == 0) {
                }
                if ((i4 & 8192) == 0) {
                }
                if (!startRestartGroup.shouldExecute((i16 & 306783379) == 306783378 || (i21 & 1171) != 1170, i16 & 1)) {
                }
                endRestartGroup = startRestartGroup.endRestartGroup();
                if (endRestartGroup == null) {
                }
            }
            i9 = i;
            i10 = i4 & 32;
            if (i10 != 0) {
            }
            i11 = i4 & 64;
            if (i11 != 0) {
            }
            if ((i2 & 12582912) == 0) {
            }
            i12 = i4 & 256;
            if (i12 == 0) {
            }
            i5 |= i13;
            i14 = i4 & 512;
            if (i14 == 0) {
            }
            i17 = i4 & 1024;
            if (i17 == 0) {
            }
            if ((i3 & 48) != 0) {
            }
            int i2822 = i18;
            i20 = i4 & 4096;
            if (i20 == 0) {
            }
            if ((i4 & 8192) == 0) {
            }
            if (!startRestartGroup.shouldExecute((i16 & 306783379) == 306783378 || (i21 & 1171) != 1170, i16 & 1)) {
            }
            endRestartGroup = startRestartGroup.endRestartGroup();
            if (endRestartGroup == null) {
            }
        }
        modifier2 = modifier;
        i6 = i4 & 4;
        if (i6 == 0) {
        }
        i7 = i4 & 8;
        if (i7 == 0) {
        }
        i8 = i4 & 16;
        if (i8 == 0) {
        }
        i9 = i;
        i10 = i4 & 32;
        if (i10 != 0) {
        }
        i11 = i4 & 64;
        if (i11 != 0) {
        }
        if ((i2 & 12582912) == 0) {
        }
        i12 = i4 & 256;
        if (i12 == 0) {
        }
        i5 |= i13;
        i14 = i4 & 512;
        if (i14 == 0) {
        }
        i17 = i4 & 1024;
        if (i17 == 0) {
        }
        if ((i3 & 48) != 0) {
        }
        int i28222 = i18;
        i20 = i4 & 4096;
        if (i20 == 0) {
        }
        if ((i4 & 8192) == 0) {
        }
        if (!startRestartGroup.shouldExecute((i16 & 306783379) == 306783378 || (i21 & 1171) != 1170, i16 & 1)) {
        }
        endRestartGroup = startRestartGroup.endRestartGroup();
        if (endRestartGroup == null) {
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Removed duplicated region for block: B:101:? A[RETURN, SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:10:0x004d  */
    /* JADX WARN: Removed duplicated region for block: B:13:0x006b  */
    /* JADX WARN: Removed duplicated region for block: B:142:0x03a8  */
    /* JADX WARN: Removed duplicated region for block: B:144:0x01b2  */
    /* JADX WARN: Removed duplicated region for block: B:150:0x0180  */
    /* JADX WARN: Removed duplicated region for block: B:158:0x0173  */
    /* JADX WARN: Removed duplicated region for block: B:159:0x0143  */
    /* JADX WARN: Removed duplicated region for block: B:167:0x0122  */
    /* JADX WARN: Removed duplicated region for block: B:16:0x0089  */
    /* JADX WARN: Removed duplicated region for block: B:179:0x00fa  */
    /* JADX WARN: Removed duplicated region for block: B:180:0x00cb  */
    /* JADX WARN: Removed duplicated region for block: B:187:0x00ad  */
    /* JADX WARN: Removed duplicated region for block: B:194:0x008c  */
    /* JADX WARN: Removed duplicated region for block: B:201:0x006e  */
    /* JADX WARN: Removed duplicated region for block: B:208:0x0050  */
    /* JADX WARN: Removed duplicated region for block: B:20:0x00a8  */
    /* JADX WARN: Removed duplicated region for block: B:23:0x00c6  */
    /* JADX WARN: Removed duplicated region for block: B:26:0x00e4  */
    /* JADX WARN: Removed duplicated region for block: B:34:0x0102  */
    /* JADX WARN: Removed duplicated region for block: B:42:0x011b  */
    /* JADX WARN: Removed duplicated region for block: B:45:0x0140  */
    /* JADX WARN: Removed duplicated region for block: B:48:0x015d  */
    /* JADX WARN: Removed duplicated region for block: B:56:0x017b  */
    /* JADX WARN: Removed duplicated region for block: B:59:0x0199  */
    /* JADX WARN: Removed duplicated region for block: B:67:0x01af  */
    /* JADX WARN: Removed duplicated region for block: B:70:0x01d1  */
    /* JADX WARN: Removed duplicated region for block: B:75:0x01e3  */
    /* JADX WARN: Removed duplicated region for block: B:98:0x03c7  */
    /* JADX WARN: Type inference failed for: r4v10 */
    /* JADX WARN: Type inference failed for: r4v3 */
    /* JADX WARN: Type inference failed for: r4v4, types: [int] */
    /* renamed from: VerticalPager--8jOkeI, reason: not valid java name */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public static final void m1344VerticalPager8jOkeI(final PagerState pagerState, Modifier modifier, PaddingValues paddingValues, PageSize pageSize, int i, float f, Alignment.Horizontal horizontal, TargetedFlingBehavior targetedFlingBehavior, boolean z, boolean z2, Function1<? super Integer, ? extends Object> function1, NestedScrollConnection nestedScrollConnection, SnapPosition snapPosition, OverscrollEffect overscrollEffect, final Function4<? super PagerScope, ? super Integer, ? super Composer, ? super Integer, Unit> function4, Composer composer, final int i2, final int i3, final int i4) {
        int i5;
        Modifier modifier2;
        int i6;
        int i7;
        int i8;
        final int i9;
        int i10;
        float f2;
        int i11;
        Alignment.Horizontal horizontal2;
        TargetedFlingBehavior targetedFlingBehavior2;
        int i12;
        int i13;
        int i14;
        int i15;
        int i16;
        int i17;
        int i18;
        int i19;
        int i20;
        int i21;
        int i22;
        Composer composer2;
        final PaddingValues paddingValues2;
        final PageSize pageSize2;
        final boolean z3;
        final boolean z4;
        final Function1<? super Integer, ? extends Object> function12;
        final NestedScrollConnection nestedScrollConnection2;
        final SnapPosition snapPosition2;
        final float f3;
        final Modifier modifier3;
        final Alignment.Horizontal horizontal3;
        final TargetedFlingBehavior targetedFlingBehavior3;
        final OverscrollEffect overscrollEffect2;
        ScopeUpdateScope endRestartGroup;
        PagerState pagerState2;
        ?? r4;
        int i23;
        int i24;
        NestedScrollConnection nestedScrollConnection3;
        int i25;
        Function1<? super Integer, ? extends Object> function13;
        NestedScrollConnection nestedScrollConnection4;
        int i26;
        PaddingValues paddingValues3;
        Alignment.Horizontal horizontal4;
        TargetedFlingBehavior targetedFlingBehavior4;
        PageSize pageSize3;
        boolean z5;
        int i27;
        float f4;
        int i28;
        boolean z6;
        SnapPosition snapPosition3;
        Modifier modifier4;
        OverscrollEffect overscrollEffect3;
        int i29;
        Composer startRestartGroup = composer.startRestartGroup(632853564);
        ComposerKt.sourceInformation(startRestartGroup, "C(VerticalPager)P(13,5,1,9!1,10:c#ui.unit.Dp,3!1,14,11!1,8,12)260@14392L704:Pager.kt#g6yjnt");
        if ((i4 & 1) != 0) {
            i5 = i2 | 6;
        } else if ((i2 & 6) == 0) {
            i5 = (startRestartGroup.changed(pagerState) ? 4 : 2) | i2;
        } else {
            i5 = i2;
        }
        int i30 = i4 & 2;
        if (i30 != 0) {
            i5 |= 48;
        } else if ((i2 & 48) == 0) {
            modifier2 = modifier;
            i5 |= startRestartGroup.changed(modifier2) ? 32 : 16;
            i6 = i4 & 4;
            if (i6 == 0) {
                i5 |= AndroidBinXmlParser.Chunk.RES_XML_TYPE_RESOURCE_MAP;
            } else if ((i2 & AndroidBinXmlParser.Chunk.RES_XML_TYPE_RESOURCE_MAP) == 0) {
                i5 |= startRestartGroup.changed(paddingValues) ? 256 : 128;
            }
            i7 = i4 & 8;
            int i31 = 1024;
            if (i7 == 0) {
                i5 |= 3072;
            } else if ((i2 & 3072) == 0) {
                i5 |= startRestartGroup.changed(pageSize) ? 2048 : 1024;
            }
            i8 = i4 & 16;
            if (i8 == 0) {
                i5 |= 24576;
            } else if ((i2 & 24576) == 0) {
                i9 = i;
                i5 |= startRestartGroup.changed(i9) ? 16384 : 8192;
                i10 = i4 & 32;
                if (i10 != 0) {
                    i5 |= ProfileVerifier.CompilationStatus.f197xf2722a21;
                    f2 = f;
                } else {
                    f2 = f;
                    if ((i2 & ProfileVerifier.CompilationStatus.f197xf2722a21) == 0) {
                        i5 |= startRestartGroup.changed(f2) ? 131072 : 65536;
                    }
                }
                i11 = i4 & 64;
                if (i11 != 0) {
                    i5 |= 1572864;
                    horizontal2 = horizontal;
                } else {
                    horizontal2 = horizontal;
                    if ((i2 & 1572864) == 0) {
                        i5 |= startRestartGroup.changed(horizontal2) ? 1048576 : 524288;
                    }
                }
                if ((i2 & 12582912) == 0) {
                    if ((i4 & 128) == 0) {
                        targetedFlingBehavior2 = targetedFlingBehavior;
                        if (startRestartGroup.changed(targetedFlingBehavior2)) {
                            i29 = 8388608;
                            i5 |= i29;
                        }
                    } else {
                        targetedFlingBehavior2 = targetedFlingBehavior;
                    }
                    i29 = 4194304;
                    i5 |= i29;
                } else {
                    targetedFlingBehavior2 = targetedFlingBehavior;
                }
                i12 = i4 & 256;
                if (i12 == 0) {
                    i13 = (i2 & 100663296) == 0 ? startRestartGroup.changed(z) ? AccessibilityEventCompat.TYPE_VIEW_TARGETED_BY_SCROLL : 33554432 : 100663296;
                    i14 = i4 & 512;
                    if (i14 == 0) {
                        i16 = i5 | 805306368;
                        i15 = i14;
                    } else {
                        if ((i2 & 805306368) == 0) {
                            i15 = i14;
                            i5 |= startRestartGroup.changed(z2) ? 536870912 : 268435456;
                        } else {
                            i15 = i14;
                        }
                        i16 = i5;
                    }
                    i17 = i4 & 1024;
                    if (i17 == 0) {
                        i18 = i3 | 6;
                    } else if ((i3 & 6) == 0) {
                        i18 = i3 | (startRestartGroup.changedInstance(function1) ? 4 : 2);
                    } else {
                        i18 = i3;
                    }
                    if ((i3 & 48) != 0) {
                        i19 = i17;
                        i18 |= ((i4 & 2048) == 0 && startRestartGroup.changedInstance(nestedScrollConnection)) ? 32 : 16;
                    } else {
                        i19 = i17;
                    }
                    int i32 = i18;
                    i20 = i4 & 4096;
                    if (i20 == 0) {
                        i21 = i32 | AndroidBinXmlParser.Chunk.RES_XML_TYPE_RESOURCE_MAP;
                    } else {
                        i21 = i32;
                        if ((i3 & AndroidBinXmlParser.Chunk.RES_XML_TYPE_RESOURCE_MAP) == 0) {
                            i21 |= startRestartGroup.changed(snapPosition) ? 256 : 128;
                        }
                    }
                    if ((i3 & 3072) == 0) {
                        if ((i4 & 8192) == 0 && startRestartGroup.changed(overscrollEffect)) {
                            i31 = 2048;
                        }
                        i21 |= i31;
                    }
                    i22 = i21;
                    if ((i4 & 16384) == 0) {
                        i22 |= 24576;
                    } else if ((i3 & 24576) == 0) {
                        i22 |= startRestartGroup.changedInstance(function4) ? 16384 : 8192;
                    }
                    if (!startRestartGroup.shouldExecute((i16 & 306783379) == 306783378 || (i22 & 9363) != 9362, i16 & 1)) {
                        startRestartGroup.startDefaults();
                        ComposerKt.sourceInformation(startRestartGroup, "250@13920L28,255@14144L55,257@14296L26");
                        if ((i2 & 1) == 0 || startRestartGroup.getDefaultsInvalid()) {
                            Modifier modifier5 = i30 != 0 ? Modifier.INSTANCE : modifier2;
                            PaddingValues m1091PaddingValues0680j_4 = i6 != 0 ? PaddingKt.m1091PaddingValues0680j_4(C0723Dp.m7377constructorimpl(0.0f)) : paddingValues;
                            PageSize pageSize4 = i7 != 0 ? PageSize.Fill.INSTANCE : pageSize;
                            int i33 = i8 != 0 ? 0 : i9;
                            float m7377constructorimpl = i10 != 0 ? C0723Dp.m7377constructorimpl(0.0f) : f2;
                            if (i11 != 0) {
                                horizontal2 = Alignment.INSTANCE.getCenterHorizontally();
                            }
                            if ((i4 & 128) != 0) {
                                i23 = i20;
                                i24 = i22;
                                pagerState2 = pagerState;
                                TargetedFlingBehavior flingBehavior = PagerDefaults.INSTANCE.flingBehavior(pagerState2, null, null, null, 0.0f, startRestartGroup, (i16 & 14) | ProfileVerifier.CompilationStatus.f197xf2722a21, 30);
                                i16 &= -29360129;
                                r4 = 0;
                                targetedFlingBehavior2 = flingBehavior;
                            } else {
                                pagerState2 = pagerState;
                                r4 = 0;
                                i23 = i20;
                                i24 = i22;
                            }
                            boolean z7 = i12 == 0 ? z : true;
                            boolean z8 = i15 != 0 ? r4 : z2;
                            Function1<? super Integer, ? extends Object> function14 = i19 != 0 ? null : function1;
                            if ((i4 & 2048) != 0) {
                                nestedScrollConnection3 = PagerDefaults.INSTANCE.pageNestedScrollConnection(pagerState2, Orientation.Vertical, startRestartGroup, (i16 & 14) | 432);
                                i25 = i24 & (-113);
                            } else {
                                nestedScrollConnection3 = nestedScrollConnection;
                                i25 = i24;
                            }
                            SnapPosition.Start start = i23 != 0 ? SnapPosition.Start.INSTANCE : snapPosition;
                            if ((i4 & 8192) != 0) {
                                SnapPosition snapPosition4 = start;
                                overscrollEffect3 = OverscrollKt.rememberOverscrollEffect(startRestartGroup, r4);
                                i26 = i25 & (-7169);
                                targetedFlingBehavior4 = targetedFlingBehavior2;
                                snapPosition3 = snapPosition4;
                                function13 = function14;
                                nestedScrollConnection4 = nestedScrollConnection3;
                                composer2 = startRestartGroup;
                                paddingValues3 = m1091PaddingValues0680j_4;
                                horizontal4 = horizontal2;
                                pageSize3 = pageSize4;
                                z5 = z7;
                                i27 = i33;
                                f4 = m7377constructorimpl;
                                i28 = i16;
                                z6 = z8;
                                modifier4 = modifier5;
                            } else {
                                function13 = function14;
                                nestedScrollConnection4 = nestedScrollConnection3;
                                i26 = i25;
                                composer2 = startRestartGroup;
                                paddingValues3 = m1091PaddingValues0680j_4;
                                horizontal4 = horizontal2;
                                targetedFlingBehavior4 = targetedFlingBehavior2;
                                pageSize3 = pageSize4;
                                z5 = z7;
                                i27 = i33;
                                f4 = m7377constructorimpl;
                                i28 = i16;
                                z6 = z8;
                                snapPosition3 = start;
                                modifier4 = modifier5;
                                overscrollEffect3 = overscrollEffect;
                            }
                        } else {
                            startRestartGroup.skipToGroupEnd();
                            if ((i4 & 128) != 0) {
                                i16 &= -29360129;
                            }
                            if ((i4 & 2048) != 0) {
                                i22 &= -113;
                            }
                            if ((i4 & 8192) != 0) {
                                i22 &= -7169;
                            }
                            paddingValues3 = paddingValues;
                            pageSize3 = pageSize;
                            z6 = z2;
                            function13 = function1;
                            nestedScrollConnection4 = nestedScrollConnection;
                            i26 = i22;
                            composer2 = startRestartGroup;
                            f4 = f2;
                            modifier4 = modifier2;
                            horizontal4 = horizontal2;
                            i28 = i16;
                            z5 = z;
                            overscrollEffect3 = overscrollEffect;
                            i27 = i9;
                            targetedFlingBehavior4 = targetedFlingBehavior2;
                            snapPosition3 = snapPosition;
                        }
                        composer2.endDefaults();
                        Modifier modifier6 = modifier4;
                        if (ComposerKt.isTraceInProgress()) {
                            ComposerKt.traceEventStart(632853564, i28, i26, "androidx.compose.foundation.pager.VerticalPager (Pager.kt:259)");
                        }
                        int i34 = i26;
                        Orientation orientation = Orientation.Vertical;
                        Alignment.Vertical centerVertically = Alignment.INSTANCE.getCenterVertically();
                        int i35 = i28 >> 6;
                        int i36 = ((i28 >> 3) & 14) | 24576 | ((i28 << 3) & 112) | (i28 & 896) | ((i28 >> 18) & V4Signature.MAX_SIGNING_INFOS_SIZE) | (i35 & 458752) | (i35 & 3670016) | ((i34 << 12) & 29360128);
                        int i37 = i28 << 12;
                        int i38 = i36 | (i37 & 234881024) | (i37 & 1879048192);
                        int i39 = i28 >> 9;
                        int i40 = (i39 & 14) | 24576 | (i34 & 112);
                        int i41 = i34 << 6;
                        LazyLayoutPagerKt.m1338PagereLwUrMk(modifier6, pagerState, paddingValues3, z6, orientation, targetedFlingBehavior4, z5, overscrollEffect3, i27, f4, pageSize3, nestedScrollConnection4, function13, horizontal4, centerVertically, snapPosition3, function4, composer2, i38, i40 | (i41 & 896) | (i39 & V4Signature.MAX_SIGNING_INFOS_SIZE) | ((i34 << 9) & 458752) | (i41 & 3670016), 0);
                        if (ComposerKt.isTraceInProgress()) {
                            ComposerKt.traceEventEnd();
                        }
                        int i42 = i27;
                        targetedFlingBehavior3 = targetedFlingBehavior4;
                        i9 = i42;
                        float f5 = f4;
                        z3 = z5;
                        f3 = f5;
                        Function1<? super Integer, ? extends Object> function15 = function13;
                        nestedScrollConnection2 = nestedScrollConnection4;
                        function12 = function15;
                        overscrollEffect2 = overscrollEffect3;
                        pageSize2 = pageSize3;
                        horizontal3 = horizontal4;
                        snapPosition2 = snapPosition3;
                        z4 = z6;
                        paddingValues2 = paddingValues3;
                        modifier3 = modifier6;
                    } else {
                        composer2 = startRestartGroup;
                        composer2.skipToGroupEnd();
                        paddingValues2 = paddingValues;
                        pageSize2 = pageSize;
                        z3 = z;
                        z4 = z2;
                        function12 = function1;
                        nestedScrollConnection2 = nestedScrollConnection;
                        snapPosition2 = snapPosition;
                        f3 = f2;
                        modifier3 = modifier2;
                        horizontal3 = horizontal2;
                        targetedFlingBehavior3 = targetedFlingBehavior2;
                        overscrollEffect2 = overscrollEffect;
                    }
                    endRestartGroup = composer2.endRestartGroup();
                    if (endRestartGroup == null) {
                        endRestartGroup.updateScope(new Function2<Composer, Integer, Unit>() { // from class: androidx.compose.foundation.pager.PagerKt$VerticalPager$1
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

                            public final void invoke(Composer composer3, int i43) {
                                PagerKt.m1344VerticalPager8jOkeI(PagerState.this, modifier3, paddingValues2, pageSize2, i9, f3, horizontal3, targetedFlingBehavior3, z3, z4, function12, nestedScrollConnection2, snapPosition2, overscrollEffect2, function4, composer3, RecomposeScopeImplKt.updateChangedFlags(i2 | 1), RecomposeScopeImplKt.updateChangedFlags(i3), i4);
                            }
                        });
                        return;
                    }
                    return;
                }
                i5 |= i13;
                i14 = i4 & 512;
                if (i14 == 0) {
                }
                i17 = i4 & 1024;
                if (i17 == 0) {
                }
                if ((i3 & 48) != 0) {
                }
                int i322 = i18;
                i20 = i4 & 4096;
                if (i20 == 0) {
                }
                if ((i3 & 3072) == 0) {
                }
                i22 = i21;
                if ((i4 & 16384) == 0) {
                }
                if (!startRestartGroup.shouldExecute((i16 & 306783379) == 306783378 || (i22 & 9363) != 9362, i16 & 1)) {
                }
                endRestartGroup = composer2.endRestartGroup();
                if (endRestartGroup == null) {
                }
            }
            i9 = i;
            i10 = i4 & 32;
            if (i10 != 0) {
            }
            i11 = i4 & 64;
            if (i11 != 0) {
            }
            if ((i2 & 12582912) == 0) {
            }
            i12 = i4 & 256;
            if (i12 == 0) {
            }
            i5 |= i13;
            i14 = i4 & 512;
            if (i14 == 0) {
            }
            i17 = i4 & 1024;
            if (i17 == 0) {
            }
            if ((i3 & 48) != 0) {
            }
            int i3222 = i18;
            i20 = i4 & 4096;
            if (i20 == 0) {
            }
            if ((i3 & 3072) == 0) {
            }
            i22 = i21;
            if ((i4 & 16384) == 0) {
            }
            if (!startRestartGroup.shouldExecute((i16 & 306783379) == 306783378 || (i22 & 9363) != 9362, i16 & 1)) {
            }
            endRestartGroup = composer2.endRestartGroup();
            if (endRestartGroup == null) {
            }
        }
        modifier2 = modifier;
        i6 = i4 & 4;
        if (i6 == 0) {
        }
        i7 = i4 & 8;
        int i312 = 1024;
        if (i7 == 0) {
        }
        i8 = i4 & 16;
        if (i8 == 0) {
        }
        i9 = i;
        i10 = i4 & 32;
        if (i10 != 0) {
        }
        i11 = i4 & 64;
        if (i11 != 0) {
        }
        if ((i2 & 12582912) == 0) {
        }
        i12 = i4 & 256;
        if (i12 == 0) {
        }
        i5 |= i13;
        i14 = i4 & 512;
        if (i14 == 0) {
        }
        i17 = i4 & 1024;
        if (i17 == 0) {
        }
        if ((i3 & 48) != 0) {
        }
        int i32222 = i18;
        i20 = i4 & 4096;
        if (i20 == 0) {
        }
        if ((i3 & 3072) == 0) {
        }
        i22 = i21;
        if ((i4 & 16384) == 0) {
        }
        if (!startRestartGroup.shouldExecute((i16 & 306783379) == 306783378 || (i22 & 9363) != 9362, i16 & 1)) {
        }
        endRestartGroup = composer2.endRestartGroup();
        if (endRestartGroup == null) {
        }
    }

    /* JADX WARN: Removed duplicated region for block: B:10:0x004d  */
    /* JADX WARN: Removed duplicated region for block: B:129:0x0300  */
    /* JADX WARN: Removed duplicated region for block: B:131:0x0198  */
    /* JADX WARN: Removed duplicated region for block: B:137:0x017a  */
    /* JADX WARN: Removed duplicated region for block: B:13:0x006b  */
    /* JADX WARN: Removed duplicated region for block: B:146:0x016f  */
    /* JADX WARN: Removed duplicated region for block: B:147:0x013f  */
    /* JADX WARN: Removed duplicated region for block: B:155:0x011e  */
    /* JADX WARN: Removed duplicated region for block: B:167:0x00f6  */
    /* JADX WARN: Removed duplicated region for block: B:168:0x00c7  */
    /* JADX WARN: Removed duplicated region for block: B:16:0x0085  */
    /* JADX WARN: Removed duplicated region for block: B:175:0x00a9  */
    /* JADX WARN: Removed duplicated region for block: B:182:0x0088  */
    /* JADX WARN: Removed duplicated region for block: B:189:0x006e  */
    /* JADX WARN: Removed duplicated region for block: B:196:0x0050  */
    /* JADX WARN: Removed duplicated region for block: B:20:0x00a4  */
    /* JADX WARN: Removed duplicated region for block: B:23:0x00c2  */
    /* JADX WARN: Removed duplicated region for block: B:26:0x00e0  */
    /* JADX WARN: Removed duplicated region for block: B:34:0x00fe  */
    /* JADX WARN: Removed duplicated region for block: B:42:0x0117  */
    /* JADX WARN: Removed duplicated region for block: B:45:0x013c  */
    /* JADX WARN: Removed duplicated region for block: B:48:0x0159  */
    /* JADX WARN: Removed duplicated region for block: B:56:0x0177  */
    /* JADX WARN: Removed duplicated region for block: B:59:0x0195  */
    /* JADX WARN: Removed duplicated region for block: B:62:0x01b7  */
    /* JADX WARN: Removed duplicated region for block: B:67:0x01c9  */
    /* JADX WARN: Removed duplicated region for block: B:87:0x031a  */
    /* JADX WARN: Removed duplicated region for block: B:90:? A[RETURN, SYNTHETIC] */
    @Deprecated(level = DeprecationLevel.HIDDEN, message = "Use the non deprecated overload")
    /* renamed from: VerticalPager-oI3XNZo, reason: not valid java name */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public static final /* synthetic */ void m1345VerticalPageroI3XNZo(final PagerState pagerState, Modifier modifier, PaddingValues paddingValues, PageSize pageSize, int i, float f, Alignment.Horizontal horizontal, TargetedFlingBehavior targetedFlingBehavior, boolean z, boolean z2, Function1 function1, NestedScrollConnection nestedScrollConnection, SnapPosition snapPosition, final Function4 function4, Composer composer, final int i2, final int i3, final int i4) {
        int i5;
        Modifier modifier2;
        int i6;
        int i7;
        int i8;
        final int i9;
        int i10;
        final float f2;
        int i11;
        Alignment.Horizontal horizontal2;
        TargetedFlingBehavior targetedFlingBehavior2;
        int i12;
        int i13;
        int i14;
        int i15;
        int i16;
        int i17;
        int i18;
        int i19;
        int i20;
        int i21;
        final PaddingValues paddingValues2;
        final PageSize pageSize2;
        final boolean z3;
        final boolean z4;
        final Function1 function12;
        final NestedScrollConnection nestedScrollConnection2;
        final Modifier modifier3;
        final Alignment.Horizontal horizontal3;
        final TargetedFlingBehavior targetedFlingBehavior3;
        final SnapPosition snapPosition2;
        ScopeUpdateScope endRestartGroup;
        Modifier modifier4;
        int i22;
        PagerState pagerState2;
        int i23;
        Composer composer2;
        int i24;
        NestedScrollConnection nestedScrollConnection3;
        SnapPosition snapPosition3;
        boolean z5;
        Function1 function13;
        NestedScrollConnection nestedScrollConnection4;
        TargetedFlingBehavior targetedFlingBehavior4;
        PageSize pageSize3;
        boolean z6;
        PaddingValues paddingValues3;
        float f3;
        int i25;
        int i26;
        Composer startRestartGroup = composer.startRestartGroup(909160706);
        ComposerKt.sourceInformation(startRestartGroup, "C(VerticalPager)P(12,5,1,8!1,9:c#ui.unit.Dp,3!1,13,10!1,7,11)314@16560L26,300@16005L622:Pager.kt#g6yjnt");
        if ((i4 & 1) != 0) {
            i5 = i2 | 6;
        } else if ((i2 & 6) == 0) {
            i5 = (startRestartGroup.changed(pagerState) ? 4 : 2) | i2;
        } else {
            i5 = i2;
        }
        int i27 = i4 & 2;
        if (i27 != 0) {
            i5 |= 48;
        } else if ((i2 & 48) == 0) {
            modifier2 = modifier;
            i5 |= startRestartGroup.changed(modifier2) ? 32 : 16;
            i6 = i4 & 4;
            if (i6 == 0) {
                i5 |= AndroidBinXmlParser.Chunk.RES_XML_TYPE_RESOURCE_MAP;
            } else if ((i2 & AndroidBinXmlParser.Chunk.RES_XML_TYPE_RESOURCE_MAP) == 0) {
                i5 |= startRestartGroup.changed(paddingValues) ? 256 : 128;
            }
            i7 = i4 & 8;
            if (i7 == 0) {
                i5 |= 3072;
            } else if ((i2 & 3072) == 0) {
                i5 |= startRestartGroup.changed(pageSize) ? 2048 : 1024;
            }
            i8 = i4 & 16;
            if (i8 == 0) {
                i5 |= 24576;
            } else if ((i2 & 24576) == 0) {
                i9 = i;
                i5 |= startRestartGroup.changed(i9) ? 16384 : 8192;
                i10 = i4 & 32;
                if (i10 != 0) {
                    i5 |= ProfileVerifier.CompilationStatus.f197xf2722a21;
                    f2 = f;
                } else {
                    f2 = f;
                    if ((i2 & ProfileVerifier.CompilationStatus.f197xf2722a21) == 0) {
                        i5 |= startRestartGroup.changed(f2) ? 131072 : 65536;
                    }
                }
                i11 = i4 & 64;
                if (i11 != 0) {
                    i5 |= 1572864;
                    horizontal2 = horizontal;
                } else {
                    horizontal2 = horizontal;
                    if ((i2 & 1572864) == 0) {
                        i5 |= startRestartGroup.changed(horizontal2) ? 1048576 : 524288;
                    }
                }
                if ((i2 & 12582912) == 0) {
                    if ((i4 & 128) == 0) {
                        targetedFlingBehavior2 = targetedFlingBehavior;
                        if (startRestartGroup.changed(targetedFlingBehavior2)) {
                            i26 = 8388608;
                            i5 |= i26;
                        }
                    } else {
                        targetedFlingBehavior2 = targetedFlingBehavior;
                    }
                    i26 = 4194304;
                    i5 |= i26;
                } else {
                    targetedFlingBehavior2 = targetedFlingBehavior;
                }
                i12 = i4 & 256;
                if (i12 == 0) {
                    i13 = (i2 & 100663296) == 0 ? startRestartGroup.changed(z) ? AccessibilityEventCompat.TYPE_VIEW_TARGETED_BY_SCROLL : 33554432 : 100663296;
                    i14 = i4 & 512;
                    if (i14 == 0) {
                        i16 = i5 | 805306368;
                        i15 = i14;
                    } else {
                        if ((i2 & 805306368) == 0) {
                            i15 = i14;
                            i5 |= startRestartGroup.changed(z2) ? 536870912 : 268435456;
                        } else {
                            i15 = i14;
                        }
                        i16 = i5;
                    }
                    i17 = i4 & 1024;
                    if (i17 == 0) {
                        i18 = i3 | 6;
                    } else if ((i3 & 6) == 0) {
                        i18 = i3 | (startRestartGroup.changedInstance(function1) ? 4 : 2);
                    } else {
                        i18 = i3;
                    }
                    if ((i3 & 48) != 0) {
                        i19 = i17;
                        i18 |= ((i4 & 2048) == 0 && startRestartGroup.changedInstance(nestedScrollConnection)) ? 32 : 16;
                    } else {
                        i19 = i17;
                    }
                    int i28 = i18;
                    i20 = i4 & 4096;
                    if (i20 == 0) {
                        i21 = i28 | AndroidBinXmlParser.Chunk.RES_XML_TYPE_RESOURCE_MAP;
                    } else {
                        int i29 = i28;
                        if ((i3 & AndroidBinXmlParser.Chunk.RES_XML_TYPE_RESOURCE_MAP) == 0) {
                            i29 |= startRestartGroup.changed(snapPosition) ? 256 : 128;
                        }
                        i21 = i29;
                    }
                    if ((i4 & 8192) == 0) {
                        i21 |= 3072;
                    } else if ((i3 & 3072) == 0) {
                        i21 |= startRestartGroup.changedInstance(function4) ? 2048 : 1024;
                    }
                    if (!startRestartGroup.shouldExecute((i16 & 306783379) == 306783378 || (i21 & 1171) != 1170, i16 & 1)) {
                        startRestartGroup.startDefaults();
                        ComposerKt.sourceInformation(startRestartGroup, "291@15603L28,296@15827L55");
                        if ((i2 & 1) == 0 || startRestartGroup.getDefaultsInvalid()) {
                            modifier4 = i27 != 0 ? Modifier.INSTANCE : modifier2;
                            PaddingValues m1091PaddingValues0680j_4 = i6 != 0 ? PaddingKt.m1091PaddingValues0680j_4(C0723Dp.m7377constructorimpl(0.0f)) : paddingValues;
                            PageSize pageSize4 = i7 != 0 ? PageSize.Fill.INSTANCE : pageSize;
                            i22 = i8 != 0 ? 0 : i9;
                            float m7377constructorimpl = i10 != 0 ? C0723Dp.m7377constructorimpl(0.0f) : f2;
                            if (i11 != 0) {
                                horizontal2 = Alignment.INSTANCE.getCenterHorizontally();
                            }
                            if ((i4 & 128) != 0) {
                                composer2 = startRestartGroup;
                                i24 = i21;
                                pagerState2 = pagerState;
                                TargetedFlingBehavior flingBehavior = PagerDefaults.INSTANCE.flingBehavior(pagerState2, null, null, null, 0.0f, composer2, (i16 & 14) | ProfileVerifier.CompilationStatus.f197xf2722a21, 30);
                                i16 &= -29360129;
                                i23 = 0;
                                targetedFlingBehavior2 = flingBehavior;
                            } else {
                                pagerState2 = pagerState;
                                i23 = 0;
                                composer2 = startRestartGroup;
                                i24 = i21;
                            }
                            boolean z7 = i12 == 0 ? z : true;
                            boolean z8 = i15 != 0 ? i23 == true ? 1 : 0 : z2;
                            Function1 function14 = i19 != 0 ? null : function1;
                            if ((i4 & 2048) != 0) {
                                nestedScrollConnection3 = PagerDefaults.INSTANCE.pageNestedScrollConnection(pagerState2, Orientation.Vertical, composer2, (i16 & 14) | 432);
                                i24 &= -113;
                            } else {
                                nestedScrollConnection3 = nestedScrollConnection;
                            }
                            if (i20 != 0) {
                                z5 = z8;
                                function13 = function14;
                                nestedScrollConnection4 = nestedScrollConnection3;
                                snapPosition3 = SnapPosition.Start.INSTANCE;
                            } else {
                                snapPosition3 = snapPosition;
                                z5 = z8;
                                function13 = function14;
                                nestedScrollConnection4 = nestedScrollConnection3;
                            }
                            targetedFlingBehavior4 = targetedFlingBehavior2;
                            i21 = i24;
                            pageSize3 = pageSize4;
                            z6 = z7;
                            paddingValues3 = m1091PaddingValues0680j_4;
                            f3 = m7377constructorimpl;
                            i25 = i16;
                        } else {
                            startRestartGroup.skipToGroupEnd();
                            if ((i4 & 128) != 0) {
                                i16 &= -29360129;
                            }
                            if ((i4 & 2048) != 0) {
                                i21 &= -113;
                            }
                            pagerState2 = pagerState;
                            paddingValues3 = paddingValues;
                            z6 = z;
                            z5 = z2;
                            function13 = function1;
                            nestedScrollConnection4 = nestedScrollConnection;
                            snapPosition3 = snapPosition;
                            i23 = 0;
                            i22 = i9;
                            f3 = f2;
                            modifier4 = modifier2;
                            targetedFlingBehavior4 = targetedFlingBehavior2;
                            composer2 = startRestartGroup;
                            i25 = i16;
                            pageSize3 = pageSize;
                        }
                        composer2.endDefaults();
                        if (ComposerKt.isTraceInProgress()) {
                            ComposerKt.traceEventStart(909160706, i25, i21, "androidx.compose.foundation.pager.VerticalPager (Pager.kt:299)");
                            i23 = 0;
                        }
                        int i30 = (i21 & 1022) | ((i21 << 3) & 57344);
                        PagerState pagerState3 = pagerState2;
                        startRestartGroup = composer2;
                        Alignment.Horizontal horizontal4 = horizontal2;
                        Modifier modifier5 = modifier4;
                        int i31 = i22;
                        m1344VerticalPager8jOkeI(pagerState3, modifier5, paddingValues3, pageSize3, i31, f3, horizontal4, targetedFlingBehavior4, z6, z5, function13, nestedScrollConnection4, snapPosition3, OverscrollKt.rememberOverscrollEffect(composer2, i23), function4, startRestartGroup, i25 & 2147483646, i30, 0);
                        if (ComposerKt.isTraceInProgress()) {
                            ComposerKt.traceEventEnd();
                        }
                        snapPosition2 = snapPosition3;
                        nestedScrollConnection2 = nestedScrollConnection4;
                        function12 = function13;
                        z4 = z5;
                        z3 = z6;
                        targetedFlingBehavior3 = targetedFlingBehavior4;
                        horizontal3 = horizontal4;
                        f2 = f3;
                        i9 = i31;
                        pageSize2 = pageSize3;
                        paddingValues2 = paddingValues3;
                        modifier3 = modifier5;
                    } else {
                        startRestartGroup.skipToGroupEnd();
                        paddingValues2 = paddingValues;
                        pageSize2 = pageSize;
                        z3 = z;
                        z4 = z2;
                        function12 = function1;
                        nestedScrollConnection2 = nestedScrollConnection;
                        modifier3 = modifier2;
                        horizontal3 = horizontal2;
                        targetedFlingBehavior3 = targetedFlingBehavior2;
                        snapPosition2 = snapPosition;
                    }
                    endRestartGroup = startRestartGroup.endRestartGroup();
                    if (endRestartGroup == null) {
                        endRestartGroup.updateScope(new Function2<Composer, Integer, Unit>() { // from class: androidx.compose.foundation.pager.PagerKt$VerticalPager$2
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

                            public final void invoke(Composer composer3, int i32) {
                                PagerKt.m1345VerticalPageroI3XNZo(PagerState.this, modifier3, paddingValues2, pageSize2, i9, f2, horizontal3, targetedFlingBehavior3, z3, z4, function12, nestedScrollConnection2, snapPosition2, function4, composer3, RecomposeScopeImplKt.updateChangedFlags(i2 | 1), RecomposeScopeImplKt.updateChangedFlags(i3), i4);
                            }
                        });
                        return;
                    }
                    return;
                }
                i5 |= i13;
                i14 = i4 & 512;
                if (i14 == 0) {
                }
                i17 = i4 & 1024;
                if (i17 == 0) {
                }
                if ((i3 & 48) != 0) {
                }
                int i282 = i18;
                i20 = i4 & 4096;
                if (i20 == 0) {
                }
                if ((i4 & 8192) == 0) {
                }
                if (!startRestartGroup.shouldExecute((i16 & 306783379) == 306783378 || (i21 & 1171) != 1170, i16 & 1)) {
                }
                endRestartGroup = startRestartGroup.endRestartGroup();
                if (endRestartGroup == null) {
                }
            }
            i9 = i;
            i10 = i4 & 32;
            if (i10 != 0) {
            }
            i11 = i4 & 64;
            if (i11 != 0) {
            }
            if ((i2 & 12582912) == 0) {
            }
            i12 = i4 & 256;
            if (i12 == 0) {
            }
            i5 |= i13;
            i14 = i4 & 512;
            if (i14 == 0) {
            }
            i17 = i4 & 1024;
            if (i17 == 0) {
            }
            if ((i3 & 48) != 0) {
            }
            int i2822 = i18;
            i20 = i4 & 4096;
            if (i20 == 0) {
            }
            if ((i4 & 8192) == 0) {
            }
            if (!startRestartGroup.shouldExecute((i16 & 306783379) == 306783378 || (i21 & 1171) != 1170, i16 & 1)) {
            }
            endRestartGroup = startRestartGroup.endRestartGroup();
            if (endRestartGroup == null) {
            }
        }
        modifier2 = modifier;
        i6 = i4 & 4;
        if (i6 == 0) {
        }
        i7 = i4 & 8;
        if (i7 == 0) {
        }
        i8 = i4 & 16;
        if (i8 == 0) {
        }
        i9 = i;
        i10 = i4 & 32;
        if (i10 != 0) {
        }
        i11 = i4 & 64;
        if (i11 != 0) {
        }
        if ((i2 & 12582912) == 0) {
        }
        i12 = i4 & 256;
        if (i12 == 0) {
        }
        i5 |= i13;
        i14 = i4 & 512;
        if (i14 == 0) {
        }
        i17 = i4 & 1024;
        if (i17 == 0) {
        }
        if ((i3 & 48) != 0) {
        }
        int i28222 = i18;
        i20 = i4 & 4096;
        if (i20 == 0) {
        }
        if ((i4 & 8192) == 0) {
        }
        if (!startRestartGroup.shouldExecute((i16 & 306783379) == 306783378 || (i21 & 1171) != 1170, i16 & 1)) {
        }
        endRestartGroup = startRestartGroup.endRestartGroup();
        if (endRestartGroup == null) {
        }
    }

    public static final int currentPageOffset(SnapPosition snapPosition, int i, int i2, int i3, int i4, int i5, int i6, float f, int i7) {
        return MathKt.roundToInt(snapPosition.position(i, i2, i4, i5, i6, i7) - (f * (i2 + i3)));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final boolean pagerSemantics$performForwardPaging(PagerState pagerState, CoroutineScope coroutineScope) {
        if (!pagerState.getCanScrollForward()) {
            return false;
        }
        BuildersKt__Builders_commonKt.launch$default(coroutineScope, null, null, new PagerKt$pagerSemantics$performForwardPaging$1(pagerState, null), 3, null);
        return true;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final boolean pagerSemantics$performBackwardPaging(PagerState pagerState, CoroutineScope coroutineScope) {
        if (!pagerState.getCanScrollBackward()) {
            return false;
        }
        BuildersKt__Builders_commonKt.launch$default(coroutineScope, null, null, new PagerKt$pagerSemantics$performBackwardPaging$1(pagerState, null), 3, null);
        return true;
    }

    public static final Modifier pagerSemantics(Modifier modifier, final PagerState pagerState, final boolean z, final CoroutineScope coroutineScope, boolean z2) {
        if (z2) {
            return modifier.then(SemanticsModifierKt.semantics$default(Modifier.INSTANCE, false, new Function1<SemanticsPropertyReceiver, Unit>() { // from class: androidx.compose.foundation.pager.PagerKt$pagerSemantics$1
                /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                {
                    super(1);
                }

                @Override // kotlin.jvm.functions.Function1
                public /* bridge */ /* synthetic */ Unit invoke(SemanticsPropertyReceiver semanticsPropertyReceiver) {
                    invoke2(semanticsPropertyReceiver);
                    return Unit.INSTANCE;
                }

                /* renamed from: invoke, reason: avoid collision after fix types in other method */
                public final void invoke2(SemanticsPropertyReceiver semanticsPropertyReceiver) {
                    if (z) {
                        final PagerState pagerState2 = pagerState;
                        final CoroutineScope coroutineScope2 = coroutineScope;
                        SemanticsPropertiesKt.pageUp$default(semanticsPropertyReceiver, null, new Function0<Boolean>() { // from class: androidx.compose.foundation.pager.PagerKt$pagerSemantics$1.1
                            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                            {
                                super(0);
                            }

                            /* JADX WARN: Can't rename method to resolve collision */
                            @Override // kotlin.jvm.functions.Function0
                            public final Boolean invoke() {
                                boolean pagerSemantics$performBackwardPaging;
                                pagerSemantics$performBackwardPaging = PagerKt.pagerSemantics$performBackwardPaging(PagerState.this, coroutineScope2);
                                return Boolean.valueOf(pagerSemantics$performBackwardPaging);
                            }
                        }, 1, null);
                        final PagerState pagerState3 = pagerState;
                        final CoroutineScope coroutineScope3 = coroutineScope;
                        SemanticsPropertiesKt.pageDown$default(semanticsPropertyReceiver, null, new Function0<Boolean>() { // from class: androidx.compose.foundation.pager.PagerKt$pagerSemantics$1.2
                            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                            {
                                super(0);
                            }

                            /* JADX WARN: Can't rename method to resolve collision */
                            @Override // kotlin.jvm.functions.Function0
                            public final Boolean invoke() {
                                boolean pagerSemantics$performForwardPaging;
                                pagerSemantics$performForwardPaging = PagerKt.pagerSemantics$performForwardPaging(PagerState.this, coroutineScope3);
                                return Boolean.valueOf(pagerSemantics$performForwardPaging);
                            }
                        }, 1, null);
                        return;
                    }
                    final PagerState pagerState4 = pagerState;
                    final CoroutineScope coroutineScope4 = coroutineScope;
                    SemanticsPropertiesKt.pageLeft$default(semanticsPropertyReceiver, null, new Function0<Boolean>() { // from class: androidx.compose.foundation.pager.PagerKt$pagerSemantics$1.3
                        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                        {
                            super(0);
                        }

                        /* JADX WARN: Can't rename method to resolve collision */
                        @Override // kotlin.jvm.functions.Function0
                        public final Boolean invoke() {
                            boolean pagerSemantics$performBackwardPaging;
                            pagerSemantics$performBackwardPaging = PagerKt.pagerSemantics$performBackwardPaging(PagerState.this, coroutineScope4);
                            return Boolean.valueOf(pagerSemantics$performBackwardPaging);
                        }
                    }, 1, null);
                    final PagerState pagerState5 = pagerState;
                    final CoroutineScope coroutineScope5 = coroutineScope;
                    SemanticsPropertiesKt.pageRight$default(semanticsPropertyReceiver, null, new Function0<Boolean>() { // from class: androidx.compose.foundation.pager.PagerKt$pagerSemantics$1.4
                        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                        {
                            super(0);
                        }

                        /* JADX WARN: Can't rename method to resolve collision */
                        @Override // kotlin.jvm.functions.Function0
                        public final Boolean invoke() {
                            boolean pagerSemantics$performForwardPaging;
                            pagerSemantics$performForwardPaging = PagerKt.pagerSemantics$performForwardPaging(PagerState.this, coroutineScope5);
                            return Boolean.valueOf(pagerSemantics$performForwardPaging);
                        }
                    }, 1, null);
                }
            }, 1, null));
        }
        return modifier.then(Modifier.INSTANCE);
    }
}
