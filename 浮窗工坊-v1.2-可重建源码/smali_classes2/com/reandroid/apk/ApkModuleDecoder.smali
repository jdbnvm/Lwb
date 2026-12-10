.class public abstract Lcom/reandroid/apk/ApkModuleDecoder;
.super Lcom/reandroid/apk/ApkModuleCoder;
.source "ApkModuleDecoder.java"


# instance fields
.field private final apkModule:Lcom/reandroid/apk/ApkModule;

.field private mDecodeFilter:Lcom/reandroid/apk/DecodeFilter;

.field private final mDecodedPaths:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private mDexDecoder:Lcom/reandroid/apk/DexDecoder;

.field private mDexProfileDecoder:Lcom/reandroid/apk/DexProfileDecoder;

.field private mLogErrors:Z


# direct methods
.method public constructor <init>(Lcom/reandroid/apk/ApkModule;)V
    .locals 1

    .line 47
    invoke-direct {p0}, Lcom/reandroid/apk/ApkModuleCoder;-><init>()V

    .line 48
    iput-object p1, p0, Lcom/reandroid/apk/ApkModuleDecoder;->apkModule:Lcom/reandroid/apk/ApkModule;

    .line 49
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lcom/reandroid/apk/ApkModuleDecoder;->mDecodedPaths:Ljava/util/Set;

    .line 50
    invoke-virtual {p1}, Lcom/reandroid/apk/ApkModule;->getApkLogger()Lcom/reandroid/apk/APKLogger;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/apk/ApkModuleDecoder;->setApkLogger(Lcom/reandroid/apk/APKLogger;)V

    return-void
.end method

.method private ensureTableBlock()V
    .locals 2

    .line 246
    invoke-virtual {p0}, Lcom/reandroid/apk/ApkModuleDecoder;->getApkModule()Lcom/reandroid/apk/ApkModule;

    move-result-object v0

    .line 247
    invoke-virtual {v0}, Lcom/reandroid/apk/ApkModule;->ensureTableBlock()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 248
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Missing "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v1, Lcom/reandroid/arsc/chunk/TableBlock;->FILE_NAME:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", created empty"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/reandroid/apk/ApkModuleDecoder;->logMessage(Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method private extractRootFile(Ljava/io/File;Lcom/reandroid/archive/InputSource;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 190
    invoke-virtual {p2, p1}, Lcom/reandroid/archive/InputSource;->toFile(Ljava/io/File;)Ljava/io/File;

    move-result-object p0

    .line 191
    invoke-virtual {p2, p0}, Lcom/reandroid/archive/InputSource;->write(Ljava/io/File;)V

    return-void
.end method

