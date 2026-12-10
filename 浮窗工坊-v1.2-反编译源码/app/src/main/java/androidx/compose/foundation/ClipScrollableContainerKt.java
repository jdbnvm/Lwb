package androidx.compose.foundation;

import androidx.compose.foundation.gestures.Orientation;
import androidx.compose.p000ui.Modifier;
import androidx.compose.p000ui.draw.ClipKt;
import androidx.compose.p000ui.unit.C0723Dp;
import com.reandroid.arsc.value.ResConfigBase;
import kotlin.Metadata;

/* compiled from: ClipScrollableContainer.kt */
@Metadata(m216d1 = {"\u0000\u0016\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\u001a\u0014\u0010\u0005\u001a\u00020\u0006*\u00020\u00062\u0006\u0010\u0007\u001a\u00020\bH\u0007\"\u0016\u0010\u0000\u001a\u00020\u0001X\u0080\u0004¢\u0006\n\n\u0002\u0010\u0004\u001a\u0004\b\u0002\u0010\u0003¨\u0006\t"}, m217d2 = {"MaxSupportedElevation", "Landroidx/compose/ui/unit/Dp;", "getMaxSupportedElevation", "()F", "F", "clipScrollableContainer", "Landroidx/compose/ui/Modifier;", ResConfigBase.NAME_orientation, "Landroidx/compose/foundation/gestures/Orientation;", "foundation_release"}, m218k = 2, m219mv = {1, 9, 0}, m221xi = 48)
/* loaded from: classes.dex */
public final class ClipScrollableContainerKt {
    private static final float MaxSupportedElevation = C0723Dp.m7377constructorimpl(30.0f);

    public static final Modifier clipScrollableContainer(Modifier modifier, Orientation orientation) {
        Modifier clip;
        if (orientation == Orientation.Vertical) {
            clip = ClipKt.clip(Modifier.INSTANCE, VerticalScrollableClipShape.INSTANCE);
        } else {
            clip = ClipKt.clip(Modifier.INSTANCE, HorizontalScrollableClipShape.INSTANCE);
        }
        return modifier.then(clip);
    }

    public static final float getMaxSupportedElevation() {
        return MaxSupportedElevation;
    }
}
