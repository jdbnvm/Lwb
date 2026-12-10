.class public Lcom/reandroid/dex/dexopt/ProfileDirectory;
.super Ljava/lang/Object;
.source "ProfileDirectory.java"

# interfaces
.implements Lcom/reandroid/dex/dexopt/LinkableProfileItem;
.implements Ljava/io/Closeable;


# instance fields
.field private mMetadataFile:Lcom/reandroid/dex/dexopt/ProfileMetadataFile;

.field private mProfileFile:Lcom/reandroid/dex/dexopt/ProfileDataFile;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 42
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private isUninitialized(Ljava/lang/String;)Z
    .locals 2

    .line 226
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/dexopt/ProfileDirectory;->getProfile(Ljava/lang/String;)Lcom/reandroid/dex/dexopt/DexProfileData;

    move-result-object v0

    .line 227
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/dexopt/ProfileDirectory;->getMetadata(Ljava/lang/String;)Lcom/reandroid/dex/dexopt/ProfileMetadata;

    move-result-object p0

    const/4 p1, 0x0

    if-nez v0, :cond_0

    if-nez p0, :cond_2

    return p1

    .line 231
    :cond_0
    invoke-virtual {v0}, Lcom/reandroid/dex/dexopt/DexProfileData;->isInitialized()Z

    move-result v1

    if-eqz v1, :cond_2

    if-eqz p0, :cond_1

    .line 232
    invoke-virtual {p0}, Lcom/reandroid/dex/dexopt/ProfileMetadata;->isInitialized()Z

    move-result v1

    if-eqz v1, :cond_2

    :cond_1
    return p1

    :cond_2
    if-eqz p0, :cond_4

    .line 236
    invoke-virtual {p0}, Lcom/reandroid/dex/dexopt/ProfileMetadata;->isInitialized()Z

    move-result p0

    if-eqz p0, :cond_4

    if-eqz v0, :cond_3

    .line 237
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

    .line 384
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

    .line 385
    invoke-virtual {p0}, Lcom/reandroid/archive/InputSource;->getAlias()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/reandroid/dex/model/DexFile;->getDexFileNumber(Ljava/lang/String;)I

    move-result p0

    .line 386
    invoke-virtual {p1}, Lcom/reandroid/archive/InputSource;->getAlias()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/reandroid/dex/model/DexFile;->getDexFileNumber(Ljava/lang/String;)I

    move-result p1

    .line 385
    invoke-static {p0, p1}, Lcom/reandroid/utils/CompareUtil;->compare(II)I

    move-result p0

    return p0
.end method

.method static synthetic lambda$syncApk$0(Lcom/reandroid/archive/ZipEntryMap;Ljava/lang/String;)Z
    .locals 0

    .line 248
    invoke-virtual {p0, p1}, Lcom/reandroid/archive/ZipEntryMap;->contains(Ljava/lang/String;)Z

    move-result p0

    xor-int/lit8 p0, p0, 0x1

    return p0
.end method

.method static synthetic lambda$syncDexDirectory$1(Ljava/io/File;Ljava/util/List;Ljava/lang/String;)Z
    .locals 1

    .line 261
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p0, p2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 262
    invoke-interface {p1, v0}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result p0

    xor-int/lit8 p0, p0, 0x1

    return p0
.end method

