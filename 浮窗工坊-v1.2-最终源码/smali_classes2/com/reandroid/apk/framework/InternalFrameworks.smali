.class public Lcom/reandroid/apk/framework/InternalFrameworks;
.super Lcom/reandroid/apk/framework/FrameworkManager;
.source "InternalFrameworks.java"


# static fields
.field private static final ANDROID_PACKAGE:Ljava/lang/String; = "android"

.field private static final ANDROID_RESOURCE_DIRECTORY:Ljava/lang/String; = "/frameworks/android/"

.field private static final FRAMEWORK_EXTENSION:Ljava/lang/String; = ".apk"

.field private static final HIGHEST_AVAILABLE_VERSION:I = 0x24

.field public static final INSTANCE:Lcom/reandroid/apk/framework/InternalFrameworks;

.field private static final LOWEST_AVAILABLE_VERSION:I = 0x17


# instance fields
.field private resourcePaths:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 29
    new-instance v0, Lcom/reandroid/apk/framework/InternalFrameworks;

    invoke-direct {v0}, Lcom/reandroid/apk/framework/InternalFrameworks;-><init>()V

    sput-object v0, Lcom/reandroid/apk/framework/InternalFrameworks;->INSTANCE:Lcom/reandroid/apk/framework/InternalFrameworks;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 34
    invoke-direct {p0}, Lcom/reandroid/apk/framework/FrameworkManager;-><init>()V

    return-void
.end method

.method private static closeQuietly(Ljava/io/InputStream;)V
    .locals 0

    if-nez p0, :cond_0

    return-void

    .line 185
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-void
.end method

.method private getResourcePaths()Ljava/util/Map;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 126
    iget-object v0, p0, Lcom/reandroid/apk/framework/InternalFrameworks;->resourcePaths:Ljava/util/Map;

    if-eqz v0, :cond_0

    return-object v0

    .line 129
    :cond_0
    monitor-enter p0

    .line 130
    :try_start_0
    invoke-direct {p0}, Lcom/reandroid/apk/framework/InternalFrameworks;->scanAvailableResourcePaths()Ljava/util/Map;

    move-result-object v0

    iput-object v0, p0, Lcom/reandroid/apk/framework/InternalFrameworks;->resourcePaths:Ljava/util/Map;

    .line 131
    monitor-exit p0

    return-object v0

    .line 132
    :goto_0
    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0

    :catchall_0
    move-exception v0

    goto :goto_0
.end method

