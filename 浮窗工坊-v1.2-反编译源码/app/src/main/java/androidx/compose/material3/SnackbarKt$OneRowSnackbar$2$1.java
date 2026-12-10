package androidx.compose.material3;

import androidx.compose.material3.tokens.SnackbarTokens;
import androidx.compose.p000ui.layout.AlignmentLineKt;
import androidx.compose.p000ui.layout.LayoutIdKt;
import androidx.compose.p000ui.layout.Measurable;
import androidx.compose.p000ui.layout.MeasurePolicy;
import androidx.compose.p000ui.layout.MeasureResult;
import androidx.compose.p000ui.layout.MeasureScope;
import androidx.compose.p000ui.layout.Placeable;
import androidx.compose.p000ui.unit.Constraints;
import androidx.compose.p000ui.util.ListUtilsKt;
import java.util.List;
import kotlin.KotlinNothingValueException;
import kotlin.Metadata;
import kotlin.Unit;
import kotlin.jvm.functions.Function1;
import kotlin.jvm.internal.Intrinsics;
import kotlin.ranges.RangesKt;

/* compiled from: Snackbar.kt */
@Metadata(m218k = 3, m219mv = {2, 0, 0}, m221xi = 48)
/* loaded from: classes.dex */
final class SnackbarKt$OneRowSnackbar$2$1 implements MeasurePolicy {
    final /* synthetic */ String $actionTag;
    final /* synthetic */ String $dismissActionTag;
    final /* synthetic */ String $textTag;

    SnackbarKt$OneRowSnackbar$2$1(String str, String str2, String str3) {
        this.$actionTag = str;
        this.$dismissActionTag = str2;
        this.$textTag = str3;
    }

