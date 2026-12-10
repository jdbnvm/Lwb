.class public Lcom/reandroid/apk/ApkBundle;
.super Ljava/lang/Object;
.source "ApkBundle.java"

# interfaces
.implements Ljava/io/Closeable;


# instance fields
.field private apkLogger:Lcom/reandroid/apk/APKLogger;

.field private mManifestMerger:Lcom/reandroid/apk/AndroidManifestBlockMerger;

.field private final mModulesMap:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/reandroid/apk/ApkModule;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 33
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 34
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/reandroid/apk/ApkBundle;->mModulesMap:Ljava/util/Map;

    .line 35
    new-instance v0, Lcom/reandroid/apk/AndroidManifestBlockMerger;

    invoke-direct {v0}, Lcom/reandroid/apk/AndroidManifestBlockMerger;-><init>()V

    iput-object v0, p0, Lcom/reandroid/apk/ApkBundle;->mManifestMerger:Lcom/reandroid/apk/AndroidManifestBlockMerger;

    return-void
.end method

.method private generateMergedModuleName()Ljava/lang/String;
    .locals 4

    .line 100
    iget-object p0, p0, Lcom/reandroid/apk/ApkBundle;->mModulesMap:Ljava/util/Map;

    invoke-interface {p0}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object p0

    .line 103
    const-string v0, "merged"

    const/4 v1, 0x1

    move v2, v1

    .line 104
    :goto_0
    invoke-interface {p0, v0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 105
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v3, "merged_"

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    add-int/2addr v2, v1

    goto :goto_0

    :cond_0
    return-object v0
.end method

.method private getLargestTableModule()Lcom/reandroid/apk/ApkModule;
    .locals 4

    .line 113
    invoke-virtual {p0}, Lcom/reandroid/apk/ApkBundle;->getApkModuleList()Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    const/4 v0, 0x0

    const/4 v1, 0x0

    :cond_0
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/reandroid/apk/ApkModule;

    .line 114
    invoke-virtual {v2}, Lcom/reandroid/apk/ApkModule;->hasTableBlock()Z

    move-result v3

    if-eqz v3, :cond_0

    .line 117
    invoke-virtual {v2}, Lcom/reandroid/apk/ApkModule;->getTableBlock()Lcom/reandroid/arsc/chunk/TableBlock;

    move-result-object v3

    .line 118
    invoke-virtual {v3}, Lcom/reandroid/arsc/chunk/TableBlock;->getHeaderBlock()Lcom/reandroid/arsc/header/HeaderBlock;

    move-result-object v3

    check-cast v3, Lcom/reandroid/arsc/header/TableHeader;

    invoke-virtual {v3}, Lcom/reandroid/arsc/header/TableHeader;->getChunkSize()I

    move-result v3

    if-eqz v0, :cond_1

    if-le v3, v1, :cond_0

    :cond_1
    move-object v0, v2

    move v1, v3

    goto :goto_0

    :cond_2
    return-object v0
.end method

.method private hasOneTableBlock()Z
    .locals 1

    .line 187
    invoke-virtual {p0}, Lcom/reandroid/apk/ApkBundle;->getModules()Ljava/util/Collection;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/apk/ApkModule;

    .line 188
    invoke-virtual {v0}, Lcom/reandroid/apk/ApkModule;->hasTableBlock()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_1
    const/4 p0, 0x0

    return p0
.end method

.method private logError(Ljava/lang/String;Ljava/lang/Throwable;)V
    .locals 0

    .line 210
    iget-object p0, p0, Lcom/reandroid/apk/ApkBundle;->apkLogger:Lcom/reandroid/apk/APKLogger;

    if-eqz p0, :cond_0

    .line 211
    invoke-interface {p0, p1, p2}, Lcom/reandroid/apk/APKLogger;->logError(Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_0
    return-void
.end method

.method private logMessage(Ljava/lang/String;)V
    .locals 0

    .line 205
    iget-object p0, p0, Lcom/reandroid/apk/ApkBundle;->apkLogger:Lcom/reandroid/apk/APKLogger;

    if-eqz p0, :cond_0

    .line 206
    invoke-interface {p0, p1}, Lcom/reandroid/apk/APKLogger;->logMessage(Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method private logVerbose(Ljava/lang/String;)V
    .locals 0

    .line 215
    iget-object p0, p0, Lcom/reandroid/apk/ApkBundle;->apkLogger:Lcom/reandroid/apk/APKLogger;

    if-eqz p0, :cond_0

    .line 216
    invoke-interface {p0, p1}, Lcom/reandroid/apk/APKLogger;->logVerbose(Ljava/lang/String;)V

    :cond_0
    return-void
.end method


# virtual methods
.method public addModule(Lcom/reandroid/apk/ApkModule;)V
    .locals 2

    const/4 v0, 0x0

    .line 163
    invoke-virtual {p1, v0}, Lcom/reandroid/apk/ApkModule;->setLoadDefaultFramework(Z)V

    .line 164
    invoke-virtual {p1}, Lcom/reandroid/apk/ApkModule;->getModuleName()Ljava/lang/String;

    move-result-object v0

    .line 165
    iget-object v1, p0, Lcom/reandroid/apk/ApkBundle;->mModulesMap:Ljava/util/Map;

    invoke-interface {v1, v0}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 166
    iget-object p0, p0, Lcom/reandroid/apk/ApkBundle;->mModulesMap:Ljava/util/Map;

    invoke-interface {p0, v0, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public close()V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 196
    iget-object v0, p0, Lcom/reandroid/apk/ApkBundle;->mModulesMap:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/reandroid/apk/ApkModule;

    .line 197
    invoke-virtual {v1}, Lcom/reandroid/apk/ApkModule;->close()V

    goto :goto_0

    .line 199
    :cond_0
    iget-object p0, p0, Lcom/reandroid/apk/ApkBundle;->mModulesMap:Ljava/util/Map;

    invoke-interface {p0}, Ljava/util/Map;->clear()V

    return-void
.end method

.method public containsApkModule(Ljava/lang/String;)Z
    .locals 0

    .line 169
    iget-object p0, p0, Lcom/reandroid/apk/ApkBundle;->mModulesMap:Ljava/util/Map;

    invoke-interface {p0, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public countModules()I
    .locals 0

    .line 181
    iget-object p0, p0, Lcom/reandroid/apk/ApkBundle;->mModulesMap:Ljava/util/Map;

    invoke-interface {p0}, Ljava/util/Map;->size()I

    move-result p0

    return p0
.end method

.method public getApkModule(Ljava/lang/String;)Lcom/reandroid/apk/ApkModule;
    .locals 0

    .line 175
    iget-object p0, p0, Lcom/reandroid/apk/ApkBundle;->mModulesMap:Ljava/util/Map;

    invoke-interface {p0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/reandroid/apk/ApkModule;

    return-object p0
.end method

.method public getApkModuleList()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/reandroid/apk/ApkModule;",
            ">;"
        }
    .end annotation

    .line 135
    new-instance v0, Lcom/reandroid/utils/collection/ArrayCollection;

    iget-object p0, p0, Lcom/reandroid/apk/ApkBundle;->mModulesMap:Ljava/util/Map;

    invoke-interface {p0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object p0

    invoke-direct {v0, p0}, Lcom/reandroid/utils/collection/ArrayCollection;-><init>(Ljava/util/Collection;)V

    return-object v0
.end method

.method public getBaseModule()Lcom/reandroid/apk/ApkModule;
    .locals 2

    .line 127
    invoke-virtual {p0}, Lcom/reandroid/apk/ApkBundle;->getApkModuleList()Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/apk/ApkModule;

    .line 128
    invoke-virtual {v0}, Lcom/reandroid/apk/ApkModule;->isBaseModule()Z

    move-result v1

    if-eqz v1, :cond_0

    return-object v0

    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method public getManifestMerger()Lcom/reandroid/apk/AndroidManifestBlockMerger;
    .locals 0

    .line 93
    iget-object p0, p0, Lcom/reandroid/apk/ApkBundle;->mManifestMerger:Lcom/reandroid/apk/AndroidManifestBlockMerger;

    return-object p0
.end method

.method public getModules()Ljava/util/Collection;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Collection<",
            "Lcom/reandroid/apk/ApkModule;",
            ">;"
        }
    .end annotation

    .line 184
    iget-object p0, p0, Lcom/reandroid/apk/ApkBundle;->mModulesMap:Ljava/util/Map;

    invoke-interface {p0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object p0

    return-object p0
.end method

.method public listModuleNames()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 178
    new-instance v0, Ljava/util/ArrayList;

    iget-object p0, p0, Lcom/reandroid/apk/ApkBundle;->mModulesMap:Ljava/util/Map;

    invoke-interface {p0}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    return-object v0
.end method

.method public loadApkDirectory(Ljava/io/File;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 138
    invoke-virtual {p0, p1, v0}, Lcom/reandroid/apk/ApkBundle;->loadApkDirectory(Ljava/io/File;Z)V

    return-void
.end method

.method public loadApkDirectory(Ljava/io/File;Z)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 141
    invoke-virtual {p1}, Ljava/io/File;->isDirectory()Z

    move-result v0

    if-eqz v0, :cond_3

    .line 145
    const-string v0, ".apk"

    if-eqz p2, :cond_0

    .line 146
    invoke-static {p1, v0}, Lcom/reandroid/apk/ApkUtil;->recursiveFiles(Ljava/io/File;Ljava/lang/String;)Ljava/util/List;

    move-result-object p2

    goto :goto_0

    .line 148
    :cond_0
    invoke-static {p1, v0}, Lcom/reandroid/apk/ApkUtil;->listFiles(Ljava/io/File;Ljava/lang/String;)Ljava/util/List;

    move-result-object p2

    .line 150
    :goto_0
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v0

    if-eqz v0, :cond_2

    .line 153
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "Found apk files: "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/reandroid/apk/ApkBundle;->logMessage(Ljava/lang/String;)V

    .line 154
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_1
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/io/File;

    .line 155
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Loading: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/reandroid/apk/ApkBundle;->logVerbose(Ljava/lang/String;)V

    .line 156
    invoke-static {p2}, Lcom/reandroid/apk/ApkUtil;->toModuleName(Ljava/io/File;)Ljava/lang/String;

    move-result-object v0

    .line 157
    invoke-static {p2, v0}, Lcom/reandroid/apk/ApkModule;->loadApkFile(Ljava/io/File;Ljava/lang/String;)Lcom/reandroid/apk/ApkModule;

    move-result-object p2

    .line 158
    iget-object v0, p0, Lcom/reandroid/apk/ApkBundle;->apkLogger:Lcom/reandroid/apk/APKLogger;

    invoke-virtual {p2, v0}, Lcom/reandroid/apk/ApkModule;->setAPKLogger(Lcom/reandroid/apk/APKLogger;)V

    .line 159
    invoke-virtual {p0, p2}, Lcom/reandroid/apk/ApkBundle;->addModule(Lcom/reandroid/apk/ApkModule;)V

    goto :goto_1

    :cond_1
    return-void

    .line 151
    :cond_2
    new-instance p0, Ljava/io/FileNotFoundException;

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "No \'*.apk\' files in directory: "

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/io/FileNotFoundException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 142
    :cond_3
    new-instance p0, Ljava/io/FileNotFoundException;

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "No such directory: "

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/io/FileNotFoundException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public mergeModules()Lcom/reandroid/apk/ApkModule;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 39
    invoke-virtual {p0, v0}, Lcom/reandroid/apk/ApkBundle;->mergeModules(Z)Lcom/reandroid/apk/ApkModule;

    move-result-object p0

    return-object p0
.end method

.method public mergeModules(Z)Lcom/reandroid/apk/ApkModule;
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 42
    invoke-virtual {p0}, Lcom/reandroid/apk/ApkBundle;->getApkModuleList()Ljava/util/List;

    move-result-object v0

    .line 43
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    if-eqz v1, :cond_8

    .line 46
    new-instance v1, Lcom/reandroid/apk/ApkModule;

    invoke-direct {p0}, Lcom/reandroid/apk/ApkBundle;->generateMergedModuleName()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Lcom/reandroid/archive/ZipEntryMap;

    invoke-direct {v3}, Lcom/reandroid/archive/ZipEntryMap;-><init>()V

    invoke-direct {v1, v2, v3}, Lcom/reandroid/apk/ApkModule;-><init>(Ljava/lang/String;Lcom/reandroid/archive/ZipEntryMap;)V

    .line 47
    iget-object v2, p0, Lcom/reandroid/apk/ApkBundle;->apkLogger:Lcom/reandroid/apk/APKLogger;

    invoke-virtual {v1, v2}, Lcom/reandroid/apk/ApkModule;->setAPKLogger(Lcom/reandroid/apk/APKLogger;)V

    const/4 v2, 0x0

    .line 48
    invoke-virtual {v1, v2}, Lcom/reandroid/apk/ApkModule;->setLoadDefaultFramework(Z)V

    .line 50
    invoke-virtual {p0}, Lcom/reandroid/apk/ApkBundle;->getBaseModule()Lcom/reandroid/apk/ApkModule;

    move-result-object v2

    if-nez v2, :cond_0

    .line 52
    invoke-direct {p0}, Lcom/reandroid/apk/ApkBundle;->getLargestTableModule()Lcom/reandroid/apk/ApkModule;

    move-result-object v2

    .line 54
    :cond_0
    invoke-virtual {v1, v2, p1}, Lcom/reandroid/apk/ApkModule;->merge(Lcom/reandroid/apk/ApkModule;Z)V

    .line 55
    invoke-virtual {p0}, Lcom/reandroid/apk/ApkBundle;->getManifestMerger()Lcom/reandroid/apk/AndroidManifestBlockMerger;

    move-result-object p0

    if-eqz p0, :cond_1

    .line 57
    invoke-virtual {p0}, Lcom/reandroid/apk/AndroidManifestBlockMerger;->reset()Lcom/reandroid/apk/AndroidManifestBlockMerger;

    .line 58
    invoke-virtual {v1}, Lcom/reandroid/apk/ApkModule;->getAndroidManifest()Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;

    move-result-object v3

    invoke-virtual {p0, v3}, Lcom/reandroid/apk/AndroidManifestBlockMerger;->initializeBase(Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;)Lcom/reandroid/apk/AndroidManifestBlockMerger;

    .line 61
    :cond_1
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v3, 0x0

    :cond_2
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_5

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/reandroid/apk/ApkModule;

    .line 62
    invoke-virtual {v4}, Lcom/reandroid/apk/ApkModule;->getApkSignatureBlock()Lcom/reandroid/archive/block/ApkSignatureBlock;

    move-result-object v5

    if-ne v4, v2, :cond_3

    if-eqz v5, :cond_2

    move-object v3, v5

    goto :goto_0

    :cond_3
    if-nez v3, :cond_4

    move-object v3, v5

    .line 72
    :cond_4
    invoke-virtual {v1, v4, p1}, Lcom/reandroid/apk/ApkModule;->merge(Lcom/reandroid/apk/ApkModule;Z)V

    if-eqz p0, :cond_2

    .line 74
    invoke-virtual {v4}, Lcom/reandroid/apk/ApkModule;->getAndroidManifest()Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;

    move-result-object v4

    invoke-virtual {p0, v4}, Lcom/reandroid/apk/AndroidManifestBlockMerger;->merge(Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;)Z

    goto :goto_0

    :cond_5
    if-eqz p0, :cond_6

    .line 78
    invoke-virtual {p0, v1}, Lcom/reandroid/apk/AndroidManifestBlockMerger;->sanitize(Lcom/reandroid/apk/ApkModule;)Z

    .line 81
    :cond_6
    invoke-virtual {v1, v3}, Lcom/reandroid/apk/ApkModule;->setApkSignatureBlock(Lcom/reandroid/archive/block/ApkSignatureBlock;)V

    .line 83
    invoke-virtual {v1}, Lcom/reandroid/apk/ApkModule;->hasTableBlock()Z

    move-result p0

    if-eqz p0, :cond_7

    .line 84
    invoke-virtual {v1}, Lcom/reandroid/apk/ApkModule;->getTableBlock()Lcom/reandroid/arsc/chunk/TableBlock;

    move-result-object p0

    .line 85
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/TableBlock;->sortPackages()V

    .line 86
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/TableBlock;->refresh()V

    .line 88
    :cond_7
    invoke-virtual {v1}, Lcom/reandroid/apk/ApkModule;->getZipEntryMap()Lcom/reandroid/archive/ZipEntryMap;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/archive/ZipEntryMap;->autoSortApkFiles()V

    return-object v1

    .line 44
    :cond_8
    new-instance p0, Ljava/io/FileNotFoundException;

    const-string p1, "Nothing to merge, empty modules"

    invoke-direct {p0, p1}, Ljava/io/FileNotFoundException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public removeApkModule(Ljava/lang/String;)Lcom/reandroid/apk/ApkModule;
    .locals 0

    .line 172
    iget-object p0, p0, Lcom/reandroid/apk/ApkBundle;->mModulesMap:Ljava/util/Map;

    invoke-interface {p0, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/reandroid/apk/ApkModule;

    return-object p0
.end method

.method public setAPKLogger(Lcom/reandroid/apk/APKLogger;)V
    .locals 0

    .line 202
    iput-object p1, p0, Lcom/reandroid/apk/ApkBundle;->apkLogger:Lcom/reandroid/apk/APKLogger;

    return-void
.end method

.method public setManifestMerger(Lcom/reandroid/apk/AndroidManifestBlockMerger;)V
    .locals 0

    .line 96
    iput-object p1, p0, Lcom/reandroid/apk/ApkBundle;->mManifestMerger:Lcom/reandroid/apk/AndroidManifestBlockMerger;

    return-void
.end method
