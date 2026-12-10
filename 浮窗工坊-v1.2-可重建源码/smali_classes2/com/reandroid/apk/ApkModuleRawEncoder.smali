.class public Lcom/reandroid/apk/ApkModuleRawEncoder;
.super Lcom/reandroid/apk/ApkModuleEncoder;
.source "ApkModuleRawEncoder.java"


# instance fields
.field private final apkModule:Lcom/reandroid/apk/ApkModule;

.field private mKeepOriginal:Z


# direct methods
.method public constructor <init>()V
    .locals 4

    .line 31
    invoke-direct {p0}, Lcom/reandroid/apk/ApkModuleEncoder;-><init>()V

    .line 32
    new-instance v0, Lcom/reandroid/archive/ZipEntryMap;

    invoke-direct {v0}, Lcom/reandroid/archive/ZipEntryMap;-><init>()V

    .line 33
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "encoded_raw"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v2

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 34
    new-instance v2, Lcom/reandroid/apk/ApkModule;

    invoke-direct {v2, v1, v0}, Lcom/reandroid/apk/ApkModule;-><init>(Ljava/lang/String;Lcom/reandroid/archive/ZipEntryMap;)V

    iput-object v2, p0, Lcom/reandroid/apk/ApkModuleRawEncoder;->apkModule:Lcom/reandroid/apk/ApkModule;

    return-void
.end method

