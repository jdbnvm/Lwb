.class public Lcom/reandroid/arsc/base/BlockDiff;
.super Ljava/lang/Object;
.source "BlockDiff.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/reandroid/arsc/base/BlockDiff$DiffResult;
    }
.end annotation


# static fields
.field private static final LENGTH_DIFFERENCE:I = -0x2

.field private static final MAX_RESULTS:I = 0xa

.field private static final NO_DIFFERENCE:I = -0x1


# instance fields
.field private final block_a:Lcom/reandroid/arsc/base/Block;

.field private final block_b:Lcom/reandroid/arsc/base/Block;


# direct methods
.method public constructor <init>(Lcom/reandroid/arsc/base/Block;Lcom/reandroid/arsc/base/Block;)V
    .locals 0

    .line 26
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 27
    iput-object p1, p0, Lcom/reandroid/arsc/base/BlockDiff;->block_a:Lcom/reandroid/arsc/base/Block;

    .line 28
    iput-object p2, p0, Lcom/reandroid/arsc/base/BlockDiff;->block_b:Lcom/reandroid/arsc/base/Block;

    return-void
.end method

.method private findByteDifferencePosition(I[B[B)I
    .locals 2

    .line 65
    array-length p0, p2

    .line 66
    array-length v0, p3

    if-le p0, v0, :cond_0

    .line 67
    array-length p0, p3

    :cond_0
    :goto_0
    if-ge p1, p0, :cond_2

    .line 70
    aget-byte v0, p2, p1

    aget-byte v1, p3, p1

    if-eq v0, v1, :cond_1

    return p1

    :cond_1
    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    .line 74
    :cond_2
    array-length p0, p2

    array-length p1, p3

    if-eq p0, p1, :cond_3

    const/4 p0, -0x2

    return p0

    :cond_3
    const/4 p0, -0x1

    return p0
.end method

.method public static toString([Lcom/reandroid/arsc/base/BlockDiff$DiffResult;)Ljava/lang/String;
    .locals 3

    if-eqz p0, :cond_2

    .line 80
    array-length v0, p0

    if-eqz v0, :cond_2

    .line 83
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v1, 0x0

    .line 84
    :goto_0
    array-length v2, p0

    if-ge v1, v2, :cond_1

    if-eqz v1, :cond_0

    .line 86
    const-string v2, "\n"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 88
    :cond_0
    aget-object v2, p0, v1

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 90
    :cond_1
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_2
    const/4 p0, 0x0

    return-object p0
.end method


# virtual methods
.method public find()[Lcom/reandroid/arsc/base/BlockDiff$DiffResult;
    .locals 1

    const/16 v0, 0xa

    .line 31
    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/base/BlockDiff;->find(I)[Lcom/reandroid/arsc/base/BlockDiff$DiffResult;

    move-result-object p0

    return-object p0
.end method

.method public find(I)[Lcom/reandroid/arsc/base/BlockDiff$DiffResult;
    .locals 8

    .line 34
    iget-object v0, p0, Lcom/reandroid/arsc/base/BlockDiff;->block_a:Lcom/reandroid/arsc/base/Block;

    invoke-virtual {v0}, Lcom/reandroid/arsc/base/Block;->getBytes()[B

    move-result-object v0

    .line 35
    iget-object v1, p0, Lcom/reandroid/arsc/base/BlockDiff;->block_b:Lcom/reandroid/arsc/base/Block;

    invoke-virtual {v1}, Lcom/reandroid/arsc/base/Block;->getBytes()[B

    move-result-object v1

    .line 36
    new-instance v2, Lcom/reandroid/utils/collection/ArrayCollection;

    invoke-direct {v2}, Lcom/reandroid/utils/collection/ArrayCollection;-><init>()V

    const/4 v3, 0x0

    .line 38
    invoke-direct {p0, v3, v0, v1}, Lcom/reandroid/arsc/base/BlockDiff;->findByteDifferencePosition(I[B[B)I

    move-result v4

    move v5, v3

    :goto_0
    if-ltz p1, :cond_0

    .line 39
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v6

    if-ge v6, p1, :cond_2

    :cond_0
    const/4 v6, -0x1

    if-eq v4, v6, :cond_2

    const/4 v6, -0x2

    if-ne v4, v6, :cond_1

    move v4, v5

    .line 47
    :cond_1
    iget-object v5, p0, Lcom/reandroid/arsc/base/BlockDiff;->block_a:Lcom/reandroid/arsc/base/Block;

    invoke-virtual {v5, v4}, Lcom/reandroid/arsc/base/Block;->locateBlock(I)Lcom/reandroid/arsc/base/BlockLocator$Result;

    move-result-object v5

    .line 48
    iget-object v6, p0, Lcom/reandroid/arsc/base/BlockDiff;->block_b:Lcom/reandroid/arsc/base/Block;

    invoke-virtual {v6, v4}, Lcom/reandroid/arsc/base/Block;->locateBlock(I)Lcom/reandroid/arsc/base/BlockLocator$Result;

    move-result-object v6

    .line 50
    invoke-static {v5, v6}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_2

    .line 53
    new-instance v7, Lcom/reandroid/arsc/base/BlockDiff$DiffResult;

    invoke-direct {v7, v5, v6}, Lcom/reandroid/arsc/base/BlockDiff$DiffResult;-><init>(Lcom/reandroid/arsc/base/BlockLocator$Result;Lcom/reandroid/arsc/base/BlockLocator$Result;)V

    .line 54
    invoke-interface {v2, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    if-eqz v5, :cond_2

    if-eqz v6, :cond_2

    .line 58
    iget-object v5, v5, Lcom/reandroid/arsc/base/BlockLocator$Result;->block:Lcom/reandroid/arsc/base/Block;

    invoke-virtual {v5}, Lcom/reandroid/arsc/base/Block;->countBytes()I

    move-result v5

    add-int/2addr v4, v5

    add-int/lit8 v5, v4, 0x1

    .line 59
    invoke-direct {p0, v5, v0, v1}, Lcom/reandroid/arsc/base/BlockDiff;->findByteDifferencePosition(I[B[B)I

    move-result v4

    goto :goto_0

    .line 61
    :cond_2
    new-array p0, v3, [Lcom/reandroid/arsc/base/BlockDiff$DiffResult;

    invoke-interface {v2, p0}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [Lcom/reandroid/arsc/base/BlockDiff$DiffResult;

    return-object p0
.end method
