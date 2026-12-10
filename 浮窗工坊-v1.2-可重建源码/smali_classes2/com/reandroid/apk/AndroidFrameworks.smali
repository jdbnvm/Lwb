.class public Lcom/reandroid/apk/AndroidFrameworks;
.super Ljava/lang/Object;
.source "AndroidFrameworks.java"


# static fields
.field private static frameworkManager:Lcom/reandroid/apk/framework/FrameworkManager;

.field private static mCurrent:Lcom/reandroid/apk/FrameworkApk;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 21
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getBestMatch(I)Lcom/reandroid/apk/FrameworkApk;
    .locals 1

    .line 46
    invoke-static {}, Lcom/reandroid/apk/AndroidFrameworks;->getFrameworkManager()Lcom/reandroid/apk/framework/FrameworkManager;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/reandroid/apk/framework/FrameworkManager;->getBestMatch(I)Lcom/reandroid/apk/FrameworkApk;

    move-result-object p0

    return-object p0
.end method

.method public static getCurrent()Lcom/reandroid/apk/FrameworkApk;
    .locals 3

    .line 32
    sget-object v0, Lcom/reandroid/apk/AndroidFrameworks;->mCurrent:Lcom/reandroid/apk/FrameworkApk;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return-object v1

    .line 36
    :cond_0
    invoke-virtual {v0}, Lcom/reandroid/apk/FrameworkApk;->isDestroyed()Z

    move-result v2

    if-eqz v2, :cond_1

    .line 37
    sput-object v1, Lcom/reandroid/apk/AndroidFrameworks;->mCurrent:Lcom/reandroid/apk/FrameworkApk;

    return-object v1

    :cond_1
    return-object v0
.end method

.method public static getFrameworkManager()Lcom/reandroid/apk/framework/FrameworkManager;
    .locals 2

    .line 49
    const-class v0, Lcom/reandroid/apk/AndroidFrameworks;

    monitor-enter v0

    .line 50
    :try_start_0
    sget-object v1, Lcom/reandroid/apk/AndroidFrameworks;->frameworkManager:Lcom/reandroid/apk/framework/FrameworkManager;

    if-nez v1, :cond_0

    .line 52
    sget-object v1, Lcom/reandroid/apk/framework/InternalFrameworks;->INSTANCE:Lcom/reandroid/apk/framework/InternalFrameworks;

    .line 53
    sput-object v1, Lcom/reandroid/apk/AndroidFrameworks;->frameworkManager:Lcom/reandroid/apk/framework/FrameworkManager;

    .line 55
    :cond_0
    monitor-exit v0

    return-object v1

    .line 56
    :goto_0
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1

    :catchall_0
    move-exception v1

    goto :goto_0
.end method

.method public static getLatest()Lcom/reandroid/apk/FrameworkApk;
    .locals 1

    .line 43
    invoke-static {}, Lcom/reandroid/apk/AndroidFrameworks;->getFrameworkManager()Lcom/reandroid/apk/framework/FrameworkManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/reandroid/apk/framework/FrameworkManager;->getLatest()Lcom/reandroid/apk/FrameworkApk;

    move-result-object v0

    return-object v0
.end method

.method public static setCurrent(Lcom/reandroid/apk/FrameworkApk;)V
    .locals 1

    .line 27
    const-class v0, Lcom/reandroid/apk/AndroidFrameworks;

    monitor-enter v0

    .line 28
    :try_start_0
    sput-object p0, Lcom/reandroid/apk/AndroidFrameworks;->mCurrent:Lcom/reandroid/apk/FrameworkApk;

    .line 29
    monitor-exit v0

    return-void

    :goto_0
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0

    :catchall_0
    move-exception p0

    goto :goto_0
.end method

.method public static setFrameworkManager(Lcom/reandroid/apk/framework/FrameworkManager;)V
    .locals 1

    .line 59
    const-class v0, Lcom/reandroid/apk/AndroidFrameworks;

    monitor-enter v0

    .line 60
    :try_start_0
    sput-object p0, Lcom/reandroid/apk/AndroidFrameworks;->frameworkManager:Lcom/reandroid/apk/framework/FrameworkManager;

    .line 61
    monitor-exit v0

    return-void

    :goto_0
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0

    :catchall_0
    move-exception p0

    goto :goto_0
.end method
