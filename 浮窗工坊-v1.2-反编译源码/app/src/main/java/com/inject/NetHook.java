package com.inject;

import android.util.Log;
import com.reandroid.arsc.value.ResTableEntry;
import java.lang.reflect.InvocationHandler;
import java.lang.reflect.InvocationTargetException;
import java.lang.reflect.Method;
import java.lang.reflect.Proxy;
import java.util.ArrayList;
import java.util.List;
import kotlin.text.Typography;

/* loaded from: assets/payload.dex */
public final class NetHook {
    public static final int MAX = 200;
    private static final List<Rec> RECS = new ArrayList();
    private static volatile boolean sInstalled;

    static class Rec {
        int code;
        String method;

        /* renamed from: ms */
        long f270ms;
        String reqBody;
        String reqHeaders;
        String respBody;
        String respHeaders;
        long time;
        String url;

        Rec() {
        }
    }

    private NetHook() {
    }

    public static void install(Object obj) {
        if (obj == null || sInstalled) {
            return;
        }
        try {
            Class<?> cls = Class.forName("okhttp3.Interceptor");
            obj.getClass().getMethod("addInterceptor", cls).invoke(obj, Proxy.newProxyInstance(cls.getClassLoader(), new Class[]{cls}, new Handler()));
            sInstalled = true;
            Log.i("BOInject", "net hook installed");
        } catch (Throwable th) {
            Log.i("BOInject", "net hook install failed: " + th);
        }
    }

    static List<Rec> snapshot() {
        ArrayList arrayList;
        synchronized (RECS) {
            arrayList = new ArrayList(RECS);
        }
        return arrayList;
    }

    static void clear() {
        synchronized (RECS) {
            RECS.clear();
        }
    }

    static int count() {
        int size;
        synchronized (RECS) {
            size = RECS.size();
        }
        return size;
    }

    private static final class Handler implements InvocationHandler {
        private Handler() {
        }

        @Override // java.lang.reflect.InvocationHandler
        public Object invoke(Object obj, Method method, Object[] objArr) throws Throwable {
            String name = method.getName();
            if ("intercept".equals(name) && objArr != null && objArr.length == 1) {
                Object obj2 = objArr[0];
                Object call = NetHook.call(obj2, "request", new Object[0]);
                long currentTimeMillis = System.currentTimeMillis();
                Object callStrict = NetHook.callStrict(obj2, "proceed", call);
                try {
                    NetHook.add(call, callStrict, System.currentTimeMillis() - currentTimeMillis);
                } catch (Throwable th) {
                }
                return callStrict;
            }
            if ("toString".equals(name)) {
                return "BOInjectNet";
            }
            if ("hashCode".equals(name)) {
                return Integer.valueOf(System.identityHashCode(obj));
            }
            if ("equals".equals(name)) {
                return Boolean.valueOf(obj == (objArr != null ? objArr[0] : null));
            }
            return null;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static Object call(Object obj, String str, Object... objArr) {
        try {
            return callStrict(obj, str, objArr);
        } catch (Throwable th) {
            return null;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static Object callStrict(Object obj, String str, Object... objArr) throws Throwable {
        if (obj == null) {
            return null;
        }
        for (Method method : obj.getClass().getMethods()) {
            if (method.getName().equals(str) && method.getParameterTypes().length == objArr.length) {
                method.setAccessible(true);
                try {
                    return method.invoke(obj, objArr);
                } catch (InvocationTargetException e) {
                    if (e.getCause() != null) {
                        throw e.getCause();
                    }
                    throw e;
                }
            }
        }
        return null;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static void add(Object obj, Object obj2, long j) {
        Rec rec = new Rec();
        rec.time = System.currentTimeMillis();
        rec.f270ms = j;
        rec.url = str(call(obj, "url", new Object[0]));
        rec.method = str(call(obj, "method", new Object[0]));
        rec.reqHeaders = fix(str(call(obj, "headers", new Object[0])));
        rec.reqBody = bodyText(call(obj, "body", new Object[0]));
        rec.code = (int) num(call(obj2, "code", new Object[0]));
        rec.respHeaders = fix(str(call(obj2, "headers", new Object[0])));
        rec.respBody = peek(obj2);
        synchronized (RECS) {
            RECS.add(0, rec);
            while (RECS.size() > 200) {
                RECS.remove(RECS.size() - 1);
            }
        }
    }

    private static String bodyText(Object obj) {
        if (obj == null) {
            return "";
        }
        try {
            String name = obj.getClass().getName();
            long num = num(call(obj, "contentLength", new Object[0]));
            if (!name.contains("FormBody")) {
                if (num >= 0 && num <= 4096) {
                    Object newInstance = Class.forName("okio.Buffer").newInstance();
                    call(obj, "writeTo", newInstance);
                    String str = str(call(newInstance, "readUtf8", new Object[0]));
                    if (str != null) {
                        return str.length() > 4096 ? str.substring(0, 4096) + "…" : str;
                    }
                }
                return num >= 0 ? "<" + num + " bytes>" : "<stream>";
            }
            StringBuilder sb = new StringBuilder();
            int num2 = (int) num(call(obj, "size", new Object[0]));
            for (int i = 0; i < num2 && i < 50; i++) {
                Object call = call(obj, "name", Integer.valueOf(i));
                Object call2 = call(obj, ResTableEntry.NAME_value, Integer.valueOf(i));
                if (sb.length() > 0) {
                    sb.append(Typography.amp);
                }
                sb.append(call).append('=').append(call2);
            }
            return sb.toString();
        } catch (Throwable th) {
            return "<body?>";
        }
    }

    private static String peek(Object obj) {
        String str;
        try {
            Object call = call(obj, "peekBody", 65536L);
            if (call == null || (str = str(call(call, "string", new Object[0]))) == null) {
                return "";
            }
            return str.length() > 65536 ? str.substring(0, 65536) + "…" : str;
        } catch (Throwable th) {
            return "<response body unavailable>";
        }
    }

    private static String fix(String str) {
        return str == null ? "" : str;
    }

    private static String str(Object obj) {
        return obj == null ? "" : String.valueOf(obj);
    }

    private static long num(Object obj) {
        try {
            return obj instanceof Number ? ((Number) obj).longValue() : Long.parseLong(String.valueOf(obj));
        } catch (Throwable th) {
            return -1L;
        }
    }
}
