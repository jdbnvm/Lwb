.class public Lcom/reandroid/apk/FrameworkApk;
.super Lcom/reandroid/apk/ApkModule;


# instance fields
.field private mDestroyed:Z

.field private final mLock:Ljava/lang/Object;

.field private mOptimizing:Z

.field private packageName:Ljava/lang/String;

.field private versionCode:I

.field private versionName:Ljava/lang/String;


# direct methods
.method public constructor <init>(Lcom/reandroid/archive/ZipEntryMap;)V
    .locals 1

    const-string v0, "framework"

    invoke-direct {p0, v0, p1}, Lcom/reandroid/apk/FrameworkApk;-><init>(Ljava/lang/String;Lcom/reandroid/archive/ZipEntryMap;)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Lcom/reandroid/archive/ZipEntryMap;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/reandroid/apk/ApkModule;-><init>(Ljava/lang/String;Lcom/reandroid/archive/ZipEntryMap;)V

    new-instance p1, Ljava/lang/Object;

    invoke-direct {p1}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/reandroid/apk/FrameworkApk;->mLock:Ljava/lang/Object;

    const/4 p1, 0x0

    invoke-super {p0, p1}, Lcom/reandroid/apk/ApkModule;->setLoadDefaultFramework(Z)V

    return-void
.end method

.method private initValues()V
    .locals 3

    invoke-virtual {p0}, Lcom/reandroid/apk/FrameworkApk;->hasAndroidManifest()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-virtual {p0}, Lcom/reandroid/apk/FrameworkApk;->getAndroidManifest()Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;

    move-result-object v0

    invoke-virtual {v0}, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->getVersionCode()Ljava/lang/Integer;

    move-result-object v1

    if-eqz v1, :cond_0

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    iput v1, p0, Lcom/reandroid/apk/FrameworkApk;->versionCode:I

    :cond_0
    iget-object v1, p0, Lcom/reandroid/apk/FrameworkApk;->versionName:Ljava/lang/String;

    if-nez v1, :cond_1

    invoke-virtual {v0}, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->getVersionName()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/reandroid/apk/FrameworkApk;->versionName:Ljava/lang/String;

    :cond_1
    iget-object v1, p0, Lcom/reandroid/apk/FrameworkApk;->packageName:Ljava/lang/String;

    if-nez v1, :cond_2

    invoke-virtual {v0}, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->getPackageName()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/reandroid/apk/FrameworkApk;->packageName:Ljava/lang/String;

    :cond_2
    invoke-virtual {p0}, Lcom/reandroid/apk/FrameworkApk;->hasTableBlock()Z

    move-result v0

    if-eqz v0, :cond_4

    invoke-virtual {p0}, Lcom/reandroid/apk/FrameworkApk;->getTableBlock()Lcom/reandroid/arsc/model/FrameworkTable;

    move-result-object v0

    invoke-virtual {v0}, Lcom/reandroid/arsc/model/FrameworkTable;->isOptimized()Z

    move-result v1

    if-eqz v1, :cond_3

    iget v1, p0, Lcom/reandroid/apk/FrameworkApk;->versionCode:I

    if-nez v1, :cond_3

    invoke-virtual {v0}, Lcom/reandroid/arsc/model/FrameworkTable;->getVersionCode()I

    move-result v1

    if-eqz v1, :cond_3

    iput v1, p0, Lcom/reandroid/apk/FrameworkApk;->versionCode:I

    iget-object v2, p0, Lcom/reandroid/apk/FrameworkApk;->versionName:Ljava/lang/String;

    if-nez v2, :cond_3

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/reandroid/apk/FrameworkApk;->versionName:Ljava/lang/String;

    :cond_3
    iget-object v1, p0, Lcom/reandroid/apk/FrameworkApk;->packageName:Ljava/lang/String;

    if-nez v1, :cond_4

    invoke-virtual {v0}, Lcom/reandroid/arsc/model/FrameworkTable;->pickOne()Lcom/reandroid/arsc/chunk/PackageBlock;

    move-result-object v0

    if-eqz v0, :cond_4

    invoke-virtual {v0}, Lcom/reandroid/arsc/chunk/PackageBlock;->getName()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/reandroid/apk/FrameworkApk;->packageName:Ljava/lang/String;

    :cond_4
    return-void
