package com.inject;

import android.content.Context;
import android.content.res.Resources;
import android.util.DisplayMetrics;

/* renamed from: com.inject.Ui */
/* loaded from: assets/payload.dex */
final class C0979Ui {
    private C0979Ui() {
    }

    static boolean light() {
        return BoSettings.theme == 1;
    }

    /* renamed from: bg */
    static int m100bg() {
        return light() ? -657414 : -15524821;
    }

    static int bgAlpha() {
        return light() ? -218103809 : -233760218;
    }

    static int panel() {
        return light() ? -1 : -15854042;
    }

    static int panelAlt() {
        return light() ? -854535 : -15721944;
    }

    static int chip() {
        return light() ? -1643535 : -14997704;
    }

    static int text() {
        return light() ? -15327189 : -1510913;
    }

    static int dim() {
        return light() ? -10785925 : -7362881;
    }

    static int stroke() {
        return light() ? 436207616 : 587202559;
    }

    static int strokeStrong() {
        return light() ? 855638016 : 872415231;
    }

    static int accentText() {
        return light() ? -14856488 : -8407041;
    }

    static int dpPx(Context context, int i) {
        return (int) ((i * context.getResources().getDisplayMetrics().density) + 0.5f);
    }

    static boolean landscape(Context context) {
        DisplayMetrics displayMetrics = context.getResources().getDisplayMetrics();
        return displayMetrics.widthPixels > displayMetrics.heightPixels;
    }

    private static int[] panelSize(Context context) {
        DisplayMetrics displayMetrics = context.getResources().getDisplayMetrics();
        int min = Math.min(displayMetrics.widthPixels, displayMetrics.heightPixels);
        int max = Math.max(displayMetrics.widthPixels, displayMetrics.heightPixels);
        int statusBar = statusBar(context);
        if (displayMetrics.widthPixels > displayMetrics.heightPixels) {
            return new int[]{Math.min(Math.max(dpPx(context, 360), (int) Math.min(displayMetrics.widthPixels * 0.62f, dpPx(context, 720))), displayMetrics.widthPixels - dpPx(context, 16)), Math.max(dpPx(context, 220), (displayMetrics.heightPixels - statusBar) - dpPx(context, 24))};
        }
        int dpPx = min - dpPx(context, 16);
        int min2 = Math.min((max - statusBar) - dpPx(context, 90), dpPx(context, 620));
        if (dpPx <= 0 || min2 <= 0) {
            return new int[]{dpPx(context, 320), dpPx(context, 480)};
        }
        float f = min2 / dpPx;
        int dpPx2 = (displayMetrics.heightPixels - statusBar) - dpPx(context, 30);
        int dpPx3 = displayMetrics.widthPixels - dpPx(context, 16);
        if (dpPx2 < min2) {
            min2 = Math.max(dpPx(context, 200), dpPx2);
            dpPx = (int) (min2 / f);
        }
        if (dpPx <= dpPx3) {
            dpPx3 = dpPx;
        } else {
            min2 = (int) (dpPx3 * f);
        }
        return new int[]{Math.max(dpPx(context, 200), dpPx3), Math.max(dpPx(context, 200), min2)};
    }

    static int panelWidth(Context context) {
        return panelSize(context)[0];
    }

    static int panelHeight(Context context) {
        return panelSize(context)[1];
    }

    static int panelX(Context context) {
        return Math.max(0, (context.getResources().getDisplayMetrics().widthPixels - panelWidth(context)) / 2);
    }

    static int panelY(Context context) {
        return statusBar(context) + dpPx(context, 44);
    }

    static int statusBar(Context context) {
        try {
            Resources resources = context.getResources();
            int identifier = resources.getIdentifier("status_bar_height", "dimen", "android");
            if (identifier > 0) {
                int dimensionPixelSize = resources.getDimensionPixelSize(identifier);
                if (dimensionPixelSize > 0) {
                    return dimensionPixelSize;
                }
            }
        } catch (Throwable th) {
        }
        return (int) (context.getResources().getDisplayMetrics().density * 24.0f);
    }
}
