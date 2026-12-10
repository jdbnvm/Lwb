package com.inject;

import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.Rect;
import android.graphics.RectF;
import android.os.Build;
import android.util.DisplayMetrics;
import android.util.Log;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewConfiguration;
import android.view.WindowManager;
import android.widget.FrameLayout;
import java.io.InputStream;

/* loaded from: assets/payload.dex */
final class OverlayPanel {
    private static final String TAG = "BOInject";
    private boolean attached;
    private BallView ball;
    private Bitmap ballIcon;
    private final Config cfg;
    private final Context ctx;

    /* renamed from: lp */
    private WindowManager.LayoutParams f276lp;
    private FrameLayout root;

    /* renamed from: wm */
    private final WindowManager f277wm;

    OverlayPanel(Context context) {
        this.ctx = context;
        this.cfg = Config.read(context);
        this.f277wm = (WindowManager) context.getSystemService("window");
        build();
    }

    boolean isShown() {
        return this.attached;
    }

    private void build() {
        this.ballIcon = loadBallIcon();
        int m96dp = m96dp(BoSettings.sizeDp);
        this.root = new FrameLayout(this.ctx);
        this.root.setClipChildren(false);
        this.ball = new BallView(this.ctx);
        this.root.addView(this.ball, new FrameLayout.LayoutParams(m96dp, m96dp));
        this.f276lp = new WindowManager.LayoutParams(-2, -2, Build.VERSION.SDK_INT >= 26 ? 2038 : 2002, 552, -3);
        this.f276lp.gravity = 8388659;
        if (BoSettings.rememberPos && BoSettings.posX >= 0) {
            this.f276lp.x = BoSettings.posX;
            this.f276lp.y = BoSettings.posY;
        } else {
            this.f276lp.x = m96dp(this.cfg.f256x);
            this.f276lp.y = Math.max(m96dp(this.cfg.f257y), C0979Ui.statusBar(this.ctx) + m96dp(6.0f));
        }
    }

