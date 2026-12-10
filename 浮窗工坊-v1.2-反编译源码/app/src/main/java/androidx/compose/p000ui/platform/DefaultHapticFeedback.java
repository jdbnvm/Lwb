package androidx.compose.p000ui.platform;

import android.view.View;
import androidx.compose.p000ui.hapticfeedback.HapticFeedback;
import androidx.compose.p000ui.hapticfeedback.HapticFeedbackType;
import kotlin.Metadata;

/* compiled from: HapticFeedback.android.kt */
@Metadata(m216d1 = {"\u0000 \n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0003\b\u0000\u0018\u00002\u00020\u0001B\r\u0012\u0006\u0010\u0002\u001a\u00020\u0003¢\u0006\u0002\u0010\u0004J\u001a\u0010\u0005\u001a\u00020\u00062\u0006\u0010\u0007\u001a\u00020\bH\u0016ø\u0001\u0000¢\u0006\u0004\b\t\u0010\nR\u000e\u0010\u0002\u001a\u00020\u0003X\u0082\u0004¢\u0006\u0002\n\u0000\u0082\u0002\u0007\n\u0005\b¡\u001e0\u0001¨\u0006\u000b"}, m217d2 = {"Landroidx/compose/ui/platform/DefaultHapticFeedback;", "Landroidx/compose/ui/hapticfeedback/HapticFeedback;", "view", "Landroid/view/View;", "(Landroid/view/View;)V", "performHapticFeedback", "", "hapticFeedbackType", "Landroidx/compose/ui/hapticfeedback/HapticFeedbackType;", "performHapticFeedback-CdsT49E", "(I)V", "ui_release"}, m218k = 1, m219mv = {1, 9, 0}, m221xi = 48)
/* loaded from: classes.dex */
public final class DefaultHapticFeedback implements HapticFeedback {
    public static final int $stable = 8;
    private final View view;

    public DefaultHapticFeedback(View view) {
        this.view = view;
    }

    @Override // androidx.compose.p000ui.hapticfeedback.HapticFeedback
    /* renamed from: performHapticFeedback-CdsT49E */
    public void mo5514performHapticFeedbackCdsT49E(int hapticFeedbackType) {
        if (HapticFeedbackType.m5518equalsimpl0(hapticFeedbackType, HapticFeedbackType.INSTANCE.m5522getConfirm5zf0vsI())) {
            this.view.performHapticFeedback(16);
            return;
        }
        if (HapticFeedbackType.m5518equalsimpl0(hapticFeedbackType, HapticFeedbackType.INSTANCE.m5523getContextClick5zf0vsI())) {
            this.view.performHapticFeedback(6);
            return;
        }
        if (HapticFeedbackType.m5518equalsimpl0(hapticFeedbackType, HapticFeedbackType.INSTANCE.m5524getGestureEnd5zf0vsI())) {
            this.view.performHapticFeedback(13);
            return;
        }
        if (HapticFeedbackType.m5518equalsimpl0(hapticFeedbackType, HapticFeedbackType.INSTANCE.m5525getGestureThresholdActivate5zf0vsI())) {
            this.view.performHapticFeedback(23);
            return;
        }
        if (HapticFeedbackType.m5518equalsimpl0(hapticFeedbackType, HapticFeedbackType.INSTANCE.m5526getLongPress5zf0vsI())) {
            this.view.performHapticFeedback(0);
            return;
        }
        if (HapticFeedbackType.m5518equalsimpl0(hapticFeedbackType, HapticFeedbackType.INSTANCE.m5527getReject5zf0vsI())) {
            this.view.performHapticFeedback(17);
            return;
        }
        if (HapticFeedbackType.m5518equalsimpl0(hapticFeedbackType, HapticFeedbackType.INSTANCE.m5528getSegmentFrequentTick5zf0vsI())) {
            this.view.performHapticFeedback(27);
            return;
        }
        if (HapticFeedbackType.m5518equalsimpl0(hapticFeedbackType, HapticFeedbackType.INSTANCE.m5529getSegmentTick5zf0vsI())) {
            this.view.performHapticFeedback(26);
            return;
        }
        if (HapticFeedbackType.m5518equalsimpl0(hapticFeedbackType, HapticFeedbackType.INSTANCE.m5530getTextHandleMove5zf0vsI())) {
            this.view.performHapticFeedback(9);
            return;
        }
        if (HapticFeedbackType.m5518equalsimpl0(hapticFeedbackType, HapticFeedbackType.INSTANCE.m5531getToggleOff5zf0vsI())) {
            this.view.performHapticFeedback(22);
        } else if (HapticFeedbackType.m5518equalsimpl0(hapticFeedbackType, HapticFeedbackType.INSTANCE.m5532getToggleOn5zf0vsI())) {
            this.view.performHapticFeedback(21);
        } else if (HapticFeedbackType.m5518equalsimpl0(hapticFeedbackType, HapticFeedbackType.INSTANCE.m5533getVirtualKey5zf0vsI())) {
            this.view.performHapticFeedback(1);
        }
    }
}
