package com.inject;

import android.view.View;
import android.view.animation.DecelerateInterpolator;
import android.view.animation.OvershootInterpolator;

/* loaded from: assets/payload.dex */
final class Anim {
    private Anim() {
    }

    /* renamed from: in */
    static void m92in(View view) {
        try {
            view.setAlpha(0.0f);
            view.setScaleX(0.92f);
            view.setScaleY(0.92f);
            view.setTranslationY(C0979Ui.dpPx(view.getContext(), 10));
            view.animate().alpha(1.0f).scaleX(1.0f).scaleY(1.0f).translationY(0.0f).setDuration(190L).setInterpolator(new DecelerateInterpolator()).start();
        } catch (Throwable th) {
        }
    }

    static void ballIn(View view) {
        try {
            view.setAlpha(0.0f);
            view.setScaleX(0.6f);
            view.setScaleY(0.6f);
            view.animate().alpha(1.0f).scaleX(1.0f).scaleY(1.0f).setDuration(240L).setInterpolator(new OvershootInterpolator(1.4f)).start();
        } catch (Throwable th) {
        }
    }

    static void press(View view, boolean z) {
        try {
            view.animate().scaleX(z ? 0.88f : 1.0f).scaleY(z ? 0.88f : 1.0f).setDuration(z ? 70L : 150L).setInterpolator(z ? new DecelerateInterpolator() : new OvershootInterpolator(1.2f)).start();
        } catch (Throwable th) {
        }
    }

    static void out(View view, Runnable runnable) {
        try {
            view.animate().alpha(0.0f).scaleX(0.94f).scaleY(0.94f).setDuration(100L).setInterpolator(new DecelerateInterpolator()).withEndAction(runnable).start();
        } catch (Throwable th) {
            runnable.run();
        }
    }
}
