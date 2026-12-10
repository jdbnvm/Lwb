package com.inject;

import android.app.Activity;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.graphics.drawable.BitmapDrawable;
import android.graphics.drawable.Drawable;
import android.util.Log;
import android.view.View;
import android.view.ViewGroup;
import android.widget.ImageView;
import java.util.ArrayList;
import java.util.HashSet;
import java.util.Iterator;
import java.util.List;
import java.util.Locale;
import kotlin.UByte;

/* loaded from: assets/payload.dex */
final class ImageScanner {
    private static final int CARRY = 16;
    static final List<String> DEBUG = new ArrayList();
    static volatile String LAST_BOUNDS = "?";
    static final int MAX_IMAGES = 120;
    private static final long MAX_SCAN = 629145600;
    private static final int MAX_TRIES = 1200;
    private static final int READ_WIN = 1048576;

    interface Progress {
        void onProgress(String str);
    }

    static class Result {
        final int candidates;
        final long scanned;
        final List<Shot> shots;

        Result(List<Shot> list, int i, long j) {
            this.shots = list;
            this.candidates = i;
            this.scanned = j;
        }
    }

    static class Shot {
        final long addr;
        final Bitmap bmp;
        final int encLen;
        final String ext;

        /* renamed from: h */
        final int f263h;
        final String mime;

        /* renamed from: w */
        final int f264w;

        Shot(Bitmap bitmap, long j, int i, int i2, int i3, String str, String str2) {
            this.bmp = bitmap;
            this.addr = j;
            this.f264w = i;
            this.f263h = i2;
            this.encLen = i3;
            this.mime = str;
            this.ext = str2;
        }
    }

    private ImageScanner() {
    }

    static List<Shot> fromViews(Activity activity) {
        ArrayList arrayList = new ArrayList();
        if (activity == null) {
            return arrayList;
        }
        try {
            walk(activity.getWindow().getDecorView(), arrayList, 0);
        } catch (Throwable th) {
            Log.i("BOInject", "views: " + th);
        }
        return arrayList;
    }

    private static void walk(View view, List<Shot> list, int i) {
        if (view == null || i > 60) {
            return;
        }
        try {
            if (view instanceof ImageView) {
                addDrawable(((ImageView) view).getDrawable(), list);
            }
            addDrawable(view.getBackground(), list);
            if (view instanceof ViewGroup) {
                ViewGroup viewGroup = (ViewGroup) view;
                for (int i2 = 0; i2 < viewGroup.getChildCount(); i2++) {
                    walk(viewGroup.getChildAt(i2), list, i + 1);
                }
            }
        } catch (Throwable th) {
        }
    }

    private static void addDrawable(Drawable drawable, List<Shot> list) {
        Bitmap bitmap;
        Bitmap createScaledBitmap;
        try {
            if (!(drawable instanceof BitmapDrawable)) {
                bitmap = null;
            } else {
                bitmap = ((BitmapDrawable) drawable).getBitmap();
            }
            if (bitmap == null || bitmap.isRecycled()) {
                return;
            }
            int width = bitmap.getWidth();
            int height = bitmap.getHeight();
            if (width < 32 || height < 32) {
                return;
            }
            if (width > 480 || height > 480) {
                int i = 1;
                while (Math.max(width, height) / i > 320) {
                    i *= 2;
                }
                createScaledBitmap = Bitmap.createScaledBitmap(bitmap, width / i, height / i, true);
            } else {
                createScaledBitmap = bitmap;
            }
            list.add(new Shot(createScaledBitmap, 0L, width, height, 0, "image/png", ".png"));
        } catch (Throwable th) {
        }
    }

    static long keyOf(Bitmap bitmap, int i, int i2) {
        long j = ((i << 20) ^ (-3750763034362895579L)) ^ (i2 << 4);
        int width = bitmap.getWidth();
        int height = bitmap.getHeight();
        if (width <= 0 || height <= 0) {
            return j;
        }
        for (int i3 = 0; i3 < 8; i3++) {
            int min = Math.min(height - 1, (i3 * height) / 8);
            for (int i4 = 0; i4 < 8; i4++) {
                j = (j ^ bitmap.getPixel(Math.min(width - 1, (i4 * width) / 8), min)) * 1099511628211L;
            }
        }
        return j;
    }