.method static synthetic lambda$syncSmaliDirectory$2(Ljava/io/File;Ljava/util/List;Ljava/lang/String;)Z
    .locals 3

    .line 277
    const-string v0, ".dex"

    invoke-virtual {p2, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x1

    if-nez v1, :cond_0

    return v2

    .line 280
    :cond_0
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v1

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    sub-int/2addr v1, v0

    const/4 v0, 0x0

    invoke-virtual {p2, v0, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p2

    .line 281
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p0, p2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 282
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

    .line 194
    invoke-virtual {p1}, Lcom/reandroid/archive/InputSource;->getAlias()Ljava/lang/String;

    move-result-object v0

    .line 195
    invoke-direct {p0, v0}, Lcom/reandroid/dex/dexopt/ProfileDirectory;->isUninitialized(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 198
    invoke-virtual {p0, v0}, Lcom/reandroid/dex/dexopt/ProfileDirectory;->getProfile(Ljava/lang/String;)Lcom/reandroid/dex/dexopt/DexProfileData;

    move-result-object v1

    .line 199
    invoke-virtual {p0, v0}, Lcom/reandroid/dex/dexopt/ProfileDirectory;->getMetadata(Ljava/lang/String;)Lcom/reandroid/dex/dexopt/ProfileMetadata;

    move-result-object p0

    .line 200
    invoke-virtual {p1}, Lcom/reandroid/archive/InputSource;->openStream()Ljava/io/InputStream;

    move-result-object p1

    invoke-static {}, Lcom/reandroid/dex/sections/SectionType;->minimal()Ljava/util/function/Predicate;

    move-result-object v2

    invoke-static {p1, v2}, Lcom/reandroid/dex/model/DexFile;->read(Ljava/io/InputStream;Ljava/util/function/Predicate;)Lcom/reandroid/dex/model/DexFile;

    move-result-object p1

    .line 201
    invoke-virtual {p1, v0}, Lcom/reandroid/dex/model/DexFile;->setSimpleName(Ljava/lang/String;)V

    if-eqz v1, :cond_0

    .line 202
    invoke-virtual {v1}, Lcom/reandroid/dex/dexopt/DexProfileData;->isInitialized()Z

    move-result v0

    if-nez v0, :cond_0

    .line 203
    invoke-virtual {v1, p1}, Lcom/reandroid/dex/dexopt/DexProfileData;->update(Lcom/reandroid/dex/model/DexFile;)V

    :cond_0
    if-eqz p0, :cond_1

    .line 205
    invoke-virtual {p0}, Lcom/reandroid/dex/dexopt/ProfileMetadata;->isInitialized()Z

    move-result v0

    if-nez v0, :cond_1

    .line 206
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

    .line 210
    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v0

    .line 211
    invoke-direct {p0, v0}, Lcom/reandroid/dex/dexopt/ProfileDirectory;->isUninitialized(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 214
    invoke-virtual {p0, v0}, Lcom/reandroid/dex/dexopt/ProfileDirectory;->getProfile(Ljava/lang/String;)Lcom/reandroid/dex/dexopt/DexProfileData;

    move-result-object v1

    .line 215
    invoke-virtual {p0, v0}, Lcom/reandroid/dex/dexopt/ProfileDirectory;->getMetadata(Ljava/lang/String;)Lcom/reandroid/dex/dexopt/ProfileMetadata;

    move-result-object p0

    .line 216
    invoke-static {}, Lcom/reandroid/dex/sections/SectionType;->minimal()Ljava/util/function/Predicate;

    move-result-object v2

    invoke-static {p1, v2}, Lcom/reandroid/dex/model/DexFile;->read(Ljava/io/File;Ljava/util/function/Predicate;)Lcom/reandroid/dex/model/DexFile;

    move-result-object p1

    .line 217
    invoke-virtual {p1, v0}, Lcom/reandroid/dex/model/DexFile;->setSimpleName(Ljava/lang/String;)V

    if-eqz v1, :cond_0

    .line 218
    invoke-virtual {v1}, Lcom/reandroid/dex/dexopt/DexProfileData;->isInitialized()Z

    move-result v0

    if-nez v0, :cond_0

    .line 219
    invoke-virtual {v1, p1}, Lcom/reandroid/dex/dexopt/DexProfileData;->update(Lcom/reandroid/dex/model/DexFile;)V

    :cond_0
    if-eqz p0, :cond_1

    .line 221
    invoke-virtual {p0}, Lcom/reandroid/dex/dexopt/ProfileMetadata;->isInitialized()Z

    move-result v0

    if-nez v0, :cond_1

    .line 222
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

    .line 383
    new-instance v0, Lcom/reandroid/dex/dexopt/ProfileDirectory$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lcom/reandroid/dex/dexopt/ProfileDirectory$$ExternalSyntheticLambda0;-><init>()V

    invoke-virtual {p0, v0}, Lcom/reandroid/archive/ZipEntryMap;->iteratorWithPath(Ljava/util/function/Predicate;)Ljava/util/Iterator;

    move-result-object p0

    invoke-static {p0}, Lcom/reandroid/utils/collection/CollectionUtil;->toList(Ljava/util/Iterator;)Ljava/util/List;

    move-result-object p0

    .line 385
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

    .line 390
    new-instance v0, Lcom/reandroid/utils/collection/ArrayCollection;

    invoke-direct {v0}, Lcom/reandroid/utils/collection/ArrayCollection;-><init>()V

    .line 391
    invoke-virtual {p0}, Ljava/io/File;->isDirectory()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 394
    invoke-virtual {p0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object p0

    if-eqz p0, :cond_1

    .line 398
    array-length v1, p0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v3, p0, v2

    .line 399
    invoke-virtual {v3}, Ljava/io/File;->isDirectory()Z

    move-result v4

    if-eqz v4, :cond_0

    .line 402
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

    .line 403
    invoke-static {v4}, Lcom/reandroid/dex/model/DexFile;->getDexFileNumber(Ljava/lang/String;)I

    move-result v4

    if-ltz v4, :cond_0

    .line 404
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

    .line 371
    invoke-virtual {p0, v0}, Lcom/reandroid/dex/dexopt/ProfileDirectory;->setProfileFile(Lcom/reandroid/dex/dexopt/ProfileDataFile;)V

    .line 372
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

    .line 130
    new-instance v0, Ljava/io/File;

    sget-object v1, Lcom/reandroid/dex/dexopt/ProfileFile;->JSON_NAME_PROF:Ljava/lang/String;

    invoke-direct {v0, p1, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 131
    invoke-virtual {p0}, Lcom/reandroid/dex/dexopt/ProfileDirectory;->getProfileFile()Lcom/reandroid/dex/dexopt/ProfileDataFile;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 133
    invoke-virtual {v1}, Lcom/reandroid/dex/dexopt/ProfileDataFile;->toJson()Lcom/reandroid/json/JSONObject;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/reandroid/json/JSONObject;->write(Ljava/io/File;)V

    .line 135
    :cond_0
    new-instance v0, Ljava/io/File;

    sget-object v1, Lcom/reandroid/dex/dexopt/ProfileFile;->JSON_NAME_PROFM:Ljava/lang/String;

    invoke-direct {v0, p1, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 136
    invoke-virtual {p0}, Lcom/reandroid/dex/dexopt/ProfileDirectory;->getMetadataFile()Lcom/reandroid/dex/dexopt/ProfileMetadataFile;

    move-result-object p0

    if-eqz p0, :cond_1

    .line 138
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

    .line 110
    new-instance v0, Ljava/io/File;

    sget-object v1, Lcom/reandroid/dex/dexopt/ProfileFile;->JSON_NAME_PROF:Ljava/lang/String;

    invoke-direct {v0, p1, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 111
    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 112
    invoke-virtual {p0}, Lcom/reandroid/dex/dexopt/ProfileDirectory;->getProfileFile()Lcom/reandroid/dex/dexopt/ProfileDataFile;

    move-result-object v1

    if-nez v1, :cond_0

    .line 114
    new-instance v1, Lcom/reandroid/dex/dexopt/ProfileDataFile;

    invoke-direct {v1}, Lcom/reandroid/dex/dexopt/ProfileDataFile;-><init>()V

    invoke-virtual {p0, v1}, Lcom/reandroid/dex/dexopt/ProfileDirectory;->setProfileFile(Lcom/reandroid/dex/dexopt/ProfileDataFile;)V

    .line 115
    invoke-virtual {p0}, Lcom/reandroid/dex/dexopt/ProfileDirectory;->getProfileFile()Lcom/reandroid/dex/dexopt/ProfileDataFile;

    move-result-object v1

    .line 117
    :cond_0
    new-instance v2, Lcom/reandroid/json/JSONObject;

    invoke-direct {v2, v0}, Lcom/reandroid/json/JSONObject;-><init>(Ljava/io/File;)V

    invoke-virtual {v1, v2}, Lcom/reandroid/dex/dexopt/ProfileDataFile;->fromJson(Lcom/reandroid/json/JSONObject;)V

    .line 119
    :cond_1
    new-instance v0, Ljava/io/File;

    sget-object v1, Lcom/reandroid/dex/dexopt/ProfileFile;->JSON_NAME_PROFM:Ljava/lang/String;

    invoke-direct {v0, p1, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 120
    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result p1

    if-eqz p1, :cond_3

    .line 121
    invoke-virtual {p0}, Lcom/reandroid/dex/dexopt/ProfileDirectory;->getMetadataFile()Lcom/reandroid/dex/dexopt/ProfileMetadataFile;

    move-result-object p1

    if-nez p1, :cond_2

    .line 123
    new-instance p1, Lcom/reandroid/dex/dexopt/ProfileMetadataFile;

    invoke-direct {p1}, Lcom/reandroid/dex/dexopt/ProfileMetadataFile;-><init>()V

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/dexopt/ProfileDirectory;->setMetadataFile(Lcom/reandroid/dex/dexopt/ProfileMetadataFile;)V

    .line 124
    invoke-virtual {p0}, Lcom/reandroid/dex/dexopt/ProfileDirectory;->getMetadataFile()Lcom/reandroid/dex/dexopt/ProfileMetadataFile;

    move-result-object p1

    .line 126
    :cond_2
    new-instance p0, Lcom/reandroid/json/JSONObject;

    invoke-direct {p0, v0}, Lcom/reandroid/json/JSONObject;-><init>(Ljava/io/File;)V

    invoke-virtual {p1, p0}, Lcom/reandroid/dex/dexopt/ProfileMetadataFile;->fromJson(Lcom/reandroid/json/JSONObject;)V

    :cond_3
    return-void
.end method

.method public ensureDexFile(Ljava/lang/String;)V
    .locals 1

    .line 85
    invoke-virtual {p0}, Lcom/reandroid/dex/dexopt/ProfileDirectory;->getProfileFile()Lcom/reandroid/dex/dexopt/ProfileDataFile;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 87
    invoke-virtual {v0, p1}, Lcom/reandroid/dex/dexopt/ProfileFile;->getOrCreate(Ljava/lang/String;)Lcom/reandroid/dex/dexopt/ProfileData;

    .line 89
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/dex/dexopt/ProfileDirectory;->getMetadataFile()Lcom/reandroid/dex/dexopt/ProfileMetadataFile;

    move-result-object p0

    if-eqz p0, :cond_1

    .line 91
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/dexopt/ProfileFile;->getOrCreate(Ljava/lang/String;)Lcom/reandroid/dex/dexopt/ProfileData;

    :cond_1
    return-void
.end method

.method public getMetadata(Ljava/lang/String;)Lcom/reandroid/dex/dexopt/ProfileMetadata;
    .locals 0

    .line 68
    invoke-virtual {p0}, Lcom/reandroid/dex/dexopt/ProfileDirectory;->getMetadataFile()Lcom/reandroid/dex/dexopt/ProfileMetadataFile;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 70
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/dexopt/ProfileMetadataFile;->get(Ljava/lang/String;)Lcom/reandroid/dex/dexopt/ProfileMetadata;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public getMetadataFile()Lcom/reandroid/dex/dexopt/ProfileMetadataFile;
    .locals 0

    .line 55
    iget-object p0, p0, Lcom/reandroid/dex/dexopt/ProfileDirectory;->mMetadataFile:Lcom/reandroid/dex/dexopt/ProfileMetadataFile;

    return-object p0
.end method

.method public getProfile(Ljava/lang/String;)Lcom/reandroid/dex/dexopt/DexProfileData;
    .locals 0

    .line 61
    invoke-virtual {p0}, Lcom/reandroid/dex/dexopt/ProfileDirectory;->getProfileFile()Lcom/reandroid/dex/dexopt/ProfileDataFile;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 63
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/dexopt/ProfileDataFile;->get(Ljava/lang/String;)Lcom/reandroid/dex/dexopt/DexProfileData;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public getProfileFile()Lcom/reandroid/dex/dexopt/ProfileDataFile;
    .locals 0

    .line 49
    iget-object p0, p0, Lcom/reandroid/dex/dexopt/ProfileDirectory;->mProfileFile:Lcom/reandroid/dex/dexopt/ProfileDataFile;

    return-object p0
.end method

.method public hasProfile()Z
    .locals 0

    .line 46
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

    .line 337
    invoke-virtual {p0}, Lcom/reandroid/dex/dexopt/ProfileDirectory;->getProfileFile()Lcom/reandroid/dex/dexopt/ProfileDataFile;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 339
    invoke-virtual {v0, p1}, Lcom/reandroid/dex/dexopt/ProfileDataFile;->link(Lcom/reandroid/dex/model/DexFile;)V

    .line 341
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/dex/dexopt/ProfileDirectory;->getMetadataFile()Lcom/reandroid/dex/dexopt/ProfileMetadataFile;

    move-result-object p0

    if-eqz p0, :cond_1

    .line 343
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

    .line 290
    invoke-static {p1}, Lcom/reandroid/dex/dexopt/ProfileDirectory;->listDexFiles(Lcom/reandroid/archive/ZipEntryMap;)Ljava/util/List;

    move-result-object p1

    .line 291
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/archive/InputSource;

    .line 292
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

    .line 296
    invoke-virtual {p1}, Lcom/reandroid/archive/InputSource;->getAlias()Ljava/lang/String;

    move-result-object v0

    .line 297
    invoke-virtual {p0, v0}, Lcom/reandroid/dex/dexopt/ProfileDirectory;->getProfile(Ljava/lang/String;)Lcom/reandroid/dex/dexopt/DexProfileData;

    move-result-object v1

    .line 298
    invoke-virtual {p0, v0}, Lcom/reandroid/dex/dexopt/ProfileDirectory;->getMetadata(Ljava/lang/String;)Lcom/reandroid/dex/dexopt/ProfileMetadata;

    move-result-object p0

    if-nez v1, :cond_0

    if-nez p0, :cond_0

    return-void

    .line 302
    :cond_0
    invoke-virtual {p1}, Lcom/reandroid/archive/InputSource;->openStream()Ljava/io/InputStream;

    move-result-object p1

    invoke-static {}, Lcom/reandroid/dex/sections/SectionType;->minimal()Ljava/util/function/Predicate;

    move-result-object v2

    invoke-static {p1, v2}, Lcom/reandroid/dex/model/DexFile;->read(Ljava/io/InputStream;Ljava/util/function/Predicate;)Lcom/reandroid/dex/model/DexFile;

    move-result-object p1

    .line 303
    invoke-virtual {p1, v0}, Lcom/reandroid/dex/model/DexFile;->setSimpleName(Ljava/lang/String;)V

    if-eqz v1, :cond_1

    .line 305
    invoke-virtual {v1, p1}, Lcom/reandroid/dex/dexopt/DexProfileData;->link(Lcom/reandroid/dex/model/DexFile;)V

    :cond_1
    if-eqz p0, :cond_2

    .line 308
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/dexopt/ProfileMetadata;->link(Lcom/reandroid/dex/model/DexFile;)V

    .line 310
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

    .line 96
    invoke-virtual {p0}, Lcom/reandroid/dex/dexopt/ProfileDirectory;->getProfileFile()Lcom/reandroid/dex/dexopt/ProfileDataFile;

    move-result-object v0

    if-nez v0, :cond_0

    .line 97
    sget-object v0, Lcom/reandroid/dex/dexopt/ProfileFile;->PATH_PROF:Ljava/lang/String;

    invoke-virtual {p1, v0}, Lcom/reandroid/archive/ZipEntryMap;->getInputSource(Ljava/lang/String;)Lcom/reandroid/archive/InputSource;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 99
    invoke-virtual {v0}, Lcom/reandroid/archive/InputSource;->openStream()Ljava/io/InputStream;

    move-result-object v0

    invoke-static {v0}, Lcom/reandroid/dex/dexopt/ProfileDataFile;->read(Ljava/io/InputStream;)Lcom/reandroid/dex/dexopt/ProfileDataFile;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/dexopt/ProfileDirectory;->setProfileFile(Lcom/reandroid/dex/dexopt/ProfileDataFile;)V

    .line 102
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/dex/dexopt/ProfileDirectory;->getMetadataFile()Lcom/reandroid/dex/dexopt/ProfileMetadataFile;

    move-result-object v0

    if-nez v0, :cond_1

    .line 103
    sget-object v0, Lcom/reandroid/dex/dexopt/ProfileFile;->PATH_PROFM:Ljava/lang/String;

    invoke-virtual {p1, v0}, Lcom/reandroid/archive/ZipEntryMap;->getInputSource(Ljava/lang/String;)Lcom/reandroid/archive/InputSource;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 105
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

    .line 359
    invoke-virtual {p0}, Lcom/reandroid/dex/dexopt/ProfileDirectory;->getProfileFile()Lcom/reandroid/dex/dexopt/ProfileDataFile;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 361
    invoke-virtual {v0}, Lcom/reandroid/dex/dexopt/ProfileFile;->refresh()V

    .line 363
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/dex/dexopt/ProfileDirectory;->getMetadataFile()Lcom/reandroid/dex/dexopt/ProfileMetadataFile;

    move-result-object p0

    if-eqz p0, :cond_1

    .line 365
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

    .line 75
    invoke-virtual {p0}, Lcom/reandroid/dex/dexopt/ProfileDirectory;->getProfileFile()Lcom/reandroid/dex/dexopt/ProfileDataFile;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 77
    invoke-virtual {v0, p1}, Lcom/reandroid/dex/dexopt/ProfileFile;->removeIfName(Ljava/util/function/Predicate;)Z

    .line 79
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/dex/dexopt/ProfileDirectory;->getMetadataFile()Lcom/reandroid/dex/dexopt/ProfileMetadataFile;

    move-result-object p0

    if-eqz p0, :cond_1

    .line 81
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/dexopt/ProfileFile;->removeIfName(Ljava/util/function/Predicate;)Z

    :cond_1
    return-void
.end method

.method public setMetadataFile(Lcom/reandroid/dex/dexopt/ProfileMetadataFile;)V
    .locals 0

    .line 58
    iput-object p1, p0, Lcom/reandroid/dex/dexopt/ProfileDirectory;->mMetadataFile:Lcom/reandroid/dex/dexopt/ProfileMetadataFile;

    return-void
.end method

.method public setProfileFile(Lcom/reandroid/dex/dexopt/ProfileDataFile;)V
    .locals 0

    .line 52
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

    .line 244
    invoke-static {p1}, Lcom/reandroid/dex/dexopt/ProfileDirectory;->listDexFiles(Lcom/reandroid/archive/ZipEntryMap;)Ljava/util/List;

    move-result-object v0

    .line 245
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_0

    .line 248
    new-instance v1, Lcom/reandroid/dex/dexopt/ProfileDirectory$$ExternalSyntheticLambda4;

    invoke-direct {v1, p1}, Lcom/reandroid/dex/dexopt/ProfileDirectory$$ExternalSyntheticLambda4;-><init>(Lcom/reandroid/archive/ZipEntryMap;)V

    invoke-virtual {p0, v1}, Lcom/reandroid/dex/dexopt/ProfileDirectory;->removeIfName(Ljava/util/function/Predicate;)V

    .line 249
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/archive/InputSource;

    .line 250
    invoke-virtual {v0}, Lcom/reandroid/archive/InputSource;->getAlias()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/reandroid/dex/dexopt/ProfileDirectory;->ensureDexFile(Ljava/lang/String;)V

    .line 251
    invoke-direct {p0, v0}, Lcom/reandroid/dex/dexopt/ProfileDirectory;->linkUninitialized(Lcom/reandroid/archive/InputSource;)V

    .line 252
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

    .line 256
    invoke-static {p1}, Lcom/reandroid/utils/io/FileUtil;->listClassesDex(Ljava/io/File;)Ljava/util/List;

    move-result-object v0

    .line 257
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_0

    .line 260
    new-instance v1, Lcom/reandroid/dex/dexopt/ProfileDirectory$$ExternalSyntheticLambda3;

    invoke-direct {v1, p1, v0}, Lcom/reandroid/dex/dexopt/ProfileDirectory$$ExternalSyntheticLambda3;-><init>(Ljava/io/File;Ljava/util/List;)V

    invoke-virtual {p0, v1}, Lcom/reandroid/dex/dexopt/ProfileDirectory;->removeIfName(Ljava/util/function/Predicate;)V

    .line 264
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/io/File;

    .line 265
    invoke-virtual {v0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/reandroid/dex/dexopt/ProfileDirectory;->ensureDexFile(Ljava/lang/String;)V

    .line 266
    invoke-virtual {p0, v0}, Lcom/reandroid/dex/dexopt/ProfileDirectory;->updateFileChecksum(Ljava/io/File;)V

    .line 267
    invoke-direct {p0, v0}, Lcom/reandroid/dex/dexopt/ProfileDirectory;->linkUninitialized(Ljava/io/File;)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public syncSmaliDirectory(Ljava/io/File;)V
    .locals 2

    .line 271
    invoke-static {p1}, Lcom/reandroid/dex/dexopt/ProfileDirectory;->listSmaliDirectories(Ljava/io/File;)Ljava/util/List;

    move-result-object v0

    .line 272
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_0

    .line 275
    new-instance v1, Lcom/reandroid/dex/dexopt/ProfileDirectory$$ExternalSyntheticLambda2;

    invoke-direct {v1, p1, v0}, Lcom/reandroid/dex/dexopt/ProfileDirectory$$ExternalSyntheticLambda2;-><init>(Ljava/io/File;Ljava/util/List;)V

    invoke-virtual {p0, v1}, Lcom/reandroid/dex/dexopt/ProfileDirectory;->removeIfName(Ljava/util/function/Predicate;)V

    .line 284
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/io/File;

    .line 285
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

    .line 376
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

    .line 349
    invoke-virtual {p0}, Lcom/reandroid/dex/dexopt/ProfileDirectory;->getProfileFile()Lcom/reandroid/dex/dexopt/ProfileDataFile;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 351
    invoke-virtual {v0, p1}, Lcom/reandroid/dex/dexopt/ProfileDataFile;->update(Lcom/reandroid/dex/model/DexFile;)V

    .line 353
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/dex/dexopt/ProfileDirectory;->getMetadataFile()Lcom/reandroid/dex/dexopt/ProfileMetadataFile;

    move-result-object p0

    if-eqz p0, :cond_1

    .line 355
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

    .line 163
    invoke-virtual {p0}, Lcom/reandroid/dex/dexopt/ProfileDirectory;->getProfileFile()Lcom/reandroid/dex/dexopt/ProfileDataFile;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 165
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

    .line 181
    invoke-virtual {p0}, Lcom/reandroid/dex/dexopt/ProfileDirectory;->getProfileFile()Lcom/reandroid/dex/dexopt/ProfileDataFile;

    move-result-object p0

    if-eqz p0, :cond_1

    .line 183
    invoke-virtual {p0}, Lcom/reandroid/dex/dexopt/ProfileDataFile;->iterator()Ljava/util/Iterator;

    move-result-object p0

    .line 184
    :cond_0
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 185
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/dex/dexopt/DexProfileData;

    .line 186
    new-instance v1, Ljava/io/File;

    invoke-virtual {v0}, Lcom/reandroid/dex/dexopt/DexProfileData;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, p1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 187
    invoke-virtual {v1}, Ljava/io/File;->isFile()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 188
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

    .line 313
    invoke-static {p1}, Lcom/reandroid/utils/io/FileUtil;->listClassesDex(Ljava/io/File;)Ljava/util/List;

    move-result-object p1

    .line 314
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/io/File;

    .line 315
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

    .line 319
    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v0

    .line 320
    invoke-virtual {p0, v0}, Lcom/reandroid/dex/dexopt/ProfileDirectory;->getProfile(Ljava/lang/String;)Lcom/reandroid/dex/dexopt/DexProfileData;

    move-result-object v1

    .line 321
    invoke-virtual {p0, v0}, Lcom/reandroid/dex/dexopt/ProfileDirectory;->getMetadata(Ljava/lang/String;)Lcom/reandroid/dex/dexopt/ProfileMetadata;

    move-result-object p0

    if-nez v1, :cond_0

    if-nez p0, :cond_0

    return-void

    .line 325
    :cond_0
    invoke-static {}, Lcom/reandroid/dex/sections/SectionType;->minimal()Ljava/util/function/Predicate;

    move-result-object v2

    invoke-static {p1, v2}, Lcom/reandroid/dex/model/DexFile;->read(Ljava/io/File;Ljava/util/function/Predicate;)Lcom/reandroid/dex/model/DexFile;

    move-result-object p1

    .line 326
    invoke-virtual {p1, v0}, Lcom/reandroid/dex/model/DexFile;->setSimpleName(Ljava/lang/String;)V

    if-eqz v1, :cond_1

    .line 328
    invoke-virtual {v1, p1}, Lcom/reandroid/dex/dexopt/DexProfileData;->update(Lcom/reandroid/dex/model/DexFile;)V

    :cond_1
    if-eqz p0, :cond_2

    .line 331
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/dexopt/ProfileMetadata;->update(Lcom/reandroid/dex/model/DexFile;)V

    .line 333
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

    .line 175
    invoke-virtual {p1}, Lcom/reandroid/archive/InputSource;->getAlias()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/dexopt/ProfileDirectory;->getProfile(Ljava/lang/String;)Lcom/reandroid/dex/dexopt/DexProfileData;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 177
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

    .line 169
    invoke-virtual {p0}, Lcom/reandroid/dex/dexopt/ProfileDirectory;->getProfileFile()Lcom/reandroid/dex/dexopt/ProfileDataFile;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 171
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/dexopt/ProfileDataFile;->updateFileChecksum(Ljava/io/File;)V

    :cond_0
    return-void
.end method

.method public writeTo(Lcom/reandroid/archive/ZipEntryMap;)V
    .locals 3

    .line 153
    invoke-virtual {p0}, Lcom/reandroid/dex/dexopt/ProfileDirectory;->getProfileFile()Lcom/reandroid/dex/dexopt/ProfileDataFile;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 155
    new-instance v1, Lcom/reandroid/archive/ByteInputSource;

    invoke-virtual {v0}, Lcom/reandroid/dex/dexopt/ProfileFile;->getBytes()[B

    move-result-object v0

    sget-object v2, Lcom/reandroid/dex/dexopt/ProfileFile;->PATH_PROF:Ljava/lang/String;

    invoke-direct {v1, v0, v2}, Lcom/reandroid/archive/ByteInputSource;-><init>([BLjava/lang/String;)V

    invoke-virtual {p1, v1}, Lcom/reandroid/archive/ZipEntryMap;->add(Lcom/reandroid/archive/InputSource;)V

    .line 157
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/dex/dexopt/ProfileDirectory;->getMetadataFile()Lcom/reandroid/dex/dexopt/ProfileMetadataFile;

    move-result-object p0

    if-eqz p0, :cond_1

    .line 159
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

    .line 143
    invoke-virtual {p0}, Lcom/reandroid/dex/dexopt/ProfileDirectory;->getProfileFile()Lcom/reandroid/dex/dexopt/ProfileDataFile;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 145
    new-instance v1, Ljava/io/File;

    sget-object v2, Lcom/reandroid/dex/dexopt/ProfileFile;->NAME_PROF:Ljava/lang/String;

    invoke-direct {v1, p1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Lcom/reandroid/dex/dexopt/ProfileFile;->write(Ljava/io/File;)V

    .line 147
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/dex/dexopt/ProfileDirectory;->getMetadataFile()Lcom/reandroid/dex/dexopt/ProfileMetadataFile;

    move-result-object p0

    if-eqz p0, :cond_1

    .line 149
    new-instance v0, Ljava/io/File;

    sget-object v1, Lcom/reandroid/dex/dexopt/ProfileFile;->NAME_PROFM:Ljava/lang/String;

    invoke-direct {v0, p1, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/dexopt/ProfileFile;->write(Ljava/io/File;)V

    :cond_1
    return-void
.end method
