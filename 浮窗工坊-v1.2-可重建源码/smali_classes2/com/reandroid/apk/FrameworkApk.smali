.class public Lcom/reandroid/apk/FrameworkApk;
.super Lcom/reandroid/apk/ApkModule;
.source "FrameworkApk.java"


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

    .line 48
    const-string v0, "framework"

    invoke-direct {p0, v0, p1}, Lcom/reandroid/apk/FrameworkApk;-><init>(Ljava/lang/String;Lcom/reandroid/archive/ZipEntryMap;)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Lcom/reandroid/archive/ZipEntryMap;)V
    .locals 0

    .line 44
    invoke-direct {p0, p1, p2}, Lcom/reandroid/apk/ApkModule;-><init>(Ljava/lang/String;Lcom/reandroid/archive/ZipEntryMap;)V

    .line 37
    new-instance p1, Ljava/lang/Object;

    invoke-direct {p1}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/reandroid/apk/FrameworkApk;->mLock:Ljava/lang/Object;

    const/4 p1, 0x0

    .line 45
    invoke-super {p0, p1}, Lcom/reandroid/apk/ApkModule;->setLoadDefaultFramework(Z)V

    return-void
.end method

.method private initValues()V
    .locals 3

    .line 102
    invoke-virtual {p0}, Lcom/reandroid/apk/FrameworkApk;->hasAndroidManifest()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 103
    invoke-virtual {p0}, Lcom/reandroid/apk/FrameworkApk;->getAndroidManifest()Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;

    move-result-object v0

    .line 104
    invoke-virtual {v0}, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->getVersionCode()Ljava/lang/Integer;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 106
    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    iput v1, p0, Lcom/reandroid/apk/FrameworkApk;->versionCode:I

    .line 108
    :cond_0
    iget-object v1, p0, Lcom/reandroid/apk/FrameworkApk;->versionName:Ljava/lang/String;

    if-nez v1, :cond_1

    .line 109
    invoke-virtual {v0}, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->getVersionName()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/reandroid/apk/FrameworkApk;->versionName:Ljava/lang/String;

    .line 111
    :cond_1
    iget-object v1, p0, Lcom/reandroid/apk/FrameworkApk;->packageName:Ljava/lang/String;

    if-nez v1, :cond_2

    .line 112
    invoke-virtual {v0}, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->getPackageName()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/reandroid/apk/FrameworkApk;->packageName:Ljava/lang/String;

    .line 115
    :cond_2
    invoke-virtual {p0}, Lcom/reandroid/apk/FrameworkApk;->hasTableBlock()Z

    move-result v0

    if-eqz v0, :cond_4

    .line 116
    invoke-virtual {p0}, Lcom/reandroid/apk/FrameworkApk;->getTableBlock()Lcom/reandroid/arsc/model/FrameworkTable;

    move-result-object v0

    .line 117
    invoke-virtual {v0}, Lcom/reandroid/arsc/model/FrameworkTable;->isOptimized()Z

    move-result v1

    if-eqz v1, :cond_3

    iget v1, p0, Lcom/reandroid/apk/FrameworkApk;->versionCode:I

    if-nez v1, :cond_3

    .line 118
    invoke-virtual {v0}, Lcom/reandroid/arsc/model/FrameworkTable;->getVersionCode()I

    move-result v1

    if-eqz v1, :cond_3

    .line 120
    iput v1, p0, Lcom/reandroid/apk/FrameworkApk;->versionCode:I

    .line 121
    iget-object v2, p0, Lcom/reandroid/apk/FrameworkApk;->versionName:Ljava/lang/String;

    if-nez v2, :cond_3

    .line 122
    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/reandroid/apk/FrameworkApk;->versionName:Ljava/lang/String;

    .line 126
    :cond_3
    iget-object v1, p0, Lcom/reandroid/apk/FrameworkApk;->packageName:Ljava/lang/String;

    if-nez v1, :cond_4

    .line 127
    invoke-virtual {v0}, Lcom/reandroid/arsc/model/FrameworkTable;->pickOne()Lcom/reandroid/arsc/chunk/PackageBlock;

    move-result-object v0

    if-eqz v0, :cond_4

    .line 129
    invoke-virtual {v0}, Lcom/reandroid/arsc/chunk/PackageBlock;->getName()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/reandroid/apk/FrameworkApk;->packageName:Ljava/lang/String;

    :cond_4
    return-void
