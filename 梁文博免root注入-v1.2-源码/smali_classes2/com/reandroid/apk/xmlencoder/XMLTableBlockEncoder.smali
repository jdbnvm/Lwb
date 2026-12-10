.class public Lcom/reandroid/apk/xmlencoder/XMLTableBlockEncoder;
.super Ljava/lang/Object;


# instance fields
.field private apkLogger:Lcom/reandroid/apk/APKLogger;

.field private final apkModule:Lcom/reandroid/apk/ApkModule;

.field private mMainPackageId:Ljava/lang/Integer;

.field private final nonTypeValueFiles:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/io/File;",
            ">;"
        }
    .end annotation
.end field

.field private final parsedFiles:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/io/File;",
            ">;"
        }
    .end annotation
.end field

.field private final tableBlock:Lcom/reandroid/arsc/chunk/TableBlock;


# direct methods
.method public constructor <init>()V
    .locals 3

    new-instance v0, Lcom/reandroid/apk/ApkModule;

    new-instance v1, Lcom/reandroid/archive/ZipEntryMap;

    invoke-direct {v1}, Lcom/reandroid/archive/ZipEntryMap;-><init>()V

    const-string v2, "encoded"

    invoke-direct {v0, v2, v1}, Lcom/reandroid/apk/ApkModule;-><init>(Ljava/lang/String;Lcom/reandroid/archive/ZipEntryMap;)V

    new-instance v1, Lcom/reandroid/arsc/chunk/TableBlock;

    invoke-direct {v1}, Lcom/reandroid/arsc/chunk/TableBlock;-><init>()V

    invoke-direct {p0, v0, v1}, Lcom/reandroid/apk/xmlencoder/XMLTableBlockEncoder;-><init>(Lcom/reandroid/apk/ApkModule;Lcom/reandroid/arsc/chunk/TableBlock;)V

    return-void
.end method

.method public constructor <init>(Lcom/reandroid/apk/ApkModule;Lcom/reandroid/arsc/chunk/TableBlock;)V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lcom/reandroid/apk/xmlencoder/XMLTableBlockEncoder;->parsedFiles:Ljava/util/Set;

    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lcom/reandroid/apk/xmlencoder/XMLTableBlockEncoder;->nonTypeValueFiles:Ljava/util/Set;

    iput-object p1, p0, Lcom/reandroid/apk/xmlencoder/XMLTableBlockEncoder;->apkModule:Lcom/reandroid/apk/ApkModule;

    iput-object p2, p0, Lcom/reandroid/apk/xmlencoder/XMLTableBlockEncoder;->tableBlock:Lcom/reandroid/arsc/chunk/TableBlock;

    invoke-virtual {p1}, Lcom/reandroid/apk/ApkModule;->hasTableBlock()Z

    move-result v0

    if-nez v0, :cond_0

    new-instance v0, Lcom/reandroid/archive/BlockInputSource;

    sget-object v1, Lcom/reandroid/arsc/chunk/TableBlock;->FILE_NAME:Ljava/lang/String;

    invoke-direct {v0, v1, p2}, Lcom/reandroid/archive/BlockInputSource;-><init>(Ljava/lang/String;Lcom/reandroid/arsc/base/Block;)V

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/reandroid/archive/BlockInputSource;->setMethod(I)V

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/reandroid/archive/BlockInputSource;->setSort(I)V

    invoke-virtual {p1, p2}, Lcom/reandroid/apk/ApkModule;->setTableBlock(Lcom/reandroid/arsc/chunk/TableBlock;)V

    invoke-virtual {p1, v1}, Lcom/reandroid/apk/ApkModule;->setLoadDefaultFramework(Z)V

    :cond_0
    invoke-virtual {p1}, Lcom/reandroid/apk/ApkModule;->getApkLogger()Lcom/reandroid/apk/APKLogger;

    move-result-object p1

    iput-object p1, p0, Lcom/reandroid/apk/xmlencoder/XMLTableBlockEncoder;->apkLogger:Lcom/reandroid/apk/APKLogger;

    return-void
.end method

