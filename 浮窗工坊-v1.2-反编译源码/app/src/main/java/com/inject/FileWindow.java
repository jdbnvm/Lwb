package com.inject;

import android.content.ClipData;
import android.content.ClipboardManager;
import android.content.Context;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.RectF;
import android.graphics.Typeface;
import android.graphics.drawable.GradientDrawable;
import android.os.Build;
import android.os.Handler;
import android.os.Looper;
import android.text.TextUtils;
import android.util.Log;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewGroup;
import android.view.WindowManager;
import android.widget.AdapterView;
import android.widget.BaseAdapter;
import android.widget.LinearLayout;
import android.widget.ListAdapter;
import android.widget.ListView;
import android.widget.ScrollView;
import android.widget.TextView;
import com.inject.FileScanner;
import com.reandroid.apkeditor.Options;
import com.reandroid.archive.PathTree;
import java.io.File;
import java.text.SimpleDateFormat;
import java.util.ArrayList;
import java.util.Date;
import java.util.Iterator;
import java.util.List;
import java.util.Locale;
import kotlin.text.Typography;

/* loaded from: assets/payload.dex */
final class FileWindow {
    private static final int K_APK = 2;
    private static final int K_AUDIO = 8;
    private static final int K_DB = 10;
    private static final int K_DEX = 6;
    private static final int K_FILE = 1;
    private static final int K_FOLDER = 0;
    private static final int K_IMG = 3;
    private static final int K_SO = 5;
    private static final int K_TXT = 4;
    private static final int K_VIDEO = 9;
    private static final int K_XML = 11;
    private static final int K_ZIP = 7;
    private static final String TAG = "BOInject";
    private Adapter adapter;
    private final Context ctx;
    private FileScanner.Item current;
    private File currentDir;
    private ScrollView detail;
    private TextView detailText;
    private ListView list;
    private LinearLayout listParent;

    /* renamed from: lp */
    private WindowManager.LayoutParams f258lp;
    private int mode;
    private LinearLayout root;
    private boolean shown;
    private TextView status;

    /* renamed from: wm */
    private final WindowManager f260wm;

    /* renamed from: ui */
    private final Handler f259ui = new Handler(Looper.getMainLooper());
    private final List<FileScanner.Item> rows = new ArrayList();
    private final ArrayList<TextView> modeChips = new ArrayList<>();

    FileWindow(Context context) {
        this.ctx = context;
        this.f260wm = (WindowManager) context.getSystemService("window");
    }

    boolean isShown() {
        return this.shown;
    }

    void show() {
        if (!this.shown && OverlayHost.canDraw(this.ctx)) {
            if (this.root == null) {
                build();
            }
            this.f258lp = newParams();
            this.f260wm.addView(this.root, this.f258lp);
            this.shown = true;
            Anim.m92in(this.root);
            refresh();
        }
    }