.end method

.method public static isFramework(Lcom/reandroid/apk/ApkModule;)Z
    .locals 1

    .line 256
    invoke-virtual {p0}, Lcom/reandroid/apk/ApkModule;->hasAndroidManifest()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 p0, 0x0

    return p0

    .line 259
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/apk/ApkModule;->getAndroidManifest()Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;

    move-result-object p0

    invoke-static {p0}, Lcom/reandroid/apk/FrameworkApk;->isFramework(Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;)Z

    move-result p0

    return p0
.end method

.method public static isFramework(Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;)Z
    .locals 2

    .line 262
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->getManifestElement()Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    move-result-object p0

    .line 263
    sget-object v0, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->NAME_coreApp:Ljava/lang/String;

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->searchAttributeByName(Ljava/lang/String;)Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 264
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getValueType()Lcom/reandroid/arsc/value/ValueType;

    move-result-object v0

    sget-object v1, Lcom/reandroid/arsc/value/ValueType;->BOOLEAN:Lcom/reandroid/arsc/value/ValueType;

    if-ne v0, v1, :cond_0

    .line 267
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

    .line 270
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

    .line 273
    new-instance v0, Lcom/reandroid/archive/ArchiveBytes;

    invoke-direct {v0, p1}, Lcom/reandroid/archive/ArchiveBytes;-><init>(Ljava/io/InputStream;)V

    .line 274
    invoke-virtual {v0}, Lcom/reandroid/archive/ArchiveBytes;->createZipEntryMap()Lcom/reandroid/archive/ZipEntryMap;

    move-result-object p1

    .line 275
    new-instance v0, Lcom/reandroid/apk/FrameworkApk;

    invoke-direct {v0, p0, p1}, Lcom/reandroid/apk/FrameworkApk;-><init>(Ljava/lang/String;Lcom/reandroid/archive/ZipEntryMap;)V

    .line 276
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

    .line 228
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

    .line 249
    new-instance v0, Lcom/reandroid/archive/ArchiveFile;

    invoke-direct {v0, p0}, Lcom/reandroid/archive/ArchiveFile;-><init>(Ljava/io/File;)V

    .line 250
    invoke-virtual {v0}, Lcom/reandroid/archive/ArchiveFile;->createZipEntryMap()Lcom/reandroid/archive/ZipEntryMap;

    move-result-object p0

    .line 251
    new-instance v1, Lcom/reandroid/apk/FrameworkApk;

    invoke-direct {v1, p1, p0}, Lcom/reandroid/apk/FrameworkApk;-><init>(Ljava/lang/String;Lcom/reandroid/archive/ZipEntryMap;)V

    .line 252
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

    .line 234
    new-instance v0, Lcom/reandroid/archive/ArchiveFile;

    invoke-direct {v0, p0}, Lcom/reandroid/archive/ArchiveFile;-><init>(Ljava/io/File;)V

    .line 235
    sget-object v1, Lcom/reandroid/arsc/chunk/TableBlock;->FILE_NAME:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/reandroid/archive/ArchiveFile;->getEntrySource(Ljava/lang/String;)Lcom/reandroid/archive/InputSource;

    move-result-object v1

    if-eqz v1, :cond_1

    .line 239
    new-instance p0, Lcom/reandroid/archive/ZipEntryMap;

    invoke-direct {p0}, Lcom/reandroid/archive/ZipEntryMap;-><init>()V

    .line 240
    invoke-virtual {p0, v1}, Lcom/reandroid/archive/ZipEntryMap;->add(Lcom/reandroid/archive/InputSource;)V

    if-eqz p1, :cond_0

    .line 242
    sget-object p1, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->FILE_NAME:Ljava/lang/String;

    invoke-virtual {v0, p1}, Lcom/reandroid/archive/ArchiveFile;->getEntrySource(Ljava/lang/String;)Lcom/reandroid/archive/InputSource;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/archive/ZipEntryMap;->add(Lcom/reandroid/archive/InputSource;)V

    .line 244
    :cond_0
    new-instance p1, Lcom/reandroid/apk/FrameworkApk;

    invoke-direct {p1, p0}, Lcom/reandroid/apk/FrameworkApk;-><init>(Lcom/reandroid/archive/ZipEntryMap;)V

    .line 245
    invoke-virtual {p1, v0}, Lcom/reandroid/apk/FrameworkApk;->setCloseable(Ljava/io/Closeable;)V

    return-object p1

    .line 237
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

    .line 231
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

    .line 280
    invoke-static {p0}, Lcom/reandroid/apk/FrameworkApk;->loadApkFile(Ljava/io/File;)Lcom/reandroid/apk/FrameworkApk;

    move-result-object p0

    .line 281
    invoke-virtual {p0, p2}, Lcom/reandroid/apk/FrameworkApk;->setAPKLogger(Lcom/reandroid/apk/APKLogger;)V

    .line 282
    invoke-virtual {p0}, Lcom/reandroid/apk/FrameworkApk;->optimize()V

    .line 283
    invoke-virtual {p0, p1}, Lcom/reandroid/apk/FrameworkApk;->writeApk(Ljava/io/File;)V

    return-void