.method private addNonTypeValueFile(Ljava/io/File;)Z
    .locals 3

    iget-object v0, p0, Lcom/reandroid/apk/xmlencoder/XMLTableBlockEncoder;->nonTypeValueFiles:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    return v1

    :cond_0
    sget-object v0, Lcom/reandroid/arsc/chunk/Overlayable;->FILE_NAME_XML:Ljava/lang/String;

    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object p0, p0, Lcom/reandroid/apk/xmlencoder/XMLTableBlockEncoder;->nonTypeValueFiles:Ljava/util/Set;

    invoke-interface {p0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    return v1

    :cond_1
    const/4 p0, 0x0

    return p0
.end method

.method private addParsedFiles(Ljava/io/File;)V
    .locals 0

    iget-object p0, p0, Lcom/reandroid/apk/xmlencoder/XMLTableBlockEncoder;->parsedFiles:Ljava/util/Set;

    invoke-interface {p0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method private encodeAttrs(Ljava/util/List;)V
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/io/File;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/xmlpull/v1/XmlPullParserException;
        }
    .end annotation

    const-string v0, "Encoding attrs ..."

    invoke-direct {p0, v0}, Lcom/reandroid/apk/xmlencoder/XMLTableBlockEncoder;->logMessage(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/reandroid/apk/xmlencoder/XMLTableBlockEncoder;->getTableBlock()Lcom/reandroid/arsc/chunk/TableBlock;

    move-result-object v0

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_0
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/io/File;

    invoke-direct {p0, v1}, Lcom/reandroid/apk/xmlencoder/XMLTableBlockEncoder;->addParsedFiles(Ljava/io/File;)V

    invoke-virtual {v0, v1}, Lcom/reandroid/arsc/chunk/TableBlock;->getPackageBlockByTag(Ljava/lang/Object;)Lcom/reandroid/arsc/chunk/PackageBlock;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/reandroid/arsc/chunk/TableBlock;->setCurrentPackage(Lcom/reandroid/arsc/chunk/PackageBlock;)V

    invoke-direct {p0, v1}, Lcom/reandroid/apk/xmlencoder/XMLTableBlockEncoder;->listAttrs(Ljava/io/File;)Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v3

    if-eqz v3, :cond_0

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/io/File;

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "Encoding: "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const/4 v5, 0x4

    invoke-static {v3, v5}, Lcom/reandroid/utils/io/FileUtil;->shortPath(Ljava/io/File;I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {p0, v4}, Lcom/reandroid/apk/xmlencoder/XMLTableBlockEncoder;->logVerbose(Ljava/lang/String;)V

    invoke-static {}, Lcom/reandroid/arsc/coder/xml/XmlCoder;->getInstance()Lcom/reandroid/arsc/coder/xml/XmlCoder;

    move-result-object v4

    iget-object v4, v4, Lcom/reandroid/arsc/coder/xml/XmlCoder;->VALUES_XML:Lcom/reandroid/arsc/coder/xml/XmlCoder$ValuesXml;

    invoke-virtual {v4, v3, v2}, Lcom/reandroid/arsc/coder/xml/XmlCoder$ValuesXml;->encode(Ljava/io/File;Lcom/reandroid/arsc/chunk/PackageBlock;)V

    invoke-direct {p0, v3}, Lcom/reandroid/apk/xmlencoder/XMLTableBlockEncoder;->addParsedFiles(Ljava/io/File;)V

    goto :goto_1

    :cond_1
    invoke-virtual {v2}, Lcom/reandroid/arsc/chunk/PackageBlock;->sortTypes()V

    goto :goto_0

    :cond_2
    return-void
.end method

.method private encodeNonTypeValue(Ljava/io/File;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/xmlpull/v1/XmlPullParserException;
        }
    .end annotation

    invoke-direct {p0, p1}, Lcom/reandroid/apk/xmlencoder/XMLTableBlockEncoder;->isAlreadyParsed(Ljava/io/File;)Z

    move-result v0

    if-nez v0, :cond_0

    invoke-direct {p0, p1}, Lcom/reandroid/apk/xmlencoder/XMLTableBlockEncoder;->addParsedFiles(Ljava/io/File;)V

    sget-object v0, Lcom/reandroid/arsc/chunk/Overlayable;->FILE_NAME_XML:Ljava/lang/String;

    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-direct {p0, p1}, Lcom/reandroid/apk/xmlencoder/XMLTableBlockEncoder;->encodeOverlayable(Ljava/io/File;)V

    :cond_0
    return-void
.end method

.method private encodeNonTypeValues(Ljava/util/List;)V
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/io/File;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/xmlpull/v1/XmlPullParserException;
        }
    .end annotation

    iget-object v0, p0, Lcom/reandroid/apk/xmlencoder/XMLTableBlockEncoder;->nonTypeValueFiles:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_2

    invoke-virtual {p0}, Lcom/reandroid/apk/xmlencoder/XMLTableBlockEncoder;->getTableBlock()Lcom/reandroid/arsc/chunk/TableBlock;

    move-result-object v1

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/io/File;

    invoke-direct {p0, v2}, Lcom/reandroid/apk/xmlencoder/XMLTableBlockEncoder;->addParsedFiles(Ljava/io/File;)V

    invoke-virtual {v1, v2}, Lcom/reandroid/arsc/chunk/TableBlock;->getPackageBlockByTag(Ljava/lang/Object;)Lcom/reandroid/arsc/chunk/PackageBlock;

    move-result-object v3

    invoke-virtual {v1, v3}, Lcom/reandroid/arsc/chunk/TableBlock;->setCurrentPackage(Lcom/reandroid/arsc/chunk/PackageBlock;)V

    invoke-virtual {v2}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v2

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_1
    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_0

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/io/File;

    invoke-virtual {v4}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v5

    invoke-virtual {v5}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v5

    new-instance v6, Ljava/io/File;

    sget-object v7, Lcom/reandroid/arsc/chunk/PackageBlock;->VALUES_DIRECTORY_NAME:Ljava/lang/String;

    invoke-direct {v6, v5, v7}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v2, v6}, Ljava/io/File;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_1

    invoke-direct {p0, v4}, Lcom/reandroid/apk/xmlencoder/XMLTableBlockEncoder;->encodeNonTypeValue(Ljava/io/File;)V

    goto :goto_0

    :cond_2
    return-void
.end method

.method private encodeOverlayable(Ljava/io/File;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/xmlpull/v1/XmlPullParserException;
        }
    .end annotation

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Encode: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const/4 v1, 0x4

    invoke-static {p1, v1}, Lcom/reandroid/utils/io/FileUtil;->shortPath(Ljava/io/File;I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/reandroid/apk/xmlencoder/XMLTableBlockEncoder;->logMessage(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/reandroid/apk/xmlencoder/XMLTableBlockEncoder;->getTableBlock()Lcom/reandroid/arsc/chunk/TableBlock;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/TableBlock;->getCurrentPackage()Lcom/reandroid/arsc/chunk/PackageBlock;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/PackageBlock;->getOverlayableList()Lcom/reandroid/arsc/list/OverlayableList;

    move-result-object p0

    invoke-static {p1}, Lcom/reandroid/xml/XMLFactory;->newPullParser(Ljava/io/File;)Lorg/xmlpull/v1/XmlPullParser;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/list/OverlayableList;->parse(Lorg/xmlpull/v1/XmlPullParser;)V

    return-void
.end method

.method private encodeResDir(Ljava/io/File;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/xmlpull/v1/XmlPullParserException;
        }
    .end annotation

    invoke-direct {p0, p1}, Lcom/reandroid/apk/xmlencoder/XMLTableBlockEncoder;->preloadStyledStrings(Ljava/io/File;)V

    invoke-static {p1}, Lcom/reandroid/apk/ApkUtil;->listValuesDirectory(Ljava/io/File;)Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/io/File;

    invoke-direct {p0, v0}, Lcom/reandroid/apk/xmlencoder/XMLTableBlockEncoder;->encodeValuesDir(Ljava/io/File;)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method private encodeValues(Ljava/util/List;)V
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/io/File;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/xmlpull/v1/XmlPullParserException;
        }
    .end annotation

    const-string v0, "Encoding values ..."

    invoke-direct {p0, v0}, Lcom/reandroid/apk/xmlencoder/XMLTableBlockEncoder;->logMessage(Ljava/lang/String;)V

    new-instance v0, Lcom/reandroid/apk/xmlencoder/FilePathEncoder;

    invoke-virtual {p0}, Lcom/reandroid/apk/xmlencoder/XMLTableBlockEncoder;->getApkModule()Lcom/reandroid/apk/ApkModule;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/reandroid/apk/xmlencoder/FilePathEncoder;-><init>(Lcom/reandroid/apk/ApkModule;)V

    invoke-virtual {p0}, Lcom/reandroid/apk/xmlencoder/XMLTableBlockEncoder;->getTableBlock()Lcom/reandroid/arsc/chunk/TableBlock;

    move-result-object v1

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/io/File;

    invoke-direct {p0, v2}, Lcom/reandroid/apk/xmlencoder/XMLTableBlockEncoder;->addParsedFiles(Ljava/io/File;)V

    invoke-virtual {v1, v2}, Lcom/reandroid/arsc/chunk/TableBlock;->getPackageBlockByTag(Ljava/lang/Object;)Lcom/reandroid/arsc/chunk/PackageBlock;

    move-result-object v3

    invoke-virtual {v1, v3}, Lcom/reandroid/arsc/chunk/TableBlock;->setCurrentPackage(Lcom/reandroid/arsc/chunk/PackageBlock;)V

    invoke-direct {p0, v2}, Lcom/reandroid/apk/xmlencoder/XMLTableBlockEncoder;->toResDirectory(Ljava/io/File;)Ljava/io/File;

    move-result-object v2

    invoke-direct {p0, v2}, Lcom/reandroid/apk/xmlencoder/XMLTableBlockEncoder;->encodeResDir(Ljava/io/File;)V

    invoke-virtual {p0}, Lcom/reandroid/apk/xmlencoder/XMLTableBlockEncoder;->getApkLogger()Lcom/reandroid/apk/APKLogger;

    move-result-object v4

    invoke-virtual {v0, v4}, Lcom/reandroid/apk/xmlencoder/FilePathEncoder;->setApkLogger(Lcom/reandroid/apk/APKLogger;)V

    invoke-virtual {v0, v3, v2}, Lcom/reandroid/apk/xmlencoder/FilePathEncoder;->encodePackageResDir(Lcom/reandroid/arsc/chunk/PackageBlock;Ljava/io/File;)V

    invoke-virtual {v3}, Lcom/reandroid/arsc/chunk/PackageBlock;->sortTypes()V

    invoke-virtual {v3}, Lcom/reandroid/arsc/chunk/PackageBlock;->refresh()V

    goto :goto_0

    :cond_0
    return-void
.end method

.method private encodeValuesDir(Ljava/io/File;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/xmlpull/v1/XmlPullParserException;
        }
    .end annotation

    const-string v0, ".xml"

    invoke-static {p1, v0}, Lcom/reandroid/apk/ApkUtil;->listFiles(Ljava/io/File;Ljava/lang/String;)Ljava/util/List;

    move-result-object p1

    invoke-static {p1}, Lcom/reandroid/apk/xmlencoder/EncodeUtil;->sortValuesXml(Ljava/util/List;)V

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_0
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/io/File;

    invoke-direct {p0, v0}, Lcom/reandroid/apk/xmlencoder/XMLTableBlockEncoder;->isAlreadyParsed(Ljava/io/File;)Z

    move-result v1

    if-nez v1, :cond_0

    invoke-direct {p0, v0}, Lcom/reandroid/apk/xmlencoder/XMLTableBlockEncoder;->addNonTypeValueFile(Ljava/io/File;)Z

    move-result v1

    if-nez v1, :cond_0

    invoke-direct {p0, v0}, Lcom/reandroid/apk/xmlencoder/XMLTableBlockEncoder;->addParsedFiles(Ljava/io/File;)V

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Encoding: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const/4 v2, 0x4

    invoke-static {v0, v2}, Lcom/reandroid/utils/io/FileUtil;->shortPath(Ljava/io/File;I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/reandroid/apk/xmlencoder/XMLTableBlockEncoder;->logVerbose(Ljava/lang/String;)V

    invoke-static {}, Lcom/reandroid/arsc/coder/xml/XmlCoder;->getInstance()Lcom/reandroid/arsc/coder/xml/XmlCoder;

    move-result-object v1

    iget-object v1, v1, Lcom/reandroid/arsc/coder/xml/XmlCoder;->VALUES_XML:Lcom/reandroid/arsc/coder/xml/XmlCoder$ValuesXml;

    invoke-virtual {p0}, Lcom/reandroid/apk/xmlencoder/XMLTableBlockEncoder;->getTableBlock()Lcom/reandroid/arsc/chunk/TableBlock;

    move-result-object v2

    invoke-virtual {v2}, Lcom/reandroid/arsc/chunk/TableBlock;->getCurrentPackage()Lcom/reandroid/arsc/chunk/PackageBlock;

    move-result-object v2

    invoke-virtual {v1, v0, v2}, Lcom/reandroid/arsc/coder/xml/XmlCoder$ValuesXml;->encode(Ljava/io/File;Lcom/reandroid/arsc/chunk/PackageBlock;)V

    goto :goto_0

    :cond_1
    return-void
.end method

.method private ensureEmptyTable()V
    .locals 1

    invoke-virtual {p0}, Lcom/reandroid/apk/xmlencoder/XMLTableBlockEncoder;->getTableBlock()Lcom/reandroid/arsc/chunk/TableBlock;

    move-result-object v0

    invoke-virtual {v0}, Lcom/reandroid/arsc/chunk/TableBlock;->initializeAsEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "Using <NULL> resource table"

    invoke-direct {p0, v0}, Lcom/reandroid/apk/xmlencoder/XMLTableBlockEncoder;->logMessage(Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method private findValuesXml(Ljava/io/File;Ljava/lang/String;)Ljava/util/List;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/File;",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Ljava/io/File;",
            ">;"
        }
    .end annotation

    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {p1}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object p1

    if-eqz p1, :cond_1

    array-length v0, p1

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_1

    aget-object v2, p1, v1

    invoke-virtual {v2}, Ljava/io/File;->isFile()Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-virtual {v2}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v3

    const-string v4, ".xml"

    invoke-virtual {v3, v4}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_0

    invoke-static {v3}, Lcom/reandroid/apk/xmlencoder/EncodeUtil;->sanitizeType(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-interface {p0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return-object p0
.end method

.method private initializeFrameworkFromBinaryManifest()V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p0}, Lcom/reandroid/apk/xmlencoder/XMLTableBlockEncoder;->getApkModule()Lcom/reandroid/apk/ApkModule;

    move-result-object v0

    invoke-virtual {v0}, Lcom/reandroid/apk/ApkModule;->hasTableBlock()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-virtual {v0}, Lcom/reandroid/apk/ApkModule;->hasAndroidManifest()Z

    move-result v1

    if-eqz v1, :cond_0

    const-string v1, "Initialize framework from binary manifest ..."

    invoke-direct {p0, v1}, Lcom/reandroid/apk/xmlencoder/XMLTableBlockEncoder;->logMessage(Ljava/lang/String;)V

    invoke-virtual {v0}, Lcom/reandroid/apk/ApkModule;->getAndroidFrameworkVersion()Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/reandroid/apk/ApkModule;->initializeAndroidFramework(Ljava/lang/Integer;)Lcom/reandroid/apk/FrameworkApk;

    move-result-object v0

    invoke-virtual {p0}, Lcom/reandroid/apk/xmlencoder/XMLTableBlockEncoder;->getTableBlock()Lcom/reandroid/arsc/chunk/TableBlock;

    move-result-object p0

    invoke-virtual {v0}, Lcom/reandroid/apk/FrameworkApk;->getTableBlock()Lcom/reandroid/arsc/model/FrameworkTable;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/chunk/TableBlock;->addFramework(Lcom/reandroid/arsc/chunk/TableBlock;)V

    :cond_0
    return-void
.end method

.method private initializeFrameworkFromManifest(Ljava/io/File;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    sget-object v0, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->FILE_NAME_BIN:Ljava/lang/String;

    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-direct {p0}, Lcom/reandroid/apk/xmlencoder/XMLTableBlockEncoder;->initializeFrameworkFromBinaryManifest()V

    return-void

    :cond_0
    :try_start_0
    invoke-static {p1}, Lcom/reandroid/xml/XMLDocument;->load(Ljava/io/File;)Lcom/reandroid/xml/XMLDocument;

    move-result-object p1
    :try_end_0
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_0 .. :try_end_0} :catch_0

    invoke-virtual {p0}, Lcom/reandroid/apk/xmlencoder/XMLTableBlockEncoder;->getTableBlock()Lcom/reandroid/arsc/chunk/TableBlock;

    move-result-object v0

    invoke-virtual {p0}, Lcom/reandroid/apk/xmlencoder/XMLTableBlockEncoder;->getApkModule()Lcom/reandroid/apk/ApkModule;

    move-result-object v1

    invoke-virtual {v1, p1}, Lcom/reandroid/apk/ApkModule;->initializeAndroidFramework(Lcom/reandroid/xml/XMLDocument;)Lcom/reandroid/apk/FrameworkApk;

    move-result-object v1

    if-eqz v1, :cond_1

    invoke-virtual {v1}, Lcom/reandroid/apk/FrameworkApk;->getTableBlock()Lcom/reandroid/arsc/model/FrameworkTable;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/reandroid/arsc/chunk/TableBlock;->addFramework(Lcom/reandroid/arsc/chunk/TableBlock;)V

    :cond_1
    invoke-direct {p0, p1}, Lcom/reandroid/apk/xmlencoder/XMLTableBlockEncoder;->initializeMainPackageId(Lcom/reandroid/xml/XMLDocument;)V

    return-void

    :catch_0
    move-exception p0

    new-instance p1, Ljava/io/IOException;

    invoke-direct {p1, p0}, Ljava/io/IOException;-><init>(Ljava/lang/Throwable;)V

    throw p1
.end method

.method private initializeFrameworkFromManifest(Ljava/util/List;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/io/File;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/io/File;

    invoke-direct {p0, v0}, Lcom/reandroid/apk/xmlencoder/XMLTableBlockEncoder;->toAndroidManifest(Ljava/io/File;)Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-direct {p0, v0}, Lcom/reandroid/apk/xmlencoder/XMLTableBlockEncoder;->initializeFrameworkFromManifest(Ljava/io/File;)V

    :cond_1
    return-void
.end method

.method private initializeMainPackageId(Lcom/reandroid/xml/XMLDocument;)V
    .locals 4

    invoke-virtual {p1}, Lcom/reandroid/xml/XMLDocument;->getDocumentElement()Lcom/reandroid/xml/XMLElement;

    move-result-object p1

    if-eqz p1, :cond_0

    sget-object v0, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->TAG_application:Ljava/lang/String;

    invoke-virtual {p1, v0}, Lcom/reandroid/xml/XMLElement;->getElement(Ljava/lang/String;)Lcom/reandroid/xml/XMLElement;

    move-result-object p1

    if-eqz p1, :cond_0

    sget-object v0, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->NAME_icon:Ljava/lang/String;

    invoke-virtual {p1, v0}, Lcom/reandroid/xml/XMLElement;->getAttributeValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_1

    :cond_0
    return-void

    :cond_1
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Set main package id from manifest: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/reandroid/apk/xmlencoder/XMLTableBlockEncoder;->logMessage(Ljava/lang/String;)V

    invoke-static {p1}, Lcom/reandroid/arsc/coder/ReferenceString;->parseReference(Ljava/lang/String;)Lcom/reandroid/arsc/coder/ReferenceString;

    move-result-object p1

    if-nez p1, :cond_2

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "Something wrong on : "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v0, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->NAME_icon:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/reandroid/apk/xmlencoder/XMLTableBlockEncoder;->logMessage(Ljava/lang/String;)V

    return-void

    :cond_2
    invoke-virtual {p0}, Lcom/reandroid/apk/xmlencoder/XMLTableBlockEncoder;->getTableBlock()Lcom/reandroid/arsc/chunk/TableBlock;

    move-result-object v0

    iget-object v1, p1, Lcom/reandroid/arsc/coder/ReferenceString;->packageName:Ljava/lang/String;

    iget-object v2, p1, Lcom/reandroid/arsc/coder/ReferenceString;->type:Ljava/lang/String;

    iget-object v3, p1, Lcom/reandroid/arsc/coder/ReferenceString;->name:Ljava/lang/String;

    invoke-virtual {v0, v1, v2, v3}, Lcom/reandroid/arsc/chunk/TableBlock;->resolveResourceId(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    if-nez v0, :cond_3

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "WARN: failed to resolve: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/reandroid/apk/xmlencoder/XMLTableBlockEncoder;->logMessage(Ljava/lang/String;)V

    return-void

    :cond_3
    shr-int/lit8 v0, v0, 0x18

    and-int/lit16 v0, v0, 0xff

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    iput-object v1, p0, Lcom/reandroid/apk/xmlencoder/XMLTableBlockEncoder;->mMainPackageId:Ljava/lang/Integer;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Main package id initialized: id = "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    int-to-byte v0, v0

    invoke-static {v0}, Lcom/reandroid/utils/HexUtil;->toHex2(B)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", from: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/reandroid/apk/xmlencoder/XMLTableBlockEncoder;->logMessage(Ljava/lang/String;)V

    return-void
.end method

.method private isAlreadyParsed(Ljava/io/File;)Z
    .locals 0

    iget-object p0, p0, Lcom/reandroid/apk/xmlencoder/XMLTableBlockEncoder;->parsedFiles:Ljava/util/Set;

    invoke-interface {p0, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method private listAttrs(Ljava/io/File;)Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/File;",
            ")",
            "Ljava/util/List<",
            "Ljava/io/File;",
            ">;"
        }
    .end annotation

    const-string v0, "attr"

    invoke-direct {p0, p1, v0}, Lcom/reandroid/apk/xmlencoder/XMLTableBlockEncoder;->listValuesXml(Ljava/io/File;Ljava/lang/String;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method private listValuesXml(Ljava/io/File;Ljava/lang/String;)Ljava/util/List;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/File;",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Ljava/io/File;",
            ">;"
        }
    .end annotation

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-direct {p0, p1}, Lcom/reandroid/apk/xmlencoder/XMLTableBlockEncoder;->toResDirectory(Ljava/io/File;)Ljava/io/File;

    move-result-object p1

    invoke-static {p1}, Lcom/reandroid/apk/ApkUtil;->listValuesDirectory(Ljava/io/File;)Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/io/File;

    invoke-direct {p0, v1, p2}, Lcom/reandroid/apk/xmlencoder/XMLTableBlockEncoder;->findValuesXml(Ljava/io/File;Ljava/lang/String;)Ljava/util/List;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    goto :goto_0

    :cond_0
    return-object v0
.end method

.method private loadPackageJson(Lcom/reandroid/arsc/chunk/PackageBlock;Ljava/io/File;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-direct {p0, p2}, Lcom/reandroid/apk/xmlencoder/XMLTableBlockEncoder;->toPackageJson(Ljava/io/File;)Ljava/io/File;

    move-result-object p0

    if-nez p0, :cond_0

    return-void

    :cond_0
    new-instance p2, Lcom/reandroid/json/JSONObject;

    invoke-direct {p2, p0}, Lcom/reandroid/json/JSONObject;-><init>(Ljava/io/File;)V

    invoke-virtual {p1, p2}, Lcom/reandroid/arsc/chunk/PackageBlock;->fromJson(Lcom/reandroid/json/JSONObject;)V

    return-void
.end method

.method private loadPublicXmlFile(Ljava/io/File;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    :try_start_0
    invoke-static {p1}, Lcom/reandroid/xml/XMLFactory;->newPullParser(Ljava/io/File;)Lorg/xmlpull/v1/XmlPullParser;

    move-result-object v0

    iget-object v1, p0, Lcom/reandroid/apk/xmlencoder/XMLTableBlockEncoder;->tableBlock:Lcom/reandroid/arsc/chunk/TableBlock;

    invoke-virtual {v1, v0}, Lcom/reandroid/arsc/chunk/TableBlock;->parsePublicXml(Lorg/xmlpull/v1/XmlPullParser;)Lcom/reandroid/arsc/chunk/PackageBlock;

    move-result-object v1

    invoke-virtual {v1, p1}, Lcom/reandroid/arsc/chunk/PackageBlock;->setTag(Ljava/lang/Object;)V

    invoke-direct {p0, v1, p1}, Lcom/reandroid/apk/xmlencoder/XMLTableBlockEncoder;->loadPackageJson(Lcom/reandroid/arsc/chunk/PackageBlock;Ljava/io/File;)V

    invoke-static {v0}, Lcom/reandroid/utils/io/IOUtil;->close(Ljava/lang/Object;)V
    :try_end_0
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p0

    new-instance p1, Ljava/io/IOException;

    invoke-direct {p1, p0}, Ljava/io/IOException;-><init>(Ljava/lang/Throwable;)V

    throw p1
.end method

.method private loadPublicXmlFiles(Ljava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/io/File;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/io/File;

    invoke-direct {p0, v0}, Lcom/reandroid/apk/xmlencoder/XMLTableBlockEncoder;->loadPublicXmlFile(Ljava/io/File;)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method private logMessage(Ljava/lang/String;)V
    .locals 0

    invoke-virtual {p0}, Lcom/reandroid/apk/xmlencoder/XMLTableBlockEncoder;->getApkLogger()Lcom/reandroid/apk/APKLogger;

    move-result-object p0

    if-eqz p0, :cond_0

    invoke-interface {p0, p1}, Lcom/reandroid/apk/APKLogger;->logMessage(Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method private logVerbose(Ljava/lang/String;)V
    .locals 0

    invoke-virtual {p0}, Lcom/reandroid/apk/xmlencoder/XMLTableBlockEncoder;->getApkLogger()Lcom/reandroid/apk/APKLogger;

    move-result-object p0

    if-eqz p0, :cond_0

    invoke-interface {p0, p1}, Lcom/reandroid/apk/APKLogger;->logVerbose(Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method private preloadStyledStrings(Ljava/io/File;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/xmlpull/v1/XmlPullParserException;
        }
    .end annotation

    const-string v0, "Preloading styled strings ..."

    invoke-direct {p0, v0}, Lcom/reandroid/apk/xmlencoder/XMLTableBlockEncoder;->logVerbose(Ljava/lang/String;)V

    invoke-static {p1}, Lcom/reandroid/apk/ApkUtil;->listValuesDirectory(Ljava/io/File;)Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/io/File;

    const-string v1, "strings.xml"

    invoke-static {v0, v1}, Lcom/reandroid/apk/ApkUtil;->listFiles(Ljava/io/File;Ljava/lang/String;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/io/File;

    invoke-direct {p0, v1}, Lcom/reandroid/apk/xmlencoder/XMLTableBlockEncoder;->preloadStyledStringsXml(Ljava/io/File;)V

    goto :goto_0

    :cond_1
    return-void
.end method

.method private preloadStyledStringsXml(Ljava/io/File;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/xmlpull/v1/XmlPullParserException;
        }
    .end annotation

    invoke-static {p1}, Lcom/reandroid/xml/XMLDocument;->load(Ljava/io/File;)Lcom/reandroid/xml/XMLDocument;

    move-result-object p1

    invoke-virtual {p1}, Lcom/reandroid/xml/XMLDocument;->getDocumentElement()Lcom/reandroid/xml/XMLElement;

    move-result-object p1

    invoke-virtual {p1}, Lcom/reandroid/xml/XMLElement;->getElements()Ljava/util/Iterator;

    move-result-object p1

    invoke-virtual {p0}, Lcom/reandroid/apk/xmlencoder/XMLTableBlockEncoder;->getTableBlock()Lcom/reandroid/arsc/chunk/TableBlock;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/TableBlock;->getStringPool()Lcom/reandroid/arsc/pool/TableStringPool;

    move-result-object p0

    :cond_0
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/xml/XMLElement;

    invoke-virtual {v0}, Lcom/reandroid/xml/XMLElement;->hasChildElements()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-static {v0}, Lcom/reandroid/xml/StyleDocument;->copyInner(Lcom/reandroid/xml/XMLElement;)Lcom/reandroid/xml/StyleDocument;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/pool/TableStringPool;->getOrCreate(Lcom/reandroid/xml/StyleDocument;)Lcom/reandroid/arsc/item/StringItem;

    goto :goto_0

    :cond_1
    return-void
.end method

.method private scanResourceFiles(Ljava/io/File;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/xmlpull/v1/XmlPullParserException;
        }
    .end annotation

    invoke-static {p1}, Lcom/reandroid/apk/ApkUtil;->listPublicXmlFiles(Ljava/io/File;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    if-eqz v1, :cond_0

    invoke-direct {p0, v0}, Lcom/reandroid/apk/xmlencoder/XMLTableBlockEncoder;->loadPublicXmlFiles(Ljava/util/List;)V

    invoke-direct {p0, v0}, Lcom/reandroid/apk/xmlencoder/XMLTableBlockEncoder;->initializeFrameworkFromManifest(Ljava/util/List;)V

    invoke-direct {p0, v0}, Lcom/reandroid/apk/xmlencoder/XMLTableBlockEncoder;->encodeAttrs(Ljava/util/List;)V

    invoke-direct {p0, v0}, Lcom/reandroid/apk/xmlencoder/XMLTableBlockEncoder;->encodeValues(Ljava/util/List;)V

    invoke-direct {p0, v0}, Lcom/reandroid/apk/xmlencoder/XMLTableBlockEncoder;->encodeNonTypeValues(Ljava/util/List;)V

    iget-object p0, p0, Lcom/reandroid/apk/xmlencoder/XMLTableBlockEncoder;->tableBlock:Lcom/reandroid/arsc/chunk/TableBlock;

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/TableBlock;->refresh()V

    return-void

    :cond_0
    new-instance p0, Ljava/io/IOException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "No .*/values/"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v1, Lcom/reandroid/arsc/chunk/PackageBlock;->PUBLIC_XML:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "  file found in \'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "\'"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private toAndroidManifest(Ljava/io/File;)Ljava/io/File;
    .locals 1

    invoke-direct {p0, p1}, Lcom/reandroid/apk/xmlencoder/XMLTableBlockEncoder;->toResDirectory(Ljava/io/File;)Ljava/io/File;

    move-result-object p0

    invoke-virtual {p0}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object p0

    invoke-virtual {p0}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object p0

    invoke-virtual {p0}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object p0

    new-instance p1, Ljava/io/File;

    sget-object v0, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->FILE_NAME_BIN:Ljava/lang/String;

    invoke-direct {p1, p0, v0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/io/File;->isFile()Z

    move-result v0

    if-nez v0, :cond_0

    new-instance p1, Ljava/io/File;

    sget-object v0, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->FILE_NAME:Ljava/lang/String;

    invoke-direct {p1, p0, v0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    :cond_0
    return-object p1
.end method

.method private toPackageJson(Ljava/io/File;)Ljava/io/File;
    .locals 2

    invoke-virtual {p1}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object p0

    const/4 p1, 0x0

    if-eqz p0, :cond_3

    const-string v0, "values"

    invoke-virtual {p0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-virtual {p0}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object p0

    if-nez p0, :cond_0

    return-object p1

    :cond_0
    invoke-virtual {p0}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object p0

    if-nez p0, :cond_1

    return-object p1

    :cond_1
    new-instance v0, Ljava/io/File;

    const-string v1, "package.json"

    invoke-direct {v0, p0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result p0

    if-nez p0, :cond_2

    return-object p1

    :cond_2
    return-object v0

    :cond_3
    return-object p1
.end method

.method private toResDirectory(Ljava/io/File;)Ljava/io/File;
    .locals 0

    invoke-virtual {p1}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object p0

    invoke-virtual {p0}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public getApkLogger()Lcom/reandroid/apk/APKLogger;
    .locals 0

    iget-object p0, p0, Lcom/reandroid/apk/xmlencoder/XMLTableBlockEncoder;->apkLogger:Lcom/reandroid/apk/APKLogger;

    return-object p0
.end method

.method public getApkModule()Lcom/reandroid/apk/ApkModule;
    .locals 0

    iget-object p0, p0, Lcom/reandroid/apk/xmlencoder/XMLTableBlockEncoder;->apkModule:Lcom/reandroid/apk/ApkModule;

    return-object p0
.end method

.method public getMainPackageId()Ljava/lang/Integer;
    .locals 0

    iget-object p0, p0, Lcom/reandroid/apk/xmlencoder/XMLTableBlockEncoder;->mMainPackageId:Ljava/lang/Integer;

    return-object p0
.end method

.method public getTableBlock()Lcom/reandroid/arsc/chunk/TableBlock;
    .locals 0

    iget-object p0, p0, Lcom/reandroid/apk/xmlencoder/XMLTableBlockEncoder;->tableBlock:Lcom/reandroid/arsc/chunk/TableBlock;

    return-object p0
.end method

.method public scanMainDirectory(Ljava/io/File;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    new-instance v0, Ljava/io/File;

    sget-object v1, Lcom/reandroid/arsc/chunk/TableBlock;->DIRECTORY_NAME:Ljava/lang/String;

    invoke-direct {v0, p1, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Lcom/reandroid/apk/xmlencoder/XMLTableBlockEncoder;->scanResourcesDirectory(Ljava/io/File;)V

    return-void
.end method

.method public scanResourcesDirectory(Ljava/io/File;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    :try_start_0
    invoke-direct {p0, p1}, Lcom/reandroid/apk/xmlencoder/XMLTableBlockEncoder;->scanResourceFiles(Ljava/io/File;)V

    invoke-direct {p0}, Lcom/reandroid/apk/xmlencoder/XMLTableBlockEncoder;->ensureEmptyTable()V
    :try_end_0
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p0

    new-instance p1, Ljava/io/IOException;

    invoke-direct {p1, p0}, Ljava/io/IOException;-><init>(Ljava/lang/Throwable;)V

    throw p1
.end method

.method public setApkLogger(Lcom/reandroid/apk/APKLogger;)V
    .locals 1

    iput-object p1, p0, Lcom/reandroid/apk/xmlencoder/XMLTableBlockEncoder;->apkLogger:Lcom/reandroid/apk/APKLogger;

    if-eqz p1, :cond_0

    iget-object v0, p0, Lcom/reandroid/apk/xmlencoder/XMLTableBlockEncoder;->apkModule:Lcom/reandroid/apk/ApkModule;

    invoke-virtual {v0}, Lcom/reandroid/apk/ApkModule;->getApkLogger()Lcom/reandroid/apk/APKLogger;

    move-result-object v0

    if-nez v0, :cond_0

    iget-object p0, p0, Lcom/reandroid/apk/xmlencoder/XMLTableBlockEncoder;->apkModule:Lcom/reandroid/apk/ApkModule;

    invoke-virtual {p0, p1}, Lcom/reandroid/apk/ApkModule;->setAPKLogger(Lcom/reandroid/apk/APKLogger;)V

    :cond_0
    return-void
.end method
