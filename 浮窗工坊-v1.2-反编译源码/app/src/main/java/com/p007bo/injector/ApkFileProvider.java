package com.p007bo.injector;

import android.content.ContentProvider;
import android.content.ContentValues;
import android.database.Cursor;
import android.net.Uri;
import android.os.ParcelFileDescriptor;
import java.io.File;
import java.io.FileNotFoundException;

/* loaded from: classes2.dex */
public class ApkFileProvider extends ContentProvider {
    private static final String APK_MIME = "application/vnd.android.package-archive";
    public static final String AUTHORITY = "com.bo.injector.apk";

    @Override // android.content.ContentProvider
    public int delete(Uri uri, String str, String[] strArr) {
        return 0;
    }

    @Override // android.content.ContentProvider
    public Uri insert(Uri uri, ContentValues contentValues) {
        return null;
    }

    @Override // android.content.ContentProvider
    public boolean onCreate() {
        return true;
    }

    @Override // android.content.ContentProvider
    public Cursor query(Uri uri, String[] strArr, String str, String[] strArr2, String str2) {
        return null;
    }

    @Override // android.content.ContentProvider
    public int update(Uri uri, ContentValues contentValues, String str, String[] strArr) {
        return 0;
    }

    public static Uri uriFor(File file) {
        return new Uri.Builder().scheme("content").authority(AUTHORITY).path(file.getAbsolutePath()).build();
    }

    @Override // android.content.ContentProvider
    public ParcelFileDescriptor openFile(Uri uri, String str) throws FileNotFoundException {
        File file = new File(uri.getPath());
        if (getContext() == null) {
            throw new FileNotFoundException("no context");
        }
        try {
            String canonicalPath = file.getCanonicalPath();
            File[] fileArr = {getContext().getCacheDir(), getContext().getExternalFilesDir(null)};
            for (int i = 0; i < 2; i++) {
                File file2 = fileArr[i];
                if (file2 != null && canonicalPath.startsWith(file2.getCanonicalPath())) {
                    if (!file.exists()) {
                        throw new FileNotFoundException(canonicalPath);
                    }
                    return ParcelFileDescriptor.open(file, 268435456);
                }
            }
            throw new FileNotFoundException("outside app dir: " + canonicalPath);
        } catch (FileNotFoundException e) {
            throw e;
        } catch (Throwable th) {
            throw new FileNotFoundException(th.toString());
        }
    }

    @Override // android.content.ContentProvider
    public String getType(Uri uri) {
        return APK_MIME;
    }
}
