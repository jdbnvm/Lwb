.class public Lcom/reandroid/apkeditor/merge/Merger;
.super Lcom/reandroid/apkeditor/CommandExecutor;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/reandroid/apkeditor/CommandExecutor<",
        "Lcom/reandroid/apkeditor/merge/MergerOptions;",
        ">;"
    }
.end annotation


# direct methods
.method public constructor <init>(Lcom/reandroid/apkeditor/merge/MergerOptions;)V
    .locals 1

    const-string v0, "[MERGE] "

    invoke-direct {p0, p1, v0}, Lcom/reandroid/apkeditor/CommandExecutor;-><init>(Lcom/reandroid/apkeditor/Options;Ljava/lang/String;)V

    return-void
.end method

.method private extractFile(Ljava/io/File;)Ljava/io/File;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-direct {p0, p1}, Lcom/reandroid/apkeditor/merge/Merger;->toTmpDir(Ljava/io/File;)Ljava/io/File;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Extracting to: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/reandroid/apkeditor/merge/Merger;->logMessage(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    if-eqz v1, :cond_0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Delete: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/reandroid/apkeditor/merge/Merger;->logMessage(Ljava/lang/String;)V

    invoke-static {v0}, Lcom/reandroid/apkeditor/Util;->deleteDir(Ljava/io/File;)V

    :cond_0
    invoke-virtual {v0}, Ljava/io/File;->deleteOnExit()V

    new-instance v1, Lcom/reandroid/archive/ArchiveFile;

    invoke-direct {v1, p1}, Lcom/reandroid/archive/ArchiveFile;-><init>(Ljava/io/File;)V

    invoke-direct {p0, v1}, Lcom/reandroid/apkeditor/merge/Merger;->fixFilePermissions(Lcom/reandroid/archive/ArchiveFile;)V

    new-instance v2, Lcom/reandroid/apkeditor/merge/Merger$$ExternalSyntheticLambda0;

    invoke-direct {v2}, Lcom/reandroid/apkeditor/merge/Merger$$ExternalSyntheticLambda0;-><init>()V

    invoke-virtual {v1, v0, v2, p0}, Lcom/reandroid/archive/ArchiveFile;->extractAll(Ljava/io/File;Ljava/util/function/Predicate;Lcom/reandroid/apk/APKLogger;)I

    move-result p0

    invoke-virtual {v1}, Lcom/reandroid/archive/ArchiveFile;->close()V

    if-eqz p0, :cond_1

    return-object v0

    :cond_1
    new-instance p0, Ljava/io/IOException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "No *.apk files found on: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private fixFilePermissions(Lcom/reandroid/archive/ArchiveFile;)V
    .locals 1

    invoke-virtual {p1}, Lcom/reandroid/archive/ArchiveFile;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/reandroid/archive/ArchiveEntry;

    invoke-virtual {p1}, Lcom/reandroid/archive/ArchiveEntry;->getCentralEntryHeader()Lcom/reandroid/archive/block/CentralEntryHeader;

    move-result-object p1

    invoke-virtual {p1}, Lcom/reandroid/archive/block/CentralEntryHeader;->getFilePermissions()Lcom/reandroid/utils/io/FilePermissions;

    move-result-object p1

    const/16 v0, 0x1b6

    invoke-virtual {p1, v0}, Lcom/reandroid/utils/io/FilePermissions;->permissions(I)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method static synthetic lambda$extractFile$0(Lcom/reandroid/archive/ArchiveEntry;)Z
    .locals 1

    invoke-virtual {p0}, Lcom/reandroid/archive/ArchiveEntry;->getName()Ljava/lang/String;

    move-result-object p0

    const-string v0, ".apk"

    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method private removeSplitsTableEntry(Lcom/reandroid/arsc/chunk/xml/ResXmlElement;Lcom/reandroid/apk/ApkModule;)Z
    .locals 5

    sget v0, Lcom/reandroid/app/AndroidManifest;->ID_name:I

    invoke-virtual {p1, v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->searchAttributeByResourceId(I)Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    :cond_0
    const-string v2, "com.android.vending.splits"

    invoke-virtual {v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getValueAsString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    return v1

    :cond_1
    sget v0, Lcom/reandroid/app/AndroidManifest;->ID_value:I

    invoke-virtual {p1, v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->searchAttributeByResourceId(I)Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;

    move-result-object v0

    if-nez v0, :cond_2

    sget v0, Lcom/reandroid/app/AndroidManifest;->ID_resource:I

    invoke-virtual {p1, v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->searchAttributeByResourceId(I)Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;

    move-result-object v0

    :cond_2
    if-eqz v0, :cond_6

    invoke-virtual {v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getValueType()Lcom/reandroid/arsc/value/ValueType;

    move-result-object p1

    sget-object v2, Lcom/reandroid/arsc/value/ValueType;->REFERENCE:Lcom/reandroid/arsc/value/ValueType;

    if-ne p1, v2, :cond_6

    invoke-virtual {p2}, Lcom/reandroid/apk/ApkModule;->hasTableBlock()Z

    move-result p1

    if-nez p1, :cond_3

    return v1

    :cond_3
    invoke-virtual {p2}, Lcom/reandroid/apk/ApkModule;->getTableBlock()Lcom/reandroid/arsc/chunk/TableBlock;

    move-result-object p1

    invoke-virtual {v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getData()I

    move-result v0

    invoke-virtual {p1, v0}, Lcom/reandroid/arsc/chunk/TableBlock;->getResource(I)Lcom/reandroid/arsc/model/ResourceEntry;

    move-result-object p1

    if-nez p1, :cond_4

    return v1

    :cond_4
    invoke-virtual {p2}, Lcom/reandroid/apk/ApkModule;->getZipEntryMap()Lcom/reandroid/archive/ZipEntryMap;

    move-result-object p2

    invoke-virtual {p1}, Lcom/reandroid/arsc/model/ResourceEntry;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_5
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_6

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/arsc/value/Entry;

    if-eqz v0, :cond_5

    invoke-virtual {v0}, Lcom/reandroid/arsc/value/Entry;->getResValue()Lcom/reandroid/arsc/value/ResValue;

    move-result-object v2

    if-eqz v2, :cond_5

    invoke-virtual {v2}, Lcom/reandroid/arsc/value/ResValue;->getValueAsString()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "Removed-table-entry : "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p0, v3}, Lcom/reandroid/apkeditor/merge/Merger;->logMessage(Ljava/lang/String;)V

    invoke-virtual {p2, v2}, Lcom/reandroid/archive/ZipEntryMap;->remove(Ljava/lang/String;)Lcom/reandroid/archive/InputSource;

    invoke-virtual {v0, v1}, Lcom/reandroid/arsc/value/Entry;->setNull(Z)V

    invoke-virtual {v0}, Lcom/reandroid/arsc/value/Entry;->getTypeBlock()Lcom/reandroid/arsc/chunk/TypeBlock;

    move-result-object v1

    invoke-virtual {v1}, Lcom/reandroid/arsc/chunk/TypeBlock;->getParentSpecTypePair()Lcom/reandroid/arsc/container/SpecTypePair;

    move-result-object v1

    invoke-virtual {v0}, Lcom/reandroid/arsc/value/Entry;->getId()I

    move-result v0

    invoke-virtual {v1, v0}, Lcom/reandroid/arsc/container/SpecTypePair;->removeNullEntries(I)Z

    goto :goto_0

    :cond_6
    return v1
.end method

.method private sanitizeManifest(Lcom/reandroid/apk/ApkModule;)V
    .locals 7

    invoke-virtual {p1}, Lcom/reandroid/apk/ApkModule;->hasAndroidManifest()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    invoke-virtual {p1}, Lcom/reandroid/apk/ApkModule;->getAndroidManifest()Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;

    move-result-object v0

    const-string v1, "Sanitizing manifest ..."

    invoke-virtual {p0, v1}, Lcom/reandroid/apkeditor/merge/Merger;->logMessage(Ljava/lang/String;)V

    sget v1, Lcom/reandroid/app/AndroidManifest;->ID_requiredSplitTypes:I

    invoke-static {v0, v1, p0}, Lcom/reandroid/apkeditor/common/AndroidManifestHelper;->removeAttributeFromManifestById(Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;ILcom/reandroid/apk/APKLogger;)V

    sget v1, Lcom/reandroid/app/AndroidManifest;->ID_splitTypes:I

    invoke-static {v0, v1, p0}, Lcom/reandroid/apkeditor/common/AndroidManifestHelper;->removeAttributeFromManifestById(Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;ILcom/reandroid/apk/APKLogger;)V

    sget-object v1, Lcom/reandroid/app/AndroidManifest;->NAME_splitTypes:Ljava/lang/String;

    invoke-static {v0, v1, p0}, Lcom/reandroid/apkeditor/common/AndroidManifestHelper;->removeAttributeFromManifestByName(Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;Ljava/lang/String;Lcom/reandroid/apk/APKLogger;)V

    sget-object v1, Lcom/reandroid/app/AndroidManifest;->NAME_requiredSplitTypes:Ljava/lang/String;

    invoke-static {v0, v1, p0}, Lcom/reandroid/apkeditor/common/AndroidManifestHelper;->removeAttributeFromManifestByName(Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;Ljava/lang/String;Lcom/reandroid/apk/APKLogger;)V

    sget-object v1, Lcom/reandroid/app/AndroidManifest;->NAME_splitTypes:Ljava/lang/String;

    invoke-static {v0, v1, p0}, Lcom/reandroid/apkeditor/common/AndroidManifestHelper;->removeAttributeFromManifestByName(Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;Ljava/lang/String;Lcom/reandroid/apk/APKLogger;)V

    sget v1, Lcom/reandroid/app/AndroidManifest;->ID_isSplitRequired:I

    sget-object v2, Lcom/reandroid/app/AndroidManifest;->NAME_isSplitRequired:Ljava/lang/String;

    invoke-static {v0, v1, p0, v2}, Lcom/reandroid/apkeditor/common/AndroidManifestHelper;->removeAttributeFromManifestAndApplication(Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;ILcom/reandroid/apk/APKLogger;Ljava/lang/String;)V

    invoke-virtual {v0}, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->getApplicationElement()Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    move-result-object v1

    invoke-static {v1}, Lcom/reandroid/apkeditor/common/AndroidManifestHelper;->listSplitRequired(Lcom/reandroid/arsc/chunk/xml/ResXmlElement;)Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    const/4 v3, 0x0

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_2

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    if-nez v3, :cond_1

    invoke-direct {p0, v4, p1}, Lcom/reandroid/apkeditor/merge/Merger;->removeSplitsTableEntry(Lcom/reandroid/arsc/chunk/xml/ResXmlElement;Lcom/reandroid/apk/ApkModule;)Z

    move-result v3

    :cond_1
    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "Removed-element : <"

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->getName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, "> name=\""

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-static {v4}, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->getAndroidNameValue(Lcom/reandroid/arsc/chunk/xml/ResXmlElement;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, "\""

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p0, v5}, Lcom/reandroid/apkeditor/merge/Merger;->logMessage(Ljava/lang/String;)V

    invoke-virtual {v1, v4}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->remove(Lcom/reandroid/arsc/chunk/xml/ResXmlNode;)Z

    goto :goto_0

    :cond_2
    invoke-virtual {v0}, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->refresh()V

    return-void
.end method

.method private toTmpDir(Ljava/io/File;)Ljava/io/File;
    .locals 1

    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p0

    const-string v0, "tmp_"

    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result p0

    invoke-static {v0, p0}, Lcom/reandroid/utils/HexUtil;->toHex8(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object p1

    if-nez p1, :cond_0

    new-instance p1, Ljava/io/File;

    invoke-direct {p1, p0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p1, p0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    move-object p1, v0

    :goto_0
    invoke-static {p1}, Lcom/reandroid/apkeditor/Util;->ensureUniqueFile(Ljava/io/File;)Ljava/io/File;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public runCommand()V
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p0}, Lcom/reandroid/apkeditor/merge/Merger;->getOptions()Lcom/reandroid/apkeditor/Options;

    move-result-object v0

    check-cast v0, Lcom/reandroid/apkeditor/merge/MergerOptions;

    iget-object v1, v0, Lcom/reandroid/apkeditor/merge/MergerOptions;->outputFile:Ljava/io/File;

    invoke-virtual {p0, v1}, Lcom/reandroid/apkeditor/merge/Merger;->delete(Ljava/io/File;)V

    iget-object v1, v0, Lcom/reandroid/apkeditor/merge/MergerOptions;->inputFile:Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->isFile()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-direct {p0, v1}, Lcom/reandroid/apkeditor/merge/Merger;->extractFile(Ljava/io/File;)Ljava/io/File;

    move-result-object v1

    const/4 v2, 0x1

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    :goto_0
    const-string v3, "Searching apk files ..."

    invoke-virtual {p0, v3}, Lcom/reandroid/apkeditor/merge/Merger;->logMessage(Ljava/lang/String;)V

    new-instance v3, Lcom/reandroid/apk/ApkBundle;

    invoke-direct {v3}, Lcom/reandroid/apk/ApkBundle;-><init>()V

    invoke-virtual {v3, p0}, Lcom/reandroid/apk/ApkBundle;->setAPKLogger(Lcom/reandroid/apk/APKLogger;)V

    invoke-virtual {v3, v1, v2}, Lcom/reandroid/apk/ApkBundle;->loadApkDirectory(Ljava/io/File;Z)V

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "Found modules: "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3}, Lcom/reandroid/apk/ApkBundle;->getApkModuleList()Ljava/util/List;

    move-result-object v5

    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0, v4}, Lcom/reandroid/apkeditor/merge/Merger;->logMessage(Ljava/lang/String;)V

    invoke-virtual {v3}, Lcom/reandroid/apk/ApkBundle;->getApkModuleList()Ljava/util/List;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_1
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_2

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/reandroid/apk/ApkModule;

    invoke-static {v5}, Lcom/reandroid/apkeditor/Util;->isProtected(Lcom/reandroid/apk/ApkModule;)Ljava/lang/String;

    move-result-object v5

    if-eqz v5, :cond_1

    iget-object v0, v0, Lcom/reandroid/apkeditor/merge/MergerOptions;->inputFile:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/reandroid/apkeditor/merge/Merger;->logMessage(Ljava/lang/String;)V

    invoke-virtual {p0, v5}, Lcom/reandroid/apkeditor/merge/Merger;->logMessage(Ljava/lang/String;)V

    return-void

    :cond_2
    iget-boolean v4, v0, Lcom/reandroid/apkeditor/merge/MergerOptions;->validateModules:Z

    invoke-virtual {v3, v4}, Lcom/reandroid/apk/ApkBundle;->mergeModules(Z)Lcom/reandroid/apk/ApkModule;

    move-result-object v4

    iget-object v5, v0, Lcom/reandroid/apkeditor/merge/MergerOptions;->resDirName:Ljava/lang/String;

    if-eqz v5, :cond_3

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "Renaming resources root dir: "

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v6, v0, Lcom/reandroid/apkeditor/merge/MergerOptions;->resDirName:Ljava/lang/String;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p0, v5}, Lcom/reandroid/apkeditor/merge/Merger;->logMessage(Ljava/lang/String;)V

    iget-object v5, v0, Lcom/reandroid/apkeditor/merge/MergerOptions;->resDirName:Ljava/lang/String;

    invoke-virtual {v4, v5}, Lcom/reandroid/apk/ApkModule;->setResourcesRootDir(Ljava/lang/String;)V

    :cond_3
    iget-boolean v5, v0, Lcom/reandroid/apkeditor/merge/MergerOptions;->validateResDir:Z

    if-eqz v5, :cond_4

    const-string v5, "Validating resources dir ..."

    invoke-virtual {p0, v5}, Lcom/reandroid/apkeditor/merge/Merger;->logMessage(Ljava/lang/String;)V

    invoke-virtual {v4}, Lcom/reandroid/apk/ApkModule;->validateResourcesDir()V

    :cond_4
    iget-boolean v5, v0, Lcom/reandroid/apkeditor/merge/MergerOptions;->cleanMeta:Z

    if-eqz v5, :cond_5

    const-string v5, "Clearing META-INF ..."

    invoke-virtual {p0, v5}, Lcom/reandroid/apkeditor/merge/Merger;->logMessage(Ljava/lang/String;)V

    invoke-static {v4}, Lcom/reandroid/apkeditor/merge/Merger;->clearMeta(Lcom/reandroid/apk/ApkModule;)V

    :cond_5
    invoke-direct {p0, v4}, Lcom/reandroid/apkeditor/merge/Merger;->sanitizeManifest(Lcom/reandroid/apk/ApkModule;)V

    invoke-virtual {v4}, Lcom/reandroid/apk/ApkModule;->refreshTable()Ljava/lang/String;

    invoke-virtual {v4}, Lcom/reandroid/apk/ApkModule;->refreshManifest()V

    invoke-virtual {v0}, Lcom/reandroid/apkeditor/merge/MergerOptions;->getExtractNativeLibs()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p0, v4, v5}, Lcom/reandroid/apkeditor/merge/Merger;->applyExtractNativeLibs(Lcom/reandroid/apk/ApkModule;Ljava/lang/String;)V

    const-string v5, "Writing apk ..."

    invoke-virtual {p0, v5}, Lcom/reandroid/apkeditor/merge/Merger;->logMessage(Ljava/lang/String;)V

    iget-object v5, v0, Lcom/reandroid/apkeditor/merge/MergerOptions;->outputFile:Ljava/io/File;

    invoke-virtual {v4, v5}, Lcom/reandroid/apk/ApkModule;->writeApk(Ljava/io/File;)V

    invoke-virtual {v4}, Lcom/reandroid/apk/ApkModule;->close()V

    invoke-virtual {v3}, Lcom/reandroid/apk/ApkBundle;->close()V

    if-eqz v2, :cond_6

    invoke-static {v1}, Lcom/reandroid/apkeditor/Util;->deleteDir(Ljava/io/File;)V

    invoke-virtual {v1}, Ljava/io/File;->deleteOnExit()V

    :cond_6
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Saved to: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, v0, Lcom/reandroid/apkeditor/merge/MergerOptions;->outputFile:Ljava/io/File;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/reandroid/apkeditor/merge/Merger;->logMessage(Ljava/lang/String;)V

    return-void
.end method