.end method


# virtual methods
.method public destroy()V
    .locals 2

    .line 53
    iget-object v0, p0, Lcom/reandroid/apk/FrameworkApk;->mLock:Ljava/lang/Object;

    monitor-enter v0

    const/4 v1, -0x1

    .line 54
    :try_start_0
    iput v1, p0, Lcom/reandroid/apk/FrameworkApk;->versionCode:I

    .line 55
    const-string v1, "-1"

    iput-object v1, p0, Lcom/reandroid/apk/FrameworkApk;->versionName:Ljava/lang/String;

    .line 56
    const-string v1, "destroyed"

    iput-object v1, p0, Lcom/reandroid/apk/FrameworkApk;->packageName:Ljava/lang/String;

    .line 57
    invoke-super {p0}, Lcom/reandroid/apk/ApkModule;->destroy()V

    const/4 v1, 0x1

    .line 58
    iput-boolean v1, p0, Lcom/reandroid/apk/FrameworkApk;->mDestroyed:Z

    .line 59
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

    .line 217
    :cond_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    if-eq v0, v1, :cond_1

    const/4 p0, 0x0

    return p0

    .line 220
    :cond_1
    check-cast p1, Lcom/reandroid/apk/FrameworkApk;

    .line 221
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

    .line 36
    invoke-virtual {p0}, Lcom/reandroid/apk/FrameworkApk;->getLoadedTableBlock()Lcom/reandroid/arsc/model/FrameworkTable;

    move-result-object p0

    return-object p0
.end method

.method public getLoadedTableBlock()Lcom/reandroid/arsc/model/FrameworkTable;
    .locals 0

    .line 158
    invoke-super {p0}, Lcom/reandroid/apk/ApkModule;->getLoadedTableBlock()Lcom/reandroid/arsc/chunk/TableBlock;

    move-result-object p0

    check-cast p0, Lcom/reandroid/arsc/model/FrameworkTable;

    return-object p0
.end method

.method public getName()Ljava/lang/String;
    .locals 2

    .line 199
    invoke-virtual {p0}, Lcom/reandroid/apk/FrameworkApk;->isDestroyed()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 200
    const-string p0, "destroyed"

    return-object p0

    .line 202
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/apk/FrameworkApk;->getPackageName()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_1

    .line 204
    const-string p0, ""

    return-object p0

    .line 206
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

    .line 91
    iget-object v0, p0, Lcom/reandroid/apk/FrameworkApk;->packageName:Ljava/lang/String;

    if-nez v0, :cond_0

    .line 92
    invoke-direct {p0}, Lcom/reandroid/apk/FrameworkApk;->initValues()V

    .line 94
    :cond_0
    iget-object p0, p0, Lcom/reandroid/apk/FrameworkApk;->packageName:Ljava/lang/String;

    return-object p0
.end method

.method public bridge synthetic getTableBlock()Lcom/reandroid/arsc/chunk/TableBlock;
    .locals 0

    .line 36
    invoke-virtual {p0}, Lcom/reandroid/apk/FrameworkApk;->getTableBlock()Lcom/reandroid/arsc/model/FrameworkTable;

    move-result-object p0

    return-object p0
.end method

