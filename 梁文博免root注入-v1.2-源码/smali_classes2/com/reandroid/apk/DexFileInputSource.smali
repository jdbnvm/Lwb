.class public Lcom/reandroid/apk/DexFileInputSource;
.super Lcom/reandroid/archive/RenamedInputSource;

# interfaces
.implements Ljava/lang/Comparable;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/reandroid/archive/RenamedInputSource<",
        "Lcom/reandroid/archive/InputSource;",
        ">;",
        "Ljava/lang/Comparable<",
        "Lcom/reandroid/apk/DexFileInputSource;",
        ">;"
    }
.end annotation


# static fields
.field public static final DEX_DIRECTORY_NAME:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const-string v0, "dex"

    invoke-static {v0}, Lcom/reandroid/utils/ObjectsUtil;->of(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/reandroid/apk/DexFileInputSource;->DEX_DIRECTORY_NAME:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Lcom/reandroid/archive/InputSource;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/reandroid/archive/RenamedInputSource;-><init>(Ljava/lang/String;Lcom/reandroid/archive/InputSource;)V

    return-void
.end method

.method static getDexName(I)Ljava/lang/String;
    .locals 2

    if-nez p0, :cond_0

    const-string p0, "classes.dex"

    return-object p0

    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "classes"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, ".dex"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static isDexName(Ljava/lang/String;)Z
    .locals 0

    invoke-static {p0}, Lcom/reandroid/archive/InputSource;->getDexNumber(Ljava/lang/String;)I

    move-result p0

    if-ltz p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public static listDexFiles(Ljava/io/File;)Ljava/util/List;
    .locals 5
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

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {p0}, Ljava/io/File;->isDirectory()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-virtual {p0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object p0

    if-nez p0, :cond_1

    :cond_0
    return-object v0

    :cond_1
    array-length v1, p0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_3

    aget-object v3, p0, v2

    invoke-virtual {v3}, Ljava/io/File;->isFile()Z

    move-result v4

    if-eqz v4, :cond_2

    invoke-virtual {v3}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lcom/reandroid/apk/DexFileInputSource;->isDexName(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_2

    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_3
    invoke-static {v0}, Lcom/reandroid/apk/DexFileInputSource;->sortDexFiles(Ljava/util/List;)V

    return-object v0
.end method

.method public static sort(Ljava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/reandroid/apk/DexFileInputSource;",
            ">;)V"
        }
    .end annotation

    invoke-static {}, Lcom/reandroid/utils/CompareUtil;->getComparableComparator()Ljava/util/Comparator;

    move-result-object v0

    invoke-interface {p0, v0}, Ljava/util/List;->sort(Ljava/util/Comparator;)V

    return-void
.end method

.method public static sortDexFiles(Ljava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/io/File;",
            ">;)V"
        }
    .end annotation

    new-instance v0, Lcom/reandroid/apk/DexFileInputSource$1;

    invoke-direct {v0}, Lcom/reandroid/apk/DexFileInputSource$1;-><init>()V

    invoke-interface {p0, v0}, Ljava/util/List;->sort(Ljava/util/Comparator;)V

    return-void
.end method


# virtual methods
.method public compareTo(Lcom/reandroid/apk/DexFileInputSource;)I
    .locals 0

    invoke-virtual {p0}, Lcom/reandroid/apk/DexFileInputSource;->getDexNumber()I

    move-result p0

    invoke-virtual {p1}, Lcom/reandroid/apk/DexFileInputSource;->getDexNumber()I

    move-result p1

    invoke-static {p0, p1}, Ljava/lang/Integer;->compare(II)I

    move-result p0

    return p0
.end method

.method public bridge synthetic compareTo(Ljava/lang/Object;)I
    .locals 0

    check-cast p1, Lcom/reandroid/apk/DexFileInputSource;

    invoke-virtual {p0, p1}, Lcom/reandroid/apk/DexFileInputSource;->compareTo(Lcom/reandroid/apk/DexFileInputSource;)I

    move-result p0

    return p0
.end method

.method public getDexNumber()I
    .locals 0

    invoke-virtual {p0}, Lcom/reandroid/apk/DexFileInputSource;->getAlias()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/reandroid/archive/InputSource;->getDexNumber(Ljava/lang/String;)I

    move-result p0

    return p0
.end method
