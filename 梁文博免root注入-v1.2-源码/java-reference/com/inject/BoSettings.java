package com.inject;

import android.content.Context;
import android.util.Log;
import java.io.File;
import java.io.FileReader;
import java.io.FileWriter;
import org.json.JSONObject;

/* loaded from: assets/payload.dex */
final class BoSettings {
    static int sizeDp = 56;
    static int alpha = 100;
    static boolean rememberPos = true;
    static int theme = 0;
    static int[] order = {0, 1, 2, 3};
    static int posX = -1;
    static int posY = -1;

    private BoSettings() {
    }

    private static File file(Context context) {
        return new File(context.getCacheDir(), "bo_settings.json");
    }

    static void load(Context context) {
        int i;
        try {
            File file = file(context);
            if (file.exists()) {
                StringBuilder sb = new StringBuilder();
                FileReader fileReader = new FileReader(file);
                try {
                    char[] cArr = new char[4096];
                    while (true) {
                        int i2 = fileReader.read(cArr);
                        if (i2 <= 0) {
                            break;
                        } else {
                            sb.append(cArr, 0, i2);
                        }
                    }
                    fileReader.close();
                    JSONObject jSONObject = new JSONObject(sb.toString());
                    sizeDp = jSONObject.optInt("size", sizeDp);
                    alpha = jSONObject.optInt("alpha", alpha);
                    rememberPos = jSONObject.optBoolean("remember", rememberPos);
                    theme = jSONObject.optInt("theme", theme);
                    posX = jSONObject.optInt("x", posX);
                    posY = jSONObject.optInt("y", posY);
                    String strOptString = jSONObject.optString("order", "");
                    if (strOptString.length() >= 7) {
                        String[] strArrSplit = strOptString.split(",");
                        if (strArrSplit.length == 4) {
                            int[] iArr = new int[4];
                            for (i = 0; i < 4; i++) {
                                iArr[i] = Integer.parseInt(strArrSplit[i].trim());
                            }
                            order = iArr;
                        }
                    }
                    if (sizeDp < 36) {
                        sizeDp = 36;
                    }
                    if (sizeDp > 80) {
                        sizeDp = 80;
                    }
                    if (alpha < 30) {
                        alpha = 30;
                    }
                    if (alpha > 100) {
                        alpha = 100;
                    }
                } catch (Throwable th) {
                    fileReader.close();
                    throw th;
                }
            }
        } catch (Throwable th2) {
            Log.i("BOInject", "settings load: " + th2);
        }
    }

    static void save(Context context) {
        try {
            JSONObject jSONObject = new JSONObject();
            jSONObject.put("size", sizeDp);
            jSONObject.put("alpha", alpha);
            jSONObject.put("remember", rememberPos);
            jSONObject.put("theme", theme);
            jSONObject.put("x", posX);
            jSONObject.put("y", posY);
            StringBuilder sb = new StringBuilder();
            for (int i = 0; i < order.length; i++) {
                if (i > 0) {
                    sb.append(',');
                }
                sb.append(order[i]);
            }
            jSONObject.put("order", sb.toString());
            FileWriter fileWriter = new FileWriter(file(context));
            try {
                fileWriter.write(jSONObject.toString());
                fileWriter.close();
            } catch (Throwable th) {
                fileWriter.close();
                throw th;
            }
        } catch (Throwable th2) {
            Log.i("BOInject", "settings save: " + th2);
        }
    }
}