.end method

.method public static isFramework(Lcom/reandroid/apk/ApkModule;)Z
    .locals 1

    invoke-virtual {p0}, Lcom/reandroid/apk/ApkModule;->hasAndroidManifest()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/apk/ApkModule;->getAndroidManifest()Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;

    move-result-object p0

    invoke-static {p0}, Lcom/reandroid/apk/FrameworkApk;->isFramework(Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;)Z

    move-result p0

    return p0
.end method

.method public static isFramework(Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;)Z
    .locals 2

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->getManifestElement()Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    move-result-object p0

    sget-object v0, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->NAME_coreApp:Ljava/lang/String;

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->searchAttributeByName(Ljava/lang/String;)Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;

    move-result-object p0

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getValueType()Lcom/reandroid/arsc/value/ValueType;

    move-result-object v0

    sget-object v1, Lcom/reandroid/arsc/value/ValueType;->BOOLEAN:Lcom/reandroid/arsc/value/ValueType;

    if-ne v0, v1, :cond_0

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getValueAsBoolean()Z

    move-result p0

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public static loadApkBuffer(Ljava/io/InputStream;)Lcom/reandroid/apk/FrameworkApk;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const-string v0, "framework"

    invoke-static {v0, p0}, Lcom/reandroid/apk/FrameworkApk;->loadApkBuffer(Ljava/lang/String;Ljava/io/InputStream;)Lcom/reandroid/apk/FrameworkApk;

    move-result-object p0

    return-object p0
.end method

.method public static loadApkBuffer(Ljava/lang/String;Ljava/io/InputStream;)Lcom/reandroid/apk/FrameworkApk;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    new-instance v0, Lcom/reandroid/archive/ArchiveBytes;

    invoke-direct {v0, p1}, Lcom/reandroid/archive/ArchiveBytes;-><init>(Ljava/io/InputStream;)V

    invoke-virtual {v0}, Lcom/reandroid/archive/ArchiveBytes;->createZipEntryMap()Lcom/reandroid/archive/ZipEntryMap;

    move-result-object p1

    new-instance v0, Lcom/reandroid/apk/FrameworkApk;

    invoke-direct {v0, p0, p1}, Lcom/reandroid/apk/FrameworkApk;-><init>(Ljava/lang/String;Lcom/reandroid/archive/ZipEntryMap;)V

    invoke-direct {v0}, Lcom/reandroid/apk/FrameworkApk;->initValues()V

    return-object v0
.end method

.method public static loadApkFile(Ljava/io/File;)Lcom/reandroid/apk/FrameworkApk;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x1

    invoke-static {p0, v0}, Lcom/reandroid/apk/FrameworkApk;->loadApkFile(Ljava/io/File;Z)Lcom/reandroid/apk/FrameworkApk;

    move-result-object p0

    return-object p0
.end method

.method public static loadApkFile(Ljava/io/File;Ljava/lang/String;)Lcom/reandroid/apk/FrameworkApk;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    new-instance v0, Lcom/reandroid/archive/ArchiveFile;

    invoke-direct {v0, p0}, Lcom/reandroid/archive/ArchiveFile;-><init>(Ljava/io/File;)V

    invoke-virtual {v0}, Lcom/reandroid/archive/ArchiveFile;->createZipEntryMap()Lcom/reandroid/archive/ZipEntryMap;

    move-result-object p0

    new-instance v1, Lcom/reandroid/apk/FrameworkApk;

    invoke-direct {v1, p1, p0}, Lcom/reandroid/apk/FrameworkApk;-><init>(Ljava/lang/String;Lcom/reandroid/archive/ZipEntryMap;)V

    invoke-virtual {v1, v0}, Lcom/reandroid/apk/FrameworkApk;->setCloseable(Ljava/io/Closeable;)V

    return-object v1
