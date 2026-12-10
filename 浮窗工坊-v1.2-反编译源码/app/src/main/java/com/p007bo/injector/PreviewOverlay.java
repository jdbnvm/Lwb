package com.p007bo.injector;

import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.graphics.BitmapShader;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.ColorFilter;
import android.graphics.LinearGradient;
import android.graphics.Matrix;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.Rect;
import android.graphics.RectF;
import android.graphics.Shader;
import android.graphics.Typeface;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.GradientDrawable;
import android.util.Log;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewConfiguration;
import android.view.WindowManager;
import android.widget.FrameLayout;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.TextView;
import android.widget.Toast;

/* loaded from: classes2.dex */
public final class PreviewOverlay {
    private static final String TAG = "FloatCraft";
    private final int alphaPct;
    private final byte[] ballPng;
    private final byte[] bgPng;
    private final Context ctx;
    private boolean light;

    /* renamed from: lp */
    private WindowManager.LayoutParams f254lp;
    private LinearLayout menu;
    private boolean menuOpen;
    private FrameLayout root;
    private boolean shown;
    private final int sizeDp;

    /* renamed from: wm */
    private final WindowManager f255wm;

    public PreviewOverlay(Context context, byte[] bArr, byte[] bArr2, int i, int i2) {
        this.ctx = context;
        this.ballPng = bArr;
        this.bgPng = bArr2;
        this.sizeDp = i;
        this.alphaPct = i2;
        this.f255wm = (WindowManager) context.getSystemService("window");
    }

    public boolean isShown() {
        return this.shown;
    }

    public void show() {
        if (this.shown) {
            return;
        }
        build();
        WindowManager.LayoutParams params = params();
        this.f254lp = params;
        this.f255wm.addView(this.root, params);
        this.shown = true;
    }

    public void hide() {
        if (this.shown) {
            try {
                this.f255wm.removeView(this.root);
            } catch (Throwable th) {
                Log.i(TAG, "remove: " + th);
            }
            this.shown = false;
            this.menuOpen = false;
        }
    }

    public void setLight(boolean z) {
        this.light = z;
        if (this.menu != null) {
            styleMenu();
        }
    }

    private WindowManager.LayoutParams params() {
        WindowManager.LayoutParams layoutParams = new WindowManager.LayoutParams(-2, -2, 2038, 552, -3);
        layoutParams.gravity = 8388659;
        layoutParams.x = m91dp(16.0f);
        layoutParams.y = m91dp(200.0f);
        return layoutParams;
    }

    private void build() {
        FrameLayout frameLayout = new FrameLayout(this.ctx);
        this.root = frameLayout;
        frameLayout.setClipChildren(false);
        BallView ballView = new BallView(this.ctx);
        int m91dp = m91dp(this.sizeDp);
        this.root.addView(ballView, new FrameLayout.LayoutParams(m91dp, m91dp));
        LinearLayout buildMenu = buildMenu();
        this.menu = buildMenu;
        buildMenu.setVisibility(8);
        this.root.addView(this.menu, new FrameLayout.LayoutParams(m91dp(300.0f), -2));
    }

