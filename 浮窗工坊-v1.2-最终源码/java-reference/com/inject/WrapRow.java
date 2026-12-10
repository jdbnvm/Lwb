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
        int iMax = 0;
        int i3 = 0;
        int iMax2 = 0;
        int i4 = 0;
        for (int i5 = 0; i5 < getChildCount(); i5++) {
            View childAt = getChildAt(i5);
            if (childAt.getVisibility() != 8) {
                measureChild(childAt, View.MeasureSpec.makeMeasureSpec(0, 0), View.MeasureSpec.makeMeasureSpec(0, 0));
                int measuredWidth = childAt.getMeasuredWidth();
                int measuredHeight = childAt.getMeasuredHeight();
                if (i3 > 0 && i3 + measuredWidth > size) {
                    i4 += iMax2 + this.gapPx;
                    i3 = 0;
                    iMax2 = 0;
                }
                i3 += measuredWidth + this.gapPx;
                iMax2 = Math.max(iMax2, measuredHeight);
                iMax = Math.max(iMax, i3);
            }
        }
        if (size <= 0) {
            size = iMax;
        }
        setMeasuredDimension(size, Math.max(iMax2, i4 + iMax2));
    }

    @Override // android.view.ViewGroup, android.view.View
    protected void onLayout(boolean z, int i, int i2, int i3, int i4) {
        int i5 = i3 - i;
        int i6 = 0;
        int i7 = 0;
        int iMax = 0;
        for (int i8 = 0; i8 < getChildCount(); i8++) {
            View childAt = getChildAt(i8);
            if (childAt.getVisibility() != 8) {
                int measuredWidth = childAt.getMeasuredWidth();
                int measuredHeight = childAt.getMeasuredHeight();
                if (i6 > 0 && i6 + measuredWidth > i5) {
                    i7 += iMax + this.gapPx;
                    i6 = 0;
                    iMax = 0;
                }
                childAt.layout(i6, i7, i6 + measuredWidth, i7 + measuredHeight);
                i6 += measuredWidth + this.gapPx;
                iMax = Math.max(iMax, measuredHeight);
            }
        }
    }
}
