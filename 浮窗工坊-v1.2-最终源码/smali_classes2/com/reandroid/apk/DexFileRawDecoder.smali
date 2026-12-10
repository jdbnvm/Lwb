.class public Lcom/reandroid/apk/DexFileRawDecoder;
.super Ljava/lang/Object;
.source "DexFileRawDecoder.java"

# interfaces
.implements Lcom/reandroid/apk/DexDecoder;


# instance fields
.field private apkLogger:Lcom/reandroid/apk/APKLogger;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 23
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private logVerbose(Ljava/lang/String;)V
    .locals 0

    .line 38
    iget-object p0, p0, Lcom/reandroid/apk/DexFileRawDecoder;->apkLogger:Lcom/reandroid/apk/APKLogger;

    if-eqz p0, :cond_0

    .line 40
    invoke-interface {p0, p1}, Lcom/reandroid/apk/APKLogger;->logVerbose(Ljava/lang/String;)V

    :cond_0
    return-void
.end method


# virtual methods
.method public decodeDex(Lcom/reandroid/apk/DexFileInputSource;Ljava/io/File;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 28
    invoke-virtual {p1}, Lcom/reandroid/apk/DexFileInputSource;->getAlias()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/reandroid/apk/DexFileRawDecoder;->logVerbose(Ljava/lang/String;)V

    .line 29
    new-instance p0, Ljava/io/File;

    sget-object v0, Lcom/reandroid/apk/DexFileRawDecoder;->DEX_DIRECTORY_NAME:Ljava/lang/String;

    invoke-direct {p0, p2, v0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 30
    invoke-virtual {p1, p0}, Lcom/reandroid/apk/DexFileInputSource;->toFile(Ljava/io/File;)Ljava/io/File;

    move-result-object p0

    .line 31
    invoke-virtual {p1, p0}, Lcom/reandroid/apk/DexFileInputSource;->write(Ljava/io/File;)V

    return-void
.end method

.method public setApkLogger(Lcom/reandroid/apk/APKLogger;)V
    .locals 0

    .line 35
    iput-object p1, p0, Lcom/reandroid/apk/DexFileRawDecoder;->apkLogger:Lcom/reandroid/apk/APKLogger;

    return-void
.end method