    void hide() {
        if (this.shown) {
            try {
                this.f260wm.removeView(this.root);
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
        C0892Bg.apply(this.ctx, this.root, m93dp(16), round(C0979Ui.bgAlpha(), m93dp(16), 1, C0979Ui.stroke()));
        this.root.setPadding(m93dp(10), m93dp(8), m93dp(10), m93dp(8));
        LinearLayout linearLayout2 = new LinearLayout(this.ctx);
        linearLayout2.setOrientation(0);
        linearLayout2.setGravity(16);
        TextView textView = new TextView(this.ctx);
        textView.setText("文件");
        textView.setTextColor(C0979Ui.text());
        textView.setTextSize(2, 15.0f);
        textView.setTypeface(Typeface.DEFAULT_BOLD);
        linearLayout2.addView(textView, new LinearLayout.LayoutParams(0, -2, 1.0f));
        TextView chip = chip("全部导出");
        chip.setOnClickListener(new View.OnClickListener() { // from class: com.inject.FileWindow.1
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                FileWindow.this.exportAll();
            }
        });
        linearLayout2.addView(chip);
        TextView chip2 = chip("上级目录");
        chip2.setOnClickListener(new View.OnClickListener() { // from class: com.inject.FileWindow.2
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                FileWindow.this.goUp();
            }
        });
        linearLayout2.addView(chip2);
        TextView chip3 = chip("×");
        chip3.setOnClickListener(new View.OnClickListener() { // from class: com.inject.FileWindow.3
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                OverlayHost.closeFiles();
            }
        });
        linearLayout2.addView(chip3);
        linearLayout.addView(linearLayout2);
        linearLayout2.setOnTouchListener(new View.OnTouchListener() { // from class: com.inject.FileWindow.4

            /* renamed from: lx */
            private float f261lx;

            /* renamed from: ly */
            private float f262ly;

            @Override // android.view.View.OnTouchListener
            public boolean onTouch(View view, MotionEvent motionEvent) {
                switch (motionEvent.getActionMasked()) {
                    case 0:
                        this.f261lx = motionEvent.getRawX();
                        this.f262ly = motionEvent.getRawY();
                        break;
                    case 2:
                        int rawX = (int) (motionEvent.getRawX() - this.f261lx);
                        int rawY = (int) (motionEvent.getRawY() - this.f262ly);
                        this.f261lx = motionEvent.getRawX();
                        this.f262ly = motionEvent.getRawY();
                        if (rawX != 0 || rawY != 0) {
                            FileWindow.this.f258lp.x += rawX;
                            FileWindow.this.f258lp.y += rawY;
                            try {
                                FileWindow.this.f260wm.updateViewLayout(FileWindow.this.root, FileWindow.this.f258lp);
                                break;
                            } catch (Throwable th) {
                                break;
                            }
                        }
                }
                return true;
            }
        });
        LinearLayout linearLayout3 = new LinearLayout(this.ctx);
        linearLayout3.setOrientation(0);
        String[] strArr = {"打开的文件", "内存映射", "应用目录"};
        for (final int i = 0; i < 3; i++) {
            TextView chip4 = chip(strArr[i]);
            chip4.setOnClickListener(new View.OnClickListener() { // from class: com.inject.FileWindow.5
                @Override // android.view.View.OnClickListener
                public void onClick(View view) {
                    FileWindow.this.mode = i;
                    FileWindow.this.currentDir = null;
                    FileWindow.this.refresh();
                }
            });
            this.modeChips.add(chip4);
            linearLayout3.addView(chip4);
        }
        WrapRow wrapRow = new WrapRow(this.ctx, m93dp(6));
        while (linearLayout3.getChildCount() > 0) {
            View childAt = linearLayout3.getChildAt(0);
            linearLayout3.removeViewAt(0);
            wrapRow.addView(childAt);
        }
        linearLayout.addView(wrapRow);
        this.status = new TextView(this.ctx);
        this.status.setTextColor(C0979Ui.accentText());
        this.status.setTextSize(2, 11.0f);
        this.status.setPadding(m93dp(2), m93dp(2), 0, m93dp(4));
        linearLayout.addView(this.status);
        this.list = new ListView(this.ctx);
        this.list.setDivider(null);
        if (!C0892Bg.available(this.ctx)) {
            this.list.setBackgroundColor(C0979Ui.panel());
        }
        this.adapter = new Adapter();
        this.list.setAdapter((ListAdapter) this.adapter);
        this.list.setOnItemClickListener(new AdapterView.OnItemClickListener() { // from class: com.inject.FileWindow.6
            @Override // android.widget.AdapterView.OnItemClickListener
            public void onItemClick(AdapterView<?> adapterView, View view, int i2, long j) {
                if (i2 >= 0 && i2 < FileWindow.this.rows.size()) {
                    FileWindow.this.open((FileScanner.Item) FileWindow.this.rows.get(i2));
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
        this.detailText.setPadding(m93dp(6), m93dp(6), m93dp(6), m93dp(6));
        this.detail.addView(this.detailText);
        this.listParent.addView(this.detail, new LinearLayout.LayoutParams(-1, 0, 1.0f));
        LinearLayout linearLayout4 = new LinearLayout(this.ctx);
        linearLayout4.setOrientation(0);
        TextView chip5 = chip("返回列表");
        chip5.setOnClickListener(new View.OnClickListener() { // from class: com.inject.FileWindow.7
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                FileWindow.this.detail.setVisibility(8);
                FileWindow.this.list.setVisibility(0);
            }
        });
        linearLayout4.addView(chip5);
        TextView chip6 = chip("导出到下载");
        chip6.setOnClickListener(new View.OnClickListener() { // from class: com.inject.FileWindow.8
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                FileWindow.this.exportCurrent();
            }
        });
        linearLayout4.addView(chip6);
        TextView chip7 = chip("复制路径");
        chip7.setOnClickListener(new View.OnClickListener() { // from class: com.inject.FileWindow.9
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                FileWindow.this.copyPath();
            }
        });
        linearLayout4.addView(chip7);
        linearLayout.addView(linearLayout4);
    }

