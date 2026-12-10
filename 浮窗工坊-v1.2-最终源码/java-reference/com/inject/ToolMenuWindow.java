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
    private WindowManager.LayoutParams lp;
    private FrameLayout root;
    private boolean shown;
    private final WindowManager wm;

    ToolMenuWindow(Context context) {
        this.ctx = context;
        this.wm = (WindowManager) context.getSystemService("window");
    }

    boolean isShown() {
        return this.shown;
    }

    void show() {
        if (!this.shown && OverlayHost.canDraw(this.ctx)) {
            if (this.root == null) {
                build();
            }
            this.lp = newParams();
            this.wm.addView(this.root, this.lp);
            this.shown = true;
            Anim.in(this.root);
        }
    }

    void hide() {
        if (this.shown) {
            try {
                this.wm.removeView(this.root);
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
        this.root.setBackgroundColor(Ui.light() ? 855638016 : 1711276032);
        this.root.setOnClickListener(new View.OnClickListener() { // from class: com.inject.ToolMenuWindow.1
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                OverlayHost.closeMenu();
            }
        });
        LinearLayout linearLayout = new LinearLayout(this.ctx);
        linearLayout.setOrientation(1);
        linearLayout.setPadding(dp(14), dp(12), dp(14), dp(12));
        Bg.apply(this.ctx, linearLayout, dp(18), round(Ui.bgAlpha(), dp(18), 1, Ui.strokeStrong()));
        linearLayout.setOnClickListener(new View.OnClickListener() { // from class: com.inject.ToolMenuWindow.2
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
            }
        });
        TextView textView = new TextView(this.ctx);
        textView.setText("工具");
        textView.setTextColor(Ui.dim());
        textView.setTextSize(2, 12.0f);
        textView.setPadding(dp(4), 0, 0, dp(8));
        linearLayout.addView(textView);
        for (int i : BoSettings.order) {
            View viewEntryFor = entryFor(i);
            if (viewEntryFor != null) {
                linearLayout.addView(viewEntryFor);
            }
        }
        linearLayout.addView(entry("bo_icon_net.png", "设置", "球大小 / 透明度 / 位置 / 主题", -10193781, 'S', new Runnable() { // from class: com.inject.ToolMenuWindow.3
            @Override // java.lang.Runnable
            public void run() {
                OverlayHost.closeMenu();
                OverlayHost.openSettings();
            }
        }));
        FrameLayout.LayoutParams layoutParams = new FrameLayout.LayoutParams(dp(290), -2);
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
        linearLayout.setPadding(dp(6), dp(10), dp(6), dp(10));
        linearLayout.setOnClickListener(new View.OnClickListener() { // from class: com.inject.ToolMenuWindow.8
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                runnable.run();
            }
        });
        FrameLayout frameLayout = new FrameLayout(this.ctx);
        Bitmap bitmapLoadAsset = loadAsset(str);
        if (bitmapLoadAsset != null) {
            ImageView imageView = new ImageView(this.ctx);
            imageView.setImageBitmap(bitmapLoadAsset);
            imageView.setScaleType(ImageView.ScaleType.FIT_CENTER);
            frameLayout.addView(imageView, new FrameLayout.LayoutParams(dp(40), dp(40)));
        } else {
            TextView textView = new TextView(this.ctx);
            textView.setText(String.valueOf(c));
            textView.setTextColor(-1);
            textView.setTextSize(2, 18.0f);
            textView.setTypeface(Typeface.DEFAULT_BOLD);
            textView.setGravity(17);
            textView.setBackground(round(i, dp(10), 0, 0));
            frameLayout.addView(textView, new FrameLayout.LayoutParams(dp(40), dp(40)));
        }
        linearLayout.addView(frameLayout, new LinearLayout.LayoutParams(dp(40), dp(40)));
        LinearLayout linearLayout2 = new LinearLayout(this.ctx);
        linearLayout2.setOrientation(1);
        linearLayout2.setPadding(dp(12), 0, 0, 0);
        TextView textView2 = new TextView(this.ctx);
        textView2.setText(str2);
        textView2.setTextColor(Ui.text());
        textView2.setTextSize(2, 15.0f);
        textView2.setTypeface(Typeface.DEFAULT_BOLD);
        linearLayout2.addView(textView2);
        TextView textView3 = new TextView(this.ctx);
        textView3.setText(str3);
        textView3.setTextColor(Ui.dim());
        textView3.setTextSize(2, 11.0f);
        linearLayout2.addView(textView3);
        linearLayout.addView(linearLayout2, new LinearLayout.LayoutParams(0, -2, 1.0f));
        TextView textView4 = new TextView(this.ctx);
        textView4.setText("›");
        textView4.setTextColor(Ui.dim());
        textView4.setTextSize(2, 20.0f);
        linearLayout.addView(textView4);
        return linearLayout;
    }

    private Bitmap loadAsset(String str) {
        InputStream inputStreamOpen;
        try {
            inputStreamOpen = this.ctx.getAssets().open(str);
            try {
                return BitmapFactory.decodeStream(inputStreamOpen);
            } catch (Throwable th) {
                th = th;
                try {
                    Log.i(TAG, "icon " + str + ": " + th);
                    if (inputStreamOpen != null) {
                        try {
                            inputStreamOpen.close();
                        } catch (Throwable th2) {
                        }
                    }
                    return null;
                } finally {
                    if (inputStreamOpen != null) {
                        try {
                            inputStreamOpen.close();
                        } catch (Throwable th3) {
                        }
                    }
                }
            }
        } catch (Throwable th4) {
            th = th4;
            inputStreamOpen = null;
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

    private int dp(int i) {
        return (int) ((i * this.ctx.getResources().getDisplayMetrics().density) + 0.5f);
    }
}
