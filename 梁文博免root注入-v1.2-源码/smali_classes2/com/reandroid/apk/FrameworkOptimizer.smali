.class public Lcom/reandroid/apk/FrameworkOptimizer;
.super Ljava/lang/Object;


# instance fields
.field private apkLogger:Lcom/reandroid/apk/APKLogger;

.field private final frameworkApk:Lcom/reandroid/apk/ApkModule;

.field private mOptimizing:Z


# direct methods
.method public constructor <init>(Lcom/reandroid/apk/ApkModule;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/reandroid/apk/FrameworkOptimizer;->frameworkApk:Lcom/reandroid/apk/ApkModule;

    invoke-virtual {p1}, Lcom/reandroid/apk/ApkModule;->getApkLogger()Lcom/reandroid/apk/APKLogger;

    move-result-object p1

    iput-object p1, p0, Lcom/reandroid/apk/FrameworkOptimizer;->apkLogger:Lcom/reandroid/apk/APKLogger;

    return-void
.end method

.method private backupAttributeValues(Lcom/reandroid/arsc/chunk/TableBlock;Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;)V
    .locals 2

    if-eqz p2, :cond_2

    invoke-virtual {p2}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getValueType()Lcom/reandroid/arsc/value/ValueType;

    move-result-object v0

    sget-object v1, Lcom/reandroid/arsc/value/ValueType;->REFERENCE:Lcom/reandroid/arsc/value/ValueType;

    if-eq v0, v1, :cond_0

    sget-object v1, Lcom/reandroid/arsc/value/ValueType;->ATTRIBUTE:Lcom/reandroid/arsc/value/ValueType;

    if-ne v0, v1, :cond_2

    :cond_0
    invoke-virtual {p2}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getData()I

    move-result v0

    invoke-direct {p0, p1, v0}, Lcom/reandroid/apk/FrameworkOptimizer;->getEntryWithValue(Lcom/reandroid/arsc/chunk/TableBlock;I)Lcom/reandroid/arsc/value/Entry;

    move-result-object p1

    if-eqz p1, :cond_2

    invoke-direct {p0, p1}, Lcom/reandroid/apk/FrameworkOptimizer;->isReferenceEntry(Lcom/reandroid/arsc/value/Entry;)Z

    move-result p0

    if-nez p0, :cond_2

    invoke-virtual {p1}, Lcom/reandroid/arsc/value/Entry;->isComplex()Z

    move-result p0

    if-nez p0, :cond_2

    invoke-virtual {p1}, Lcom/reandroid/arsc/value/Entry;->getTableEntry()Lcom/reandroid/arsc/value/TableEntry;

    move-result-object p0

    check-cast p0, Lcom/reandroid/arsc/value/ResTableEntry;

    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ResTableEntry;->getValue()Lcom/reandroid/arsc/base/Block;

    move-result-object p0

    check-cast p0, Lcom/reandroid/arsc/value/ResValue;

    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ResValue;->getValueType()Lcom/reandroid/arsc/value/ValueType;

    move-result-object p1

    sget-object v0, Lcom/reandroid/arsc/value/ValueType;->STRING:Lcom/reandroid/arsc/value/ValueType;

    if-ne p1, v0, :cond_1

    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ResValue;->getValueAsString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p2, p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->setValueAsString(Ljava/lang/String;)V

    return-void

    :cond_1
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ResValue;->getData()I

    move-result p0

    invoke-virtual {p2, p1, p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->setTypeAndData(Lcom/reandroid/arsc/value/ValueType;I)V

    :cond_2
    return-void
.end method

.method private backupAttributeValues(Lcom/reandroid/arsc/chunk/TableBlock;Lcom/reandroid/arsc/chunk/xml/ResXmlElement;)V
    .locals 2

    if-eqz p2, :cond_1

    invoke-virtual {p2}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->getAttributes()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;

    invoke-direct {p0, p1, v1}, Lcom/reandroid/apk/FrameworkOptimizer;->backupAttributeValues(Lcom/reandroid/arsc/chunk/TableBlock;Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;)V

    goto :goto_0

    :cond_0
    invoke-virtual {p2}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->getElements()Ljava/util/Iterator;

    move-result-object p2

    :goto_1
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    invoke-direct {p0, p1, v0}, Lcom/reandroid/apk/FrameworkOptimizer;->backupAttributeValues(Lcom/reandroid/arsc/chunk/TableBlock;Lcom/reandroid/arsc/chunk/xml/ResXmlElement;)V

    goto :goto_1

    :cond_1
    return-void
.end method

.method private backupManifestValue(Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;Lcom/reandroid/arsc/chunk/TableBlock;)V
    .locals 3

    const-string v0, "Backup manifest values ..."

    invoke-virtual {p0, v0}, Lcom/reandroid/apk/FrameworkOptimizer;->logMessage(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->getApplicationElement()Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    move-result-object v0

    if-eqz v0, :cond_0

    sget v1, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->ID_icon:I

    invoke-virtual {v0, v1}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->searchAttributeByResourceId(I)Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getValueType()Lcom/reandroid/arsc/value/ValueType;

    move-result-object v1

    sget-object v2, Lcom/reandroid/arsc/value/ValueType;->REFERENCE:Lcom/reandroid/arsc/value/ValueType;

    if-ne v1, v2, :cond_0

    invoke-virtual {v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getData()I

    move-result v1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_0
    invoke-virtual {p1}, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->getDocumentElement()Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    move-result-object p1

    invoke-direct {p0, p2, p1}, Lcom/reandroid/apk/FrameworkOptimizer;->backupAttributeValues(Lcom/reandroid/arsc/chunk/TableBlock;Lcom/reandroid/arsc/chunk/xml/ResXmlElement;)V

    if-eqz v0, :cond_1

    sget-object p0, Lcom/reandroid/arsc/value/ValueType;->REFERENCE:Lcom/reandroid/arsc/value/ValueType;

    invoke-virtual {v0, p0, v1}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->setTypeAndData(Lcom/reandroid/arsc/value/ValueType;I)V

    :cond_1
    return-void
.end method

.method private clearFiles(Lcom/reandroid/archive/ZipEntryMap;)V
    .locals 4

    invoke-virtual {p1}, Lcom/reandroid/archive/ZipEntryMap;->size()I

    move-result v0

    const/4 v1, 0x2

    if-ne v0, v1, :cond_0

    return-void

    :cond_0
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Removing files from: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/reandroid/apk/FrameworkOptimizer;->logMessage(Ljava/lang/String;)V

    sget-object v1, Lcom/reandroid/arsc/chunk/TableBlock;->FILE_NAME:Ljava/lang/String;

    invoke-virtual {p1, v1}, Lcom/reandroid/archive/ZipEntryMap;->getInputSource(Ljava/lang/String;)Lcom/reandroid/archive/InputSource;

    move-result-object v1

    sget-object v2, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->FILE_NAME:Ljava/lang/String;

    invoke-virtual {p1, v2}, Lcom/reandroid/archive/ZipEntryMap;->getInputSource(Ljava/lang/String;)Lcom/reandroid/archive/InputSource;

    move-result-object v2

    invoke-virtual {p1}, Lcom/reandroid/archive/ZipEntryMap;->clear()V

    const/16 v3, 0x8

    if-eqz v1, :cond_1

    invoke-virtual {v1, v3}, Lcom/reandroid/archive/InputSource;->setMethod(I)V

    :cond_1
    if-eqz v2, :cond_2

    invoke-virtual {v2, v3}, Lcom/reandroid/archive/InputSource;->setMethod(I)V

    :cond_2
    invoke-virtual {p1, v1}, Lcom/reandroid/archive/ZipEntryMap;->add(Lcom/reandroid/archive/InputSource;)V

    invoke-virtual {p1, v2}, Lcom/reandroid/archive/ZipEntryMap;->add(Lcom/reandroid/archive/InputSource;)V

    invoke-virtual {p1}, Lcom/reandroid/archive/ZipEntryMap;->size()I

    move-result p1

    sub-int/2addr v0, p1

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v1, "Removed files: "

    invoke-direct {p1, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/apk/FrameworkOptimizer;->logMessage(Ljava/lang/String;)V

    return-void
.end method

.method private compressManifest(Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;)V
    .locals 5

    const-string v0, "Compressing manifest ..."

    invoke-virtual {p0, v0}, Lcom/reandroid/apk/FrameworkOptimizer;->logMessage(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->countBytes()I

    move-result v0

    invoke-virtual {p1}, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->getDocumentElement()Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    move-result-object v1

    new-instance v2, Lcom/reandroid/apk/FrameworkOptimizer$1;

    invoke-direct {v2, p0}, Lcom/reandroid/apk/FrameworkOptimizer$1;-><init>(Lcom/reandroid/apk/FrameworkOptimizer;)V

    invoke-virtual {v1, v2}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->removeIf(Ljava/util/function/Predicate;)Z

    invoke-virtual {p1}, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->getApplicationElement()Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    move-result-object v1

    if-eqz v1, :cond_0

    invoke-virtual {v1}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->clear()V

    :cond_0
    invoke-virtual {p1}, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->getStringPool()Lcom/reandroid/arsc/pool/ResXmlStringPool;

    move-result-object v1

    invoke-virtual {v1}, Lcom/reandroid/arsc/pool/ResXmlStringPool;->removeUnusedStrings()Z

    invoke-virtual {p1}, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->refresh()V

    invoke-virtual {p1}, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->countBytes()I

    move-result p1

    sub-int p1, v0, p1

    int-to-long v1, p1

    const-wide/16 v3, 0x64

    mul-long/2addr v1, v3

    int-to-long v3, v0

    div-long/2addr v1, v3

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "Manifest size reduced by: "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, " %"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/apk/FrameworkOptimizer;->logMessage(Ljava/lang/String;)V

    return-void
.end method

.method private getEntryWithValue(Lcom/reandroid/arsc/chunk/TableBlock;I)Lcom/reandroid/arsc/value/Entry;
    .locals 1

    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    invoke-direct {p0, p1, p2, v0}, Lcom/reandroid/apk/FrameworkOptimizer;->getEntryWithValue(Lcom/reandroid/arsc/chunk/TableBlock;ILjava/util/Set;)Lcom/reandroid/arsc/value/Entry;

    move-result-object p0

    return-object p0
.end method

.method private getEntryWithValue(Lcom/reandroid/arsc/chunk/TableBlock;ILjava/util/Set;)Lcom/reandroid/arsc/value/Entry;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/arsc/chunk/TableBlock;",
            "I",
            "Ljava/util/Set<",
            "Ljava/lang/Integer;",
            ">;)",
            "Lcom/reandroid/arsc/value/Entry;"
        }
    .end annotation

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {p3, v0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    return-object v1

    :cond_0
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {p3, v0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    invoke-virtual {p1, p2}, Lcom/reandroid/arsc/chunk/TableBlock;->getResource(I)Lcom/reandroid/arsc/model/ResourceEntry;

    move-result-object p2

    invoke-virtual {p2}, Lcom/reandroid/arsc/model/ResourceEntry;->get()Lcom/reandroid/arsc/value/Entry;

    move-result-object v0

    if-nez v0, :cond_1

    return-object v1

    :cond_1
    invoke-direct {p0, v0}, Lcom/reandroid/apk/FrameworkOptimizer;->isReferenceEntry(Lcom/reandroid/arsc/value/Entry;)Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-virtual {v0}, Lcom/reandroid/arsc/value/Entry;->getTableEntry()Lcom/reandroid/arsc/value/TableEntry;

    move-result-object p2

    invoke-virtual {p2}, Lcom/reandroid/arsc/value/TableEntry;->getValue()Lcom/reandroid/arsc/base/Block;

    move-result-object p2

    check-cast p2, Lcom/reandroid/arsc/value/ResValue;

    invoke-virtual {p2}, Lcom/reandroid/arsc/value/ResValue;->getData()I

    move-result p2

    invoke-direct {p0, p1, p2, p3}, Lcom/reandroid/apk/FrameworkOptimizer;->getEntryWithValue(Lcom/reandroid/arsc/chunk/TableBlock;ILjava/util/Set;)Lcom/reandroid/arsc/value/Entry;

    move-result-object p0

    return-object p0

    :cond_2
    invoke-virtual {v0}, Lcom/reandroid/arsc/value/Entry;->isNull()Z

    move-result p1

    if-nez p1, :cond_3

    return-object v0

    :cond_3
    const/4 p1, 0x1

    invoke-virtual {p2, p1}, Lcom/reandroid/arsc/model/ResourceEntry;->iterator(Z)Ljava/util/Iterator;

    move-result-object p1

    :cond_4
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_5

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/reandroid/arsc/value/Entry;

    invoke-direct {p0, p2}, Lcom/reandroid/apk/FrameworkOptimizer;->isReferenceEntry(Lcom/reandroid/arsc/value/Entry;)Z

    move-result p3

    if-nez p3, :cond_4

    invoke-virtual {p2}, Lcom/reandroid/arsc/value/Entry;->isNull()Z

    move-result p3

    if-nez p3, :cond_4

    return-object p2

    :cond_5
    return-object v1
.end method

.method private getFrameworkTable()Lcom/reandroid/arsc/model/FrameworkTable;
    .locals 2

    iget-object v0, p0, Lcom/reandroid/apk/FrameworkOptimizer;->frameworkApk:Lcom/reandroid/apk/ApkModule;

    invoke-virtual {v0}, Lcom/reandroid/apk/ApkModule;->getTableBlock()Lcom/reandroid/arsc/chunk/TableBlock;

    move-result-object v0

    instance-of v1, v0, Lcom/reandroid/arsc/model/FrameworkTable;

    if-eqz v1, :cond_0

    check-cast v0, Lcom/reandroid/arsc/model/FrameworkTable;

    return-object v0

    :cond_0
    invoke-direct {p0, v0}, Lcom/reandroid/apk/FrameworkOptimizer;->toFramework(Lcom/reandroid/arsc/chunk/TableBlock;)Lcom/reandroid/arsc/model/FrameworkTable;

    move-result-object v0

    iget-object p0, p0, Lcom/reandroid/apk/FrameworkOptimizer;->frameworkApk:Lcom/reandroid/apk/ApkModule;

    invoke-virtual {p0, v0}, Lcom/reandroid/apk/ApkModule;->setTableBlock(Lcom/reandroid/arsc/chunk/TableBlock;)V

    return-object v0
.end method

.method private isReferenceEntry(Lcom/reandroid/arsc/value/Entry;)Z
    .locals 1

    const/4 p0, 0x0

    if-eqz p1, :cond_3

    invoke-virtual {p1}, Lcom/reandroid/arsc/value/Entry;->isNull()Z

    move-result v0

    if-nez v0, :cond_3

    invoke-virtual {p1}, Lcom/reandroid/arsc/value/Entry;->getTableEntry()Lcom/reandroid/arsc/value/TableEntry;

    move-result-object p1

    instance-of v0, p1, Lcom/reandroid/arsc/value/CompoundEntry;

    if-eqz v0, :cond_0

    return p0

    :cond_0
    instance-of v0, p1, Lcom/reandroid/arsc/value/ResTableEntry;

    if-nez v0, :cond_1

    return p0

    :cond_1
    check-cast p1, Lcom/reandroid/arsc/value/ResTableEntry;

    invoke-virtual {p1}, Lcom/reandroid/arsc/value/ResTableEntry;->getValue()Lcom/reandroid/arsc/base/Block;

    move-result-object p1

    check-cast p1, Lcom/reandroid/arsc/value/ResValue;

    invoke-virtual {p1}, Lcom/reandroid/arsc/value/ResValue;->getValueType()Lcom/reandroid/arsc/value/ValueType;

    move-result-object p1

    sget-object v0, Lcom/reandroid/arsc/value/ValueType;->REFERENCE:Lcom/reandroid/arsc/value/ValueType;

    if-eq p1, v0, :cond_2

    sget-object v0, Lcom/reandroid/arsc/value/ValueType;->ATTRIBUTE:Lcom/reandroid/arsc/value/ValueType;

    if-eq p1, v0, :cond_2

    return p0

    :cond_2
    const/4 p0, 0x1

    :cond_3
    return p0
.end method

.method private logError(Ljava/lang/String;Ljava/lang/Throwable;)V
    .locals 0

    iget-object p0, p0, Lcom/reandroid/apk/FrameworkOptimizer;->apkLogger:Lcom/reandroid/apk/APKLogger;

    if-eqz p0, :cond_0

    invoke-interface {p0, p1, p2}, Lcom/reandroid/apk/APKLogger;->logError(Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_0
    return-void
.end method

.method private logVerbose(Ljava/lang/String;)V
    .locals 0

    iget-object p0, p0, Lcom/reandroid/apk/FrameworkOptimizer;->apkLogger:Lcom/reandroid/apk/APKLogger;

    if-eqz p0, :cond_0

    invoke-interface {p0, p1}, Lcom/reandroid/apk/APKLogger;->logVerbose(Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method private optimizeTable(Lcom/reandroid/arsc/model/FrameworkTable;Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;)V
    .locals 4

    invoke-virtual {p1}, Lcom/reandroid/arsc/model/FrameworkTable;->isOptimized()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const-string v0, "Optimizing ..."

    invoke-virtual {p0, v0}, Lcom/reandroid/apk/FrameworkOptimizer;->logMessage(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/reandroid/arsc/model/FrameworkTable;->countBytes()I

    move-result v0

    const/4 v1, 0x0

    if-eqz p2, :cond_2

    invoke-virtual {p2}, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->getVersionCode()Ljava/lang/Integer;

    move-result-object v2

    if-eqz v2, :cond_1

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    goto :goto_0

    :cond_1
    move v2, v1

    :goto_0
    invoke-virtual {p2}, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->getPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-direct {p0, p2}, Lcom/reandroid/apk/FrameworkOptimizer;->compressManifest(Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;)V

    invoke-direct {p0, p2, p1}, Lcom/reandroid/apk/FrameworkOptimizer;->backupManifestValue(Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;Lcom/reandroid/arsc/chunk/TableBlock;)V

    goto :goto_1

    :cond_2
    const-string v3, "framework"

    move v2, v1

    :goto_1
    const-string p2, "Optimizing table ..."

    invoke-virtual {p0, p2}, Lcom/reandroid/apk/FrameworkOptimizer;->logMessage(Ljava/lang/String;)V

    invoke-virtual {p1, v3, v2}, Lcom/reandroid/arsc/model/FrameworkTable;->optimize(Ljava/lang/String;I)V

    invoke-virtual {p1}, Lcom/reandroid/arsc/model/FrameworkTable;->countBytes()I

    move-result p1

    sub-int p1, v0, p1

    int-to-long p1, p1

    const-wide/16 v2, 0x64

    mul-long/2addr p1, v2

    int-to-long v2, v0

    div-long/2addr p1, v2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "Table size reduced by: "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " %"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/apk/FrameworkOptimizer;->logMessage(Ljava/lang/String;)V

    iput-boolean v1, p0, Lcom/reandroid/apk/FrameworkOptimizer;->mOptimizing:Z

    return-void
.end method

.method private toFramework(Lcom/reandroid/arsc/chunk/TableBlock;)Lcom/reandroid/arsc/model/FrameworkTable;
    .locals 2

    const-string v0, "Converting to framework ..."

    invoke-virtual {p0, v0}, Lcom/reandroid/apk/FrameworkOptimizer;->logMessage(Ljava/lang/String;)V

    new-instance v0, Lcom/reandroid/arsc/io/BlockReader;

    invoke-virtual {p1}, Lcom/reandroid/arsc/chunk/TableBlock;->getBytes()[B

    move-result-object p1

    invoke-direct {v0, p1}, Lcom/reandroid/arsc/io/BlockReader;-><init>([B)V

    new-instance p1, Lcom/reandroid/arsc/model/FrameworkTable;

    invoke-direct {p1}, Lcom/reandroid/arsc/model/FrameworkTable;-><init>()V

    :try_start_0
    invoke-virtual {p1, v0}, Lcom/reandroid/arsc/model/FrameworkTable;->readBytes(Lcom/reandroid/arsc/io/BlockReader;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p1

    :catch_0
    move-exception v0

    const-string v1, "Error re-loading framework: "

    invoke-direct {p0, v1, v0}, Lcom/reandroid/apk/FrameworkOptimizer;->logError(Ljava/lang/String;Ljava/lang/Throwable;)V

    return-object p1
.end method


# virtual methods
.method getApkLogger()Lcom/reandroid/apk/APKLogger;
    .locals 0

    iget-object p0, p0, Lcom/reandroid/apk/FrameworkOptimizer;->apkLogger:Lcom/reandroid/apk/APKLogger;

    return-object p0
.end method

.method logMessage(Ljava/lang/String;)V
    .locals 0

    iget-object p0, p0, Lcom/reandroid/apk/FrameworkOptimizer;->apkLogger:Lcom/reandroid/apk/APKLogger;

    if-eqz p0, :cond_0

    invoke-interface {p0, p1}, Lcom/reandroid/apk/APKLogger;->logMessage(Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public optimize()V
    .locals 2

    iget-boolean v0, p0, Lcom/reandroid/apk/FrameworkOptimizer;->mOptimizing:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/reandroid/apk/FrameworkOptimizer;->mOptimizing:Z

    iget-object v0, p0, Lcom/reandroid/apk/FrameworkOptimizer;->frameworkApk:Lcom/reandroid/apk/ApkModule;

    invoke-virtual {v0}, Lcom/reandroid/apk/ApkModule;->hasTableBlock()Z

    move-result v0

    if-nez v0, :cond_1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Don\'t have: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v1, Lcom/reandroid/arsc/chunk/TableBlock;->FILE_NAME:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/reandroid/apk/FrameworkOptimizer;->logMessage(Ljava/lang/String;)V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/reandroid/apk/FrameworkOptimizer;->mOptimizing:Z

    return-void

    :cond_1
    invoke-direct {p0}, Lcom/reandroid/apk/FrameworkOptimizer;->getFrameworkTable()Lcom/reandroid/arsc/model/FrameworkTable;

    move-result-object v0

    iget-object v1, p0, Lcom/reandroid/apk/FrameworkOptimizer;->frameworkApk:Lcom/reandroid/apk/ApkModule;

    invoke-virtual {v1}, Lcom/reandroid/apk/ApkModule;->hasAndroidManifest()Z

    move-result v1

    if-eqz v1, :cond_2

    iget-object v1, p0, Lcom/reandroid/apk/FrameworkOptimizer;->frameworkApk:Lcom/reandroid/apk/ApkModule;

    invoke-virtual {v1}, Lcom/reandroid/apk/ApkModule;->getAndroidManifest()Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;

    move-result-object v1

    goto :goto_0

    :cond_2
    const/4 v1, 0x0

    :goto_0
    invoke-direct {p0, v0, v1}, Lcom/reandroid/apk/FrameworkOptimizer;->optimizeTable(Lcom/reandroid/arsc/model/FrameworkTable;Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;)V

    iget-object v0, p0, Lcom/reandroid/apk/FrameworkOptimizer;->frameworkApk:Lcom/reandroid/apk/ApkModule;

    invoke-virtual {v0}, Lcom/reandroid/apk/ApkModule;->getUncompressedFiles()Lcom/reandroid/apk/UncompressedFiles;

    move-result-object v0

    invoke-virtual {v0}, Lcom/reandroid/apk/UncompressedFiles;->clearExtensions()V

    invoke-virtual {v0}, Lcom/reandroid/apk/UncompressedFiles;->clearPaths()V

    iget-object v0, p0, Lcom/reandroid/apk/FrameworkOptimizer;->frameworkApk:Lcom/reandroid/apk/ApkModule;

    invoke-virtual {v0}, Lcom/reandroid/apk/ApkModule;->getZipEntryMap()Lcom/reandroid/archive/ZipEntryMap;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/reandroid/apk/FrameworkOptimizer;->clearFiles(Lcom/reandroid/archive/ZipEntryMap;)V

    const-string v0, "Optimized"

    invoke-virtual {p0, v0}, Lcom/reandroid/apk/FrameworkOptimizer;->logMessage(Ljava/lang/String;)V

    return-void
.end method

.method public setAPKLogger(Lcom/reandroid/apk/APKLogger;)V
    .locals 0

    iput-object p1, p0, Lcom/reandroid/apk/FrameworkOptimizer;->apkLogger:Lcom/reandroid/apk/APKLogger;

    return-void
.end method
