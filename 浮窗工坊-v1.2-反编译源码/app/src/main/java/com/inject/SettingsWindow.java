package com.inject;

import android.content.Context;
import android.content.Intent;
import android.graphics.Typeface;
import android.graphics.drawable.GradientDrawable;
import android.net.Uri;
import android.os.Build;
import android.os.Handler;
import android.os.Looper;
import android.util.Log;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewGroup;
import android.view.WindowManager;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.TextView;

/* loaded from: assets/payload.dex */
final class SettingsWindow {
    private static final String[] MENU_NAMES = {"内存工具", "图片查看器", "文件", "网络监听"};
    private static final String TAG = "BOInject";
    private final Context ctx;

    /* renamed from: lp */
    private WindowManager.LayoutParams f278lp;
    private LinearLayout orderBox;
    private View root;
    private boolean shown;
    private TextView status;

    /* renamed from: ui */
    private final Handler f279ui = new Handler(Looper.getMainLooper());

    /* renamed from: wm */
    private final WindowManager f280wm;

    SettingsWindow(Context context) {
        this.ctx = context;
        this.f280wm = (WindowManager) context.getSystemService("window");
    }

    boolean isShown() {
        return this.shown;
    }

    void show() {
        if (!this.shown && OverlayHost.canDraw(this.ctx)) {
            if (this.root == null) {
                build();
            }
            this.f278lp = newParams();
            this.f280wm.addView(this.root, this.f278lp);
            this.shown = true;
            Anim.m92in(this.root);
            refresh();
        }
    }

    void hide() {
        if (this.shown) {
            try {
                this.f280wm.removeView(this.root);
            } catch (Throwable th) {
                Log.i(TAG, "remove: " + th);
            }
            this.shown = false;
        }
    }

    private WindowManager.LayoutParams newParams() {
        WindowManager.LayoutParams layoutParams = new WindowManager.LayoutParams(C0979Ui.panelWidth(this.ctx), C0979Ui.panelHeight(this.ctx), Build.VERSION.SDK_INT >= 26 ? 2038 : 2002, 40, -3);
        layoutParams.gravity = 8388659;
        layoutParams.x = C0979Ui.panelX(this.ctx);
        layoutParams.y = C0979Ui.panelY(this.ctx);
        return layoutParams;
    }

