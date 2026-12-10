package com.inject;

import android.app.ActivityManager;
import android.content.Context;
import android.graphics.Typeface;
import android.graphics.drawable.GradientDrawable;
import android.os.Build;
import android.os.Debug;
import android.os.Handler;
import android.os.Looper;
import android.os.Process;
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
import android.widget.TextView;
import com.beust.jcommander.Parameters;
import com.inject.MemTool;
import java.io.File;
import java.io.FileReader;
import java.io.FileWriter;
import java.nio.ByteBuffer;
import java.nio.ByteOrder;
import java.util.ArrayList;
import java.util.HashSet;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.Locale;
import java.util.Map;
import java.util.Set;
import org.antlr.runtime.debug.Profiler;
import org.json.JSONArray;
import org.json.JSONObject;

/* loaded from: assets/payload.dex */
final class ToolWindow {
    private static final int BAD = -38037;
    private static final int OK = -11870592;
    private static final String TAG = "BOInject";
    private RowAdapter adapter;
    private final Config cfg;
    private final Context ctx;
    private TextView favChip;
    private int freezeFails;
    private Runnable freezeTask;
    private int freezeWrites;
    private TextView frozenChip;
    private View keypad;
    private LinearLayout listParent;
    private ListView listView;
    private WindowManager.LayoutParams lp;
    private Runnable memTask;
    private TextView memView;
    private LinearLayout root;
    private volatile boolean scanning;
    private long[] selfHold;
    private boolean shown;
    private TextView statusView;
    private TextView valueView;
    private int viewMode;
    private final WindowManager wm;
    private final Handler ui = new Handler(Looper.getMainLooper());
    private int type = ToolState.type;
    private int op = ToolState.op;
    private long[] results = ToolState.results;
    private String inputText = ToolState.valueText;
    private final Set<Long> selected = new HashSet();
    private final ArrayList<Fav> favs = new ArrayList<>();
    private final Map<Long, Froze> frozen = new LinkedHashMap();
    private final ArrayList<String> rows = new ArrayList<>();
    private final ArrayList<TextView> typeViews = new ArrayList<>();
    private final ArrayList<TextView> opViews = new ArrayList<>();

    static /* synthetic */ int access$2708(ToolWindow toolWindow) {
        int i = toolWindow.freezeWrites;
        toolWindow.freezeWrites = i + 1;
        return i;
    }

    static /* synthetic */ int access$2808(ToolWindow toolWindow) {
        int i = toolWindow.freezeFails;
        toolWindow.freezeFails = i + 1;
        return i;
    }

    ToolWindow(Context context) {
        this.ctx = context;
        this.cfg = Config.read(context);
        this.wm = (WindowManager) context.getSystemService("window");
    }

    boolean isShown() {
        return this.shown;
    }

