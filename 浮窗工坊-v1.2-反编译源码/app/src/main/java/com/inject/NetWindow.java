package com.inject;

import android.content.Context;
import android.graphics.Typeface;
import android.graphics.drawable.GradientDrawable;
import android.os.Build;
import android.os.Handler;
import android.os.Looper;
import android.util.Log;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewGroup;
import android.view.WindowManager;
import android.widget.AdapterView;
import android.widget.BaseAdapter;
import android.widget.HorizontalScrollView;
import android.widget.LinearLayout;
import android.widget.ListAdapter;
import android.widget.ListView;
import android.widget.ScrollView;
import android.widget.TextView;
import com.inject.NetHook;
import java.text.SimpleDateFormat;
import java.util.ArrayList;
import java.util.Date;
import java.util.List;
import java.util.Locale;

/* loaded from: assets/payload.dex */
final class NetWindow {
    private static final String TAG = "BOInject";
    private Adapter adapter;
    private final Context ctx;
    private ScrollView detail;
    private TextView detailText;
    private ListView list;
    private LinearLayout listParent;

    /* renamed from: lp */
    private WindowManager.LayoutParams f271lp;
    private LinearLayout root;
    private boolean shown;
    private TextView status;

    /* renamed from: wm */
    private final WindowManager f273wm;

    /* renamed from: ui */
    private final Handler f272ui = new Handler(Looper.getMainLooper());
    private final List<NetHook.Rec> rows = new ArrayList();

    NetWindow(Context context) {
        this.ctx = context;
        this.f273wm = (WindowManager) context.getSystemService("window");
    }

    boolean isShown() {
        return this.shown;
    }

    void show() {
        if (!this.shown && OverlayHost.canDraw(this.ctx)) {
            if (this.root == null) {
                build();
            }
            this.f271lp = newParams();
            this.f273wm.addView(this.root, this.f271lp);
            this.shown = true;
            Anim.m92in(this.root);
            refresh();
        }
    }

