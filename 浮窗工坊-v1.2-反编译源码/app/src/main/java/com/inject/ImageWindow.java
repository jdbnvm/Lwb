package com.inject;

import android.content.Context;
import android.graphics.Bitmap;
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
import android.widget.AbsListView;
import android.widget.AdapterView;
import android.widget.BaseAdapter;
import android.widget.FrameLayout;
import android.widget.GridView;
import android.widget.HorizontalScrollView;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.ListAdapter;
import android.widget.ScrollView;
import android.widget.TextView;
import com.inject.ImageScanner;
import java.io.ByteArrayOutputStream;
import java.util.ArrayList;
import java.util.HashSet;

/* loaded from: assets/payload.dex */
final class ImageWindow {
    private static final String TAG = "BOInject";
    private ShotAdapter adapter;
    private final Context ctx;
    private GridView grid;
    private LinearLayout listBox;
    private LinearLayout listParent;

    /* renamed from: lp */
    private WindowManager.LayoutParams f265lp;
    private FrameLayout previewBox;
    private ImageView previewImage;
    private ImageScanner.Shot previewShot;
    private LinearLayout root;
    private volatile boolean scanning;
    private boolean shown;
    private TextView status;

    /* renamed from: wm */
    private final WindowManager f267wm;

    /* renamed from: ui */
    private final Handler f266ui = new Handler(Looper.getMainLooper());
    private final ArrayList<ImageScanner.Shot> shots = new ArrayList<>();
    private final HashSet<Long> keys = new HashSet<>();

    ImageWindow(Context context) {
        this.ctx = context;
        this.f267wm = (WindowManager) context.getSystemService("window");
    }

    boolean isShown() {
        return this.shown;
    }

    void show() {
        if (!this.shown && OverlayHost.canDraw(this.ctx)) {
            if (this.root == null) {
                build();
            }
            this.f265lp = newParams();
            this.f267wm.addView(this.root, this.f265lp);
            this.shown = true;
            Anim.m92in(this.root);
            if (!this.shots.isEmpty()) {
                refresh();
            } else {
                startScan();
            }
        }
    }

