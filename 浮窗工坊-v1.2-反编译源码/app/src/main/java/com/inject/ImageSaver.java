package com.inject;

import android.content.ContentValues;
import android.content.Context;
import android.net.Uri;
import android.os.Build;
import android.os.Environment;
import android.provider.MediaStore;
import android.util.Log;
import java.io.File;
import java.io.FileOutputStream;
import java.io.OutputStream;

/* loaded from: assets/payload.dex */
final class ImageSaver {
    private static final String TAG = "BOInject";

    private ImageSaver() {
    }

    static String save(Context context, byte[] bArr, String str, String str2) {
        OutputStream openOutputStream;
        try {
            if (Build.VERSION.SDK_INT >= 29) {
                ContentValues contentValues = new ContentValues();
                contentValues.put("_display_name", str);
                contentValues.put("mime_type", str2);
                contentValues.put("relative_path", Environment.DIRECTORY_PICTURES + "/BOInject");
                contentValues.put("is_pending", (Integer) 1);
                Uri insert = context.getContentResolver().insert(MediaStore.Images.Media.getContentUri("external_primary"), contentValues);
                if (insert == null || (openOutputStream = context.getContentResolver().openOutputStream(insert)) == null) {
                    return null;
                }
                try {
                    openOutputStream.write(bArr);
                    openOutputStream.close();
                    contentValues.clear();
                    contentValues.put("is_pending", (Integer) 0);
                    context.getContentResolver().update(insert, contentValues, null, null);
                    Log.i(TAG, "saved to Pictures/BOInject/" + str);
                    return "图片/BOInject/" + str;
                } catch (Throwable th) {
                    openOutputStream.close();
                    throw th;
                }
            }
            File file = new File(context.getCacheDir(), "saved_images");
            if (!file.exists() && !file.mkdirs()) {
                return null;
            }
            File file2 = new File(file, str);
            FileOutputStream fileOutputStream = new FileOutputStream(file2);
            try {
                fileOutputStream.write(bArr);
                fileOutputStream.close();
                return file2.getAbsolutePath();
            } catch (Throwable th2) {
                fileOutputStream.close();
                throw th2;
            }
        } catch (Throwable th3) {
            Log.e(TAG, "save failed", th3);
            return null;
        }
        Log.e(TAG, "save failed", th3);
        return null;
    }
}
