package com.inject;

import android.content.Context;
import android.text.TextPaint;
import android.view.View;
import android.widget.TextView;

/* loaded from: assets/payload.dex */
final class FitTextView extends TextView {
    private float minSp;
    private float preferSp;

    FitTextView(Context context) {
        super(context);
        this.minSp = 7.0f;
        this.preferSp = 12.0f;
    }

    void setPreferSp(float f) {
        this.preferSp = f;
        setTextSize(2, f);
    }

    void setMinSp(float f) {
        this.minSp = f;
    }

    @Override // android.widget.TextView, android.view.View
    protected void onMeasure(int i, int i2) {
        int mode = View.MeasureSpec.getMode(i);
        int size = View.MeasureSpec.getSize(i);
        TextPaint paint = getPaint();
        float f = this.preferSp;
        if (mode != 0 && size > 0 && getText() != null) {
            float fMax = Math.max(1, size - (getCompoundPaddingLeft() + getCompoundPaddingRight()));
            while (f > this.minSp && paint.measureText(getText().toString()) > fMax) {
                f -= 0.5f;
                setTextSize(2, f);
                paint = getPaint();
            }
        }
        super.onMeasure(i, i2);
    }
}
