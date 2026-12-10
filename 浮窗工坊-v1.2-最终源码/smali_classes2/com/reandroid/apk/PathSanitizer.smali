.class public Lcom/reandroid/apk/PathSanitizer;
.super Ljava/lang/Object;
.source "PathSanitizer.java"


# static fields
.field private static final MAX_NAME_LENGTH:I = 0x8c

.field private static final MAX_PATH_LENGTH:I = 0x1000


# instance fields
.field private apkLogger:Lcom/reandroid/apk/APKLogger;

.field private mCaseInsensitive:Z

.field private final mSanitizedPaths:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private mUniqueName:I

.field private resFileList:Ljava/util/Collection;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Collection<",
            "Lcom/reandroid/apk/ResFile;",
            ">;"
        }
    .end annotation
.end field

.field private final sanitizeResourceFiles:Z

.field private final sourceList:Ljava/util/Collection;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Collection<",
            "+",
            "Lcom/reandroid/archive/InputSource;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Ljava/util/Collection;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "+",
            "Lcom/reandroid/archive/InputSource;",
            ">;)V"
        }
    .end annotation

    const/4 v0, 0x0

    .line 40
    invoke-direct {p0, p1, v0}, Lcom/reandroid/apk/PathSanitizer;-><init>(Ljava/util/Collection;Z)V

    return-void
.end method

.method public constructor <init>(Ljava/util/Collection;Z)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "+",
            "Lcom/reandroid/archive/InputSource;",
            ">;Z)V"
        }
    .end annotation

    .line 33
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 34
    iput-object p1, p0, Lcom/reandroid/apk/PathSanitizer;->sourceList:Ljava/util/Collection;

    .line 35
    new-instance p1, Ljava/util/HashSet;

    invoke-direct {p1}, Ljava/util/HashSet;-><init>()V

    iput-object p1, p0, Lcom/reandroid/apk/PathSanitizer;->mSanitizedPaths:Ljava/util/Set;

    .line 36
    iput-boolean p2, p0, Lcom/reandroid/apk/PathSanitizer;->sanitizeResourceFiles:Z

    .line 37
    sget-boolean p1, Lcom/reandroid/identifiers/Identifier;->CASE_INSENSITIVE_FS:Z

    iput-boolean p1, p0, Lcom/reandroid/apk/PathSanitizer;->mCaseInsensitive:Z

    return-void
.end method

.method private static appendPathName(Ljava/lang/StringBuilder;Ljava/lang/String;)V
    .locals 1

    .line 201
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->length()I

    move-result v0

    if-lez v0, :cond_0

    const/16 v0, 0x2f

    .line 202
    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 204
    :cond_0
    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    return-void
.end method

.method public static create(Lcom/reandroid/apk/ApkModule;)Lcom/reandroid/apk/PathSanitizer;
    .locals 2

    .line 296
    new-instance v0, Lcom/reandroid/apk/PathSanitizer;

    .line 297
    invoke-virtual {p0}, Lcom/reandroid/apk/ApkModule;->getZipEntryMap()Lcom/reandroid/archive/ZipEntryMap;

    move-result-object v1

    invoke-virtual {v1}, Lcom/reandroid/archive/ZipEntryMap;->listInputSources()Ljava/util/List;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/reandroid/apk/PathSanitizer;-><init>(Ljava/util/Collection;)V

    .line 298
    invoke-virtual {p0}, Lcom/reandroid/apk/ApkModule;->getApkLogger()Lcom/reandroid/apk/APKLogger;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/reandroid/apk/PathSanitizer;->setApkLogger(Lcom/reandroid/apk/APKLogger;)V

    .line 299
    invoke-virtual {p0}, Lcom/reandroid/apk/ApkModule;->listResFiles()Ljava/util/List;

    move-result-object p0

    invoke-virtual {v0, p0}, Lcom/reandroid/apk/PathSanitizer;->setResourceFileList(Ljava/util/Collection;)V

    return-object v0
.end method