.method private addTableBlock(Ljava/io/File;)V
    .locals 2

    .line 71
    new-instance v0, Ljava/io/File;

    sget-object v1, Lcom/reandroid/arsc/chunk/TableBlock;->FILE_NAME:Ljava/lang/String;

    invoke-direct {v0, p1, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 72
    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result p1

    if-nez p1, :cond_0

    .line 73
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "Warn: File not found: "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v0, Lcom/reandroid/arsc/chunk/TableBlock;->FILE_NAME:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/apk/ApkModuleRawEncoder;->logMessage(Ljava/lang/String;)V

    return-void

    .line 76
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/apk/ApkModuleRawEncoder;->getApkModule()Lcom/reandroid/apk/ApkModule;

    move-result-object p1

    const/4 v1, 0x0

    invoke-virtual {p1, v1}, Lcom/reandroid/apk/ApkModule;->setLoadDefaultFramework(Z)V

    .line 77
    new-instance p1, Lcom/reandroid/archive/FileInputSource;

    sget-object v1, Lcom/reandroid/arsc/chunk/TableBlock;->FILE_NAME:Ljava/lang/String;

    invoke-direct {p1, v0, v1}, Lcom/reandroid/archive/FileInputSource;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 78
    invoke-virtual {p0}, Lcom/reandroid/apk/ApkModuleRawEncoder;->getApkModule()Lcom/reandroid/apk/ApkModule;

    move-result-object v0

    .line 79
    invoke-virtual {v0, p1}, Lcom/reandroid/apk/ApkModule;->add(Lcom/reandroid/archive/InputSource;)V

    .line 80
    invoke-virtual {p0}, Lcom/reandroid/apk/ApkModuleRawEncoder;->isKeepOriginal()Z

    move-result p0

    if-eqz p0, :cond_1

    .line 81
    invoke-virtual {v0}, Lcom/reandroid/apk/ApkModule;->discardManifestChanges()V

    :cond_1
    return-void
.end method


# virtual methods
.method public buildResources(Ljava/io/File;)V
    .locals 0

    .line 46
    invoke-direct {p0, p1}, Lcom/reandroid/apk/ApkModuleRawEncoder;->addTableBlock(Ljava/io/File;)V

    return-void
.end method

.method public encodeBinaryManifest(Ljava/io/File;)V
    .locals 2

    .line 54
    new-instance v0, Ljava/io/File;

    sget-object v1, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->FILE_NAME_BIN:Ljava/lang/String;

    invoke-direct {v0, p1, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 55
    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result v1

    if-nez v1, :cond_1

    .line 56
    new-instance v0, Ljava/io/File;

    sget-object v1, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->FILE_NAME:Ljava/lang/String;

    invoke-direct {v0, p1, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 57
    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result p1

    if-eqz p1, :cond_0

    invoke-static {v0}, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->isResXmlBlock(Ljava/io/File;)Z

    move-result p1

    if-nez p1, :cond_1

    .line 58
    :cond_0
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "WARN: Missing file "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v0, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->FILE_NAME_BIN:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/apk/ApkModuleRawEncoder;->logMessage(Ljava/lang/String;)V

    return-void

    .line 62
    :cond_1
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v1, "Loaded binary manifest: "

    invoke-direct {p1, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/apk/ApkModuleRawEncoder;->logMessage(Ljava/lang/String;)V

    .line 63
    new-instance p1, Lcom/reandroid/archive/FileInputSource;

    sget-object v1, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->FILE_NAME:Ljava/lang/String;

    invoke-direct {p1, v0, v1}, Lcom/reandroid/archive/FileInputSource;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 64
    invoke-virtual {p0}, Lcom/reandroid/apk/ApkModuleRawEncoder;->getApkModule()Lcom/reandroid/apk/ApkModule;

    move-result-object v0

    .line 65
    invoke-virtual {v0, p1}, Lcom/reandroid/apk/ApkModule;->add(Lcom/reandroid/archive/InputSource;)V

    .line 66
    invoke-virtual {p0}, Lcom/reandroid/apk/ApkModuleRawEncoder;->isKeepOriginal()Z

    move-result p0

    if-eqz p0, :cond_2

    .line 67
    invoke-virtual {v0}, Lcom/reandroid/apk/ApkModule;->discardManifestChanges()V

    :cond_2
    return-void
.end method

.method public getApkModule()Lcom/reandroid/apk/ApkModule;
    .locals 0

    .line 50
    iget-object p0, p0, Lcom/reandroid/apk/ApkModuleRawEncoder;->apkModule:Lcom/reandroid/apk/ApkModule;

    return-object p0
.end method

.method public isKeepOriginal()Z
    .locals 0

    .line 41
    iget-boolean p0, p0, Lcom/reandroid/apk/ApkModuleRawEncoder;->mKeepOriginal:Z

    return p0
.end method

.method onScanDirectoryComplete()V
    .locals 1

    .line 92
    invoke-virtual {p0}, Lcom/reandroid/apk/ApkModuleRawEncoder;->isKeepOriginal()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 93
    invoke-virtual {p0}, Lcom/reandroid/apk/ApkModuleRawEncoder;->getApkModule()Lcom/reandroid/apk/ApkModule;

    move-result-object p0

    .line 94
    invoke-virtual {p0}, Lcom/reandroid/apk/ApkModule;->discardTableBlockChanges()V

    .line 95
    invoke-virtual {p0}, Lcom/reandroid/apk/ApkModule;->discardManifestChanges()V

    :cond_0
    return-void
.end method

.method refreshTable()V
    .locals 1

    .line 86
    invoke-virtual {p0}, Lcom/reandroid/apk/ApkModuleRawEncoder;->isKeepOriginal()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {p0}, Lcom/reandroid/apk/ApkModuleRawEncoder;->getApkModule()Lcom/reandroid/apk/ApkModule;

    move-result-object v0

    invoke-virtual {v0}, Lcom/reandroid/apk/ApkModule;->getLoadedTableBlock()Lcom/reandroid/arsc/chunk/TableBlock;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 87
    invoke-super {p0}, Lcom/reandroid/apk/ApkModuleEncoder;->refreshTable()V

    :cond_0
    return-void
.end method

.method public setKeepOriginal(Z)V
    .locals 0

    .line 38
    iput-boolean p1, p0, Lcom/reandroid/apk/ApkModuleRawEncoder;->mKeepOriginal:Z

    return-void
.end method