.end method

.method private static loadApkFile(Ljava/io/File;Z)Lcom/reandroid/apk/FrameworkApk;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    new-instance v0, Lcom/reandroid/archive/ArchiveFile;

    invoke-direct {v0, p0}, Lcom/reandroid/archive/ArchiveFile;-><init>(Ljava/io/File;)V

    sget-object v1, Lcom/reandroid/arsc/chunk/TableBlock;->FILE_NAME:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/reandroid/archive/ArchiveFile;->getEntrySource(Ljava/lang/String;)Lcom/reandroid/archive/InputSource;

    move-result-object v1

    if-eqz v1, :cond_1

    new-instance p0, Lcom/reandroid/archive/ZipEntryMap;

    invoke-direct {p0}, Lcom/reandroid/archive/ZipEntryMap;-><init>()V

    invoke-virtual {p0, v1}, Lcom/reandroid/archive/ZipEntryMap;->add(Lcom/reandroid/archive/InputSource;)V

    if-eqz p1, :cond_0

    sget-object p1, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->FILE_NAME:Ljava/lang/String;

    invoke-virtual {v0, p1}, Lcom/reandroid/archive/ArchiveFile;->getEntrySource(Ljava/lang/String;)Lcom/reandroid/archive/InputSource;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/archive/ZipEntryMap;->add(Lcom/reandroid/archive/InputSource;)V

    :cond_0
    new-instance p1, Lcom/reandroid/apk/FrameworkApk;

    invoke-direct {p1, p0}, Lcom/reandroid/apk/FrameworkApk;-><init>(Lcom/reandroid/archive/ZipEntryMap;)V

    invoke-virtual {p1, v0}, Lcom/reandroid/apk/FrameworkApk;->setCloseable(Ljava/io/Closeable;)V

    return-object p1

    :cond_1
    new-instance p1, Ljava/io/IOException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Missing "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v1, Lcom/reandroid/arsc/chunk/TableBlock;->FILE_NAME:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", on "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public static loadTableBlock(Ljava/io/File;)Lcom/reandroid/apk/FrameworkApk;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    invoke-static {p0, v0}, Lcom/reandroid/apk/FrameworkApk;->loadApkFile(Ljava/io/File;Z)Lcom/reandroid/apk/FrameworkApk;

    move-result-object p0

    return-object p0
.end method

.method public static optimize(Ljava/io/File;Ljava/io/File;Lcom/reandroid/apk/APKLogger;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-static {p0}, Lcom/reandroid/apk/FrameworkApk;->loadApkFile(Ljava/io/File;)Lcom/reandroid/apk/FrameworkApk;

    move-result-object p0

    invoke-virtual {p0, p2}, Lcom/reandroid/apk/FrameworkApk;->setAPKLogger(Lcom/reandroid/apk/APKLogger;)V

    invoke-virtual {p0}, Lcom/reandroid/apk/FrameworkApk;->optimize()V

    invoke-virtual {p0, p1}, Lcom/reandroid/apk/FrameworkApk;->writeApk(Ljava/io/File;)V

    return-void
.end method


# virtual methods
.method public destroy()V
    .locals 2

    iget-object v0, p0, Lcom/reandroid/apk/FrameworkApk;->mLock:Ljava/lang/Object;

    monitor-enter v0

    const/4 v1, -0x1

    :try_start_0
    iput v1, p0, Lcom/reandroid/apk/FrameworkApk;->versionCode:I

    const-string v1, "-1"

    iput-object v1, p0, Lcom/reandroid/apk/FrameworkApk;->versionName:Ljava/lang/String;

    const-string v1, "destroyed"

    iput-object v1, p0, Lcom/reandroid/apk/FrameworkApk;->packageName:Ljava/lang/String;

    invoke-super {p0}, Lcom/reandroid/apk/ApkModule;->destroy()V

    const/4 v1, 0x1

    iput-boolean v1, p0, Lcom/reandroid/apk/FrameworkApk;->mDestroyed:Z

    monitor-exit v0

    return-void

    :goto_0
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0

    :catchall_0
    move-exception p0

    goto :goto_0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 2

    if-ne p1, p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    if-eq v0, v1, :cond_1

    const/4 p0, 0x0

    return p0

    :cond_1
    check-cast p1, Lcom/reandroid/apk/FrameworkApk;

    invoke-virtual {p0}, Lcom/reandroid/apk/FrameworkApk;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1}, Lcom/reandroid/apk/FrameworkApk;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public bridge synthetic getLoadedTableBlock()Lcom/reandroid/arsc/chunk/TableBlock;
    .locals 0

    invoke-virtual {p0}, Lcom/reandroid/apk/FrameworkApk;->getLoadedTableBlock()Lcom/reandroid/arsc/model/FrameworkTable;

    move-result-object p0

    return-object p0
