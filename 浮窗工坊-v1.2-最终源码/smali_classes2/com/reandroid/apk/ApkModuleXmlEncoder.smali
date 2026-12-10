.class public Lcom/reandroid/apk/ApkModuleXmlEncoder;
.super Lcom/reandroid/apk/ApkModuleEncoder;
.source "ApkModuleXmlEncoder.java"


# instance fields
.field private final tableBlockEncoder:Lcom/reandroid/apk/xmlencoder/XMLTableBlockEncoder;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 35
    invoke-direct {p0}, Lcom/reandroid/apk/ApkModuleEncoder;-><init>()V

    .line 36
    new-instance v0, Lcom/reandroid/apk/xmlencoder/XMLTableBlockEncoder;

    invoke-direct {v0}, Lcom/reandroid/apk/xmlencoder/XMLTableBlockEncoder;-><init>()V

    iput-object v0, p0, Lcom/reandroid/apk/ApkModuleXmlEncoder;->tableBlockEncoder:Lcom/reandroid/apk/xmlencoder/XMLTableBlockEncoder;

    return-void
.end method

.method public constructor <init>(Lcom/reandroid/apk/ApkModule;Lcom/reandroid/arsc/chunk/TableBlock;)V
    .locals 1

    .line 38
    invoke-direct {p0}, Lcom/reandroid/apk/ApkModuleEncoder;-><init>()V

    .line 39
    new-instance v0, Lcom/reandroid/apk/xmlencoder/XMLTableBlockEncoder;

    invoke-direct {v0, p1, p2}, Lcom/reandroid/apk/xmlencoder/XMLTableBlockEncoder;-><init>(Lcom/reandroid/apk/ApkModule;Lcom/reandroid/arsc/chunk/TableBlock;)V

    iput-object v0, p0, Lcom/reandroid/apk/ApkModuleXmlEncoder;->tableBlockEncoder:Lcom/reandroid/apk/xmlencoder/XMLTableBlockEncoder;

    return-void
.end method