    private LinearLayout buildMenu() {
        LinearLayout linearLayout = new LinearLayout(this.ctx);
        linearLayout.setOrientation(1);
        linearLayout.setPadding(m91dp(14.0f), m91dp(12.0f), m91dp(14.0f), m91dp(12.0f));
        Bitmap decode = decode(this.bgPng);
        if (decode != null) {
            linearLayout.setBackground(new CropDrawable(decode, m91dp(18.0f)));
        } else {
            linearLayout.setBackground(round(this.light ? -168429574 : -233628629, m91dp(18.0f), 855638016));
        }
        String[] strArr = {"内存工具", "图片查看器", "文件", "网络监听"};
        String[] strArr2 = {"搜索 / 修改 / 冻结进程内存", "内存 + 界面上的图片", "打开的文件 / 内存映射 / 应用目录", "查看请求网址、请求体与响应"};
        String[] strArr3 = {"icon_mem.png", "icon_img.png", "icon_file.png", "icon_net.png"};
        int i = 0;
        for (int i2 = 4; i < i2; i2 = 4) {
            final String str = strArr[i];
            LinearLayout linearLayout2 = new LinearLayout(this.ctx);
            linearLayout2.setOrientation(0);
            linearLayout2.setGravity(16);
            linearLayout2.setPadding(m91dp(4.0f), m91dp(9.0f), m91dp(4.0f), m91dp(9.0f));
            linearLayout2.setOnClickListener(new View.OnClickListener() { // from class: com.bo.injector.PreviewOverlay.1
                @Override // android.view.View.OnClickListener
                public void onClick(View view) {
                    Toast.makeText(PreviewOverlay.this.ctx, "预览模式：" + str + "（注入后才可用）", 0).show();
                }
            });
            ImageView imageView = new ImageView(this.ctx);
            Bitmap asset = asset(strArr3[i]);
            if (asset != null) {
                imageView.setImageBitmap(asset);
                imageView.setScaleType(ImageView.ScaleType.FIT_CENTER);
            } else {
                imageView.setBackground(round(-12877066, m91dp(8.0f), 0));
            }
            linearLayout2.addView(imageView, new LinearLayout.LayoutParams(m91dp(34.0f), m91dp(34.0f)));
            LinearLayout linearLayout3 = new LinearLayout(this.ctx);
            linearLayout3.setOrientation(1);
            linearLayout3.setPadding(m91dp(12.0f), 0, 0, 0);
            TextView textView = new TextView(this.ctx);
            textView.setText(str);
            textView.setTextSize(2, 15.0f);
            textView.setTypeface(Typeface.DEFAULT_BOLD);
            textView.setTextColor(this.light ? -15327189 : -1510913);
            linearLayout3.addView(textView);
            TextView textView2 = new TextView(this.ctx);
            textView2.setText(strArr2[i]);
            textView2.setTextSize(2, 11.0f);
            textView2.setTextColor(this.light ? -10785925 : -7362881);
            linearLayout3.addView(textView2);
            linearLayout2.addView(linearLayout3, new LinearLayout.LayoutParams(0, -2, 1.0f));
            linearLayout.addView(linearLayout2);
            i++;
        }
        LinearLayout linearLayout4 = new LinearLayout(this.ctx);
        linearLayout4.setOrientation(0);
        linearLayout4.setPadding(0, m91dp(6.0f), 0, 0);
        TextView chip = chip(this.light ? "切回深色" : "切到亮色");
        chip.setOnClickListener(new View.OnClickListener() { // from class: com.bo.injector.PreviewOverlay.2
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                PreviewOverlay.this.light = !r2.light;
                PreviewOverlay.this.styleMenu();
            }
        });
        linearLayout4.addView(chip);
        TextView chip2 = chip("关闭预览");
        chip2.setOnClickListener(new View.OnClickListener() { // from class: com.bo.injector.PreviewOverlay.3
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                PreviewOverlay.this.hide();
            }
        });
        linearLayout4.addView(chip2);
        linearLayout.addView(linearLayout4);
        return linearLayout;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void styleMenu() {
        if (this.menu != null) {
            Bitmap decode = decode(this.bgPng);
            LinearLayout linearLayout = this.menu;
            if (decode != null) {
                linearLayout.setBackground(new CropDrawable(decode, m91dp(18.0f)));
            } else {
                linearLayout.setBackground(round(this.light ? -168429574 : -233628629, m91dp(18.0f), 855638016));
            }
            for (int i = 0; i < this.menu.getChildCount(); i++) {
                View childAt = this.menu.getChildAt(i);
                if (childAt instanceof LinearLayout) {
                    LinearLayout linearLayout2 = (LinearLayout) childAt;
                    for (int i2 = 0; i2 < linearLayout2.getChildCount(); i2++) {
                        View childAt2 = linearLayout2.getChildAt(i2);
                        if (childAt2 instanceof LinearLayout) {
                            LinearLayout linearLayout3 = (LinearLayout) childAt2;
                            int i3 = 0;
                            while (i3 < linearLayout3.getChildCount()) {
                                View childAt3 = linearLayout3.getChildAt(i3);
                                if (childAt3 instanceof TextView) {
                                    TextView textView = (TextView) childAt3;
                                    boolean z = this.light;
                                    textView.setTextColor(i3 == 0 ? z ? -15327189 : -1510913 : z ? -10785925 : -7362881);
                                }
                                i3++;
                            }
                        }
                    }
                }
            }
        }
    }

    private TextView chip(String str) {
        TextView textView = new TextView(this.ctx);
        textView.setText(str);
        textView.setTextSize(2, 12.0f);
        textView.setTextColor(this.light ? -15327189 : -1510913);
        textView.setGravity(17);
        textView.setPadding(m91dp(10.0f), m91dp(6.0f), m91dp(10.0f), m91dp(6.0f));
        textView.setBackground(round(this.light ? -1643535 : -14997704, m91dp(14.0f), 0));
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-2, -2);
        layoutParams.rightMargin = m91dp(8.0f);
        textView.setLayoutParams(layoutParams);
        return textView;
    }

    private GradientDrawable round(int i, int i2, int i3) {
        GradientDrawable gradientDrawable = new GradientDrawable();
        gradientDrawable.setColor(i);
        gradientDrawable.setCornerRadius(i2);
        if (i3 != 0) {
            gradientDrawable.setStroke(m91dp(1.0f), i3);
        }
        return gradientDrawable;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public Bitmap decode(byte[] bArr) {
        if (bArr == null) {
            return null;
        }
        try {
            return BitmapFactory.decodeByteArray(bArr, 0, bArr.length);
        } catch (Throwable unused) {
            return null;
        }
    }

    private Bitmap asset(String str) {
        try {
            return BitmapFactory.decodeStream(this.ctx.getAssets().open(str));
        } catch (Throwable unused) {
            return null;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* renamed from: dp */
    public int m91dp(float f) {
        return (int) ((f * this.ctx.getResources().getDisplayMetrics().density) + 0.5f);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void toggleMenu() {
        boolean z = this.menuOpen;
        this.menuOpen = !z;
        this.menu.setVisibility(!z ? 0 : 8);
    }

    private final class BallView extends View {
        private final Bitmap bmp;
        private float downRawX;
        private float downRawY;
        private boolean dragging;
        private final Paint paint;
        private final int slop;
        private int startX;
        private int startY;

        BallView(Context context) {
            super(context);
            this.bmp = PreviewOverlay.this.decode(PreviewOverlay.this.ballPng);
            Paint paint = new Paint(1);
            this.paint = paint;
            this.slop = ViewConfiguration.get(PreviewOverlay.this.ctx).getScaledTouchSlop();
            paint.setFilterBitmap(true);
            paint.setAlpha((Math.max(30, Math.min(100, PreviewOverlay.this.alphaPct)) * 255) / 100);
        }

        @Override // android.view.View
        protected void onDraw(Canvas canvas) {
            int width = getWidth();
            float f = width / 2.0f;
            float height = getHeight();
            float f2 = height / 2.0f;
            float min = (Math.min(width, r1) / 2.0f) - PreviewOverlay.this.m91dp(3.0f);
            if (this.bmp != null) {
                RectF rectF = new RectF(f - min, f2 - min, f + min, f2 + min);
                int width2 = this.bmp.getWidth();
                int height2 = this.bmp.getHeight();
                if (width2 <= 0 || height2 <= 0) {
                    return;
                }
                float f3 = width2;
                float f4 = height2;
                float max = Math.max(rectF.width() / f3, rectF.height() / f4);
                float width3 = rectF.width() / max;
                float height3 = rectF.height() / max;
                Rect rect = new Rect((int) ((f3 - width3) / 2.0f), (int) ((f4 - height3) / 2.0f), (int) ((f3 + width3) / 2.0f), (int) ((f4 + height3) / 2.0f));
                Rect rect2 = new Rect((int) rectF.left, (int) rectF.top, (int) rectF.right, (int) rectF.bottom);
                Path path = new Path();
                path.addCircle(f, f2, min, Path.Direction.CW);
                canvas.save();
                canvas.clipPath(path);
                canvas.drawBitmap(this.bmp, rect, rect2, this.paint);
                canvas.restore();
                return;
            }
            Paint paint = new Paint(1);
            paint.setShader(new LinearGradient(0.0f, 0.0f, 0.0f, height, Color.parseColor("#3B82F6"), Color.parseColor("#7C5CFF"), Shader.TileMode.CLAMP));
            paint.setAlpha(this.paint.getAlpha());
            canvas.drawCircle(f, f2, min, paint);
            Paint paint2 = new Paint(1);
            paint2.setColor(-1);
            paint2.setAlpha(this.paint.getAlpha());
            for (int i = -1; i <= 1; i++) {
                canvas.drawCircle((PreviewOverlay.this.m91dp(9.0f) * i) + f, f2, PreviewOverlay.this.m91dp(3.5f), paint2);
            }
        }

        @Override // android.view.View
        public boolean onTouchEvent(MotionEvent motionEvent) {
            int actionMasked = motionEvent.getActionMasked();
            if (actionMasked == 0) {
                this.downRawX = motionEvent.getRawX();
                this.downRawY = motionEvent.getRawY();
                this.startX = PreviewOverlay.this.f254lp.x;
                this.startY = PreviewOverlay.this.f254lp.y;
                this.dragging = false;
                return true;
            }
            if (actionMasked == 1) {
                if (!this.dragging) {
                    PreviewOverlay.this.toggleMenu();
                }
                return true;
            }
            if (actionMasked == 2) {
                float rawX = motionEvent.getRawX() - this.downRawX;
                float rawY = motionEvent.getRawY() - this.downRawY;
                if (!this.dragging && (Math.abs(rawX) > this.slop || Math.abs(rawY) > this.slop)) {
                    this.dragging = true;
                }
                if (this.dragging) {
                    PreviewOverlay.this.f254lp.x = this.startX + ((int) rawX);
                    PreviewOverlay.this.f254lp.y = this.startY + ((int) rawY);
                    try {
                        PreviewOverlay.this.f255wm.updateViewLayout(PreviewOverlay.this.root, PreviewOverlay.this.f254lp);
                    } catch (Throwable unused) {
                    }
                }
                return true;
            }
            return super.onTouchEvent(motionEvent);
        }
    }

    private static final class CropDrawable extends Drawable {
        private final Bitmap bmp;
        private final BitmapShaderHolder holder;
        private final Matrix matrix;
        private final Paint paint;
        private final float radius;

        @Override // android.graphics.drawable.Drawable
        public int getOpacity() {
            return -3;
        }

        CropDrawable(Bitmap bitmap, int i) {
            Paint paint = new Paint(1);
            this.paint = paint;
            this.matrix = new Matrix();
            BitmapShaderHolder bitmapShaderHolder = new BitmapShaderHolder();
            this.holder = bitmapShaderHolder;
            this.bmp = bitmap;
            this.radius = i;
            paint.setAlpha(215);
            bitmapShaderHolder.shader = new BitmapShader(bitmap, Shader.TileMode.CLAMP, Shader.TileMode.CLAMP);
            paint.setShader(bitmapShaderHolder.shader);
        }

        @Override // android.graphics.drawable.Drawable
        public void draw(Canvas canvas) {
            RectF rectF = new RectF(getBounds());
            float max = Math.max(rectF.width() / this.bmp.getWidth(), rectF.height() / this.bmp.getHeight());
            this.matrix.setScale(max, max);
            this.matrix.postTranslate((rectF.width() - (this.bmp.getWidth() * max)) / 2.0f, (rectF.height() - (this.bmp.getHeight() * max)) / 2.0f);
            this.holder.shader.setLocalMatrix(this.matrix);
            Path path = new Path();
            float f = this.radius;
            path.addRoundRect(rectF, f, f, Path.Direction.CW);
            canvas.save();
            canvas.clipPath(path);
            canvas.drawRect(rectF, this.paint);
            Paint paint = new Paint(1);
            paint.setColor(1711276032);
            canvas.drawRect(rectF, paint);
            canvas.restore();
        }

        @Override // android.graphics.drawable.Drawable
        public void setAlpha(int i) {
            this.paint.setAlpha(i);
            invalidateSelf();
        }

        @Override // android.graphics.drawable.Drawable
        public void setColorFilter(ColorFilter colorFilter) {
            this.paint.setColorFilter(colorFilter);
        }

        private static final class BitmapShaderHolder {
            BitmapShader shader;

            private BitmapShaderHolder() {
            }
        }
    }
}
