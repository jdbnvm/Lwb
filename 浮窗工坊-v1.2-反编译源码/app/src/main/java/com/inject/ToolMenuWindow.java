package com.inject;

import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.graphics.Typeface;
import android.graphics.drawable.GradientDrawable;
import android.os.Build;
import android.util.Log;
import android.view.View;
import android.view.WindowManager;
import android.widget.FrameLayout;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.TextView;
import java.io.InputStream;

/* loaded from: assets/payload.dex */
final class ToolMenuWindow {
    private static final String TAG = "BOInject";
    private final Context ctx;

    /* renamed from: lp */
    private WindowManager.LayoutParams f283lp;
    private FrameLayout root;
    private boolean shown;

    /* renamed from: wm */
    private final WindowManager f284wm;

    ToolMenuWindow(Context context) {
        this.ctx = context;
        this.f284wm = (WindowManager) context.getSystemService("window");
    }

    boolean isShown() {
        return this.shown;
    }

    void show() {
        if (!this.shown && OverlayHost.canDraw(this.ctx)) {
            if (this.root == null) {
                build();
            }
            this.f283lp = newParams();
            this.f284wm.addView(this.root, this.f283lp);
            this.shown = true;
            Anim.m92in(this.root);
        }
    }

    void hide() {
        if (this.shown) {
            try {
                this.f284wm.removeView(this.root);
            } catch (Throwable th) {
                Log.i(TAG, "remove: " + th);
            }
            this.shown = false;
        }
    }

    private WindowManager.LayoutParams newParams() {
        WindowManager.LayoutParams layoutParams = new WindowManager.LayoutParams(-1, -1, Build.VERSION.SDK_INT >= 26 ? 2038 : 2002, 40, -3);
        layoutParams.gravity = 8388659;
        return layoutParams;
    }

