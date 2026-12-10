.class public Lcom/reandroid/apk/UncompressedFiles;
.super Ljava/lang/Object;
.source "UncompressedFiles.java"

# interfaces
.implements Lcom/reandroid/json/JSONConvert;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/reandroid/json/JSONConvert<",
        "Lcom/reandroid/json/JSONObject;",
        ">;"
    }
.end annotation


# static fields
.field public static COMMON_EXTENSIONS:[Ljava/lang/String; = null

.field public static final JSON_FILE:Ljava/lang/String; = "uncompressed-files.json"

.field public static final NAME_extensions:Ljava/lang/String; = "extensions"

.field public static final NAME_paths:Ljava/lang/String; = "paths"


# instance fields
.field private final mExtensionList:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final mPathList:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private mResRawDir:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    const/4 v0, 0x6

    .line 225
    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, ".png"

    aput-object v2, v0, v1

    const/4 v1, 0x1

    const-string v2, ".jpg"

    aput-object v2, v0, v1

    const/4 v1, 0x2

    const-string v2, ".mp3"

    aput-object v2, v0, v1

    const/4 v1, 0x3

    const-string v2, ".mp4"

    aput-object v2, v0, v1

    const/4 v1, 0x4

    const-string v2, ".wav"

    aput-object v2, v0, v1

    const/4 v1, 0x5

    const-string v2, ".webp"

    aput-object v2, v0, v1

    sput-object v0, Lcom/reandroid/apk/UncompressedFiles;->COMMON_EXTENSIONS:[Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 35
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 36
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lcom/reandroid/apk/UncompressedFiles;->mPathList:Ljava/util/Set;

    .line 37
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lcom/reandroid/apk/UncompressedFiles;->mExtensionList:Ljava/util/Set;

    return-void
.end method

.method private static getExtension(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 206
    invoke-static {p0}, Lcom/reandroid/apk/UncompressedFiles;->sanitizePath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return-object v0

    :cond_0
    const/16 v1, 0x2f

    .line 210
    invoke-virtual {p0, v1}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v1

    if-lez v1, :cond_1

    add-int/lit8 v1, v1, 0x1

    .line 213
    invoke-virtual {p0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    :cond_1
    const/16 v1, 0x2e

    .line 215
    invoke-virtual {p0, v1}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v1

    if-lez v1, :cond_2

    .line 217
    invoke-virtual {p0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_2
    return-object v0
.end method

.method private isResRawDir(Ljava/lang/String;)Z
    .locals 1

    .line 62
    iget-object p0, p0, Lcom/reandroid/apk/UncompressedFiles;->mResRawDir:Ljava/lang/String;

    if-eqz p0, :cond_0

    .line 63
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    if-eqz v0, :cond_0

    .line 66
    invoke-virtual {p1, p0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p0

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method private static sanitizePath(Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    const/4 v0, 0x0

    if-eqz p0, :cond_2

    .line 193
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    if-eqz v1, :cond_2

    .line 196
    sget-char v1, Ljava/io/File;->separatorChar:C

    const/16 v2, 0x2f

    invoke-virtual {p0, v1, v2}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 197
    :goto_0
    const-string v1, "/"

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v1, 0x1

    .line 198
    invoke-virtual {p0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    goto :goto_0

    .line 200
    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_1

    return-object v0

    :cond_1
    return-object p0

    :cond_2
    return-object v0
.end method


# virtual methods
.method public addCommonExtensions()V
    .locals 4

    .line 125
    sget-object v0, Lcom/reandroid/apk/UncompressedFiles;->COMMON_EXTENSIONS:[Ljava/lang/String;

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_0

    aget-object v3, v0, v2

    .line 126
    invoke-virtual {p0, v3}, Lcom/reandroid/apk/UncompressedFiles;->addExtension(Ljava/lang/String;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public addExtension(Ljava/lang/String;)V
    .locals 1

    if-eqz p1, :cond_0

    .line 130
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-eqz v0, :cond_0

    .line 133
    iget-object p0, p0, Lcom/reandroid/apk/UncompressedFiles;->mExtensionList:Ljava/util/Set;

    invoke-interface {p0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    :cond_0
    return-void
.end method

.method public addPath(Lcom/reandroid/archive/InputSource;)V
    .locals 1

    .line 93
    invoke-virtual {p1}, Lcom/reandroid/archive/InputSource;->isUncompressed()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 96
    :cond_0
    invoke-virtual {p1}, Lcom/reandroid/archive/InputSource;->getAlias()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/apk/UncompressedFiles;->addPath(Ljava/lang/String;)V

    return-void
.end method

.method public addPath(Lcom/reandroid/archive/ZipEntryMap;)V
    .locals 3

    .line 88
    invoke-virtual {p1}, Lcom/reandroid/archive/ZipEntryMap;->toArray()[Lcom/reandroid/archive/InputSource;

    move-result-object p1

    array-length v0, p1

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_0

    aget-object v2, p1, v1

    .line 89
    invoke-virtual {p0, v2}, Lcom/reandroid/apk/UncompressedFiles;->addPath(Lcom/reandroid/archive/InputSource;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public addPath(Ljava/lang/String;)V
    .locals 0

    .line 99
    invoke-static {p1}, Lcom/reandroid/apk/UncompressedFiles;->sanitizePath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_0

    return-void

    .line 103
    :cond_0
    iget-object p0, p0, Lcom/reandroid/apk/UncompressedFiles;->mPathList:Ljava/util/Set;

    invoke-interface {p0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public apply(Lcom/reandroid/archive/InputSource;)V
    .locals 1

    .line 48
    invoke-virtual {p1}, Lcom/reandroid/archive/InputSource;->getAlias()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/reandroid/apk/UncompressedFiles;->isUncompressed(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 49
    invoke-virtual {p1}, Lcom/reandroid/archive/InputSource;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/reandroid/apk/UncompressedFiles;->isUncompressed(Ljava/lang/String;)Z

    move-result p0

    if-nez p0, :cond_0

    const/4 p0, 0x0

    goto :goto_0

    :cond_0
    const/4 p0, 0x1

    .line 48
    :goto_0
    invoke-virtual {p1, p0}, Lcom/reandroid/archive/InputSource;->setUncompressed(Z)V

    return-void
.end method

.method public apply(Lcom/reandroid/archive/ZipEntryMap;)V
    .locals 3

    .line 43
    invoke-virtual {p1}, Lcom/reandroid/archive/ZipEntryMap;->toArray()[Lcom/reandroid/archive/InputSource;

    move-result-object p1

    array-length v0, p1

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_0

    aget-object v2, p1, v1

    .line 44
    invoke-virtual {p0, v2}, Lcom/reandroid/apk/UncompressedFiles;->apply(Lcom/reandroid/archive/InputSource;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public clearExtensions()V
    .locals 0

    .line 139
    iget-object p0, p0, Lcom/reandroid/apk/UncompressedFiles;->mExtensionList:Ljava/util/Set;

    invoke-interface {p0}, Ljava/util/Set;->clear()V

    return-void
.end method

.method public clearPaths()V
    .locals 0

    .line 136
    iget-object p0, p0, Lcom/reandroid/apk/UncompressedFiles;->mPathList:Ljava/util/Set;

    invoke-interface {p0}, Ljava/util/Set;->clear()V

    return-void
.end method

.method public containsExtension(Ljava/lang/String;)Z
    .locals 3

    if-nez p1, :cond_0

    const/4 p0, 0x0

    return p0

    .line 72
    :cond_0
    iget-object v0, p0, Lcom/reandroid/apk/UncompressedFiles;->mExtensionList:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_1

    return v1

    .line 75
    :cond_1
    const-string v0, "."

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    .line 78
    iget-object p0, p0, Lcom/reandroid/apk/UncompressedFiles;->mExtensionList:Ljava/util/Set;

    if-nez v2, :cond_2

    .line 76
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-interface {p0, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p0

    return p0

    .line 78
    :cond_2
    invoke-virtual {p1, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    invoke-interface {p0, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public containsPath(Ljava/lang/String;)Z
    .locals 0

    .line 81
    invoke-static {p1}, Lcom/reandroid/apk/UncompressedFiles;->sanitizePath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_0

    const/4 p0, 0x0

    return p0

    .line 85
    :cond_0
    iget-object p0, p0, Lcom/reandroid/apk/UncompressedFiles;->mPathList:Ljava/util/Set;

    invoke-interface {p0, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public bridge synthetic fromJson(Lcom/reandroid/json/JSONItem;)V
    .locals 0

    .line 31
    check-cast p1, Lcom/reandroid/json/JSONObject;

    invoke-virtual {p0, p1}, Lcom/reandroid/apk/UncompressedFiles;->fromJson(Lcom/reandroid/json/JSONObject;)V

    return-void
.end method

.method public fromJson(Lcom/reandroid/json/JSONObject;)V
    .locals 5

    .line 154
    invoke-virtual {p0}, Lcom/reandroid/apk/UncompressedFiles;->clearExtensions()V

    .line 155
    invoke-virtual {p0}, Lcom/reandroid/apk/UncompressedFiles;->clearPaths()V

    if-eqz p1, :cond_1

    .line 159
    const-string v0, "extensions"

    invoke-virtual {p1, v0}, Lcom/reandroid/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lcom/reandroid/json/JSONArray;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 161
    invoke-virtual {v0}, Lcom/reandroid/json/JSONArray;->length()I

    move-result v2

    move v3, v1

    :goto_0
    if-ge v3, v2, :cond_0

    .line 163
    invoke-virtual {v0, v3}, Lcom/reandroid/json/JSONArray;->getString(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0, v4}, Lcom/reandroid/apk/UncompressedFiles;->addExtension(Ljava/lang/String;)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 166
    :cond_0
    const-string v0, "paths"

    invoke-virtual {p1, v0}, Lcom/reandroid/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lcom/reandroid/json/JSONArray;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 168
    invoke-virtual {p1}, Lcom/reandroid/json/JSONArray;->length()I

    move-result v0

    :goto_1
    if-ge v1, v0, :cond_1

    .line 170
    invoke-virtual {p1, v1}, Lcom/reandroid/json/JSONArray;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2}, Lcom/reandroid/apk/UncompressedFiles;->addPath(Ljava/lang/String;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    :cond_1
    return-void
.end method

.method public fromJson(Ljava/io/File;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 186
    invoke-virtual {p1}, Ljava/io/File;->isFile()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 189
    :cond_0
    new-instance v0, Lcom/reandroid/json/JSONObject;

    new-instance v1, Ljava/io/FileInputStream;

    invoke-direct {v1, p1}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    invoke-direct {v0, v1}, Lcom/reandroid/json/JSONObject;-><init>(Ljava/io/InputStream;)V

    .line 190
    invoke-virtual {p0, v0}, Lcom/reandroid/apk/UncompressedFiles;->fromJson(Lcom/reandroid/json/JSONObject;)V

    return-void
.end method

.method public isUncompressed(Ljava/lang/String;)Z
    .locals 1

    if-nez p1, :cond_0

    const/4 p0, 0x0

    return p0

    .line 55
    :cond_0
    invoke-virtual {p0, p1}, Lcom/reandroid/apk/UncompressedFiles;->containsPath(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    invoke-virtual {p0, p1}, Lcom/reandroid/apk/UncompressedFiles;->containsExtension(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    invoke-direct {p0, p1}, Lcom/reandroid/apk/UncompressedFiles;->isResRawDir(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 58
    invoke-static {p1}, Lcom/reandroid/apk/UncompressedFiles;->getExtension(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 59
    invoke-virtual {p0, p1}, Lcom/reandroid/apk/UncompressedFiles;->containsExtension(Ljava/lang/String;)Z

    move-result p0

    return p0

    :cond_1
    const/4 p0, 0x1

    return p0
.end method

.method public merge(Lcom/reandroid/apk/UncompressedFiles;)V
    .locals 2

    if-eqz p1, :cond_1

    if-eq p1, p0, :cond_1

    .line 178
    iget-object v0, p1, Lcom/reandroid/apk/UncompressedFiles;->mPathList:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 179
    invoke-virtual {p0, v1}, Lcom/reandroid/apk/UncompressedFiles;->addPath(Ljava/lang/String;)V

    goto :goto_0

    .line 181
    :cond_0
    iget-object p1, p1, Lcom/reandroid/apk/UncompressedFiles;->mExtensionList:Ljava/util/Set;

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_1
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 182
    invoke-virtual {p0, v0}, Lcom/reandroid/apk/UncompressedFiles;->addExtension(Ljava/lang/String;)V

    goto :goto_1

    :cond_1
    return-void
.end method

.method public removePath(Ljava/lang/String;)V
    .locals 0

    .line 106
    invoke-static {p1}, Lcom/reandroid/apk/UncompressedFiles;->sanitizePath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_0

    return-void

    .line 110
    :cond_0
    iget-object p0, p0, Lcom/reandroid/apk/UncompressedFiles;->mPathList:Ljava/util/Set;

    invoke-interface {p0, p1}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    return-void
.end method

.method public replacePath(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 113
    invoke-static {p1}, Lcom/reandroid/apk/UncompressedFiles;->sanitizePath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 114
    invoke-static {p2}, Lcom/reandroid/apk/UncompressedFiles;->sanitizePath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    if-eqz p1, :cond_0

    if-eqz p2, :cond_0

    .line 118
    iget-object v0, p0, Lcom/reandroid/apk/UncompressedFiles;->mPathList:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 121
    iget-object v0, p0, Lcom/reandroid/apk/UncompressedFiles;->mPathList:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    .line 122
    iget-object p0, p0, Lcom/reandroid/apk/UncompressedFiles;->mPathList:Ljava/util/Set;

    invoke-interface {p0, p2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    :cond_0
    return-void
.end method

.method public setResRawDir(Ljava/lang/String;)V
    .locals 0

    .line 40
    iput-object p1, p0, Lcom/reandroid/apk/UncompressedFiles;->mResRawDir:Ljava/lang/String;

    return-void
.end method

.method public bridge synthetic toJson()Lcom/reandroid/json/JSONItem;
    .locals 0

    .line 31
    invoke-virtual {p0}, Lcom/reandroid/apk/UncompressedFiles;->toJson()Lcom/reandroid/json/JSONObject;

    move-result-object p0

    return-object p0
.end method

.method public toJson()Lcom/reandroid/json/JSONObject;
    .locals 3

    .line 143
    new-instance v0, Lcom/reandroid/json/JSONObject;

    invoke-direct {v0}, Lcom/reandroid/json/JSONObject;-><init>()V

    .line 144
    new-instance v1, Lcom/reandroid/json/JSONArray;

    iget-object v2, p0, Lcom/reandroid/apk/UncompressedFiles;->mExtensionList:Ljava/util/Set;

    invoke-direct {v1, v2}, Lcom/reandroid/json/JSONArray;-><init>(Ljava/util/Collection;)V

    .line 145
    sget-object v2, Lcom/reandroid/utils/CompareUtil;->STRING_COMPARATOR:Ljava/util/Comparator;

    invoke-virtual {v1, v2}, Lcom/reandroid/json/JSONArray;->sort(Ljava/util/Comparator;)V

    .line 146
    const-string v2, "extensions"

    invoke-virtual {v0, v2, v1}, Lcom/reandroid/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lcom/reandroid/json/JSONObject;

    .line 147
    new-instance v1, Lcom/reandroid/json/JSONArray;

    iget-object p0, p0, Lcom/reandroid/apk/UncompressedFiles;->mPathList:Ljava/util/Set;

    invoke-direct {v1, p0}, Lcom/reandroid/json/JSONArray;-><init>(Ljava/util/Collection;)V

    .line 148
    sget-object p0, Lcom/reandroid/utils/CompareUtil;->STRING_COMPARATOR:Ljava/util/Comparator;

    invoke-virtual {v1, p0}, Lcom/reandroid/json/JSONArray;->sort(Ljava/util/Comparator;)V

    .line 149
    const-string p0, "paths"

    invoke-virtual {v0, p0, v1}, Lcom/reandroid/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lcom/reandroid/json/JSONObject;

    return-object v0
.end method
