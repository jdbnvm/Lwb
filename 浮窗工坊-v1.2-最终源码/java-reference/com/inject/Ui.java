package com.inject;

import android.content.Context;
import android.content.res.Resources;
import android.util.DisplayMetrics;

/* loaded from: assets/payload.dex */
final class Ui {
    private Ui() {
    }

    static boolean light() {
        return BoSettings.theme == 1;
    }

    static int bg() {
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
        int iMin = Math.min(displayMetrics.widthPixels, displayMetrics.heightPixels);
        int iMax = Math.max(displayMetrics.widthPixels, displayMetrics.heightPixels);
        int iStatusBar = statusBar(context);
        if (displayMetrics.widthPixels > displayMetrics.heightPixels) {
            return new int[]{Math.min(Math.max(dpPx(context, 360), (int) Math.min(displayMetrics.widthPixels * 0.62f, dpPx(context, 720))), displayMetrics.widthPixels - dpPx(context, 16)), Math.max(dpPx(context, 220), (displayMetrics.heightPixels - iStatusBar) - dpPx(context, 24))};
        }
        int iDpPx = iMin - dpPx(context, 16);
        int iMin2 = Math.min((iMax - iStatusBar) - dpPx(context, 90), dpPx(context, 620));
        if (iDpPx <= 0 || iMin2 <= 0) {
            return new int[]{dpPx(context, 320), dpPx(context, 480)};
        }
        float f = iMin2 / iDpPx;
        int iDpPx2 = (displayMetrics.heightPixels - iStatusBar) - dpPx(context, 30);
        int iDpPx3 = displayMetrics.widthPixels - dpPx(context, 16);
        if (iDpPx2 < iMin2) {
            iMin2 = Math.max(dpPx(context, 200), iDpPx2);
            iDpPx = (int) (iMin2 / f);
        }
        if (iDpPx <= iDpPx3) {
            iDpPx3 = iDpPx;
        } else {
            iMin2 = (int) (iDpPx3 * f);
        }
        return new int[]{Math.max(dpPx(context, 200), iDpPx3), Math.max(dpPx(context, 200), iMin2)};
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
