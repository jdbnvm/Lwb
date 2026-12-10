.class public Lcom/reandroid/dex/dexopt/ProfileDirectory;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/reandroid/dex/dexopt/LinkableProfileItem;
.implements Ljava/io/Closeable;


# instance fields
.field private mMetadataFile:Lcom/reandroid/dex/dexopt/ProfileMetadataFile;

.field private mProfileFile:Lcom/reandroid/dex/dexopt/ProfileDataFile;


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private isUninitialized(Ljava/lang/String;)Z
    .locals 2

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/dexopt/ProfileDirectory;->getProfile(Ljava/lang/String;)Lcom/reandroid/dex/dexopt/DexProfileData;

    move-result-object v0

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/dexopt/ProfileDirectory;->getMetadata(Ljava/lang/String;)Lcom/reandroid/dex/dexopt/ProfileMetadata;

    move-result-object p0

    const/4 p1, 0x0

    if-nez v0, :cond_0

    if-nez p0, :cond_2

    return p1

    :cond_0
    invoke-virtual {v0}, Lcom/reandroid/dex/dexopt/DexProfileData;->isInitialized()Z

    move-result v1

    if-eqz v1, :cond_2

    if-eqz p0, :cond_1

    invoke-virtual {p0}, Lcom/reandroid/dex/dexopt/ProfileMetadata;->isInitialized()Z

    move-result v1

    if-eqz v1, :cond_2

    :cond_1
    return p1

    :cond_2
    if-eqz p0, :cond_4

    invoke-virtual {p0}, Lcom/reandroid/dex/dexopt/ProfileMetadata;->isInitialized()Z

    move-result p0

    if-eqz p0, :cond_4

    if-eqz v0, :cond_3

    invoke-virtual {v0}, Lcom/reandroid/dex/dexopt/DexProfileData;->isInitialized()Z

    move-result p0

    if-eqz p0, :cond_4

    :cond_3
    return p1

    :cond_4
    const/4 p0, 0x1

    return p0
.end method

.method static synthetic lambda$listDexFiles$3(Ljava/lang/String;)Z
    .locals 0

    invoke-static {p0}, Lcom/reandroid/dex/model/DexFile;->getDexFileNumber(Ljava/lang/String;)I

    move-result p0

    if-ltz p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method static synthetic lambda$listDexFiles$4(Lcom/reandroid/archive/InputSource;Lcom/reandroid/archive/InputSource;)I
    .locals 0

    invoke-virtual {p0}, Lcom/reandroid/archive/InputSource;->getAlias()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/reandroid/dex/model/DexFile;->getDexFileNumber(Ljava/lang/String;)I

    move-result p0

    invoke-virtual {p1}, Lcom/reandroid/archive/InputSource;->getAlias()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/reandroid/dex/model/DexFile;->getDexFileNumber(Ljava/lang/String;)I

    move-result p1

    invoke-static {p0, p1}, Lcom/reandroid/utils/CompareUtil;->compare(II)I

    move-result p0

    return p0
.end method

.method static synthetic lambda$syncApk$0(Lcom/reandroid/archive/ZipEntryMap;Ljava/lang/String;)Z
    .locals 0

    invoke-virtual {p0, p1}, Lcom/reandroid/archive/ZipEntryMap;->contains(Ljava/lang/String;)Z

    move-result p0

    xor-int/lit8 p0, p0, 0x1

    return p0
.end method

.method static synthetic lambda$syncDexDirectory$1(Ljava/io/File;Ljava/util/List;Ljava/lang/String;)Z
    .locals 1

    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p0, p2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-interface {p1, v0}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result p0

    xor-int/lit8 p0, p0, 0x1

    return p0
.end method

