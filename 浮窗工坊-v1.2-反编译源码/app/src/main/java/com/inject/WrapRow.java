package com.inject;

import android.content.Context;
import android.view.View;
import android.view.ViewGroup;

/* loaded from: assets/payload.dex */
final class WrapRow extends ViewGroup {
    private final int gapPx;

    WrapRow(Context context, int i) {
        super(context);
        this.gapPx = i;
    }

    @Override // android.view.View
    protected void onMeasure(int i, int i2) {
        int size = View.MeasureSpec.getSize(i);
        if (size <= 0) {
            size = getSuggestedMinimumWidth();
        }
        if (size <= 0) {
            size = 10000;
        }
        int i3 = 0;
        int i4 = 0;
        int i5 = 0;
        int i6 = 0;
        for (int i7 = 0; i7 < getChildCount(); i7++) {
            View childAt = getChildAt(i7);
            if (childAt.getVisibility() != 8) {
                measureChild(childAt, View.MeasureSpec.makeMeasureSpec(0, 0), View.MeasureSpec.makeMeasureSpec(0, 0));
                int measuredWidth = childAt.getMeasuredWidth();
                int measuredHeight = childAt.getMeasuredHeight();
                if (i4 > 0 && i4 + measuredWidth > size) {
                    i6 += i5 + this.gapPx;
                    i4 = 0;
                    i5 = 0;
                }
                i4 += measuredWidth + this.gapPx;
                i5 = Math.max(i5, measuredHeight);
                i3 = Math.max(i3, i4);
            }
        }
        if (size <= 0) {
            size = i3;
        }
        setMeasuredDimension(size, Math.max(i5, i6 + i5));
    }

    @Override // android.view.ViewGroup, android.view.View
    protected void onLayout(boolean z, int i, int i2, int i3, int i4) {
        int i5 = i3 - i;
        int i6 = 0;
        int i7 = 0;
        int i8 = 0;
        for (int i9 = 0; i9 < getChildCount(); i9++) {
            View childAt = getChildAt(i9);
            if (childAt.getVisibility() != 8) {
                int measuredWidth = childAt.getMeasuredWidth();
                int measuredHeight = childAt.getMeasuredHeight();
                if (i6 > 0 && i6 + measuredWidth > i5) {
                    i7 += i8 + this.gapPx;
                    i6 = 0;
                    i8 = 0;
                }
                childAt.layout(i6, i7, i6 + measuredWidth, i7 + measuredHeight);
                i6 += measuredWidth + this.gapPx;
                i8 = Math.max(i8, measuredHeight);
            }
        }
    }
}