.method private static isAvailable(Ljava/lang/String;)Z
    .locals 1

    .line 173
    const-class v0, Lcom/reandroid/apk/framework/InternalFrameworks;

    invoke-virtual {v0, p0}, Ljava/lang/Class;->getResourceAsStream(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p0

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return p0

    .line 177
    :cond_0
    invoke-static {p0}, Lcom/reandroid/apk/framework/InternalFrameworks;->closeQuietly(Ljava/io/InputStream;)V

    const/4 p0, 0x1

    return p0
.end method

.method private loadResource(I)Lcom/reandroid/apk/FrameworkApk;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 135
    invoke-direct {p0}, Lcom/reandroid/apk/framework/InternalFrameworks;->getResourcePaths()Ljava/util/Map;

    move-result-object p0

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {p0, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    if-eqz p0, :cond_0

    .line 139
    invoke-static {p0}, Lcom/reandroid/apk/framework/InternalFrameworks;->toSimpleName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 140
    const-class v0, Lcom/reandroid/apk/AndroidFrameworks;

    invoke-virtual {v0, p0}, Ljava/lang/Class;->getResourceAsStream(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p0

    invoke-static {p1, p0}, Lcom/reandroid/apk/FrameworkApk;->loadApkBuffer(Ljava/lang/String;Ljava/io/InputStream;)Lcom/reandroid/apk/FrameworkApk;

    move-result-object p0

    return-object p0

    .line 137
    :cond_0
    new-instance p0, Ljava/io/IOException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "No resource found for version: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private scanAvailableResourcePaths()Ljava/util/Map;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 143
    new-instance p0, Ljava/util/HashMap;

    invoke-direct {p0}, Ljava/util/HashMap;-><init>()V

    const/16 v0, 0x24

    const/16 v1, 0x17

    :goto_0
    if-ge v1, v0, :cond_1

    .line 146
    invoke-static {v1}, Lcom/reandroid/apk/framework/InternalFrameworks;->toResourcePath(I)Ljava/lang/String;

    move-result-object v2

    .line 147
    invoke-static {v2}, Lcom/reandroid/apk/framework/InternalFrameworks;->isAvailable(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 150
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {p0, v3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v2, v1, 0x1

    if-ne v2, v0, :cond_0

    add-int/lit8 v0, v0, 0x1

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return-object p0
.end method

.method private static toResourcePath(I)Ljava/lang/String;
    .locals 2

    .line 190
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "/frameworks/android/android-"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, ".apk"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static toSimpleName(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    const/16 v0, 0x2f

    .line 158
    invoke-virtual {p0, v0}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v0

    if-gez v0, :cond_0

    .line 160
    sget-char v0, Ljava/io/File;->separatorChar:C

    invoke-virtual {p0, v0}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v0

    :cond_0
    if-lez v0, :cond_1

    add-int/lit8 v0, v0, 0x1

    .line 164
    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    :cond_1
    const/16 v0, 0x2e

    .line 166
    invoke-virtual {p0, v0}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v0

    if-ltz v0, :cond_2

    const/4 v1, 0x0

    .line 168
    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    :cond_2
    return-object p0
.end method


# virtual methods
.method public get(I)Lcom/reandroid/apk/FrameworkApk;
    .locals 0

    const/4 p0, 0x0

    return-object p0
.end method

.method public getBestMatch(I)Lcom/reandroid/apk/FrameworkApk;
    .locals 3

    .line 43
    invoke-virtual {p0, p1}, Lcom/reandroid/apk/framework/InternalFrameworks;->getNearestVersion(I)Ljava/lang/Integer;

    move-result-object p1

    if-nez p1, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 47
    :cond_0
    const-class v0, Lcom/reandroid/apk/AndroidFrameworks;

    monitor-enter v0

    .line 48
    :try_start_0
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    .line 49
    invoke-virtual {p0}, Lcom/reandroid/apk/framework/InternalFrameworks;->getCurrent()Lcom/reandroid/apk/FrameworkApk;

    move-result-object v1

    if-eqz v1, :cond_1

    .line 50
    invoke-virtual {v1}, Lcom/reandroid/apk/FrameworkApk;->getVersionCode()I

    move-result v2

    if-ne p1, v2, :cond_1

    .line 51
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v1

    .line 54
    :cond_1
    :try_start_1
    invoke-direct {p0, p1}, Lcom/reandroid/apk/framework/InternalFrameworks;->loadResource(I)Lcom/reandroid/apk/FrameworkApk;

    move-result-object p0
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :try_start_2
    monitor-exit v0

    return-object p0

    :catch_0
    move-exception p0

    .line 56
    new-instance p1, Ljava/lang/RuntimeException;

    invoke-direct {p1, p0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw p1

    .line 58
    :goto_0
    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw p0

    :catchall_0
    move-exception p0

    goto :goto_0
.end method

.method public getLatest()Lcom/reandroid/apk/FrameworkApk;
    .locals 4

    .line 62
    const-class v0, Lcom/reandroid/apk/AndroidFrameworks;

    monitor-enter v0

    .line 63
    :try_start_0
    invoke-virtual {p0}, Lcom/reandroid/apk/framework/InternalFrameworks;->getLatestVersion()Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    .line 64
    invoke-virtual {p0}, Lcom/reandroid/apk/framework/InternalFrameworks;->getCurrent()Lcom/reandroid/apk/FrameworkApk;

    move-result-object v2

    if-eqz v2, :cond_0

    .line 65
    invoke-virtual {v2}, Lcom/reandroid/apk/FrameworkApk;->getVersionCode()I

    move-result v3

    if-ne v1, v3, :cond_0

    .line 66
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v2

    .line 70
    :cond_0
    :try_start_1
    invoke-direct {p0, v1}, Lcom/reandroid/apk/framework/InternalFrameworks;->loadResource(I)Lcom/reandroid/apk/FrameworkApk;

    move-result-object v1
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-nez v2, :cond_1

    .line 75
    :try_start_2
    invoke-virtual {p0, v1}, Lcom/reandroid/apk/framework/InternalFrameworks;->setCurrent(Lcom/reandroid/apk/FrameworkApk;)V

    .line 77
    :cond_1
    monitor-exit v0

    return-object v1

    :catch_0
    move-exception p0

    .line 72
    new-instance v1, Ljava/lang/RuntimeException;

    invoke-direct {v1, p0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw v1

    .line 78
    :goto_0
    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw p0

    :catchall_0
    move-exception p0

    goto :goto_0
.end method

.method public getLatestVersion()Ljava/lang/Integer;
    .locals 2

    .line 112
    invoke-direct {p0}, Lcom/reandroid/apk/framework/InternalFrameworks;->getResourcePaths()Ljava/util/Map;

    move-result-object p0

    .line 114
    invoke-interface {p0}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    const/4 v0, 0x0

    :cond_0
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    if-eqz v0, :cond_1

    if-le v1, v0, :cond_0

    :cond_1
    move v0, v1

    goto :goto_0

    .line 123
    :cond_2
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0
.end method

.method public getNearestVersion(I)Ljava/lang/Integer;
    .locals 5

    .line 82
    invoke-direct {p0}, Lcom/reandroid/apk/framework/InternalFrameworks;->getResourcePaths()Ljava/util/Map;

    move-result-object p0

    .line 83
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {p0, v0}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 84
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    .line 89
    :cond_0
    invoke-interface {p0}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    const/4 v0, 0x0

    move v1, v0

    move v2, v1

    :cond_1
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_6

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    if-nez v1, :cond_2

    shl-int/lit8 v0, p1, 0x1

    add-int/lit16 v2, v0, 0x3e8

    move v0, v3

    move v1, v0

    goto :goto_0

    :cond_2
    if-le v3, v1, :cond_3

    move v1, v3

    :cond_3
    sub-int v4, v3, p1

    if-gez v4, :cond_4

    neg-int v4, v4

    :cond_4
    if-lt v4, v2, :cond_5

    if-ne v4, v2, :cond_1

    if-le v3, v0, :cond_1

    :cond_5
    move v0, v3

    move v2, v4

    goto :goto_0

    .line 108
    :cond_6
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0
.end method