    private TextView chip(String str) {
        FitTextView fitTextView = new FitTextView(this.ctx);
        fitTextView.setText(str);
        fitTextView.setTextColor(C0979Ui.text());
        fitTextView.setTextSize(2, 12.0f);
        fitTextView.setGravity(17);
        fitTextView.setPadding(m93dp(10), m93dp(6), m93dp(10), m93dp(6));
        fitTextView.setBackground(round(C0979Ui.chip(), m93dp(16), 0, 0));
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-2, -2);
        layoutParams.rightMargin = m93dp(6);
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
    public int m93dp(int i) {
        return (int) ((i * this.ctx.getResources().getDisplayMetrics().density) + 0.5f);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void refresh() {
        int i = 0;
        while (i < this.modeChips.size()) {
            TextView textView = this.modeChips.get(i);
            boolean z = i == this.mode;
            textView.setBackground(round(z ? 859538166 : C0979Ui.chip(), m93dp(16), 1, z ? -12877066 : 0));
            textView.setTextColor(z ? C0979Ui.text() : C0979Ui.dim());
            i++;
        }
        this.rows.clear();
        try {
            if (this.mode == 0) {
                this.rows.addAll(FileScanner.openFiles());
                this.status.setText("打开的文件 " + this.rows.size() + " 个（fd）");
            } else if (this.mode == 1) {
                this.rows.addAll(FileScanner.mappedFiles());
                this.status.setText("映射进内存的文件 " + this.rows.size() + " 个");
            } else if (this.currentDir == null) {
                this.rows.addAll(FileScanner.appDirs(this.ctx));
                this.status.setText("应用目录 " + this.rows.size() + " 个（点目录进入）");
            } else {
                this.rows.addAll(FileScanner.listDir(this.currentDir));
                this.status.setText(this.currentDir.getAbsolutePath());
            }
        } catch (Throwable th) {
            this.status.setText("读取失败: " + th);
        }
        if (this.adapter != null) {
            this.adapter.notifyDataSetChanged();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void goUp() {
        if (this.mode != 2) {
            this.status.setText("只有「应用目录」可以用上级目录");
            return;
        }
        if (this.currentDir == null) {
            return;
        }
        File parentFile = this.currentDir.getParentFile();
        String absolutePath = this.ctx.getDataDir() == null ? "" : this.ctx.getDataDir().getAbsolutePath();
        if (parentFile == null || !this.currentDir.getAbsolutePath().startsWith(absolutePath) || !parentFile.getAbsolutePath().startsWith(absolutePath)) {
            this.currentDir = null;
        } else {
            this.currentDir = parentFile;
        }
        refresh();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void open(FileScanner.Item item) {
        String str = "目录";
        if (this.mode == 2 && item.note != null && item.note.equals("目录")) {
            File file = new File(item.path);
            if (file.isDirectory()) {
                this.currentDir = file;
                refresh();
                return;
            }
        }
        File file2 = new File(item.path);
        StringBuilder sb = new StringBuilder();
        sb.append(item.path).append("\n\n");
        try {
            StringBuilder append = sb.append("大小: ").append(FileScanner.human(FileScanner.sizeOf(file2))).append("    ");
            if (!file2.isDirectory()) {
                str = "文件";
            }
            append.append(str).append("\n\n");
        } catch (Throwable th) {
        }
        String preview = FileScanner.preview(file2);
        if (preview != null) {
            sb.append("—— 内容预览（最多 8KB）——\n").append(preview);
        } else {
            sb.append("(无法读取内容，可能不存在或没有权限)");
        }
        this.current = item;
        this.detailText.setText(sb.toString());
        this.list.setVisibility(8);
        this.detail.setVisibility(0);
        this.detail.scrollTo(0, 0);
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    /* JADX WARN: Code restructure failed: missing block: B:116:0x019c, code lost:
    
        if (r13.equals("apk") != false) goto L142;
     */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public static int kindOf(String str, boolean z) {
        char c = 0;
        if (z) {
            return 0;
        }
        String str2 = "";
        String lowerCase = str == null ? "" : str.toLowerCase(Locale.US);
        int lastIndexOf = lowerCase.lastIndexOf(46);
        if (lastIndexOf > 0) {
            str2 = lowerCase.substring(lastIndexOf + 1);
        }
        switch (str2.hashCode()) {
            case -1973182041:
                if (str2.equals("sqlite3")) {
                    c = Typography.dollar;
                    break;
                }
                c = 65535;
                break;
            case -926053069:
                if (str2.equals("properties")) {
                    c = ')';
                    break;
                }
                c = 65535;
                break;
            case -894935028:
                if (str2.equals("sqlite")) {
                    c = '#';
                    break;
                }
                c = 65535;
                break;
            case 1827:
                if (str2.equals("7z")) {
                    c = 19;
                    break;
                }
                c = 65535;
                break;
            case 3198:
                if (str2.equals("db")) {
                    c = Typography.quote;
                    break;
                }
                c = 65535;
                break;
            case 3315:
                if (str2.equals("gz")) {
                    c = 20;
                    break;
                }
                c = 65535;
                break;
            case 3479:
                if (str2.equals("md")) {
                    c = '\n';
                    break;
                }
                c = 65535;
                break;
            case 3676:
                if (str2.equals("so")) {
                    c = '\r';
                    break;
                }
                c = 65535;
                break;
            case 3842:
                if (str2.equals("xz")) {
                    c = 22;
                    break;
                }
                c = 65535;
                break;
            case 52316:
                if (str2.equals("3gp")) {
                    c = ' ';
                    break;
                }
                c = 65535;
                break;
            case 96323:
                if (str2.equals("aac")) {
                    c = 27;
                    break;
                }
                c = 65535;
                break;
            case 96796:
                break;
            case 96980:
                if (str2.equals("avi")) {
                    c = 31;
                    break;
                }
                c = 65535;
                break;
            case 97669:
                if (str2.equals("bmp")) {
                    c = 7;
                    break;
                }
                c = 65535;
                break;
            case 98822:
                if (str2.equals("csv")) {
                    c = '\f';
                    break;
                }
                c = 65535;
                break;
            case 99351:
                if (str2.equals("dex")) {
                    c = 14;
                    break;
                }
                c = 65535;
                break;
            case 102340:
                if (str2.equals("gif")) {
                    c = 6;
                    break;
                }
                c = 65535;
                break;
            case 104987:
                if (str2.equals("jar")) {
                    c = 18;
                    break;
                }
                c = 65535;
                break;
            case 105441:
                if (str2.equals("jpg")) {
                    c = 3;
                    break;
                }
                c = 65535;
                break;
            case 106458:
                if (str2.equals("m4a")) {
                    c = 26;
                    break;
                }
                c = 65535;
                break;
            case 107332:
                if (str2.equals("log")) {
                    c = 11;
                    break;
                }
                c = 65535;
                break;
            case 108184:
                if (str2.equals("mkv")) {
                    c = 30;
                    break;
                }
                c = 65535;
                break;
            case 108272:
                if (str2.equals("mp3")) {
                    c = 23;
                    break;
                }
                c = 65535;
                break;
            case 108273:
                if (str2.equals("mp4")) {
                    c = 29;
                    break;
                }
                c = 65535;
                break;
            case 109794:
                if (str2.equals("oat")) {
                    c = 15;
                    break;
                }
                c = 65535;
                break;
            case 109967:
                if (str2.equals("ogg")) {
                    c = 25;
                    break;
                }
                c = 65535;
                break;
            case 111145:
                if (str2.equals("png")) {
                    c = 2;
                    break;
                }
                c = 65535;
                break;
            case 114597:
                if (str2.equals("tar")) {
                    c = 21;
                    break;
                }
                c = 65535;
                break;
            case 115312:
                if (str2.equals("txt")) {
                    c = '\t';
                    break;
                }
                c = 65535;
                break;
            case 117484:
                if (str2.equals("wav")) {
                    c = 24;
                    break;
                }
                c = 65535;
                break;
            case 118807:
                if (str2.equals(Options.TYPE_XML)) {
                    c = '%';
                    break;
                }
                c = 65535;
                break;
            case 120609:
                if (str2.equals("zip")) {
                    c = 17;
                    break;
                }
                c = 65535;
                break;
            case 3000791:
                if (str2.equals("apks")) {
                    c = 1;
                    break;
                }
                c = 65535;
                break;
            case 3059492:
                if (str2.equals("conf")) {
                    c = '(';
                    break;
                }
                c = 65535;
                break;
            case 3145576:
                if (str2.equals("flac")) {
                    c = 28;
                    break;
                }
                c = 65535;
                break;
            case 3198679:
                if (str2.equals("heic")) {
                    c = '\b';
                    break;
                }
                c = 65535;
                break;
            case 3268712:
                if (str2.equals("jpeg")) {
                    c = 4;
                    break;
                }
                c = 65535;
                break;
            case 3271912:
                if (str2.equals(Options.TYPE_JSON)) {
                    c = Typography.amp;
                    break;
                }
                c = 65535;
                break;
            case 3614689:
                if (str2.equals("vdex")) {
                    c = 16;
                    break;
                }
                c = 65535;
                break;
            case 3645337:
                if (str2.equals("webm")) {
                    c = '!';
                    break;
                }
                c = 65535;
                break;
            case 3645340:
                if (str2.equals("webp")) {
                    c = 5;
                    break;
                }
                c = 65535;
                break;
            case 106756366:
                if (str2.equals("plist")) {
                    c = '\'';
                    break;
                }
                c = 65535;
                break;
            default:
                c = 65535;
                break;
        }
        switch (c) {
            case 0:
            case 1:
                return 2;
            case 2:
            case 3:
            case 4:
            case 5:
            case 6:
            case 7:
            case '\b':
                return 3;
            case '\t':
            case '\n':
            case 11:
            case '\f':
                return 4;
            case '\r':
                return 5;
            case 14:
            case 15:
            case 16:
                return 6;
            case 17:
            case 18:
            case 19:
            case 20:
            case 21:
            case 22:
                return 7;
            case 23:
            case 24:
            case 25:
            case 26:
            case 27:
            case 28:
                return 8;
            case 29:
            case 30:
            case 31:
            case ' ':
            case '!':
                return 9;
            case '\"':
            case '#':
            case '$':
                return 10;
            case '%':
            case '&':
            case '\'':
            case '(':
            case ')':
                return 11;
            default:
                return 1;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public int colorOf(int i) {
        switch (i) {
            case 0:
                return -12632250;
            case 1:
            default:
                return -11840157;
            case 2:
                return -14576037;
            case 3:
                return -2074806;
            case 4:
                return -12877066;
            case 5:
                return -8626945;
            case 6:
                return -10789930;
            case 7:
                return -2513855;
            case 8:
                return -15419226;
            case 9:
                return -1292135;
            case 10:
                return -15817239;
            case 11:
                return -10193781;
        }
    }

    private class RowIcon extends View {
        int kind;

        RowIcon(Context context) {
            super(context);
            this.kind = 1;
        }

        @Override // android.view.View
        protected void onDraw(Canvas canvas) {
            Canvas canvas2 = canvas;
            int width = getWidth();
            int height = getHeight();
            float m93dp = FileWindow.this.m93dp(12);
            Paint paint = new Paint(1);
            paint.setColor(FileWindow.this.colorOf(this.kind));
            float f = width;
            float f2 = height;
            canvas2.drawRoundRect(new RectF(0.0f, 0.0f, f, f2), m93dp, m93dp, paint);
            Paint paint2 = new Paint(1);
            paint2.setColor(-1);
            float f3 = f / 2.0f;
            float f4 = f2 / 2.0f;
            float f5 = f / 44.0f;
            switch (this.kind) {
                case 0:
                    float f6 = 24.0f * f5;
                    float f7 = 16.0f * f5;
                    float f8 = f3 - (f6 / 2.0f);
                    float f9 = f5 * 2.0f;
                    float f10 = (f4 - (f7 / 2.0f)) + f9;
                    canvas2.drawRoundRect(new RectF(f8, f10 - (4.0f * f5), f8 + (11.0f * f5), (1.0f * f5) + f10), f9, f9, paint2);
                    float f11 = f5 * 3.0f;
                    canvas2.drawRoundRect(new RectF(f8, f10, f6 + f8, f7 + f10), f11, f11, paint2);
                    break;
                case 1:
                default:
                    float f12 = 15.0f * f5;
                    float f13 = 20.0f * f5;
                    float f14 = f3 - (f12 / 2.0f);
                    float f15 = f4 - (f13 / 2.0f);
                    float f16 = f12 + f14;
                    RectF rectF = new RectF(f14, f15, f16, f13 + f15);
                    float f17 = f5 * 2.5f;
                    canvas2.drawRoundRect(rectF, f17, f17, paint2);
                    Paint paint3 = new Paint(1);
                    paint3.setColor(FileWindow.this.colorOf(this.kind));
                    Path path = new Path();
                    float f18 = f5 * 6.0f;
                    float f19 = f16 - f18;
                    path.moveTo(f19, f15);
                    float f20 = f15 + f18;
                    path.lineTo(f16, f20);
                    path.lineTo(f19, f20);
                    path.close();
                    canvas2.drawPath(path, paint3);
                    break;
                case 2:
                    float f21 = 10.0f * f5;
                    float f22 = f5 * 2.5f;
                    canvas2.drawRoundRect(new RectF(f3 - f21, f4 - (8.0f * f5), f21 + f3, f4 + (9.0f * f5)), f22, f22, paint2);
                    Paint paint4 = new Paint(1);
                    paint4.setColor(FileWindow.this.colorOf(this.kind));
                    for (int i = -1; i <= 1; i++) {
                        canvas2.drawCircle((i * 5 * f5) + f3, f4 - (f5 * 2.0f), 1.8f * f5, paint4);
                    }
                    break;
                case 3:
                    float f23 = 11.0f * f5;
                    float f24 = 9.0f * f5;
                    float f25 = f5 * 2.5f;
                    canvas2.drawRoundRect(new RectF(f3 - f23, f4 - f24, f3 + f23, f4 + f24), f25, f25, paint2);
                    Paint paint5 = new Paint(1);
                    paint5.setColor(FileWindow.this.colorOf(this.kind));
                    canvas2.drawCircle(f3 - (5.0f * f5), f4 - (4.0f * f5), 2.6f * f5, paint5);
                    Path path2 = new Path();
                    float f26 = 8.0f * f5;
                    float f27 = (7.0f * f5) + f4;
                    path2.moveTo(f3 + f26, f27);
                    path2.lineTo(f3, f4 - (f5 * 1.0f));
                    path2.lineTo(f3 - f26, f27);
                    path2.close();
                    canvas2.drawPath(path2, paint5);
                    break;
                case 4:
                    float f28 = 8.0f * f5;
                    float f29 = 10.0f * f5;
                    float f30 = f5 * 2.0f;
                    canvas2.drawRoundRect(new RectF(f3 - f28, f4 - f29, f3 + f28, f29 + f4), f30, f30, paint2);
                    Paint paint6 = new Paint(1);
                    paint6.setColor(FileWindow.this.colorOf(this.kind));
                    for (int i2 = 0; i2 < 3; i2++) {
                        float f31 = f5 * 5.0f;
                        float f32 = i2 * 4 * f5;
                        canvas2.drawRect(f3 - f31, (f4 - f31) + f32, f31 + f3, f32 + (f4 - (f5 * 3.0f)), paint6);
                    }
                    break;
                case 5:
                case 6:
                    float f33 = 7.0f * f5;
                    float f34 = f3 - f33;
                    float f35 = f4 - f33;
                    float f36 = f3 + f33;
                    float f37 = f33 + f4;
                    float f38 = f5 * 2.0f;
                    canvas2.drawRoundRect(new RectF(f34, f35, f36, f37), f38, f38, paint2);
                    int i3 = -1;
                    while (i3 <= 1) {
                        float f39 = i3 * 4 * f5;
                        float f40 = f3 + f39;
                        float f41 = f5 * 1.0f;
                        float f42 = f40 - f41;
                        float f43 = f5 * 11.0f;
                        float f44 = f40 + f41;
                        canvas2.drawRect(f42, f4 - f43, f44, f35, paint2);
                        float f45 = f35;
                        canvas2 = canvas;
                        canvas2.drawRect(f42, f37, f44, f4 + f43, paint2);
                        float f46 = f4 + f39;
                        float f47 = f46 - f41;
                        float f48 = f46 + f41;
                        canvas2.drawRect(f3 - f43, f47, f34, f48, paint2);
                        canvas2.drawRect(f36, f47, f3 + f43, f48, paint2);
                        i3++;
                        f35 = f45;
                    }
                    break;
                case 7:
                    float f49 = 9.0f * f5;
                    float f50 = 10.0f * f5;
                    float f51 = f5 * 2.5f;
                    canvas2.drawRoundRect(new RectF(f3 - f49, f4 - f50, f3 + f49, f50 + f4), f51, f51, paint2);
                    Paint paint7 = new Paint(1);
                    paint7.setColor(FileWindow.this.colorOf(this.kind));
                    for (int i4 = 0; i4 < 4; i4++) {
                        float f52 = 1.2f * f5;
                        float f53 = i4 * 4 * f5;
                        canvas2.drawRect(f3 - f52, (f4 - (f5 * 8.0f)) + f53, f52 + f3, f53 + (f4 - (f5 * 5.0f)), paint7);
                    }
                    break;
                case 8:
                    float f54 = 1.0f * f5;
                    float f55 = 8.0f * f5;
                    canvas2.drawOval(new RectF(f3 - (7.0f * f5), f4 + f54, f3 + f54, f4 + f55), paint2);
                    float f56 = f4 - f55;
                    float f57 = (1.5f * f5) + f3;
                    float f58 = 5.0f * f5;
                    canvas2.drawRect(f3 - f54, f56, f57, f4 + f58, paint2);
                    Path path3 = new Path();
                    path3.moveTo(f57, f56);
                    path3.lineTo(f3 + (f5 * 9.0f), f4 - f58);
                    path3.lineTo(f57, f4 - f54);
                    path3.close();
                    canvas2.drawPath(path3, paint2);
                    break;
                case 9:
                    float f59 = 11.0f * f5;
                    float f60 = 8.0f * f5;
                    float f61 = f5 * 2.5f;
                    canvas2.drawRoundRect(new RectF(f3 - f59, f4 - f60, f3 + f59, f4 + f60), f61, f61, paint2);
                    Paint paint8 = new Paint(1);
                    paint8.setColor(FileWindow.this.colorOf(this.kind));
                    Path path4 = new Path();
                    float f62 = f3 - (3.0f * f5);
                    float f63 = f5 * 5.0f;
                    path4.moveTo(f62, f4 - f63);
                    path4.lineTo(f3 + f63, f4);
                    path4.lineTo(f62, f4 + f63);
                    path4.close();
                    canvas2.drawPath(path4, paint8);
                    break;
                case 10:
                    float f64 = 9.0f * f5;
                    float f65 = f3 - f64;
                    float f66 = 11.0f * f5;
                    float f67 = f3 + f64;
                    float f68 = 5.0f * f5;
                    canvas2.drawOval(new RectF(f65, f4 - f66, f67, f4 - f68), paint2);
                    float f69 = 8.0f * f5;
                    canvas2.drawRect(f65, f4 - f69, f67, f4 + f69, paint2);
                    canvas2.drawOval(new RectF(f65, f4 + f68, f67, f4 + f66), paint2);
                    Paint paint9 = new Paint(1);
                    paint9.setColor(FileWindow.this.colorOf(this.kind));
                    canvas2.drawOval(new RectF(f3 - f68, (7.0f * f5) + f4, f3 + f68, f4 + (f5 * 9.5f)), paint9);
                    break;
                case 11:
                    float f70 = 8.0f * f5;
                    float f71 = 10.0f * f5;
                    float f72 = 2.0f * f5;
                    canvas2.drawRoundRect(new RectF(f3 - f70, f4 - f71, f3 + f70, f71 + f4), f72, f72, paint2);
                    Paint paint10 = new Paint(1);
                    paint10.setColor(FileWindow.this.colorOf(this.kind));
                    paint10.setStrokeWidth(1.6f * f5);
                    paint10.setStyle(Paint.Style.STROKE);
                    Path path5 = new Path();
                    float f73 = 4.0f * f5;
                    float f74 = f3 - f73;
                    float f75 = f4 - f73;
                    path5.moveTo(f74, f75);
                    float f76 = f5 * 7.0f;
                    path5.lineTo(f3 - f76, f4);
                    float f77 = f4 + f73;
                    path5.lineTo(f74, f77);
                    Path path6 = new Path();
                    float f78 = f73 + f3;
                    path6.moveTo(f78, f75);
                    path6.lineTo(f3 + f76, f4);
                    path6.lineTo(f78, f77);
                    canvas2.drawPath(path5, paint10);
                    canvas2.drawPath(path6, paint10);
                    break;
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public String timeOf(String str) {
        try {
            long lastModified = new File(str).lastModified();
            if (lastModified <= 0) {
                return "";
            }
            return new SimpleDateFormat("yy-MM-dd HH:mm", Locale.US).format(new Date(lastModified));
        } catch (Throwable th) {
            return "";
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void exportAll() {
        if (this.rows.isEmpty()) {
            this.status.setText("列表是空的");
            return;
        }
        this.status.setText("批量导出中…");
        final ArrayList arrayList = new ArrayList(this.rows);
        new Thread(new Runnable() { // from class: com.inject.FileWindow.10
            @Override // java.lang.Runnable
            public void run() {
                Iterator it = arrayList.iterator();
                int i = 0;
                long j = 0;
                int i2 = 0;
                int i3 = 0;
                while (it.hasNext()) {
                    FileScanner.Item item = (FileScanner.Item) it.next();
                    if (i >= 30) {
                        break;
                    }
                    File file = new File(item.path);
                    if (file.isFile()) {
                        if (item.size > 33554432 || j > 157286400) {
                            i3++;
                        } else {
                            i++;
                            if (FileSaver.save(FileWindow.this.ctx, item.path, file.getName()) != null) {
                                i2++;
                                j += item.size;
                            } else {
                                i3++;
                            }
                            final String str = "批量导出 " + i2 + " 个（跳过 " + i3 + "）…";
                            FileWindow.this.f259ui.post(new Runnable() { // from class: com.inject.FileWindow.10.1
                                @Override // java.lang.Runnable
                                public void run() {
                                    FileWindow.this.status.setText(str);
                                }
                            });
                        }
                    }
                }
                final String str2 = "批量导出完成：成功 " + i2 + " 个，跳过 " + i3 + " 个";
                FileWindow.this.f259ui.post(new Runnable() { // from class: com.inject.FileWindow.10.2
                    @Override // java.lang.Runnable
                    public void run() {
                        FileWindow.this.status.setText(str2);
                    }
                });
            }
        }).start();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void exportCurrent() {
        final FileScanner.Item item = this.current;
        if (item == null) {
            this.status.setText("先选一个文件");
            return;
        }
        final File file = new File(item.path);
        if (!file.isFile()) {
            this.status.setText("只能导出文件，不能导出目录");
        } else {
            this.status.setText("导出中… " + file.getName());
            new Thread(new Runnable() { // from class: com.inject.FileWindow.11
                @Override // java.lang.Runnable
                public void run() {
                    final String save = FileSaver.save(FileWindow.this.ctx, item.path, file.getName());
                    FileWindow.this.f259ui.post(new Runnable() { // from class: com.inject.FileWindow.11.1
                        @Override // java.lang.Runnable
                        public void run() {
                            String str;
                            TextView textView = FileWindow.this.status;
                            if (save != null) {
                                str = "已导出到 " + save;
                            } else {
                                str = "导出失败（没权限读取或文件已不存在）";
                            }
                            textView.setText(str);
                        }
                    });
                }
            }).start();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void copyPath() {
        if (this.current == null) {
            this.status.setText("先选一个文件");
            return;
        }
        try {
            ClipboardManager clipboardManager = (ClipboardManager) this.ctx.getSystemService("clipboard");
            if (clipboardManager != null) {
                clipboardManager.setPrimaryClip(ClipData.newPlainText(PathTree.NAME_path, this.current.path));
                this.status.setText("路径已复制");
            }
        } catch (Throwable th) {
            this.status.setText("复制失败: " + th);
        }
    }

    private class Adapter extends BaseAdapter {
        private Adapter() {
        }

        @Override // android.widget.Adapter
        public int getCount() {
            return FileWindow.this.rows.size();
        }

        @Override // android.widget.Adapter
        public Object getItem(int i) {
            return FileWindow.this.rows.get(i);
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
                linearLayout = new LinearLayout(FileWindow.this.ctx);
                linearLayout.setOrientation(0);
                linearLayout.setGravity(16);
                linearLayout.setPadding(FileWindow.this.m93dp(6), FileWindow.this.m93dp(9), FileWindow.this.m93dp(6), FileWindow.this.m93dp(9));
                RowIcon rowIcon = FileWindow.this.new RowIcon(FileWindow.this.ctx);
                linearLayout.addView(rowIcon, new LinearLayout.LayoutParams(FileWindow.this.m93dp(44), FileWindow.this.m93dp(44)));
                LinearLayout linearLayout2 = new LinearLayout(FileWindow.this.ctx);
                linearLayout2.setOrientation(1);
                linearLayout2.setPadding(FileWindow.this.m93dp(14), 0, 0, 0);
                TextView textView = new TextView(FileWindow.this.ctx);
                textView.setTextSize(2, 16.0f);
                textView.setTextColor(C0979Ui.text());
                textView.setSingleLine(true);
                textView.setEllipsize(TextUtils.TruncateAt.MIDDLE);
                linearLayout2.addView(textView);
                TextView textView2 = new TextView(FileWindow.this.ctx);
                textView2.setTextSize(2, 12.0f);
                textView2.setTextColor(C0979Ui.dim());
                textView2.setSingleLine(true);
                linearLayout2.addView(textView2);
                linearLayout.addView(linearLayout2, new LinearLayout.LayoutParams(0, -2, 1.0f));
                linearLayout.setTag(new Object[]{textView, textView2, rowIcon});
            }
            if (i < 0 || i >= FileWindow.this.rows.size()) {
                return linearLayout;
            }
            Object[] objArr = (Object[]) linearLayout.getTag();
            FileScanner.Item item = (FileScanner.Item) FileWindow.this.rows.get(i);
            TextView textView3 = (TextView) objArr[0];
            TextView textView4 = (TextView) objArr[1];
            RowIcon rowIcon2 = (RowIcon) objArr[2];
            String name = new File(item.path).getName();
            boolean z = item.note != null && item.note.equals("目录");
            if (name == null || name.isEmpty()) {
                name = item.path;
            }
            rowIcon2.kind = FileWindow.kindOf(name, z);
            rowIcon2.invalidate();
            textView3.setText(name);
            String timeOf = FileWindow.this.timeOf(item.path);
            StringBuilder sb = new StringBuilder();
            if (!timeOf.isEmpty()) {
                sb.append(timeOf);
            }
            if (item.note != null && !item.note.equals("目录") && !item.note.equals("文件")) {
                if (sb.length() > 0) {
                    sb.append("  ·  ");
                }
                sb.append(item.note);
            } else {
                if (sb.length() > 0) {
                    sb.append("  ·  ");
                }
                sb.append(FileScanner.human(item.size));
            }
            textView4.setText(sb.length() == 0 ? item.path : sb.toString());
            linearLayout.setBackgroundColor(C0979Ui.panel());
            return linearLayout;
        }
    }
}