    @Override // androidx.compose.p000ui.layout.MeasurePolicy
    /* renamed from: measure-3p2s80s */
    public final MeasureResult mo405measure3p2s80s(MeasureScope measureScope, List<? extends Measurable> list, long j) {
        float f;
        Measurable measurable;
        Measurable measurable2;
        int i;
        int i2;
        int i3;
        int i4;
        int i5;
        float f2;
        int i6;
        int max;
        int height;
        int i7;
        float f3;
        MeasureScope measureScope2 = measureScope;
        int m7330getMaxWidthimpl = Constraints.m7330getMaxWidthimpl(j);
        f = SnackbarKt.ContainerMaxWidth;
        int min = Math.min(m7330getMaxWidthimpl, measureScope2.mo743roundToPx0680j_4(f));
        String str = this.$actionTag;
        List<? extends Measurable> list2 = list;
        int size = list2.size();
        int i8 = 0;
        while (true) {
            if (i8 >= size) {
                measurable = null;
                break;
            }
            measurable = list.get(i8);
            if (Intrinsics.areEqual(LayoutIdKt.getLayoutId(measurable), str)) {
                break;
            }
            i8++;
        }
        Measurable measurable3 = measurable;
        Placeable mo6140measureBRTryo0 = measurable3 != null ? measurable3.mo6140measureBRTryo0(j) : null;
        String str2 = this.$dismissActionTag;
        int size2 = list2.size();
        int i9 = 0;
        while (true) {
            if (i9 >= size2) {
                measurable2 = null;
                break;
            }
            measurable2 = list.get(i9);
            if (Intrinsics.areEqual(LayoutIdKt.getLayoutId(measurable2), str2)) {
                break;
            }
            i9++;
        }
        Measurable measurable4 = measurable2;
        final Placeable mo6140measureBRTryo02 = measurable4 != null ? measurable4.mo6140measureBRTryo0(j) : null;
        if (mo6140measureBRTryo0 != null) {
            i = mo6140measureBRTryo0.getWidth();
            i2 = mo6140measureBRTryo0.getHeight();
        } else {
            i = 0;
            i2 = 0;
        }
        if (mo6140measureBRTryo02 != null) {
            int width = mo6140measureBRTryo02.getWidth();
            i3 = mo6140measureBRTryo02.getHeight();
            i4 = width;
        } else {
            i3 = 0;
            i4 = 0;
        }
        if (i4 == 0) {
            f3 = SnackbarKt.TextEndExtraSpacing;
            i5 = measureScope2.mo743roundToPx0680j_4(f3);
        } else {
            i5 = 0;
        }
        int coerceAtLeast = RangesKt.coerceAtLeast(((min - i) - i4) - i5, Constraints.m7332getMinWidthimpl(j));
        String str3 = this.$textTag;
        int size3 = list2.size();
        int i10 = 0;
        while (i10 < size3) {
            Measurable measurable5 = list.get(i10);
            if (Intrinsics.areEqual(LayoutIdKt.getLayoutId(measurable5), str3)) {
                int i11 = i3;
                final Placeable mo6140measureBRTryo03 = measurable5.mo6140measureBRTryo0(Constraints.m7320copyZbe2FdA$default(j, 0, coerceAtLeast, 0, 0, 9, null));
                int i12 = mo6140measureBRTryo03.get(AlignmentLineKt.getFirstBaseline());
                int i13 = mo6140measureBRTryo03.get(AlignmentLineKt.getLastBaseline());
                boolean z = true;
                boolean z2 = (i12 == Integer.MIN_VALUE || i13 == Integer.MIN_VALUE) ? false : true;
                if (i12 != i13 && z2) {
                    z = false;
                }
                final int i14 = min - i4;
                final int i15 = i14 - i;
                if (!z) {
                    f2 = SnackbarKt.HeightToFirstLine;
                    i6 = measureScope2.mo743roundToPx0680j_4(f2) - i12;
                    max = Math.max(measureScope2.mo743roundToPx0680j_4(SnackbarTokens.INSTANCE.m3955getTwoLinesContainerHeightD9Ej5fM()), mo6140measureBRTryo03.getHeight() + i6);
                    if (mo6140measureBRTryo0 != null) {
                        height = (max - mo6140measureBRTryo0.getHeight()) / 2;
                    }
                    height = 0;
                } else {
                    max = Math.max(measureScope2.mo743roundToPx0680j_4(SnackbarTokens.INSTANCE.m3954getSingleLineContainerHeightD9Ej5fM()), Math.max(i2, i11));
                    i6 = (max - mo6140measureBRTryo03.getHeight()) / 2;
                    if (mo6140measureBRTryo0 != null && (i7 = mo6140measureBRTryo0.get(AlignmentLineKt.getFirstBaseline())) != Integer.MIN_VALUE) {
                        height = (i12 + i6) - i7;
                    }
                    height = 0;
                }
                final int i16 = height;
                int i17 = max;
                final int i18 = i6;
                final int height2 = mo6140measureBRTryo02 != null ? (i17 - mo6140measureBRTryo02.getHeight()) / 2 : 0;
                final Placeable placeable = mo6140measureBRTryo0;
                return MeasureScope.layout$default(measureScope2, min, i17, null, new Function1() { // from class: androidx.compose.material3.SnackbarKt$OneRowSnackbar$2$1$$ExternalSyntheticLambda0
                    @Override // kotlin.jvm.functions.Function1
                    public final Object invoke(Object obj) {
                        return SnackbarKt$OneRowSnackbar$2$1.measure_3p2s80s$lambda$4(Placeable.this, i18, mo6140measureBRTryo02, i14, height2, placeable, i15, i16, (Placeable.PlacementScope) obj);
                    }
                }, 4, null);
            }
            i10++;
            measureScope2 = measureScope;
        }
        ListUtilsKt.throwNoSuchElementException("Collection contains no element matching the predicate.");
        throw new KotlinNothingValueException();
    }

    static final Unit measure_3p2s80s$lambda$4(Placeable placeable, int i, Placeable placeable2, int i2, int i3, Placeable placeable3, int i4, int i5, Placeable.PlacementScope placementScope) {
        Placeable.PlacementScope.placeRelative$default(placementScope, placeable, 0, i, 0.0f, 4, null);
        if (placeable2 != null) {
            Placeable.PlacementScope.placeRelative$default(placementScope, placeable2, i2, i3, 0.0f, 4, null);
        }
        if (placeable3 != null) {
            Placeable.PlacementScope.placeRelative$default(placementScope, placeable3, i4, i5, 0.0f, 4, null);
        }
        return Unit.INSTANCE;
    }
}
