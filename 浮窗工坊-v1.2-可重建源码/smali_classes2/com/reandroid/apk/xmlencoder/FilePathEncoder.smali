.class public Lcom/reandroid/apk/xmlencoder/FilePathEncoder;
.super Ljava/lang/Object;
.source "FilePathEncoder.java"


# instance fields
.field private final apkModule:Lcom/reandroid/apk/ApkModule;

.field private mCurrentPackage:Lcom/reandroid/arsc/chunk/PackageBlock;

.field private mLogger:Lcom/reandroid/apk/APKLogger;


# direct methods
.method public constructor <init>(Lcom/reandroid/apk/ApkModule;)V
    .locals 0

    .line 40
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 41
    iput-object p1, p0, Lcom/reandroid/apk/xmlencoder/FilePathEncoder;->apkModule:Lcom/reandroid/apk/ApkModule;

    .line 42
    invoke-virtual {p1}, Lcom/reandroid/apk/ApkModule;->getApkLogger()Lcom/reandroid/apk/APKLogger;

    move-result-object p1

    iput-object p1, p0, Lcom/reandroid/apk/xmlencoder/FilePathEncoder;->mLogger:Lcom/reandroid/apk/APKLogger;

    return-void
.end method

.method private addInputSource(Lcom/reandroid/archive/InputSource;)V
    .locals 0

    if-eqz p1, :cond_0

    .line 132
    iget-object p0, p0, Lcom/reandroid/apk/xmlencoder/FilePathEncoder;->apkModule:Lcom/reandroid/apk/ApkModule;

    invoke-virtual {p0, p1}, Lcom/reandroid/apk/ApkModule;->add(Lcom/reandroid/archive/InputSource;)V

    :cond_0
    return-void
.end method