.method private buildTableBlock(Ljava/io/File;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 55
    iget-object p0, p0, Lcom/reandroid/apk/ApkModuleXmlEncoder;->tableBlockEncoder:Lcom/reandroid/apk/xmlencoder/XMLTableBlockEncoder;

    .line 56
    invoke-virtual {p0, p1}, Lcom/reandroid/apk/xmlencoder/XMLTableBlockEncoder;->scanMainDirectory(Ljava/io/File;)V

    return-void
.end method

.method private encodeManifestBinary(Ljava/io/File;)V
    .locals 2

    .line 59
    new-instance v0, Ljava/io/File;

    sget-object v1, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->FILE_NAME_BIN:Ljava/lang/String;

    invoke-direct {v0, p1, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 60
    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result p1

    if-nez p1, :cond_0

    return-void

    .line 63
    :cond_0
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v1, "Encode binary manifest: "

    invoke-direct {p1, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/apk/ApkModuleXmlEncoder;->logMessage(Ljava/lang/String;)V

    .line 64
    new-instance p1, Lcom/reandroid/archive/FileInputSource;

    sget-object v1, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->FILE_NAME_BIN:Ljava/lang/String;

    invoke-direct {p1, v0, v1}, Lcom/reandroid/archive/FileInputSource;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 66
    sget v0, Lcom/reandroid/archive/Archive;->STORED:I

    invoke-virtual {p1, v0}, Lcom/reandroid/archive/FileInputSource;->setMethod(I)V

    const/4 v0, 0x0

    .line 67
    invoke-virtual {p1, v0}, Lcom/reandroid/archive/FileInputSource;->setSort(I)V

    .line 68
    invoke-virtual {p0}, Lcom/reandroid/apk/ApkModuleXmlEncoder;->getApkModule()Lcom/reandroid/apk/ApkModule;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/apk/ApkModule;->add(Lcom/reandroid/archive/InputSource;)V

    return-void
.end method

.method private encodeManifestXml(Ljava/io/File;)V
    .locals 3

    if-eqz p1, :cond_0

    .line 74
    new-instance v0, Ljava/io/File;

    sget-object v1, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->FILE_NAME:Ljava/lang/String;

    invoke-direct {v0, p1, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 75
    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result p1

    if-nez p1, :cond_1

    :cond_0
    return-void

    .line 78
    :cond_1
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v1, "Add manifest: "

    invoke-direct {p1, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/apk/ApkModuleXmlEncoder;->logMessage(Ljava/lang/String;)V

    .line 79
    invoke-virtual {p0}, Lcom/reandroid/apk/ApkModuleXmlEncoder;->getApkModule()Lcom/reandroid/apk/ApkModule;

    move-result-object p1

    invoke-virtual {p1}, Lcom/reandroid/apk/ApkModule;->getTableBlock()Lcom/reandroid/arsc/chunk/TableBlock;

    move-result-object p1

    .line 81
    iget-object v1, p0, Lcom/reandroid/apk/ApkModuleXmlEncoder;->tableBlockEncoder:Lcom/reandroid/apk/xmlencoder/XMLTableBlockEncoder;

    invoke-virtual {v1}, Lcom/reandroid/apk/xmlencoder/XMLTableBlockEncoder;->getMainPackageId()Ljava/lang/Integer;

    move-result-object v1

    if-eqz v1, :cond_2

    .line 83
    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-virtual {p1, v1}, Lcom/reandroid/arsc/chunk/TableBlock;->pickOne(I)Lcom/reandroid/arsc/chunk/PackageBlock;

    move-result-object v1

    goto :goto_0

    .line 85
    :cond_2
    invoke-virtual {p1}, Lcom/reandroid/arsc/chunk/TableBlock;->pickOne()Lcom/reandroid/arsc/chunk/PackageBlock;

    move-result-object v1

    :goto_0
    if-eqz v1, :cond_3

    .line 88
    invoke-virtual {p1, v1}, Lcom/reandroid/arsc/chunk/TableBlock;->setCurrentPackage(Lcom/reandroid/arsc/chunk/PackageBlock;)V

    .line 90
    :cond_3
    new-instance v1, Lcom/reandroid/xml/source/XMLFileParserSource;

    sget-object v2, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->FILE_NAME:Ljava/lang/String;

    invoke-direct {v1, v2, v0}, Lcom/reandroid/xml/source/XMLFileParserSource;-><init>(Ljava/lang/String;Ljava/io/File;)V

    .line 92
    new-instance v0, Lcom/reandroid/apk/xmlencoder/XMLEncodeSource;

    .line 93
    invoke-virtual {p1}, Lcom/reandroid/arsc/chunk/TableBlock;->pickOne()Lcom/reandroid/arsc/chunk/PackageBlock;

    move-result-object p1

    invoke-direct {v0, p1, v1}, Lcom/reandroid/apk/xmlencoder/XMLEncodeSource;-><init>(Lcom/reandroid/arsc/chunk/PackageBlock;Lcom/reandroid/xml/source/XMLParserSource;)V

    .line 94
    invoke-virtual {p0}, Lcom/reandroid/apk/ApkModuleXmlEncoder;->getApkLogger()Lcom/reandroid/apk/APKLogger;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/reandroid/apk/xmlencoder/XMLEncodeSource;->setApkLogger(Lcom/reandroid/apk/APKLogger;)V

    .line 95
    sget p1, Lcom/reandroid/archive/Archive;->STORED:I

    invoke-virtual {v0, p1}, Lcom/reandroid/apk/xmlencoder/XMLEncodeSource;->setMethod(I)V

    const/4 p1, 0x0

    .line 96
    invoke-virtual {v0, p1}, Lcom/reandroid/apk/xmlencoder/XMLEncodeSource;->setSort(I)V

    .line 97
    invoke-virtual {p0}, Lcom/reandroid/apk/ApkModuleXmlEncoder;->getApkModule()Lcom/reandroid/apk/ApkModule;

    move-result-object p0

    invoke-virtual {p0, v0}, Lcom/reandroid/apk/ApkModule;->add(Lcom/reandroid/archive/InputSource;)V

    return-void
.end method

.method private encodeResFile(Ljava/io/File;Ljava/io/File;)V
    .locals 3

    .line 111
    invoke-static {p1, p2}, Lcom/reandroid/apk/ApkUtil;->toArchivePath(Ljava/io/File;Ljava/io/File;)Ljava/lang/String;

    move-result-object p1

    .line 112
    invoke-virtual {p0, p1}, Lcom/reandroid/apk/ApkModuleXmlEncoder;->logVerbose(Ljava/lang/String;)V

    .line 113
    invoke-direct {p0, p1}, Lcom/reandroid/apk/ApkModuleXmlEncoder;->getEntry(Ljava/lang/String;)Lcom/reandroid/arsc/value/Entry;

    move-result-object v0

    if-nez v0, :cond_0

    .line 115
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "Un registered file: "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/apk/ApkModuleXmlEncoder;->logMessage(Ljava/lang/String;)V

    return-void

    .line 118
    :cond_0
    invoke-virtual {p2}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v1

    const-string v2, ".xml"

    invoke-virtual {v1, v2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 119
    new-instance v1, Lcom/reandroid/xml/source/XMLFileParserSource;

    invoke-direct {v1, p1, p2}, Lcom/reandroid/xml/source/XMLFileParserSource;-><init>(Ljava/lang/String;Ljava/io/File;)V

    .line 121
    new-instance p1, Lcom/reandroid/apk/xmlencoder/XMLEncodeSource;

    .line 122
    invoke-virtual {v0}, Lcom/reandroid/arsc/value/Entry;->getPackageBlock()Lcom/reandroid/arsc/chunk/PackageBlock;

    move-result-object p2

    invoke-direct {p1, p2, v1}, Lcom/reandroid/apk/xmlencoder/XMLEncodeSource;-><init>(Lcom/reandroid/arsc/chunk/PackageBlock;Lcom/reandroid/xml/source/XMLParserSource;)V

    .line 123
    invoke-virtual {p0}, Lcom/reandroid/apk/ApkModuleXmlEncoder;->getApkLogger()Lcom/reandroid/apk/APKLogger;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/reandroid/apk/xmlencoder/XMLEncodeSource;->setApkLogger(Lcom/reandroid/apk/APKLogger;)V

    .line 124
    invoke-virtual {p0}, Lcom/reandroid/apk/ApkModuleXmlEncoder;->getApkModule()Lcom/reandroid/apk/ApkModule;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/apk/ApkModule;->add(Lcom/reandroid/archive/InputSource;)V

    return-void

    .line 126
    :cond_1
    new-instance v0, Lcom/reandroid/archive/FileInputSource;

    invoke-direct {v0, p2, p1}, Lcom/reandroid/archive/FileInputSource;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 127
    invoke-virtual {p0}, Lcom/reandroid/apk/ApkModuleXmlEncoder;->getApkModule()Lcom/reandroid/apk/ApkModule;

    move-result-object p0

    invoke-virtual {p0, v0}, Lcom/reandroid/apk/ApkModule;->add(Lcom/reandroid/archive/InputSource;)V

    return-void
.end method

.method private getEntry(Ljava/lang/String;)Lcom/reandroid/arsc/value/Entry;
    .locals 0

    .line 131
    invoke-virtual {p0}, Lcom/reandroid/apk/ApkModuleXmlEncoder;->getApkModule()Lcom/reandroid/apk/ApkModule;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/apk/ApkModule;->listReferencedEntries(Ljava/lang/String;)Ljava/util/List;

    move-result-object p0

    .line 132
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result p1

    if-lez p1, :cond_0

    const/4 p1, 0x0

    .line 133
    invoke-interface {p0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/reandroid/arsc/value/Entry;

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method private scanResFilesDirectory(Ljava/io/File;)V
    .locals 2

    .line 100
    new-instance v0, Ljava/io/File;

    sget-object v1, Lcom/reandroid/arsc/chunk/TableBlock;->RES_FILES_DIRECTORY_NAME:Ljava/lang/String;

    invoke-direct {v0, p1, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 101
    invoke-virtual {v0}, Ljava/io/File;->isDirectory()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 104
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v1, "Searching files: "

    invoke-direct {p1, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/apk/ApkModuleXmlEncoder;->logMessage(Ljava/lang/String;)V

    .line 105
    invoke-static {v0}, Lcom/reandroid/apk/ApkUtil;->recursiveFiles(Ljava/io/File;)Ljava/util/List;

    move-result-object p1

    .line 106
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/io/File;

    .line 107
    invoke-direct {p0, v0, v1}, Lcom/reandroid/apk/ApkModuleXmlEncoder;->encodeResFile(Ljava/io/File;Ljava/io/File;)V

    goto :goto_0

    :cond_0
    return-void
.end method


# virtual methods
.method public buildResources(Ljava/io/File;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 44
    invoke-direct {p0, p1}, Lcom/reandroid/apk/ApkModuleXmlEncoder;->encodeManifestBinary(Ljava/io/File;)V

    .line 45
    invoke-direct {p0, p1}, Lcom/reandroid/apk/ApkModuleXmlEncoder;->buildTableBlock(Ljava/io/File;)V

    .line 46
    invoke-direct {p0, p1}, Lcom/reandroid/apk/ApkModuleXmlEncoder;->encodeManifestXml(Ljava/io/File;)V

    .line 47
    invoke-direct {p0, p1}, Lcom/reandroid/apk/ApkModuleXmlEncoder;->scanResFilesDirectory(Ljava/io/File;)V

    return-void
.end method

.method public getApkModule()Lcom/reandroid/apk/ApkModule;
    .locals 0

    .line 51
    iget-object p0, p0, Lcom/reandroid/apk/ApkModuleXmlEncoder;->tableBlockEncoder:Lcom/reandroid/apk/xmlencoder/XMLTableBlockEncoder;

    invoke-virtual {p0}, Lcom/reandroid/apk/xmlencoder/XMLTableBlockEncoder;->getApkModule()Lcom/reandroid/apk/ApkModule;

    move-result-object p0

    return-object p0
.end method

.method public setApkLogger(Lcom/reandroid/apk/APKLogger;)V
    .locals 0

    .line 139
    invoke-super {p0, p1}, Lcom/reandroid/apk/ApkModuleEncoder;->setApkLogger(Lcom/reandroid/apk/APKLogger;)V

    .line 140
    iget-object p0, p0, Lcom/reandroid/apk/ApkModuleXmlEncoder;->tableBlockEncoder:Lcom/reandroid/apk/xmlencoder/XMLTableBlockEncoder;

    invoke-virtual {p0, p1}, Lcom/reandroid/apk/xmlencoder/XMLTableBlockEncoder;->setApkLogger(Lcom/reandroid/apk/APKLogger;)V

    return-void
.end method
