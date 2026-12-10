.class public Lcom/reandroid/apk/ApkModuleJsonEncoder;
.super Lcom/reandroid/apk/ApkModuleEncoder;
.source "ApkModuleJsonEncoder.java"


# instance fields
.field private apkModule:Lcom/reandroid/apk/ApkModule;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 29
    invoke-direct {p0}, Lcom/reandroid/apk/ApkModuleEncoder;-><init>()V

    return-void
.end method

.method private scanManifest(Ljava/io/File;)V
    .locals 2

    .line 60
    new-instance v0, Ljava/io/File;

    sget-object v1, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->FILE_NAME_JSON:Ljava/lang/String;

    invoke-direct {v0, p1, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 61
    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result v1

    if-nez v1, :cond_0

    return-void

    .line 64
    :cond_0
    invoke-static {p1, v0}, Lcom/reandroid/apk/JsonManifestInputSource;->fromFile(Ljava/io/File;Ljava/io/File;)Lcom/reandroid/apk/JsonManifestInputSource;

    move-result-object p1

    .line 65
    invoke-virtual {p0}, Lcom/reandroid/apk/ApkModuleJsonEncoder;->getApkLogger()Lcom/reandroid/apk/APKLogger;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/reandroid/apk/JsonManifestInputSource;->setAPKLogger(Lcom/reandroid/apk/APKLogger;)V

    .line 66
    invoke-virtual {p0}, Lcom/reandroid/apk/ApkModuleJsonEncoder;->getApkModule()Lcom/reandroid/apk/ApkModule;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/apk/ApkModule;->add(Lcom/reandroid/archive/InputSource;)V

    return-void
.end method

.method private scanResJsonDirs(Ljava/io/File;)V
    .locals 2

    .line 49
    new-instance v0, Ljava/io/File;

    sget-object v1, Lcom/reandroid/arsc/chunk/TableBlock;->RES_JSON_DIRECTORY_NAME:Ljava/lang/String;

    invoke-direct {v0, p1, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 50
    invoke-static {v0}, Lcom/reandroid/apk/ApkUtil;->recursiveFiles(Ljava/io/File;)Ljava/util/List;

    move-result-object p1

    .line 51
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/io/File;

    .line 52
    invoke-direct {p0, v0, v1}, Lcom/reandroid/apk/ApkModuleJsonEncoder;->scanResJsonFile(Ljava/io/File;Ljava/io/File;)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method private scanResJsonFile(Ljava/io/File;Ljava/io/File;)V
    .locals 0

    .line 56
    invoke-static {p1, p2}, Lcom/reandroid/apk/JsonXmlInputSource;->fromFile(Ljava/io/File;Ljava/io/File;)Lcom/reandroid/apk/JsonXmlInputSource;

    move-result-object p1

    .line 57
    invoke-virtual {p0}, Lcom/reandroid/apk/ApkModuleJsonEncoder;->getApkModule()Lcom/reandroid/apk/ApkModule;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/apk/ApkModule;->add(Lcom/reandroid/archive/InputSource;)V

    return-void
.end method

.method private scanTable(Ljava/io/File;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 69
    invoke-direct {p0, p1}, Lcom/reandroid/apk/ApkModuleJsonEncoder;->scanTableSingleJson(Ljava/io/File;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 71
    const-string p1, "Building as single json"

    invoke-virtual {p0, p1}, Lcom/reandroid/apk/ApkModuleJsonEncoder;->logMessage(Ljava/lang/String;)V

    return-void

    .line 74
    :cond_0
    invoke-direct {p0, p1}, Lcom/reandroid/apk/ApkModuleJsonEncoder;->scanTableSplitJson(Ljava/io/File;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 76
    const-string p1, "Building as split json"

    invoke-virtual {p0, p1}, Lcom/reandroid/apk/ApkModuleJsonEncoder;->logMessage(Ljava/lang/String;)V

    return-void

    .line 79
    :cond_1
    invoke-virtual {p0}, Lcom/reandroid/apk/ApkModuleJsonEncoder;->getApkModule()Lcom/reandroid/apk/ApkModule;

    move-result-object v0

    invoke-virtual {v0}, Lcom/reandroid/apk/ApkModule;->hasTableBlock()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 80
    const-string p1, "WARN: Can not determine json type! Ignore building resource table"

    invoke-virtual {p0, p1}, Lcom/reandroid/apk/ApkModuleJsonEncoder;->logMessage(Ljava/lang/String;)V

    return-void

    .line 84
    :cond_2
    new-instance p0, Ljava/io/IOException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Can not determine json type! main directory \'"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 85
    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "\'"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private scanTableSingleJson(Ljava/io/File;)Z
    .locals 2

    .line 97
    new-instance v0, Ljava/io/File;

    sget-object v1, Lcom/reandroid/arsc/chunk/TableBlock;->DIRECTORY_NAME:Ljava/lang/String;

    invoke-direct {v0, p1, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 98
    new-instance p1, Ljava/io/File;

    sget-object v1, Lcom/reandroid/arsc/chunk/TableBlock;->JSON_FILE_NAME:Ljava/lang/String;

    invoke-direct {p1, v0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 99
    invoke-virtual {p1}, Ljava/io/File;->isFile()Z

    move-result v1

    if-nez v1, :cond_0

    const/4 p0, 0x0

    return p0

    .line 103
    :cond_0
    invoke-static {v0, p1}, Lcom/reandroid/apk/SingleJsonTableInputSource;->fromFile(Ljava/io/File;Ljava/io/File;)Lcom/reandroid/apk/SingleJsonTableInputSource;

    move-result-object p1

    .line 104
    invoke-virtual {p0}, Lcom/reandroid/apk/ApkModuleJsonEncoder;->getApkModule()Lcom/reandroid/apk/ApkModule;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/apk/ApkModule;->add(Lcom/reandroid/archive/InputSource;)V

    const/4 p0, 0x1

    return p0
.end method

.method private scanTableSplitJson(Ljava/io/File;)Z
    .locals 2

    .line 88
    new-instance v0, Ljava/io/File;

    sget-object v1, Lcom/reandroid/arsc/chunk/TableBlock;->DIRECTORY_NAME:Ljava/lang/String;

    invoke-direct {v0, p1, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 89
    invoke-virtual {v0}, Ljava/io/File;->isDirectory()Z

    move-result p1

    if-nez p1, :cond_0

    const/4 p0, 0x0

    return p0

    .line 92
    :cond_0
    new-instance p1, Lcom/reandroid/apk/SplitJsonTableInputSource;

    invoke-direct {p1, v0}, Lcom/reandroid/apk/SplitJsonTableInputSource;-><init>(Ljava/io/File;)V

    .line 93
    invoke-virtual {p0}, Lcom/reandroid/apk/ApkModuleJsonEncoder;->getApkModule()Lcom/reandroid/apk/ApkModule;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/apk/ApkModule;->add(Lcom/reandroid/archive/InputSource;)V

    const/4 p0, 0x1

    return p0
.end method


# virtual methods
.method public buildResources(Ljava/io/File;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 34
    invoke-direct {p0, p1}, Lcom/reandroid/apk/ApkModuleJsonEncoder;->scanManifest(Ljava/io/File;)V

    .line 35
    invoke-direct {p0, p1}, Lcom/reandroid/apk/ApkModuleJsonEncoder;->scanTable(Ljava/io/File;)V

    .line 36
    invoke-direct {p0, p1}, Lcom/reandroid/apk/ApkModuleJsonEncoder;->scanResJsonDirs(Ljava/io/File;)V

    return-void
.end method

.method public getApkModule()Lcom/reandroid/apk/ApkModule;
    .locals 2

    .line 41
    iget-object v0, p0, Lcom/reandroid/apk/ApkModuleJsonEncoder;->apkModule:Lcom/reandroid/apk/ApkModule;

    if-nez v0, :cond_0

    .line 42
    new-instance v0, Lcom/reandroid/apk/ApkModule;

    invoke-direct {v0}, Lcom/reandroid/apk/ApkModule;-><init>()V

    iput-object v0, p0, Lcom/reandroid/apk/ApkModuleJsonEncoder;->apkModule:Lcom/reandroid/apk/ApkModule;

    const/4 v1, 0x0

    .line 43
    invoke-virtual {v0, v1}, Lcom/reandroid/apk/ApkModule;->setLoadDefaultFramework(Z)V

    .line 44
    iget-object v0, p0, Lcom/reandroid/apk/ApkModuleJsonEncoder;->apkModule:Lcom/reandroid/apk/ApkModule;

    invoke-virtual {p0}, Lcom/reandroid/apk/ApkModuleJsonEncoder;->getApkLogger()Lcom/reandroid/apk/APKLogger;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/reandroid/apk/ApkModule;->setAPKLogger(Lcom/reandroid/apk/APKLogger;)V

    .line 46
    :cond_0
    iget-object p0, p0, Lcom/reandroid/apk/ApkModuleJsonEncoder;->apkModule:Lcom/reandroid/apk/ApkModule;

    return-object p0
.end method
