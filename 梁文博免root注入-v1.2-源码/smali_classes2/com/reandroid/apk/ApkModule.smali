.class public Lcom/reandroid/apk/ApkModule;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/reandroid/arsc/ApkFile;
.implements Ljava/io/Closeable;


# instance fields
.field private apkLogger:Lcom/reandroid/apk/APKLogger;

.field private apkSignatureBlock:Lcom/reandroid/archive/block/ApkSignatureBlock;

.field private extractNativeLibs:I

.field private loadDefaultFramework:Z

.field private mApkType:Lcom/reandroid/arsc/ApkFile$ApkType;

.field private mCloseable:Ljava/io/Closeable;

.field private mDisableLoadFramework:Z

.field private final mExternalFrameworks:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/reandroid/arsc/chunk/TableBlock;",
            ">;"
        }
    .end annotation
.end field

.field private mManifestBlock:Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;

.field private mManifestOriginalSource:Lcom/reandroid/archive/InputSource;

.field private mTableBlock:Lcom/reandroid/arsc/chunk/TableBlock;

.field private mTableOriginalSource:Lcom/reandroid/archive/InputSource;

.field private final mTagMaps:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Object;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field private final mUncompressedFiles:Lcom/reandroid/apk/UncompressedFiles;

.field private moduleName:Ljava/lang/String;

.field private preferredFramework:Ljava/lang/Integer;

.field private final zipEntryMap:Lcom/reandroid/archive/ZipEntryMap;


# direct methods
.method public constructor <init>()V
    .locals 2

    new-instance v0, Lcom/reandroid/archive/ZipEntryMap;

    invoke-direct {v0}, Lcom/reandroid/archive/ZipEntryMap;-><init>()V

    const-string v1, "base"

    invoke-direct {p0, v1, v0}, Lcom/reandroid/apk/ApkModule;-><init>(Ljava/lang/String;Lcom/reandroid/archive/ZipEntryMap;)V

    return-void
.end method

.method public constructor <init>(Lcom/reandroid/archive/ZipEntryMap;)V
    .locals 1

    const-string v0, "base"

    invoke-direct {p0, v0, p1}, Lcom/reandroid/apk/ApkModule;-><init>(Ljava/lang/String;Lcom/reandroid/archive/ZipEntryMap;)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Lcom/reandroid/archive/ZipEntryMap;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/reandroid/apk/ApkModule;->loadDefaultFramework:Z

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/reandroid/apk/ApkModule;->mDisableLoadFramework:Z

    iput-object p1, p0, Lcom/reandroid/apk/ApkModule;->moduleName:Ljava/lang/String;

    iput-object p2, p0, Lcom/reandroid/apk/ApkModule;->zipEntryMap:Lcom/reandroid/archive/ZipEntryMap;

    new-instance v0, Lcom/reandroid/apk/UncompressedFiles;

    invoke-direct {v0}, Lcom/reandroid/apk/UncompressedFiles;-><init>()V

    iput-object v0, p0, Lcom/reandroid/apk/ApkModule;->mUncompressedFiles:Lcom/reandroid/apk/UncompressedFiles;

    invoke-virtual {v0, p2}, Lcom/reandroid/apk/UncompressedFiles;->addPath(Lcom/reandroid/archive/ZipEntryMap;)V

    new-instance v0, Lcom/reandroid/utils/collection/ArrayCollection;

    invoke-direct {v0}, Lcom/reandroid/utils/collection/ArrayCollection;-><init>()V

    iput-object v0, p0, Lcom/reandroid/apk/ApkModule;->mExternalFrameworks:Ljava/util/List;

    invoke-virtual {p2, p1}, Lcom/reandroid/archive/ZipEntryMap;->setModuleName(Ljava/lang/String;)V

    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    iput-object p1, p0, Lcom/reandroid/apk/ApkModule;->mTagMaps:Ljava/util/Map;

    return-void
.end method

.method private addInputSource(Lcom/reandroid/archive/InputSource;)V
    .locals 0

    invoke-virtual {p0}, Lcom/reandroid/apk/ApkModule;->getZipEntryMap()Lcom/reandroid/archive/ZipEntryMap;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/archive/ZipEntryMap;->add(Lcom/reandroid/archive/InputSource;)V

    return-void
.end method

.method private applyDefaultApkWriterSetting(Lcom/reandroid/archive/writer/ApkWriter;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/archive/writer/ApkWriter<",
            "**>;)V"
        }
    .end annotation

    invoke-virtual {p0}, Lcom/reandroid/apk/ApkModule;->getApkLogger()Lcom/reandroid/apk/APKLogger;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/reandroid/archive/writer/ApkWriter;->setAPKLogger(Lcom/reandroid/apk/APKLogger;)V

    invoke-virtual {p0}, Lcom/reandroid/apk/ApkModule;->getApkSignatureBlock()Lcom/reandroid/archive/block/ApkSignatureBlock;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/reandroid/archive/writer/ApkWriter;->setApkSignatureBlock(Lcom/reandroid/archive/block/ApkSignatureBlock;)V

    invoke-virtual {p0}, Lcom/reandroid/apk/ApkModule;->getZipEntryMap()Lcom/reandroid/archive/ZipEntryMap;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/archive/ZipEntryMap;->getArchiveInfo()Lcom/reandroid/archive/ArchiveInfo;

    move-result-object p0

    invoke-virtual {p1, p0}, Lcom/reandroid/archive/writer/ApkWriter;->setArchiveInfo(Lcom/reandroid/archive/ArchiveInfo;)V

    sget-object p0, Lcom/reandroid/archive/writer/DataDescriptorFactory;->NO_ACTION:Lcom/reandroid/archive/writer/DataDescriptorFactory;

    invoke-virtual {p1, p0}, Lcom/reandroid/archive/writer/ApkWriter;->setDataDescriptorFactory(Lcom/reandroid/archive/writer/DataDescriptorFactory;)V

    return-void
.end method

.method private applyExtractNativeLibs()V
    .locals 2

    iget v0, p0, Lcom/reandroid/apk/ApkModule;->extractNativeLibs:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    const/4 v0, 0x0

    goto :goto_0

    :cond_0
    const/4 v1, 0x2

    if-ne v0, v1, :cond_1

    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    goto :goto_0

    :cond_1
    const/4 v1, 0x3

    if-ne v0, v1, :cond_2

    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    :goto_0
    invoke-direct {p0, v0}, Lcom/reandroid/apk/ApkModule;->applyExtractNativeLibsOnLoadedManifest(Ljava/lang/Boolean;)V

    sget-object v1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-virtual {v1, v0}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v0

    invoke-direct {p0, v0}, Lcom/reandroid/apk/ApkModule;->unCompressNativeLibs(Z)V

    :cond_2
    return-void
.end method

.method private applyExtractNativeLibsOnLoadedManifest(Ljava/lang/Boolean;)V
    .locals 0

    iget-object p0, p0, Lcom/reandroid/apk/ApkModule;->mManifestBlock:Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;

    if-eqz p0, :cond_0

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->setExtractNativeLibs(Ljava/lang/Boolean;)V

    :cond_0
    return-void
.end method

.method private checkExternalFramework()V
    .locals 1

    iget-boolean v0, p0, Lcom/reandroid/apk/ApkModule;->mDisableLoadFramework:Z

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/reandroid/apk/ApkModule;->preferredFramework:Ljava/lang/Integer;

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/reandroid/apk/ApkModule;->mExternalFrameworks:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/reandroid/apk/ApkModule;->mDisableLoadFramework:Z

    :cond_0
    return-void
.end method

.method private checkSelfFramework()V
    .locals 3

    iget-boolean v0, p0, Lcom/reandroid/apk/ApkModule;->mDisableLoadFramework:Z

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/reandroid/apk/ApkModule;->preferredFramework:Ljava/lang/Integer;

    if-nez v0, :cond_0

    invoke-virtual {p0}, Lcom/reandroid/apk/ApkModule;->getAndroidManifest()Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->isCoreApp()Ljava/lang/Boolean;

    move-result-object v1

    if-eqz v1, :cond_0

    const-string v1, "android"

    invoke-virtual {v0}, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-virtual {v0}, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->guessCurrentPackageId()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    const-string v0, "Looks like framework apk, skip loading framework"

    invoke-virtual {p0, v0}, Lcom/reandroid/apk/ApkModule;->logMessage(Ljava/lang/String;)V

    iput-boolean v1, p0, Lcom/reandroid/apk/ApkModule;->mDisableLoadFramework:Z

    :cond_0
    return-void
.end method

.method private ensureFrameworkLinked()V
    .locals 3

    iget-boolean v0, p0, Lcom/reandroid/apk/ApkModule;->mDisableLoadFramework:Z

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/reandroid/apk/ApkModule;->mTableBlock:Lcom/reandroid/arsc/chunk/TableBlock;

    if-eqz v0, :cond_1

    instance-of v1, v0, Lcom/reandroid/arsc/model/FrameworkTable;

    if-nez v1, :cond_1

    invoke-direct {p0, v0}, Lcom/reandroid/apk/ApkModule;->isAndroid(Lcom/reandroid/arsc/chunk/TableBlock;)Z

    move-result v1

    if-nez v1, :cond_1

    iget-object v1, p0, Lcom/reandroid/apk/ApkModule;->preferredFramework:Ljava/lang/Integer;

    if-nez v1, :cond_0

    iget-object v2, p0, Lcom/reandroid/apk/ApkModule;->mManifestBlock:Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;

    if-eqz v2, :cond_1

    invoke-virtual {v0}, Lcom/reandroid/arsc/chunk/TableBlock;->hasFramework()Z

    move-result v2

    if-nez v2, :cond_1

    :cond_0
    :try_start_0
    invoke-virtual {p0, v0, v1}, Lcom/reandroid/apk/ApkModule;->initializeAndroidFramework(Lcom/reandroid/arsc/chunk/TableBlock;Ljava/lang/Integer;)Lcom/reandroid/apk/FrameworkApk;
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_1
    return-void
.end method

.method private ensureLoadedManifestLinked()V
    .locals 3

    iget-object v0, p0, Lcom/reandroid/apk/ApkModule;->mTableBlock:Lcom/reandroid/arsc/chunk/TableBlock;

    if-eqz v0, :cond_0

    iget-object v1, p0, Lcom/reandroid/apk/ApkModule;->mManifestBlock:Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;

    if-eqz v1, :cond_0

    invoke-virtual {v1}, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->getPackageBlock()Lcom/reandroid/arsc/chunk/PackageBlock;

    move-result-object v2

    if-eqz v2, :cond_1

    invoke-virtual {v2}, Lcom/reandroid/arsc/chunk/PackageBlock;->getTableBlock()Lcom/reandroid/arsc/chunk/TableBlock;

    move-result-object v2

    if-ne v2, v0, :cond_1

    :cond_0
    return-void

    :cond_1
    invoke-virtual {v1}, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->guessCurrentPackageId()I

    move-result v2

    invoke-virtual {v0, v2}, Lcom/reandroid/arsc/chunk/TableBlock;->pickOne(I)Lcom/reandroid/arsc/chunk/PackageBlock;

    move-result-object v2

    if-nez v2, :cond_2

    invoke-virtual {v0}, Lcom/reandroid/arsc/chunk/TableBlock;->pickOne()Lcom/reandroid/arsc/chunk/PackageBlock;

    move-result-object v2

    :cond_2
    if-eqz v2, :cond_3

    invoke-virtual {v1, v2}, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->setPackageBlock(Lcom/reandroid/arsc/chunk/PackageBlock;)V

    :cond_3
    invoke-virtual {v1, p0}, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->setApkFile(Lcom/reandroid/arsc/ApkFile;)V

    invoke-direct {p0}, Lcom/reandroid/apk/ApkModule;->ensureFrameworkLinked()V

    return-void
.end method

