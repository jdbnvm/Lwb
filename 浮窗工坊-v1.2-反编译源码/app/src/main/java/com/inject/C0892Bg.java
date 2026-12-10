package com.inject;

import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.graphics.BitmapShader;
import android.graphics.Canvas;
import android.graphics.ColorFilter;
import android.graphics.Matrix;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.RectF;
import android.graphics.Shader;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.GradientDrawable;
import android.util.Log;
import android.view.View;
import java.io.InputStream;

/* renamed from: com.inject.Bg */
/* loaded from: assets/payload.dex */
final class C0892Bg {
    private static Bitmap sBmp;
    private static boolean sLoaded;

    private C0892Bg() {
    }

    /* JADX WARN: Code restructure failed: missing block: B:33:0x006b, code lost:
    
        if (r6 == null) goto L30;
     */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    static synchronized Bitmap bitmap(Context context) {
        InputStream inputStream;
        synchronized (C0892Bg.class) {
            if (sLoaded) {
                return sBmp;
            }
            sLoaded = true;
            try {
                inputStream = context.getAssets().open("bo_bg.png");
                try {
                    sBmp = BitmapFactory.decodeStream(inputStream);
                    Log.i("BOInject", "bg loaded " + (sBmp == null ? "null" : sBmp.getWidth() + "x" + sBmp.getHeight()));
                } catch (Throwable th) {
                    try {
                        sBmp = null;
                    } finally {
                        if (inputStream != null) {
                            try {
                                inputStream.close();
                            } catch (Throwable th2) {
                            }
                        }
                    }
                }
            } catch (Throwable th3) {
                inputStream = null;
            }
        }
        return sBmp;
    }

    static boolean available(Context context) {
        return bitmap(context) != null;
    }

    static void apply(Context context, View view, int i, GradientDrawable gradientDrawable) {
        Bitmap bitmap = bitmap(context);
        if (bitmap == null) {
            view.setBackground(gradientDrawable);
        } else {
            view.setBackground(new Img(bitmap, i));
        }
    }

    /* renamed from: com.inject.Bg$Img */
    private static final class Img extends Drawable {
        private final Bitmap bmp;
        private final float radius;
        private final BitmapShader shader;
        private final Paint paint = new Paint(1);
        private final Matrix matrix = new Matrix();
        private final RectF dst = new RectF();
        private int alpha = 210;

        Img(Bitmap bitmap, int i) {
            this.bmp = bitmap;
            this.radius = i;
            this.shader = new BitmapShader(bitmap, Shader.TileMode.CLAMP, Shader.TileMode.CLAMP);
            this.paint.setShader(this.shader);
            this.paint.setAlpha(this.alpha);
        }

        @Override // android.graphics.drawable.Drawable
        public void draw(Canvas canvas) {
            RectF rectF = new RectF(getBounds());
            this.dst.set(rectF);
            float max = Math.max(rectF.width() / this.bmp.getWidth(), rectF.height() / this.bmp.getHeight());
            this.matrix.setScale(max, max);
            this.matrix.postTranslate((rectF.width() - (this.bmp.getWidth() * max)) / 2.0f, (rectF.height() - (this.bmp.getHeight() * max)) / 2.0f);
            this.shader.setLocalMatrix(this.matrix);
            Path path = new Path();
            path.addRoundRect(rectF, this.radius, this.radius, Path.Direction.CW);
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
            this.alpha = i;
            this.paint.setAlpha(i);
            invalidateSelf();
        }

        @Override // android.graphics.drawable.Drawable
        public void setColorFilter(ColorFilter colorFilter) {
            this.paint.setColorFilter(colorFilter);
        }

        @Override // android.graphics.drawable.Drawable
        public int getOpacity() {
            return -3;
        }
    }
}