    /* JADX WARN: Code restructure failed: missing block: B:52:0x01b2, code lost:
    
        r4 = r26;
        r5 = java.lang.Math.min(16, r4);
        java.lang.System.arraycopy(r3, r4 - r5, r3, 0, r5);
        r10 = r25;
        r13 = r27 + r10;
        r6 = r6 + r10;
     */
    /* JADX WARN: Code restructure failed: missing block: B:53:0x01c7, code lost:
    
        if (r31 == null) goto L56;
     */
    /* JADX WARN: Code restructure failed: missing block: B:55:0x01d0, code lost:
    
        if ((r6 % 67108864) >= r10) goto L56;
     */
    /* JADX WARN: Code restructure failed: missing block: B:56:0x01d2, code lost:
    
        r31.onProgress("扫描中 " + (r6 >> 20) + " MB，已找到 " + r1.size() + " 张");
     */
    /* JADX WARN: Code restructure failed: missing block: B:57:0x01fe, code lost:
    
        r10 = r15;
        r11 = r19;
        r4 = r29;
        r15 = r5;
        r5 = r22;
     */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    static Result scan(Progress progress) {
        int i;
        char c;
        byte[] bArr;
        int i2;
        int i3;
        long j;
        int i4;
        int nativeRead;
        byte[] bArr2;
        int i5;
        String str;
        DEBUG.clear();
        ArrayList arrayList = new ArrayList();
        HashSet hashSet = new HashSet();
        byte[] bArr3 = new byte[1048592];
        byte[] bArr4 = new byte[1048576];
        Iterator<long[]> it = Mem.readableRanges().iterator();
        long j2 = 0;
        char c2 = 0;
        int i6 = 0;
        int i7 = 0;
        while (it.hasNext()) {
            long[] next = it.next();
            long j3 = next[c2];
            int i8 = 0;
            while (j3 < next[1]) {
                if (j2 <= MAX_SCAN) {
                    c = 20;
                    if (arrayList.size() < 120) {
                        int i9 = i6;
                        int i10 = i7;
                        long[] jArr = next;
                        int min = (int) Math.min(1048576L, next[1] - j3);
                        int nativeRead2 = Mem.nativeRead(j3, bArr3, 16, min);
                        if (nativeRead2 <= 0) {
                            j3 += min;
                            i6 = i9;
                            next = jArr;
                            i7 = i10;
                            i8 = 0;
                        } else {
                            int i11 = i8 + nativeRead2;
                            long j4 = j3 - i8;
                            Iterator<long[]> it2 = it;
                            int i12 = i10;
                            int i13 = 0;
                            while (true) {
                                long j5 = j4;
                                if (i13 + 16 > i11) {
                                    bArr = bArr4;
                                    i2 = i11;
                                    i3 = min;
                                    j = j3;
                                    i6 = i9;
                                    break;
                                }
                                int sigType = sigType(bArr3, i13, i11);
                                if (sigType == 0) {
                                    i2 = i11;
                                    i3 = min;
                                    i4 = i9;
                                    j = j3;
                                } else {
                                    i4 = i9;
                                    long j6 = j5 + i13;
                                    j = j3;
                                    i2 = i11;
                                    i3 = min;
                                    int min2 = (int) Math.min(1048576L, jArr[1] - j6);
                                    if (min2 >= 32 && (nativeRead = Mem.nativeRead(j6, bArr4, 0, min2)) >= 32) {
                                        int i14 = i4 + 1;
                                        if (i12 >= MAX_TRIES) {
                                            bArr = bArr4;
                                            i6 = i14;
                                            break;
                                        }
                                        i12++;
                                        Shot decode = decode(bArr4, nativeRead, j6, sigType);
                                        List<String> list = DEBUG;
                                        bArr2 = bArr4;
                                        Locale locale = Locale.US;
                                        Long valueOf = Long.valueOf(j6);
                                        Integer valueOf2 = Integer.valueOf(sigType);
                                        Integer valueOf3 = Integer.valueOf(nativeRead);
                                        if (decode == null) {
                                            str = "解码失败";
                                            i5 = i13;
                                        } else {
                                            i5 = i13;
                                            str = "OK " + decode.f264w + "x" + decode.f263h + " len=" + decode.encLen;
                                        }
                                        list.add(String.format(locale, "0x%08X st=%d read=%d bounds=%s %s", valueOf, valueOf2, valueOf3, LAST_BOUNDS, str));
                                        if (decode != null) {
                                            long pixelKey = pixelKey(decode);
                                            if (!hashSet.contains(Long.valueOf(pixelKey))) {
                                                hashSet.add(Long.valueOf(pixelKey));
                                                arrayList.add(decode);
                                                if (progress != null) {
                                                    progress.onProgress("已找到 " + arrayList.size() + " 张（扫描 " + (j2 >> 20) + " MB）");
                                                }
                                                if (arrayList.size() >= 120) {
                                                    return new Result(arrayList, i14, j2);
                                                }
                                            }
                                        }
                                        i9 = i14;
                                        i13 = i5 + 1;
                                        j4 = j5;
                                        min = i3;
                                        i11 = i2;
                                        j3 = j;
                                        bArr4 = bArr2;
                                    }
                                }
                                bArr2 = bArr4;
                                i5 = i13;
                                i9 = i4;
                                i13 = i5 + 1;
                                j4 = j5;
                                min = i3;
                                i11 = i2;
                                j3 = j;
                                bArr4 = bArr2;
                            }
                        }
                    } else {
                        i = i6;
                    }
                } else {
                    i = i6;
                    c = 20;
                }
                if (progress != null) {
                    progress.onProgress("达到上限，已扫描 " + (j2 >> c) + " MB");
                }
                return new Result(arrayList, i, j2);
            }
            bArr4 = bArr4;
            c2 = 0;
        }
        if (progress != null) {
            progress.onProgress("扫描完成：共 " + (j2 >> 20) + " MB，找到 " + arrayList.size() + " 张，候选 " + i6);
        }
        return new Result(arrayList, i6, j2);
    }