.method static toPackageDirectory(Ljava/io/File;Lcom/reandroid/arsc/chunk/PackageBlock;)Ljava/io/File;
    .locals 2

    .line 261
    new-instance v0, Ljava/io/File;

    sget-object v1, Lcom/reandroid/arsc/chunk/TableBlock;->DIRECTORY_NAME:Ljava/lang/String;

    invoke-direct {v0, p0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 262
    new-instance p0, Ljava/io/File;

    invoke-virtual {p1}, Lcom/reandroid/arsc/chunk/PackageBlock;->buildDecodeDirectoryName()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, v0, p1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object p0
.end method


# virtual methods
.method public addDecodedPath(Ljava/lang/String;)V
    .locals 0

    .line 173
    iget-object p0, p0, Lcom/reandroid/apk/ApkModuleDecoder;->mDecodedPaths:Ljava/util/Set;

    invoke-interface {p0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public containsDecodedPath(Ljava/lang/String;)Z
    .locals 0

    .line 170
    iget-object p0, p0, Lcom/reandroid/apk/ApkModuleDecoder;->mDecodedPaths:Ljava/util/Set;

    invoke-interface {p0, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public final decode(Ljava/io/File;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 53
    invoke-virtual {p0}, Lcom/reandroid/apk/ApkModuleDecoder;->initialize()V

    .line 54
    invoke-virtual {p0, p1}, Lcom/reandroid/apk/ApkModuleDecoder;->decodeArchiveInfo(Ljava/io/File;)V

    .line 55
    invoke-virtual {p0, p1}, Lcom/reandroid/apk/ApkModuleDecoder;->decodeUncompressedFiles(Ljava/io/File;)V

    .line 57
    invoke-virtual {p0, p1}, Lcom/reandroid/apk/ApkModuleDecoder;->decodeAndroidManifest(Ljava/io/File;)V

    .line 58
    invoke-virtual {p0, p1}, Lcom/reandroid/apk/ApkModuleDecoder;->decodeResourceTable(Ljava/io/File;)V

    .line 59
    invoke-virtual {p0, p1}, Lcom/reandroid/apk/ApkModuleDecoder;->decodeDexFiles(Ljava/io/File;)V

    .line 60
    invoke-virtual {p0, p1}, Lcom/reandroid/apk/ApkModuleDecoder;->extractRootFiles(Ljava/io/File;)V

    .line 61
    invoke-virtual {p0, p1}, Lcom/reandroid/apk/ApkModuleDecoder;->decodeDexProfile(Ljava/io/File;)V

    .line 62
    invoke-virtual {p0, p1}, Lcom/reandroid/apk/ApkModuleDecoder;->decodePathMap(Ljava/io/File;)V

    .line 63
    invoke-virtual {p0, p1}, Lcom/reandroid/apk/ApkModuleDecoder;->dumpSignatures(Ljava/io/File;)V

    return-void
.end method

.method abstract decodeAndroidManifest(Ljava/io/File;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public decodeArchiveInfo(Ljava/io/File;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 102
    new-instance v0, Ljava/io/File;

    sget-object v1, Lcom/reandroid/archive/ArchiveInfo;->JSON_FILE:Ljava/lang/String;

    invoke-direct {v0, p1, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 103
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Decode: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/reandroid/apk/ApkModuleDecoder;->logMessage(Ljava/lang/String;)V

    .line 104
    iget-object p0, p0, Lcom/reandroid/apk/ApkModuleDecoder;->apkModule:Lcom/reandroid/apk/ApkModule;

    invoke-virtual {p0}, Lcom/reandroid/apk/ApkModule;->getZipEntryMap()Lcom/reandroid/archive/ZipEntryMap;

    move-result-object p0

    .line 105
    invoke-virtual {p0}, Lcom/reandroid/archive/ZipEntryMap;->getOrCreateArchiveInfo()Lcom/reandroid/archive/ArchiveInfo;

    move-result-object p0

    .line 106
    invoke-virtual {p0, p1}, Lcom/reandroid/archive/ArchiveInfo;->writeToDirectory(Ljava/io/File;)V

    return-void
.end method

.method public decodeDexFiles(Ljava/io/File;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 118
    invoke-virtual {p0}, Lcom/reandroid/apk/ApkModuleDecoder;->getApkModule()Lcom/reandroid/apk/ApkModule;

    move-result-object v0

    .line 119
    invoke-virtual {v0}, Lcom/reandroid/apk/ApkModule;->listDexFiles()Ljava/util/List;

    move-result-object v1

    .line 120
    invoke-virtual {p0}, Lcom/reandroid/apk/ApkModuleDecoder;->getDexDecoder()Lcom/reandroid/apk/DexDecoder;

    move-result-object v2

    .line 121
    invoke-interface {v2, v0, p1}, Lcom/reandroid/apk/DexDecoder;->decodeDex(Lcom/reandroid/apk/ApkModule;Ljava/io/File;)V

    .line 122
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/apk/DexFileInputSource;

    .line 123
    invoke-virtual {v0}, Lcom/reandroid/apk/DexFileInputSource;->getAlias()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/reandroid/apk/ApkModuleDecoder;->addDecodedPath(Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public decodeDexInfo(Ljava/io/File;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 87
    new-instance v0, Ljava/io/File;

    const-string v1, "dex-info.json"

    invoke-direct {v0, p1, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 88
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v1, "Decode: "

    invoke-direct {p1, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/apk/ApkModuleDecoder;->logMessage(Ljava/lang/String;)V

    .line 89
    iget-object p0, p0, Lcom/reandroid/apk/ApkModuleDecoder;->apkModule:Lcom/reandroid/apk/ApkModule;

    invoke-virtual {p0}, Lcom/reandroid/apk/ApkModule;->getZipEntryMap()Lcom/reandroid/archive/ZipEntryMap;

    move-result-object p0

    .line 90
    invoke-static {p0}, Lcom/reandroid/dex/model/DexDirectory;->readStrings(Lcom/reandroid/archive/ZipEntryMap;)Lcom/reandroid/dex/model/DexDirectory;

    move-result-object p0

    .line 91
    new-instance p1, Lcom/reandroid/json/JSONObject;

    invoke-direct {p1}, Lcom/reandroid/json/JSONObject;-><init>()V

    .line 92
    new-instance v1, Lcom/reandroid/json/JSONArray;

    invoke-direct {v1}, Lcom/reandroid/json/JSONArray;-><init>()V

    .line 93
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexDirectory;->getMarkers()Ljava/util/Iterator;

    move-result-object p0

    .line 94
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 95
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/reandroid/dex/sections/Marker;

    invoke-virtual {v2}, Lcom/reandroid/dex/sections/Marker;->getJsonObject()Lcom/reandroid/json/JSONObject;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/reandroid/json/JSONArray;->put(Ljava/lang/Object;)Lcom/reandroid/json/JSONArray;

    goto :goto_0

    .line 97
    :cond_0
    const-string p0, "markers"

    invoke-virtual {p1, p0, v1}, Lcom/reandroid/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lcom/reandroid/json/JSONObject;

    .line 98
    invoke-virtual {p1, v0}, Lcom/reandroid/json/JSONObject;->write(Ljava/io/File;)V

    return-void
.end method

.method public decodeDexProfile(Ljava/io/File;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 80
    invoke-virtual {p0}, Lcom/reandroid/apk/ApkModuleDecoder;->getDexProfileDecoder()Lcom/reandroid/apk/DexProfileDecoder;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 82
    iget-object p0, p0, Lcom/reandroid/apk/ApkModuleDecoder;->apkModule:Lcom/reandroid/apk/ApkModule;

    invoke-interface {v0, p0, p1}, Lcom/reandroid/apk/DexProfileDecoder;->decodeDexProfile(Lcom/reandroid/apk/ApkModule;Ljava/io/File;)V

    :cond_0
    return-void
.end method

.method public decodePathMap(Ljava/io/File;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 164
    new-instance v0, Ljava/io/File;

    const-string v1, "path-map.json"

    invoke-direct {v0, p1, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 165
    new-instance p1, Lcom/reandroid/apk/PathMap;

    invoke-direct {p1}, Lcom/reandroid/apk/PathMap;-><init>()V

    .line 166
    invoke-virtual {p0}, Lcom/reandroid/apk/ApkModuleDecoder;->getApkModule()Lcom/reandroid/apk/ApkModule;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/apk/ApkModule;->getZipEntryMap()Lcom/reandroid/archive/ZipEntryMap;

    move-result-object p0

    invoke-virtual {p1, p0}, Lcom/reandroid/apk/PathMap;->add(Lcom/reandroid/archive/ZipEntryMap;)V

    .line 167
    invoke-virtual {p1}, Lcom/reandroid/apk/PathMap;->toJson()Lcom/reandroid/json/JSONArray;

    move-result-object p0

    invoke-virtual {p0, v0}, Lcom/reandroid/json/JSONArray;->write(Ljava/io/File;)V

    return-void
.end method

.method public abstract decodeResourceTable(Ljava/io/File;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public decodeUncompressedFiles(Ljava/io/File;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 110
    new-instance v0, Ljava/io/File;

    const-string v1, "uncompressed-files.json"

    invoke-direct {v0, p1, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 111
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v1, "Decode: "

    invoke-direct {p1, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/apk/ApkModuleDecoder;->logMessage(Ljava/lang/String;)V

    .line 112
    new-instance p1, Lcom/reandroid/apk/UncompressedFiles;

    invoke-direct {p1}, Lcom/reandroid/apk/UncompressedFiles;-><init>()V

    .line 113
    invoke-virtual {p1}, Lcom/reandroid/apk/UncompressedFiles;->addCommonExtensions()V

    .line 114
    invoke-virtual {p0}, Lcom/reandroid/apk/ApkModuleDecoder;->getApkModule()Lcom/reandroid/apk/ApkModule;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/apk/ApkModule;->getZipEntryMap()Lcom/reandroid/archive/ZipEntryMap;

    move-result-object p0

    invoke-virtual {p1, p0}, Lcom/reandroid/apk/UncompressedFiles;->addPath(Lcom/reandroid/archive/ZipEntryMap;)V

    .line 115
    invoke-virtual {p1}, Lcom/reandroid/apk/UncompressedFiles;->toJson()Lcom/reandroid/json/JSONObject;

    move-result-object p0

    invoke-virtual {p0, v0}, Lcom/reandroid/json/JSONObject;->write(Ljava/io/File;)V

    return-void
.end method

.method public dumpSignatures(Ljava/io/File;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 154
    invoke-virtual {p0}, Lcom/reandroid/apk/ApkModuleDecoder;->getApkModule()Lcom/reandroid/apk/ApkModule;

    move-result-object v0

    .line 155
    invoke-virtual {v0}, Lcom/reandroid/apk/ApkModule;->getApkSignatureBlock()Lcom/reandroid/archive/block/ApkSignatureBlock;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    .line 159
    :cond_0
    new-instance v1, Ljava/io/File;

    const-string v2, "signatures"

    invoke-direct {v1, p1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 160
    const-string p1, "Dumping signatures ..."

    invoke-virtual {p0, p1}, Lcom/reandroid/apk/ApkModuleDecoder;->logMessage(Ljava/lang/String;)V

    .line 161
    invoke-virtual {v0, v1}, Lcom/reandroid/archive/block/ApkSignatureBlock;->writeSplitRawToDirectory(Ljava/io/File;)Ljava/util/List;

    return-void
.end method

.method public extractRootFiles(Ljava/io/File;)V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 69
    const-string v0, "Extracting root files ..."

    invoke-virtual {p0, v0}, Lcom/reandroid/apk/ApkModuleDecoder;->logMessage(Ljava/lang/String;)V

    .line 70
    new-instance v0, Ljava/io/File;

    const-string v1, "root"

    invoke-direct {v0, p1, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 71
    iget-object p1, p0, Lcom/reandroid/apk/ApkModuleDecoder;->apkModule:Lcom/reandroid/apk/ApkModule;

    invoke-virtual {p1}, Lcom/reandroid/apk/ApkModule;->getInputSources()[Lcom/reandroid/archive/InputSource;

    move-result-object p1

    array-length v1, p1

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v3, p1, v2

    .line 72
    invoke-virtual {v3}, Lcom/reandroid/archive/InputSource;->getAlias()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0, v4}, Lcom/reandroid/apk/ApkModuleDecoder;->containsDecodedPath(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_0

    .line 75
    invoke-direct {p0, v0, v3}, Lcom/reandroid/apk/ApkModuleDecoder;->extractRootFile(Ljava/io/File;Lcom/reandroid/archive/InputSource;)V

    .line 76
    invoke-virtual {v3}, Lcom/reandroid/archive/InputSource;->getAlias()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p0, v3}, Lcom/reandroid/apk/ApkModuleDecoder;->addDecodedPath(Ljava/lang/String;)V

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method public getApkModule()Lcom/reandroid/apk/ApkModule;
    .locals 0

    .line 128
    iget-object p0, p0, Lcom/reandroid/apk/ApkModuleDecoder;->apkModule:Lcom/reandroid/apk/ApkModule;

    return-object p0
.end method

.method public getDecodeFilter()Lcom/reandroid/apk/DecodeFilter;
    .locals 1

    .line 177
    iget-object v0, p0, Lcom/reandroid/apk/ApkModuleDecoder;->mDecodeFilter:Lcom/reandroid/apk/DecodeFilter;

    if-nez v0, :cond_0

    .line 178
    new-instance v0, Lcom/reandroid/apk/DecodeFilter;

    invoke-direct {v0}, Lcom/reandroid/apk/DecodeFilter;-><init>()V

    iput-object v0, p0, Lcom/reandroid/apk/ApkModuleDecoder;->mDecodeFilter:Lcom/reandroid/apk/DecodeFilter;

    :cond_0
    return-object v0
.end method

.method public getDexDecoder()Lcom/reandroid/apk/DexDecoder;
    .locals 2

    .line 131
    iget-object v0, p0, Lcom/reandroid/apk/ApkModuleDecoder;->mDexDecoder:Lcom/reandroid/apk/DexDecoder;

    if-nez v0, :cond_0

    .line 132
    new-instance v0, Lcom/reandroid/apk/DexFileRawDecoder;

    invoke-direct {v0}, Lcom/reandroid/apk/DexFileRawDecoder;-><init>()V

    .line 133
    invoke-virtual {p0}, Lcom/reandroid/apk/ApkModuleDecoder;->getApkLogger()Lcom/reandroid/apk/APKLogger;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/reandroid/apk/DexFileRawDecoder;->setApkLogger(Lcom/reandroid/apk/APKLogger;)V

    .line 134
    iput-object v0, p0, Lcom/reandroid/apk/ApkModuleDecoder;->mDexDecoder:Lcom/reandroid/apk/DexDecoder;

    .line 136
    :cond_0
    iget-object p0, p0, Lcom/reandroid/apk/ApkModuleDecoder;->mDexDecoder:Lcom/reandroid/apk/DexDecoder;

    return-object p0
.end method

.method public getDexProfileDecoder()Lcom/reandroid/apk/DexProfileDecoder;
    .locals 0

    .line 143
    iget-object p0, p0, Lcom/reandroid/apk/ApkModuleDecoder;->mDexProfileDecoder:Lcom/reandroid/apk/DexProfileDecoder;

    return-object p0
.end method

.method initialize()V
    .locals 1

    .line 242
    iget-object v0, p0, Lcom/reandroid/apk/ApkModuleDecoder;->mDecodedPaths:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->clear()V

    .line 243
    invoke-direct {p0}, Lcom/reandroid/apk/ApkModuleDecoder;->ensureTableBlock()V

    return-void
.end method

.method isExcluded(Ljava/lang/String;)Z
    .locals 0

    .line 186
    invoke-virtual {p0}, Lcom/reandroid/apk/ApkModuleDecoder;->getDecodeFilter()Lcom/reandroid/apk/DecodeFilter;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/apk/DecodeFilter;->isExcluded(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public isLogErrors()Z
    .locals 0

    .line 253
    iget-boolean p0, p0, Lcom/reandroid/apk/ApkModuleDecoder;->mLogErrors:Z

    return p0
.end method

.method logOrThrow(Ljava/lang/String;Ljava/lang/Throwable;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 195
    invoke-virtual {p0}, Lcom/reandroid/apk/ApkModuleDecoder;->isLogErrors()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 196
    invoke-virtual {p0, p1, p2}, Lcom/reandroid/apk/ApkModuleDecoder;->logError(Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void

    :cond_0
    if-nez p1, :cond_1

    if-nez p2, :cond_1

    return-void

    :cond_1
    if-nez p2, :cond_2

    .line 203
    new-instance p2, Ljava/io/IOException;

    invoke-direct {p2, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 205
    :cond_2
    instance-of p0, p2, Ljava/io/IOException;

    if-eqz p0, :cond_3

    .line 206
    check-cast p2, Ljava/io/IOException;

    throw p2

    .line 208
    :cond_3
    new-instance p0, Ljava/io/IOException;

    invoke-direct {p0, p2}, Ljava/io/IOException;-><init>(Ljava/lang/Throwable;)V

    throw p0
.end method

.method public sanitizeFilePaths()V
    .locals 0

    .line 150
    invoke-virtual {p0}, Lcom/reandroid/apk/ApkModuleDecoder;->getApkModule()Lcom/reandroid/apk/ApkModule;

    move-result-object p0

    invoke-static {p0}, Lcom/reandroid/apk/PathSanitizer;->create(Lcom/reandroid/apk/ApkModule;)Lcom/reandroid/apk/PathSanitizer;

    move-result-object p0

    .line 151
    invoke-virtual {p0}, Lcom/reandroid/apk/PathSanitizer;->sanitize()V

    return-void
.end method

.method public setDecodeFilter(Lcom/reandroid/apk/DecodeFilter;)V
    .locals 0

    .line 183
    iput-object p1, p0, Lcom/reandroid/apk/ApkModuleDecoder;->mDecodeFilter:Lcom/reandroid/apk/DecodeFilter;

    return-void
.end method

.method public setDexDecoder(Lcom/reandroid/apk/DexDecoder;)V
    .locals 0

    .line 139
    iput-object p1, p0, Lcom/reandroid/apk/ApkModuleDecoder;->mDexDecoder:Lcom/reandroid/apk/DexDecoder;

    return-void
.end method

.method public setDexProfileDecoder(Lcom/reandroid/apk/DexProfileDecoder;)V
    .locals 0

    .line 146
    iput-object p1, p0, Lcom/reandroid/apk/ApkModuleDecoder;->mDexProfileDecoder:Lcom/reandroid/apk/DexProfileDecoder;

    return-void
.end method

.method public setLogErrors(Z)V
    .locals 0

    .line 256
    iput-boolean p1, p0, Lcom/reandroid/apk/ApkModuleDecoder;->mLogErrors:Z

    return-void
.end method

.method public validateResourceNames()V
    .locals 2

    .line 213
    const-string v0, "Validating resource names ..."

    invoke-virtual {p0, v0}, Lcom/reandroid/apk/ApkModuleDecoder;->logMessage(Ljava/lang/String;)V

    .line 214
    iget-object v0, p0, Lcom/reandroid/apk/ApkModuleDecoder;->apkModule:Lcom/reandroid/apk/ApkModule;

    invoke-virtual {v0}, Lcom/reandroid/apk/ApkModule;->getTableBlock()Lcom/reandroid/arsc/chunk/TableBlock;

    move-result-object v0

    .line 215
    new-instance v1, Lcom/reandroid/identifiers/TableIdentifier;

    invoke-direct {v1}, Lcom/reandroid/identifiers/TableIdentifier;-><init>()V

    .line 216
    invoke-virtual {v1, v0}, Lcom/reandroid/identifiers/TableIdentifier;->load(Lcom/reandroid/arsc/chunk/TableBlock;)V

    .line 217
    invoke-virtual {v1}, Lcom/reandroid/identifiers/TableIdentifier;->validateSpecNames()Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_0

    .line 219
    const-string v0, "All resource names are valid"

    invoke-virtual {p0, v0}, Lcom/reandroid/apk/ApkModuleDecoder;->logMessage(Ljava/lang/String;)V

    return-void

    .line 222
    :cond_0
    invoke-virtual {v0}, Lcom/reandroid/arsc/chunk/TableBlock;->removeUnusedSpecs()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 223
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", removed specs"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 225
    :cond_1
    invoke-virtual {p0, v1}, Lcom/reandroid/apk/ApkModuleDecoder;->logMessage(Ljava/lang/String;)V

    return-void
.end method

.method public validateResourceNames(Lcom/reandroid/arsc/chunk/PackageBlock;)V
    .locals 3

    .line 228
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Validating: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/reandroid/arsc/chunk/PackageBlock;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/reandroid/apk/ApkModuleDecoder;->logMessage(Ljava/lang/String;)V

    .line 229
    new-instance v0, Lcom/reandroid/identifiers/PackageIdentifier;

    invoke-direct {v0}, Lcom/reandroid/identifiers/PackageIdentifier;-><init>()V

    .line 230
    invoke-virtual {v0, p1}, Lcom/reandroid/identifiers/PackageIdentifier;->load(Lcom/reandroid/arsc/chunk/PackageBlock;)V

    .line 231
    invoke-virtual {v0}, Lcom/reandroid/identifiers/PackageIdentifier;->validateSpecNames()Ljava/lang/String;

    move-result-object v0

    .line 232
    const-string v1, "["

    if-nez v0, :cond_0

    .line 233
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/reandroid/arsc/chunk/PackageBlock;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "] All resource names are valid"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/apk/ApkModuleDecoder;->logMessage(Ljava/lang/String;)V

    return-void

    .line 236
    :cond_0
    invoke-virtual {p1}, Lcom/reandroid/arsc/chunk/PackageBlock;->removeUnusedSpecs()Z

    move-result v2

    if-eqz v2, :cond_1

    .line 237
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/reandroid/arsc/chunk/PackageBlock;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, "]"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, ", removed specs"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 238
    invoke-virtual {p0, p1}, Lcom/reandroid/apk/ApkModuleDecoder;->logMessage(Ljava/lang/String;)V

    :cond_1
    return-void
.end method