.method public getTableBlock()Lcom/reandroid/arsc/model/FrameworkTable;
    .locals 0

    .line 154
    invoke-super {p0}, Lcom/reandroid/apk/ApkModule;->getTableBlock()Lcom/reandroid/arsc/chunk/TableBlock;

    move-result-object p0

    check-cast p0, Lcom/reandroid/arsc/model/FrameworkTable;

    return-object p0
.end method

.method public getVersionCode()I
    .locals 1

    .line 78
    iget v0, p0, Lcom/reandroid/apk/FrameworkApk;->versionCode:I

    if-nez v0, :cond_0

    .line 79
    invoke-direct {p0}, Lcom/reandroid/apk/FrameworkApk;->initValues()V

    .line 81
    :cond_0
    iget p0, p0, Lcom/reandroid/apk/FrameworkApk;->versionCode:I

    return p0
.end method

.method public getVersionName()Ljava/lang/String;
    .locals 1

    .line 84
    iget-object v0, p0, Lcom/reandroid/apk/FrameworkApk;->versionName:Ljava/lang/String;

    if-nez v0, :cond_0

    .line 85
    invoke-direct {p0}, Lcom/reandroid/apk/FrameworkApk;->initValues()V

    .line 87
    :cond_0
    iget-object p0, p0, Lcom/reandroid/apk/FrameworkApk;->versionName:Ljava/lang/String;

    return-object p0
.end method

