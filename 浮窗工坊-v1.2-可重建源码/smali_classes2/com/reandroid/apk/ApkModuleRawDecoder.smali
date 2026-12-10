.class public Lcom/reandroid/apk/ApkModuleRawDecoder;
.super Lcom/reandroid/apk/ApkModuleDecoder;
.source "ApkModuleRawDecoder.java"


# direct methods
.method public constructor <init>(Lcom/reandroid/apk/ApkModule;)V
    .locals 0

    .line 27
    invoke-direct {p0, p1}, Lcom/reandroid/apk/ApkModuleDecoder;-><init>(Lcom/reandroid/apk/ApkModule;)V

    const/4 p0, 0x0

    .line 28
    invoke-virtual {p1, p0}, Lcom/reandroid/apk/ApkModule;->setLoadDefaultFramework(Z)V

    return-void
.end method


# virtual methods
.method decodeAndroidManifest(Ljava/io/File;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 47
    invoke-virtual {p0}, Lcom/reandroid/apk/ApkModuleRawDecoder;->getApkModule()Lcom/reandroid/apk/ApkModule;

    move-result-object v0

    .line 48
    invoke-virtual {v0}, Lcom/reandroid/apk/ApkModule;->discardManifestChanges()V

    .line 49
    invoke-virtual {v0}, Lcom/reandroid/apk/ApkModule;->getManifestOriginalSource()Lcom/reandroid/archive/InputSource;

    move-result-object v0

    if-nez v0, :cond_0

    .line 51
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "File NOT found: "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v0, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->FILE_NAME:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/apk/ApkModuleRawDecoder;->logMessage(Ljava/lang/String;)V

    return-void

    .line 53
    :cond_0
    new-instance v1, Ljava/io/File;

    sget-object v2, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->FILE_NAME_BIN:Ljava/lang/String;

    invoke-direct {v1, p1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 54
    invoke-virtual {v0, v1}, Lcom/reandroid/archive/InputSource;->write(Ljava/io/File;)V

    .line 55
    sget-object p1, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->FILE_NAME:Ljava/lang/String;

    invoke-virtual {p0, p1}, Lcom/reandroid/apk/ApkModuleRawDecoder;->addDecodedPath(Ljava/lang/String;)V

    return-void
.end method

.method public decodeResourceTable(Ljava/io/File;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 33
    invoke-virtual {p0}, Lcom/reandroid/apk/ApkModuleRawDecoder;->getApkModule()Lcom/reandroid/apk/ApkModule;

    move-result-object v0

    .line 34
    invoke-virtual {v0}, Lcom/reandroid/apk/ApkModule;->discardTableBlockChanges()V

    .line 35
    invoke-virtual {v0}, Lcom/reandroid/apk/ApkModule;->getTableOriginalSource()Lcom/reandroid/archive/InputSource;

    move-result-object v0

    if-nez v0, :cond_0

    .line 37
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "File NOT found: "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v0, Lcom/reandroid/arsc/chunk/TableBlock;->FILE_NAME:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/apk/ApkModuleRawDecoder;->logMessage(Ljava/lang/String;)V

    return-void

    .line 39
    :cond_0
    new-instance v1, Ljava/io/File;

    sget-object v2, Lcom/reandroid/arsc/chunk/TableBlock;->FILE_NAME:Ljava/lang/String;

    invoke-direct {v1, p1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 40
    invoke-virtual {v0, v1}, Lcom/reandroid/archive/InputSource;->write(Ljava/io/File;)V

    .line 41
    sget-object p1, Lcom/reandroid/arsc/chunk/TableBlock;->FILE_NAME:Ljava/lang/String;

    invoke-virtual {p0, p1}, Lcom/reandroid/apk/ApkModuleRawDecoder;->addDecodedPath(Ljava/lang/String;)V

    return-void
.end method
