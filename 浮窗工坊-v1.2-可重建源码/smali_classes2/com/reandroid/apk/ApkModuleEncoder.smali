.class public abstract Lcom/reandroid/apk/ApkModuleEncoder;
.super Lcom/reandroid/apk/ApkModuleCoder;
.source "ApkModuleEncoder.java"


# instance fields
.field private mDexEncoder:Lcom/reandroid/apk/DexEncoder;

.field private mDexProfileEncoder:Lcom/reandroid/apk/DexProfileEncoder;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 37
    invoke-direct {p0}, Lcom/reandroid/apk/ApkModuleCoder;-><init>()V

    return-void
.end method

.method private dropEmptyManifest()V
    .locals 3

    .line 79
    invoke-virtual {p0}, Lcom/reandroid/apk/ApkModuleEncoder;->getApkModule()Lcom/reandroid/apk/ApkModule;

    move-result-object v0

    .line 80
    invoke-virtual {v0}, Lcom/reandroid/apk/ApkModule;->hasAndroidManifest()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 83
    invoke-virtual {v0}, Lcom/reandroid/apk/ApkModule;->getAndroidManifest()Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;

    move-result-object v1

    .line 84
    invoke-virtual {v1}, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->getDocumentElement()Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    move-result-object v1

    .line 85
    sget-object v2, Lcom/reandroid/app/AndroidManifest;->EMPTY_MANIFEST_TAG:Ljava/lang/String;

    invoke-virtual {v1, v2}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->equalsName(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 86
    invoke-virtual {v1}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->getElementsCount()I

    move-result v1

    if-nez v1, :cond_0

    const/4 v1, 0x0

    .line 87
    invoke-virtual {v0, v1}, Lcom/reandroid/apk/ApkModule;->setManifest(Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;)V

    .line 88
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Removed empty: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v1, Lcom/reandroid/app/AndroidManifest;->FILE_NAME:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/reandroid/apk/ApkModuleEncoder;->logMessage(Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method private dropNullTableBlock()V
    .locals 4

    .line 92
    invoke-virtual {p0}, Lcom/reandroid/apk/ApkModuleEncoder;->getApkModule()Lcom/reandroid/apk/ApkModule;

    move-result-object v0

    .line 93
    invoke-virtual {v0}, Lcom/reandroid/apk/ApkModule;->hasTableBlock()Z

    move-result v1

    if-eqz v1, :cond_2

    .line 96
    invoke-virtual {v0}, Lcom/reandroid/apk/ApkModule;->getLoadedTableBlock()Lcom/reandroid/arsc/chunk/TableBlock;

    move-result-object v1

    if-nez v1, :cond_0

    const/4 v2, 0x0

    .line 99
    invoke-virtual {v0, v2}, Lcom/reandroid/apk/ApkModule;->getTableBlock(Z)Lcom/reandroid/arsc/chunk/TableBlock;

    move-result-object v2

    goto :goto_0

    :cond_0
    move-object v2, v1

    .line 101
    :goto_0
    invoke-virtual {v2}, Lcom/reandroid/arsc/chunk/TableBlock;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-virtual {v2}, Lcom/reandroid/arsc/chunk/TableBlock;->isNull()Z

    move-result v2

    if-eqz v2, :cond_1

    const/4 v1, 0x0

    .line 102
    invoke-virtual {v0, v1}, Lcom/reandroid/apk/ApkModule;->setTableBlock(Lcom/reandroid/arsc/chunk/TableBlock;)V

    .line 103
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Removed empty: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v1, Lcom/reandroid/arsc/chunk/TableBlock;->FILE_NAME:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/reandroid/apk/ApkModuleEncoder;->logMessage(Ljava/lang/String;)V

    return-void

    :cond_1
    if-nez v1, :cond_2

    .line 105
    invoke-virtual {v0}, Lcom/reandroid/apk/ApkModule;->discardTableBlockChanges()V

    :cond_2
    return-void
.end method

.method private restorePathMap(Ljava/io/File;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 125
    new-instance v0, Ljava/io/File;

    const-string v1, "path-map.json"

    invoke-direct {v0, p1, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 126
    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result p1

    if-nez p1, :cond_0

    return-void

    .line 129
    :cond_0
    const-string p1, "Restoring original file paths ..."

    invoke-virtual {p0, p1}, Lcom/reandroid/apk/ApkModuleEncoder;->logMessage(Ljava/lang/String;)V

    .line 130
    new-instance p1, Lcom/reandroid/apk/PathMap;

    invoke-direct {p1}, Lcom/reandroid/apk/PathMap;-><init>()V

    .line 131
    new-instance v1, Lcom/reandroid/json/JSONArray;

    invoke-direct {v1, v0}, Lcom/reandroid/json/JSONArray;-><init>(Ljava/io/File;)V

    .line 132
    invoke-virtual {p1, v1}, Lcom/reandroid/apk/PathMap;->fromJson(Lcom/reandroid/json/JSONArray;)V

    .line 133
    invoke-virtual {p0}, Lcom/reandroid/apk/ApkModuleEncoder;->getApkModule()Lcom/reandroid/apk/ApkModule;

    move-result-object p0

    invoke-virtual {p1, p0}, Lcom/reandroid/apk/PathMap;->restore(Lcom/reandroid/apk/ApkModule;)V

    return-void
.end method

.method private restoreSignatures(Ljava/io/File;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 114
    new-instance v0, Ljava/io/File;

    const-string v1, "signatures"

    invoke-direct {v0, p1, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 115
    invoke-virtual {v0}, Ljava/io/File;->isDirectory()Z

    move-result p1

    if-nez p1, :cond_0

    return-void

    .line 118
    :cond_0
    const-string p1, "Loading signatures ..."

    invoke-virtual {p0, p1}, Lcom/reandroid/apk/ApkModuleEncoder;->logMessage(Ljava/lang/String;)V

    .line 119
    invoke-virtual {p0}, Lcom/reandroid/apk/ApkModuleEncoder;->getApkModule()Lcom/reandroid/apk/ApkModule;

    move-result-object p0

    .line 120
    new-instance p1, Lcom/reandroid/archive/block/ApkSignatureBlock;

    invoke-direct {p1}, Lcom/reandroid/archive/block/ApkSignatureBlock;-><init>()V

    .line 121
    invoke-virtual {p1, v0}, Lcom/reandroid/archive/block/ApkSignatureBlock;->scanSplitFiles(Ljava/io/File;)V

    .line 122
    invoke-virtual {p0, p1}, Lcom/reandroid/apk/ApkModule;->setApkSignatureBlock(Lcom/reandroid/archive/block/ApkSignatureBlock;)V

    return-void
.end method

.method private scanRootDir(Ljava/io/File;)V
    .locals 4

    .line 136
    const-string v0, "Scanning root directory ..."

    invoke-virtual {p0, v0}, Lcom/reandroid/apk/ApkModuleEncoder;->logMessage(Ljava/lang/String;)V

    .line 137
    new-instance v0, Ljava/io/File;

    const-string v1, "root"

    invoke-direct {v0, p1, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 138
    invoke-virtual {p0}, Lcom/reandroid/apk/ApkModuleEncoder;->getApkModule()Lcom/reandroid/apk/ApkModule;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/apk/ApkModule;->getZipEntryMap()Lcom/reandroid/archive/ZipEntryMap;

    move-result-object p0

    .line 139
    invoke-static {v0}, Lcom/reandroid/apk/ApkUtil;->recursiveFiles(Ljava/io/File;)Ljava/util/List;

    move-result-object p1

    .line 140
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/io/File;

    .line 141
    invoke-static {v0, v1}, Lcom/reandroid/apk/ApkUtil;->toArchivePath(Ljava/io/File;Ljava/io/File;)Ljava/lang/String;

    move-result-object v2

    .line 142
    new-instance v3, Lcom/reandroid/archive/FileInputSource;

    invoke-direct {v3, v1, v2}, Lcom/reandroid/archive/FileInputSource;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 143
    invoke-virtual {p0, v3}, Lcom/reandroid/archive/ZipEntryMap;->add(Lcom/reandroid/archive/InputSource;)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method private sortFiles()V
    .locals 1

    .line 109
    const-string v0, "Sorting files ..."

    invoke-virtual {p0, v0}, Lcom/reandroid/apk/ApkModuleEncoder;->logMessage(Ljava/lang/String;)V

    .line 110
    invoke-virtual {p0}, Lcom/reandroid/apk/ApkModuleEncoder;->getApkModule()Lcom/reandroid/apk/ApkModule;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/apk/ApkModule;->getZipEntryMap()Lcom/reandroid/archive/ZipEntryMap;

    move-result-object p0

    .line 111
    invoke-virtual {p0}, Lcom/reandroid/archive/ZipEntryMap;->autoSortApkFiles()V

    return-void
.end method


# virtual methods
.method public abstract buildResources(Ljava/io/File;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public encodeBinaryManifest(Ljava/io/File;)V
    .locals 2

    .line 58
    new-instance v0, Ljava/io/File;

    sget-object v1, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->FILE_NAME_BIN:Ljava/lang/String;

    invoke-direct {v0, p1, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 59
    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result p1

    if-nez p1, :cond_0

    return-void

    .line 62
    :cond_0
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v1, "Using binary xml: "

    invoke-direct {p1, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/apk/ApkModuleEncoder;->logMessage(Ljava/lang/String;)V

    .line 63
    new-instance p1, Lcom/reandroid/archive/FileInputSource;

    sget-object v1, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->FILE_NAME:Ljava/lang/String;

    invoke-direct {p1, v0, v1}, Lcom/reandroid/archive/FileInputSource;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 64
    invoke-virtual {p0}, Lcom/reandroid/apk/ApkModuleEncoder;->getApkModule()Lcom/reandroid/apk/ApkModule;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/apk/ApkModule;->add(Lcom/reandroid/archive/InputSource;)V

    return-void
.end method

.method public encodeDexFiles(Ljava/io/File;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 147
    const-string v0, "Building dex ..."

    invoke-virtual {p0, v0}, Lcom/reandroid/apk/ApkModuleEncoder;->logMessage(Ljava/lang/String;)V

    .line 148
    invoke-virtual {p0}, Lcom/reandroid/apk/ApkModuleEncoder;->getRawDexEncoder()Lcom/reandroid/apk/DexEncoder;

    move-result-object v0

    .line 149
    invoke-interface {v0, p0, p1}, Lcom/reandroid/apk/DexEncoder;->buildDexFiles(Lcom/reandroid/apk/ApkModuleEncoder;Ljava/io/File;)Ljava/util/List;

    move-result-object v0

    .line 150
    invoke-virtual {p0}, Lcom/reandroid/apk/ApkModuleEncoder;->getApkModule()Lcom/reandroid/apk/ApkModule;

    move-result-object v1

    .line 151
    invoke-virtual {v1, v0}, Lcom/reandroid/apk/ApkModule;->addAll(Ljava/util/Collection;)V

    .line 152
    invoke-virtual {p0}, Lcom/reandroid/apk/ApkModuleEncoder;->getDexEncoder()Lcom/reandroid/apk/DexEncoder;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 154
    invoke-interface {v0, p0, p1}, Lcom/reandroid/apk/DexEncoder;->buildDexFiles(Lcom/reandroid/apk/ApkModuleEncoder;Ljava/io/File;)Ljava/util/List;

    move-result-object p0

    .line 155
    invoke-virtual {v1, p0}, Lcom/reandroid/apk/ApkModule;->addAll(Ljava/util/Collection;)V

    :cond_0
    return-void
.end method

.method public encodeDexProfile(Ljava/io/File;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 159
    invoke-virtual {p0}, Lcom/reandroid/apk/ApkModuleEncoder;->getDexProfileEncoder()Lcom/reandroid/apk/DexProfileEncoder;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 161
    invoke-interface {p0, p1}, Lcom/reandroid/apk/DexProfileEncoder;->encodeDexProfile(Ljava/io/File;)V

    :cond_0
    return-void
.end method

.method public abstract getApkModule()Lcom/reandroid/apk/ApkModule;
.end method

.method public getDexEncoder()Lcom/reandroid/apk/DexEncoder;
    .locals 0

    .line 171
    iget-object p0, p0, Lcom/reandroid/apk/ApkModuleEncoder;->mDexEncoder:Lcom/reandroid/apk/DexEncoder;

    return-object p0
.end method

.method public getDexProfileEncoder()Lcom/reandroid/apk/DexProfileEncoder;
    .locals 0

    .line 178
    iget-object p0, p0, Lcom/reandroid/apk/ApkModuleEncoder;->mDexProfileEncoder:Lcom/reandroid/apk/DexProfileEncoder;

    return-object p0
.end method

.method public getRawDexEncoder()Lcom/reandroid/apk/DexEncoder;
    .locals 1

    .line 166
    new-instance v0, Lcom/reandroid/apk/DexFileRawEncoder;

    invoke-direct {v0}, Lcom/reandroid/apk/DexFileRawEncoder;-><init>()V

    .line 167
    invoke-virtual {p0}, Lcom/reandroid/apk/ApkModuleEncoder;->getApkLogger()Lcom/reandroid/apk/APKLogger;

    move-result-object p0

    invoke-virtual {v0, p0}, Lcom/reandroid/apk/DexFileRawEncoder;->setApkLogger(Lcom/reandroid/apk/APKLogger;)V

    return-object v0
.end method

.method loadArchiveInfo(Ljava/io/File;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 185
    invoke-virtual {p0}, Lcom/reandroid/apk/ApkModuleEncoder;->getApkModule()Lcom/reandroid/apk/ApkModule;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/apk/ApkModule;->getZipEntryMap()Lcom/reandroid/archive/ZipEntryMap;

    move-result-object p0

    .line 186
    invoke-static {p1}, Lcom/reandroid/archive/ArchiveInfo;->readJson(Ljava/io/File;)Lcom/reandroid/archive/ArchiveInfo;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/archive/ZipEntryMap;->setArchiveInfo(Lcom/reandroid/archive/ArchiveInfo;)V

    return-void
.end method

.method loadUncompressedFiles(Ljava/io/File;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 189
    new-instance v0, Ljava/io/File;

    const-string v1, "uncompressed-files.json"

    invoke-direct {v0, p1, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 190
    invoke-virtual {p0}, Lcom/reandroid/apk/ApkModuleEncoder;->getApkModule()Lcom/reandroid/apk/ApkModule;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/apk/ApkModule;->getUncompressedFiles()Lcom/reandroid/apk/UncompressedFiles;

    move-result-object p0

    .line 191
    invoke-virtual {p0, v0}, Lcom/reandroid/apk/UncompressedFiles;->fromJson(Ljava/io/File;)V

    return-void
.end method

.method onScanDirectoryComplete()V
    .locals 0

    return-void
.end method

.method refreshTable()V
    .locals 1

    .line 74
    const-string v0, "Refreshing resource table ..."

    invoke-virtual {p0, v0}, Lcom/reandroid/apk/ApkModuleEncoder;->logMessage(Ljava/lang/String;)V

    .line 75
    invoke-virtual {p0}, Lcom/reandroid/apk/ApkModuleEncoder;->getApkModule()Lcom/reandroid/apk/ApkModule;

    move-result-object v0

    invoke-virtual {v0}, Lcom/reandroid/apk/ApkModule;->refreshTable()Ljava/lang/String;

    .line 76
    invoke-virtual {p0}, Lcom/reandroid/apk/ApkModuleEncoder;->getApkModule()Lcom/reandroid/apk/ApkModule;

    move-result-object v0

    invoke-virtual {v0}, Lcom/reandroid/apk/ApkModule;->getTableBlock()Lcom/reandroid/arsc/chunk/TableBlock;

    move-result-object v0

    invoke-virtual {v0}, Lcom/reandroid/arsc/chunk/TableBlock;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/reandroid/apk/ApkModuleEncoder;->logMessage(Ljava/lang/String;)V

    return-void
.end method

.method public scanDirectory(Ljava/io/File;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 41
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Scanning: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/reandroid/apk/ApkModuleEncoder;->logMessage(Ljava/lang/String;)V

    .line 42
    invoke-virtual {p0, p1}, Lcom/reandroid/apk/ApkModuleEncoder;->encodeBinaryManifest(Ljava/io/File;)V

    .line 43
    invoke-virtual {p0, p1}, Lcom/reandroid/apk/ApkModuleEncoder;->loadArchiveInfo(Ljava/io/File;)V

    .line 44
    invoke-virtual {p0, p1}, Lcom/reandroid/apk/ApkModuleEncoder;->loadUncompressedFiles(Ljava/io/File;)V

    .line 45
    invoke-virtual {p0, p1}, Lcom/reandroid/apk/ApkModuleEncoder;->buildResources(Ljava/io/File;)V

    .line 46
    invoke-virtual {p0, p1}, Lcom/reandroid/apk/ApkModuleEncoder;->encodeDexFiles(Ljava/io/File;)V

    .line 47
    invoke-virtual {p0, p1}, Lcom/reandroid/apk/ApkModuleEncoder;->encodeDexProfile(Ljava/io/File;)V

    .line 48
    invoke-direct {p0, p1}, Lcom/reandroid/apk/ApkModuleEncoder;->scanRootDir(Ljava/io/File;)V

    .line 49
    invoke-direct {p0, p1}, Lcom/reandroid/apk/ApkModuleEncoder;->restorePathMap(Ljava/io/File;)V

    .line 50
    invoke-direct {p0, p1}, Lcom/reandroid/apk/ApkModuleEncoder;->restoreSignatures(Ljava/io/File;)V

    .line 51
    invoke-direct {p0}, Lcom/reandroid/apk/ApkModuleEncoder;->sortFiles()V

    .line 52
    invoke-virtual {p0}, Lcom/reandroid/apk/ApkModuleEncoder;->refreshTable()V

    .line 53
    invoke-direct {p0}, Lcom/reandroid/apk/ApkModuleEncoder;->dropEmptyManifest()V

    .line 54
    invoke-direct {p0}, Lcom/reandroid/apk/ApkModuleEncoder;->dropNullTableBlock()V

    .line 55
    invoke-virtual {p0}, Lcom/reandroid/apk/ApkModuleEncoder;->onScanDirectoryComplete()V

    return-void
.end method

.method public setDexEncoder(Lcom/reandroid/apk/DexEncoder;)V
    .locals 0

    .line 174
    iput-object p1, p0, Lcom/reandroid/apk/ApkModuleEncoder;->mDexEncoder:Lcom/reandroid/apk/DexEncoder;

    return-void
.end method

.method public setDexProfileEncoder(Lcom/reandroid/apk/DexProfileEncoder;)V
    .locals 0

    .line 181
    iput-object p1, p0, Lcom/reandroid/apk/ApkModuleEncoder;->mDexProfileEncoder:Lcom/reandroid/apk/DexProfileEncoder;

    return-void
.end method
