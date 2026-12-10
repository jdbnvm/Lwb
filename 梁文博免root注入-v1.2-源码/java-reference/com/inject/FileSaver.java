package com.inject;

import android.content.ContentValues;
import android.content.Context;
import android.net.Uri;
import android.os.Build;
import android.os.Environment;
import android.provider.MediaStore;
import android.util.Log;
import com.reandroid.apk.ApkUtil;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.OutputStream;
import java.util.Locale;

/* loaded from: assets/payload.dex */
final class FileSaver {
    private static final String TAG = "BOInject";

    private FileSaver() {
    }

    static String mimeOf(String str) {
        String lowerCase = str == null ? "" : str.toLowerCase(Locale.US);
        if (lowerCase.endsWith(".apk")) {
            return "application/vnd.android.package-archive";
        }
        if (lowerCase.endsWith(".png")) {
            return "image/png";
        }
        if (lowerCase.endsWith(".jpg") || lowerCase.endsWith(".jpeg")) {
            return "image/jpeg";
        }
        if (lowerCase.endsWith(".webp")) {
            return "image/webp";
        }
        if (lowerCase.endsWith(".gif")) {
            return "image/gif";
        }
        if (lowerCase.endsWith(ApkUtil.JSON_FILE_EXTENSION)) {
            return "application/json";
        }
        if (lowerCase.endsWith(".xml")) {
            return "text/xml";
        }
        if (lowerCase.endsWith(".txt") || lowerCase.endsWith(".log") || lowerCase.endsWith(".md")) {
            return "text/plain";
        }
        return lowerCase.endsWith(".zip") ? "application/zip" : lowerCase.endsWith(".mp3") ? "audio/mpeg" : lowerCase.endsWith(".mp4") ? "video/mp4" : "application/octet-stream";
    }

    static String save(Context context, String str, String str2) {
        OutputStream outputStreamOpenOutputStream;
        File file = new File(str);
        if (!file.exists() || !file.isFile()) {
            return null;
        }
        if (str2 == null || str2.isEmpty()) {
            str2 = file.getName();
        }
        String strMimeOf = mimeOf(str2);
        try {
            if (Build.VERSION.SDK_INT >= 29) {
                ContentValues contentValues = new ContentValues();
                contentValues.put("_display_name", str2);
                contentValues.put("mime_type", strMimeOf);
                contentValues.put("relative_path", Environment.DIRECTORY_DOWNLOADS + "/BOInject");
                contentValues.put("is_pending", (Integer) 1);
                Uri uriInsert = context.getContentResolver().insert(MediaStore.Downloads.getContentUri("external_primary"), contentValues);
                if (uriInsert == null || (outputStreamOpenOutputStream = context.getContentResolver().openOutputStream(uriInsert)) == null) {
                    return null;
                }
                try {
                    copy(file, outputStreamOpenOutputStream);
                    outputStreamOpenOutputStream.close();
                    contentValues.clear();
                    contentValues.put("is_pending", (Integer) 0);
                    context.getContentResolver().update(uriInsert, contentValues, null, null);
                    Log.i(TAG, "exported to Download/BOInject/" + str2);
                    return "下载/BOInject/" + str2;
                } catch (Throwable th) {
                    outputStreamOpenOutputStream.close();
                    throw th;
                }
            }
            File file2 = new File(context.getCacheDir(), "export");
            if (!file2.exists() && !file2.mkdirs()) {
                return null;
            }
            File file3 = new File(file2, str2);
            FileOutputStream fileOutputStream = new FileOutputStream(file3);
            try {
                copy(file, fileOutputStream);
                fileOutputStream.close();
                return file3.getAbsolutePath();
            } catch (Throwable th2) {
                fileOutputStream.close();
                throw th2;
            }
        } catch (Throwable th3) {
            Log.e(TAG, "export failed", th3);
            return null;
        }
        Log.e(TAG, "export failed", th3);
        return null;
    }

    private static void copy(File file, OutputStream outputStream) throws Exception {
        FileInputStream fileInputStream = new FileInputStream(file);
        try {
            byte[] bArr = new byte[65536];
            while (true) {
                int i = fileInputStream.read(bArr);
                if (i <= 0) {
                    return;
                } else {
                    outputStream.write(bArr, 0, i);
                }
            }
        } finally {
            fileInputStream.close();
        }
    }
}