    private static long pixelKey(Shot shot) {
        long j = ((shot.f264w << 20) ^ (-3750763034362895579L)) ^ (shot.f263h << 4);
        Bitmap bitmap = shot.bmp;
        int width = bitmap.getWidth();
        int height = bitmap.getHeight();
        if (width <= 0 || height <= 0) {
            return j;
        }
        for (int i = 0; i < 8; i++) {
            int min = Math.min(height - 1, (i * height) / 8);
            for (int i2 = 0; i2 < 8; i2++) {
                j = (j ^ bitmap.getPixel(Math.min(width - 1, (i2 * width) / 8), min)) * 1099511628211L;
            }
        }
        return j;
    }

    private static int sigType(byte[] bArr, int i, int i2) {
        int i3;
        int i4 = bArr[i] & UByte.MAX_VALUE;
        boolean z = true;
        if (i4 == 137) {
            return (i + 16 <= i2 && (bArr[i + 1] & UByte.MAX_VALUE) == 80 && (bArr[i + 2] & UByte.MAX_VALUE) == 78 && (bArr[i + 3] & UByte.MAX_VALUE) == 71 && (bArr[i + 4] & UByte.MAX_VALUE) == 13 && (bArr[i + 5] & UByte.MAX_VALUE) == 10 && (bArr[i + 6] & UByte.MAX_VALUE) == 26 && (bArr[i + 7] & UByte.MAX_VALUE) == 10 && bArr[i + 12] == 73 && bArr[i + 13] == 72 && bArr[i + 14] == 68 && bArr[i + 15] == 82) ? 1 : 0;
        }
        if (i4 != 255) {
            if (i4 != 71) {
                return (i4 == 82 && i + 12 <= i2 && bArr[i + 1] == 73 && bArr[i + 2] == 70 && bArr[i + 3] == 70 && bArr[i + 8] == 87 && bArr[i + 9] == 69 && bArr[i + 10] == 66 && bArr[i + 11] == 80 && (i3 = (((bArr[i + 4] & UByte.MAX_VALUE) | ((bArr[i + 5] & UByte.MAX_VALUE) << 8)) | ((bArr[i + 6] & UByte.MAX_VALUE) << 16)) | ((bArr[i + 7] & UByte.MAX_VALUE) << 24)) > 16 && i3 < 67108864) ? 4 : 0;
            }
            if (i + 6 <= i2 && bArr[i + 1] == 73 && bArr[i + 2] == 70 && bArr[i + 3] == 56) {
                int i5 = i + 4;
                if ((bArr[i5] == 57 || bArr[i5] == 55) && bArr[i + 5] == 97) {
                    return 3;
                }
            }
            return 0;
        }
        if (i + 4 > i2 || (bArr[i + 1] & UByte.MAX_VALUE) != 216 || (bArr[i + 2] & UByte.MAX_VALUE) != 255) {
            return 0;
        }
        int i6 = bArr[i + 3] & UByte.MAX_VALUE;
        if ((i6 < 224 || i6 > 239) && i6 != 219 && ((i6 < 192 || i6 > 207) && i6 != 254)) {
            z = false;
        }
        return z ? 2 : 0;
    }

