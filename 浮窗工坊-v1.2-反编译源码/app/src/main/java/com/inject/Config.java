package com.inject;

import android.content.Context;
import android.graphics.Color;
import android.util.Log;
import com.reandroid.apkeditor.Options;
import java.io.ByteArrayOutputStream;
import java.io.InputStream;
import org.json.JSONObject;

/* loaded from: assets/payload.dex */
final class Config {
    static final String ASSET = "bo_inject.json";
    static final int MODE_IN_APP = 1;
    static final int MODE_SYSTEM = 0;
    boolean net;
    String title = "悬浮窗已注入";
    String text = "这是静态注入的悬浮窗，宿主原有代码未被修改。";
    int color = -13730314;
    int sizeDp = 56;

    /* renamed from: x */
    int f256x = 16;

    /* renamed from: y */
    int f257y = 220;
    int mode = 0;

    Config() {
    }

    /* JADX WARN: Code restructure failed: missing block: B:23:0x00af, code lost:
    
        if (r1 == null) goto L20;
     */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    static Config read(Context context) {
        Config config = new Config();
        InputStream inputStream = null;
        try {
            inputStream = context.getAssets().open(ASSET);
            ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream();
            byte[] bArr = new byte[4096];
            while (true) {
                int read = inputStream.read(bArr);
                if (read <= 0) {
                    break;
                }
                byteArrayOutputStream.write(bArr, 0, read);
            }
            JSONObject jSONObject = new JSONObject(byteArrayOutputStream.toString("UTF-8"));
            config.title = jSONObject.optString("title", config.title);
            config.text = jSONObject.optString(Options.TYPE_TEXT, config.text);
            config.color = parseColor(jSONObject.optString("color", "#2E7DF6"));
            config.sizeDp = jSONObject.optInt("size", config.sizeDp);
            config.f256x = jSONObject.optInt("x", config.f256x);
            config.f257y = jSONObject.optInt("y", config.f257y);
            config.mode = "app".equals(jSONObject.optString("mode", "system")) ? 1 : 0;
            config.net = "1".equals(jSONObject.optString("net", "0"));
        } catch (Throwable th) {
            try {
                Log.i("BOInject", "config fallback: " + th);
            } finally {
                if (inputStream != null) {
                    try {
                        inputStream.close();
                    } catch (Throwable th2) {
                    }
                }
            }
        }
        return config;
    }

    static int parseColor(String str) {
        if (str == null) {
            return -13730314;
        }
        try {
            if (!str.startsWith("#")) {
                str = "#" + str;
            }
            return Color.parseColor(str);
        } catch (Throwable th) {
            return -13730314;
        }
    }
}