    private Bitmap loadBallIcon() {
        InputStream inputStream;
        try {
            inputStream = this.ctx.getAssets().open("bo_ball.png");
            try {
                Bitmap decodeStream = BitmapFactory.decodeStream(inputStream);
                if (inputStream != null) {
                    try {
                        inputStream.close();
                    } catch (Throwable th) {
                    }
                }
                return decodeStream;
            } catch (Throwable th2) {
                if (inputStream != null) {
                    try {
                        inputStream.close();
                    } catch (Throwable th3) {
                    }
                }
                return null;
            }
        } catch (Throwable th4) {
            inputStream = null;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public int alphaOf() {
        return (Math.max(30, Math.min(100, BoSettings.alpha)) * 255) / 100;
    }

    private void clampPos() {
        try {
            DisplayMetrics displayMetrics = this.ctx.getResources().getDisplayMetrics();
            int m96dp = m96dp(BoSettings.sizeDp);
            int statusBar = C0979Ui.statusBar(this.ctx);
            if (this.f276lp.x < 0) {
                this.f276lp.x = 0;
            }
            if (this.f276lp.x > displayMetrics.widthPixels - m96dp) {
                this.f276lp.x = Math.max(0, displayMetrics.widthPixels - m96dp);
            }
            if (this.f276lp.y < statusBar) {
                this.f276lp.y = statusBar;
            }
            if (this.f276lp.y > displayMetrics.heightPixels - m96dp) {
                this.f276lp.y = Math.max(statusBar, displayMetrics.heightPixels - m96dp);
            }
        } catch (Throwable th) {
        }
    }

    void show() {
        if (this.attached) {
            return;
        }
        clampPos();
        if (OverlayHost.canDraw(this.ctx)) {
            this.f277wm.addView(this.root, this.f276lp);
            this.attached = true;
            Anim.ballIn(this.ball);
            this.ball.invalidate();
        }
    }

    void hide() {
        if (this.attached) {
            try {
                this.f277wm.removeView(this.root);
            } catch (Throwable th) {
                Log.i(TAG, "remove view: " + th);
            }
            this.attached = false;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void updateLayout() {
        if (!this.attached || this.root == null) {
            return;
        }
        try {
            this.f277wm.updateViewLayout(this.root, this.f276lp);
        } catch (Throwable th) {
            Log.i(TAG, "update layout: " + th);
        }
    }

    void rememberPosition() {
        if (BoSettings.rememberPos) {
            BoSettings.posX = this.f276lp.x;
            BoSettings.posY = this.f276lp.y;
            BoSettings.save(this.ctx);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* renamed from: dp */
    public int m96dp(float f) {
        return (int) ((f * this.ctx.getResources().getDisplayMetrics().density) + 0.5f);
    }

    private final class BallView extends View {
        private final Paint dot;
        private float downRawX;
        private float downRawY;
        private boolean dragging;
        private final Paint fill;
        private final Paint ring;
        private final int slop;
        private int startLpX;
        private int startLpY;

        BallView(Context context) {
            super(context);
            this.ring = new Paint(1);
            this.fill = new Paint(1);
            this.dot = new Paint(1);
            this.slop = ViewConfiguration.get(context).getScaledTouchSlop();
            this.ring.setStyle(Paint.Style.STROKE);
            this.ring.setStrokeWidth(OverlayPanel.this.m96dp(2.0f));
            this.ring.setColor(-45747);
            this.fill.setColor(OverlayPanel.this.cfg.color);
            this.dot.setColor(-1);
        }

        @Override // android.view.View
        protected void onDraw(Canvas canvas) {
            int width = getWidth();
            float f = width / 2.0f;
            float height = getHeight() / 2.0f;
            float min = (Math.min(width, r1) / 2.0f) - OverlayPanel.this.m96dp(3.0f);
            Paint paint = new Paint(1);
            paint.setColor(1426063360);
            paint.setAlpha((OverlayPanel.this.alphaOf() * 85) / 255);
            canvas.drawCircle(f, OverlayPanel.this.m96dp(2.0f) + height, min, paint);
            if (OverlayPanel.this.ballIcon == null) {
                this.fill.setColor(OverlayPanel.this.cfg.color);
                this.fill.setAlpha(OverlayPanel.this.alphaOf());
                canvas.drawCircle(f, height, min, this.fill);
                this.ring.setAlpha(OverlayPanel.this.alphaOf());
                canvas.drawCircle(f, height, min - OverlayPanel.this.m96dp(6.0f), this.ring);
                float m96dp = OverlayPanel.this.m96dp(3.5f);
                this.dot.setAlpha(OverlayPanel.this.alphaOf());
                for (int i = -1; i <= 1; i++) {
                    canvas.drawCircle((OverlayPanel.this.m96dp(9.0f) * i) + f, height, m96dp, this.dot);
                }
                return;
            }
            Paint paint2 = new Paint(1);
            paint2.setFilterBitmap(true);
            paint2.setAlpha(OverlayPanel.this.alphaOf());
            RectF rectF = new RectF(f - min, height - min, f + min, height + min);
            int width2 = OverlayPanel.this.ballIcon.getWidth();
            int height2 = OverlayPanel.this.ballIcon.getHeight();
            if (width2 > 0 && height2 > 0) {
                float f2 = width2;
                float f3 = height2;
                float max = Math.max(rectF.width() / f2, rectF.height() / f3);
                float width3 = rectF.width() / max;
                float height3 = rectF.height() / max;
                Rect rect = new Rect((int) ((f2 - width3) / 2.0f), (int) ((f3 - height3) / 2.0f), (int) ((f2 + width3) / 2.0f), (int) ((f3 + height3) / 2.0f));
                Rect rect2 = new Rect((int) rectF.left, (int) rectF.top, (int) rectF.right, (int) rectF.bottom);
                Path path = new Path();
                path.addCircle(f, height, min, Path.Direction.CW);
                canvas.save();
                canvas.clipPath(path);
                canvas.drawBitmap(OverlayPanel.this.ballIcon, rect, rect2, paint2);
                canvas.restore();
            }
        }

        @Override // android.view.View
        public boolean onTouchEvent(MotionEvent motionEvent) {
            switch (motionEvent.getActionMasked()) {
                case 0:
                    Anim.press(this, true);
                    this.downRawX = motionEvent.getRawX();
                    this.downRawY = motionEvent.getRawY();
                    this.startLpX = OverlayPanel.this.f276lp.x;
                    this.startLpY = OverlayPanel.this.f276lp.y;
                    this.dragging = false;
                    return true;
                case 1:
                    Anim.press(this, false);
                    if (!this.dragging) {
                        OverlayHost.openMenu();
                    } else {
                        clamp();
                        OverlayPanel.this.rememberPosition();
                    }
                    return true;
                case 2:
                    float rawX = motionEvent.getRawX() - this.downRawX;
                    float rawY = motionEvent.getRawY() - this.downRawY;
                    if (!this.dragging && (Math.abs(rawX) > this.slop || Math.abs(rawY) > this.slop)) {
                        this.dragging = true;
                    }
                    if (this.dragging) {
                        OverlayPanel.this.f276lp.x = this.startLpX + ((int) rawX);
                        OverlayPanel.this.f276lp.y = this.startLpY + ((int) rawY);
                        OverlayPanel.this.updateLayout();
                    }
                    return true;
                case 3:
                    Anim.press(this, false);
                    return true;
                default:
                    return super.onTouchEvent(motionEvent);
            }
        }

        private void clamp() {
            try {
                int i = OverlayPanel.this.ctx.getResources().getDisplayMetrics().widthPixels;
                int width = getWidth() > 0 ? getWidth() : OverlayPanel.this.m96dp(OverlayPanel.this.cfg.sizeDp);
                if (OverlayPanel.this.f276lp.x < 0) {
                    OverlayPanel.this.f276lp.x = 0;
                }
                int i2 = i - width;
                if (OverlayPanel.this.f276lp.x > i2) {
                    OverlayPanel.this.f276lp.x = i2;
                }
                if (OverlayPanel.this.f276lp.y < 0) {
                    OverlayPanel.this.f276lp.y = 0;
                }
                OverlayPanel.this.updateLayout();
            } catch (Throwable th) {
                Log.i(OverlayPanel.TAG, "clamp: " + th);
            }
        }
    }
}