.end method

.method public getLoadedTableBlock()Lcom/reandroid/arsc/model/FrameworkTable;
    .locals 0

    invoke-super {p0}, Lcom/reandroid/apk/ApkModule;->getLoadedTableBlock()Lcom/reandroid/arsc/chunk/TableBlock;

    move-result-object p0

    check-cast p0, Lcom/reandroid/arsc/model/FrameworkTable;

    return-object p0
.end method

.method public getName()Ljava/lang/String;
    .locals 2

    invoke-virtual {p0}, Lcom/reandroid/apk/FrameworkApk;->isDestroyed()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string p0, "destroyed"

    return-object p0

    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/apk/FrameworkApk;->getPackageName()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_1

    const-string p0, ""

    return-object p0

    :cond_1
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "-"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Lcom/reandroid/apk/FrameworkApk;->getVersionCode()I

    move-result p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getPackageName()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/reandroid/apk/FrameworkApk;->packageName:Ljava/lang/String;

    if-nez v0, :cond_0

    invoke-direct {p0}, Lcom/reandroid/apk/FrameworkApk;->initValues()V

    :cond_0
    iget-object p0, p0, Lcom/reandroid/apk/FrameworkApk;->packageName:Ljava/lang/String;

    return-object p0
.end method

.method public bridge synthetic getTableBlock()Lcom/reandroid/arsc/chunk/TableBlock;
    .locals 0

    invoke-virtual {p0}, Lcom/reandroid/apk/FrameworkApk;->getTableBlock()Lcom/reandroid/arsc/model/FrameworkTable;

    move-result-object p0

    return-object p0
.end method

.method public getTableBlock()Lcom/reandroid/arsc/model/FrameworkTable;
    .locals 0

    invoke-super {p0}, Lcom/reandroid/apk/ApkModule;->getTableBlock()Lcom/reandroid/arsc/chunk/TableBlock;

    move-result-object p0

    check-cast p0, Lcom/reandroid/arsc/model/FrameworkTable;

    return-object p0
.end method

.method public getVersionCode()I
    .locals 1

    iget v0, p0, Lcom/reandroid/apk/FrameworkApk;->versionCode:I

    if-nez v0, :cond_0

    invoke-direct {p0}, Lcom/reandroid/apk/FrameworkApk;->initValues()V

    :cond_0
    iget p0, p0, Lcom/reandroid/apk/FrameworkApk;->versionCode:I

    return p0
.end method

.method public getVersionName()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/reandroid/apk/FrameworkApk;->versionName:Ljava/lang/String;

    if-nez v0, :cond_0

    invoke-direct {p0}, Lcom/reandroid/apk/FrameworkApk;->initValues()V

    :cond_0
    iget-object p0, p0, Lcom/reandroid/apk/FrameworkApk;->versionName:Ljava/lang/String;

    return-object p0
.end method