    int accent() {
        return this.cfg.color;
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
            refreshAll();
            startMemLoop();
        }
    }

    void hide() {
        if (this.shown) {
            stopMemLoop();
            stopFreeze();
            try {
                this.wm.removeView(this.root);
            } catch (Throwable th) {
                Log.i(TAG, "remove: " + th);
            }
            this.shown = false;
        }
    }

    private WindowManager.LayoutParams newParams() {
        WindowManager.LayoutParams layoutParams = new WindowManager.LayoutParams(Ui.panelWidth(this.ctx), Ui.panelHeight(this.ctx), Build.VERSION.SDK_INT >= 26 ? 2038 : 2002, 40, -3);
        layoutParams.gravity = 8388659;
        layoutParams.x = Ui.panelX(this.ctx);
        layoutParams.y = Ui.panelY(this.ctx);
        return layoutParams;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void moveBy(int i, int i2) {
        this.lp.x += i;
        this.lp.y += i2;
        try {
            this.wm.updateViewLayout(this.root, this.lp);
        } catch (Throwable th) {
            Log.i(TAG, "move: " + th);
        }
    }

    private void build() {
        Layout2 layout2 = new Layout2(this.ctx, Ui.landscape(this.ctx));
        this.root = layout2.root;
        LinearLayout linearLayout = layout2.controls;
        this.listParent = layout2.listParent;
        Bg.apply(this.ctx, this.root, dp(16), round(Ui.bg(), dp(16), 1, Ui.stroke()));
        this.root.setPadding(dp(10), dp(8), dp(10), dp(8));
        linearLayout.addView(head());
        linearLayout.addView(chipRow());
        linearLayout.addView(opRow());
        linearLayout.addView(inputRow());
        this.keypad = makeKeypad();
        this.keypad.setVisibility(8);
        linearLayout.addView(this.keypad);
        linearLayout.addView(actionRow1());
        linearLayout.addView(actionRow2());
        this.memView = new TextView(this.ctx);
        this.memView.setText("内存读取中…");
        this.memView.setTextColor(Ui.accentText());
        this.memView.setTextSize(2, 11.0f);
        this.memView.setTypeface(Typeface.MONOSPACE);
        this.memView.setPadding(dp(2), dp(2), 0, dp(2));
        linearLayout.addView(this.memView);
        this.statusView = new TextView(this.ctx);
        this.statusView.setText("就绪");
        this.statusView.setTextColor(Ui.dim());
        this.statusView.setTextSize(2, 11.0f);
        this.statusView.setPadding(0, dp(4), 0, dp(4));
        linearLayout.addView(this.statusView);
        this.listView = new ListView(this.ctx);
        this.listView.setDivider(null);
        if (!Bg.available(this.ctx)) {
            this.listView.setBackgroundColor(Ui.panel());
        }
        this.adapter = new RowAdapter();
        this.listView.setAdapter((ListAdapter) this.adapter);
        this.listView.setOnItemClickListener(new AdapterView.OnItemClickListener() { // from class: com.inject.ToolWindow.1
            @Override // android.widget.AdapterView.OnItemClickListener
            public void onItemClick(AdapterView<?> adapterView, View view, int i, long j) {
                if (i >= 0 && i < ToolWindow.this.rows.size()) {
                    ToolWindow.this.toggleSelect(ToolWindow.this.addrAt(i));
                }
            }
        });
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-1, 0, 1.0f);
        layoutParams.topMargin = dp(4);
        this.listParent.addView(this.listView, layoutParams);
        loadFavs();
    }

    private View head() {
        LinearLayout linearLayout = new LinearLayout(this.ctx);
        linearLayout.setOrientation(1);
        linearLayout.setPadding(0, 0, 0, dp(4));
        LinearLayout linearLayout2 = new LinearLayout(this.ctx);
        linearLayout2.setOrientation(0);
        linearLayout2.setGravity(16);
        TextView textView = new TextView(this.ctx);
        textView.setText("● ");
        textView.setTextColor(this.cfg.color);
        textView.setTextSize(2, 10.0f);
        linearLayout2.addView(textView);
        FitTextView fitTextView = new FitTextView(this.ctx);
        fitTextView.setText("内存工具 · " + MemTool.typeName(this.type));
        fitTextView.setTextColor(Ui.text());
        fitTextView.setPreferSp(14.0f);
        fitTextView.setMinSp(9.0f);
        fitTextView.setSingleLine(true);
        fitTextView.setTypeface(Typeface.DEFAULT_BOLD);
        linearLayout2.addView(fitTextView, new LinearLayout.LayoutParams(0, -2, 1.0f));
        TextView textViewChip = chip("×", false);
        textViewChip.setOnClickListener(new View.OnClickListener() { // from class: com.inject.ToolWindow.2
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                OverlayHost.closeTool();
            }
        });
        linearLayout2.addView(textViewChip);
        linearLayout.addView(linearLayout2);
        WrapRow wrapRow = new WrapRow(this.ctx, dp(6));
        this.favChip = chip("收藏 0", false);
        this.favChip.setOnClickListener(new View.OnClickListener() { // from class: com.inject.ToolWindow.3
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                ToolWindow.this.viewMode = ToolWindow.this.viewMode == 1 ? 0 : 1;
                ToolWindow.this.selected.clear();
                ToolWindow.this.rebuildRows();
            }
        });
        wrapRow.addView(this.favChip);
        this.frozenChip = chip("冻结 0", false);
        this.frozenChip.setOnClickListener(new View.OnClickListener() { // from class: com.inject.ToolWindow.4
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                ToolWindow.this.viewMode = ToolWindow.this.viewMode == 2 ? 0 : 2;
                ToolWindow.this.selected.clear();
                ToolWindow.this.rebuildRows();
            }
        });
        wrapRow.addView(this.frozenChip);
        linearLayout.addView(wrapRow);
        linearLayout2.setOnTouchListener(new View.OnTouchListener() { // from class: com.inject.ToolWindow.5
            private float lastX;
            private float lastY;

            @Override // android.view.View.OnTouchListener
            public boolean onTouch(View view, MotionEvent motionEvent) {
                switch (motionEvent.getActionMasked()) {
                    case 0:
                        this.lastX = motionEvent.getRawX();
                        this.lastY = motionEvent.getRawY();
                        break;
                    case 2:
                        int rawX = (int) (motionEvent.getRawX() - this.lastX);
                        int rawY = (int) (motionEvent.getRawY() - this.lastY);
                        this.lastX = motionEvent.getRawX();
                        this.lastY = motionEvent.getRawY();
                        if (rawX != 0 || rawY != 0) {
                            ToolWindow.this.moveBy(rawX, rawY);
                            break;
                        }
                }
                return true;
            }
        });
        return linearLayout;
    }

    private View chipRow() {
        HorizontalScrollView horizontalScrollView = new HorizontalScrollView(this.ctx);
        horizontalScrollView.setHorizontalScrollBarEnabled(false);
        LinearLayout linearLayout = new LinearLayout(this.ctx);
        linearLayout.setOrientation(0);
        for (final int i = 0; i < 5; i++) {
            TextView textViewChip = chip(MemTool.typeName(i), false);
            textViewChip.setOnClickListener(new View.OnClickListener() { // from class: com.inject.ToolWindow.6
                @Override // android.view.View.OnClickListener
                public void onClick(View view) {
                    ToolWindow.this.type = i;
                    ToolState.type = i;
                    ToolWindow.this.selected.clear();
                    ToolWindow.this.refreshAll();
                }
            });
            this.typeViews.add(textViewChip);
            linearLayout.addView(textViewChip);
        }
        horizontalScrollView.addView(linearLayout);
        return horizontalScrollView;
    }

    private View opRow() {
        HorizontalScrollView horizontalScrollView = new HorizontalScrollView(this.ctx);
        horizontalScrollView.setHorizontalScrollBarEnabled(false);
        LinearLayout linearLayout = new LinearLayout(this.ctx);
        linearLayout.setOrientation(0);
        for (final int i = 0; i < 8; i++) {
            TextView textViewChip = chip(MemTool.opName(i), false);
            textViewChip.setOnClickListener(new View.OnClickListener() { // from class: com.inject.ToolWindow.7
                @Override // android.view.View.OnClickListener
                public void onClick(View view) {
                    ToolWindow.this.op = i;
                    ToolState.op = i;
                    ToolWindow.this.refreshAll();
                }
            });
            this.opViews.add(textViewChip);
            linearLayout.addView(textViewChip);
        }
        horizontalScrollView.addView(linearLayout);
        return horizontalScrollView;
    }

    private View inputRow() {
        LinearLayout linearLayout = new LinearLayout(this.ctx);
        linearLayout.setOrientation(0);
        linearLayout.setGravity(16);
        linearLayout.setPadding(0, dp(6), 0, dp(2));
        this.valueView = new TextView(this.ctx);
        this.valueView.setText(this.inputText.isEmpty() ? "点这里输入数值" : this.inputText);
        this.valueView.setTextColor(this.inputText.isEmpty() ? 1720690367 : Ui.text());
        this.valueView.setTextSize(2, 15.0f);
        this.valueView.setTypeface(Typeface.MONOSPACE);
        this.valueView.setBackground(round(Ui.panel(), dp(8), 1, Ui.stroke()));
        this.valueView.setPadding(dp(10), dp(8), dp(10), dp(8));
        this.valueView.setOnClickListener(new View.OnClickListener() { // from class: com.inject.ToolWindow.8
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                ToolWindow.this.toggleKeypad();
            }
        });
        linearLayout.addView(this.valueView, new LinearLayout.LayoutParams(0, -2, 1.0f));
        TextView textViewChip = chip("键盘", false);
        textViewChip.setOnClickListener(new View.OnClickListener() { // from class: com.inject.ToolWindow.9
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                ToolWindow.this.toggleKeypad();
            }
        });
        linearLayout.addView(textViewChip);
        return linearLayout;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void toggleKeypad() {
        if (this.keypad == null) {
            return;
        }
        this.keypad.setVisibility(this.keypad.getVisibility() == 0 ? 8 : 0);
    }

    private View makeKeypad() {
        WrapRow wrapRow = new WrapRow(this.ctx, dp(4));
        wrapRow.setPadding(0, dp(4), 0, dp(4));
        String[] strArr = {"1", "2", Profiler.Version, "4", "5", "6", "7", "8", "9", "0", ".", Parameters.DEFAULT_OPTION_PREFIXES, "~", "DEL", "C"};
        for (int i = 0; i < 15; i++) {
            final String str = strArr[i];
            FitTextView fitTextView = new FitTextView(this.ctx);
            fitTextView.setPreferSp(13.0f);
            fitTextView.setMinSp(8.0f);
            fitTextView.setSingleLine(true);
            fitTextView.setText(str);
            fitTextView.setTextColor(Ui.text());
            fitTextView.setGravity(17);
            fitTextView.setBackground(round(Ui.chip(), dp(8), 0, 0));
            fitTextView.setLayoutParams(new LinearLayout.LayoutParams(dp(52), dp(34)));
            fitTextView.setOnClickListener(new View.OnClickListener() { // from class: com.inject.ToolWindow.10
                @Override // android.view.View.OnClickListener
                public void onClick(View view) {
                    ToolWindow.this.onKey(str);
                }
            });
            wrapRow.addView(fitTextView);
        }
        return wrapRow;
    }

    private TextView keypadKey(String str) {
        TextView textView = new TextView(this.ctx);
        textView.setText(str);
        textView.setTextColor(Ui.text());
        textView.setTextSize(2, 14.0f);
        textView.setGravity(17);
        textView.setBackground(round(Ui.chip(), dp(8), 0, 0));
        return textView;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void onKey(String str) {
        if ("DEL".equals(str)) {
            if (this.inputText.length() > 0) {
                this.inputText = this.inputText.substring(0, this.inputText.length() - 1);
            }
        } else if ("C".equals(str)) {
            this.inputText = "";
        } else if (this.inputText.length() > 16) {
            return;
        } else {
            this.inputText += str;
        }
        ToolState.valueText = this.inputText;
        this.valueView.setText(this.inputText.isEmpty() ? "点这里输入数值" : this.inputText);
        this.valueView.setTextColor(this.inputText.isEmpty() ? 1720690367 : Ui.text());
    }

    private View actionRow1() {
        HorizontalScrollView horizontalScrollView = new HorizontalScrollView(this.ctx);
        horizontalScrollView.setHorizontalScrollBarEnabled(false);
        LinearLayout linearLayout = new LinearLayout(this.ctx);
        linearLayout.setOrientation(0);
        TextView textViewChip = chip("搜索", false);
        textViewChip.setBackground(round(accent(), dp(18), 0, 0));
        textViewChip.setTextColor(-1);
        textViewChip.setOnClickListener(new View.OnClickListener() { // from class: com.inject.ToolWindow.11
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                ToolWindow.this.startSearch(false);
            }
        });
        linearLayout.addView(textViewChip);
        TextView textViewChip2 = chip("再次搜索", false);
        textViewChip2.setOnClickListener(new View.OnClickListener() { // from class: com.inject.ToolWindow.12
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                ToolWindow.this.startSearch(true);
            }
        });
        linearLayout.addView(textViewChip2);
        TextView textViewChip3 = chip("清空", false);
        textViewChip3.setOnClickListener(new View.OnClickListener() { // from class: com.inject.ToolWindow.13
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                ToolWindow.this.results = new long[0];
                ToolState.results = ToolWindow.this.results;
                ToolWindow.this.selected.clear();
                ToolWindow.this.refreshAll();
            }
        });
        linearLayout.addView(textViewChip3);
        TextView textViewChip4 = chip("自检", false);
        textViewChip4.setOnClickListener(new View.OnClickListener() { // from class: com.inject.ToolWindow.14
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                ToolWindow.this.runSelfTest();
            }
        });
        linearLayout.addView(textViewChip4);
        TextView textViewChip5 = chip("图片", false);
        textViewChip5.setOnClickListener(new View.OnClickListener() { // from class: com.inject.ToolWindow.15
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                OverlayHost.openImage();
            }
        });
        linearLayout.addView(textViewChip5);
        horizontalScrollView.addView(linearLayout);
        return horizontalScrollView;
    }

    private View actionRow2() {
        HorizontalScrollView horizontalScrollView = new HorizontalScrollView(this.ctx);
        horizontalScrollView.setHorizontalScrollBarEnabled(false);
        LinearLayout linearLayout = new LinearLayout(this.ctx);
        linearLayout.setOrientation(0);
        TextView textViewChip = chip("全选", false);
        textViewChip.setOnClickListener(new View.OnClickListener() { // from class: com.inject.ToolWindow.16
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                ToolWindow.this.selected.clear();
                for (int i = 0; i < ToolWindow.this.rows.size(); i++) {
                    long jAddrAt = ToolWindow.this.addrAt(i);
                    if (jAddrAt != 0) {
                        ToolWindow.this.selected.add(Long.valueOf(jAddrAt));
                    }
                }
                ToolWindow.this.notifyData();
            }
        });
        linearLayout.addView(textViewChip);
        TextView textViewChip2 = chip("全不选", false);
        textViewChip2.setOnClickListener(new View.OnClickListener() { // from class: com.inject.ToolWindow.17
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                ToolWindow.this.selected.clear();
                ToolWindow.this.notifyData();
            }
        });
        linearLayout.addView(textViewChip2);
        TextView textViewChip3 = chip("写入选中", false);
        textViewChip3.setOnClickListener(new View.OnClickListener() { // from class: com.inject.ToolWindow.18
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                ToolWindow.this.writeSelected();
            }
        });
        linearLayout.addView(textViewChip3);
        TextView textViewChip4 = chip("冻结选中", false);
        textViewChip4.setOnClickListener(new View.OnClickListener() { // from class: com.inject.ToolWindow.19
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                ToolWindow.this.freezeSelected();
            }
        });
        linearLayout.addView(textViewChip4);
        TextView textViewChip5 = chip("收藏选中", false);
        textViewChip5.setOnClickListener(new View.OnClickListener() { // from class: com.inject.ToolWindow.20
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                ToolWindow.this.addFavSelected();
            }
        });
        linearLayout.addView(textViewChip5);
        TextView textViewChip6 = chip("取消收藏", false);
        textViewChip6.setOnClickListener(new View.OnClickListener() { // from class: com.inject.ToolWindow.21
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                ToolWindow.this.removeFavSelected();
            }
        });
        linearLayout.addView(textViewChip6);
        TextView textViewChip7 = chip("解冻", false);
        textViewChip7.setOnClickListener(new View.OnClickListener() { // from class: com.inject.ToolWindow.22
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                ToolWindow.this.unfreezeSelected();
            }
        });
        linearLayout.addView(textViewChip7);
        horizontalScrollView.addView(linearLayout);
        return horizontalScrollView;
    }

    private void startMemLoop() {
        if (this.memTask != null) {
            return;
        }
        this.memTask = new Runnable() { // from class: com.inject.ToolWindow.23
            @Override // java.lang.Runnable
            public void run() {
                if (!ToolWindow.this.shown) {
                    ToolWindow.this.memTask = null;
                } else {
                    ToolWindow.this.updateMemText();
                    ToolWindow.this.ui.postDelayed(this, 2000L);
                }
            }
        };
        this.ui.post(this.memTask);
    }

    private void stopMemLoop() {
        if (this.memTask != null) {
            this.ui.removeCallbacks(this.memTask);
            this.memTask = null;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void updateMemText() {
        Debug.MemoryInfo memoryInfo;
        long j;
        String str;
        Debug.MemoryInfo[] processMemoryInfo;
        if (this.memView == null) {
            return;
        }
        try {
            ActivityManager activityManager = (ActivityManager) this.ctx.getSystemService("activity");
            if (activityManager != null && (processMemoryInfo = activityManager.getProcessMemoryInfo(new int[]{Process.myPid()})) != null && processMemoryInfo.length > 0) {
                memoryInfo = processMemoryInfo[0];
            } else {
                memoryInfo = null;
            }
            Runtime runtime = Runtime.getRuntime();
            long jFreeMemory = (runtime.totalMemory() - runtime.freeMemory()) >> 20;
            long jMaxMemory = runtime.maxMemory() >> 20;
            if (activityManager == null) {
                j = 0;
            } else {
                ActivityManager.MemoryInfo memoryInfo2 = new ActivityManager.MemoryInfo();
                activityManager.getMemoryInfo(memoryInfo2);
                j = memoryInfo2.availMem >> 20;
            }
            if (memoryInfo != null) {
                str = String.format(Locale.US, "进程 %d MB｜Java %d/%d MB｜native %d MB｜系统可用 %d MB", Integer.valueOf(memoryInfo.getTotalPss() >> 10), Long.valueOf(jFreeMemory), Long.valueOf(jMaxMemory), Integer.valueOf(memoryInfo.nativePss >> 10), Long.valueOf(j));
            } else {
                str = String.format(Locale.US, "Java %d/%d MB｜系统可用 %d MB", Long.valueOf(jFreeMemory), Long.valueOf(jMaxMemory), Long.valueOf(j));
            }
            this.memView.setText(str);
        } catch (Throwable th) {
            this.memView.setText("内存读取失败: " + th);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void refreshAll() {
        int i = 0;
        while (true) {
            boolean z = true;
            if (i >= this.typeViews.size()) {
                break;
            }
            TextView textView = this.typeViews.get(i);
            if (i != this.type) {
                z = false;
            }
            styleChip(textView, z);
            i++;
        }
        int i2 = 0;
        while (i2 < this.opViews.size()) {
            styleChip(this.opViews.get(i2), i2 == this.op);
            i2++;
        }
        rebuildRows();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void rebuildRows() {
        this.rows.clear();
        if (this.viewMode == 2) {
            int i = 0;
            for (Map.Entry<Long, Froze> entry : this.frozen.entrySet()) {
                int i2 = i + 1;
                if (i >= 400) {
                    break;
                }
                long jLongValue = entry.getKey().longValue();
                Froze value = entry.getValue();
                this.rows.add(String.format(Locale.US, "0x%08X  %s 锁=%s 现=%s", Long.valueOf(jLongValue), MemTool.typeName(value.type), MemTool.formatValue(value.type, value.val), MemTool.readAsString(value.type, jLongValue)));
                i = i2;
            }
        } else {
            int size = this.viewMode == 1 ? this.favs.size() : Math.min(this.results.length, 1000);
            for (int i3 = 0; i3 < size; i3++) {
                long jAddrAt = addrAt(i3);
                this.rows.add(String.format(Locale.US, "0x%08X  %s", Long.valueOf(jAddrAt), MemTool.readAsString(typeOf(jAddrAt), jAddrAt)));
            }
        }
        if (this.adapter != null) {
            this.adapter.notifyDataSetChanged();
        }
        updateChips();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public long addrAt(int i) {
        if (this.viewMode == 1) {
            return this.favs.get(i).addr;
        }
        if (this.viewMode == 2) {
            int i2 = 0;
            for (Long l : this.frozen.keySet()) {
                int i3 = i2 + 1;
                if (i2 == i) {
                    return l.longValue();
                }
                i2 = i3;
            }
            return 0L;
        }
        return this.results[i];
    }

    private int typeOf(long j) {
        Froze froze = this.frozen.get(Long.valueOf(j));
        if (froze != null) {
            return froze.type;
        }
        Iterator<Fav> it = this.favs.iterator();
        while (it.hasNext()) {
            Fav next = it.next();
            if (next.addr == j) {
                return next.type;
            }
        }
        return this.type;
    }

    private static class Froze {
        final int type;
        final double val;

        Froze(int i, double d) {
            this.type = i;
            this.val = d;
        }
    }

    private void updateChips() {
        if (this.favChip != null) {
            this.favChip.setText((this.viewMode == 1 ? "✔ 收藏 " : "收藏 ") + this.favs.size());
            styleChip(this.favChip, this.viewMode == 1);
        }
        if (this.frozenChip != null) {
            this.frozenChip.setText((this.viewMode == 2 ? "✔ 冻结 " : "冻结 ") + this.frozen.size());
            styleChip(this.frozenChip, this.viewMode == 2);
        }
    }

    private static class Fav {
        final long addr;
        final int type;

        Fav(long j, int i) {
            this.addr = j;
            this.type = i;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void addFavSelected() {
        if (this.selected.isEmpty()) {
            toast("先勾选要收藏的地址");
            return;
        }
        Iterator<Long> it = this.selected.iterator();
        int i = 0;
        while (true) {
            boolean z = true;
            if (it.hasNext()) {
                Long next = it.next();
                if (next != null) {
                    Iterator<Fav> it2 = this.favs.iterator();
                    while (true) {
                        if (!it2.hasNext()) {
                            z = false;
                            break;
                        } else if (it2.next().addr == next.longValue()) {
                            break;
                        }
                    }
                    if (!z) {
                        this.favs.add(new Fav(next.longValue(), this.type));
                        i++;
                    }
                }
            } else {
                saveFavs();
                setStatus("已收藏 " + i + " 个（共 " + this.favs.size() + "）", true);
                rebuildRows();
                return;
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void removeFavSelected() {
        if (this.selected.isEmpty()) {
            toast("先勾选要取消的地址");
            return;
        }
        int i = 0;
        for (int size = this.favs.size() - 1; size >= 0; size--) {
            if (this.selected.contains(Long.valueOf(this.favs.get(size).addr))) {
                this.favs.remove(size);
                i++;
            }
        }
        saveFavs();
        setStatus("已取消收藏 " + i + " 个（共 " + this.favs.size() + "）", true);
        rebuildRows();
    }

    private File favFile() {
        return new File(this.ctx.getCacheDir(), "bo_fav.json");
    }

    private void loadFavs() {
        int i;
        try {
            File fileFavFile = favFile();
            if (fileFavFile.exists()) {
                StringBuilder sb = new StringBuilder();
                FileReader fileReader = new FileReader(fileFavFile);
                try {
                    char[] cArr = new char[4096];
                    while (true) {
                        int i2 = fileReader.read(cArr);
                        if (i2 <= 0) {
                            break;
                        } else {
                            sb.append(cArr, 0, i2);
                        }
                    }
                    fileReader.close();
                    JSONArray jSONArray = new JSONArray(sb.toString());
                    this.favs.clear();
                    for (i = 0; i < jSONArray.length(); i++) {
                        JSONObject jSONObject = jSONArray.getJSONObject(i);
                        this.favs.add(new Fav(jSONObject.getLong("a"), jSONObject.getInt("t")));
                    }
                } catch (Throwable th) {
                    fileReader.close();
                    throw th;
                }
            }
        } catch (Throwable th2) {
            Log.i(TAG, "load favs: " + th2);
        }
    }

    private void saveFavs() {
        try {
            JSONArray jSONArray = new JSONArray();
            Iterator<Fav> it = this.favs.iterator();
            while (it.hasNext()) {
                Fav next = it.next();
                JSONObject jSONObject = new JSONObject();
                jSONObject.put("a", String.valueOf(next.addr));
                jSONObject.put("t", next.type);
                jSONArray.put(jSONObject);
            }
            FileWriter fileWriter = new FileWriter(favFile());
            try {
                fileWriter.write(jSONArray.toString());
                fileWriter.close();
            } catch (Throwable th) {
                fileWriter.close();
                throw th;
            }
        } catch (Throwable th2) {
            Log.i(TAG, "save favs: " + th2);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void notifyData() {
        if (this.adapter != null) {
            this.adapter.notifyDataSetChanged();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void toggleSelect(long j) {
        if (this.selected.contains(Long.valueOf(j))) {
            this.selected.remove(Long.valueOf(j));
        } else {
            this.selected.add(Long.valueOf(j));
        }
        notifyData();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void writeSelected() {
        if (this.selected.isEmpty()) {
            toast("先在右边勾选要改的地址");
            return;
        }
        try {
            double value = MemTool.parseValue(this.type, this.inputText);
            int i = 0;
            for (Long l : this.selected) {
                if (l != null && MemTool.writeValue(typeOf(l.longValue()), l.longValue(), value)) {
                    i++;
                }
            }
            setStatus("写入 " + i + "/" + this.selected.size(), i > 0);
            rebuildRows();
        } catch (Throwable th) {
            toast("数值格式不对");
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void freezeSelected() {
        if (this.selected.isEmpty()) {
            toast("先在右边勾选要冻结的地址");
            return;
        }
        int i = 0;
        for (Long l : this.selected) {
            if (l != null) {
                int iTypeOf = typeOf(l.longValue());
                int iSizeOf = MemTool.sizeOf(iTypeOf);
                byte[] bArr = new byte[iSizeOf];
                if (Mem.nativeRead(l.longValue(), bArr, 0, iSizeOf) == iSizeOf) {
                    this.frozen.put(l, new Froze(iTypeOf, MemTool.decode(ByteBuffer.wrap(bArr).order(ByteOrder.LITTLE_ENDIAN), 0, iTypeOf)));
                    i++;
                }
            }
        }
        this.freezeWrites = 0;
        this.freezeFails = 0;
        startFreezeLoop();
        setStatus("已冻结 " + i + " 个（共 " + this.frozen.size() + "），每 80ms 回写一次", true);
        rebuildRows();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void unfreezeSelected() {
        if (this.selected.isEmpty()) {
            toast("先勾选要解冻的地址");
            return;
        }
        Iterator<Long> it = this.selected.iterator();
        while (it.hasNext()) {
            this.frozen.remove(it.next());
        }
        if (this.frozen.isEmpty()) {
            stopFreeze();
        }
        setStatus("已解冻选中，剩余冻结 " + this.frozen.size(), true);
        rebuildRows();
    }

    private void startFreezeLoop() {
        if (this.freezeTask != null) {
            return;
        }
        this.freezeTask = new Runnable() { // from class: com.inject.ToolWindow.24
            @Override // java.lang.Runnable
            public void run() {
                for (Map.Entry entry : ToolWindow.this.frozen.entrySet()) {
                    try {
                        if (MemTool.writeValue(((Froze) entry.getValue()).type, ((Long) entry.getKey()).longValue(), ((Froze) entry.getValue()).val)) {
                            ToolWindow.access$2708(ToolWindow.this);
                        } else {
                            ToolWindow.access$2808(ToolWindow.this);
                        }
                    } catch (Throwable th) {
                        ToolWindow.access$2808(ToolWindow.this);
                    }
                }
                if (ToolWindow.this.viewMode == 2 && (ToolWindow.this.freezeWrites + ToolWindow.this.freezeFails) % 20 < ToolWindow.this.frozen.size() + 1) {
                    ToolWindow.this.setStatus("冻结 " + ToolWindow.this.frozen.size() + " 项｜回写成功 " + ToolWindow.this.freezeWrites + " 次｜失败 " + ToolWindow.this.freezeFails + " 次", true);
                }
                ToolWindow.this.ui.postDelayed(this, 80L);
            }
        };
        this.ui.post(this.freezeTask);
    }

    private void stopFreeze() {
        if (this.freezeTask != null) {
            this.ui.removeCallbacks(this.freezeTask);
            this.freezeTask = null;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void startSearch(boolean z) {
        final double d;
        final double d2;
        double value;
        double value2;
        if (this.scanning) {
            return;
        }
        if (!Mem.available()) {
            toast("当前设备不支持内存搜索");
            return;
        }
        if (MemTool.needValue(this.op)) {
            try {
                String strTrim = (this.inputText == null ? "" : this.inputText).trim();
                if (this.op == 3) {
                    int iIndexOf = strTrim.indexOf(126);
                    if (iIndexOf <= 0 || iIndexOf >= strTrim.length() - 1) {
                        throw new NumberFormatException("range");
                    }
                    value = MemTool.parseValue(this.type, strTrim.substring(0, iIndexOf));
                    value2 = MemTool.parseValue(this.type, strTrim.substring(iIndexOf + 1));
                } else {
                    value = MemTool.parseValue(this.type, strTrim);
                    value2 = value;
                }
                d = value2;
                d2 = value;
            } catch (Throwable th) {
                toast(this.op == 3 ? "区间请用 小~大 的形式" : "数值格式不对");
                return;
            }
        } else {
            d = 0.0d;
            d2 = 0.0d;
        }
        final boolean z2 = z || MemTool.isCompare(this.op);
        if (z2 && this.results.length == 0) {
            toast("还没有结果，先做一次精确搜索");
            return;
        }
        this.scanning = true;
        setStatus(z2 ? "筛选中…" : "搜索中…", true);
        final int i = this.type;
        final int i2 = this.op;
        final long[] jArr = this.results;
        final double[] dArr = ToolState.vals;
        final int length = jArr.length;
        new Thread(new Runnable() { // from class: com.inject.ToolWindow.25
            @Override // java.lang.Runnable
            public void run() {
                double[] dArr2;
                final int[] iArr;
                final long[] jArrSearch;
                try {
                    MemTool.Progress progress = new MemTool.Progress() { // from class: com.inject.ToolWindow.25.1
                        @Override // com.inject.MemTool.Progress
                        public void onProgress(String str) {
                            ToolWindow.this.setStatus(str, true);
                        }
                    };
                    int[] iArr2 = new int[2];
                    if (z2) {
                        double[] dArr3 = new double[Math.max(jArr.length, 1)];
                        jArrSearch = MemTool.refine(i, d2, d, i2, jArr, dArr, iArr2, dArr3);
                        iArr = iArr2;
                        dArr2 = dArr3;
                    } else {
                        dArr2 = new double[300000];
                        iArr = iArr2;
                        jArrSearch = MemTool.search(i, d2, d, i2, progress, null, 300000, iArr, dArr2);
                        ToolState.lastValue = d2;
                    }
                    final double[] dArr4 = new double[jArrSearch.length];
                    System.arraycopy(dArr2, 0, dArr4, 0, Math.min(jArrSearch.length, dArr2.length));
                    ToolWindow.this.ui.post(new Runnable() { // from class: com.inject.ToolWindow.25.2
                        @Override // java.lang.Runnable
                        public void run() {
                            ToolWindow.this.results = jArrSearch;
                            ToolState.results = jArrSearch;
                            ToolState.vals = dArr4;
                            ToolWindow.this.selected.clear();
                            ToolWindow.this.scanning = false;
                            ToolWindow.this.rebuildRows();
                            if (z2) {
                                ToolWindow.this.setStatus("筛选（" + MemTool.opName(i2) + "）：命中 " + jArrSearch.length + "（原 " + length + "｜可读 " + iArr[0] + "｜未变 " + iArr[1] + "）", jArrSearch.length > 0);
                            } else {
                                ToolWindow.this.setStatus("命中 " + jArrSearch.length + " 个（" + MemTool.opName(i2) + "）｜扫描 " + (iArr[1] >> 20) + " MB / " + iArr[0] + " 区间", jArrSearch.length > 0);
                            }
                        }
                    });
                } catch (Throwable th2) {
                    final String str = "搜索失败: " + th2;
                    ToolWindow.this.ui.post(new Runnable() { // from class: com.inject.ToolWindow.25.3
                        @Override // java.lang.Runnable
                        public void run() {
                            ToolWindow.this.scanning = false;
                            ToolWindow.this.setStatus(str, false);
                        }
                    });
                }
            }
        }).start();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void runSelfTest() {
        if (this.scanning) {
            return;
        }
        if (!Mem.available()) {
            toast("没有 native 库");
            return;
        }
        this.scanning = true;
        setStatus("自检中…", true);
        new Thread(new Runnable() { // from class: com.inject.ToolWindow.26
            @Override // java.lang.Runnable
            public void run() {
                try {
                    ToolWindow.this.selfHold = new long[]{89412070090520L};
                    final int[] iArr = new int[2];
                    final long[] jArrSearch = MemTool.search(2, 1.234E8d, 1.234E8d, 0, null, null, 10, iArr, null);
                    final boolean z = jArrSearch.length > 0;
                    ToolWindow.this.ui.post(new Runnable() { // from class: com.inject.ToolWindow.26.1
                        @Override // java.lang.Runnable
                        public void run() {
                            ToolWindow.this.scanning = false;
                            ToolWindow.this.setStatus((z ? "自检通过：找到 " : "自检失败：") + jArrSearch.length + " 个（扫描 " + (iArr[1] >> 20) + " MB / " + iArr[0] + " 区间）", z);
                        }
                    });
                } catch (Throwable th) {
                    final String str = "自检异常: " + th;
                    ToolWindow.this.ui.post(new Runnable() { // from class: com.inject.ToolWindow.26.2
                        @Override // java.lang.Runnable
                        public void run() {
                            ToolWindow.this.scanning = false;
                            ToolWindow.this.setStatus(str, false);
                        }
                    });
                }
            }
        }).start();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void setStatus(final String str, boolean z) {
        this.ui.post(new Runnable() { // from class: com.inject.ToolWindow.27
            @Override // java.lang.Runnable
            public void run() {
                if (ToolWindow.this.statusView == null) {
                    return;
                }
                ToolWindow.this.statusView.setText(str);
                ToolWindow.this.statusView.setTextColor(str.contains("失败") || str.contains("异常") || str.contains("不对") ? ToolWindow.BAD : str.contains("命中") || str.contains("通过") || str.contains("写入") || str.contains("冻结") ? ToolWindow.OK : Ui.dim());
            }
        });
    }

    private void toast(String str) {
        Log.i(TAG, "toast: " + str);
        setStatus(str, false);
    }

    private void styleChip(TextView textView, boolean z) {
        textView.setBackground(round(z ? 859538166 : Ui.panel(), dp(18), 1, z ? accent() : Ui.stroke()));
        textView.setTextColor(z ? Ui.text() : Ui.dim());
    }

    private TextView chip(String str, boolean z) {
        FitTextView fitTextView = new FitTextView(this.ctx);
        fitTextView.setText(str);
        fitTextView.setTextSize(2, 12.0f);
        fitTextView.setGravity(17);
        fitTextView.setPadding(dp(8), dp(5), dp(8), dp(6));
        styleChip(fitTextView, z);
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-2, -2);
        layoutParams.rightMargin = dp(6);
        fitTextView.setLayoutParams(layoutParams);
        return fitTextView;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public GradientDrawable round(int i, int i2, int i3, int i4) {
        GradientDrawable gradientDrawable = new GradientDrawable();
        gradientDrawable.setColor(i);
        gradientDrawable.setCornerRadius(i2);
        if (i3 > 0) {
            gradientDrawable.setStroke(i3, i4);
        }
        return gradientDrawable;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public int dp(int i) {
        return (int) ((i * this.ctx.getResources().getDisplayMetrics().density) + 0.5f);
    }

    private class RowAdapter extends BaseAdapter {
        private RowAdapter() {
        }

        @Override // android.widget.Adapter
        public int getCount() {
            return ToolWindow.this.rows.size();
        }

        @Override // android.widget.Adapter
        public Object getItem(int i) {
            return ToolWindow.this.rows.get(i);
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
                linearLayout = new LinearLayout(ToolWindow.this.ctx);
                linearLayout.setOrientation(0);
                linearLayout.setGravity(16);
                linearLayout.setPadding(ToolWindow.this.dp(8), ToolWindow.this.dp(8), ToolWindow.this.dp(8), ToolWindow.this.dp(8));
                TextView textView = new TextView(ToolWindow.this.ctx);
                textView.setTextSize(2, 12.0f);
                textView.setTypeface(Typeface.MONOSPACE);
                textView.setTextColor(Ui.text());
                linearLayout.addView(textView, new LinearLayout.LayoutParams(0, -2, 1.0f));
                TextView textView2 = new TextView(ToolWindow.this.ctx);
                textView2.setTextSize(2, 16.0f);
                textView2.setGravity(17);
                textView2.setPadding(ToolWindow.this.dp(6), ToolWindow.this.dp(2), ToolWindow.this.dp(6), ToolWindow.this.dp(2));
                textView2.setBackground(ToolWindow.this.round(Ui.chip(), ToolWindow.this.dp(6), 0, 0));
                linearLayout.addView(textView2, new LinearLayout.LayoutParams(-2, -2));
                linearLayout.setTag(new Object[]{textView, textView2});
            }
            if (i >= 0 && i < ToolWindow.this.rows.size()) {
                if (ToolWindow.this.viewMode == 0 && i >= ToolWindow.this.results.length) {
                    return linearLayout;
                }
                if (ToolWindow.this.viewMode == 1 && i >= ToolWindow.this.favs.size()) {
                    return linearLayout;
                }
                if (ToolWindow.this.viewMode == 2 && i >= ToolWindow.this.frozen.size()) {
                    return linearLayout;
                }
                Object[] objArr = (Object[]) linearLayout.getTag();
                TextView textView3 = (TextView) objArr[0];
                TextView textView4 = (TextView) objArr[1];
                long jAddrAt = ToolWindow.this.addrAt(i);
                boolean zContains = ToolWindow.this.selected.contains(Long.valueOf(jAddrAt));
                textView3.setText((ToolWindow.this.frozen.containsKey(Long.valueOf(jAddrAt)) ? "❄ " : "") + ((String) ToolWindow.this.rows.get(i)));
                textView4.setText(zContains ? "☑" : "☐");
                textView4.setTextColor(zContains ? ToolWindow.this.accent() : Ui.dim());
                linearLayout.setBackgroundColor(i % 2 == 0 ? Ui.panel() : Ui.panelAlt());
                return linearLayout;
            }
            return linearLayout;
        }
    }
}