.method private filterResFileEntries(Lcom/reandroid/arsc/item/TableString;ILcom/reandroid/arsc/value/ResConfig;)Ljava/util/List;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/arsc/item/TableString;",
            "I",
            "Lcom/reandroid/arsc/value/ResConfig;",
            ")",
            "Ljava/util/List<",
            "Lcom/reandroid/arsc/value/Entry;",
            ">;"
        }
    .end annotation

    new-instance p0, Lcom/reandroid/apk/ApkModule$$ExternalSyntheticLambda2;

    invoke-direct {p0, p2, p3}, Lcom/reandroid/apk/ApkModule$$ExternalSyntheticLambda2;-><init>(ILcom/reandroid/arsc/value/ResConfig;)V

    invoke-virtual {p1, p0}, Lcom/reandroid/arsc/item/TableString;->getEntries(Ljava/util/function/Predicate;)Ljava/util/Iterator;

    move-result-object p0

    invoke-static {p0}, Lcom/reandroid/utils/collection/CollectionUtil;->toList(Ljava/util/Iterator;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method private findPackageForPath(Ljava/lang/String;)Lcom/reandroid/arsc/chunk/PackageBlock;
    .locals 2

    invoke-virtual {p0}, Lcom/reandroid/apk/ApkModule;->getTableBlock()Lcom/reandroid/arsc/chunk/TableBlock;

    move-result-object p0

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/TableBlock;->size()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_1

    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/chunk/TableBlock;->get(I)Lcom/reandroid/arsc/chunk/PackageBlock;

    move-result-object p0

    return-object p0

    :cond_1
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/TableBlock;->getStringPool()Lcom/reandroid/arsc/pool/TableStringPool;

    move-result-object v0

    const-class v1, Lcom/reandroid/arsc/chunk/PackageBlock;

    invoke-virtual {v0, v1, p1}, Lcom/reandroid/arsc/pool/TableStringPool;->getUsers(Ljava/lang/Class;Ljava/lang/String;)Ljava/util/Iterator;

    move-result-object p1

    invoke-static {p1}, Lcom/reandroid/utils/collection/CollectionUtil;->getFirst(Ljava/util/Iterator;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/reandroid/arsc/chunk/PackageBlock;

    if-nez p1, :cond_2

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/TableBlock;->pickOne()Lcom/reandroid/arsc/chunk/PackageBlock;

    move-result-object p0

    return-object p0

    :cond_2
    return-object p1
.end method

.method private initializeApkType(Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;)Lcom/reandroid/arsc/ApkFile$ApkType;
    .locals 1

    iget-object v0, p0, Lcom/reandroid/apk/ApkModule;->mApkType:Lcom/reandroid/arsc/ApkFile$ApkType;

    if-eqz v0, :cond_0

    return-object v0

    :cond_0
    if-eqz p1, :cond_1

    invoke-virtual {p1}, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->guessApkType()Lcom/reandroid/arsc/ApkFile$ApkType;

    move-result-object p1

    goto :goto_0

    :cond_1
    const/4 p1, 0x0

    :goto_0
    if-eqz p1, :cond_2

    iput-object p1, p0, Lcom/reandroid/apk/ApkModule;->mApkType:Lcom/reandroid/arsc/ApkFile$ApkType;

    return-object p1

    :cond_2
    sget-object p0, Lcom/reandroid/arsc/ApkFile$ApkType;->UNKNOWN:Lcom/reandroid/arsc/ApkFile$ApkType;

    return-object p0
.end method

.method private isAndroid(Lcom/reandroid/arsc/chunk/TableBlock;)Z
    .locals 0

    instance-of p0, p1, Lcom/reandroid/arsc/model/FrameworkTable;

    if-eqz p0, :cond_0

    check-cast p1, Lcom/reandroid/arsc/model/FrameworkTable;

    invoke-virtual {p1}, Lcom/reandroid/arsc/model/FrameworkTable;->isAndroid()Z

    move-result p0

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method private isAndroidCoreApp(Lcom/reandroid/xml/XMLDocument;)Z
    .locals 2

    invoke-virtual {p1}, Lcom/reandroid/xml/XMLDocument;->getDocumentElement()Lcom/reandroid/xml/XMLElement;

    move-result-object p0

    const/4 p1, 0x0

    if-nez p0, :cond_0

    return p1

    :cond_0
    const-string v0, "package"

    invoke-virtual {p0, v0}, Lcom/reandroid/xml/XMLElement;->getAttributeValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "android"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    return p1

    :cond_1
    const-string p1, "coreApp"

    invoke-virtual {p0, p1}, Lcom/reandroid/xml/XMLElement;->getAttributeValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const-string p1, "true"

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method static synthetic lambda$filterResFileEntries$2(ILcom/reandroid/arsc/value/ResConfig;Lcom/reandroid/arsc/value/Entry;)Z
    .locals 2

    invoke-virtual {p2}, Lcom/reandroid/arsc/value/Entry;->isScalar()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_2

    invoke-virtual {p2}, Lcom/reandroid/arsc/value/Entry;->getTypeName()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/reandroid/arsc/chunk/TypeBlock;->canHaveResourceFile(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2

    if-eqz p0, :cond_0

    invoke-virtual {p2}, Lcom/reandroid/arsc/value/Entry;->getResourceId()I

    move-result v0

    if-eq p0, v0, :cond_0

    return v1

    :cond_0
    if-eqz p1, :cond_1

    invoke-virtual {p2}, Lcom/reandroid/arsc/value/Entry;->getResConfig()Lcom/reandroid/arsc/value/ResConfig;

    move-result-object p0

    invoke-virtual {p1, p0}, Lcom/reandroid/arsc/value/ResConfig;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_1

    return v1

    :cond_1
    const/4 p0, 0x1

    return p0

    :cond_2
    return v1
.end method

.method static synthetic lambda$listNativeLibraryFiles$0(Ljava/lang/String;)Z
    .locals 1

    if-eqz p0, :cond_0

    const-string v0, "lib/"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, ".so"

    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method static synthetic lambda$listReferencedEntries$1(Lcom/reandroid/arsc/value/Entry;)Z
    .locals 1

    invoke-virtual {p0}, Lcom/reandroid/arsc/value/Entry;->isScalar()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/reandroid/arsc/value/Entry;->getTypeName()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/reandroid/arsc/chunk/TypeBlock;->canHaveResourceFile(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public static varargs loadApkFile(Lcom/reandroid/apk/APKLogger;Ljava/io/File;[Ljava/io/File;)Lcom/reandroid/apk/ApkModule;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    new-instance v0, Lcom/reandroid/archive/ArchiveFile;

    invoke-direct {v0, p1}, Lcom/reandroid/archive/ArchiveFile;-><init>(Ljava/io/File;)V

    new-instance v1, Lcom/reandroid/apk/ApkModule;

    const-string v2, "base"

    invoke-virtual {v0}, Lcom/reandroid/archive/ArchiveFile;->createZipEntryMap()Lcom/reandroid/archive/ZipEntryMap;

    move-result-object v3

    invoke-direct {v1, v2, v3}, Lcom/reandroid/apk/ApkModule;-><init>(Ljava/lang/String;Lcom/reandroid/archive/ZipEntryMap;)V

    invoke-virtual {v1, p0}, Lcom/reandroid/apk/ApkModule;->setAPKLogger(Lcom/reandroid/apk/APKLogger;)V

    invoke-virtual {v0}, Lcom/reandroid/archive/ArchiveFile;->getApkSignatureBlock()Lcom/reandroid/archive/block/ApkSignatureBlock;

    move-result-object p0

    invoke-virtual {v1, p0}, Lcom/reandroid/apk/ApkModule;->setApkSignatureBlock(Lcom/reandroid/archive/block/ApkSignatureBlock;)V

    invoke-virtual {v1, v0}, Lcom/reandroid/apk/ApkModule;->setCloseable(Ljava/io/Closeable;)V

    if-eqz p2, :cond_2

    array-length p0, p2

    if-eqz p0, :cond_2

    array-length p0, p2

    const/4 v0, 0x0

    :goto_0
    if-ge v0, p0, :cond_2

    aget-object v2, p2, v0

    if-eqz v2, :cond_0

    invoke-virtual {p1, v2}, Ljava/io/File;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_1

    invoke-virtual {v1, v2}, Lcom/reandroid/apk/ApkModule;->addExternalFramework(Ljava/io/File;)V

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    new-instance p0, Ljava/io/IOException;

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "External framework should be different: "

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_2
    return-object v1
.end method

.method public static loadApkFile(Ljava/io/File;)Lcom/reandroid/apk/ApkModule;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const-string v0, "base"

    invoke-static {p0, v0}, Lcom/reandroid/apk/ApkModule;->loadApkFile(Ljava/io/File;Ljava/lang/String;)Lcom/reandroid/apk/ApkModule;

    move-result-object p0

    return-object p0
.end method

.method public static loadApkFile(Ljava/io/File;Ljava/lang/String;)Lcom/reandroid/apk/ApkModule;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    new-instance v0, Lcom/reandroid/archive/ArchiveFile;

    invoke-direct {v0, p0}, Lcom/reandroid/archive/ArchiveFile;-><init>(Ljava/io/File;)V

    new-instance p0, Lcom/reandroid/apk/ApkModule;

    invoke-virtual {v0}, Lcom/reandroid/archive/ArchiveFile;->createZipEntryMap()Lcom/reandroid/archive/ZipEntryMap;

    move-result-object v1

    invoke-direct {p0, p1, v1}, Lcom/reandroid/apk/ApkModule;-><init>(Ljava/lang/String;Lcom/reandroid/archive/ZipEntryMap;)V

    invoke-virtual {v0}, Lcom/reandroid/archive/ArchiveFile;->getApkSignatureBlock()Lcom/reandroid/archive/block/ApkSignatureBlock;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/apk/ApkModule;->setApkSignatureBlock(Lcom/reandroid/archive/block/ApkSignatureBlock;)V

    invoke-virtual {p0, v0}, Lcom/reandroid/apk/ApkModule;->setCloseable(Ljava/io/Closeable;)V

    return-object p0
.end method

.method public static varargs loadApkFile(Ljava/io/File;[Ljava/io/File;)Lcom/reandroid/apk/ApkModule;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    invoke-static {v0, p0, p1}, Lcom/reandroid/apk/ApkModule;->loadApkFile(Lcom/reandroid/apk/APKLogger;Ljava/io/File;[Ljava/io/File;)Lcom/reandroid/apk/ApkModule;

    move-result-object p0

    return-object p0
.end method

.method private logError(Ljava/lang/String;Ljava/lang/Throwable;)V
    .locals 0

    iget-object p0, p0, Lcom/reandroid/apk/ApkModule;->apkLogger:Lcom/reandroid/apk/APKLogger;

    if-eqz p0, :cond_0

    invoke-interface {p0, p1, p2}, Lcom/reandroid/apk/APKLogger;->logError(Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_0
    return-void
.end method

.method private logVerbose(Ljava/lang/String;)V
    .locals 0

    iget-object p0, p0, Lcom/reandroid/apk/ApkModule;->apkLogger:Lcom/reandroid/apk/APKLogger;

    if-eqz p0, :cond_0

    invoke-interface {p0, p1}, Lcom/reandroid/apk/APKLogger;->logVerbose(Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method private mergeDexFiles(Lcom/reandroid/apk/ApkModule;)V
    .locals 10

    invoke-virtual {p1}, Lcom/reandroid/apk/ApkModule;->getUncompressedFiles()Lcom/reandroid/apk/UncompressedFiles;

    move-result-object v0

    invoke-virtual {p0}, Lcom/reandroid/apk/ApkModule;->listDexFiles()Ljava/util/List;

    move-result-object v1

    invoke-virtual {p1}, Lcom/reandroid/apk/ApkModule;->listDexFiles()Ljava/util/List;

    move-result-object v2

    invoke-virtual {p0}, Lcom/reandroid/apk/ApkModule;->getZipEntryMap()Lcom/reandroid/archive/ZipEntryMap;

    move-result-object v3

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v4

    const/4 v5, 0x2

    const/4 v6, 0x1

    if-lez v4, :cond_1

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v4

    sub-int/2addr v4, v6

    invoke-interface {v1, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/reandroid/apk/DexFileInputSource;

    invoke-virtual {v1}, Lcom/reandroid/apk/DexFileInputSource;->getDexNumber()I

    move-result v1

    if-nez v1, :cond_0

    move v1, v5

    goto :goto_0

    :cond_0
    add-int/2addr v1, v6

    goto :goto_0

    :cond_1
    const/4 v1, 0x0

    :goto_0
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_2
    :goto_1
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_3

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/reandroid/apk/DexFileInputSource;

    invoke-virtual {v4}, Lcom/reandroid/apk/DexFileInputSource;->getAlias()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v0, v7}, Lcom/reandroid/apk/UncompressedFiles;->removePath(Ljava/lang/String;)V

    invoke-static {v1}, Lcom/reandroid/apk/DexFileInputSource;->getDexName(I)Ljava/lang/String;

    move-result-object v7

    new-instance v8, Lcom/reandroid/apk/DexFileInputSource;

    invoke-virtual {v4}, Lcom/reandroid/apk/DexFileInputSource;->getInputSource()Lcom/reandroid/archive/InputSource;

    move-result-object v9

    invoke-direct {v8, v7, v9}, Lcom/reandroid/apk/DexFileInputSource;-><init>(Ljava/lang/String;Lcom/reandroid/archive/InputSource;)V

    invoke-virtual {v3, v8}, Lcom/reandroid/archive/ZipEntryMap;->add(Lcom/reandroid/archive/InputSource;)V

    new-instance v8, Ljava/lang/StringBuilder;

    const-string v9, "Added ["

    invoke-direct {v8, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/reandroid/apk/ApkModule;->getModuleName()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, "] "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v4}, Lcom/reandroid/apk/DexFileInputSource;->getAlias()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v8, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v8, " -> "

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0, v4}, Lcom/reandroid/apk/ApkModule;->logMessage(Ljava/lang/String;)V

    add-int/2addr v1, v6

    if-ne v1, v6, :cond_2

    move v1, v5

    goto :goto_1

    :cond_3
    return-void
.end method

.method private mergeFiles(Lcom/reandroid/apk/ApkModule;)V
    .locals 6

    invoke-virtual {p0}, Lcom/reandroid/apk/ApkModule;->getZipEntryMap()Lcom/reandroid/archive/ZipEntryMap;

    move-result-object v0

    invoke-virtual {p1}, Lcom/reandroid/apk/ApkModule;->getZipEntryMap()Lcom/reandroid/archive/ZipEntryMap;

    move-result-object v1

    invoke-virtual {v1}, Lcom/reandroid/archive/ZipEntryMap;->toAliasMap()Ljava/util/LinkedHashMap;

    move-result-object v1

    invoke-virtual {v0}, Lcom/reandroid/archive/ZipEntryMap;->toAliasMap()Ljava/util/LinkedHashMap;

    move-result-object v2

    invoke-virtual {p1}, Lcom/reandroid/apk/ApkModule;->getUncompressedFiles()Lcom/reandroid/apk/UncompressedFiles;

    move-result-object p1

    invoke-interface {v1}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_0
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/reandroid/archive/InputSource;

    invoke-virtual {v3}, Lcom/reandroid/archive/InputSource;->getAlias()Ljava/lang/String;

    move-result-object v4

    invoke-interface {v2, v4}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_0

    invoke-virtual {v3}, Lcom/reandroid/archive/InputSource;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-interface {v2, v4}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_0

    invoke-virtual {v3}, Lcom/reandroid/archive/InputSource;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lcom/reandroid/apk/DexFileInputSource;->isDexName(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_0

    invoke-virtual {v3}, Lcom/reandroid/archive/InputSource;->getAlias()Ljava/lang/String;

    move-result-object v4

    const-string v5, "lib/"

    invoke-virtual {v4, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_1

    invoke-virtual {v3}, Lcom/reandroid/archive/InputSource;->getAlias()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p1, v4}, Lcom/reandroid/apk/UncompressedFiles;->removePath(Ljava/lang/String;)V

    :cond_1
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "Added: "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3}, Lcom/reandroid/archive/InputSource;->getAlias()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {p0, v4}, Lcom/reandroid/apk/ApkModule;->logVerbose(Ljava/lang/String;)V

    invoke-virtual {v0, v3}, Lcom/reandroid/archive/ZipEntryMap;->add(Lcom/reandroid/archive/InputSource;)V

    goto :goto_0

    :cond_2
    return-void
.end method

.method private mergeFusedModules(Lcom/reandroid/apk/ApkModule;)V
    .locals 4

    invoke-virtual {p0}, Lcom/reandroid/apk/ApkModule;->hasAndroidManifest()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-virtual {p1}, Lcom/reandroid/apk/ApkModule;->hasAndroidManifest()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Lcom/reandroid/apk/ApkModule;->getAndroidManifest()Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;

    move-result-object v0

    invoke-virtual {p1}, Lcom/reandroid/apk/ApkModule;->getAndroidManifest()Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;

    move-result-object p1

    invoke-virtual {p1}, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->isFusingInclude()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-virtual {p1}, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->getFusedModuleNames()[Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_0

    array-length v2, v1

    if-eqz v2, :cond_0

    invoke-virtual {v0, v1}, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->addFusedModuleNames([Ljava/lang/String;)V

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Fused modules added ["

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const/16 v3, 0x2c

    invoke-static {v3}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    move-result-object v3

    invoke-static {v1, v3}, Lcom/reandroid/utils/StringsUtil;->join([Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "]"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/reandroid/apk/ApkModule;->logMessage(Ljava/lang/String;)V

    :cond_0
    invoke-virtual {p1}, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->getSplit()Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_1

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/String;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    invoke-virtual {v0, v1}, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->addFusedModuleNames([Ljava/lang/String;)V

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Added as fused module <"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, ">"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/apk/ApkModule;->logMessage(Ljava/lang/String;)V

    :cond_1
    return-void
.end method

.method private mergeTable(Lcom/reandroid/apk/ApkModule;)V
    .locals 3

    invoke-virtual {p1}, Lcom/reandroid/apk/ApkModule;->hasTableBlock()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/apk/ApkModule;->hasTableBlock()Z

    move-result v0

    if-nez v0, :cond_1

    new-instance v0, Lcom/reandroid/arsc/chunk/TableBlock;

    invoke-direct {v0}, Lcom/reandroid/arsc/chunk/TableBlock;-><init>()V

    new-instance v1, Lcom/reandroid/archive/BlockInputSource;

    sget-object v2, Lcom/reandroid/arsc/chunk/TableBlock;->FILE_NAME:Ljava/lang/String;

    invoke-direct {v1, v2, v0}, Lcom/reandroid/archive/BlockInputSource;-><init>(Ljava/lang/String;Lcom/reandroid/arsc/base/Block;)V

    invoke-direct {p0, v1}, Lcom/reandroid/apk/ApkModule;->addInputSource(Lcom/reandroid/archive/InputSource;)V

    goto :goto_0

    :cond_1
    invoke-virtual {p0}, Lcom/reandroid/apk/ApkModule;->getTableBlock()Lcom/reandroid/arsc/chunk/TableBlock;

    move-result-object v0

    :goto_0
    invoke-virtual {p1}, Lcom/reandroid/apk/ApkModule;->getTableBlock()Lcom/reandroid/arsc/chunk/TableBlock;

    move-result-object p0

    invoke-virtual {v0, p0}, Lcom/reandroid/arsc/chunk/TableBlock;->merge(Lcom/reandroid/arsc/chunk/TableBlock;)V

    return-void
.end method

.method private onManifestBlockLoaded(Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/reandroid/apk/ApkModule;->initializeApkType(Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;)Lcom/reandroid/arsc/ApkFile$ApkType;

    return-void
.end method

.method public static readApkBytes([B)Lcom/reandroid/apk/ApkModule;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    new-instance v0, Lcom/reandroid/archive/ArchiveBytes;

    invoke-direct {v0, p0}, Lcom/reandroid/archive/ArchiveBytes;-><init>([B)V

    new-instance p0, Lcom/reandroid/apk/ApkModule;

    invoke-virtual {v0}, Lcom/reandroid/archive/ArchiveBytes;->createZipEntryMap()Lcom/reandroid/archive/ZipEntryMap;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/reandroid/apk/ApkModule;-><init>(Lcom/reandroid/archive/ZipEntryMap;)V

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "byte_"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/reandroid/apk/ApkModule;->setModuleName(Ljava/lang/String;)V

    return-object p0
.end method

.method private readVersionCode(Lcom/reandroid/xml/XMLDocument;)Ljava/lang/Integer;
    .locals 4

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return-object v0

    :cond_0
    invoke-virtual {p1}, Lcom/reandroid/xml/XMLDocument;->getDocumentElement()Lcom/reandroid/xml/XMLElement;

    move-result-object p1

    if-nez p1, :cond_1

    const-string p1, "WARN: Manifest root not found"

    invoke-virtual {p0, p1}, Lcom/reandroid/apk/ApkModule;->logMessage(Ljava/lang/String;)V

    return-object v0

    :cond_1
    const-string v1, "android:compileSdkVersion"

    invoke-virtual {p1, v1}, Lcom/reandroid/xml/XMLElement;->getAttributeValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_2

    invoke-direct {p0, v1}, Lcom/reandroid/apk/ApkModule;->safeParseInteger(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v1

    goto :goto_0

    :cond_2
    move-object v1, v0

    :goto_0
    if-nez v1, :cond_3

    const-string v2, "platformBuildVersionCode"

    invoke-virtual {p1, v2}, Lcom/reandroid/xml/XMLElement;->getAttributeValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_3

    invoke-direct {p0, v2}, Lcom/reandroid/apk/ApkModule;->safeParseInteger(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v1

    :cond_3
    sget-object v2, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->TAG_uses_sdk:Ljava/lang/String;

    invoke-virtual {p1, v2}, Lcom/reandroid/xml/XMLElement;->getElements(Ljava/lang/String;)Ljava/util/Iterator;

    move-result-object p1

    :cond_4
    :goto_1
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_5

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/reandroid/xml/XMLElement;

    const-string v3, "android:targetSdkVersion"

    invoke-virtual {v2, v3}, Lcom/reandroid/xml/XMLElement;->getAttributeValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_4

    invoke-direct {p0, v2}, Lcom/reandroid/apk/ApkModule;->safeParseInteger(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v0

    goto :goto_1

    :cond_5
    if-eqz v1, :cond_6

    if-eqz v0, :cond_7

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    if-le p0, p1, :cond_7

    :cond_6
    return-object v0

    :cond_7
    return-object v1
.end method

.method private safeParseInteger(Ljava/lang/String;)Ljava/lang/Integer;
    .locals 3

    :try_start_0
    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    move-exception v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "NumberFormatException on manifest version reading: \'"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, "\': "

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {v0}, Ljava/lang/NumberFormatException;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/apk/ApkModule;->logMessage(Ljava/lang/String;)V

    const/4 p0, 0x0

    return-object p0
.end method

.method private setManifestOriginalSource(Lcom/reandroid/archive/InputSource;)V
    .locals 1

    iget-object v0, p0, Lcom/reandroid/apk/ApkModule;->mManifestOriginalSource:Lcom/reandroid/archive/InputSource;

    if-nez v0, :cond_0

    instance-of v0, p1, Lcom/reandroid/archive/BlockInputSource;

    if-nez v0, :cond_0

    iput-object p1, p0, Lcom/reandroid/apk/ApkModule;->mManifestOriginalSource:Lcom/reandroid/archive/InputSource;

    :cond_0
    return-void
.end method

.method private setTableOriginalSource(Lcom/reandroid/archive/InputSource;)V
    .locals 1

    iget-object v0, p0, Lcom/reandroid/apk/ApkModule;->mTableOriginalSource:Lcom/reandroid/archive/InputSource;

    if-nez v0, :cond_0

    instance-of v0, p1, Lcom/reandroid/archive/BlockInputSource;

    if-nez v0, :cond_0

    iput-object p1, p0, Lcom/reandroid/apk/ApkModule;->mTableOriginalSource:Lcom/reandroid/archive/InputSource;

    :cond_0
    return-void
.end method

.method private unCompressNativeLibs(Z)V
    .locals 3

    invoke-virtual {p0}, Lcom/reandroid/apk/ApkModule;->listNativeLibraryFiles()Ljava/util/List;

    move-result-object v0

    invoke-virtual {p0}, Lcom/reandroid/apk/ApkModule;->getUncompressedFiles()Lcom/reandroid/apk/UncompressedFiles;

    move-result-object p0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/reandroid/archive/InputSource;

    invoke-virtual {v1, p1}, Lcom/reandroid/archive/InputSource;->setUncompressed(Z)V

    if-eqz p1, :cond_0

    invoke-virtual {p0, v1}, Lcom/reandroid/apk/UncompressedFiles;->addPath(Lcom/reandroid/archive/InputSource;)V

    goto :goto_0

    :cond_0
    invoke-virtual {v1}, Lcom/reandroid/archive/InputSource;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2}, Lcom/reandroid/apk/UncompressedFiles;->removePath(Ljava/lang/String;)V

    invoke-virtual {v1}, Lcom/reandroid/archive/InputSource;->getAlias()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/reandroid/apk/UncompressedFiles;->removePath(Ljava/lang/String;)V

    goto :goto_0

    :cond_1
    return-void
.end method

.method private unlinkLoadedManifest()V
    .locals 1

    iget-object p0, p0, Lcom/reandroid/apk/ApkModule;->mManifestBlock:Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;

    if-nez p0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->setPackageBlock(Lcom/reandroid/arsc/chunk/PackageBlock;)V

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->setApkFile(Lcom/reandroid/arsc/ApkFile;)V

    return-void
.end method

.method private updateExternalFramework()V
    .locals 2

    iget-object v0, p0, Lcom/reandroid/apk/ApkModule;->mTableBlock:Lcom/reandroid/arsc/chunk/TableBlock;

    if-eqz v0, :cond_0

    iget-object p0, p0, Lcom/reandroid/apk/ApkModule;->mExternalFrameworks:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/reandroid/arsc/chunk/TableBlock;

    invoke-virtual {v0, v1}, Lcom/reandroid/arsc/chunk/TableBlock;->addFramework(Lcom/reandroid/arsc/chunk/TableBlock;)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method private validateMerge(Lcom/reandroid/apk/ApkModule;Z)V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p0}, Lcom/reandroid/apk/ApkModule;->hasTableBlock()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-virtual {p0}, Lcom/reandroid/apk/ApkModule;->getPackageName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0}, Lcom/reandroid/apk/ApkModule;->getVersionCode()I

    move-result v1

    if-eqz v0, :cond_2

    if-eqz v1, :cond_2

    invoke-virtual {p1}, Lcom/reandroid/apk/ApkModule;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1}, Lcom/reandroid/apk/ApkModule;->getVersionCode()I

    move-result p1

    if-eqz v2, :cond_2

    if-eqz p1, :cond_2

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2

    if-eq v1, p1, :cond_2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    if-nez p2, :cond_0

    const-string v4, "WARN: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_0
    const-string v4, "Incompatible to merge: {"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ", "

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "}, with {"

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, "}"

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    if-nez p2, :cond_1

    invoke-virtual {p0, p1}, Lcom/reandroid/apk/ApkModule;->logMessage(Ljava/lang/String;)V

    return-void

    :cond_1
    new-instance p0, Ljava/io/IOException;

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_2
    return-void
.end method


# virtual methods
.method public add(Lcom/reandroid/archive/InputSource;)V
    .locals 3

    if-nez p1, :cond_0

    return-void

    :cond_0
    invoke-virtual {p1}, Lcom/reandroid/archive/InputSource;->getAlias()Ljava/lang/String;

    move-result-object v0

    sget-object v1, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->FILE_NAME:Ljava/lang/String;

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_2

    invoke-virtual {p0}, Lcom/reandroid/apk/ApkModule;->getManifestOriginalSource()Lcom/reandroid/archive/InputSource;

    move-result-object v0

    if-eq v0, p1, :cond_1

    iput-object v2, p0, Lcom/reandroid/apk/ApkModule;->mManifestBlock:Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;

    :cond_1
    invoke-direct {p0, p1}, Lcom/reandroid/apk/ApkModule;->setManifestOriginalSource(Lcom/reandroid/archive/InputSource;)V

    goto :goto_0

    :cond_2
    sget-object v1, Lcom/reandroid/arsc/chunk/TableBlock;->FILE_NAME:Ljava/lang/String;

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    invoke-virtual {p0}, Lcom/reandroid/apk/ApkModule;->getTableOriginalSource()Lcom/reandroid/archive/InputSource;

    move-result-object v0

    if-eq p1, v0, :cond_3

    iput-object v2, p0, Lcom/reandroid/apk/ApkModule;->mTableBlock:Lcom/reandroid/arsc/chunk/TableBlock;

    :cond_3
    invoke-direct {p0, p1}, Lcom/reandroid/apk/ApkModule;->setTableOriginalSource(Lcom/reandroid/archive/InputSource;)V

    :cond_4
    :goto_0
    invoke-direct {p0, p1}, Lcom/reandroid/apk/ApkModule;->addInputSource(Lcom/reandroid/archive/InputSource;)V

    return-void
.end method

.method public addExternalFramework(Lcom/reandroid/apk/ApkModule;)V
    .locals 1

    if-eqz p1, :cond_0

    if-eq p1, p0, :cond_0

    invoke-virtual {p1}, Lcom/reandroid/apk/ApkModule;->hasTableBlock()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p1}, Lcom/reandroid/apk/ApkModule;->getTableBlock()Lcom/reandroid/arsc/chunk/TableBlock;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/apk/ApkModule;->addExternalFramework(Lcom/reandroid/arsc/chunk/TableBlock;)V

    :cond_0
    return-void
.end method

.method public addExternalFramework(Lcom/reandroid/arsc/chunk/TableBlock;)V
    .locals 1

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Lcom/reandroid/arsc/chunk/TableBlock;->getApkFile()Lcom/reandroid/arsc/ApkFile;

    move-result-object v0

    if-eq v0, p0, :cond_0

    iget-object v0, p0, Lcom/reandroid/apk/ApkModule;->mExternalFrameworks:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/reandroid/apk/ApkModule;->mExternalFrameworks:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    invoke-direct {p0}, Lcom/reandroid/apk/ApkModule;->updateExternalFramework()V

    :cond_0
    return-void
.end method

.method public addExternalFramework(Ljava/io/File;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    if-nez p1, :cond_0

    return-void

    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Loading external framework: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/reandroid/apk/ApkModule;->logMessage(Ljava/lang/String;)V

    invoke-static {p1}, Lcom/reandroid/apk/FrameworkApk;->loadTableBlock(Ljava/io/File;)Lcom/reandroid/apk/FrameworkApk;

    move-result-object p1

    invoke-virtual {p0}, Lcom/reandroid/apk/ApkModule;->getApkLogger()Lcom/reandroid/apk/APKLogger;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/reandroid/apk/FrameworkApk;->setAPKLogger(Lcom/reandroid/apk/APKLogger;)V

    invoke-virtual {p0, p1}, Lcom/reandroid/apk/ApkModule;->addExternalFramework(Lcom/reandroid/apk/ApkModule;)V

    return-void
.end method

.method public clearTags()V
    .locals 0

    iget-object p0, p0, Lcom/reandroid/apk/ApkModule;->mTagMaps:Ljava/util/Map;

    invoke-interface {p0}, Ljava/util/Map;->clear()V

    return-void
.end method

.method public close()V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object p0, p0, Lcom/reandroid/apk/ApkModule;->mCloseable:Ljava/io/Closeable;

    if-eqz p0, :cond_0

    invoke-interface {p0}, Ljava/io/Closeable;->close()V

    :cond_0
    return-void
.end method

.method public containsFile(Ljava/lang/String;)Z
    .locals 0

    invoke-virtual {p0}, Lcom/reandroid/apk/ApkModule;->getZipEntryMap()Lcom/reandroid/archive/ZipEntryMap;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/archive/ZipEntryMap;->contains(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public createApkByteWriter()Lcom/reandroid/archive/writer/ApkByteWriter;
    .locals 3

    invoke-virtual {p0}, Lcom/reandroid/apk/ApkModule;->updateUncompressedFiles()V

    new-instance v0, Lcom/reandroid/archive/writer/ApkByteWriter;

    invoke-virtual {p0}, Lcom/reandroid/apk/ApkModule;->getZipEntryMap()Lcom/reandroid/archive/ZipEntryMap;

    move-result-object v1

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Lcom/reandroid/archive/ZipEntryMap;->toArray(Z)[Lcom/reandroid/archive/InputSource;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/reandroid/archive/writer/ApkByteWriter;-><init>([Lcom/reandroid/archive/InputSource;)V

    invoke-direct {p0, v0}, Lcom/reandroid/apk/ApkModule;->applyDefaultApkWriterSetting(Lcom/reandroid/archive/writer/ApkWriter;)V

    return-object v0
.end method

.method public createApkFileWriter(Ljava/io/File;)Lcom/reandroid/archive/writer/ApkFileWriter;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p0}, Lcom/reandroid/apk/ApkModule;->updateUncompressedFiles()V

    new-instance v0, Lcom/reandroid/archive/writer/ApkFileWriter;

    invoke-virtual {p0}, Lcom/reandroid/apk/ApkModule;->getZipEntryMap()Lcom/reandroid/archive/ZipEntryMap;

    move-result-object v1

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Lcom/reandroid/archive/ZipEntryMap;->toArray(Z)[Lcom/reandroid/archive/InputSource;

    move-result-object v1

    invoke-direct {v0, p1, v1}, Lcom/reandroid/archive/writer/ApkFileWriter;-><init>(Ljava/io/File;[Lcom/reandroid/archive/InputSource;)V

    invoke-direct {p0, v0}, Lcom/reandroid/apk/ApkModule;->applyDefaultApkWriterSetting(Lcom/reandroid/archive/writer/ApkWriter;)V

    return-object v0
.end method

.method public createApkStreamWriter(Ljava/io/OutputStream;)Lcom/reandroid/archive/writer/ApkStreamWriter;
    .locals 3

    invoke-virtual {p0}, Lcom/reandroid/apk/ApkModule;->updateUncompressedFiles()V

    new-instance v0, Lcom/reandroid/archive/writer/ApkStreamWriter;

    invoke-virtual {p0}, Lcom/reandroid/apk/ApkModule;->getZipEntryMap()Lcom/reandroid/archive/ZipEntryMap;

    move-result-object v1

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Lcom/reandroid/archive/ZipEntryMap;->toArray(Z)[Lcom/reandroid/archive/InputSource;

    move-result-object v1

    invoke-direct {v0, p1, v1}, Lcom/reandroid/archive/writer/ApkStreamWriter;-><init>(Ljava/io/OutputStream;[Lcom/reandroid/archive/InputSource;)V

    invoke-direct {p0, v0}, Lcom/reandroid/apk/ApkModule;->applyDefaultApkWriterSetting(Lcom/reandroid/archive/writer/ApkWriter;)V

    return-object v0
.end method

.method public decodeXMLFile(Ljava/lang/String;)Lcom/reandroid/xml/XMLDocument;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p0, p1}, Lcom/reandroid/apk/ApkModule;->loadResXmlDocument(Ljava/lang/String;)Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;

    move-result-object p1

    invoke-virtual {p0}, Lcom/reandroid/apk/ApkModule;->getAndroidManifest()Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;

    move-result-object v0

    invoke-virtual {v0}, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->guessCurrentPackageId()I

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/reandroid/apk/ApkModule;->hasTableBlock()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-virtual {p0}, Lcom/reandroid/apk/ApkModule;->getTableBlock()Lcom/reandroid/arsc/chunk/TableBlock;

    move-result-object p0

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/chunk/TableBlock;->pickOne(I)Lcom/reandroid/arsc/chunk/PackageBlock;

    move-result-object p0

    if-eqz p0, :cond_0

    invoke-virtual {p1, p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;->setPackageBlock(Lcom/reandroid/arsc/chunk/PackageBlock;)V

    :cond_0
    new-instance p0, Ljava/lang/RuntimeException;

    const-string p1, "Method not implemented"

    invoke-direct {p0, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public destroy()V
    .locals 3

    invoke-virtual {p0}, Lcom/reandroid/apk/ApkModule;->getZipEntryMap()Lcom/reandroid/archive/ZipEntryMap;

    move-result-object v0

    invoke-virtual {v0}, Lcom/reandroid/archive/ZipEntryMap;->clear()V

    iget-object v0, p0, Lcom/reandroid/apk/ApkModule;->mManifestBlock:Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->clear()V

    iput-object v1, p0, Lcom/reandroid/apk/ApkModule;->mManifestBlock:Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;

    :cond_0
    iget-object v0, p0, Lcom/reandroid/apk/ApkModule;->mTableBlock:Lcom/reandroid/arsc/chunk/TableBlock;

    if-eqz v0, :cond_1

    iget-object v2, p0, Lcom/reandroid/apk/ApkModule;->mExternalFrameworks:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->clear()V

    invoke-virtual {v0}, Lcom/reandroid/arsc/chunk/TableBlock;->clear()V

    iput-object v1, p0, Lcom/reandroid/apk/ApkModule;->mTableBlock:Lcom/reandroid/arsc/chunk/TableBlock;

    :cond_1
    :try_start_0
    invoke-virtual {p0}, Lcom/reandroid/apk/ApkModule;->close()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-void
.end method

.method public discardManifestChanges()V
    .locals 1

    invoke-virtual {p0}, Lcom/reandroid/apk/ApkModule;->getZipEntryMap()Lcom/reandroid/archive/ZipEntryMap;

    move-result-object v0

    invoke-virtual {p0}, Lcom/reandroid/apk/ApkModule;->getManifestOriginalSource()Lcom/reandroid/archive/InputSource;

    move-result-object p0

    invoke-virtual {v0, p0}, Lcom/reandroid/archive/ZipEntryMap;->add(Lcom/reandroid/archive/InputSource;)V

    return-void
.end method

.method public discardTableBlockChanges()V
    .locals 1

    invoke-virtual {p0}, Lcom/reandroid/apk/ApkModule;->getZipEntryMap()Lcom/reandroid/archive/ZipEntryMap;

    move-result-object v0

    invoke-virtual {p0}, Lcom/reandroid/apk/ApkModule;->getTableOriginalSource()Lcom/reandroid/archive/InputSource;

    move-result-object p0

    invoke-virtual {v0, p0}, Lcom/reandroid/archive/ZipEntryMap;->add(Lcom/reandroid/archive/InputSource;)V

    return-void
.end method

.method public dumpSignatureBlock(Ljava/io/File;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p0}, Lcom/reandroid/apk/ApkModule;->getApkSignatureBlock()Lcom/reandroid/archive/block/ApkSignatureBlock;

    move-result-object p0

    if-eqz p0, :cond_0

    invoke-virtual {p0, p1}, Lcom/reandroid/archive/block/ApkSignatureBlock;->writeRaw(Ljava/io/File;)V

    return-void

    :cond_0
    new-instance p0, Ljava/io/IOException;

    const-string p1, "Don\'t have signature block"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public dumpSignatureInfoFiles(Ljava/io/File;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p0}, Lcom/reandroid/apk/ApkModule;->getApkSignatureBlock()Lcom/reandroid/archive/block/ApkSignatureBlock;

    move-result-object p0

    if-eqz p0, :cond_0

    invoke-virtual {p0, p1}, Lcom/reandroid/archive/block/ApkSignatureBlock;->writeSplitRawToDirectory(Ljava/io/File;)Ljava/util/List;

    return-void

    :cond_0
    new-instance p0, Ljava/io/IOException;

    const-string p1, "Don\'t have signature block"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public ensureTableBlock()Z
    .locals 1

    invoke-virtual {p0}, Lcom/reandroid/apk/ApkModule;->hasTableBlock()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-static {}, Lcom/reandroid/arsc/chunk/TableBlock;->createEmpty()Lcom/reandroid/arsc/chunk/TableBlock;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/reandroid/apk/ApkModule;->setTableBlock(Lcom/reandroid/arsc/chunk/TableBlock;)V

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public getAndroidFrameworkVersion()Ljava/lang/Integer;
    .locals 3

    iget-object v0, p0, Lcom/reandroid/apk/ApkModule;->preferredFramework:Ljava/lang/Integer;

    if-eqz v0, :cond_0

    return-object v0

    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/apk/ApkModule;->hasAndroidManifest()Z

    move-result v0

    if-nez v0, :cond_1

    const/4 p0, 0x0

    return-object p0

    :cond_1
    invoke-virtual {p0}, Lcom/reandroid/apk/ApkModule;->getAndroidManifest()Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->getCompileSdkVersion()Ljava/lang/Integer;

    move-result-object v0

    if-nez v0, :cond_2

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->getPlatformBuildVersionCode()Ljava/lang/Integer;

    move-result-object v0

    :cond_2
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->getTargetSdkVersion()Ljava/lang/Integer;

    move-result-object p0

    if-eqz v0, :cond_3

    if-eqz p0, :cond_4

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v2

    if-le v1, v2, :cond_4

    :cond_3
    return-object p0

    :cond_4
    return-object v0
.end method

.method public getAndroidManifest()Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;
    .locals 4

    iget-object v0, p0, Lcom/reandroid/apk/ApkModule;->mManifestBlock:Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;

    if-eqz v0, :cond_0

    return-object v0

    :cond_0
    sget-object v0, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->FILE_NAME:Ljava/lang/String;

    invoke-virtual {p0, v0}, Lcom/reandroid/apk/ApkModule;->getInputSource(Ljava/lang/String;)Lcom/reandroid/archive/InputSource;

    move-result-object v0

    if-nez v0, :cond_1

    const/4 p0, 0x0

    return-object p0

    :cond_1
    invoke-direct {p0, v0}, Lcom/reandroid/apk/ApkModule;->setManifestOriginalSource(Lcom/reandroid/archive/InputSource;)V

    :try_start_0
    invoke-virtual {v0}, Lcom/reandroid/archive/InputSource;->openStream()Ljava/io/InputStream;

    move-result-object v1

    invoke-static {v1}, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->load(Ljava/io/InputStream;)Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;

    move-result-object v2

    invoke-virtual {v1}, Ljava/io/InputStream;->close()V

    iput-object v2, p0, Lcom/reandroid/apk/ApkModule;->mManifestBlock:Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;

    new-instance v1, Lcom/reandroid/archive/BlockInputSource;

    invoke-virtual {v0}, Lcom/reandroid/archive/InputSource;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v1, v3, v2}, Lcom/reandroid/archive/BlockInputSource;-><init>(Ljava/lang/String;Lcom/reandroid/arsc/base/Block;)V

    invoke-virtual {v1, v0}, Lcom/reandroid/archive/BlockInputSource;->copyAttributes(Lcom/reandroid/archive/InputSource;)V

    invoke-direct {p0, v1}, Lcom/reandroid/apk/ApkModule;->addInputSource(Lcom/reandroid/archive/InputSource;)V

    invoke-direct {p0}, Lcom/reandroid/apk/ApkModule;->ensureLoadedManifestLinked()V

    invoke-direct {p0, v2}, Lcom/reandroid/apk/ApkModule;->onManifestBlockLoaded(Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    iget-object p0, p0, Lcom/reandroid/apk/ApkModule;->mManifestBlock:Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;

    return-object p0

    :catch_0
    move-exception p0

    new-instance v0, Ljava/lang/IllegalArgumentException;

    invoke-direct {v0, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/Throwable;)V

    throw v0
.end method

.method public getAndroidManifestBlock()Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;
    .locals 0
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    invoke-virtual {p0}, Lcom/reandroid/apk/ApkModule;->getAndroidManifest()Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;

    move-result-object p0

    return-object p0
.end method

.method public getApkLogger()Lcom/reandroid/apk/APKLogger;
    .locals 0

    iget-object p0, p0, Lcom/reandroid/apk/ApkModule;->apkLogger:Lcom/reandroid/apk/APKLogger;

    return-object p0
.end method

.method public getApkSignatureBlock()Lcom/reandroid/archive/block/ApkSignatureBlock;
    .locals 0

    iget-object p0, p0, Lcom/reandroid/apk/ApkModule;->apkSignatureBlock:Lcom/reandroid/archive/block/ApkSignatureBlock;

    return-object p0
.end method

.method public getApkType()Lcom/reandroid/arsc/ApkFile$ApkType;
    .locals 1

    iget-object v0, p0, Lcom/reandroid/apk/ApkModule;->mApkType:Lcom/reandroid/arsc/ApkFile$ApkType;

    if-eqz v0, :cond_0

    return-object v0

    :cond_0
    iget-object v0, p0, Lcom/reandroid/apk/ApkModule;->mManifestBlock:Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;

    invoke-direct {p0, v0}, Lcom/reandroid/apk/ApkModule;->initializeApkType(Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;)Lcom/reandroid/arsc/ApkFile$ApkType;

    move-result-object p0

    return-object p0
.end method

.method public getInputSource(Ljava/lang/String;)Lcom/reandroid/archive/InputSource;
    .locals 0

    invoke-virtual {p0}, Lcom/reandroid/apk/ApkModule;->getZipEntryMap()Lcom/reandroid/archive/ZipEntryMap;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/archive/ZipEntryMap;->getInputSource(Ljava/lang/String;)Lcom/reandroid/archive/InputSource;

    move-result-object p0

    return-object p0
.end method

.method public getInputSources()[Lcom/reandroid/archive/InputSource;
    .locals 0

    invoke-virtual {p0}, Lcom/reandroid/apk/ApkModule;->getZipEntryMap()Lcom/reandroid/archive/ZipEntryMap;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/archive/ZipEntryMap;->toArray()[Lcom/reandroid/archive/InputSource;

    move-result-object p0

    return-object p0
.end method

.method public getLoadedFramework(Ljava/lang/Integer;Z)Lcom/reandroid/apk/FrameworkApk;
    .locals 3

    invoke-virtual {p0}, Lcom/reandroid/apk/ApkModule;->getLoadedFrameworks()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/reandroid/arsc/chunk/TableBlock;

    instance-of v2, v1, Lcom/reandroid/arsc/model/FrameworkTable;

    if-eqz v2, :cond_0

    check-cast v1, Lcom/reandroid/arsc/model/FrameworkTable;

    if-eqz p2, :cond_1

    invoke-direct {p0, v1}, Lcom/reandroid/apk/ApkModule;->isAndroid(Lcom/reandroid/arsc/chunk/TableBlock;)Z

    move-result v2

    if-eqz v2, :cond_0

    :cond_1
    if-eqz p1, :cond_2

    invoke-virtual {v1}, Lcom/reandroid/arsc/model/FrameworkTable;->getVersionCode()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {p1, v2}, Ljava/lang/Integer;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    :cond_2
    invoke-virtual {v1}, Lcom/reandroid/arsc/model/FrameworkTable;->getApkFile()Lcom/reandroid/arsc/ApkFile;

    move-result-object p0

    check-cast p0, Lcom/reandroid/apk/FrameworkApk;

    return-object p0

    :cond_3
    const/4 p0, 0x0

    return-object p0
.end method

.method public getLoadedFrameworks()Ljava/util/List;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/reandroid/arsc/chunk/TableBlock;",
            ">;"
        }
    .end annotation

    new-instance v0, Lcom/reandroid/utils/collection/ArrayCollection;

    invoke-direct {v0}, Lcom/reandroid/utils/collection/ArrayCollection;-><init>()V

    invoke-virtual {p0}, Lcom/reandroid/apk/ApkModule;->hasTableBlock()Z

    move-result v1

    if-nez v1, :cond_0

    return-object v0

    :cond_0
    const/4 v1, 0x0

    invoke-virtual {p0, v1}, Lcom/reandroid/apk/ApkModule;->getTableBlock(Z)Lcom/reandroid/arsc/chunk/TableBlock;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/TableBlock;->getFrameWorks()Ljava/util/List;

    move-result-object p0

    invoke-interface {v0, p0}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    return-object v0
.end method

.method public getLoadedTableBlock()Lcom/reandroid/arsc/chunk/TableBlock;
    .locals 0

    iget-object p0, p0, Lcom/reandroid/apk/ApkModule;->mTableBlock:Lcom/reandroid/arsc/chunk/TableBlock;

    return-object p0
.end method

.method public getManifestOriginalSource()Lcom/reandroid/archive/InputSource;
    .locals 1

    iget-object v0, p0, Lcom/reandroid/apk/ApkModule;->mManifestOriginalSource:Lcom/reandroid/archive/InputSource;

    if-nez v0, :cond_0

    sget-object v0, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->FILE_NAME:Ljava/lang/String;

    invoke-virtual {p0, v0}, Lcom/reandroid/apk/ApkModule;->getInputSource(Ljava/lang/String;)Lcom/reandroid/archive/InputSource;

    move-result-object v0

    iput-object v0, p0, Lcom/reandroid/apk/ApkModule;->mManifestOriginalSource:Lcom/reandroid/archive/InputSource;

    :cond_0
    return-object v0
.end method

.method public getModuleName()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/reandroid/apk/ApkModule;->moduleName:Ljava/lang/String;

    return-object p0
.end method

.method public getPackageName()Ljava/lang/String;
    .locals 2

    invoke-virtual {p0}, Lcom/reandroid/apk/ApkModule;->hasAndroidManifest()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/reandroid/apk/ApkModule;->getAndroidManifest()Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->getPackageName()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/apk/ApkModule;->hasTableBlock()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_1

    return-object v1

    :cond_1
    invoke-virtual {p0}, Lcom/reandroid/apk/ApkModule;->getTableBlock()Lcom/reandroid/arsc/chunk/TableBlock;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/TableBlock;->getPackageArray()Lcom/reandroid/arsc/array/PackageArray;

    move-result-object p0

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/array/PackageArray;->get(I)Lcom/reandroid/arsc/base/Block;

    move-result-object p0

    check-cast p0, Lcom/reandroid/arsc/chunk/PackageBlock;

    if-nez p0, :cond_2

    return-object v1

    :cond_2
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/PackageBlock;->getName()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getResFile(Ljava/lang/String;)Lcom/reandroid/apk/ResFile;
    .locals 2

    invoke-virtual {p0, p1}, Lcom/reandroid/apk/ApkModule;->getInputSource(Ljava/lang/String;)Lcom/reandroid/archive/InputSource;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return-object v1

    :cond_0
    invoke-virtual {p0, p1}, Lcom/reandroid/apk/ApkModule;->listReferencedEntries(Ljava/lang/String;)Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_1

    return-object v1

    :cond_1
    new-instance p1, Lcom/reandroid/apk/ResFile;

    invoke-direct {p1, v0, p0}, Lcom/reandroid/apk/ResFile;-><init>(Lcom/reandroid/archive/InputSource;Ljava/util/List;)V

    return-object p1
.end method

.method public getResXmlDocument(Ljava/lang/String;)Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;
    .locals 0

    invoke-virtual {p0, p1}, Lcom/reandroid/apk/ApkModule;->getInputSource(Ljava/lang/String;)Lcom/reandroid/archive/InputSource;

    move-result-object p1

    if-eqz p1, :cond_0

    :try_start_0
    invoke-virtual {p0, p1}, Lcom/reandroid/apk/ApkModule;->loadResXmlDocument(Lcom/reandroid/archive/InputSource;)Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;

    move-result-object p0
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public getSplit()Ljava/lang/String;
    .locals 1

    invoke-virtual {p0}, Lcom/reandroid/apk/ApkModule;->hasAndroidManifest()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 p0, 0x0

    return-object p0

    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/apk/ApkModule;->getAndroidManifest()Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->getSplit()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getTableBlock()Lcom/reandroid/arsc/chunk/TableBlock;
    .locals 1

    iget-object v0, p0, Lcom/reandroid/apk/ApkModule;->mTableBlock:Lcom/reandroid/arsc/chunk/TableBlock;

    if-eqz v0, :cond_0

    return-object v0

    :cond_0
    invoke-direct {p0}, Lcom/reandroid/apk/ApkModule;->checkExternalFramework()V

    invoke-direct {p0}, Lcom/reandroid/apk/ApkModule;->checkSelfFramework()V

    iget-boolean v0, p0, Lcom/reandroid/apk/ApkModule;->mDisableLoadFramework:Z

    xor-int/lit8 v0, v0, 0x1

    invoke-virtual {p0, v0}, Lcom/reandroid/apk/ApkModule;->getTableBlock(Z)Lcom/reandroid/arsc/chunk/TableBlock;

    move-result-object p0

    return-object p0
.end method

.method public getTableBlock(Z)Lcom/reandroid/arsc/chunk/TableBlock;
    .locals 1

    iget-object v0, p0, Lcom/reandroid/apk/ApkModule;->mTableBlock:Lcom/reandroid/arsc/chunk/TableBlock;

    if-nez v0, :cond_2

    invoke-virtual {p0}, Lcom/reandroid/apk/ApkModule;->hasTableBlock()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 p0, 0x0

    return-object p0

    :cond_0
    :try_start_0
    invoke-virtual {p0}, Lcom/reandroid/apk/ApkModule;->loadTableBlock()Lcom/reandroid/arsc/chunk/TableBlock;

    move-result-object v0

    iput-object v0, p0, Lcom/reandroid/apk/ApkModule;->mTableBlock:Lcom/reandroid/arsc/chunk/TableBlock;

    if-eqz p1, :cond_1

    iget-boolean p1, p0, Lcom/reandroid/apk/ApkModule;->loadDefaultFramework:Z

    if-eqz p1, :cond_1

    invoke-virtual {p0}, Lcom/reandroid/apk/ApkModule;->getAndroidFrameworkVersion()Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p0, v0, p1}, Lcom/reandroid/apk/ApkModule;->initializeAndroidFramework(Lcom/reandroid/arsc/chunk/TableBlock;Ljava/lang/Integer;)Lcom/reandroid/apk/FrameworkApk;

    :cond_1
    invoke-direct {p0}, Lcom/reandroid/apk/ApkModule;->updateExternalFramework()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    invoke-direct {p0}, Lcom/reandroid/apk/ApkModule;->ensureLoadedManifestLinked()V

    return-object v0

    :catch_0
    move-exception p0

    new-instance p1, Ljava/lang/IllegalArgumentException;

    invoke-direct {p1, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/Throwable;)V

    throw p1

    :cond_2
    return-object v0
.end method

.method public getTableOriginalSource()Lcom/reandroid/archive/InputSource;
    .locals 1

    iget-object v0, p0, Lcom/reandroid/apk/ApkModule;->mTableOriginalSource:Lcom/reandroid/archive/InputSource;

    if-nez v0, :cond_0

    sget-object v0, Lcom/reandroid/arsc/chunk/TableBlock;->FILE_NAME:Ljava/lang/String;

    invoke-virtual {p0, v0}, Lcom/reandroid/apk/ApkModule;->getInputSource(Ljava/lang/String;)Lcom/reandroid/archive/InputSource;

    move-result-object v0

    iput-object v0, p0, Lcom/reandroid/apk/ApkModule;->mTableOriginalSource:Lcom/reandroid/archive/InputSource;

    :cond_0
    return-object v0
.end method

.method public getTag(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    iget-object p0, p0, Lcom/reandroid/apk/ApkModule;->mTagMaps:Ljava/util/Map;

    invoke-interface {p0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public getUncompressedFiles()Lcom/reandroid/apk/UncompressedFiles;
    .locals 0

    iget-object p0, p0, Lcom/reandroid/apk/ApkModule;->mUncompressedFiles:Lcom/reandroid/apk/UncompressedFiles;

    return-object p0
.end method

.method public getVersionCode()I
    .locals 0

    invoke-virtual {p0}, Lcom/reandroid/apk/ApkModule;->getAndroidManifest()Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;

    move-result-object p0

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->getVersionCode()Ljava/lang/Integer;

    move-result-object p0

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public getVolatileTableStringPool()Lcom/reandroid/arsc/pool/TableStringPool;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lcom/reandroid/apk/ApkModule;->mTableBlock:Lcom/reandroid/arsc/chunk/TableBlock;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/reandroid/arsc/chunk/TableBlock;->getStringPool()Lcom/reandroid/arsc/pool/TableStringPool;

    move-result-object p0

    return-object p0

    :cond_0
    sget-object v0, Lcom/reandroid/arsc/chunk/TableBlock;->FILE_NAME:Ljava/lang/String;

    invoke-virtual {p0, v0}, Lcom/reandroid/apk/ApkModule;->getInputSource(Ljava/lang/String;)Lcom/reandroid/archive/InputSource;

    move-result-object v0

    if-eqz v0, :cond_2

    instance-of v1, v0, Lcom/reandroid/archive/io/ArchiveFileEntrySource;

    if-nez v1, :cond_1

    instance-of v1, v0, Lcom/reandroid/archive/FileInputSource;

    if-nez v1, :cond_1

    invoke-virtual {p0}, Lcom/reandroid/apk/ApkModule;->getTableBlock()Lcom/reandroid/arsc/chunk/TableBlock;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/TableBlock;->getStringPool()Lcom/reandroid/arsc/pool/TableStringPool;

    move-result-object p0

    return-object p0

    :cond_1
    invoke-virtual {v0}, Lcom/reandroid/archive/InputSource;->openStream()Ljava/io/InputStream;

    move-result-object p0

    invoke-static {p0}, Lcom/reandroid/arsc/pool/TableStringPool;->readFromTable(Ljava/io/InputStream;)Lcom/reandroid/arsc/pool/TableStringPool;

    move-result-object v0

    invoke-virtual {p0}, Ljava/io/InputStream;->close()V

    return-object v0

    :cond_2
    new-instance p0, Ljava/io/IOException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Module don\'t have: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v1, Lcom/reandroid/arsc/chunk/TableBlock;->FILE_NAME:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public getZipEntryMap()Lcom/reandroid/archive/ZipEntryMap;
    .locals 0

    iget-object p0, p0, Lcom/reandroid/apk/ApkModule;->zipEntryMap:Lcom/reandroid/archive/ZipEntryMap;

    return-object p0
.end method

.method public hasAndroidManifest()Z
    .locals 1

    iget-object v0, p0, Lcom/reandroid/apk/ApkModule;->mManifestBlock:Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;

    if-nez v0, :cond_0

    invoke-virtual {p0}, Lcom/reandroid/apk/ApkModule;->getZipEntryMap()Lcom/reandroid/archive/ZipEntryMap;

    move-result-object p0

    sget-object v0, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->FILE_NAME:Ljava/lang/String;

    invoke-virtual {p0, v0}, Lcom/reandroid/archive/ZipEntryMap;->getInputSource(Ljava/lang/String;)Lcom/reandroid/archive/InputSource;

    move-result-object p0

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    const/4 p0, 0x1

    return p0
.end method

.method public hasAndroidManifestBlock()Z
    .locals 0
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    invoke-virtual {p0}, Lcom/reandroid/apk/ApkModule;->hasAndroidManifest()Z

    move-result p0

    return p0
.end method

.method public hasSignatureBlock()Z
    .locals 0

    invoke-virtual {p0}, Lcom/reandroid/apk/ApkModule;->getApkSignatureBlock()Lcom/reandroid/archive/block/ApkSignatureBlock;

    move-result-object p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public hasTableBlock()Z
    .locals 1

    iget-object v0, p0, Lcom/reandroid/apk/ApkModule;->mTableBlock:Lcom/reandroid/arsc/chunk/TableBlock;

    if-nez v0, :cond_0

    invoke-virtual {p0}, Lcom/reandroid/apk/ApkModule;->getZipEntryMap()Lcom/reandroid/archive/ZipEntryMap;

    move-result-object p0

    sget-object v0, Lcom/reandroid/arsc/chunk/TableBlock;->FILE_NAME:Ljava/lang/String;

    invoke-virtual {p0, v0}, Lcom/reandroid/archive/ZipEntryMap;->getInputSource(Ljava/lang/String;)Lcom/reandroid/archive/InputSource;

    move-result-object p0

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    const/4 p0, 0x1

    return p0
.end method

.method public initializeAndroidFramework(Lcom/reandroid/arsc/chunk/TableBlock;Ljava/lang/Integer;)Lcom/reandroid/apk/FrameworkApk;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-boolean v0, p0, Lcom/reandroid/apk/ApkModule;->mDisableLoadFramework:Z

    if-nez v0, :cond_2

    if-eqz p1, :cond_2

    invoke-direct {p0, p1}, Lcom/reandroid/apk/ApkModule;->isAndroid(Lcom/reandroid/arsc/chunk/TableBlock;)Z

    move-result v0

    if-nez v0, :cond_2

    const/4 v0, 0x1

    invoke-virtual {p0, p2, v0}, Lcom/reandroid/apk/ApkModule;->getLoadedFramework(Ljava/lang/Integer;Z)Lcom/reandroid/apk/FrameworkApk;

    move-result-object v0

    if-eqz v0, :cond_0

    return-object v0

    :cond_0
    const-string v0, "Initializing android framework ..."

    invoke-virtual {p0, v0}, Lcom/reandroid/apk/ApkModule;->logMessage(Ljava/lang/String;)V

    if-nez p2, :cond_1

    const-string p2, "Can not read framework version, loading latest"

    invoke-virtual {p0, p2}, Lcom/reandroid/apk/ApkModule;->logMessage(Ljava/lang/String;)V

    invoke-static {}, Lcom/reandroid/apk/AndroidFrameworks;->getLatest()Lcom/reandroid/apk/FrameworkApk;

    move-result-object p2

    goto :goto_0

    :cond_1
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Loading android framework for version: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/reandroid/apk/ApkModule;->logMessage(Ljava/lang/String;)V

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result p2

    invoke-static {p2}, Lcom/reandroid/apk/AndroidFrameworks;->getBestMatch(I)Lcom/reandroid/apk/FrameworkApk;

    move-result-object p2

    :goto_0
    invoke-virtual {p2}, Lcom/reandroid/apk/FrameworkApk;->getTableBlock()Lcom/reandroid/arsc/model/FrameworkTable;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/reandroid/arsc/chunk/TableBlock;->addFramework(Lcom/reandroid/arsc/chunk/TableBlock;)V

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "Initialized framework: "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2}, Lcom/reandroid/apk/FrameworkApk;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, " ("

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p2}, Lcom/reandroid/apk/FrameworkApk;->getVersionName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, ")"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/apk/ApkModule;->logMessage(Ljava/lang/String;)V

    return-object p2

    :cond_2
    const/4 p0, 0x0

    return-object p0
.end method

.method public initializeAndroidFramework(Lcom/reandroid/xml/XMLDocument;)Lcom/reandroid/apk/FrameworkApk;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lcom/reandroid/apk/ApkModule;->preferredFramework:Ljava/lang/Integer;

    if-eqz v0, :cond_0

    invoke-virtual {p0, v0}, Lcom/reandroid/apk/ApkModule;->initializeAndroidFramework(Ljava/lang/Integer;)Lcom/reandroid/apk/FrameworkApk;

    move-result-object p0

    return-object p0

    :cond_0
    invoke-direct {p0, p1}, Lcom/reandroid/apk/ApkModule;->isAndroidCoreApp(Lcom/reandroid/xml/XMLDocument;)Z

    move-result v0

    if-eqz v0, :cond_1

    const-string p1, "Looks framework itself, skip loading frameworks"

    invoke-virtual {p0, p1}, Lcom/reandroid/apk/ApkModule;->logMessage(Ljava/lang/String;)V

    const/4 p0, 0x0

    return-object p0

    :cond_1
    invoke-direct {p0, p1}, Lcom/reandroid/apk/ApkModule;->readVersionCode(Lcom/reandroid/xml/XMLDocument;)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/apk/ApkModule;->initializeAndroidFramework(Ljava/lang/Integer;)Lcom/reandroid/apk/FrameworkApk;

    move-result-object p0

    return-object p0
.end method

.method public initializeAndroidFramework(Ljava/lang/Integer;)Lcom/reandroid/apk/FrameworkApk;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/reandroid/apk/ApkModule;->getTableBlock(Z)Lcom/reandroid/arsc/chunk/TableBlock;

    move-result-object v0

    invoke-virtual {p0, v0, p1}, Lcom/reandroid/apk/ApkModule;->initializeAndroidFramework(Lcom/reandroid/arsc/chunk/TableBlock;Ljava/lang/Integer;)Lcom/reandroid/apk/FrameworkApk;

    move-result-object p0

    return-object p0
.end method

.method public isBaseModule()Z
    .locals 2

    invoke-virtual {p0}, Lcom/reandroid/apk/ApkModule;->hasAndroidManifest()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    :cond_0
    :try_start_0
    invoke-virtual {p0}, Lcom/reandroid/apk/ApkModule;->getAndroidManifest()Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->isSplit()Z

    move-result v0

    if-nez v0, :cond_1

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->getMainActivity()Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    if-eqz p0, :cond_1

    const/4 p0, 0x1

    return p0

    :catch_0
    :cond_1
    return v1
.end method

.method public isFrameworkVersionLoaded(Ljava/lang/Integer;)Z
    .locals 3

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return v0

    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/apk/ApkModule;->getLoadedFrameworks()Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_1
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/reandroid/arsc/chunk/TableBlock;

    instance-of v2, v1, Lcom/reandroid/arsc/model/FrameworkTable;

    if-eqz v2, :cond_1

    check-cast v1, Lcom/reandroid/arsc/model/FrameworkTable;

    invoke-virtual {v1}, Lcom/reandroid/arsc/model/FrameworkTable;->getVersionCode()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/Integer;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    const/4 p0, 0x1

    return p0

    :cond_2
    return v0
.end method

.method public keepManifestChanges()V
    .locals 1

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/reandroid/apk/ApkModule;->mManifestOriginalSource:Lcom/reandroid/archive/InputSource;

    return-void
.end method

.method public keepTableBlockChanges()V
    .locals 1

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/reandroid/apk/ApkModule;->mTableOriginalSource:Lcom/reandroid/archive/InputSource;

    return-void
.end method

.method public listDexFiles()Ljava/util/List;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/reandroid/apk/DexFileInputSource;",
            ">;"
        }
    .end annotation

    new-instance v0, Lcom/reandroid/utils/collection/ArrayCollection;

    invoke-direct {v0}, Lcom/reandroid/utils/collection/ArrayCollection;-><init>()V

    invoke-virtual {p0}, Lcom/reandroid/apk/ApkModule;->getInputSources()[Lcom/reandroid/archive/InputSource;

    move-result-object p0

    array-length v1, p0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_2

    aget-object v3, p0, v2

    invoke-virtual {v3}, Lcom/reandroid/archive/InputSource;->getAlias()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lcom/reandroid/apk/DexFileInputSource;->isDexName(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_1

    instance-of v4, v3, Lcom/reandroid/apk/DexFileInputSource;

    if-eqz v4, :cond_0

    check-cast v3, Lcom/reandroid/apk/DexFileInputSource;

    goto :goto_1

    :cond_0
    new-instance v4, Lcom/reandroid/apk/DexFileInputSource;

    invoke-virtual {v3}, Lcom/reandroid/archive/InputSource;->getAlias()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v4, v5, v3}, Lcom/reandroid/apk/DexFileInputSource;-><init>(Ljava/lang/String;Lcom/reandroid/archive/InputSource;)V

    move-object v3, v4

    :goto_1
    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_2
    invoke-static {v0}, Lcom/reandroid/apk/DexFileInputSource;->sort(Ljava/util/List;)V

    return-object v0
.end method

.method public listInputSources()Ljava/util/List;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/reandroid/archive/InputSource;",
            ">;"
        }
    .end annotation

    invoke-virtual {p0}, Lcom/reandroid/apk/ApkModule;->getZipEntryMap()Lcom/reandroid/archive/ZipEntryMap;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/archive/ZipEntryMap;->listInputSources()Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public listNativeLibraryFiles()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/reandroid/archive/InputSource;",
            ">;"
        }
    .end annotation

    invoke-virtual {p0}, Lcom/reandroid/apk/ApkModule;->getZipEntryMap()Lcom/reandroid/archive/ZipEntryMap;

    move-result-object p0

    new-instance v0, Lcom/reandroid/apk/ApkModule$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lcom/reandroid/apk/ApkModule$$ExternalSyntheticLambda0;-><init>()V

    invoke-virtual {p0, v0}, Lcom/reandroid/archive/ZipEntryMap;->iteratorWithPath(Ljava/util/function/Predicate;)Ljava/util/Iterator;

    move-result-object p0

    invoke-static {p0}, Lcom/reandroid/utils/collection/CollectionUtil;->toList(Ljava/util/Iterator;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public listReferencedEntries(Ljava/lang/String;)Ljava/util/List;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Lcom/reandroid/arsc/value/Entry;",
            ">;"
        }
    .end annotation

    new-instance v0, Lcom/reandroid/utils/collection/ArrayCollection;

    invoke-direct {v0}, Lcom/reandroid/utils/collection/ArrayCollection;-><init>()V

    invoke-virtual {p0}, Lcom/reandroid/apk/ApkModule;->getTableBlock()Lcom/reandroid/arsc/chunk/TableBlock;

    move-result-object p0

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/TableBlock;->getStringPool()Lcom/reandroid/arsc/pool/TableStringPool;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/pool/TableStringPool;->getAll(Ljava/lang/String;)Ljava/util/Iterator;

    move-result-object p0

    new-instance p1, Lcom/reandroid/apk/ApkModule$$ExternalSyntheticLambda1;

    invoke-direct {p1}, Lcom/reandroid/apk/ApkModule$$ExternalSyntheticLambda1;-><init>()V

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/reandroid/arsc/item/TableString;

    invoke-virtual {v1, p1}, Lcom/reandroid/arsc/item/TableString;->getEntries(Ljava/util/function/Predicate;)Ljava/util/Iterator;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/reandroid/utils/collection/ArrayCollection;->addAll(Ljava/util/Iterator;)V

    goto :goto_0

    :cond_0
    return-object v0
.end method

.method public listResFiles()Ljava/util/List;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/reandroid/apk/ResFile;",
            ">;"
        }
    .end annotation

    const/4 v0, 0x0

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lcom/reandroid/apk/ApkModule;->listResFiles(ILcom/reandroid/arsc/value/ResConfig;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public listResFiles(ILcom/reandroid/arsc/value/ResConfig;)Ljava/util/List;
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Lcom/reandroid/arsc/value/ResConfig;",
            ")",
            "Ljava/util/List<",
            "Lcom/reandroid/apk/ResFile;",
            ">;"
        }
    .end annotation

    new-instance v0, Lcom/reandroid/utils/collection/ArrayCollection;

    invoke-direct {v0}, Lcom/reandroid/utils/collection/ArrayCollection;-><init>()V

    invoke-virtual {p0}, Lcom/reandroid/apk/ApkModule;->getTableBlock()Lcom/reandroid/arsc/chunk/TableBlock;

    move-result-object v1

    if-eqz v1, :cond_2

    invoke-virtual {v1}, Lcom/reandroid/arsc/chunk/TableBlock;->getStringPool()Lcom/reandroid/arsc/pool/TableStringPool;

    move-result-object v1

    invoke-virtual {p0}, Lcom/reandroid/apk/ApkModule;->getInputSources()[Lcom/reandroid/archive/InputSource;

    move-result-object v2

    array-length v3, v2

    const/4 v4, 0x0

    :goto_0
    if-ge v4, v3, :cond_2

    aget-object v5, v2, v4

    invoke-virtual {v5}, Lcom/reandroid/archive/InputSource;->getAlias()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v1, v6}, Lcom/reandroid/arsc/pool/TableStringPool;->getAll(Ljava/lang/String;)Ljava/util/Iterator;

    move-result-object v6

    :cond_0
    :goto_1
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_1

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/reandroid/arsc/item/TableString;

    invoke-direct {p0, v7, p1, p2}, Lcom/reandroid/apk/ApkModule;->filterResFileEntries(Lcom/reandroid/arsc/item/TableString;ILcom/reandroid/arsc/value/ResConfig;)Ljava/util/List;

    move-result-object v7

    invoke-interface {v7}, Ljava/util/List;->isEmpty()Z

    move-result v8

    if-nez v8, :cond_0

    new-instance v8, Lcom/reandroid/apk/ResFile;

    invoke-direct {v8, v5, v7}, Lcom/reandroid/apk/ResFile;-><init>(Lcom/reandroid/archive/InputSource;Ljava/util/List;)V

    invoke-interface {v0, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1

    :cond_1
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_2
    return-object v0
.end method

.method public loadResXmlDocument(Lcom/reandroid/archive/InputSource;)Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    instance-of v0, p1, Lcom/reandroid/archive/BlockInputSource;

    if-eqz v0, :cond_0

    move-object v0, p1

    check-cast v0, Lcom/reandroid/archive/BlockInputSource;

    invoke-virtual {v0}, Lcom/reandroid/archive/BlockInputSource;->getBlock()Lcom/reandroid/arsc/base/Block;

    move-result-object v0

    instance-of v1, v0, Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;

    if-eqz v1, :cond_0

    check-cast v0, Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    if-nez v0, :cond_1

    new-instance v0, Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;

    invoke-direct {v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;-><init>()V

    invoke-virtual {p1}, Lcom/reandroid/archive/InputSource;->openStream()Ljava/io/InputStream;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;->readBytes(Ljava/io/InputStream;)V

    :cond_1
    invoke-virtual {v0, p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;->setApkFile(Lcom/reandroid/arsc/ApkFile;)V

    invoke-virtual {v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;->getPackageBlock()Lcom/reandroid/arsc/chunk/PackageBlock;

    move-result-object v1

    if-nez v1, :cond_2

    invoke-virtual {p1}, Lcom/reandroid/archive/InputSource;->getAlias()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/reandroid/apk/ApkModule;->findPackageForPath(Ljava/lang/String;)Lcom/reandroid/arsc/chunk/PackageBlock;

    move-result-object p0

    invoke-virtual {v0, p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;->setPackageBlock(Lcom/reandroid/arsc/chunk/PackageBlock;)V

    :cond_2
    return-object v0
.end method

.method public loadResXmlDocument(Ljava/lang/String;)Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p0, p1}, Lcom/reandroid/apk/ApkModule;->getInputSource(Ljava/lang/String;)Lcom/reandroid/archive/InputSource;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {p0, v0}, Lcom/reandroid/apk/ApkModule;->loadResXmlDocument(Lcom/reandroid/archive/InputSource;)Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;

    move-result-object p0

    return-object p0

    :cond_0
    new-instance p0, Ljava/io/FileNotFoundException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "No such file in apk: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/io/FileNotFoundException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public loadSignatureBlock(Ljava/io/File;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p1}, Ljava/io/File;->isFile()Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/reandroid/apk/ApkModule;->apkSignatureBlock:Lcom/reandroid/archive/block/ApkSignatureBlock;

    if-nez v0, :cond_0

    new-instance v0, Lcom/reandroid/archive/block/ApkSignatureBlock;

    invoke-direct {v0}, Lcom/reandroid/archive/block/ApkSignatureBlock;-><init>()V

    :cond_0
    invoke-virtual {v0, p1}, Lcom/reandroid/archive/block/ApkSignatureBlock;->read(Ljava/io/File;)V

    invoke-virtual {p0, v0}, Lcom/reandroid/apk/ApkModule;->setApkSignatureBlock(Lcom/reandroid/archive/block/ApkSignatureBlock;)V

    return-void

    :cond_1
    new-instance p0, Ljava/io/IOException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "No such file: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method loadTableBlock()Lcom/reandroid/arsc/chunk/TableBlock;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    sget-object v0, Lcom/reandroid/arsc/chunk/TableBlock;->FILE_NAME:Ljava/lang/String;

    invoke-virtual {p0, v0}, Lcom/reandroid/apk/ApkModule;->getInputSource(Ljava/lang/String;)Lcom/reandroid/archive/InputSource;

    move-result-object v0

    if-eqz v0, :cond_1

    instance-of v1, v0, Lcom/reandroid/archive/BlockInputSource;

    if-eqz v1, :cond_0

    move-object v1, v0

    check-cast v1, Lcom/reandroid/archive/BlockInputSource;

    invoke-virtual {v1}, Lcom/reandroid/archive/BlockInputSource;->getBlock()Lcom/reandroid/arsc/base/Block;

    move-result-object v1

    check-cast v1, Lcom/reandroid/arsc/chunk/TableBlock;

    goto :goto_0

    :cond_0
    invoke-direct {p0, v0}, Lcom/reandroid/apk/ApkModule;->setTableOriginalSource(Lcom/reandroid/archive/InputSource;)V

    invoke-virtual {v0}, Lcom/reandroid/archive/InputSource;->openStream()Ljava/io/InputStream;

    move-result-object v1

    invoke-static {v1}, Lcom/reandroid/arsc/chunk/TableBlock;->load(Ljava/io/InputStream;)Lcom/reandroid/arsc/chunk/TableBlock;

    move-result-object v2

    invoke-virtual {v1}, Ljava/io/InputStream;->close()V

    move-object v1, v2

    :goto_0
    new-instance v2, Lcom/reandroid/archive/BlockInputSource;

    invoke-virtual {v0}, Lcom/reandroid/archive/InputSource;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3, v1}, Lcom/reandroid/archive/BlockInputSource;-><init>(Ljava/lang/String;Lcom/reandroid/arsc/base/Block;)V

    invoke-virtual {v2, v0}, Lcom/reandroid/archive/BlockInputSource;->copyAttributes(Lcom/reandroid/archive/InputSource;)V

    invoke-virtual {p0}, Lcom/reandroid/apk/ApkModule;->getZipEntryMap()Lcom/reandroid/archive/ZipEntryMap;

    move-result-object v0

    invoke-virtual {v0, v2}, Lcom/reandroid/archive/ZipEntryMap;->add(Lcom/reandroid/archive/InputSource;)V

    invoke-virtual {v1, p0}, Lcom/reandroid/arsc/chunk/TableBlock;->setApkFile(Lcom/reandroid/arsc/ApkFile;)V

    return-object v1

    :cond_1
    new-instance p0, Ljava/io/IOException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Entry not found: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v1, Lcom/reandroid/arsc/chunk/TableBlock;->FILE_NAME:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method logMessage(Ljava/lang/String;)V
    .locals 0

    iget-object p0, p0, Lcom/reandroid/apk/ApkModule;->apkLogger:Lcom/reandroid/apk/APKLogger;

    if-eqz p0, :cond_0

    invoke-interface {p0, p1}, Lcom/reandroid/apk/APKLogger;->logMessage(Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public merge(Lcom/reandroid/apk/ApkModule;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Lcom/reandroid/apk/ApkModule;->merge(Lcom/reandroid/apk/ApkModule;Z)V

    return-void
.end method

.method public merge(Lcom/reandroid/apk/ApkModule;Z)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    if-eqz p1, :cond_0

    if-eq p1, p0, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Merging: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/reandroid/apk/ApkModule;->getModuleName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/reandroid/apk/ApkModule;->logMessage(Ljava/lang/String;)V

    invoke-direct {p0, p1, p2}, Lcom/reandroid/apk/ApkModule;->validateMerge(Lcom/reandroid/apk/ApkModule;Z)V

    invoke-direct {p0, p1}, Lcom/reandroid/apk/ApkModule;->mergeDexFiles(Lcom/reandroid/apk/ApkModule;)V

    invoke-direct {p0, p1}, Lcom/reandroid/apk/ApkModule;->mergeTable(Lcom/reandroid/apk/ApkModule;)V

    invoke-direct {p0, p1}, Lcom/reandroid/apk/ApkModule;->mergeFiles(Lcom/reandroid/apk/ApkModule;)V

    invoke-virtual {p0}, Lcom/reandroid/apk/ApkModule;->getUncompressedFiles()Lcom/reandroid/apk/UncompressedFiles;

    move-result-object p2

    invoke-virtual {p1}, Lcom/reandroid/apk/ApkModule;->getUncompressedFiles()Lcom/reandroid/apk/UncompressedFiles;

    move-result-object v0

    invoke-virtual {p2, v0}, Lcom/reandroid/apk/UncompressedFiles;->merge(Lcom/reandroid/apk/UncompressedFiles;)V

    invoke-direct {p0, p1}, Lcom/reandroid/apk/ApkModule;->mergeFusedModules(Lcom/reandroid/apk/ApkModule;)V

    :cond_0
    return-void
.end method

.method public putTag(Ljava/lang/Object;Ljava/lang/Object;)V
    .locals 0

    iget-object p0, p0, Lcom/reandroid/apk/ApkModule;->mTagMaps:Ljava/util/Map;

    invoke-interface {p0, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public refreshManifest()V
    .locals 0

    iget-object p0, p0, Lcom/reandroid/apk/ApkModule;->mManifestBlock:Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->refreshFull()V

    :cond_0
    return-void
.end method

.method public refreshTable()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/reandroid/apk/ApkModule;->mTableBlock:Lcom/reandroid/arsc/chunk/TableBlock;

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/TableBlock;->refreshFull()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public removeDir(Ljava/lang/String;)V
    .locals 0

    invoke-virtual {p0}, Lcom/reandroid/apk/ApkModule;->getZipEntryMap()Lcom/reandroid/archive/ZipEntryMap;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/archive/ZipEntryMap;->removeDir(Ljava/lang/String;)V

    return-void
.end method

.method public removeInputSource(Ljava/lang/String;)Lcom/reandroid/archive/InputSource;
    .locals 0

    invoke-virtual {p0}, Lcom/reandroid/apk/ApkModule;->getZipEntryMap()Lcom/reandroid/archive/ZipEntryMap;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/archive/ZipEntryMap;->remove(Ljava/lang/String;)Lcom/reandroid/archive/InputSource;

    move-result-object p0

    return-object p0
.end method

.method public removeResFile(Ljava/lang/String;)Z
    .locals 1

    const/4 v0, 0x1

    invoke-virtual {p0, p1, v0}, Lcom/reandroid/apk/ApkModule;->removeResFile(Ljava/lang/String;Z)Z

    move-result p0

    return p0
.end method

.method public removeResFile(Ljava/lang/String;Z)Z
    .locals 2

    invoke-virtual {p0, p1}, Lcom/reandroid/apk/ApkModule;->getInputSource(Ljava/lang/String;)Lcom/reandroid/archive/InputSource;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    :cond_0
    invoke-virtual {p0, p1}, Lcom/reandroid/apk/ApkModule;->getResFile(Ljava/lang/String;)Lcom/reandroid/apk/ResFile;

    move-result-object v0

    if-nez v0, :cond_1

    return v1

    :cond_1
    invoke-virtual {v0, p2}, Lcom/reandroid/apk/ResFile;->delete(Z)V

    invoke-virtual {p0, p1}, Lcom/reandroid/apk/ApkModule;->removeInputSource(Ljava/lang/String;)Lcom/reandroid/archive/InputSource;

    const/4 p0, 0x1

    return p0
.end method

.method public removeResFiles(I)Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Ljava/util/List<",
            "Lcom/reandroid/arsc/value/Entry;",
            ">;"
        }
    .end annotation

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Lcom/reandroid/apk/ApkModule;->removeResFiles(ILcom/reandroid/arsc/value/ResConfig;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public removeResFiles(ILcom/reandroid/arsc/value/ResConfig;)Ljava/util/List;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Lcom/reandroid/arsc/value/ResConfig;",
            ")",
            "Ljava/util/List<",
            "Lcom/reandroid/arsc/value/Entry;",
            ">;"
        }
    .end annotation

    new-instance v0, Lcom/reandroid/utils/collection/ArrayCollection;

    invoke-direct {v0}, Lcom/reandroid/utils/collection/ArrayCollection;-><init>()V

    if-nez p1, :cond_0

    if-eqz p2, :cond_1

    :cond_0
    invoke-virtual {p0, p1, p2}, Lcom/reandroid/apk/ApkModule;->listResFiles(ILcom/reandroid/arsc/value/ResConfig;)Ljava/util/List;

    move-result-object p1

    invoke-virtual {p0}, Lcom/reandroid/apk/ApkModule;->getZipEntryMap()Lcom/reandroid/archive/ZipEntryMap;

    move-result-object p0

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/reandroid/apk/ResFile;

    invoke-virtual {p2}, Lcom/reandroid/apk/ResFile;->iterator()Ljava/util/Iterator;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/reandroid/utils/collection/ArrayCollection;->addAll(Ljava/util/Iterator;)V

    invoke-virtual {p2}, Lcom/reandroid/apk/ResFile;->getInputSource()Lcom/reandroid/archive/InputSource;

    move-result-object p2

    invoke-virtual {p0, p2}, Lcom/reandroid/archive/ZipEntryMap;->remove(Lcom/reandroid/archive/InputSource;)Lcom/reandroid/archive/InputSource;

    goto :goto_0

    :cond_1
    return-object v0
.end method

.method public removeResFilesWithEntry(I)V
    .locals 2

    const/4 v0, 0x0

    const/4 v1, 0x1

    invoke-virtual {p0, p1, v0, v1}, Lcom/reandroid/apk/ApkModule;->removeResFilesWithEntry(ILcom/reandroid/arsc/value/ResConfig;Z)V

    return-void
.end method

.method public removeResFilesWithEntry(ILcom/reandroid/arsc/value/ResConfig;Z)V
    .locals 2

    invoke-virtual {p0, p1, p2}, Lcom/reandroid/apk/ApkModule;->removeResFiles(ILcom/reandroid/arsc/value/ResConfig;)Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    const/4 p2, 0x0

    :cond_0
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/arsc/value/Entry;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/reandroid/arsc/value/Entry;->isNull()Z

    move-result v1

    if-nez v1, :cond_0

    if-eqz p3, :cond_1

    if-nez p2, :cond_1

    invoke-virtual {v0}, Lcom/reandroid/arsc/value/Entry;->getTypeBlock()Lcom/reandroid/arsc/chunk/TypeBlock;

    move-result-object p2

    invoke-virtual {p2}, Lcom/reandroid/arsc/chunk/TypeBlock;->getParentSpecTypePair()Lcom/reandroid/arsc/container/SpecTypePair;

    move-result-object p2

    :cond_1
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/reandroid/arsc/value/Entry;->setNull(Z)V

    goto :goto_0

    :cond_2
    if-eqz p2, :cond_3

    invoke-virtual {p2, p1}, Lcom/reandroid/arsc/container/SpecTypePair;->removeNullEntries(I)Z

    :cond_3
    return-void
.end method

.method public removeTag(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    iget-object p0, p0, Lcom/reandroid/apk/ApkModule;->mTagMaps:Ljava/util/Map;

    invoke-interface {p0, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public scanSignatureInfoFiles(Ljava/io/File;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p1}, Ljava/io/File;->isDirectory()Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/reandroid/apk/ApkModule;->apkSignatureBlock:Lcom/reandroid/archive/block/ApkSignatureBlock;

    if-nez v0, :cond_0

    new-instance v0, Lcom/reandroid/archive/block/ApkSignatureBlock;

    invoke-direct {v0}, Lcom/reandroid/archive/block/ApkSignatureBlock;-><init>()V

    :cond_0
    invoke-virtual {v0, p1}, Lcom/reandroid/archive/block/ApkSignatureBlock;->scanSplitFiles(Ljava/io/File;)V

    invoke-virtual {p0, v0}, Lcom/reandroid/apk/ApkModule;->setApkSignatureBlock(Lcom/reandroid/archive/block/ApkSignatureBlock;)V

    return-void

    :cond_1
    new-instance p0, Ljava/io/IOException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "No such directory: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public setAPKLogger(Lcom/reandroid/apk/APKLogger;)V
    .locals 0

    iput-object p1, p0, Lcom/reandroid/apk/ApkModule;->apkLogger:Lcom/reandroid/apk/APKLogger;

    return-void
.end method

.method public setApkSignatureBlock(Lcom/reandroid/archive/block/ApkSignatureBlock;)V
    .locals 0

    iput-object p1, p0, Lcom/reandroid/apk/ApkModule;->apkSignatureBlock:Lcom/reandroid/archive/block/ApkSignatureBlock;

    return-void
.end method

.method public setApkType(Lcom/reandroid/arsc/ApkFile$ApkType;)V
    .locals 0

    iput-object p1, p0, Lcom/reandroid/apk/ApkModule;->mApkType:Lcom/reandroid/arsc/ApkFile$ApkType;

    return-void
.end method

.method public setCloseable(Ljava/io/Closeable;)V
    .locals 0

    iput-object p1, p0, Lcom/reandroid/apk/ApkModule;->mCloseable:Ljava/io/Closeable;

    return-void
.end method

.method public setExtractNativeLibs(Ljava/lang/Boolean;)V
    .locals 0

    if-nez p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-nez p1, :cond_1

    const/4 p1, 0x2

    goto :goto_0

    :cond_1
    const/4 p1, 0x3

    :goto_0
    iput p1, p0, Lcom/reandroid/apk/ApkModule;->extractNativeLibs:I

    return-void
.end method

.method public setLoadDefaultFramework(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/reandroid/apk/ApkModule;->loadDefaultFramework:Z

    xor-int/lit8 p1, p1, 0x1

    iput-boolean p1, p0, Lcom/reandroid/apk/ApkModule;->mDisableLoadFramework:Z

    return-void
.end method

.method public setManifest(Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;)V
    .locals 3

    invoke-virtual {p0}, Lcom/reandroid/apk/ApkModule;->getZipEntryMap()Lcom/reandroid/archive/ZipEntryMap;

    move-result-object v0

    if-nez p1, :cond_0

    const/4 p1, 0x0

    iput-object p1, p0, Lcom/reandroid/apk/ApkModule;->mManifestBlock:Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;

    iput-object p1, p0, Lcom/reandroid/apk/ApkModule;->mManifestOriginalSource:Lcom/reandroid/archive/InputSource;

    sget-object p0, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->FILE_NAME:Ljava/lang/String;

    invoke-virtual {v0, p0}, Lcom/reandroid/archive/ZipEntryMap;->remove(Ljava/lang/String;)Lcom/reandroid/archive/InputSource;

    return-void

    :cond_0
    invoke-virtual {p1, p0}, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->setApkFile(Lcom/reandroid/arsc/ApkFile;)V

    new-instance v1, Lcom/reandroid/archive/BlockInputSource;

    sget-object v2, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->FILE_NAME:Ljava/lang/String;

    invoke-direct {v1, v2, p1}, Lcom/reandroid/archive/BlockInputSource;-><init>(Ljava/lang/String;Lcom/reandroid/arsc/base/Block;)V

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Lcom/reandroid/archive/BlockInputSource;->setMethod(I)V

    invoke-virtual {v1, v2}, Lcom/reandroid/archive/BlockInputSource;->setSort(I)V

    invoke-virtual {v0, v1}, Lcom/reandroid/archive/ZipEntryMap;->add(Lcom/reandroid/archive/InputSource;)V

    iput-object p1, p0, Lcom/reandroid/apk/ApkModule;->mManifestBlock:Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;

    return-void
.end method

.method public setModuleName(Ljava/lang/String;)V
    .locals 0

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iput-object p1, p0, Lcom/reandroid/apk/ApkModule;->moduleName:Ljava/lang/String;

    iget-object p0, p0, Lcom/reandroid/apk/ApkModule;->zipEntryMap:Lcom/reandroid/archive/ZipEntryMap;

    invoke-virtual {p0, p1}, Lcom/reandroid/archive/ZipEntryMap;->setModuleName(Ljava/lang/String;)V

    return-void
.end method

.method public setPackageName(Ljava/lang/String;)V
    .locals 5

    invoke-virtual {p0}, Lcom/reandroid/apk/ApkModule;->getPackageName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0}, Lcom/reandroid/apk/ApkModule;->hasAndroidManifest()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-virtual {p0}, Lcom/reandroid/apk/ApkModule;->getAndroidManifest()Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;

    move-result-object v1

    invoke-virtual {v1, p1}, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->setPackageName(Ljava/lang/String;)V

    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/apk/ApkModule;->hasTableBlock()Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-virtual {p0}, Lcom/reandroid/apk/ApkModule;->getTableBlock()Lcom/reandroid/arsc/chunk/TableBlock;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/TableBlock;->getPackageArray()Lcom/reandroid/arsc/array/PackageArray;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/arsc/array/PackageArray;->listItems()Ljava/lang/Iterable;

    move-result-object v1

    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_1
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/reandroid/arsc/chunk/PackageBlock;

    invoke-virtual {p0}, Lcom/reandroid/arsc/array/PackageArray;->size()I

    move-result v3

    const/4 v4, 0x1

    if-ne v3, v4, :cond_2

    invoke-virtual {v2, p1}, Lcom/reandroid/arsc/chunk/PackageBlock;->setName(Ljava/lang/String;)V

    goto :goto_0

    :cond_2
    invoke-virtual {v2}, Lcom/reandroid/arsc/chunk/PackageBlock;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_1

    invoke-virtual {v3, v0, p1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/reandroid/arsc/chunk/PackageBlock;->setName(Ljava/lang/String;)V

    goto :goto_0

    :cond_3
    return-void
.end method

.method public setPreferredFramework(Ljava/lang/Integer;)V
    .locals 2

    if-eqz p1, :cond_0

    iget-object v0, p0, Lcom/reandroid/apk/ApkModule;->preferredFramework:Ljava/lang/Integer;

    invoke-virtual {p1, v0}, Ljava/lang/Integer;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    :cond_0
    iput-object p1, p0, Lcom/reandroid/apk/ApkModule;->preferredFramework:Ljava/lang/Integer;

    if-eqz p1, :cond_1

    iget-object v0, p0, Lcom/reandroid/apk/ApkModule;->mTableBlock:Lcom/reandroid/arsc/chunk/TableBlock;

    if-eqz v0, :cond_1

    invoke-virtual {p0, p1}, Lcom/reandroid/apk/ApkModule;->isFrameworkVersionLoaded(Ljava/lang/Integer;)Z

    move-result v0

    if-nez v0, :cond_1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Initializing preferred framework: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/reandroid/apk/ApkModule;->logMessage(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/reandroid/apk/ApkModule;->mTableBlock:Lcom/reandroid/arsc/chunk/TableBlock;

    invoke-virtual {v0}, Lcom/reandroid/arsc/chunk/TableBlock;->clearFrameworks()V

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    invoke-static {p1}, Lcom/reandroid/apk/AndroidFrameworks;->getBestMatch(I)Lcom/reandroid/apk/FrameworkApk;

    move-result-object p1

    invoke-static {p1}, Lcom/reandroid/apk/AndroidFrameworks;->setCurrent(Lcom/reandroid/apk/FrameworkApk;)V

    iget-object v0, p0, Lcom/reandroid/apk/ApkModule;->mTableBlock:Lcom/reandroid/arsc/chunk/TableBlock;

    invoke-virtual {p1}, Lcom/reandroid/apk/FrameworkApk;->getTableBlock()Lcom/reandroid/arsc/model/FrameworkTable;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/reandroid/arsc/chunk/TableBlock;->addFramework(Lcom/reandroid/arsc/chunk/TableBlock;)V

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Initialized framework: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/reandroid/apk/FrameworkApk;->getVersionCode()I

    move-result p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/apk/ApkModule;->logMessage(Ljava/lang/String;)V

    :cond_1
    return-void
.end method

.method public setResourcesRootDir(Ljava/lang/String;)V
    .locals 6

    invoke-virtual {p0}, Lcom/reandroid/apk/ApkModule;->listResFiles()Ljava/util/List;

    move-result-object v0

    new-instance v1, Ljava/util/HashSet;

    invoke-direct {v1}, Ljava/util/HashSet;-><init>()V

    invoke-virtual {p0}, Lcom/reandroid/apk/ApkModule;->getInputSources()[Lcom/reandroid/archive/InputSource;

    move-result-object v2

    array-length v3, v2

    const/4 v4, 0x0

    :goto_0
    if-ge v4, v3, :cond_0

    aget-object v5, v2, v4

    invoke-virtual {v5}, Lcom/reandroid/archive/InputSource;->getAlias()Ljava/lang/String;

    move-result-object v5

    invoke-interface {v1, v5}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_0
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_1
    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/reandroid/apk/ResFile;

    invoke-virtual {v2}, Lcom/reandroid/apk/ResFile;->getFilePath()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3, p1}, Lcom/reandroid/apk/ApkUtil;->replaceRootDir(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-interface {v1, v4}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_1

    invoke-interface {v1, v3}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    invoke-interface {v1, v4}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    invoke-virtual {v2, v4}, Lcom/reandroid/apk/ResFile;->setFilePath(Ljava/lang/String;)V

    invoke-virtual {v2}, Lcom/reandroid/apk/ResFile;->getInputSource()Lcom/reandroid/archive/InputSource;

    move-result-object v2

    invoke-virtual {v2}, Lcom/reandroid/archive/InputSource;->getMethod()I

    move-result v2

    if-nez v2, :cond_2

    invoke-virtual {p0}, Lcom/reandroid/apk/ApkModule;->getUncompressedFiles()Lcom/reandroid/apk/UncompressedFiles;

    move-result-object v2

    invoke-virtual {v2, v3, v4}, Lcom/reandroid/apk/UncompressedFiles;->replacePath(Ljava/lang/String;Ljava/lang/String;)V

    :cond_2
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v5, "Root changed: \'"

    invoke-direct {v2, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "\' -> \'"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "\'"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v2}, Lcom/reandroid/apk/ApkModule;->logVerbose(Ljava/lang/String;)V

    goto :goto_1

    :cond_3
    invoke-virtual {p0}, Lcom/reandroid/apk/ApkModule;->getTableBlock()Lcom/reandroid/arsc/chunk/TableBlock;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/TableBlock;->refresh()V

    return-void
.end method

.method public setTableBlock(Lcom/reandroid/arsc/chunk/TableBlock;)V
    .locals 3

    invoke-virtual {p0}, Lcom/reandroid/apk/ApkModule;->getZipEntryMap()Lcom/reandroid/archive/ZipEntryMap;

    move-result-object v0

    if-nez p1, :cond_0

    const/4 p1, 0x0

    iput-object p1, p0, Lcom/reandroid/apk/ApkModule;->mTableBlock:Lcom/reandroid/arsc/chunk/TableBlock;

    iput-object p1, p0, Lcom/reandroid/apk/ApkModule;->mTableOriginalSource:Lcom/reandroid/archive/InputSource;

    sget-object p1, Lcom/reandroid/arsc/chunk/TableBlock;->FILE_NAME:Ljava/lang/String;

    invoke-virtual {v0, p1}, Lcom/reandroid/archive/ZipEntryMap;->remove(Ljava/lang/String;)Lcom/reandroid/archive/InputSource;

    invoke-direct {p0}, Lcom/reandroid/apk/ApkModule;->unlinkLoadedManifest()V

    return-void

    :cond_0
    invoke-virtual {p1, p0}, Lcom/reandroid/arsc/chunk/TableBlock;->setApkFile(Lcom/reandroid/arsc/ApkFile;)V

    new-instance v1, Lcom/reandroid/archive/BlockInputSource;

    sget-object v2, Lcom/reandroid/arsc/chunk/TableBlock;->FILE_NAME:Ljava/lang/String;

    invoke-direct {v1, v2, p1}, Lcom/reandroid/archive/BlockInputSource;-><init>(Ljava/lang/String;Lcom/reandroid/arsc/base/Block;)V

    invoke-virtual {v0, v1}, Lcom/reandroid/archive/ZipEntryMap;->add(Lcom/reandroid/archive/InputSource;)V

    const/4 v0, 0x0

    invoke-virtual {v1, v0}, Lcom/reandroid/archive/BlockInputSource;->setMethod(I)V

    const/4 v0, 0x1

    invoke-virtual {v1, v0}, Lcom/reandroid/archive/BlockInputSource;->setSort(I)V

    invoke-virtual {p0}, Lcom/reandroid/apk/ApkModule;->getUncompressedFiles()Lcom/reandroid/apk/UncompressedFiles;

    move-result-object v0

    invoke-virtual {v0, v1}, Lcom/reandroid/apk/UncompressedFiles;->addPath(Lcom/reandroid/archive/InputSource;)V

    iput-object p1, p0, Lcom/reandroid/apk/ApkModule;->mTableBlock:Lcom/reandroid/arsc/chunk/TableBlock;

    invoke-direct {p0}, Lcom/reandroid/apk/ApkModule;->updateExternalFramework()V

    invoke-direct {p0}, Lcom/reandroid/apk/ApkModule;->ensureLoadedManifestLinked()V

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 0

    invoke-virtual {p0}, Lcom/reandroid/apk/ApkModule;->getModuleName()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public uncompressNonXmlResFiles()V
    .locals 2

    invoke-virtual {p0}, Lcom/reandroid/apk/ApkModule;->listResFiles()Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_0
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/apk/ResFile;

    invoke-virtual {v0}, Lcom/reandroid/apk/ResFile;->isBinaryXml()Z

    move-result v1

    if-nez v1, :cond_0

    invoke-virtual {v0}, Lcom/reandroid/apk/ResFile;->getInputSource()Lcom/reandroid/archive/InputSource;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/reandroid/archive/InputSource;->setMethod(I)V

    goto :goto_0

    :cond_1
    return-void
.end method

.method public updateUncompressedFiles()V
    .locals 2

    invoke-virtual {p0}, Lcom/reandroid/apk/ApkModule;->getUncompressedFiles()Lcom/reandroid/apk/UncompressedFiles;

    move-result-object v0

    invoke-virtual {p0}, Lcom/reandroid/apk/ApkModule;->getZipEntryMap()Lcom/reandroid/archive/ZipEntryMap;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/reandroid/apk/UncompressedFiles;->apply(Lcom/reandroid/archive/ZipEntryMap;)V

    invoke-direct {p0}, Lcom/reandroid/apk/ApkModule;->applyExtractNativeLibs()V

    return-void
.end method

.method public validateResourceNames()V
    .locals 2

    invoke-virtual {p0}, Lcom/reandroid/apk/ApkModule;->hasTableBlock()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "Validating resource names ..."

    invoke-virtual {p0, v0}, Lcom/reandroid/apk/ApkModule;->logMessage(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/reandroid/apk/ApkModule;->getTableBlock()Lcom/reandroid/arsc/chunk/TableBlock;

    move-result-object v0

    invoke-virtual {v0}, Lcom/reandroid/arsc/chunk/TableBlock;->listPackages()Ljava/lang/Iterable;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/reandroid/arsc/chunk/PackageBlock;

    invoke-virtual {p0, v1}, Lcom/reandroid/apk/ApkModule;->validateResourceNames(Lcom/reandroid/arsc/chunk/PackageBlock;)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public validateResourceNames(Lcom/reandroid/arsc/chunk/PackageBlock;)V
    .locals 2

    new-instance v0, Lcom/reandroid/identifiers/PackageIdentifier;

    invoke-direct {v0}, Lcom/reandroid/identifiers/PackageIdentifier;-><init>()V

    invoke-virtual {v0, p1}, Lcom/reandroid/identifiers/PackageIdentifier;->load(Lcom/reandroid/arsc/chunk/PackageBlock;)V

    invoke-virtual {v0}, Lcom/reandroid/identifiers/PackageIdentifier;->hasDuplicateResources()Z

    move-result v1

    if-nez v1, :cond_0

    return-void

    :cond_0
    const-string v1, "Renaming duplicate resources ... "

    invoke-virtual {p0, v1}, Lcom/reandroid/apk/ApkModule;->logMessage(Ljava/lang/String;)V

    invoke-virtual {v0}, Lcom/reandroid/identifiers/PackageIdentifier;->ensureUniqueResourceNames()Ljava/util/List;

    invoke-virtual {v0, p1}, Lcom/reandroid/identifiers/PackageIdentifier;->setResourceNamesToPackage(Lcom/reandroid/arsc/chunk/PackageBlock;)V

    return-void
.end method

.method public validateResourcesDir()V
    .locals 6

    invoke-virtual {p0}, Lcom/reandroid/apk/ApkModule;->listResFiles()Ljava/util/List;

    move-result-object v0

    new-instance v1, Ljava/util/HashSet;

    invoke-direct {v1}, Ljava/util/HashSet;-><init>()V

    invoke-virtual {p0}, Lcom/reandroid/apk/ApkModule;->getInputSources()[Lcom/reandroid/archive/InputSource;

    move-result-object v2

    array-length v3, v2

    const/4 v4, 0x0

    :goto_0
    if-ge v4, v3, :cond_0

    aget-object v5, v2, v4

    invoke-virtual {v5}, Lcom/reandroid/archive/InputSource;->getAlias()Ljava/lang/String;

    move-result-object v5

    invoke-interface {v1, v5}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_0
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_1
    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/reandroid/apk/ResFile;

    invoke-virtual {v2}, Lcom/reandroid/apk/ResFile;->getFilePath()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2}, Lcom/reandroid/apk/ResFile;->validateTypeDirectoryName()Ljava/lang/String;

    move-result-object v4

    if-eqz v4, :cond_1

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_1

    invoke-interface {v1, v4}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_1

    invoke-interface {v1, v3}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    invoke-interface {v1, v4}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    invoke-virtual {v2, v4}, Lcom/reandroid/apk/ResFile;->setFilePath(Ljava/lang/String;)V

    invoke-virtual {v2}, Lcom/reandroid/apk/ResFile;->getInputSource()Lcom/reandroid/archive/InputSource;

    move-result-object v2

    invoke-virtual {v2}, Lcom/reandroid/archive/InputSource;->getMethod()I

    move-result v2

    if-nez v2, :cond_2

    invoke-virtual {p0}, Lcom/reandroid/apk/ApkModule;->getUncompressedFiles()Lcom/reandroid/apk/UncompressedFiles;

    move-result-object v2

    invoke-virtual {v2, v3, v4}, Lcom/reandroid/apk/UncompressedFiles;->replacePath(Ljava/lang/String;Ljava/lang/String;)V

    :cond_2
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v5, "Dir validated: \'"

    invoke-direct {v2, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "\' -> \'"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "\'"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v2}, Lcom/reandroid/apk/ApkModule;->logVerbose(Ljava/lang/String;)V

    goto :goto_1

    :cond_3
    invoke-virtual {p0}, Lcom/reandroid/apk/ApkModule;->getTableBlock()Lcom/reandroid/arsc/chunk/TableBlock;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/TableBlock;->refresh()V

    return-void
.end method

.method public writeApk(Ljava/io/File;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Lcom/reandroid/apk/ApkModule;->writeApk(Ljava/io/File;Lcom/reandroid/archive/WriteProgress;)V

    return-void
.end method

.method public writeApk(Ljava/io/File;Lcom/reandroid/archive/WriteProgress;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p0, p1}, Lcom/reandroid/apk/ApkModule;->createApkFileWriter(Ljava/io/File;)Lcom/reandroid/archive/writer/ApkFileWriter;

    move-result-object p0

    invoke-virtual {p0, p2}, Lcom/reandroid/archive/writer/ApkFileWriter;->setWriteProgress(Lcom/reandroid/archive/WriteProgress;)V

    invoke-virtual {p0}, Lcom/reandroid/archive/writer/ApkFileWriter;->write()V

    return-void
.end method

.method public writeApk(Ljava/io/OutputStream;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p0, p1}, Lcom/reandroid/apk/ApkModule;->createApkStreamWriter(Ljava/io/OutputStream;)Lcom/reandroid/archive/writer/ApkStreamWriter;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/archive/writer/ApkStreamWriter;->write()V

    return-void
.end method

.method public writeApkBytes()[B
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p0}, Lcom/reandroid/apk/ApkModule;->createApkByteWriter()Lcom/reandroid/archive/writer/ApkByteWriter;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/archive/writer/ApkByteWriter;->write()V

    invoke-virtual {p0}, Lcom/reandroid/archive/writer/ApkByteWriter;->toByteArray()[B

    move-result-object p0

    return-object p0
.end method
