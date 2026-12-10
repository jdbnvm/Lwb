.class public abstract Lcom/reandroid/dex/key/KeyList;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/reandroid/dex/key/Key;
.implements Ljava/lang/Iterable;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T::",
        "Lcom/reandroid/dex/key/Key;",
        ">",
        "Ljava/lang/Object;",
        "Lcom/reandroid/dex/key/Key;",
        "Ljava/lang/Iterable<",
        "TT;>;"
    }
.end annotation


# static fields
.field static final EMPTY_ARRAY:[Lcom/reandroid/dex/key/Key;


# instance fields
.field private final elements:[Lcom/reandroid/dex/key/Key;

.field private mHash:I

.field private final sortedElements:[Lcom/reandroid/dex/key/Key;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const/4 v0, 0x0

    new-array v0, v0, [Lcom/reandroid/dex/key/Key;

    sput-object v0, Lcom/reandroid/dex/key/KeyList;->EMPTY_ARRAY:[Lcom/reandroid/dex/key/Key;

    return-void
.end method

.method public constructor <init>([Lcom/reandroid/dex/key/Key;)V
    .locals 1

    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Lcom/reandroid/dex/key/KeyList;-><init>([Lcom/reandroid/dex/key/Key;Z)V

    return-void
.end method

.method public constructor <init>([Lcom/reandroid/dex/key/Key;Z)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/reandroid/dex/key/KeyList;->elements:[Lcom/reandroid/dex/key/Key;

    if-eqz p2, :cond_0

    invoke-static {p1}, Lcom/reandroid/dex/key/KeyList;->sortElements([Lcom/reandroid/dex/key/Key;)[Lcom/reandroid/dex/key/Key;

    move-result-object p1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    iput-object p1, p0, Lcom/reandroid/dex/key/KeyList;->sortedElements:[Lcom/reandroid/dex/key/Key;

    return-void
.end method

.method public static equalsIgnoreEmpty(Lcom/reandroid/dex/key/KeyList;Lcom/reandroid/dex/key/KeyList;)Z
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T1::",
            "Lcom/reandroid/dex/key/Key;",
            ">(",
            "Lcom/reandroid/dex/key/KeyList<",
            "TT1;>;",
            "Lcom/reandroid/dex/key/KeyList<",
            "TT1;>;)Z"
        }
    .end annotation

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    if-eqz p0, :cond_2

    invoke-virtual {p0}, Lcom/reandroid/dex/key/KeyList;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_2

    if-eqz p1, :cond_1

    invoke-virtual {p1}, Lcom/reandroid/dex/key/KeyList;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/key/KeyList;->equalsElements(Lcom/reandroid/dex/key/KeyList;)Z

    move-result p0

    return p0

    :cond_1
    invoke-virtual {p0}, Lcom/reandroid/dex/key/KeyList;->isEmpty()Z

    move-result p0

    return p0

    :cond_2
    if-eqz p1, :cond_3

    invoke-virtual {p1}, Lcom/reandroid/dex/key/KeyList;->isEmpty()Z

    move-result p0

    if-nez p0, :cond_3

    const/4 p0, 0x0

    return p0

    :cond_3
    return v0
.end method

.method private getSortedElements()[Lcom/reandroid/dex/key/Key;
    .locals 1

    iget-object v0, p0, Lcom/reandroid/dex/key/KeyList;->sortedElements:[Lcom/reandroid/dex/key/Key;

    if-nez v0, :cond_0

    iget-object p0, p0, Lcom/reandroid/dex/key/KeyList;->elements:[Lcom/reandroid/dex/key/Key;

    return-object p0

    :cond_0
    return-object v0
.end method

.method private newArray(I)[Lcom/reandroid/dex/key/Key;
    .locals 0

    if-nez p1, :cond_0

    sget-object p0, Lcom/reandroid/dex/key/KeyList;->EMPTY_ARRAY:[Lcom/reandroid/dex/key/Key;

    return-object p0

    :cond_0
    new-array p0, p1, [Lcom/reandroid/dex/key/Key;

    return-object p0
.end method

.method static removeNulls([Lcom/reandroid/dex/key/Key;)[Lcom/reandroid/dex/key/Key;
    .locals 5

    if-eqz p0, :cond_6

    array-length v0, p0

    if-eqz v0, :cond_6

    array-length v0, p0

    const/4 v1, 0x0

    move v2, v1

    move v3, v2

    :goto_0
    if-ge v2, v0, :cond_1

    aget-object v4, p0, v2

    if-eqz v4, :cond_0

    add-int/lit8 v3, v3, 0x1

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    if-ne v3, v0, :cond_2

    return-object p0

    :cond_2
    if-nez v3, :cond_3

    sget-object p0, Lcom/reandroid/dex/key/KeyList;->EMPTY_ARRAY:[Lcom/reandroid/dex/key/Key;

    return-object p0

    :cond_3
    new-array v2, v3, [Lcom/reandroid/dex/key/Key;

    move v3, v1

    :goto_1
    if-ge v1, v0, :cond_5

    aget-object v4, p0, v1

    if-eqz v4, :cond_4

    aput-object v4, v2, v3

    add-int/lit8 v3, v3, 0x1

    :cond_4
    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    :cond_5
    return-object v2

    :cond_6
    sget-object p0, Lcom/reandroid/dex/key/KeyList;->EMPTY_ARRAY:[Lcom/reandroid/dex/key/Key;

    return-object p0
.end method

.method private static sortElements([Lcom/reandroid/dex/key/Key;)[Lcom/reandroid/dex/key/Key;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T::",
            "Lcom/reandroid/dex/key/Key;",
            ">([TT;)[TT;"
        }
    .end annotation

    invoke-static {}, Lcom/reandroid/utils/CompareUtil;->getComparableComparator()Ljava/util/Comparator;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/reandroid/dex/key/KeyList;->sortElements([Lcom/reandroid/dex/key/Key;Ljava/util/Comparator;)[Lcom/reandroid/dex/key/Key;

    move-result-object p0

    return-object p0
.end method

.method private static sortElements([Lcom/reandroid/dex/key/Key;Ljava/util/Comparator;)[Lcom/reandroid/dex/key/Key;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T::",
            "Lcom/reandroid/dex/key/Key;",
            "E::",
            "Lcom/reandroid/dex/key/Key;",
            ">([TT;",
            "Ljava/util/Comparator<",
            "-TE;>;)[TT;"
        }
    .end annotation

    const/4 v0, 0x0

    if-eqz p0, :cond_1

    array-length v1, p0

    const/4 v2, 0x2

    if-lt v1, v2, :cond_1

    array-length v1, p0

    const/4 v2, 0x0

    aget-object v2, p0, v2

    invoke-static {p1}, Lcom/reandroid/utils/ObjectsUtil;->cast(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/Comparator;

    const/4 v3, 0x1

    :goto_0
    if-ge v3, v1, :cond_1

    aget-object v4, p0, v3

    invoke-interface {p1, v2, v4}, Ljava/util/Comparator;->compare(Ljava/lang/Object;Ljava/lang/Object;)I

    move-result v2

    if-lez v2, :cond_0

    invoke-virtual {p0}, [Lcom/reandroid/dex/key/Key;->clone()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [Lcom/reandroid/dex/key/Key;

    invoke-static {p0, p1}, Lcom/reandroid/utils/collection/ArraySort;->sort([Ljava/lang/Object;Ljava/util/Comparator;)Z

    return-object p0

    :cond_0
    add-int/lit8 v3, v3, 0x1

    move-object v2, v4

    goto :goto_0

    :cond_1
    return-object v0
.end method


# virtual methods
.method public add(ILcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/KeyList;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(ITT;)",
            "Lcom/reandroid/dex/key/KeyList<",
            "TT;>;"
        }
    .end annotation

    if-nez p2, :cond_0

    return-object p0

    :cond_0
    iget-object v0, p0, Lcom/reandroid/dex/key/KeyList;->elements:[Lcom/reandroid/dex/key/Key;

    array-length v1, v0

    if-le p1, v1, :cond_1

    move p1, v1

    :cond_1
    add-int/lit8 v1, v1, 0x1

    invoke-direct {p0, v1}, Lcom/reandroid/dex/key/KeyList;->newArray(I)[Lcom/reandroid/dex/key/Key;

    move-result-object v2

    const/4 v3, 0x0

    if-gez p1, :cond_2

    move p1, v3

    :cond_2
    :goto_0
    if-ge v3, p1, :cond_3

    aget-object v4, v0, v3

    aput-object v4, v2, v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_3
    aput-object p2, v2, p1

    :goto_1
    add-int/lit8 p1, p1, 0x1

    if-ge p1, v1, :cond_4

    add-int/lit8 p2, p1, -0x1

    aget-object p2, v0, p2

    aput-object p2, v2, p1

    goto :goto_1

    :cond_4
    invoke-virtual {p0, v2}, Lcom/reandroid/dex/key/KeyList;->newInstance([Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/KeyList;

    move-result-object p0

    return-object p0
.end method

.method public add(Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/KeyList;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)",
            "Lcom/reandroid/dex/key/KeyList<",
            "TT;>;"
        }
    .end annotation

    iget-object v0, p0, Lcom/reandroid/dex/key/KeyList;->elements:[Lcom/reandroid/dex/key/Key;

    array-length v1, v0

    add-int/lit8 v2, v1, 0x1

    invoke-direct {p0, v2}, Lcom/reandroid/dex/key/KeyList;->newArray(I)[Lcom/reandroid/dex/key/Key;

    move-result-object v2

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v1, :cond_0

    aget-object v4, v0, v3

    aput-object v4, v2, v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_0
    aput-object p1, v2, v1

    invoke-virtual {p0, v2}, Lcom/reandroid/dex/key/KeyList;->newInstance([Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/KeyList;

    move-result-object p0

    return-object p0
.end method

.method public append(Lcom/reandroid/dex/smali/SmaliWriter;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p0}, Lcom/reandroid/dex/key/KeyList;->iterator()Ljava/util/Iterator;

    move-result-object p0

    invoke-virtual {p1, p0}, Lcom/reandroid/dex/smali/SmaliWriter;->appendAll(Ljava/util/Iterator;)V

    return-void
.end method

.method public asObject()Ljava/lang/Object;
    .locals 4

    invoke-virtual {p0}, Lcom/reandroid/dex/key/KeyList;->size()I

    move-result v0

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_0

    invoke-virtual {p0, v2}, Lcom/reandroid/dex/key/KeyList;->get(I)Lcom/reandroid/dex/key/Key;

    move-result-object v3

    invoke-interface {v3}, Lcom/reandroid/dex/key/Key;->asObject()Ljava/lang/Object;

    move-result-object v3

    aput-object v3, v1, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    return-object v1
.end method

.method public clearDuplicates()Lcom/reandroid/dex/key/KeyList;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/reandroid/dex/key/KeyList<",
            "TT;>;"
        }
    .end annotation

    invoke-static {}, Lcom/reandroid/utils/CompareUtil;->getComparableComparator()Ljava/util/Comparator;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/key/KeyList;->clearDuplicates(Ljava/util/Comparator;)Lcom/reandroid/dex/key/KeyList;

    move-result-object p0

    return-object p0
.end method

.method public clearDuplicates(Ljava/util/Comparator;)Lcom/reandroid/dex/key/KeyList;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Comparator<",
            "-TT;>;)",
            "Lcom/reandroid/dex/key/KeyList<",
            "TT;>;"
        }
    .end annotation

    invoke-direct {p0}, Lcom/reandroid/dex/key/KeyList;->getSortedElements()[Lcom/reandroid/dex/key/Key;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x2

    if-lt v1, v2, :cond_4

    invoke-static {v0, p1}, Lcom/reandroid/dex/key/KeyList;->sortElements([Lcom/reandroid/dex/key/Key;Ljava/util/Comparator;)[Lcom/reandroid/dex/key/Key;

    move-result-object v0

    if-nez v0, :cond_0

    invoke-direct {p0}, Lcom/reandroid/dex/key/KeyList;->getSortedElements()[Lcom/reandroid/dex/key/Key;

    move-result-object v0

    :cond_0
    invoke-static {p1}, Lcom/reandroid/utils/ObjectsUtil;->cast(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/Comparator;

    array-length v1, v0

    const/4 v2, 0x0

    aget-object v2, v0, v2

    const/4 v3, 0x1

    const/4 v4, 0x0

    move-object v5, v4

    :goto_0
    if-ge v3, v1, :cond_3

    aget-object v6, v0, v3

    invoke-interface {p1, v2, v6}, Ljava/util/Comparator;->compare(Ljava/lang/Object;Ljava/lang/Object;)I

    move-result v2

    if-nez v2, :cond_2

    if-nez v5, :cond_1

    invoke-virtual {v0}, [Lcom/reandroid/dex/key/Key;->clone()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [Lcom/reandroid/dex/key/Key;

    move-object v5, v2

    :cond_1
    aput-object v4, v5, v3

    :cond_2
    add-int/lit8 v3, v3, 0x1

    move-object v2, v6

    goto :goto_0

    :cond_3
    if-nez v5, :cond_5

    :cond_4
    return-object p0

    :cond_5
    invoke-static {v5}, Lcom/reandroid/dex/key/KeyList;->removeNulls([Lcom/reandroid/dex/key/Key;)[Lcom/reandroid/dex/key/Key;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/key/KeyList;->newInstance([Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/KeyList;

    move-result-object p0

    return-object p0
.end method

.method compareElements(Lcom/reandroid/dex/key/KeyList;)I
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/key/KeyList<",
            "*>;)I"
        }
    .end annotation

    invoke-direct {p0}, Lcom/reandroid/dex/key/KeyList;->getSortedElements()[Lcom/reandroid/dex/key/Key;

    move-result-object p0

    invoke-direct {p1}, Lcom/reandroid/dex/key/KeyList;->getSortedElements()[Lcom/reandroid/dex/key/Key;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/reandroid/utils/CompareUtil;->compare([Ljava/lang/Comparable;[Ljava/lang/Comparable;)I

    move-result p0

    return p0
.end method

.method computeHash()I
    .locals 0

    invoke-direct {p0}, Lcom/reandroid/dex/key/KeyList;->getSortedElements()[Lcom/reandroid/dex/key/Key;

    move-result-object p0

    invoke-static {p0}, Lcom/reandroid/utils/ObjectsUtil;->hashElements([Ljava/lang/Object;)I

    move-result p0

    return p0
.end method

.method public contains(Ljava/lang/Object;)Z
    .locals 4

    iget-object p0, p0, Lcom/reandroid/dex/key/KeyList;->elements:[Lcom/reandroid/dex/key/Key;

    array-length v0, p0

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    if-ge v2, v0, :cond_1

    aget-object v3, p0, v2

    invoke-static {v3, p1}, Lcom/reandroid/utils/ObjectsUtil;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    return v1
.end method

.method public contents()Ljava/util/Iterator;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "+",
            "Lcom/reandroid/dex/key/Key;",
            ">;"
        }
    .end annotation

    new-instance v0, Lcom/reandroid/dex/key/KeyList$1;

    invoke-virtual {p0}, Lcom/reandroid/dex/key/KeyList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    invoke-direct {v0, p0, v1}, Lcom/reandroid/dex/key/KeyList$1;-><init>(Lcom/reandroid/dex/key/KeyList;Ljava/util/Iterator;)V

    invoke-static {p0, v0}, Lcom/reandroid/utils/collection/CombiningIterator;->singleOne(Ljava/lang/Object;Ljava/util/Iterator;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method equalsElements(Lcom/reandroid/dex/key/KeyList;)Z
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/key/KeyList<",
            "*>;)Z"
        }
    .end annotation

    invoke-direct {p0}, Lcom/reandroid/dex/key/KeyList;->getSortedElements()[Lcom/reandroid/dex/key/Key;

    move-result-object p0

    invoke-direct {p1}, Lcom/reandroid/dex/key/KeyList;->getSortedElements()[Lcom/reandroid/dex/key/Key;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/reandroid/utils/ObjectsUtil;->equalsArray([Ljava/lang/Object;[Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public get(I)Lcom/reandroid/dex/key/Key;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)TT;"
        }
    .end annotation

    iget-object p0, p0, Lcom/reandroid/dex/key/KeyList;->elements:[Lcom/reandroid/dex/key/Key;

    if-ltz p1, :cond_0

    array-length v0, p0

    if-ge p1, v0, :cond_0

    aget-object p0, p0, p1

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public getDuplicate()Lcom/reandroid/dex/key/Key;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TT;"
        }
    .end annotation

    invoke-direct {p0}, Lcom/reandroid/dex/key/KeyList;->getSortedElements()[Lcom/reandroid/dex/key/Key;

    move-result-object p0

    array-length v0, p0

    const/4 v1, 0x2

    const/4 v2, 0x0

    if-ge v0, v1, :cond_0

    return-object v2

    :cond_0
    const/4 v1, 0x0

    aget-object v1, p0, v1

    const/4 v3, 0x1

    :goto_0
    if-ge v3, v0, :cond_2

    aget-object v4, p0, v3

    invoke-static {v1, v4}, Lcom/reandroid/utils/ObjectsUtil;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    return-object v4

    :cond_1
    add-int/lit8 v3, v3, 0x1

    move-object v1, v4

    goto :goto_0

    :cond_2
    return-object v2
.end method

.method getElements()[Lcom/reandroid/dex/key/Key;
    .locals 0

    iget-object p0, p0, Lcom/reandroid/dex/key/KeyList;->elements:[Lcom/reandroid/dex/key/Key;

    return-object p0
.end method

.method getHashCode()I
    .locals 1

    iget v0, p0, Lcom/reandroid/dex/key/KeyList;->mHash:I

    if-nez v0, :cond_0

    invoke-virtual {p0}, Lcom/reandroid/dex/key/KeyList;->computeHash()I

    move-result v0

    iput v0, p0, Lcom/reandroid/dex/key/KeyList;->mHash:I

    :cond_0
    return v0
.end method

.method public hashCode()I
    .locals 0

    invoke-virtual {p0}, Lcom/reandroid/dex/key/KeyList;->getHashCode()I

    move-result p0

    return p0
.end method

.method public indexOf(Ljava/lang/Object;)I
    .locals 3

    iget-object p0, p0, Lcom/reandroid/dex/key/KeyList;->elements:[Lcom/reandroid/dex/key/Key;

    array-length v0, p0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_1

    aget-object v2, p0, v1

    invoke-static {v2, p1}, Lcom/reandroid/utils/ObjectsUtil;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    return v1

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    const/4 p0, -0x1

    return p0
.end method

.method public isEmpty()Z
    .locals 0

    invoke-virtual {p0}, Lcom/reandroid/dex/key/KeyList;->size()I

    move-result p0

    if-nez p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public iterator()Ljava/util/Iterator;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "TT;>;"
        }
    .end annotation

    iget-object p0, p0, Lcom/reandroid/dex/key/KeyList;->elements:[Lcom/reandroid/dex/key/Key;

    invoke-static {p0}, Lcom/reandroid/utils/collection/ArrayIterator;->of([Ljava/lang/Object;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public iterator(Ljava/lang/Class;)Ljava/util/Iterator;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T1::",
            "Lcom/reandroid/dex/key/Key;",
            ">(",
            "Ljava/lang/Class<",
            "TT1;>;)",
            "Ljava/util/Iterator<",
            "TT1;>;"
        }
    .end annotation

    invoke-virtual {p0}, Lcom/reandroid/dex/key/KeyList;->iterator()Ljava/util/Iterator;

    move-result-object p0

    invoke-static {p0, p1}, Lcom/reandroid/utils/collection/InstanceIterator;->of(Ljava/util/Iterator;Ljava/lang/Class;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public iterator(Ljava/util/function/Predicate;)Ljava/util/Iterator;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/function/Predicate<",
            "-TT;>;)",
            "Ljava/util/Iterator<",
            "TT;>;"
        }
    .end annotation

    iget-object p0, p0, Lcom/reandroid/dex/key/KeyList;->elements:[Lcom/reandroid/dex/key/Key;

    invoke-static {p0, p1}, Lcom/reandroid/utils/collection/ArrayIterator;->of([Ljava/lang/Object;Ljava/util/function/Predicate;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method abstract newInstance([Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/KeyList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([",
            "Lcom/reandroid/dex/key/Key;",
            ")",
            "Lcom/reandroid/dex/key/KeyList<",
            "TT;>;"
        }
    .end annotation
.end method

.method public remove(I)Lcom/reandroid/dex/key/KeyList;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Lcom/reandroid/dex/key/KeyList<",
            "TT;>;"
        }
    .end annotation

    if-ltz p1, :cond_0

    iget-object v0, p0, Lcom/reandroid/dex/key/KeyList;->elements:[Lcom/reandroid/dex/key/Key;

    array-length v1, v0

    if-lt p1, v1, :cond_1

    :cond_0
    return-object p0

    :cond_1
    const/4 v2, 0x0

    const/4 v3, 0x1

    if-ne v1, v3, :cond_2

    invoke-direct {p0, v2}, Lcom/reandroid/dex/key/KeyList;->newArray(I)[Lcom/reandroid/dex/key/Key;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/key/KeyList;->newInstance([Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/KeyList;

    move-result-object p0

    return-object p0

    :cond_2
    add-int/lit8 v3, v1, -0x1

    invoke-direct {p0, v3}, Lcom/reandroid/dex/key/KeyList;->newArray(I)[Lcom/reandroid/dex/key/Key;

    move-result-object v3

    move v4, v2

    :goto_0
    if-ge v2, v1, :cond_4

    if-eq v2, p1, :cond_3

    aget-object v5, v0, v2

    aput-object v5, v3, v4

    add-int/lit8 v4, v4, 0x1

    :cond_3
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_4
    invoke-virtual {p0, v3}, Lcom/reandroid/dex/key/KeyList;->newInstance([Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/KeyList;

    move-result-object p0

    return-object p0
.end method

.method public remove(Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/KeyList;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)",
            "Lcom/reandroid/dex/key/KeyList<",
            "TT;>;"
        }
    .end annotation

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/key/KeyList;->indexOf(Ljava/lang/Object;)I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/key/KeyList;->remove(I)Lcom/reandroid/dex/key/KeyList;

    move-result-object p0

    return-object p0
.end method

.method public removeIf(Ljava/util/function/Predicate;)Lcom/reandroid/dex/key/KeyList;
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/function/Predicate<",
            "-TT;>;)",
            "Lcom/reandroid/dex/key/KeyList<",
            "TT;>;"
        }
    .end annotation

    iget-object v0, p0, Lcom/reandroid/dex/key/KeyList;->elements:[Lcom/reandroid/dex/key/Key;

    array-length v1, v0

    if-eqz v1, :cond_3

    const/4 v2, 0x0

    const/4 v3, 0x0

    move v4, v2

    move v5, v4

    :goto_0
    if-ge v4, v1, :cond_2

    aget-object v6, v0, v4

    invoke-interface {p1, v6}, Ljava/util/function/Predicate;->test(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_0

    if-nez v3, :cond_1

    invoke-virtual {v0}, [Lcom/reandroid/dex/key/Key;->clone()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [Lcom/reandroid/dex/key/Key;

    move v5, v4

    goto :goto_1

    :cond_0
    if-eqz v3, :cond_1

    aput-object v6, v3, v5

    add-int/lit8 v5, v5, 0x1

    :cond_1
    :goto_1
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_2
    if-nez v3, :cond_4

    :cond_3
    return-object p0

    :cond_4
    invoke-direct {p0, v5}, Lcom/reandroid/dex/key/KeyList;->newArray(I)[Lcom/reandroid/dex/key/Key;

    move-result-object p1

    array-length v0, p1

    :goto_2
    if-ge v2, v0, :cond_5

    aget-object v1, v3, v2

    aput-object v1, p1, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_2

    :cond_5
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/key/KeyList;->newInstance([Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/KeyList;

    move-result-object p0

    return-object p0
.end method

.method replaceElements(Lcom/reandroid/dex/key/Key;Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/KeyList;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/key/Key;",
            "Lcom/reandroid/dex/key/Key;",
            ")",
            "Lcom/reandroid/dex/key/KeyList<",
            "TT;>;"
        }
    .end annotation

    invoke-virtual {p0}, Lcom/reandroid/dex/key/KeyList;->size()I

    move-result v0

    const/4 v1, 0x0

    move-object v2, p0

    :goto_0
    if-ge v1, v0, :cond_1

    invoke-virtual {p0, v1}, Lcom/reandroid/dex/key/KeyList;->get(I)Lcom/reandroid/dex/key/Key;

    move-result-object v3

    if-eqz v3, :cond_0

    invoke-interface {v3, p1, p2}, Lcom/reandroid/dex/key/Key;->replaceKey(Lcom/reandroid/dex/key/Key;Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/Key;

    move-result-object v3

    invoke-static {v3}, Lcom/reandroid/utils/ObjectsUtil;->cast(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/reandroid/dex/key/Key;

    invoke-virtual {v2, v1, v3}, Lcom/reandroid/dex/key/KeyList;->set(ILcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/KeyList;

    move-result-object v2

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return-object v2
.end method

.method public bridge synthetic replaceKey(Lcom/reandroid/dex/key/Key;Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/Key;
    .locals 0

    invoke-virtual {p0, p1, p2}, Lcom/reandroid/dex/key/KeyList;->replaceKey(Lcom/reandroid/dex/key/Key;Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/KeyList;

    move-result-object p0

    return-object p0
.end method

.method public replaceKey(Lcom/reandroid/dex/key/Key;Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/KeyList;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/key/Key;",
            "Lcom/reandroid/dex/key/Key;",
            ")",
            "Lcom/reandroid/dex/key/KeyList<",
            "TT;>;"
        }
    .end annotation

    invoke-virtual {p0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {p2}, Lcom/reandroid/utils/ObjectsUtil;->cast(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/key/KeyList;

    return-object p0

    :cond_0
    invoke-virtual {p0, p1, p2}, Lcom/reandroid/dex/key/KeyList;->replaceElements(Lcom/reandroid/dex/key/Key;Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/KeyList;

    move-result-object p0

    return-object p0
.end method

.method public set(ILcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/KeyList;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(ITT;)",
            "Lcom/reandroid/dex/key/KeyList<",
            "TT;>;"
        }
    .end annotation

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/key/KeyList;->get(I)Lcom/reandroid/dex/key/Key;

    move-result-object v0

    invoke-static {p2, v0}, Lcom/reandroid/utils/ObjectsUtil;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-object p0

    :cond_0
    iget-object v0, p0, Lcom/reandroid/dex/key/KeyList;->elements:[Lcom/reandroid/dex/key/Key;

    invoke-virtual {v0}, [Lcom/reandroid/dex/key/Key;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/reandroid/dex/key/Key;

    aput-object p2, v0, p1

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/key/KeyList;->newInstance([Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/KeyList;

    move-result-object p0

    return-object p0
.end method

.method public setSize(ILcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/KeyList;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Lcom/reandroid/dex/key/Key;",
            ")",
            "Lcom/reandroid/dex/key/KeyList<",
            "TT;>;"
        }
    .end annotation

    invoke-virtual {p0}, Lcom/reandroid/dex/key/KeyList;->size()I

    move-result v0

    if-eq p1, v0, :cond_2

    if-eqz p2, :cond_2

    iget-object v0, p0, Lcom/reandroid/dex/key/KeyList;->elements:[Lcom/reandroid/dex/key/Key;

    array-length v1, v0

    invoke-static {p1, v1}, Lcom/reandroid/utils/NumbersUtil;->min(II)I

    move-result v1

    invoke-direct {p0, p1}, Lcom/reandroid/dex/key/KeyList;->newArray(I)[Lcom/reandroid/dex/key/Key;

    move-result-object v2

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v1, :cond_0

    aget-object v4, v0, v3

    aput-object v4, v2, v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_0
    :goto_1
    if-ge v1, p1, :cond_1

    aput-object p2, v2, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    :cond_1
    invoke-virtual {p0, v2}, Lcom/reandroid/dex/key/KeyList;->newInstance([Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/KeyList;

    move-result-object p0

    :cond_2
    return-object p0
.end method

.method public size()I
    .locals 0

    iget-object p0, p0, Lcom/reandroid/dex/key/KeyList;->elements:[Lcom/reandroid/dex/key/Key;

    array-length p0, p0

    return p0
.end method

.method public sort(Ljava/util/Comparator;)Lcom/reandroid/dex/key/KeyList;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Comparator<",
            "-TT;>;)",
            "Lcom/reandroid/dex/key/KeyList<",
            "TT;>;"
        }
    .end annotation

    iget-object v0, p0, Lcom/reandroid/dex/key/KeyList;->elements:[Lcom/reandroid/dex/key/Key;

    array-length v1, v0

    const/4 v2, 0x2

    if-lt v1, v2, :cond_1

    const/4 v2, 0x0

    aget-object v2, v0, v2

    const/4 v3, 0x1

    :goto_0
    if-ge v3, v1, :cond_1

    aget-object v4, v0, v3

    invoke-interface {p1, v2, v4}, Ljava/util/Comparator;->compare(Ljava/lang/Object;Ljava/lang/Object;)I

    move-result v2

    if-lez v2, :cond_0

    invoke-virtual {v0}, [Lcom/reandroid/dex/key/Key;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/reandroid/dex/key/Key;

    invoke-static {v0, p1}, Lcom/reandroid/utils/collection/ArraySort;->sort([Ljava/lang/Object;Ljava/util/Comparator;)Z

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/key/KeyList;->newInstance([Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/KeyList;

    move-result-object p0

    return-object p0

    :cond_0
    add-int/lit8 v3, v3, 0x1

    move-object v2, v4

    goto :goto_0

    :cond_1
    return-object p0
.end method

.method public sorted()Lcom/reandroid/dex/key/KeyList;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/reandroid/dex/key/KeyList<",
            "TT;>;"
        }
    .end annotation

    iget-object v0, p0, Lcom/reandroid/dex/key/KeyList;->sortedElements:[Lcom/reandroid/dex/key/Key;

    if-nez v0, :cond_0

    return-object p0

    :cond_0
    invoke-virtual {p0, v0}, Lcom/reandroid/dex/key/KeyList;->newInstance([Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/KeyList;

    move-result-object p0

    return-object p0
.end method

.method public toString()Ljava/lang/String;
    .locals 0

    invoke-static {p0}, Lcom/reandroid/dex/smali/SmaliWriter;->toStringSafe(Lcom/reandroid/dex/smali/SmaliFormat;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
