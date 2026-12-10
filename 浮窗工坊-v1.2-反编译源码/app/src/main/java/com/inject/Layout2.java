package com.inject;

import android.content.Context;
import android.widget.LinearLayout;
import android.widget.ScrollView;

/* loaded from: assets/payload.dex */
final class Layout2 {
    final LinearLayout controls;
    final LinearLayout listParent;
    final LinearLayout root;

    Layout2(Context context, boolean z) {
        this.root = new LinearLayout(context);
        if (!z) {
            this.root.setOrientation(1);
            this.controls = this.root;
            this.listParent = this.root;
            return;
        }
        this.root.setOrientation(0);
        ScrollView scrollView = new ScrollView(context);
        LinearLayout linearLayout = new LinearLayout(context);
        linearLayout.setOrientation(1);
        scrollView.addView(linearLayout);
        LinearLayout linearLayout2 = new LinearLayout(context);
        linearLayout2.setOrientation(1);
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(0, -1, 1.0f);
        LinearLayout.LayoutParams layoutParams2 = new LinearLayout.LayoutParams(0, -1, 1.2f);
        this.root.addView(scrollView, layoutParams);
        this.root.addView(linearLayout2, layoutParams2);
        this.controls = linearLayout;
        this.listParent = linearLayout2;
    }
}