.method private static createUniqueName(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 207
    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result p0

    .line 208
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "alias_"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p0}, Lcom/reandroid/utils/HexUtil;->toHexNoPrefix8(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private getLogTag()Ljava/lang/String;
    .locals 0

    .line 185
    const-string p0, "[SANITIZE]: "

    return-object p0
.end method

.method private static isGoodFileNameChar(C)Z
    .locals 1

    const/16 v0, 0x5f

    if-eq p0, v0, :cond_3

    const/16 v0, 0x30

    if-lt p0, v0, :cond_0

    const/16 v0, 0x39

    if-le p0, v0, :cond_3

    :cond_0
    const/16 v0, 0x41

    if-lt p0, v0, :cond_1

    const/16 v0, 0x5a

    if-le p0, v0, :cond_3

    :cond_1
    const/16 v0, 0x61

    if-lt p0, v0, :cond_2

    const/16 v0, 0x7a

    if-le p0, v0, :cond_3

    :cond_2
    const/4 p0, 0x0

    return p0

    :cond_3
    const/4 p0, 0x1

    return p0
.end method

.method private static isGoodFileNameSymbol(C)Z
    .locals 1

    const/16 v0, 0x2e

    if-eq p0, v0, :cond_0

    const/16 v0, 0x2b

    if-eq p0, v0, :cond_0

    const/16 v0, 0x2d

    if-eq p0, v0, :cond_0

    const/16 v0, 0x23

    if-eq p0, v0, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    const/4 p0, 0x1

    return p0
.end method

.method private static isGoodSimpleName(Ljava/lang/String;Z)Z
    .locals 8

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    .line 214
    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    if-eqz v1, :cond_7

    const/16 v2, 0x8c

    if-ge v1, v2, :cond_7

    move v2, v0

    move v3, v2

    move v4, v3

    :goto_0
    const/4 v5, 0x1

    if-ge v2, v1, :cond_6

    .line 221
    invoke-virtual {p0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v6

    if-eqz p1, :cond_2

    const/16 v7, 0x20

    if-ne v6, v7, :cond_2

    if-nez v3, :cond_1

    if-eqz v2, :cond_1

    add-int/lit8 v3, v1, -0x1

    if-eq v2, v3, :cond_1

    move v3, v5

    goto :goto_1

    :cond_1
    return v0

    .line 230
    :cond_2
    invoke-static {v6}, Lcom/reandroid/apk/PathSanitizer;->isGoodFileNameChar(C)Z

    move-result v3

    if-eqz v3, :cond_3

    move v3, v0

    move v4, v3

    goto :goto_1

    .line 234
    :cond_3
    invoke-static {v6}, Lcom/reandroid/apk/PathSanitizer;->isGoodFileNameSymbol(C)Z

    move-result v3

    if-eqz v3, :cond_5

    if-eqz v4, :cond_4

    return v0

    :cond_4
    move v3, v0

    move v4, v5

    :goto_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_5
    return v0

    :cond_6
    return v5

    :cond_7
    return v0
.end method

.method private sanitize(Lcom/reandroid/archive/InputSource;IZ)Ljava/lang/String;
    .locals 3

    .line 126
    invoke-virtual {p1}, Lcom/reandroid/archive/InputSource;->getName()Ljava/lang/String;

    move-result-object v0

    .line 127
    iget-object v1, p0, Lcom/reandroid/apk/PathSanitizer;->mSanitizedPaths:Ljava/util/Set;

    invoke-interface {v1, v0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    return-object v2

    .line 130
    :cond_0
    iget-object v1, p0, Lcom/reandroid/apk/PathSanitizer;->mSanitizedPaths:Ljava/util/Set;

    invoke-interface {v1, v0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 131
    invoke-virtual {p1}, Lcom/reandroid/archive/InputSource;->getAlias()Ljava/lang/String;

    move-result-object v0

    .line 132
    invoke-direct {p0, v0}, Lcom/reandroid/apk/PathSanitizer;->shouldIgnore(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    return-object v2

    .line 135
    :cond_1
    invoke-direct {p0, v0, p2, p3}, Lcom/reandroid/apk/PathSanitizer;->sanitize(Ljava/lang/String;IZ)Ljava/lang/String;

    move-result-object p2

    .line 136
    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_2

    return-object v2

    .line 139
    :cond_2
    invoke-virtual {p1, p2}, Lcom/reandroid/archive/InputSource;->setAlias(Ljava/lang/String;)V

    .line 140
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result p1

    const/16 p3, 0x14

    if-le p1, p3, :cond_3

    .line 141
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v1, ".. "

    invoke-direct {p1, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    sub-int/2addr v1, p3

    invoke-virtual {v0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 143
    :cond_3
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p3, "\'"

    invoke-direct {p1, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "\' -> \'"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/apk/PathSanitizer;->logVerbose(Ljava/lang/String;)V

    return-object p2
.end method

.method private sanitize(Ljava/lang/String;IZ)Ljava/lang/String;
    .locals 8

    .line 148
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const/16 v0, 0x2f

    .line 150
    invoke-static {p1, v0}, Lcom/reandroid/utils/StringsUtil;->split(Ljava/lang/String;C)[Ljava/lang/String;

    move-result-object v0

    .line 154
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    const/16 v2, 0x1000

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-lt v1, v2, :cond_0

    move v1, v3

    goto :goto_0

    :cond_0
    move v1, v4

    .line 155
    :goto_0
    array-length v2, v0

    move v5, v4

    :goto_1
    if-ge v4, v2, :cond_6

    .line 157
    aget-object v6, v0, v4

    if-nez v4, :cond_1

    .line 159
    const-string v5, "assets"

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    .line 161
    :cond_1
    invoke-static {v6, v5}, Lcom/reandroid/apk/PathSanitizer;->isGoodSimpleName(Ljava/lang/String;Z)Z

    move-result v7

    if-eqz v7, :cond_5

    if-eqz v1, :cond_2

    if-ge v4, p2, :cond_5

    :cond_2
    if-eqz p3, :cond_4

    add-int/lit8 v7, p2, -0x1

    if-lt v4, v7, :cond_4

    sub-int/2addr v2, v3

    if-ge v4, v2, :cond_3

    .line 168
    invoke-static {p1}, Lcom/reandroid/apk/PathSanitizer;->createUniqueName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 170
    :cond_3
    invoke-static {p0, v6}, Lcom/reandroid/apk/PathSanitizer;->appendPathName(Ljava/lang/StringBuilder;Ljava/lang/String;)V

    goto :goto_2

    .line 173
    :cond_4
    invoke-static {p0, v6}, Lcom/reandroid/apk/PathSanitizer;->appendPathName(Ljava/lang/StringBuilder;Ljava/lang/String;)V

    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    .line 162
    :cond_5
    invoke-static {p1}, Lcom/reandroid/apk/PathSanitizer;->createUniqueName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 163
    invoke-static {p0, p1}, Lcom/reandroid/apk/PathSanitizer;->appendPathName(Ljava/lang/StringBuilder;Ljava/lang/String;)V

    .line 175
    :cond_6
    :goto_2
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private sanitize(Lcom/reandroid/apk/ResFile;)V
    .locals 3

    .line 118
    invoke-virtual {p1}, Lcom/reandroid/apk/ResFile;->getInputSource()Lcom/reandroid/archive/InputSource;

    move-result-object v0

    const/4 v1, 0x3

    const/4 v2, 0x1

    .line 119
    invoke-direct {p0, v0, v1, v2}, Lcom/reandroid/apk/PathSanitizer;->sanitize(Lcom/reandroid/archive/InputSource;IZ)Ljava/lang/String;

    move-result-object p0

    if-nez p0, :cond_0

    return-void

    .line 123
    :cond_0
    invoke-virtual {p1, p0}, Lcom/reandroid/apk/ResFile;->setFilePath(Ljava/lang/String;)V

    return-void
.end method

.method private sanitizeCaseInsensitiveOs()V
    .locals 5

    .line 62
    sget-boolean v0, Lcom/reandroid/identifiers/Identifier;->CASE_INSENSITIVE_FS:Z

    if-eqz v0, :cond_1

    .line 65
    const-string v0, "[WIN/MAC] Checking duplicate case insensitive paths ..."

    invoke-virtual {p0, v0}, Lcom/reandroid/apk/PathSanitizer;->logMessage(Ljava/lang/String;)V

    const/4 v0, 0x0

    .line 66
    iput v0, p0, Lcom/reandroid/apk/PathSanitizer;->mUniqueName:I

    .line 67
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 68
    iget-object v1, p0, Lcom/reandroid/apk/PathSanitizer;->sourceList:Ljava/util/Collection;

    invoke-interface {v1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/reandroid/archive/InputSource;

    .line 69
    invoke-virtual {v2}, Lcom/reandroid/archive/InputSource;->getAlias()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v3

    .line 70
    invoke-interface {v0, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/reandroid/archive/InputSource;

    if-nez v4, :cond_0

    .line 72
    invoke-interface {v0, v3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    .line 75
    :cond_0
    invoke-direct {p0, v2}, Lcom/reandroid/apk/PathSanitizer;->sanitizeCaseInsensitiveOs(Lcom/reandroid/archive/InputSource;)V

    .line 76
    invoke-direct {p0, v4}, Lcom/reandroid/apk/PathSanitizer;->sanitizeCaseInsensitiveOs(Lcom/reandroid/archive/InputSource;)V

    .line 77
    invoke-interface {v0, v3}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    :cond_1
    return-void
.end method

.method private sanitizeCaseInsensitiveOs(Lcom/reandroid/archive/InputSource;)V
    .locals 5

    .line 81
    invoke-virtual {p1}, Lcom/reandroid/archive/InputSource;->getAlias()Ljava/lang/String;

    move-result-object v0

    .line 82
    iget v1, p0, Lcom/reandroid/apk/PathSanitizer;->mUniqueName:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Lcom/reandroid/apk/PathSanitizer;->mUniqueName:I

    .line 83
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget v2, p0, Lcom/reandroid/apk/PathSanitizer;->mUniqueName:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/reandroid/apk/PathSanitizer;->createUniqueName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/16 v2, 0x2f

    .line 85
    invoke-virtual {v0, v2}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v2

    if-lez v2, :cond_0

    .line 87
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v4, 0x0

    invoke-virtual {v0, v4, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "/"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 91
    :cond_0
    invoke-virtual {p1, v1}, Lcom/reandroid/archive/InputSource;->setAlias(Ljava/lang/String;)V

    .line 92
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v2, "\'"

    invoke-direct {p1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "\' -> \'"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 93
    iget v0, p0, Lcom/reandroid/apk/PathSanitizer;->mUniqueName:I

    const/16 v1, 0xa

    if-ge v0, v1, :cond_1

    .line 94
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Case sensitive path renamed: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/apk/PathSanitizer;->logMessage(Ljava/lang/String;)V

    return-void

    .line 96
    :cond_1
    invoke-virtual {p0, p1}, Lcom/reandroid/apk/PathSanitizer;->logVerbose(Ljava/lang/String;)V

    return-void
.end method

.method private sanitizeResFiles()V
    .locals 4

    .line 100
    iget-object v0, p0, Lcom/reandroid/apk/PathSanitizer;->resFileList:Ljava/util/Collection;

    if-eqz v0, :cond_2

    .line 104
    iget-boolean v1, p0, Lcom/reandroid/apk/PathSanitizer;->sanitizeResourceFiles:Z

    .line 105
    iget-object v2, p0, Lcom/reandroid/apk/PathSanitizer;->mSanitizedPaths:Ljava/util/Set;

    if-eqz v1, :cond_0

    .line 107
    const-string v3, "Sanitizing resource files ..."

    invoke-virtual {p0, v3}, Lcom/reandroid/apk/PathSanitizer;->logMessage(Ljava/lang/String;)V

    .line 109
    :cond_0
    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/reandroid/apk/ResFile;

    if-eqz v1, :cond_1

    .line 111
    invoke-direct {p0, v3}, Lcom/reandroid/apk/PathSanitizer;->sanitize(Lcom/reandroid/apk/ResFile;)V

    goto :goto_0

    .line 113
    :cond_1
    invoke-virtual {v3}, Lcom/reandroid/apk/ResFile;->getFilePath()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_2
    return-void
.end method

.method public static sanitizeSimpleName(Ljava/lang/String;)Ljava/lang/String;
    .locals 10

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return-object v0

    .line 253
    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    .line 254
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    const/4 v3, 0x0

    const/4 v4, 0x1

    move v5, v3

    move v6, v5

    move v7, v4

    :goto_0
    if-ge v5, v1, :cond_4

    const/16 v8, 0x8c

    if-ge v6, v8, :cond_4

    .line 259
    invoke-virtual {p0, v5}, Ljava/lang/String;->charAt(I)C

    move-result v8

    .line 260
    invoke-static {v8}, Lcom/reandroid/apk/PathSanitizer;->isGoodFileNameSymbol(C)Z

    move-result v9

    if-eqz v9, :cond_1

    if-nez v7, :cond_2

    .line 262
    invoke-virtual {v2, v8}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    add-int/lit8 v6, v6, 0x1

    goto :goto_1

    .line 268
    :cond_1
    invoke-static {v8}, Lcom/reandroid/apk/PathSanitizer;->isGoodFileNameChar(C)Z

    move-result v7

    if-nez v7, :cond_3

    :cond_2
    :goto_1
    move v7, v4

    goto :goto_2

    .line 272
    :cond_3
    invoke-virtual {v2, v8}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    add-int/lit8 v6, v6, 0x1

    move v7, v3

    :goto_2
    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    :cond_4
    if-nez v6, :cond_5

    return-object v0

    .line 279
    :cond_5
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private shouldIgnore(Ljava/lang/String;)Z
    .locals 0

    .line 178
    const-string p0, "lib/"

    invoke-virtual {p1, p0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_0

    const-string p0, ".so"

    invoke-virtual {p1, p0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method


# virtual methods
.method public isCaseInsensitive()Z
    .locals 0

    .line 56
    iget-boolean p0, p0, Lcom/reandroid/apk/PathSanitizer;->mCaseInsensitive:Z

    return p0
.end method

.method logMessage(Ljava/lang/String;)V
    .locals 2

    .line 188
    iget-object v0, p0, Lcom/reandroid/apk/PathSanitizer;->apkLogger:Lcom/reandroid/apk/APKLogger;

    if-eqz v0, :cond_0

    .line 190
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-direct {p0}, Lcom/reandroid/apk/PathSanitizer;->getLogTag()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-interface {v0, p0}, Lcom/reandroid/apk/APKLogger;->logMessage(Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method logVerbose(Ljava/lang/String;)V
    .locals 2

    .line 194
    iget-object v0, p0, Lcom/reandroid/apk/PathSanitizer;->apkLogger:Lcom/reandroid/apk/APKLogger;

    if-eqz v0, :cond_0

    .line 196
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-direct {p0}, Lcom/reandroid/apk/PathSanitizer;->getLogTag()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-interface {v0, p0}, Lcom/reandroid/apk/APKLogger;->logVerbose(Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public sanitize()V
    .locals 4

    .line 43
    iget-object v0, p0, Lcom/reandroid/apk/PathSanitizer;->mSanitizedPaths:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->clear()V

    .line 44
    const-string v0, "Sanitizing paths ..."

    invoke-virtual {p0, v0}, Lcom/reandroid/apk/PathSanitizer;->logMessage(Ljava/lang/String;)V

    .line 45
    invoke-direct {p0}, Lcom/reandroid/apk/PathSanitizer;->sanitizeCaseInsensitiveOs()V

    .line 46
    invoke-direct {p0}, Lcom/reandroid/apk/PathSanitizer;->sanitizeResFiles()V

    .line 47
    iget-object v0, p0, Lcom/reandroid/apk/PathSanitizer;->sourceList:Ljava/util/Collection;

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/reandroid/archive/InputSource;

    const/4 v2, 0x1

    const/4 v3, 0x0

    .line 48
    invoke-direct {p0, v1, v2, v3}, Lcom/reandroid/apk/PathSanitizer;->sanitize(Lcom/reandroid/archive/InputSource;IZ)Ljava/lang/String;

    goto :goto_0

    :cond_0
    return-void
.end method

.method public setApkLogger(Lcom/reandroid/apk/APKLogger;)V
    .locals 0

    .line 182
    iput-object p1, p0, Lcom/reandroid/apk/PathSanitizer;->apkLogger:Lcom/reandroid/apk/APKLogger;

    return-void
.end method

.method public setCaseInsensitive(Z)V
    .locals 0

    .line 59
    iput-boolean p1, p0, Lcom/reandroid/apk/PathSanitizer;->mCaseInsensitive:Z

    return-void
.end method

.method public setResourceFileList(Ljava/util/Collection;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "Lcom/reandroid/apk/ResFile;",
            ">;)V"
        }
    .end annotation

    .line 52
    iput-object p1, p0, Lcom/reandroid/apk/PathSanitizer;->resFileList:Ljava/util/Collection;

    return-void
.end method
