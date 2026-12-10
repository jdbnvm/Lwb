.class public abstract Lcom/reandroid/apk/framework/FrameworkManager;
.super Ljava/lang/Object;
.source "FrameworkManager.java"


# instance fields
.field private mCurrent:Lcom/reandroid/apk/FrameworkApk;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 23
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public abstract get(I)Lcom/reandroid/apk/FrameworkApk;
.end method

.method public abstract getBestMatch(I)Lcom/reandroid/apk/FrameworkApk;
.end method

.method public getCurrent()Lcom/reandroid/apk/FrameworkApk;
    .locals 3

    .line 37
    monitor-enter p0

    .line 38
    :try_start_0
    iget-object v0, p0, Lcom/reandroid/apk/framework/FrameworkManager;->mCurrent:Lcom/reandroid/apk/FrameworkApk;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 40
    monitor-exit p0

    return-object v1

    .line 42
    :cond_0
    invoke-virtual {v0}, Lcom/reandroid/apk/FrameworkApk;->isDestroyed()Z

    move-result v2

    if-eqz v2, :cond_1

    .line 43
    iput-object v1, p0, Lcom/reandroid/apk/framework/FrameworkManager;->mCurrent:Lcom/reandroid/apk/FrameworkApk;

    .line 44
    monitor-exit p0

    return-object v1

    .line 46
    :cond_1
    monitor-exit p0

    return-object v0

    .line 47
    :goto_0
    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0

    :catchall_0
    move-exception v0

    goto :goto_0
.end method

.method public abstract getLatest()Lcom/reandroid/apk/FrameworkApk;
.end method

.method public abstract getLatestVersion()Ljava/lang/Integer;
.end method

.method public abstract getNearestVersion(I)Ljava/lang/Integer;
.end method

.method public setCurrent(Lcom/reandroid/apk/FrameworkApk;)V
    .locals 0

    .line 32
    monitor-enter p0

    .line 33
    :try_start_0
    iput-object p1, p0, Lcom/reandroid/apk/framework/FrameworkManager;->mCurrent:Lcom/reandroid/apk/FrameworkApk;

    .line 34
    monitor-exit p0

    return-void

    :goto_0
    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1

    :catchall_0
    move-exception p1

    goto :goto_0
.end method