.method private createInputSource(Lcom/reandroid/arsc/chunk/PackageBlock;Ljava/lang/String;Ljava/io/File;)Lcom/reandroid/archive/InputSource;
    .locals 1

    .line 102
    invoke-direct {p0, p3}, Lcom/reandroid/apk/xmlencoder/FilePathEncoder;->isXmlFile(Ljava/io/File;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 103
    invoke-direct {p0, p1, p2, p3}, Lcom/reandroid/apk/xmlencoder/FilePathEncoder;->createXMLEncodeInputSource(Lcom/reandroid/arsc/chunk/PackageBlock;Ljava/lang/String;Ljava/io/File;)Lcom/reandroid/archive/InputSource;

    move-result-object p0

    return-object p0

    .line 105
    :cond_0
    invoke-direct {p0, p2, p3}, Lcom/reandroid/apk/xmlencoder/FilePathEncoder;->createRawFileInputSource(Ljava/lang/String;Ljava/io/File;)Lcom/reandroid/archive/InputSource;

    move-result-object p0

    return-object p0
.end method

.method private createRawFileInputSource(Ljava/lang/String;Ljava/io/File;)Lcom/reandroid/archive/InputSource;
    .locals 0

    .line 108
    new-instance p0, Lcom/reandroid/archive/FileInputSource;

    invoke-direct {p0, p2, p1}, Lcom/reandroid/archive/FileInputSource;-><init>(Ljava/io/File;Ljava/lang/String;)V

    const/4 p1, 0x0

    .line 109
    invoke-virtual {p0, p1}, Lcom/reandroid/archive/FileInputSource;->setMethod(I)V

    return-object p0
.end method

.method private createXMLEncodeInputSource(Lcom/reandroid/arsc/chunk/PackageBlock;Ljava/lang/String;Ljava/io/File;)Lcom/reandroid/archive/InputSource;
    .locals 1

    .line 113
    new-instance v0, Lcom/reandroid/xml/source/XMLFileParserSource;

    invoke-direct {v0, p2, p3}, Lcom/reandroid/xml/source/XMLFileParserSource;-><init>(Ljava/lang/String;Ljava/io/File;)V

    .line 114
    new-instance p2, Lcom/reandroid/apk/xmlencoder/XMLEncodeSource;

    invoke-direct {p2, p1, v0}, Lcom/reandroid/apk/xmlencoder/XMLEncodeSource;-><init>(Lcom/reandroid/arsc/chunk/PackageBlock;Lcom/reandroid/xml/source/XMLParserSource;)V

    .line 115
    iget-object p0, p0, Lcom/reandroid/apk/xmlencoder/FilePathEncoder;->mLogger:Lcom/reandroid/apk/APKLogger;

    invoke-virtual {p2, p0}, Lcom/reandroid/apk/xmlencoder/XMLEncodeSource;->setApkLogger(Lcom/reandroid/apk/APKLogger;)V

    return-object p2
.end method

.method private getCurrentPackage()Lcom/reandroid/arsc/chunk/PackageBlock;
    .locals 1

    .line 45
    iget-object v0, p0, Lcom/reandroid/apk/xmlencoder/FilePathEncoder;->mCurrentPackage:Lcom/reandroid/arsc/chunk/PackageBlock;

    if-nez v0, :cond_2

    .line 47
    iget-object v0, p0, Lcom/reandroid/apk/xmlencoder/FilePathEncoder;->apkModule:Lcom/reandroid/apk/ApkModule;

    invoke-virtual {v0}, Lcom/reandroid/apk/ApkModule;->getTableBlock()Lcom/reandroid/arsc/chunk/TableBlock;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 51
    invoke-virtual {v0}, Lcom/reandroid/arsc/chunk/TableBlock;->pickOne()Lcom/reandroid/arsc/chunk/PackageBlock;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 55
    iput-object v0, p0, Lcom/reandroid/apk/xmlencoder/FilePathEncoder;->mCurrentPackage:Lcom/reandroid/arsc/chunk/PackageBlock;

    return-object v0

    .line 53
    :cond_0
    new-instance p0, Ljava/lang/NullPointerException;

    const-string v0, "PackageBlock == null"

    invoke-direct {p0, v0}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 49
    :cond_1
    new-instance p0, Ljava/lang/NullPointerException;

    const-string v0, "TableBlock == null"

    invoke-direct {p0, v0}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_2
    return-object v0
.end method

.method private isXmlFile(Ljava/io/File;)Z
    .locals 3

    .line 119
    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v0

    .line 120
    const-string v1, ".xml"

    invoke-virtual {v0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 123
    :cond_0
    invoke-static {p1}, Lcom/reandroid/apk/xmlencoder/EncodeUtil;->getTypeNameFromResFile(Ljava/io/File;)Ljava/lang/String;

    move-result-object v0

    .line 124
    const-string v2, "raw"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    const/4 p0, 0x1

    return p0

    .line 127
    :cond_1
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "WARN: Using un-encoded raw xml: "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/reandroid/apk/xmlencoder/FilePathEncoder;->logMessage(Ljava/lang/String;)V

    return v1
.end method

.method private logMessage(Ljava/lang/String;)V
    .locals 0

    .line 139
    iget-object p0, p0, Lcom/reandroid/apk/xmlencoder/FilePathEncoder;->mLogger:Lcom/reandroid/apk/APKLogger;

    if-eqz p0, :cond_0

    .line 141
    invoke-interface {p0, p1}, Lcom/reandroid/apk/APKLogger;->logMessage(Ljava/lang/String;)V

    :cond_0
    return-void
.end method


# virtual methods
.method public encodePackageResDir(Lcom/reandroid/arsc/chunk/PackageBlock;Ljava/io/File;)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 61
    iput-object p1, p0, Lcom/reandroid/apk/xmlencoder/FilePathEncoder;->mCurrentPackage:Lcom/reandroid/arsc/chunk/PackageBlock;

    .line 63
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    sget-object v0, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    .line 64
    invoke-virtual {p2}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 65
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Scan: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/reandroid/apk/xmlencoder/FilePathEncoder;->logMessage(Ljava/lang/String;)V

    .line 66
    invoke-static {p2}, Lcom/reandroid/apk/ApkUtil;->listDirectories(Ljava/io/File;)Ljava/util/List;

    move-result-object p2

    .line 67
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    const/4 v0, 0x0

    :cond_0
    :goto_0
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/io/File;

    .line 68
    invoke-virtual {v1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x1

    invoke-static {v2, v3}, Lcom/reandroid/apk/ApkUtil;->isValuesDirectoryName(Ljava/lang/String;Z)Z

    move-result v2

    if-nez v2, :cond_0

    .line 71
    invoke-virtual {p0, v1}, Lcom/reandroid/apk/xmlencoder/FilePathEncoder;->encodeTypeDir(Ljava/io/File;)I

    move-result v1

    add-int/2addr v0, v1

    goto :goto_0

    .line 73
    :cond_1
    new-instance p2, Ljava/lang/StringBuilder;

    const-string v1, "Scanned "

    invoke-direct {p2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v0, " files: "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/reandroid/apk/xmlencoder/FilePathEncoder;->logMessage(Ljava/lang/String;)V

    return-void
.end method

.method public encodeTypeDir(Ljava/io/File;)I
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 76
    invoke-static {p1, v0}, Lcom/reandroid/apk/ApkUtil;->listFiles(Ljava/io/File;Ljava/lang/String;)Ljava/util/List;

    move-result-object p1

    .line 77
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/io/File;

    .line 78
    invoke-virtual {p0, v1}, Lcom/reandroid/apk/xmlencoder/FilePathEncoder;->encodeTypeFileEntry(Ljava/io/File;)V

    goto :goto_0

    .line 80
    :cond_0
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p0

    return p0
.end method

.method public encodeTypeFileEntry(Ljava/io/File;)V
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 83
    invoke-static {p1}, Lcom/reandroid/apk/xmlencoder/EncodeUtil;->getTypeNameFromResFile(Ljava/io/File;)Ljava/lang/String;

    move-result-object v0

    .line 84
    invoke-static {p1}, Lcom/reandroid/apk/xmlencoder/EncodeUtil;->getQualifiersFromResFile(Ljava/io/File;)Ljava/lang/String;

    move-result-object v1

    .line 85
    invoke-static {p1}, Lcom/reandroid/apk/xmlencoder/EncodeUtil;->getEntryNameFromResFile(Ljava/io/File;)Ljava/lang/String;

    move-result-object v2

    .line 86
    invoke-static {p1}, Lcom/reandroid/apk/xmlencoder/EncodeUtil;->getEntryPathFromResFile(Ljava/io/File;)Ljava/lang/String;

    move-result-object v3

    .line 88
    invoke-direct {p0}, Lcom/reandroid/apk/xmlencoder/FilePathEncoder;->getCurrentPackage()Lcom/reandroid/arsc/chunk/PackageBlock;

    move-result-object v4

    .line 89
    invoke-virtual {v4}, Lcom/reandroid/arsc/chunk/PackageBlock;->getTableBlock()Lcom/reandroid/arsc/chunk/TableBlock;

    move-result-object v5

    .line 90
    invoke-virtual {v5, v4, v0, v2}, Lcom/reandroid/arsc/chunk/TableBlock;->getLocalResource(Lcom/reandroid/arsc/chunk/PackageBlock;Ljava/lang/String;Ljava/lang/String;)Lcom/reandroid/arsc/model/ResourceEntry;

    move-result-object v4

    if-eqz v4, :cond_0

    .line 95
    invoke-virtual {v4, v1}, Lcom/reandroid/arsc/model/ResourceEntry;->getOrCreate(Ljava/lang/String;)Lcom/reandroid/arsc/value/Entry;

    move-result-object v0

    .line 96
    invoke-virtual {v0, v3}, Lcom/reandroid/arsc/value/Entry;->setValueAsString(Ljava/lang/String;)Lcom/reandroid/arsc/value/ResValue;

    .line 98
    invoke-virtual {v4}, Lcom/reandroid/arsc/model/ResourceEntry;->getPackageBlock()Lcom/reandroid/arsc/chunk/PackageBlock;

    move-result-object v0

    .line 97
    invoke-direct {p0, v0, v3, p1}, Lcom/reandroid/apk/xmlencoder/FilePathEncoder;->createInputSource(Lcom/reandroid/arsc/chunk/PackageBlock;Ljava/lang/String;Ljava/io/File;)Lcom/reandroid/archive/InputSource;

    move-result-object p1

    .line 99
    invoke-direct {p0, p1}, Lcom/reandroid/apk/xmlencoder/FilePathEncoder;->addInputSource(Lcom/reandroid/archive/InputSource;)V

    return-void

    .line 92
    :cond_0
    new-instance p0, Lcom/reandroid/arsc/coder/xml/XmlEncodeException;

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v1, "Local resource not defined: @"

    invoke-direct {p1, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "/"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, ", for path: "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/reandroid/arsc/coder/xml/XmlEncodeException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public setApkLogger(Lcom/reandroid/apk/APKLogger;)V
    .locals 0

    .line 136
    iput-object p1, p0, Lcom/reandroid/apk/xmlencoder/FilePathEncoder;->mLogger:Lcom/reandroid/apk/APKLogger;

    return-void
.end method
