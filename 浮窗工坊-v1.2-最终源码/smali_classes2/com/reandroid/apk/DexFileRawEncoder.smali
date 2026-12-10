.class public Lcom/reandroid/apk/DexFileRawEncoder;
.super Ljava/lang/Object;
.source "DexFileRawEncoder.java"

# interfaces
.implements Lcom/reandroid/apk/DexEncoder;


# instance fields
.field private apkLogger:Lcom/reandroid/apk/APKLogger;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 29
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public buildDexFiles(Lcom/reandroid/apk/ApkModuleEncoder;Ljava/io/File;)Ljava/util/List;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/apk/ApkModuleEncoder;",
            "Ljava/io/File;",
            ")",
            "Ljava/util/List<",
            "Lcom/reandroid/archive/InputSource;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 34
    new-instance p1, Ljava/io/File;

    sget-object v0, Lcom/reandroid/apk/DexFileInputSource;->DEX_DIRECTORY_NAME:Ljava/lang/String;

    invoke-direct {p1, p2, v0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 36
    invoke-virtual {p1}, Ljava/io/File;->isDirectory()Z

    move-result p2

    if-nez p2, :cond_0

    .line 37
    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    return-object p0

    .line 39
    :cond_0
    invoke-static {p1}, Lcom/reandroid/apk/DexFileInputSource;->listDexFiles(Ljava/io/File;)Ljava/util/List;

    move-result-object p2

    .line 40
    new-instance v0, Ljava/util/ArrayList;

    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    .line 41
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v1

    if-nez v1, :cond_1

    .line 42
    new-instance p2, Ljava/lang/StringBuilder;

    const-string v1, "WARN: No dex files found on: "

    invoke-direct {p2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/apk/DexFileRawEncoder;->logMessage(Ljava/lang/String;)V

    return-object v0

    .line 45
    :cond_1
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_2

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/io/File;

    .line 46
    invoke-virtual {p2}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v1

    .line 47
    new-instance v2, Lcom/reandroid/archive/FileInputSource;

    invoke-direct {v2, p2, v1}, Lcom/reandroid/archive/FileInputSource;-><init>(Ljava/io/File;Ljava/lang/String;)V

    const/4 p2, 0x0

    .line 48
    invoke-virtual {v2, p2}, Lcom/reandroid/archive/FileInputSource;->setMethod(I)V

    .line 49
    new-instance v3, Lcom/reandroid/apk/DexFileInputSource;

    invoke-direct {v3, v1, v2}, Lcom/reandroid/apk/DexFileInputSource;-><init>(Ljava/lang/String;Lcom/reandroid/archive/InputSource;)V

    .line 50
    invoke-virtual {v3, p2}, Lcom/reandroid/apk/DexFileInputSource;->setMethod(I)V

    .line 51
    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 52
    invoke-virtual {p0, v1}, Lcom/reandroid/apk/DexFileRawEncoder;->logVerbose(Ljava/lang/String;)V

    goto :goto_0

    :cond_2
    return-object v0
.end method

.method getApkLogger()Lcom/reandroid/apk/APKLogger;
    .locals 0

    .line 61
    iget-object p0, p0, Lcom/reandroid/apk/DexFileRawEncoder;->apkLogger:Lcom/reandroid/apk/APKLogger;

    return-object p0
.end method

.method logError(Ljava/lang/String;Ljava/lang/Throwable;)V
    .locals 0

    .line 70
    iget-object p0, p0, Lcom/reandroid/apk/DexFileRawEncoder;->apkLogger:Lcom/reandroid/apk/APKLogger;

    if-eqz p0, :cond_1

    if-nez p1, :cond_0

    if-eqz p2, :cond_1

    .line 74
    :cond_0
    invoke-interface {p0, p1, p2}, Lcom/reandroid/apk/APKLogger;->logError(Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_1
    return-void
.end method

.method logMessage(Ljava/lang/String;)V
    .locals 0

    .line 64
    iget-object p0, p0, Lcom/reandroid/apk/DexFileRawEncoder;->apkLogger:Lcom/reandroid/apk/APKLogger;

    if-eqz p0, :cond_0

    .line 66
    invoke-interface {p0, p1}, Lcom/reandroid/apk/APKLogger;->logMessage(Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method logVerbose(Ljava/lang/String;)V
    .locals 0

    .line 77
    iget-object p0, p0, Lcom/reandroid/apk/DexFileRawEncoder;->apkLogger:Lcom/reandroid/apk/APKLogger;

    if-eqz p0, :cond_0

    .line 79
    invoke-interface {p0, p1}, Lcom/reandroid/apk/APKLogger;->logVerbose(Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public setApkLogger(Lcom/reandroid/apk/APKLogger;)V
    .locals 0

    .line 58
    iput-object p1, p0, Lcom/reandroid/apk/DexFileRawEncoder;->apkLogger:Lcom/reandroid/apk/APKLogger;

    return-void
.end method