.method public hashCode()I
    .locals 1

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {p0}, Lcom/reandroid/apk/FrameworkApk;->getName()Ljava/lang/String;

    move-result-object p0

    filled-new-array {v0, p0}, [Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result p0

    return p0
.end method

.method public isDestroyed()Z
    .locals 3

    iget-object v0, p0, Lcom/reandroid/apk/FrameworkApk;->mLock:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    iget-boolean v1, p0, Lcom/reandroid/apk/FrameworkApk;->mDestroyed:Z

    const/4 v2, 0x0

    if-nez v1, :cond_0

    monitor-exit v0

    return v2

    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/apk/FrameworkApk;->hasTableBlock()Z

    move-result v1

    if-eqz v1, :cond_1

    iput v2, p0, Lcom/reandroid/apk/FrameworkApk;->versionCode:I

    const/4 v1, 0x0

    iput-object v1, p0, Lcom/reandroid/apk/FrameworkApk;->versionName:Ljava/lang/String;

    iput-object v1, p0, Lcom/reandroid/apk/FrameworkApk;->packageName:Ljava/lang/String;

    iput-boolean v2, p0, Lcom/reandroid/apk/FrameworkApk;->mDestroyed:Z

    monitor-exit v0

    return v2

    :cond_1
    const/4 p0, 0x1

    monitor-exit v0

    return p0

    :goto_0
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0

    :catchall_0
    move-exception p0

    goto :goto_0
.end method

.method bridge synthetic loadTableBlock()Lcom/reandroid/arsc/chunk/TableBlock;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p0}, Lcom/reandroid/apk/FrameworkApk;->loadTableBlock()Lcom/reandroid/arsc/model/FrameworkTable;

    move-result-object p0

    return-object p0
.end method

.method loadTableBlock()Lcom/reandroid/arsc/model/FrameworkTable;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p0}, Lcom/reandroid/apk/FrameworkApk;->getZipEntryMap()Lcom/reandroid/archive/ZipEntryMap;

    move-result-object v0

    sget-object v1, Lcom/reandroid/arsc/chunk/TableBlock;->FILE_NAME:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/reandroid/archive/ZipEntryMap;->getInputSource(Ljava/lang/String;)Lcom/reandroid/archive/InputSource;

    move-result-object v1

    if-eqz v1, :cond_0

    invoke-virtual {v1}, Lcom/reandroid/archive/InputSource;->openStream()Ljava/io/InputStream;

    move-result-object v2

    invoke-static {v2}, Lcom/reandroid/arsc/model/FrameworkTable;->load(Ljava/io/InputStream;)Lcom/reandroid/arsc/model/FrameworkTable;

    move-result-object v2

    invoke-virtual {v2, p0}, Lcom/reandroid/arsc/model/FrameworkTable;->setApkFile(Lcom/reandroid/arsc/ApkFile;)V

    new-instance p0, Lcom/reandroid/archive/BlockInputSource;

    invoke-virtual {v1}, Lcom/reandroid/archive/InputSource;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-direct {p0, v3, v2}, Lcom/reandroid/archive/BlockInputSource;-><init>(Ljava/lang/String;Lcom/reandroid/arsc/base/Block;)V

    invoke-virtual {v1}, Lcom/reandroid/archive/InputSource;->getMethod()I

    move-result v3

    invoke-virtual {p0, v3}, Lcom/reandroid/archive/BlockInputSource;->setMethod(I)V

    invoke-virtual {v1}, Lcom/reandroid/archive/InputSource;->getSort()I

    move-result v1

    invoke-virtual {p0, v1}, Lcom/reandroid/archive/BlockInputSource;->setSort(I)V

    invoke-virtual {v0, p0}, Lcom/reandroid/archive/ZipEntryMap;->add(Lcom/reandroid/archive/InputSource;)V

    return-object v2

    :cond_0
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