    void hide() {
        if (this.shown) {
            try {
                this.f267wm.removeView(this.root);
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
        C0892Bg.apply(this.ctx, this.root, m94dp(16), round(C0979Ui.bgAlpha(), m94dp(16), 1, C0979Ui.stroke()));
        this.root.setPadding(m94dp(10), m94dp(8), m94dp(10), m94dp(8));
        LinearLayout linearLayout2 = new LinearLayout(this.ctx);
        linearLayout2.setOrientation(0);
        linearLayout2.setGravity(16);
        TextView textView = new TextView(this.ctx);
        textView.setText("内存图片");
        textView.setTextColor(C0979Ui.text());
        textView.setTextSize(2, 15.0f);
        textView.setTypeface(Typeface.DEFAULT_BOLD);
        linearLayout2.addView(textView, new LinearLayout.LayoutParams(0, -2, 1.0f));
        TextView chip = chip("刷新");
        chip.setOnClickListener(new View.OnClickListener() { // from class: com.inject.ImageWindow.1
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                ImageWindow.this.startScan();
            }
        });
        linearLayout2.addView(chip);
        TextView chip2 = chip("全存");
        chip2.setOnClickListener(new View.OnClickListener() { // from class: com.inject.ImageWindow.2
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                ImageWindow.this.saveAll();
            }
        });
        linearLayout2.addView(chip2);
        TextView chip3 = chip("诊断");
        chip3.setOnClickListener(new View.OnClickListener() { // from class: com.inject.ImageWindow.3
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                ImageWindow.this.showDiag();
            }
        });
        linearLayout2.addView(chip3);
        TextView chip4 = chip("×");
        chip4.setOnClickListener(new View.OnClickListener() { // from class: com.inject.ImageWindow.4
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                OverlayHost.closeImage();
            }
        });
        linearLayout2.addView(chip4);
        HorizontalScrollView horizontalScrollView = new HorizontalScrollView(this.ctx);
        horizontalScrollView.setHorizontalScrollBarEnabled(false);
        horizontalScrollView.addView(linearLayout2);
        linearLayout.addView(horizontalScrollView);
        linearLayout2.setOnTouchListener(new View.OnTouchListener() { // from class: com.inject.ImageWindow.5

            /* renamed from: lx */
            private float f268lx;

            /* renamed from: ly */
            private float f269ly;

            @Override // android.view.View.OnTouchListener
            public boolean onTouch(View view, MotionEvent motionEvent) {
                switch (motionEvent.getActionMasked()) {
                    case 0:
                        this.f268lx = motionEvent.getRawX();
                        this.f269ly = motionEvent.getRawY();
                        break;
                    case 2:
                        int rawX = (int) (motionEvent.getRawX() - this.f268lx);
                        int rawY = (int) (motionEvent.getRawY() - this.f269ly);
                        this.f268lx = motionEvent.getRawX();
                        this.f269ly = motionEvent.getRawY();
                        if (rawX != 0 || rawY != 0) {
                            ImageWindow.this.f265lp.x += rawX;
                            ImageWindow.this.f265lp.y += rawY;
                            try {
                                ImageWindow.this.f267wm.updateViewLayout(ImageWindow.this.root, ImageWindow.this.f265lp);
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
        this.status.setText("准备扫描…");
        this.status.setTextColor(C0979Ui.dim());
        this.status.setTextSize(2, 11.0f);
        this.status.setPadding(m94dp(2), m94dp(2), 0, m94dp(4));
        linearLayout.addView(this.status);
        this.listBox = new LinearLayout(this.ctx);
        this.listBox.setOrientation(1);
        this.grid = new GridView(this.ctx);
        this.grid.setNumColumns(3);
        this.grid.setHorizontalSpacing(m94dp(6));
        this.grid.setVerticalSpacing(m94dp(6));
        this.grid.setStretchMode(2);
        if (!C0892Bg.available(this.ctx)) {
            this.grid.setBackgroundColor(C0979Ui.panel());
        }
        this.grid.setPadding(m94dp(4), m94dp(4), m94dp(4), m94dp(4));
        this.adapter = new ShotAdapter();
        this.grid.setAdapter((ListAdapter) this.adapter);
        this.grid.setOnItemClickListener(new AdapterView.OnItemClickListener() { // from class: com.inject.ImageWindow.6
            @Override // android.widget.AdapterView.OnItemClickListener
            public void onItemClick(AdapterView<?> adapterView, View view, int i, long j) {
                if (i >= 0 && i < ImageWindow.this.shots.size()) {
                    ImageWindow.this.showPreview((ImageScanner.Shot) ImageWindow.this.shots.get(i));
                }
            }
        });
        this.listBox.addView(this.grid, new LinearLayout.LayoutParams(-1, 0, 1.0f));
        this.listParent.addView(this.listBox, new LinearLayout.LayoutParams(-1, 0, 1.0f));
        this.previewBox = new FrameLayout(this.ctx);
        this.previewBox.setVisibility(8);
        this.previewImage = new ImageView(this.ctx);
        this.previewImage.setScaleType(ImageView.ScaleType.FIT_CENTER);
        this.previewBox.addView(this.previewImage, new FrameLayout.LayoutParams(-1, -1));
        LinearLayout linearLayout3 = new LinearLayout(this.ctx);
        linearLayout3.setOrientation(0);
        FrameLayout.LayoutParams layoutParams = new FrameLayout.LayoutParams(-2, -2);
        layoutParams.gravity = 8388691;
        layoutParams.setMargins(m94dp(8), 0, 0, m94dp(8));
        TextView chip5 = chip("返回列表");
        chip5.setOnClickListener(new View.OnClickListener() { // from class: com.inject.ImageWindow.7
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                ImageWindow.this.previewBox.setVisibility(8);
                ImageWindow.this.listBox.setVisibility(0);
            }
        });
        linearLayout3.addView(chip5);
        TextView chip6 = chip("保存这张");
        chip6.setOnClickListener(new View.OnClickListener() { // from class: com.inject.ImageWindow.8
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                ImageWindow.this.savePreview();
            }
        });
        linearLayout3.addView(chip6);
        this.previewBox.addView(linearLayout3, layoutParams);
        this.listParent.addView(this.previewBox, new LinearLayout.LayoutParams(-1, 0, 1.0f));
    }

    private TextView chip(String str) {
        FitTextView fitTextView = new FitTextView(this.ctx);
        fitTextView.setText(str);
        fitTextView.setTextColor(C0979Ui.text());
        fitTextView.setTextSize(2, 12.0f);
        fitTextView.setGravity(17);
        fitTextView.setPadding(m94dp(10), m94dp(6), m94dp(10), m94dp(6));
        fitTextView.setBackground(round(C0979Ui.chip(), m94dp(16), 0, 0));
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-2, -2);
        layoutParams.rightMargin = m94dp(6);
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
    public int m94dp(int i) {
        return (int) ((i * this.ctx.getResources().getDisplayMetrics().density) + 0.5f);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void showPreview(ImageScanner.Shot shot) {
        this.previewShot = shot;
        this.previewImage.setImageBitmap(shot.bmp);
        this.listBox.setVisibility(8);
        this.previewBox.setVisibility(0);
        this.status.setText(shot.f264w + "×" + shot.f263h + " @ 0x" + Long.toHexString(shot.addr).toUpperCase());
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void showDiag() {
        StringBuilder sb = new StringBuilder();
        sb.append("候选 ").append(ImageScanner.DEBUG.size()).append(" 条：\n");
        int min = Math.min(ImageScanner.DEBUG.size(), 80);
        for (int i = 0; i < min; i++) {
            sb.append(ImageScanner.DEBUG.get(i)).append('\n');
        }
        TextView textView = new TextView(this.ctx);
        textView.setText(sb.toString());
        textView.setTextColor(C0979Ui.text());
        textView.setTextSize(2, 11.0f);
        textView.setTypeface(Typeface.MONOSPACE);
        textView.setPadding(m94dp(6), m94dp(6), m94dp(6), m94dp(6));
        textView.setBackgroundColor(C0979Ui.panel());
        ScrollView scrollView = new ScrollView(this.ctx);
        scrollView.addView(textView);
        this.listBox.removeAllViews();
        this.listBox.addView(scrollView, new LinearLayout.LayoutParams(-1, 0, 1.0f));
        TextView chip = chip("返回列表");
        chip.setOnClickListener(new View.OnClickListener() { // from class: com.inject.ImageWindow.9
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                ImageWindow.this.listBox.removeAllViews();
                ImageWindow.this.listBox.addView(ImageWindow.this.grid, new LinearLayout.LayoutParams(-1, 0, 1.0f));
                ImageWindow.this.status.setText("共 " + ImageWindow.this.shots.size() + " 张");
            }
        });
        this.listBox.addView(chip);
        this.status.setText("诊断：候选 " + ImageScanner.DEBUG.size() + " 条");
    }

    private void refresh() {
        this.adapter.notifyDataSetChanged();
        this.status.setText("共 " + this.shots.size() + " 张（内存里的编码图片）");
    }

    /* JADX INFO: Access modifiers changed from: private */
    public byte[] readEncoded(ImageScanner.Shot shot) {
        if (shot.encLen <= 0) {
            try {
                ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream();
                shot.bmp.compress(Bitmap.CompressFormat.PNG, 100, byteArrayOutputStream);
                return byteArrayOutputStream.toByteArray();
            } catch (Throwable th) {
                return null;
            }
        }
        int i = shot.encLen;
        if (i > 16777216) {
            i = 16777216;
        }
        byte[] bArr = new byte[i];
        int nativeRead = Mem.nativeRead(shot.addr, bArr, 0, i);
        if (nativeRead <= 0) {
            return null;
        }
        if (nativeRead < i) {
            byte[] bArr2 = new byte[nativeRead];
            System.arraycopy(bArr, 0, bArr2, 0, nativeRead);
            return bArr2;
        }
        return bArr;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void savePreview() {
        final ImageScanner.Shot shot = this.previewShot;
        if (shot == null) {
            this.status.setText("先点一张图再保存");
        } else {
            this.status.setText("保存中…");
            new Thread(new Runnable() { // from class: com.inject.ImageWindow.10
                @Override // java.lang.Runnable
                public void run() {
                    byte[] readEncoded = ImageWindow.this.readEncoded(shot);
                    final String save = readEncoded == null ? null : ImageSaver.save(ImageWindow.this.ctx, readEncoded, "bo_" + System.currentTimeMillis() + shot.ext, shot.mime);
                    ImageWindow.this.f266ui.post(new Runnable() { // from class: com.inject.ImageWindow.10.1
                        @Override // java.lang.Runnable
                        public void run() {
                            ImageWindow.this.status.setText(save != null ? "已保存到 " + save : "保存失败（地址可能已失效，试试刷新后重扫）");
                        }
                    });
                }
            }).start();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void saveAll() {
        if (this.shots.isEmpty()) {
            this.status.setText("还没有图片");
        } else {
            this.status.setText("保存中…");
            new Thread(new Runnable() { // from class: com.inject.ImageWindow.11
                @Override // java.lang.Runnable
                public void run() {
                    int min = Math.min(ImageWindow.this.shots.size(), 60);
                    int i = 0;
                    for (int i2 = 0; i2 < min; i2++) {
                        ImageScanner.Shot shot = (ImageScanner.Shot) ImageWindow.this.shots.get(i2);
                        byte[] readEncoded = ImageWindow.this.readEncoded(shot);
                        if (readEncoded != null && ImageSaver.save(ImageWindow.this.ctx, readEncoded, "bo_" + System.currentTimeMillis() + "_" + i2 + shot.ext, shot.mime) != null) {
                            i++;
                        }
                    }
                    final String str = "已保存 " + i + "/" + min + " 张到 相册/BOInject";
                    ImageWindow.this.f266ui.post(new Runnable() { // from class: com.inject.ImageWindow.11.1
                        @Override // java.lang.Runnable
                        public void run() {
                            ImageWindow.this.status.setText(str);
                        }
                    });
                }
            }).start();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void startScan() {
        if (this.scanning) {
            return;
        }
        if (!Mem.available()) {
            this.status.setText("native 库不可用（仅 arm64 支持）");
            return;
        }
        this.scanning = true;
        this.shots.clear();
        this.keys.clear();
        int i = 0;
        try {
            for (ImageScanner.Shot shot : ImageScanner.fromViews(OverlayHost.currentActivity())) {
                long keyOf = ImageScanner.keyOf(shot.bmp, shot.f264w, shot.f263h);
                if (!this.keys.contains(Long.valueOf(keyOf))) {
                    this.keys.add(Long.valueOf(keyOf));
                    this.shots.add(shot);
                    i++;
                }
            }
        } catch (Throwable th) {
            Log.i(TAG, "views: " + th);
        }
        this.adapter.notifyDataSetChanged();
        this.status.setText("界面 " + i + " 张，扫描内存中…");
        new Thread(new RunnableC091012()).start();
    }

    /* renamed from: com.inject.ImageWindow$12 */
    class RunnableC091012 implements Runnable {
        RunnableC091012() {
        }

        @Override // java.lang.Runnable
        public void run() {
            final ImageScanner.Result result;
            try {
                result = ImageScanner.scan(new ImageScanner.Progress() { // from class: com.inject.ImageWindow.12.1
                    @Override // com.inject.ImageScanner.Progress
                    public void onProgress(final String str) {
                        ImageWindow.this.f266ui.post(new Runnable() { // from class: com.inject.ImageWindow.12.1.1
                            @Override // java.lang.Runnable
                            public void run() {
                                ImageWindow.this.status.setText(str);
                            }
                        });
                    }
                });
            } catch (Throwable th) {
                Log.e(ImageWindow.TAG, "scan failed", th);
                result = null;
            }
            ImageWindow.this.f266ui.post(new Runnable() { // from class: com.inject.ImageWindow.12.2
                @Override // java.lang.Runnable
                public void run() {
                    int i = 0;
                    ImageWindow.this.scanning = false;
                    if (result == null) {
                        ImageWindow.this.status.setText("扫描失败");
                        return;
                    }
                    for (ImageScanner.Shot shot : result.shots) {
                        long keyOf = ImageScanner.keyOf(shot.bmp, shot.f264w, shot.f263h);
                        if (!ImageWindow.this.keys.contains(Long.valueOf(keyOf))) {
                            ImageWindow.this.keys.add(Long.valueOf(keyOf));
                            ImageWindow.this.shots.add(shot);
                            i++;
                        }
                    }
                    ImageWindow.this.adapter.notifyDataSetChanged();
                    ImageWindow.this.status.setText("共 " + ImageWindow.this.shots.size() + " 张（界面 + 内存新增 " + i + "）｜候选 " + result.candidates + "｜扫描 " + (result.scanned >> 20) + " MB（点缩略图可放大）");
                }
            });
        }
    }

    private class ShotAdapter extends BaseAdapter {
        private ShotAdapter() {
        }

        @Override // android.widget.Adapter
        public int getCount() {
            return ImageWindow.this.shots.size();
        }

        @Override // android.widget.Adapter
        public Object getItem(int i) {
            return ImageWindow.this.shots.get(i);
        }

        @Override // android.widget.Adapter
        public long getItemId(int i) {
            return i;
        }

        @Override // android.widget.Adapter
        public View getView(int i, View view, ViewGroup viewGroup) {
            ImageView imageView;
            if (view instanceof ImageView) {
                imageView = (ImageView) view;
            } else {
                imageView = new ImageView(ImageWindow.this.ctx);
                imageView.setScaleType(ImageView.ScaleType.CENTER_CROP);
                imageView.setBackgroundColor(C0979Ui.chip());
                imageView.setLayoutParams(new AbsListView.LayoutParams(-1, ImageWindow.this.m94dp(96)));
            }
            if (i >= 0 && i < ImageWindow.this.shots.size()) {
                imageView.setImageBitmap(((ImageScanner.Shot) ImageWindow.this.shots.get(i)).bmp);
            }
            return imageView;
        }
    }
}
