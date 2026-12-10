package com.inject;

import android.app.Activity;
import android.app.ActivityManager;
import android.app.Application;
import android.content.Context;
import android.content.Intent;
import android.net.Uri;
import android.os.Build;
import android.os.Bundle;
import android.os.Handler;
import android.os.Looper;
import android.os.Process;
import android.provider.Settings;
import android.util.Log;
import java.lang.ref.WeakReference;

/* loaded from: assets/payload.dex */
final class OverlayHost {
    private static final int MAX_ATTEMPTS = 120;
    private static final int POLL_MS = 700;
    private static final int RETRY_MS = 1500;
    private static final String TAG = "BOInject";
    private static WeakReference<Activity> sActivity;
    private static Context sApp;
    private static boolean sAppVisible;
    private static int sAttempts;
    private static Config sCfg;
    private static FileWindow sFiles;
    private static Handler sHandler;
    private static ImageWindow sImage;
    private static ToolMenuWindow sMenu;
    private static NetWindow sNet;
    private static OverlayPanel sPanel;
    private static boolean sPermRequested;
    private static SettingsWindow sSettings;
    private static boolean sStarted;
    private static ToolWindow sTool;
    private static boolean sUserHidden;

    OverlayHost() {
    }

    static void start(Context context) {
        if (sStarted) {
            Log.i(TAG, "already started");
            return;
        }
        sStarted = true;
        if (context.getApplicationContext() != null) {
            context = context.getApplicationContext();
        }
        sApp = context;
        sHandler = new Handler(Looper.getMainLooper());
        sCfg = Config.read(sApp);
        BoSettings.load(sApp);
        Log.i(TAG, "start mode=" + sCfg.mode + " canDraw=" + canDraw(sApp));
        registerLifecycle();
        if (sCfg.mode == 0) {
            sHandler.post(new Runnable() { // from class: com.inject.OverlayHost.1
                @Override // java.lang.Runnable
                public void run() {
                    OverlayHost.attachWhenAllowed();
                }
            });
        }
    }

