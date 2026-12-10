.class public Lcom/reandroid/apk/ApkModuleJsonDecoder;
.super Lcom/reandroid/apk/ApkModuleDecoder;


# instance fields
.field private final splitTypes:Z


# direct methods
.method public constructor <init>(Lcom/reandroid/apk/ApkModule;)V
    .locals 1

    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Lcom/reandroid/apk/ApkModuleJsonDecoder;-><init>(Lcom/reandroid/apk/ApkModule;Z)V

    return-void
.end method

.method public constructor <init>(Lcom/reandroid/apk/ApkModule;Z)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/reandroid/apk/ApkModuleDecoder;-><init>(Lcom/reandroid/apk/ApkModule;)V

    iput-boolean p2, p0, Lcom/reandroid/apk/ApkModuleJsonDecoder;->splitTypes:Z

    return-void
.end method

.method private decodeResFile(Ljava/io/File;Lcom/reandroid/apk/ResFile;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p2}, Lcom/reandroid/apk/ResFile;->isBinaryXml()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-direct {p0, p1, p2}, Lcom/reandroid/apk/ApkModuleJsonDecoder;->decodeResFileXml(Ljava/io/File;Lcom/reandroid/apk/ResFile;)V

    :cond_0
    return-void
.end method

.method private decodeResFileXml(Ljava/io/File;Lcom/reandroid/apk/ResFile;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p2}, Lcom/reandroid/apk/ResFile;->getInputSource()Lcom/reandroid/archive/InputSource;

    move-result-object p2

    invoke-virtual {p2}, Lcom/reandroid/archive/InputSource;->getAlias()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/reandroid/apk/ApkModuleJsonDecoder;->logVerbose(Ljava/lang/String;)V

    invoke-direct {p0, p1, v0}, Lcom/reandroid/apk/ApkModuleJsonDecoder;->toResJson(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object p1

    new-instance v1, Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;

    invoke-direct {v1}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;-><init>()V

    invoke-virtual {p2}, Lcom/reandroid/archive/InputSource;->openStream()Ljava/io/InputStream;

    move-result-object p2

    invoke-virtual {v1, p2}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;->readBytes(Ljava/io/InputStream;)V

    invoke-virtual {v1}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;->toJson()Lcom/reandroid/json/JSONObject;

    move-result-object p2

    invoke-virtual {p2, p1}, Lcom/reandroid/json/JSONObject;->write(Ljava/io/File;)V

    invoke-virtual {p0, v0}, Lcom/reandroid/apk/ApkModuleJsonDecoder;->addDecodedPath(Ljava/lang/String;)V

    return-void
.end method

.method private decodeResFiles(Ljava/io/File;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p0}, Lcom/reandroid/apk/ApkModuleJsonDecoder;->getApkModule()Lcom/reandroid/apk/ApkModule;

    move-result-object v0

    const-string v1, "Decoding res files ..."

    invoke-virtual {p0, v1}, Lcom/reandroid/apk/ApkModuleJsonDecoder;->logMessage(Ljava/lang/String;)V

    invoke-virtual {v0}, Lcom/reandroid/apk/ApkModule;->listResFiles()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/reandroid/apk/ResFile;

    invoke-direct {p0, p1, v1}, Lcom/reandroid/apk/ApkModuleJsonDecoder;->decodeResFile(Ljava/io/File;Lcom/reandroid/apk/ResFile;)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method private decodeTable(Ljava/io/File;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-boolean v0, p0, Lcom/reandroid/apk/ApkModuleJsonDecoder;->splitTypes:Z

    if-nez v0, :cond_0

    invoke-direct {p0, p1}, Lcom/reandroid/apk/ApkModuleJsonDecoder;->writeTableSingle(Ljava/io/File;)V

    return-void

    :cond_0
    invoke-direct {p0, p1}, Lcom/reandroid/apk/ApkModuleJsonDecoder;->writeTableSplit(Ljava/io/File;)V

    return-void
.end method

.method private toResJson(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;
    .locals 1

    new-instance p0, Ljava/io/File;

    sget-object v0, Lcom/reandroid/arsc/chunk/TableBlock;->RES_JSON_DIRECTORY_NAME:Ljava/lang/String;

    invoke-direct {p0, p1, v0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, ".json"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/16 p2, 0x2f

    sget-char v0, Ljava/io/File;->separatorChar:C

    invoke-virtual {p1, p2, v0}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object p1

    new-instance p2, Ljava/io/File;

    invoke-direct {p2, p0, p1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object p2
.end method

.method private writeTableSingle(Ljava/io/File;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p0}, Lcom/reandroid/apk/ApkModuleJsonDecoder;->getApkModule()Lcom/reandroid/apk/ApkModule;

    move-result-object v0

    invoke-virtual {v0}, Lcom/reandroid/apk/ApkModule;->hasTableBlock()Z

    move-result v1

    if-nez v1, :cond_0

    return-void

    :cond_0
    invoke-virtual {v0}, Lcom/reandroid/apk/ApkModule;->getTableBlock()Lcom/reandroid/arsc/chunk/TableBlock;

    move-result-object v0

    new-instance v1, Ljava/io/File;

    sget-object v2, Lcom/reandroid/arsc/chunk/TableBlock;->DIRECTORY_NAME:Ljava/lang/String;

    invoke-direct {v1, p1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    new-instance p1, Ljava/io/File;

    sget-object v2, Lcom/reandroid/arsc/chunk/TableBlock;->FILE_NAME_JSON:Ljava/lang/String;

    invoke-direct {p1, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v0}, Lcom/reandroid/arsc/chunk/TableBlock;->toJson()Lcom/reandroid/json/JSONObject;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/reandroid/json/JSONObject;->write(Ljava/io/File;)V

    sget-object p1, Lcom/reandroid/arsc/chunk/TableBlock;->FILE_NAME:Ljava/lang/String;

    invoke-virtual {p0, p1}, Lcom/reandroid/apk/ApkModuleJsonDecoder;->addDecodedPath(Ljava/lang/String;)V

    return-void
.end method

.method private writeTableSplit(Ljava/io/File;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p0}, Lcom/reandroid/apk/ApkModuleJsonDecoder;->getApkModule()Lcom/reandroid/apk/ApkModule;

    move-result-object v0

    invoke-virtual {v0}, Lcom/reandroid/apk/ApkModule;->hasTableBlock()Z

    move-result v1

    if-nez v1, :cond_0

    return-void

    :cond_0
    invoke-virtual {v0}, Lcom/reandroid/apk/ApkModule;->getTableBlock()Lcom/reandroid/arsc/chunk/TableBlock;

    move-result-object v0

    new-instance v1, Ljava/io/File;

    sget-object v2, Lcom/reandroid/arsc/chunk/TableBlock;->DIRECTORY_NAME:Ljava/lang/String;

    invoke-direct {v1, p1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    new-instance p1, Lcom/reandroid/apk/SplitJsonResourceDecoder;

    invoke-direct {p1, v0}, Lcom/reandroid/apk/SplitJsonResourceDecoder;-><init>(Lcom/reandroid/arsc/chunk/TableBlock;)V

    invoke-virtual {p1, v1}, Lcom/reandroid/apk/SplitJsonResourceDecoder;->decodeSplitJsonFiles(Ljava/io/File;)V

    sget-object p1, Lcom/reandroid/arsc/chunk/TableBlock;->FILE_NAME:Ljava/lang/String;

    invoke-virtual {p0, p1}, Lcom/reandroid/apk/ApkModuleJsonDecoder;->addDecodedPath(Ljava/lang/String;)V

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

    invoke-virtual {p0}, Lcom/reandroid/apk/ApkModuleJsonDecoder;->getApkModule()Lcom/reandroid/apk/ApkModule;

    move-result-object v0

    invoke-virtual {v0}, Lcom/reandroid/apk/ApkModule;->hasAndroidManifest()Z

    move-result v1

    if-nez v1, :cond_0

    return-void

    :cond_0
    invoke-virtual {v0}, Lcom/reandroid/apk/ApkModule;->getAndroidManifest()Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;

    move-result-object v0

    new-instance v1, Ljava/io/File;

    sget-object v2, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->FILE_NAME_JSON:Ljava/lang/String;

    invoke-direct {v1, p1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v0}, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->toJson()Lcom/reandroid/json/JSONObject;

    move-result-object p1

    invoke-virtual {p1, v1}, Lcom/reandroid/json/JSONObject;->write(Ljava/io/File;)V

    sget-object p1, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->FILE_NAME:Ljava/lang/String;

    invoke-virtual {p0, p1}, Lcom/reandroid/apk/ApkModuleJsonDecoder;->addDecodedPath(Ljava/lang/String;)V

    return-void
.end method

.method public decodeResourceTable(Ljava/io/File;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-direct {p0, p1}, Lcom/reandroid/apk/ApkModuleJsonDecoder;->decodeTable(Ljava/io/File;)V

    invoke-direct {p0, p1}, Lcom/reandroid/apk/ApkModuleJsonDecoder;->decodeResFiles(Ljava/io/File;)V

    return-void
.end method