    void hide() {
        if (this.shown) {
            try {
                this.f273wm.removeView(this.root);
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
        Layout2 layout2 = new Layout2(this.ctx, C0979Ui.landscape(this.ctx));
        this.root = layout2.root;
        LinearLayout linearLayout = layout2.controls;
        this.listParent = layout2.listParent;
        C0892Bg.apply(this.ctx, this.root, m95dp(16), round(C0979Ui.bgAlpha(), m95dp(16), 1, C0979Ui.stroke()));
        this.root.setPadding(m95dp(10), m95dp(8), m95dp(10), m95dp(8));
        LinearLayout linearLayout2 = new LinearLayout(this.ctx);
        linearLayout2.setOrientation(0);
        linearLayout2.setGravity(16);
        TextView textView = new TextView(this.ctx);
        textView.setText("网络请求");
        textView.setTextColor(C0979Ui.text());
        textView.setTextSize(2, 15.0f);
        textView.setTypeface(Typeface.DEFAULT_BOLD);
        linearLayout2.addView(textView, new LinearLayout.LayoutParams(0, -2, 1.0f));
        TextView chip = chip("清空");
        chip.setOnClickListener(new View.OnClickListener() { // from class: com.inject.NetWindow.1
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                NetHook.clear();
                NetWindow.this.refresh();
            }
        });
        linearLayout2.addView(chip);
        TextView chip2 = chip("×");
        chip2.setOnClickListener(new View.OnClickListener() { // from class: com.inject.NetWindow.2
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                OverlayHost.closeNet();
            }
        });
        linearLayout2.addView(chip2);
        HorizontalScrollView horizontalScrollView = new HorizontalScrollView(this.ctx);
        horizontalScrollView.setHorizontalScrollBarEnabled(false);
        horizontalScrollView.addView(linearLayout2);
        linearLayout.addView(horizontalScrollView);
        linearLayout2.setOnTouchListener(new View.OnTouchListener() { // from class: com.inject.NetWindow.3

            /* renamed from: lx */
            private float f274lx;

            /* renamed from: ly */
            private float f275ly;

            @Override // android.view.View.OnTouchListener
            public boolean onTouch(View view, MotionEvent motionEvent) {
                switch (motionEvent.getActionMasked()) {
                    case 0:
                        this.f274lx = motionEvent.getRawX();
                        this.f275ly = motionEvent.getRawY();
                        break;
                    case 2:
                        int rawX = (int) (motionEvent.getRawX() - this.f274lx);
                        int rawY = (int) (motionEvent.getRawY() - this.f275ly);
                        this.f274lx = motionEvent.getRawX();
                        this.f275ly = motionEvent.getRawY();
                        if (rawX != 0 || rawY != 0) {
                            NetWindow.this.f271lp.x += rawX;
                            NetWindow.this.f271lp.y += rawY;
                            try {
                                NetWindow.this.f273wm.updateViewLayout(NetWindow.this.root, NetWindow.this.f271lp);
                                break;
                            } catch (Throwable th) {
                                break;
                            }
                        }
                }
                return true;
            }
        });
        this.status = new TextView(this.ctx);
        this.status.setTextColor(C0979Ui.accentText());
        this.status.setTextSize(2, 11.0f);
        this.status.setPadding(m95dp(2), m95dp(2), 0, m95dp(4));
        linearLayout.addView(this.status);
        this.list = new ListView(this.ctx);
        this.list.setDivider(null);
        if (!C0892Bg.available(this.ctx)) {
            this.list.setBackgroundColor(C0979Ui.panel());
        }
        this.adapter = new Adapter();
        this.list.setAdapter((ListAdapter) this.adapter);
        this.list.setOnItemClickListener(new AdapterView.OnItemClickListener() { // from class: com.inject.NetWindow.4
            @Override // android.widget.AdapterView.OnItemClickListener
            public void onItemClick(AdapterView<?> adapterView, View view, int i, long j) {
                if (i >= 0 && i < NetWindow.this.rows.size()) {
                    NetWindow.this.showDetail((NetHook.Rec) NetWindow.this.rows.get(i));
                }
            }
        });
        this.listParent.addView(this.list, new LinearLayout.LayoutParams(-1, 0, 1.0f));
        this.detail = new ScrollView(this.ctx);
        this.detail.setVisibility(8);
        this.detailText = new TextView(this.ctx);
        this.detailText.setTextColor(C0979Ui.text());
        this.detailText.setTextSize(2, 11.0f);
        this.detailText.setTypeface(Typeface.MONOSPACE);
        this.detailText.setPadding(m95dp(6), m95dp(6), m95dp(6), m95dp(6));
        this.detail.addView(this.detailText);
        this.listParent.addView(this.detail, new LinearLayout.LayoutParams(-1, 0, 1.0f));
        TextView chip3 = chip("返回列表");
        chip3.setOnClickListener(new View.OnClickListener() { // from class: com.inject.NetWindow.5
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                NetWindow.this.detail.setVisibility(8);
                NetWindow.this.list.setVisibility(0);
            }
        });
        linearLayout.addView(chip3);
    }

    private TextView chip(String str) {
        FitTextView fitTextView = new FitTextView(this.ctx);
        fitTextView.setText(str);
        fitTextView.setTextColor(C0979Ui.text());
        fitTextView.setTextSize(2, 12.0f);
        fitTextView.setGravity(17);
        fitTextView.setPadding(m95dp(10), m95dp(6), m95dp(10), m95dp(6));
        fitTextView.setBackground(round(C0979Ui.chip(), m95dp(16), 0, 0));
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-2, -2);
        layoutParams.rightMargin = m95dp(6);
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

    /* JADX INFO: Access modifiers changed from: private */
    /* renamed from: dp */
    public int m95dp(int i) {
        return (int) ((i * this.ctx.getResources().getDisplayMetrics().density) + 0.5f);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void refresh() {
        String str;
        this.rows.clear();
        this.rows.addAll(NetHook.snapshot());
        if (this.adapter != null) {
            this.adapter.notifyDataSetChanged();
        }
        if (this.status != null) {
            TextView textView = this.status;
            if (this.rows.isEmpty()) {
                str = "暂无请求（该应用可能没用 OkHttp，或客户端在 hook 之前就建好了）";
            } else {
                str = "共 " + this.rows.size() + " 条，点一条看详情";
            }
            textView.setText(str);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void showDetail(NetHook.Rec rec) {
        StringBuilder sb = new StringBuilder();
        sb.append("时间  ").append(new SimpleDateFormat("HH:mm:ss", Locale.US).format(new Date(rec.time))).append("   耗时 ").append(rec.f270ms).append(" ms\n\n");
        sb.append("【请求】\n").append(rec.method).append(' ').append(rec.url).append("\n\n");
        if (!rec.reqHeaders.isEmpty()) {
            sb.append(rec.reqHeaders).append("\n\n");
        }
        if (!rec.reqBody.isEmpty()) {
            sb.append("请求体：\n").append(rec.reqBody).append("\n\n");
        }
        sb.append("【响应】 ").append(rec.code).append("\n\n");
        if (!rec.respHeaders.isEmpty()) {
            sb.append(rec.respHeaders).append("\n\n");
        }
        if (!rec.respBody.isEmpty()) {
            sb.append("响应体：\n").append(rec.respBody);
        }
        this.detailText.setText(sb.toString());
        this.list.setVisibility(8);
        this.detail.setVisibility(0);
        this.detail.scrollTo(0, 0);
    }

    private class Adapter extends BaseAdapter {
        private Adapter() {
        }

        @Override // android.widget.Adapter
        public int getCount() {
            return NetWindow.this.rows.size();
        }

        @Override // android.widget.Adapter
        public Object getItem(int i) {
            return NetWindow.this.rows.get(i);
        }

        @Override // android.widget.Adapter
        public long getItemId(int i) {
            return i;
        }

        @Override // android.widget.Adapter
        public View getView(int i, View view, ViewGroup viewGroup) {
            LinearLayout linearLayout;
            if (view instanceof LinearLayout) {
                linearLayout = (LinearLayout) view;
            } else {
                linearLayout = new LinearLayout(NetWindow.this.ctx);
                linearLayout.setOrientation(1);
                linearLayout.setPadding(NetWindow.this.m95dp(8), NetWindow.this.m95dp(7), NetWindow.this.m95dp(8), NetWindow.this.m95dp(7));
                TextView textView = new TextView(NetWindow.this.ctx);
                textView.setTextSize(2, 12.0f);
                textView.setTextColor(C0979Ui.text());
                textView.setTypeface(Typeface.MONOSPACE);
                linearLayout.addView(textView);
                TextView textView2 = new TextView(NetWindow.this.ctx);
                textView2.setTextSize(2, 10.0f);
                textView2.setTextColor(C0979Ui.dim());
                linearLayout.addView(textView2);
                linearLayout.setTag(new Object[]{textView, textView2});
            }
            if (i < 0 || i >= NetWindow.this.rows.size()) {
                return linearLayout;
            }
            Object[] objArr = (Object[]) linearLayout.getTag();
            NetHook.Rec rec = (NetHook.Rec) NetWindow.this.rows.get(i);
            TextView textView3 = (TextView) objArr[0];
            TextView textView4 = (TextView) objArr[1];
            String str = rec.url == null ? "?" : rec.url;
            if (str.length() > 68) {
                str = str.substring(0, 68) + "…";
            }
            textView3.setText(rec.method + " " + rec.code + "  " + str);
            int length = rec.respBody != null ? rec.respBody.length() : 0;
            textView4.setText(rec.f270ms + " ms · 响应 " + (length >= 65536 ? "≥65536" : String.valueOf(length)) + " 字");
            linearLayout.setBackgroundColor(i % 2 == 0 ? C0979Ui.panel() : C0979Ui.panelAlt());
            return linearLayout;
        }
    }
}
