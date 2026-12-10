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

/* loaded from: assets/payload.dex */
final class Bg {
    private static Bitmap sBmp;
    private static boolean sLoaded;

    private Bg() {
    }

    /* JADX WARN: Removed duplicated region for block: B:43:0x006d A[EXC_TOP_SPLITTER, PHI: r6
      0x006d: PHI (r6v6 java.io.InputStream) = (r6v4 java.io.InputStream), (r6v10 java.io.InputStream) binds: [B:25:0x006b, B:18:0x0062] A[DONT_GENERATE, DONT_INLINE], SYNTHETIC] */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    static synchronized Bitmap bitmap(Context context) {
        InputStream inputStreamOpen;
        if (sLoaded) {
            return sBmp;
        }
        sLoaded = true;
        try {
            inputStreamOpen = context.getAssets().open("bo_bg.png");
            try {
                sBmp = BitmapFactory.decodeStream(inputStreamOpen);
                Log.i("BOInject", "bg loaded " + (sBmp == null ? "null" : sBmp.getWidth() + "x" + sBmp.getHeight()));
            } catch (Throwable th) {
                try {
                    sBmp = null;
                    if (inputStreamOpen != null) {
                    }
                    return sBmp;
                } finally {
                    if (inputStreamOpen != null) {
                        try {
                            inputStreamOpen.close();
                        } catch (Throwable th2) {
                        }
                    }
                }
            }
        } catch (Throwable th3) {
            inputStreamOpen = null;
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
            float fMax = Math.max(rectF.width() / this.bmp.getWidth(), rectF.height() / this.bmp.getHeight());
            this.matrix.setScale(fMax, fMax);
            this.matrix.postTranslate((rectF.width() - (this.bmp.getWidth() * fMax)) / 2.0f, (rectF.height() - (this.bmp.getHeight() * fMax)) / 2.0f);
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