.method static synthetic lambda$syncSmaliDirectory$2(Ljava/io/File;Ljava/util/List;Ljava/lang/String;)Z
    .locals 3

    const-string v0, ".dex"

    invoke-virtual {p2, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x1

    if-nez v1, :cond_0

    return v2

    :cond_0
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v1

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    sub-int/2addr v1, v0

    const/4 v0, 0x0

    invoke-virtual {p2, v0, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p2

    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p0, p2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-interface {p1, v0}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result p0

    xor-int/2addr p0, v2

    return p0
.end method

.method private linkUninitialized(Lcom/reandroid/archive/InputSource;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p1}, Lcom/reandroid/archive/InputSource;->getAlias()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/reandroid/dex/dexopt/ProfileDirectory;->isUninitialized(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/dexopt/ProfileDirectory;->getProfile(Ljava/lang/String;)Lcom/reandroid/dex/dexopt/DexProfileData;

    move-result-object v1

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/dexopt/ProfileDirectory;->getMetadata(Ljava/lang/String;)Lcom/reandroid/dex/dexopt/ProfileMetadata;

    move-result-object p0

    invoke-virtual {p1}, Lcom/reandroid/archive/InputSource;->openStream()Ljava/io/InputStream;

    move-result-object p1

    invoke-static {}, Lcom/reandroid/dex/sections/SectionType;->minimal()Ljava/util/function/Predicate;

    move-result-object v2

    invoke-static {p1, v2}, Lcom/reandroid/dex/model/DexFile;->read(Ljava/io/InputStream;Ljava/util/function/Predicate;)Lcom/reandroid/dex/model/DexFile;

    move-result-object p1

    invoke-virtual {p1, v0}, Lcom/reandroid/dex/model/DexFile;->setSimpleName(Ljava/lang/String;)V

    if-eqz v1, :cond_0

    invoke-virtual {v1}, Lcom/reandroid/dex/dexopt/DexProfileData;->isInitialized()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {v1, p1}, Lcom/reandroid/dex/dexopt/DexProfileData;->update(Lcom/reandroid/dex/model/DexFile;)V

    :cond_0
    if-eqz p0, :cond_1

    invoke-virtual {p0}, Lcom/reandroid/dex/dexopt/ProfileMetadata;->isInitialized()Z

    move-result v0

    if-nez v0, :cond_1

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/dexopt/ProfileMetadata;->update(Lcom/reandroid/dex/model/DexFile;)V

    :cond_1
    return-void
.end method

.method private linkUninitialized(Ljava/io/File;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/reandroid/dex/dexopt/ProfileDirectory;->isUninitialized(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/dexopt/ProfileDirectory;->getProfile(Ljava/lang/String;)Lcom/reandroid/dex/dexopt/DexProfileData;

    move-result-object v1

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/dexopt/ProfileDirectory;->getMetadata(Ljava/lang/String;)Lcom/reandroid/dex/dexopt/ProfileMetadata;

    move-result-object p0

    invoke-static {}, Lcom/reandroid/dex/sections/SectionType;->minimal()Ljava/util/function/Predicate;

    move-result-object v2

    invoke-static {p1, v2}, Lcom/reandroid/dex/model/DexFile;->read(Ljava/io/File;Ljava/util/function/Predicate;)Lcom/reandroid/dex/model/DexFile;

    move-result-object p1

    invoke-virtual {p1, v0}, Lcom/reandroid/dex/model/DexFile;->setSimpleName(Ljava/lang/String;)V

    if-eqz v1, :cond_0

    invoke-virtual {v1}, Lcom/reandroid/dex/dexopt/DexProfileData;->isInitialized()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {v1, p1}, Lcom/reandroid/dex/dexopt/DexProfileData;->update(Lcom/reandroid/dex/model/DexFile;)V

    :cond_0
    if-eqz p0, :cond_1

    invoke-virtual {p0}, Lcom/reandroid/dex/dexopt/ProfileMetadata;->isInitialized()Z

    move-result v0

    if-nez v0, :cond_1

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/dexopt/ProfileMetadata;->update(Lcom/reandroid/dex/model/DexFile;)V

    :cond_1
    return-void
.end method

.method private static listDexFiles(Lcom/reandroid/archive/ZipEntryMap;)Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/archive/ZipEntryMap;",
            ")",
            "Ljava/util/List<",
            "Lcom/reandroid/archive/InputSource;",
            ">;"
        }
    .end annotation

    new-instance v0, Lcom/reandroid/dex/dexopt/ProfileDirectory$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lcom/reandroid/dex/dexopt/ProfileDirectory$$ExternalSyntheticLambda0;-><init>()V

    invoke-virtual {p0, v0}, Lcom/reandroid/archive/ZipEntryMap;->iteratorWithPath(Ljava/util/function/Predicate;)Ljava/util/Iterator;

    move-result-object p0

    invoke-static {p0}, Lcom/reandroid/utils/collection/CollectionUtil;->toList(Ljava/util/Iterator;)Ljava/util/List;

    move-result-object p0

    new-instance v0, Lcom/reandroid/dex/dexopt/ProfileDirectory$$ExternalSyntheticLambda1;

    invoke-direct {v0}, Lcom/reandroid/dex/dexopt/ProfileDirectory$$ExternalSyntheticLambda1;-><init>()V

    invoke-interface {p0, v0}, Ljava/util/List;->sort(Ljava/util/Comparator;)V

    return-object p0
.end method

.method private static listSmaliDirectories(Ljava/io/File;)Ljava/util/List;
    .locals 6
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

    new-instance v0, Lcom/reandroid/utils/collection/ArrayCollection;

    invoke-direct {v0}, Lcom/reandroid/utils/collection/ArrayCollection;-><init>()V

    invoke-virtual {p0}, Ljava/io/File;->isDirectory()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-virtual {p0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object p0

    if-eqz p0, :cond_1

    array-length v1, p0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v3, p0, v2

    invoke-virtual {v3}, Ljava/io/File;->isDirectory()Z

    move-result v4

    if-eqz v4, :cond_0

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ".dex"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lcom/reandroid/dex/model/DexFile;->getDexFileNumber(Ljava/lang/String;)I

    move-result v4

    if-ltz v4, :cond_0

    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    return-object v0
.end method


# virtual methods
.method public close()V
    .locals 1

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/dexopt/ProfileDirectory;->setProfileFile(Lcom/reandroid/dex/dexopt/ProfileDataFile;)V

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/dexopt/ProfileDirectory;->setMetadataFile(Lcom/reandroid/dex/dexopt/ProfileMetadataFile;)V

    return-void
.end method

.method public decodeToJsonDir(Ljava/io/File;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    new-instance v0, Ljava/io/File;

    sget-object v1, Lcom/reandroid/dex/dexopt/ProfileFile;->JSON_NAME_PROF:Ljava/lang/String;

    invoke-direct {v0, p1, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/reandroid/dex/dexopt/ProfileDirectory;->getProfileFile()Lcom/reandroid/dex/dexopt/ProfileDataFile;

    move-result-object v1

    if-eqz v1, :cond_0

    invoke-virtual {v1}, Lcom/reandroid/dex/dexopt/ProfileDataFile;->toJson()Lcom/reandroid/json/JSONObject;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/reandroid/json/JSONObject;->write(Ljava/io/File;)V

    :cond_0
    new-instance v0, Ljava/io/File;

    sget-object v1, Lcom/reandroid/dex/dexopt/ProfileFile;->JSON_NAME_PROFM:Ljava/lang/String;

    invoke-direct {v0, p1, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/reandroid/dex/dexopt/ProfileDirectory;->getMetadataFile()Lcom/reandroid/dex/dexopt/ProfileMetadataFile;

    move-result-object p0

    if-eqz p0, :cond_1

    invoke-virtual {p0}, Lcom/reandroid/dex/dexopt/ProfileMetadataFile;->toJson()Lcom/reandroid/json/JSONObject;

    move-result-object p0

    invoke-virtual {p0, v0}, Lcom/reandroid/json/JSONObject;->write(Ljava/io/File;)V

    :cond_1
    return-void
.end method

.method public encodeJsonDir(Ljava/io/File;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    new-instance v0, Ljava/io/File;

    sget-object v1, Lcom/reandroid/dex/dexopt/ProfileFile;->JSON_NAME_PROF:Ljava/lang/String;

    invoke-direct {v0, p1, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-virtual {p0}, Lcom/reandroid/dex/dexopt/ProfileDirectory;->getProfileFile()Lcom/reandroid/dex/dexopt/ProfileDataFile;

    move-result-object v1

    if-nez v1, :cond_0

    new-instance v1, Lcom/reandroid/dex/dexopt/ProfileDataFile;

    invoke-direct {v1}, Lcom/reandroid/dex/dexopt/ProfileDataFile;-><init>()V

    invoke-virtual {p0, v1}, Lcom/reandroid/dex/dexopt/ProfileDirectory;->setProfileFile(Lcom/reandroid/dex/dexopt/ProfileDataFile;)V

    invoke-virtual {p0}, Lcom/reandroid/dex/dexopt/ProfileDirectory;->getProfileFile()Lcom/reandroid/dex/dexopt/ProfileDataFile;

    move-result-object v1

    :cond_0
    new-instance v2, Lcom/reandroid/json/JSONObject;

    invoke-direct {v2, v0}, Lcom/reandroid/json/JSONObject;-><init>(Ljava/io/File;)V

    invoke-virtual {v1, v2}, Lcom/reandroid/dex/dexopt/ProfileDataFile;->fromJson(Lcom/reandroid/json/JSONObject;)V

    :cond_1
    new-instance v0, Ljava/io/File;

    sget-object v1, Lcom/reandroid/dex/dexopt/ProfileFile;->JSON_NAME_PROFM:Ljava/lang/String;

    invoke-direct {v0, p1, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result p1

    if-eqz p1, :cond_3

    invoke-virtual {p0}, Lcom/reandroid/dex/dexopt/ProfileDirectory;->getMetadataFile()Lcom/reandroid/dex/dexopt/ProfileMetadataFile;

    move-result-object p1

    if-nez p1, :cond_2

    new-instance p1, Lcom/reandroid/dex/dexopt/ProfileMetadataFile;

    invoke-direct {p1}, Lcom/reandroid/dex/dexopt/ProfileMetadataFile;-><init>()V

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/dexopt/ProfileDirectory;->setMetadataFile(Lcom/reandroid/dex/dexopt/ProfileMetadataFile;)V

    invoke-virtual {p0}, Lcom/reandroid/dex/dexopt/ProfileDirectory;->getMetadataFile()Lcom/reandroid/dex/dexopt/ProfileMetadataFile;

    move-result-object p1

    :cond_2
    new-instance p0, Lcom/reandroid/json/JSONObject;

    invoke-direct {p0, v0}, Lcom/reandroid/json/JSONObject;-><init>(Ljava/io/File;)V

    invoke-virtual {p1, p0}, Lcom/reandroid/dex/dexopt/ProfileMetadataFile;->fromJson(Lcom/reandroid/json/JSONObject;)V

    :cond_3
    return-void
.end method

.method public ensureDexFile(Ljava/lang/String;)V
    .locals 1

    invoke-virtual {p0}, Lcom/reandroid/dex/dexopt/ProfileDirectory;->getProfileFile()Lcom/reandroid/dex/dexopt/ProfileDataFile;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {v0, p1}, Lcom/reandroid/dex/dexopt/ProfileFile;->getOrCreate(Ljava/lang/String;)Lcom/reandroid/dex/dexopt/ProfileData;

    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/dex/dexopt/ProfileDirectory;->getMetadataFile()Lcom/reandroid/dex/dexopt/ProfileMetadataFile;

    move-result-object p0

    if-eqz p0, :cond_1

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/dexopt/ProfileFile;->getOrCreate(Ljava/lang/String;)Lcom/reandroid/dex/dexopt/ProfileData;

    :cond_1
    return-void
.end method

.method public getMetadata(Ljava/lang/String;)Lcom/reandroid/dex/dexopt/ProfileMetadata;
    .locals 0

    invoke-virtual {p0}, Lcom/reandroid/dex/dexopt/ProfileDirectory;->getMetadataFile()Lcom/reandroid/dex/dexopt/ProfileMetadataFile;

    move-result-object p0

    if-eqz p0, :cond_0

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/dexopt/ProfileMetadataFile;->get(Ljava/lang/String;)Lcom/reandroid/dex/dexopt/ProfileMetadata;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public getMetadataFile()Lcom/reandroid/dex/dexopt/ProfileMetadataFile;
    .locals 0

    iget-object p0, p0, Lcom/reandroid/dex/dexopt/ProfileDirectory;->mMetadataFile:Lcom/reandroid/dex/dexopt/ProfileMetadataFile;

    return-object p0
.end method

.method public getProfile(Ljava/lang/String;)Lcom/reandroid/dex/dexopt/DexProfileData;
    .locals 0

    invoke-virtual {p0}, Lcom/reandroid/dex/dexopt/ProfileDirectory;->getProfileFile()Lcom/reandroid/dex/dexopt/ProfileDataFile;

    move-result-object p0

    if-eqz p0, :cond_0

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/dexopt/ProfileDataFile;->get(Ljava/lang/String;)Lcom/reandroid/dex/dexopt/DexProfileData;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public getProfileFile()Lcom/reandroid/dex/dexopt/ProfileDataFile;
    .locals 0

    iget-object p0, p0, Lcom/reandroid/dex/dexopt/ProfileDirectory;->mProfileFile:Lcom/reandroid/dex/dexopt/ProfileDataFile;

    return-object p0
.end method

.method public hasProfile()Z
    .locals 0

    invoke-virtual {p0}, Lcom/reandroid/dex/dexopt/ProfileDirectory;->getProfileFile()Lcom/reandroid/dex/dexopt/ProfileDataFile;

    move-result-object p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public link(Lcom/reandroid/dex/model/DexFile;)V
    .locals 1

    invoke-virtual {p0}, Lcom/reandroid/dex/dexopt/ProfileDirectory;->getProfileFile()Lcom/reandroid/dex/dexopt/ProfileDataFile;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {v0, p1}, Lcom/reandroid/dex/dexopt/ProfileDataFile;->link(Lcom/reandroid/dex/model/DexFile;)V

    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/dex/dexopt/ProfileDirectory;->getMetadataFile()Lcom/reandroid/dex/dexopt/ProfileMetadataFile;

    move-result-object p0

    if-eqz p0, :cond_1

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/dexopt/ProfileMetadataFile;->link(Lcom/reandroid/dex/model/DexFile;)V

    :cond_1
    return-void
.end method

.method public linkApk(Lcom/reandroid/archive/ZipEntryMap;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-static {p1}, Lcom/reandroid/dex/dexopt/ProfileDirectory;->listDexFiles(Lcom/reandroid/archive/ZipEntryMap;)Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/archive/InputSource;

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/dexopt/ProfileDirectory;->linkDex(Lcom/reandroid/archive/InputSource;)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public linkDex(Lcom/reandroid/archive/InputSource;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p1}, Lcom/reandroid/archive/InputSource;->getAlias()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/dexopt/ProfileDirectory;->getProfile(Ljava/lang/String;)Lcom/reandroid/dex/dexopt/DexProfileData;

    move-result-object v1

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/dexopt/ProfileDirectory;->getMetadata(Ljava/lang/String;)Lcom/reandroid/dex/dexopt/ProfileMetadata;

    move-result-object p0

    if-nez v1, :cond_0

    if-nez p0, :cond_0

    return-void

    :cond_0
    invoke-virtual {p1}, Lcom/reandroid/archive/InputSource;->openStream()Ljava/io/InputStream;

    move-result-object p1

    invoke-static {}, Lcom/reandroid/dex/sections/SectionType;->minimal()Ljava/util/function/Predicate;

    move-result-object v2

    invoke-static {p1, v2}, Lcom/reandroid/dex/model/DexFile;->read(Ljava/io/InputStream;Ljava/util/function/Predicate;)Lcom/reandroid/dex/model/DexFile;

    move-result-object p1

    invoke-virtual {p1, v0}, Lcom/reandroid/dex/model/DexFile;->setSimpleName(Ljava/lang/String;)V

    if-eqz v1, :cond_1

    invoke-virtual {v1, p1}, Lcom/reandroid/dex/dexopt/DexProfileData;->link(Lcom/reandroid/dex/model/DexFile;)V

    :cond_1
    if-eqz p0, :cond_2

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/dexopt/ProfileMetadata;->link(Lcom/reandroid/dex/model/DexFile;)V

    :cond_2
    invoke-virtual {p1}, Lcom/reandroid/dex/model/DexFile;->close()V

    return-void
.end method

.method public readApk(Lcom/reandroid/archive/ZipEntryMap;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p0}, Lcom/reandroid/dex/dexopt/ProfileDirectory;->getProfileFile()Lcom/reandroid/dex/dexopt/ProfileDataFile;

    move-result-object v0

    if-nez v0, :cond_0

    sget-object v0, Lcom/reandroid/dex/dexopt/ProfileFile;->PATH_PROF:Ljava/lang/String;

    invoke-virtual {p1, v0}, Lcom/reandroid/archive/ZipEntryMap;->getInputSource(Ljava/lang/String;)Lcom/reandroid/archive/InputSource;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/reandroid/archive/InputSource;->openStream()Ljava/io/InputStream;

    move-result-object v0

    invoke-static {v0}, Lcom/reandroid/dex/dexopt/ProfileDataFile;->read(Ljava/io/InputStream;)Lcom/reandroid/dex/dexopt/ProfileDataFile;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/dexopt/ProfileDirectory;->setProfileFile(Lcom/reandroid/dex/dexopt/ProfileDataFile;)V

    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/dex/dexopt/ProfileDirectory;->getMetadataFile()Lcom/reandroid/dex/dexopt/ProfileMetadataFile;

    move-result-object v0

    if-nez v0, :cond_1

    sget-object v0, Lcom/reandroid/dex/dexopt/ProfileFile;->PATH_PROFM:Ljava/lang/String;

    invoke-virtual {p1, v0}, Lcom/reandroid/archive/ZipEntryMap;->getInputSource(Ljava/lang/String;)Lcom/reandroid/archive/InputSource;

    move-result-object p1

    if-eqz p1, :cond_1

    invoke-virtual {p1}, Lcom/reandroid/archive/InputSource;->openStream()Ljava/io/InputStream;

    move-result-object p1

    invoke-static {p1}, Lcom/reandroid/dex/dexopt/ProfileMetadataFile;->read(Ljava/io/InputStream;)Lcom/reandroid/dex/dexopt/ProfileMetadataFile;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/dexopt/ProfileDirectory;->setMetadataFile(Lcom/reandroid/dex/dexopt/ProfileMetadataFile;)V

    :cond_1
    return-void
.end method

.method public refresh()V
    .locals 1

    invoke-virtual {p0}, Lcom/reandroid/dex/dexopt/ProfileDirectory;->getProfileFile()Lcom/reandroid/dex/dexopt/ProfileDataFile;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/reandroid/dex/dexopt/ProfileFile;->refresh()V

    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/dex/dexopt/ProfileDirectory;->getMetadataFile()Lcom/reandroid/dex/dexopt/ProfileMetadataFile;

    move-result-object p0

    if-eqz p0, :cond_1

    invoke-virtual {p0}, Lcom/reandroid/dex/dexopt/ProfileFile;->refresh()V

    :cond_1
    return-void
.end method

.method public removeIfName(Ljava/util/function/Predicate;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/function/Predicate<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    invoke-virtual {p0}, Lcom/reandroid/dex/dexopt/ProfileDirectory;->getProfileFile()Lcom/reandroid/dex/dexopt/ProfileDataFile;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {v0, p1}, Lcom/reandroid/dex/dexopt/ProfileFile;->removeIfName(Ljava/util/function/Predicate;)Z

    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/dex/dexopt/ProfileDirectory;->getMetadataFile()Lcom/reandroid/dex/dexopt/ProfileMetadataFile;

    move-result-object p0

    if-eqz p0, :cond_1

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/dexopt/ProfileFile;->removeIfName(Ljava/util/function/Predicate;)Z

    :cond_1
    return-void
.end method

.method public setMetadataFile(Lcom/reandroid/dex/dexopt/ProfileMetadataFile;)V
    .locals 0

    iput-object p1, p0, Lcom/reandroid/dex/dexopt/ProfileDirectory;->mMetadataFile:Lcom/reandroid/dex/dexopt/ProfileMetadataFile;

    return-void
.end method

.method public setProfileFile(Lcom/reandroid/dex/dexopt/ProfileDataFile;)V
    .locals 0

    iput-object p1, p0, Lcom/reandroid/dex/dexopt/ProfileDirectory;->mProfileFile:Lcom/reandroid/dex/dexopt/ProfileDataFile;

    return-void
.end method

.method public syncApk(Lcom/reandroid/archive/ZipEntryMap;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-static {p1}, Lcom/reandroid/dex/dexopt/ProfileDirectory;->listDexFiles(Lcom/reandroid/archive/ZipEntryMap;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_0

    new-instance v1, Lcom/reandroid/dex/dexopt/ProfileDirectory$$ExternalSyntheticLambda4;

    invoke-direct {v1, p1}, Lcom/reandroid/dex/dexopt/ProfileDirectory$$ExternalSyntheticLambda4;-><init>(Lcom/reandroid/archive/ZipEntryMap;)V

    invoke-virtual {p0, v1}, Lcom/reandroid/dex/dexopt/ProfileDirectory;->removeIfName(Ljava/util/function/Predicate;)V

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/archive/InputSource;

    invoke-virtual {v0}, Lcom/reandroid/archive/InputSource;->getAlias()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/reandroid/dex/dexopt/ProfileDirectory;->ensureDexFile(Ljava/lang/String;)V

    invoke-direct {p0, v0}, Lcom/reandroid/dex/dexopt/ProfileDirectory;->linkUninitialized(Lcom/reandroid/archive/InputSource;)V

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/dexopt/ProfileDirectory;->updateFileChecksum(Lcom/reandroid/archive/InputSource;)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public syncDexDirectory(Ljava/io/File;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-static {p1}, Lcom/reandroid/utils/io/FileUtil;->listClassesDex(Ljava/io/File;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_0

    new-instance v1, Lcom/reandroid/dex/dexopt/ProfileDirectory$$ExternalSyntheticLambda3;

    invoke-direct {v1, p1, v0}, Lcom/reandroid/dex/dexopt/ProfileDirectory$$ExternalSyntheticLambda3;-><init>(Ljava/io/File;Ljava/util/List;)V

    invoke-virtual {p0, v1}, Lcom/reandroid/dex/dexopt/ProfileDirectory;->removeIfName(Ljava/util/function/Predicate;)V

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/reandroid/dex/dexopt/ProfileDirectory;->ensureDexFile(Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/dexopt/ProfileDirectory;->updateFileChecksum(Ljava/io/File;)V

    invoke-direct {p0, v0}, Lcom/reandroid/dex/dexopt/ProfileDirectory;->linkUninitialized(Ljava/io/File;)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public syncSmaliDirectory(Ljava/io/File;)V
    .locals 2

    invoke-static {p1}, Lcom/reandroid/dex/dexopt/ProfileDirectory;->listSmaliDirectories(Ljava/io/File;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_0

    new-instance v1, Lcom/reandroid/dex/dexopt/ProfileDirectory$$ExternalSyntheticLambda2;

    invoke-direct {v1, p1, v0}, Lcom/reandroid/dex/dexopt/ProfileDirectory$$ExternalSyntheticLambda2;-><init>(Ljava/io/File;Ljava/util/List;)V

    invoke-virtual {p0, v1}, Lcom/reandroid/dex/dexopt/ProfileDirectory;->removeIfName(Ljava/util/function/Predicate;)V

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/io/File;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ".dex"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/dexopt/ProfileDirectory;->ensureDexFile(Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "DexOpt{profile="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/reandroid/dex/dexopt/ProfileDirectory;->mProfileFile:Lcom/reandroid/dex/dexopt/ProfileDataFile;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", metadata="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object p0, p0, Lcom/reandroid/dex/dexopt/ProfileDirectory;->mMetadataFile:Lcom/reandroid/dex/dexopt/ProfileMetadataFile;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    const/16 v0, 0x7d

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public update(Lcom/reandroid/dex/model/DexFile;)V
    .locals 1

    invoke-virtual {p0}, Lcom/reandroid/dex/dexopt/ProfileDirectory;->getProfileFile()Lcom/reandroid/dex/dexopt/ProfileDataFile;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {v0, p1}, Lcom/reandroid/dex/dexopt/ProfileDataFile;->update(Lcom/reandroid/dex/model/DexFile;)V

    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/dex/dexopt/ProfileDirectory;->getMetadataFile()Lcom/reandroid/dex/dexopt/ProfileMetadataFile;

    move-result-object p0

    if-eqz p0, :cond_1

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/dexopt/ProfileMetadataFile;->update(Lcom/reandroid/dex/model/DexFile;)V

    :cond_1
    return-void
.end method

.method public updateChecksum(Lcom/reandroid/archive/ZipEntryMap;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p0}, Lcom/reandroid/dex/dexopt/ProfileDirectory;->getProfileFile()Lcom/reandroid/dex/dexopt/ProfileDataFile;

    move-result-object p0

    if-eqz p0, :cond_0

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/dexopt/ProfileDataFile;->updateChecksum(Lcom/reandroid/archive/ZipEntryMap;)V

    :cond_0
    return-void
.end method

.method public updateChecksumInDexDirectory(Ljava/io/File;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p0}, Lcom/reandroid/dex/dexopt/ProfileDirectory;->getProfileFile()Lcom/reandroid/dex/dexopt/ProfileDataFile;

    move-result-object p0

    if-eqz p0, :cond_1

    invoke-virtual {p0}, Lcom/reandroid/dex/dexopt/ProfileDataFile;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_0
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/dex/dexopt/DexProfileData;

    new-instance v1, Ljava/io/File;

    invoke-virtual {v0}, Lcom/reandroid/dex/dexopt/DexProfileData;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, p1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->isFile()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-static {v1}, Lcom/reandroid/utils/Crc32;->of(Ljava/io/File;)J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Lcom/reandroid/dex/dexopt/DexProfileData;->setChecksum(J)V

    goto :goto_0

    :cond_1
    return-void
.end method

.method public updateDexDirectory(Ljava/io/File;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-static {p1}, Lcom/reandroid/utils/io/FileUtil;->listClassesDex(Ljava/io/File;)Ljava/util/List;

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

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/dexopt/ProfileDirectory;->updateDexFile(Ljava/io/File;)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public updateDexFile(Ljava/io/File;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/dexopt/ProfileDirectory;->getProfile(Ljava/lang/String;)Lcom/reandroid/dex/dexopt/DexProfileData;

    move-result-object v1

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/dexopt/ProfileDirectory;->getMetadata(Ljava/lang/String;)Lcom/reandroid/dex/dexopt/ProfileMetadata;

    move-result-object p0

    if-nez v1, :cond_0

    if-nez p0, :cond_0

    return-void

    :cond_0
    invoke-static {}, Lcom/reandroid/dex/sections/SectionType;->minimal()Ljava/util/function/Predicate;

    move-result-object v2

    invoke-static {p1, v2}, Lcom/reandroid/dex/model/DexFile;->read(Ljava/io/File;Ljava/util/function/Predicate;)Lcom/reandroid/dex/model/DexFile;

    move-result-object p1

    invoke-virtual {p1, v0}, Lcom/reandroid/dex/model/DexFile;->setSimpleName(Ljava/lang/String;)V

    if-eqz v1, :cond_1

    invoke-virtual {v1, p1}, Lcom/reandroid/dex/dexopt/DexProfileData;->update(Lcom/reandroid/dex/model/DexFile;)V

    :cond_1
    if-eqz p0, :cond_2

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/dexopt/ProfileMetadata;->update(Lcom/reandroid/dex/model/DexFile;)V

    :cond_2
    invoke-virtual {p1}, Lcom/reandroid/dex/model/DexFile;->close()V

    return-void
.end method

.method public updateFileChecksum(Lcom/reandroid/archive/InputSource;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p1}, Lcom/reandroid/archive/InputSource;->getAlias()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/dexopt/ProfileDirectory;->getProfile(Ljava/lang/String;)Lcom/reandroid/dex/dexopt/DexProfileData;

    move-result-object p0

    if-eqz p0, :cond_0

    invoke-virtual {p1}, Lcom/reandroid/archive/InputSource;->getCrc()J

    move-result-wide v0

    invoke-virtual {p0, v0, v1}, Lcom/reandroid/dex/dexopt/DexProfileData;->setChecksum(J)V

    :cond_0
    return-void
.end method

.method public updateFileChecksum(Ljava/io/File;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p0}, Lcom/reandroid/dex/dexopt/ProfileDirectory;->getProfileFile()Lcom/reandroid/dex/dexopt/ProfileDataFile;

    move-result-object p0

    if-eqz p0, :cond_0

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/dexopt/ProfileDataFile;->updateFileChecksum(Ljava/io/File;)V

    :cond_0
    return-void
.end method

.method public writeTo(Lcom/reandroid/archive/ZipEntryMap;)V
    .locals 3

    invoke-virtual {p0}, Lcom/reandroid/dex/dexopt/ProfileDirectory;->getProfileFile()Lcom/reandroid/dex/dexopt/ProfileDataFile;

    move-result-object v0

    if-eqz v0, :cond_0

    new-instance v1, Lcom/reandroid/archive/ByteInputSource;

    invoke-virtual {v0}, Lcom/reandroid/dex/dexopt/ProfileFile;->getBytes()[B

    move-result-object v0

    sget-object v2, Lcom/reandroid/dex/dexopt/ProfileFile;->PATH_PROF:Ljava/lang/String;

    invoke-direct {v1, v0, v2}, Lcom/reandroid/archive/ByteInputSource;-><init>([BLjava/lang/String;)V

    invoke-virtual {p1, v1}, Lcom/reandroid/archive/ZipEntryMap;->add(Lcom/reandroid/archive/InputSource;)V

    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/dex/dexopt/ProfileDirectory;->getMetadataFile()Lcom/reandroid/dex/dexopt/ProfileMetadataFile;

    move-result-object p0

    if-eqz p0, :cond_1

    new-instance v0, Lcom/reandroid/archive/ByteInputSource;

    invoke-virtual {p0}, Lcom/reandroid/dex/dexopt/ProfileFile;->getBytes()[B

    move-result-object p0

    sget-object v1, Lcom/reandroid/dex/dexopt/ProfileFile;->PATH_PROFM:Ljava/lang/String;

    invoke-direct {v0, p0, v1}, Lcom/reandroid/archive/ByteInputSource;-><init>([BLjava/lang/String;)V

    invoke-virtual {p1, v0}, Lcom/reandroid/archive/ZipEntryMap;->add(Lcom/reandroid/archive/InputSource;)V

    :cond_1
    return-void
.end method

.method public writeTo(Ljava/io/File;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p0}, Lcom/reandroid/dex/dexopt/ProfileDirectory;->getProfileFile()Lcom/reandroid/dex/dexopt/ProfileDataFile;

    move-result-object v0

    if-eqz v0, :cond_0

    new-instance v1, Ljava/io/File;

    sget-object v2, Lcom/reandroid/dex/dexopt/ProfileFile;->NAME_PROF:Ljava/lang/String;

    invoke-direct {v1, p1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Lcom/reandroid/dex/dexopt/ProfileFile;->write(Ljava/io/File;)V

    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/dex/dexopt/ProfileDirectory;->getMetadataFile()Lcom/reandroid/dex/dexopt/ProfileMetadataFile;

    move-result-object p0

    if-eqz p0, :cond_1

    new-instance v0, Ljava/io/File;

    sget-object v1, Lcom/reandroid/dex/dexopt/ProfileFile;->NAME_PROFM:Ljava/lang/String;

    invoke-direct {v0, p1, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/dexopt/ProfileFile;->write(Ljava/io/File;)V

    :cond_1
    return-void
.end method