    private void build() {
        this.root = new FrameLayout(this.ctx);
        this.root.setBackgroundColor(C0979Ui.light() ? 855638016 : 1711276032);
        this.root.setOnClickListener(new View.OnClickListener() { // from class: com.inject.ToolMenuWindow.1
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                OverlayHost.closeMenu();
            }
        });
        LinearLayout linearLayout = new LinearLayout(this.ctx);
        linearLayout.setOrientation(1);
        linearLayout.setPadding(m98dp(14), m98dp(12), m98dp(14), m98dp(12));
        C0892Bg.apply(this.ctx, linearLayout, m98dp(18), round(C0979Ui.bgAlpha(), m98dp(18), 1, C0979Ui.strokeStrong()));
        linearLayout.setOnClickListener(new View.OnClickListener() { // from class: com.inject.ToolMenuWindow.2
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
            }
        });
        TextView textView = new TextView(this.ctx);
        textView.setText("工具");
        textView.setTextColor(C0979Ui.dim());
        textView.setTextSize(2, 12.0f);
        textView.setPadding(m98dp(4), 0, 0, m98dp(8));
        linearLayout.addView(textView);
        for (int i : BoSettings.order) {
            View entryFor = entryFor(i);
            if (entryFor != null) {
                linearLayout.addView(entryFor);
            }
        }
        linearLayout.addView(entry("bo_icon_net.png", "设置", "球大小 / 透明度 / 位置 / 主题", -10193781, 'S', new Runnable() { // from class: com.inject.ToolMenuWindow.3
            @Override // java.lang.Runnable
            public void run() {
                OverlayHost.closeMenu();
                OverlayHost.openSettings();
            }
        }));
        FrameLayout.LayoutParams layoutParams = new FrameLayout.LayoutParams(m98dp(290), -2);
        layoutParams.gravity = 17;
        this.root.addView(linearLayout, layoutParams);
    }

    private View entryFor(int i) {
        switch (i) {
            case 3:
                if (Config.read(this.ctx).net) {
                    break;
                }
                break;
        }
        return null;
    }

    private View entry(String str, String str2, String str3, int i, char c, final Runnable runnable) {
        LinearLayout linearLayout = new LinearLayout(this.ctx);
        linearLayout.setOrientation(0);
        linearLayout.setGravity(16);
        linearLayout.setPadding(m98dp(6), m98dp(10), m98dp(6), m98dp(10));
        linearLayout.setOnClickListener(new View.OnClickListener() { // from class: com.inject.ToolMenuWindow.8
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                runnable.run();
            }
        });
        FrameLayout frameLayout = new FrameLayout(this.ctx);
        Bitmap loadAsset = loadAsset(str);
        if (loadAsset != null) {
            ImageView imageView = new ImageView(this.ctx);
            imageView.setImageBitmap(loadAsset);
            imageView.setScaleType(ImageView.ScaleType.FIT_CENTER);
            frameLayout.addView(imageView, new FrameLayout.LayoutParams(m98dp(40), m98dp(40)));
        } else {
            TextView textView = new TextView(this.ctx);
            textView.setText(String.valueOf(c));
            textView.setTextColor(-1);
            textView.setTextSize(2, 18.0f);
            textView.setTypeface(Typeface.DEFAULT_BOLD);
            textView.setGravity(17);
            textView.setBackground(round(i, m98dp(10), 0, 0));
            frameLayout.addView(textView, new FrameLayout.LayoutParams(m98dp(40), m98dp(40)));
        }
        linearLayout.addView(frameLayout, new LinearLayout.LayoutParams(m98dp(40), m98dp(40)));
        LinearLayout linearLayout2 = new LinearLayout(this.ctx);
        linearLayout2.setOrientation(1);
        linearLayout2.setPadding(m98dp(12), 0, 0, 0);
        TextView textView2 = new TextView(this.ctx);
        textView2.setText(str2);
        textView2.setTextColor(C0979Ui.text());
        textView2.setTextSize(2, 15.0f);
        textView2.setTypeface(Typeface.DEFAULT_BOLD);
        linearLayout2.addView(textView2);
        TextView textView3 = new TextView(this.ctx);
        textView3.setText(str3);
        textView3.setTextColor(C0979Ui.dim());
        textView3.setTextSize(2, 11.0f);
        linearLayout2.addView(textView3);
        linearLayout.addView(linearLayout2, new LinearLayout.LayoutParams(0, -2, 1.0f));
        TextView textView4 = new TextView(this.ctx);
        textView4.setText("›");
        textView4.setTextColor(C0979Ui.dim());
        textView4.setTextSize(2, 20.0f);
        linearLayout.addView(textView4);
        return linearLayout;
    }

    private Bitmap loadAsset(String str) {
        InputStream inputStream;
        try {
            inputStream = this.ctx.getAssets().open(str);
            try {
                return BitmapFactory.decodeStream(inputStream);
            } catch (Throwable th) {
                th = th;
                try {
                    Log.i(TAG, "icon " + str + ": " + th);
                    if (inputStream != null) {
                        try {
                            inputStream.close();
                        } catch (Throwable th2) {
                        }
                    }
                    return null;
                } finally {
                    if (inputStream != null) {
                        try {
                            inputStream.close();
                        } catch (Throwable th3) {
                        }
                    }
                }
            }
        } catch (Throwable th4) {
            th = th4;
            inputStream = null;
        }
    }

    private GradientDrawable round(int i, int i2, int i3, int i4) {
        GradientDrawable gradientDrawable = new GradientDrawable();
        gradientDrawable.setColor(i);
        gradientDrawable.setCornerRadius(i2);
        if (i3 > 0) {
            gradientDrawable.setStroke(i3, i4);
        }
        return gradientDrawable;
    }

    /* renamed from: dp */
    private int m98dp(int i) {
        return (int) ((i * this.ctx.getResources().getDisplayMetrics().density) + 0.5f);
    }
}