    static boolean canDraw(Context context) {
        if (Build.VERSION.SDK_INT >= 23) {
            try {
                return Settings.canDrawOverlays(context);
            } catch (Throwable th) {
                return false;
            }
        }
        return true;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static void maybeRequestOverlayPermission() {
        if (sPermRequested || canDraw(sApp)) {
            return;
        }
        sPermRequested = true;
        try {
            Intent intent = new Intent("android.settings.action.MANAGE_OVERLAY_PERMISSION", Uri.parse("package:" + sApp.getPackageName()));
            intent.addFlags(268435456);
            sApp.startActivity(intent);
            Log.i(TAG, "auto request overlay permission");
        } catch (Throwable th) {
            Log.e(TAG, "auto request failed", th);
            try {
                sApp.startActivity(new Intent("android.settings.action.MANAGE_OVERLAY_PERMISSION").addFlags(268435456));
            } catch (Throwable th2) {
                Log.e(TAG, "auto request fallback failed", th2);
            }
        }
    }

    private static void registerLifecycle() {
        Application applicationAsApplication = asApplication(sApp);
        if (applicationAsApplication == null) {
            Log.i(TAG, "no Application, fallback");
            if (sCfg.mode == 1) {
                startImportancePoll();
                return;
            }
            return;
        }
        try {
            applicationAsApplication.registerActivityLifecycleCallbacks(new Application.ActivityLifecycleCallbacks() { // from class: com.inject.OverlayHost.2
                @Override // android.app.Application.ActivityLifecycleCallbacks
                public void onActivityCreated(Activity activity, Bundle bundle) {
                }

                @Override // android.app.Application.ActivityLifecycleCallbacks
                public void onActivityStarted(Activity activity) {
                }

                @Override // android.app.Application.ActivityLifecycleCallbacks
                public void onActivityResumed(Activity activity) {
                    Log.i(OverlayHost.TAG, "resumed " + activity.getClass().getName());
                    WeakReference unused = OverlayHost.sActivity = new WeakReference(activity);
                    boolean unused2 = OverlayHost.sAppVisible = true;
                    OverlayHost.maybeRequestOverlayPermission();
                    OverlayHost.attachWhenAllowed();
                }

                @Override // android.app.Application.ActivityLifecycleCallbacks
                public void onActivityPaused(Activity activity) {
                    boolean unused = OverlayHost.sAppVisible = false;
                    if (OverlayHost.sCfg.mode == 1) {
                        Log.i(OverlayHost.TAG, "paused, hide");
                        OverlayHost.hidePanel();
                    }
                }

                @Override // android.app.Application.ActivityLifecycleCallbacks
                public void onActivityStopped(Activity activity) {
                }

                @Override // android.app.Application.ActivityLifecycleCallbacks
                public void onActivitySaveInstanceState(Activity activity, Bundle bundle) {
                }

                @Override // android.app.Application.ActivityLifecycleCallbacks
                public void onActivityDestroyed(Activity activity) {
                }
            });
            Log.i(TAG, "lifecycle callbacks registered");
        } catch (Throwable th) {
            Log.e(TAG, "register lifecycle failed", th);
            if (sCfg.mode == 1) {
                startImportancePoll();
            }
        }
    }

    private static Application asApplication(Context context) {
        try {
            Context applicationContext = context.getApplicationContext();
            if (applicationContext instanceof Application) {
                return (Application) applicationContext;
            }
            if (context instanceof Application) {
                return (Application) context;
            }
            return null;
        } catch (Throwable th) {
            return null;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static void attachWhenAllowed() {
        if (sUserHidden) {
            return;
        }
        if (sTool == null || !sTool.isShown()) {
            if (sImage == null || !sImage.isShown()) {
                if (sMenu == null || !sMenu.isShown()) {
                    if (sNet == null || !sNet.isShown()) {
                        if (sFiles == null || !sFiles.isShown()) {
                            if (sSettings == null || !sSettings.isShown()) {
                                if (sCfg.mode != 1 || sAppVisible) {
                                    if (sPanel == null || !sPanel.isShown()) {
                                        if (!canDraw(sApp)) {
                                            if (sAttempts < 120) {
                                                if (sAttempts % 20 == 0) {
                                                    Log.i(TAG, "waiting overlay permission, attempts=" + sAttempts);
                                                }
                                                sAttempts++;
                                                sHandler.postDelayed(new Runnable() { // from class: com.inject.OverlayHost.3
                                                    @Override // java.lang.Runnable
                                                    public void run() {
                                                        OverlayHost.attachWhenAllowed();
                                                    }
                                                }, 1500L);
                                                return;
                                            }
                                            return;
                                        }
                                        try {
                                            if (sPanel == null) {
                                                sPanel = new OverlayPanel(sApp);
                                            }
                                            sPanel.show();
                                            Log.i(TAG, "overlay shown");
                                        } catch (Throwable th) {
                                            Log.e(TAG, "show failed", th);
                                            sHandler.postDelayed(new Runnable() { // from class: com.inject.OverlayHost.4
                                                @Override // java.lang.Runnable
                                                public void run() {
                                                    OverlayHost.attachWhenAllowed();
                                                }
                                            }, 600L);
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
    }

    private static void startImportancePoll() {
        sHandler.post(new Runnable() { // from class: com.inject.OverlayHost.5
            @Override // java.lang.Runnable
            public void run() {
                boolean zSelfProcessVisible = OverlayHost.selfProcessVisible();
                if (zSelfProcessVisible != OverlayHost.sAppVisible) {
                    boolean unused = OverlayHost.sAppVisible = zSelfProcessVisible;
                    if (zSelfProcessVisible) {
                        OverlayHost.attachWhenAllowed();
                    } else {
                        OverlayHost.hidePanel();
                    }
                }
                OverlayHost.sHandler.postDelayed(this, 700L);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static boolean selfProcessVisible() {
        ActivityManager activityManager;
        try {
            activityManager = (ActivityManager) sApp.getSystemService("activity");
        } catch (Throwable th) {
            Log.i(TAG, "importance: " + th);
        }
        if (activityManager == null) {
            return false;
        }
        for (ActivityManager.RunningAppProcessInfo runningAppProcessInfo : activityManager.getRunningAppProcesses()) {
            if (runningAppProcessInfo.pid == Process.myPid()) {
                return runningAppProcessInfo.importance <= 200;
            }
        }
        return false;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static void hidePanel() {
        if (sPanel != null) {
            try {
                sPanel.hide();
            } catch (Throwable th) {
                Log.i(TAG, "hide: " + th);
            }
        }
    }

    static void openMenu() {
        try {
            if (sMenu == null) {
                sMenu = new ToolMenuWindow(sApp);
            }
            sMenu.show();
            if (!sMenu.isShown() || sPanel == null) {
                return;
            }
            sPanel.hide();
        } catch (Throwable th) {
            Log.e(TAG, "open menu failed", th);
        }
    }

    static void openSettings() {
        try {
            if (sSettings == null) {
                sSettings = new SettingsWindow(sApp);
            }
            sSettings.show();
            if (!sSettings.isShown() || sPanel == null) {
                return;
            }
            sPanel.hide();
        } catch (Throwable th) {
            Log.e(TAG, "open settings failed", th);
        }
    }

    static void closeSettings() {
        try {
            if (sSettings != null) {
                sSettings.hide();
            }
        } catch (Throwable th) {
            Log.i(TAG, "close settings: " + th);
        }
        if (sCfg != null) {
            attachWhenAllowed();
        }
    }

    static void applySettings() {
        boolean z = sSettings != null && sSettings.isShown();
        try {
            if (sPanel != null) {
                sPanel.hide();
                sPanel = null;
            }
            if (sMenu != null) {
                sMenu.hide();
                sMenu = null;
            }
            if (sTool != null) {
                sTool.hide();
                sTool = null;
            }
            if (sImage != null) {
                sImage.hide();
                sImage = null;
            }
            if (sNet != null) {
                sNet.hide();
                sNet = null;
            }
            if (sFiles != null) {
                sFiles.hide();
                sFiles = null;
            }
            if (sSettings != null) {
                sSettings.hide();
                sSettings = null;
            }
        } catch (Throwable th) {
            Log.i(TAG, "applySettings: " + th);
        }
        sAttempts = 0;
        if (z) {
            openSettings();
        }
        if (sCfg != null) {
            attachWhenAllowed();
        }
    }

    static void openFiles() {
        try {
            if (sFiles == null) {
                sFiles = new FileWindow(sApp);
            }
            sFiles.show();
            if (!sFiles.isShown() || sPanel == null) {
                return;
            }
            sPanel.hide();
        } catch (Throwable th) {
            Log.e(TAG, "open files failed", th);
        }
    }

    static void closeFiles() {
        try {
            if (sFiles != null) {
                sFiles.hide();
            }
        } catch (Throwable th) {
            Log.i(TAG, "close files: " + th);
        }
        if (sCfg != null) {
            attachWhenAllowed();
        }
    }

    static void openNet() {
        try {
            if (sNet == null) {
                sNet = new NetWindow(sApp);
            }
            sNet.show();
            if (!sNet.isShown() || sPanel == null) {
                return;
            }
            sPanel.hide();
        } catch (Throwable th) {
            Log.e(TAG, "open net failed", th);
        }
    }

    static void closeNet() {
        try {
            if (sNet != null) {
                sNet.hide();
            }
        } catch (Throwable th) {
            Log.i(TAG, "close net: " + th);
        }
        if (sCfg != null) {
            attachWhenAllowed();
        }
    }

    static void closeMenu() {
        try {
            if (sMenu != null) {
                sMenu.hide();
            }
        } catch (Throwable th) {
            Log.i(TAG, "close menu: " + th);
        }
        if (sCfg != null) {
            attachWhenAllowed();
        }
    }

    static void openTool() {
        try {
            if (sTool == null) {
                sTool = new ToolWindow(sApp);
            }
            sTool.show();
            if (sTool.isShown() && sPanel != null) {
                sPanel.hide();
            }
        } catch (Throwable th) {
            Log.e(TAG, "open tool failed", th);
        }
    }

    static void openImage() {
        try {
            if (sImage == null) {
                sImage = new ImageWindow(sApp);
            }
            sImage.show();
            if (!sImage.isShown() || sPanel == null) {
                return;
            }
            sPanel.hide();
        } catch (Throwable th) {
            Log.e(TAG, "open image failed", th);
        }
    }

    static void closeImage() {
        try {
            if (sImage != null) {
                sImage.hide();
            }
        } catch (Throwable th) {
            Log.i(TAG, "close image: " + th);
        }
        if (sCfg != null) {
            attachWhenAllowed();
        }
    }

    static void closeTool() {
        try {
            if (sTool != null) {
                sTool.hide();
            }
        } catch (Throwable th) {
            Log.i(TAG, "close tool: " + th);
        }
        if (sCfg != null) {
            attachWhenAllowed();
        }
    }

    static Activity currentActivity() {
        if (sActivity == null) {
            return null;
        }
        return sActivity.get();
    }

    static void onUserHidden() {
        sUserHidden = true;
        sPanel = null;
        Log.i(TAG, "hidden by user");
    }
}