    /* JADX WARN: Removed duplicated region for block: B:38:0x0098  */
    /* JADX WARN: Removed duplicated region for block: B:42:0x009b  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    private static Shot decode(byte[] bArr, int i, long j, int i2) {
        String str;
        String str2;
        String str3;
        try {
            int exactLength = exactLength(bArr, i, i2);
            int i3 = exactLength <= 0 ? i : exactLength;
            int min = Math.min(i, i3);
            BitmapFactory.Options options = new BitmapFactory.Options();
            options.inJustDecodeBounds = true;
            BitmapFactory.decodeByteArray(bArr, 0, min, options);
            LAST_BOUNDS = options.outWidth + "x" + options.outHeight;
            if (options.outWidth <= 0 || options.outHeight <= 0 || options.outWidth > 8192 || options.outHeight > 8192) {
                return null;
            }
            int i4 = 1;
            while (Math.max(options.outWidth, options.outHeight) / i4 > 240) {
                i4 *= 2;
            }
            int[] iArr = {min, min, i};
            Bitmap bitmap = null;
            for (int i5 = 0; i5 < 3 && bitmap == null; i5++) {
                BitmapFactory.Options options2 = new BitmapFactory.Options();
                options2.inSampleSize = i4;
                if (i5 != 1) {
                    options2.inPreferredConfig = Bitmap.Config.RGB_565;
                }
                bitmap = BitmapFactory.decodeByteArray(bArr, 0, iArr[i5], options2);
            }
            if (bitmap == null) {
                return null;
            }
            if (i2 == 1) {
                str2 = "image/png";
            } else {
                if (i2 != 2) {
                    str = i2 == 3 ? "image/gif" : "image/webp";
                    if (i2 != 1) {
                        str3 = ".png";
                    } else {
                        str3 = i2 == 2 ? ".jpg" : i2 == 3 ? ".gif" : ".webp";
                    }
                    return new Shot(bitmap, j, options.outWidth, options.outHeight, i3, str, str3);
                }
                str2 = "image/jpeg";
            }
            str = str2;
            if (i2 != 1) {
            }
            return new Shot(bitmap, j, options.outWidth, options.outHeight, i3, str, str3);
        } catch (Throwable th) {
            return null;
        }
    }

    private static int exactLength(byte[] bArr, int i, int i2) {
        if (i2 == 4 && i >= 8) {
            try {
                int i3 = ((bArr[4] & 255) | ((bArr[5] & 255) << 8) | ((bArr[6] & 255) << 16) | ((bArr[7] & 255) << 24)) + 8;
                if (i3 > 0 && i3 <= i) {
                    return i3;
                }
            } catch (Throwable th) {
            }
        }
        int i4 = 0;
        if (i2 == 1) {
            int i5 = 0;
            while (true) {
                int i6 = i5 + 8;
                if (i6 > i) {
                    break;
                }
                if (bArr[i5] != 73 || bArr[i5 + 1] != 69 || bArr[i5 + 2] != 78 || bArr[i5 + 3] != 68) {
                    i5++;
                } else {
                    return i6;
                }
            }
        }
        if (i2 == 2) {
            while (true) {
                int i7 = i4 + 2;
                if (i7 > i) {
                    break;
                }
                if ((bArr[i4] & UByte.MAX_VALUE) != 255 || (bArr[i4 + 1] & UByte.MAX_VALUE) != 217) {
                    i4++;
                } else {
                    return i7;
                }
            }
        }
        return i;
    }
}