.method public hashCode()I
    .locals 1

    .line 210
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

    .line 62
    iget-object v0, p0, Lcom/reandroid/apk/FrameworkApk;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 63
    :try_start_0
    iget-boolean v1, p0, Lcom/reandroid/apk/FrameworkApk;->mDestroyed:Z

    const/4 v2, 0x0

    if-nez v1, :cond_0

    .line 64
    monitor-exit v0

    return v2

    .line 66
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/apk/FrameworkApk;->hasTableBlock()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 67
    iput v2, p0, Lcom/reandroid/apk/FrameworkApk;->versionCode:I

    const/4 v1, 0x0

    .line 68
    iput-object v1, p0, Lcom/reandroid/apk/FrameworkApk;->versionName:Ljava/lang/String;

    .line 69
    iput-object v1, p0, Lcom/reandroid/apk/FrameworkApk;->packageName:Ljava/lang/String;

    .line 70
    iput-boolean v2, p0, Lcom/reandroid/apk/FrameworkApk;->mDestroyed:Z

    .line 71
    monitor-exit v0

    return v2

    :cond_1
    const/4 p0, 0x1

    .line 73
    monitor-exit v0

    return p0

    .line 74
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

    .line 36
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

    .line 162
    invoke-virtual {p0}, Lcom/reandroid/apk/FrameworkApk;->getZipEntryMap()Lcom/reandroid/archive/ZipEntryMap;

    move-result-object v0

    .line 163
    sget-object v1, Lcom/reandroid/arsc/chunk/TableBlock;->FILE_NAME:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/reandroid/archive/ZipEntryMap;->getInputSource(Ljava/lang/String;)Lcom/reandroid/archive/InputSource;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 167
    invoke-virtual {v1}, Lcom/reandroid/archive/InputSource;->openStream()Ljava/io/InputStream;

    move-result-object v2

    .line 168
    invoke-static {v2}, Lcom/reandroid/arsc/model/FrameworkTable;->load(Ljava/io/InputStream;)Lcom/reandroid/arsc/model/FrameworkTable;

    move-result-object v2

    .line 169
    invoke-virtual {v2, p0}, Lcom/reandroid/arsc/model/FrameworkTable;->setApkFile(Lcom/reandroid/arsc/ApkFile;)V

    .line 171
    new-instance p0, Lcom/reandroid/archive/BlockInputSource;

    invoke-virtual {v1}, Lcom/reandroid/archive/InputSource;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-direct {p0, v3, v2}, Lcom/reandroid/archive/BlockInputSource;-><init>(Ljava/lang/String;Lcom/reandroid/arsc/base/Block;)V

    .line 172
    invoke-virtual {v1}, Lcom/reandroid/archive/InputSource;->getMethod()I

    move-result v3

    invoke-virtual {p0, v3}, Lcom/reandroid/archive/BlockInputSource;->setMethod(I)V

    .line 173
    invoke-virtual {v1}, Lcom/reandroid/archive/InputSource;->getSort()I

    move-result v1

    invoke-virtual {p0, v1}, Lcom/reandroid/archive/BlockInputSource;->setSort(I)V

    .line 174
    invoke-virtual {v0, p0}, Lcom/reandroid/archive/ZipEntryMap;->add(Lcom/reandroid/archive/InputSource;)V

    return-object v2

    .line 165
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

    .line 178
    iget-object v0, p0, Lcom/reandroid/apk/FrameworkApk;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 179
    :try_start_0
    iget-boolean v1, p0, Lcom/reandroid/apk/FrameworkApk;->mOptimizing:Z

    if-eqz v1, :cond_0

    .line 180
    monitor-exit v0

    return-void

    .line 182
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/apk/FrameworkApk;->hasTableBlock()Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_1

    .line 183
    iput-boolean v2, p0, Lcom/reandroid/apk/FrameworkApk;->mOptimizing:Z

    .line 184
    monitor-exit v0

    return-void

    .line 186
    :cond_1
    invoke-virtual {p0}, Lcom/reandroid/apk/FrameworkApk;->getTableBlock()Lcom/reandroid/arsc/model/FrameworkTable;

    move-result-object v1

    .line 187
    invoke-virtual {v1}, Lcom/reandroid/arsc/model/FrameworkTable;->isOptimized()Z

    move-result v1

    if-eqz v1, :cond_2

    .line 188
    iput-boolean v2, p0, Lcom/reandroid/apk/FrameworkApk;->mOptimizing:Z

    .line 189
    invoke-direct {p0}, Lcom/reandroid/apk/FrameworkApk;->initValues()V

    .line 190
    monitor-exit v0

    return-void

    .line 192
    :cond_2
    new-instance v1, Lcom/reandroid/apk/FrameworkOptimizer;

    invoke-direct {v1, p0}, Lcom/reandroid/apk/FrameworkOptimizer;-><init>(Lcom/reandroid/apk/ApkModule;)V

    .line 193
    invoke-virtual {v1}, Lcom/reandroid/apk/FrameworkOptimizer;->optimize()V

    .line 194
    iput-boolean v2, p0, Lcom/reandroid/apk/FrameworkApk;->mOptimizing:Z

    .line 195
    invoke-direct {p0}, Lcom/reandroid/apk/FrameworkApk;->initValues()V

    .line 196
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

    .line 136
    iget-object v0, p0, Lcom/reandroid/apk/FrameworkApk;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 137
    :try_start_0
    invoke-super {p0, p1}, Lcom/reandroid/apk/ApkModule;->setManifest(Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;)V

    const/4 p1, 0x0

    .line 138
    iput p1, p0, Lcom/reandroid/apk/FrameworkApk;->versionCode:I

    const/4 p1, 0x0

    .line 139
    iput-object p1, p0, Lcom/reandroid/apk/FrameworkApk;->versionName:Ljava/lang/String;

    .line 140
    iput-object p1, p0, Lcom/reandroid/apk/FrameworkApk;->packageName:Ljava/lang/String;

    .line 141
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

    .line 98
    invoke-super {p0, p1}, Lcom/reandroid/apk/ApkModule;->setPackageName(Ljava/lang/String;)V

    const/4 p1, 0x0

    .line 99
    iput-object p1, p0, Lcom/reandroid/apk/FrameworkApk;->packageName:Ljava/lang/String;

    return-void
.end method

.method public setTableBlock(Lcom/reandroid/arsc/chunk/TableBlock;)V
    .locals 1

    .line 145
    iget-object v0, p0, Lcom/reandroid/apk/FrameworkApk;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 146
    :try_start_0
    invoke-super {p0, p1}, Lcom/reandroid/apk/ApkModule;->setTableBlock(Lcom/reandroid/arsc/chunk/TableBlock;)V

    const/4 p1, 0x0

    .line 147
    iput p1, p0, Lcom/reandroid/apk/FrameworkApk;->versionCode:I

    const/4 p1, 0x0

    .line 148
    iput-object p1, p0, Lcom/reandroid/apk/FrameworkApk;->versionName:Ljava/lang/String;

    .line 149
    iput-object p1, p0, Lcom/reandroid/apk/FrameworkApk;->packageName:Ljava/lang/String;

    .line 150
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

    .line 225
    invoke-virtual {p0}, Lcom/reandroid/apk/FrameworkApk;->getName()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