    private void build() {
        ScrollView scrollView = new ScrollView(this.ctx);
        C0892Bg.apply(this.ctx, scrollView, m97dp(16), round(C0979Ui.bgAlpha(), m97dp(16), 1, C0979Ui.stroke()));
        LinearLayout linearLayout = new LinearLayout(this.ctx);
        linearLayout.setOrientation(1);
        linearLayout.setPadding(m97dp(14), m97dp(10), m97dp(14), m97dp(10));
        this.root = scrollView;
        LinearLayout linearLayout2 = new LinearLayout(this.ctx);
        linearLayout2.setOrientation(0);
        linearLayout2.setGravity(16);
        TextView textView = new TextView(this.ctx);
        textView.setText("设置");
        textView.setTextColor(C0979Ui.text());
        textView.setTextSize(2, 16.0f);
        textView.setTypeface(Typeface.DEFAULT_BOLD);
        linearLayout2.addView(textView, new LinearLayout.LayoutParams(0, -2, 1.0f));
        TextView chip = chip("×");
        chip.setOnClickListener(new View.OnClickListener() { // from class: com.inject.SettingsWindow.1
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                OverlayHost.closeSettings();
            }
        });
        linearLayout2.addView(chip);
        linearLayout.addView(linearLayout2);
        linearLayout2.setOnTouchListener(new View.OnTouchListener() { // from class: com.inject.SettingsWindow.2

            /* renamed from: lx */
            private float f281lx;

            /* renamed from: ly */
            private float f282ly;

            @Override // android.view.View.OnTouchListener
            public boolean onTouch(View view, MotionEvent motionEvent) {
                switch (motionEvent.getActionMasked()) {
                    case 0:
                        this.f281lx = motionEvent.getRawX();
                        this.f282ly = motionEvent.getRawY();
                        break;
                    case 2:
                        int rawX = (int) (motionEvent.getRawX() - this.f281lx);
                        int rawY = (int) (motionEvent.getRawY() - this.f282ly);
                        this.f281lx = motionEvent.getRawX();
                        this.f282ly = motionEvent.getRawY();
                        if (rawX != 0 || rawY != 0) {
                            SettingsWindow.this.f278lp.x += rawX;
                            SettingsWindow.this.f278lp.y += rawY;
                            try {
                                SettingsWindow.this.f280wm.updateViewLayout(SettingsWindow.this.root, SettingsWindow.this.f278lp);
                                break;
                            } catch (Throwable th) {
                                break;
                            }
                        }
                }
                return true;
            }
        });
        linearLayout.addView(label("悬浮球大小"));
        LinearLayout linearLayout3 = new LinearLayout(this.ctx);
        int[] iArr = {40, 48, 56, 64, 72};
        for (int i = 0; i < 5; i++) {
            final int i2 = iArr[i];
            TextView chip2 = chip(i2 + "dp");
            chip2.setTag("size:" + i2);
            chip2.setOnClickListener(new View.OnClickListener() { // from class: com.inject.SettingsWindow.3
                @Override // android.view.View.OnClickListener
                public void onClick(View view) {
                    BoSettings.sizeDp = i2;
                    SettingsWindow.this.apply();
                }
            });
            linearLayout3.addView(chip2);
        }
        linearLayout.addView(scroll(linearLayout3));
        linearLayout.addView(label("透明度"));
        LinearLayout linearLayout4 = new LinearLayout(this.ctx);
        int[] iArr2 = {40, 60, 80, 100};
        for (int i3 = 0; i3 < 4; i3++) {
            final int i4 = iArr2[i3];
            TextView chip3 = chip(i4 + "%");
            chip3.setTag("alpha:" + i4);
            chip3.setOnClickListener(new View.OnClickListener() { // from class: com.inject.SettingsWindow.4
                @Override // android.view.View.OnClickListener
                public void onClick(View view) {
                    BoSettings.alpha = i4;
                    SettingsWindow.this.apply();
                }
            });
            linearLayout4.addView(chip3);
        }
        linearLayout.addView(scroll(linearLayout4));
        linearLayout.addView(label("位置记忆"));
        LinearLayout linearLayout5 = new LinearLayout(this.ctx);
        TextView chip4 = chip("记住位置");
        chip4.setTag("pos:1");
        chip4.setOnClickListener(new View.OnClickListener() { // from class: com.inject.SettingsWindow.5
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                BoSettings.rememberPos = true;
                SettingsWindow.this.apply();
            }
        });
        linearLayout5.addView(chip4);
        TextView chip5 = chip("每次复位");
        chip5.setTag("pos:0");
        chip5.setOnClickListener(new View.OnClickListener() { // from class: com.inject.SettingsWindow.6
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                BoSettings.rememberPos = false;
                BoSettings.posX = -1;
                BoSettings.posY = -1;
                SettingsWindow.this.apply();
            }
        });
        linearLayout5.addView(chip5);
        linearLayout.addView(scroll(linearLayout5));
        linearLayout.addView(label("主题"));
        LinearLayout linearLayout6 = new LinearLayout(this.ctx);
        TextView chip6 = chip("深色");
        chip6.setTag("theme:0");
        chip6.setOnClickListener(new View.OnClickListener() { // from class: com.inject.SettingsWindow.7
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                BoSettings.theme = 0;
                SettingsWindow.this.apply();
            }
        });
        linearLayout6.addView(chip6);
        TextView chip7 = chip("亮色");
        chip7.setTag("theme:1");
        chip7.setOnClickListener(new View.OnClickListener() { // from class: com.inject.SettingsWindow.8
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                BoSettings.theme = 1;
                SettingsWindow.this.apply();
            }
        });
        linearLayout6.addView(chip7);
        linearLayout.addView(scroll(linearLayout6));
        linearLayout.addView(label("菜单顺序（↑↓ 调整）"));
        this.orderBox = new LinearLayout(this.ctx);
        this.orderBox.setOrientation(1);
        linearLayout.addView(this.orderBox);
        LinearLayout linearLayout7 = new LinearLayout(this.ctx);
        linearLayout7.setOrientation(0);
        linearLayout7.setPadding(0, m97dp(8), 0, 0);
        TextView chip8 = chip("恢复默认");
        chip8.setOnClickListener(new View.OnClickListener() { // from class: com.inject.SettingsWindow.9
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                BoSettings.sizeDp = 56;
                BoSettings.alpha = 100;
                BoSettings.rememberPos = true;
                BoSettings.theme = 0;
                BoSettings.order = new int[]{0, 1, 2, 3};
                BoSettings.posX = -1;
                BoSettings.posY = -1;
                SettingsWindow.this.apply();
            }
        });
        linearLayout7.addView(chip8);
        linearLayout.addView(scroll(linearLayout7));
        linearLayout.addView(label("关于"));
        TextView textView2 = new TextView(this.ctx);
        textView2.setText("作者：相望x60");
        textView2.setTextColor(C0979Ui.text());
        textView2.setTextSize(2, 12.0f);
        textView2.setPadding(m97dp(2), 0, 0, m97dp(2));
        linearLayout.addView(textView2);
        TextView textView3 = new TextView(this.ctx);
        textView3.setText("B站：https://b23.tv/Jn3QjjC");
        textView3.setTextColor(C0979Ui.accentText());
        textView3.setTextSize(2, 12.0f);
        textView3.setPadding(m97dp(2), m97dp(2), 0, m97dp(2));
        textView3.setOnClickListener(new View.OnClickListener() { // from class: com.inject.SettingsWindow.10
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                try {
                    Intent intent = new Intent("android.intent.action.VIEW", Uri.parse("https://b23.tv/Jn3QjjC"));
                    intent.addFlags(268435456);
                    SettingsWindow.this.ctx.startActivity(intent);
                } catch (Throwable th) {
                    if (SettingsWindow.this.status != null) {
                        SettingsWindow.this.status.setText("打开链接失败: " + th);
                    }
                }
            }
        });
        linearLayout.addView(textView3);
        this.status = new TextView(this.ctx);
        this.status.setTextColor(C0979Ui.dim());
        this.status.setTextSize(2, 11.0f);
        this.status.setPadding(0, m97dp(6), 0, 0);
        linearLayout.addView(this.status);
        scrollView.addView(linearLayout);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void apply() {
        BoSettings.save(this.ctx);
        refresh();
        OverlayHost.applySettings();
        if (this.status != null) {
            this.status.setText("已保存并应用");
        }
    }

    private void refresh() {
        styleGroup(this.root, "size", BoSettings.sizeDp);
        styleGroup(this.root, "alpha", BoSettings.alpha);
        styleGroup(this.root, "pos", BoSettings.rememberPos ? 1 : 0);
        styleGroup(this.root, "theme", BoSettings.theme);
        rebuildOrder();
    }

    private void rebuildOrder() {
        if (this.orderBox == null) {
            return;
        }
        this.orderBox.removeAllViews();
        final int i = 0;
        while (i < BoSettings.order.length) {
            int i2 = BoSettings.order[i];
            LinearLayout linearLayout = new LinearLayout(this.ctx);
            linearLayout.setOrientation(0);
            linearLayout.setGravity(16);
            TextView textView = new TextView(this.ctx);
            int i3 = i + 1;
            textView.setText(i3 + ". " + MENU_NAMES[Math.max(0, Math.min(MENU_NAMES.length - 1, i2))]);
            textView.setTextColor(C0979Ui.text());
            textView.setTextSize(2, 13.0f);
            linearLayout.addView(textView, new LinearLayout.LayoutParams(0, -2, 1.0f));
            TextView chip = chip("↑");
            chip.setOnClickListener(new View.OnClickListener() { // from class: com.inject.SettingsWindow.11
                @Override // android.view.View.OnClickListener
                public void onClick(View view) {
                    SettingsWindow.this.swap(i, i - 1);
                }
            });
            linearLayout.addView(chip);
            TextView chip2 = chip("↓");
            chip2.setOnClickListener(new View.OnClickListener() { // from class: com.inject.SettingsWindow.12
                @Override // android.view.View.OnClickListener
                public void onClick(View view) {
                    SettingsWindow.this.swap(i, i + 1);
                }
            });
            linearLayout.addView(chip2);
            this.orderBox.addView(linearLayout);
            i = i3;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void swap(int i, int i2) {
        if (i < 0 || i2 < 0 || i >= BoSettings.order.length || i2 >= BoSettings.order.length) {
            return;
        }
        int i3 = BoSettings.order[i];
        BoSettings.order[i] = BoSettings.order[i2];
        BoSettings.order[i2] = i3;
        BoSettings.save(this.ctx);
        rebuildOrder();
        OverlayHost.applySettings();
    }

    private void styleGroup(View view, String str, int i) {
        style((ViewGroup) view, str, i);
    }

    private void style(ViewGroup viewGroup, String str, int i) {
        for (int i2 = 0; i2 < viewGroup.getChildCount(); i2++) {
            View childAt = viewGroup.getChildAt(i2);
            if (childAt instanceof ViewGroup) {
                style((ViewGroup) childAt, str, i);
            } else if (childAt instanceof TextView) {
                TextView textView = (TextView) childAt;
                Object tag = textView.getTag();
                if (tag instanceof String) {
                    String str2 = (String) tag;
                    if (str2.startsWith(str + ":")) {
                        boolean equals = str2.equals(str + ":" + i);
                        textView.setBackground(round(equals ? 859538166 : C0979Ui.chip(), m97dp(16), 1, equals ? -12877066 : C0979Ui.stroke()));
                        textView.setTextColor(equals ? C0979Ui.text() : C0979Ui.dim());
                    }
                }
            }
        }
    }

    private View scroll(View view) {
        if (view instanceof ViewGroup) {
            WrapRow wrapRow = new WrapRow(this.ctx, m97dp(6));
            ViewGroup viewGroup = (ViewGroup) view;
            while (viewGroup.getChildCount() > 0) {
                View childAt = viewGroup.getChildAt(0);
                viewGroup.removeViewAt(0);
                wrapRow.addView(childAt);
            }
            return wrapRow;
        }
        return view;
    }

    private TextView label(String str) {
        TextView textView = new TextView(this.ctx);
        textView.setText(str);
        textView.setTextColor(C0979Ui.dim());
        textView.setTextSize(2, 11.0f);
        textView.setPadding(m97dp(2), m97dp(10), 0, m97dp(4));
        return textView;
    }

    private TextView chip(String str) {
        FitTextView fitTextView = new FitTextView(this.ctx);
        fitTextView.setText(str);
        fitTextView.setTextColor(C0979Ui.text());
        fitTextView.setTextSize(2, 12.0f);
        fitTextView.setGravity(17);
        fitTextView.setPadding(m97dp(9), m97dp(6), m97dp(9), m97dp(6));
        fitTextView.setBackground(round(C0979Ui.chip(), m97dp(16), 1, C0979Ui.stroke()));
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-2, -2);
        layoutParams.rightMargin = m97dp(6);
        fitTextView.setLayoutParams(layoutParams);
        return fitTextView;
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
    private int m97dp(int i) {
        return (int) ((i * this.ctx.getResources().getDisplayMetrics().density) + 0.5f);
    }
}