.method public optimize()V
    .locals 3

    iget-object v0, p0, Lcom/reandroid/apk/FrameworkApk;->mLock:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    iget-boolean v1, p0, Lcom/reandroid/apk/FrameworkApk;->mOptimizing:Z

    if-eqz v1, :cond_0

    monitor-exit v0

    return-void

    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/apk/FrameworkApk;->hasTableBlock()Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_1

    iput-boolean v2, p0, Lcom/reandroid/apk/FrameworkApk;->mOptimizing:Z

    monitor-exit v0

    return-void

    :cond_1
    invoke-virtual {p0}, Lcom/reandroid/apk/FrameworkApk;->getTableBlock()Lcom/reandroid/arsc/model/FrameworkTable;

    move-result-object v1

    invoke-virtual {v1}, Lcom/reandroid/arsc/model/FrameworkTable;->isOptimized()Z

    move-result v1

    if-eqz v1, :cond_2

    iput-boolean v2, p0, Lcom/reandroid/apk/FrameworkApk;->mOptimizing:Z

    invoke-direct {p0}, Lcom/reandroid/apk/FrameworkApk;->initValues()V

    monitor-exit v0

    return-void

    :cond_2
    new-instance v1, Lcom/reandroid/apk/FrameworkOptimizer;

    invoke-direct {v1, p0}, Lcom/reandroid/apk/FrameworkOptimizer;-><init>(Lcom/reandroid/apk/ApkModule;)V

    invoke-virtual {v1}, Lcom/reandroid/apk/FrameworkOptimizer;->optimize()V

    iput-boolean v2, p0, Lcom/reandroid/apk/FrameworkApk;->mOptimizing:Z

    invoke-direct {p0}, Lcom/reandroid/apk/FrameworkApk;->initValues()V

    monitor-exit v0

    return-void

    :goto_0
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0

    :catchall_0
    move-exception p0

    goto :goto_0
.end method

.method public setManifest(Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;)V
    .locals 1

    iget-object v0, p0, Lcom/reandroid/apk/FrameworkApk;->mLock:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    invoke-super {p0, p1}, Lcom/reandroid/apk/ApkModule;->setManifest(Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;)V

    const/4 p1, 0x0

    iput p1, p0, Lcom/reandroid/apk/FrameworkApk;->versionCode:I

    const/4 p1, 0x0

    iput-object p1, p0, Lcom/reandroid/apk/FrameworkApk;->versionName:Ljava/lang/String;

    iput-object p1, p0, Lcom/reandroid/apk/FrameworkApk;->packageName:Ljava/lang/String;

    monitor-exit v0

    return-void

    :goto_0
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0

    :catchall_0
    move-exception p0

    goto :goto_0
.end method

.method public setPackageName(Ljava/lang/String;)V
    .locals 0

    invoke-super {p0, p1}, Lcom/reandroid/apk/ApkModule;->setPackageName(Ljava/lang/String;)V

    const/4 p1, 0x0

    iput-object p1, p0, Lcom/reandroid/apk/FrameworkApk;->packageName:Ljava/lang/String;

    return-void
.end method

.method public setTableBlock(Lcom/reandroid/arsc/chunk/TableBlock;)V
    .locals 1

    iget-object v0, p0, Lcom/reandroid/apk/FrameworkApk;->mLock:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    invoke-super {p0, p1}, Lcom/reandroid/apk/ApkModule;->setTableBlock(Lcom/reandroid/arsc/chunk/TableBlock;)V

    const/4 p1, 0x0

    iput p1, p0, Lcom/reandroid/apk/FrameworkApk;->versionCode:I

    const/4 p1, 0x0

    iput-object p1, p0, Lcom/reandroid/apk/FrameworkApk;->versionName:Ljava/lang/String;

    iput-object p1, p0, Lcom/reandroid/apk/FrameworkApk;->packageName:Ljava/lang/String;

    monitor-exit v0

    return-void

    :goto_0
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0

    :catchall_0
    move-exception p0

    goto :goto_0
.end method

.method public toString()Ljava/lang/String;
    .locals 0

    invoke-virtual {p0}, Lcom/reandroid/apk/FrameworkApk;->getName()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
