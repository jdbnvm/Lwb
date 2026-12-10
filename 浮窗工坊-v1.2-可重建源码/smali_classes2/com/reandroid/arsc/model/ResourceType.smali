.class public Lcom/reandroid/arsc/model/ResourceType;
.super Ljava/lang/Object;
.source "ResourceType.java"

# interfaces
.implements Ljava/lang/Comparable;
.implements Ljava/lang/Iterable;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/lang/Comparable<",
        "Lcom/reandroid/arsc/model/ResourceType;",
        ">;",
        "Ljava/lang/Iterable<",
        "Lcom/reandroid/arsc/model/ResourceEntry;",
        ">;"
    }
.end annotation


# instance fields
.field private final id:I

.field private final packageBlock:Lcom/reandroid/arsc/chunk/PackageBlock;


# direct methods
.method public constructor <init>(Lcom/reandroid/arsc/chunk/PackageBlock;I)V
    .locals 0

    .line 34
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 35
    iput-object p1, p0, Lcom/reandroid/arsc/model/ResourceType;->packageBlock:Lcom/reandroid/arsc/chunk/PackageBlock;

    .line 36
    iput p2, p0, Lcom/reandroid/arsc/model/ResourceType;->id:I

    return-void
.end method

.method public constructor <init>(Lcom/reandroid/arsc/container/SpecTypePair;)V
    .locals 1

    .line 39
    invoke-virtual {p1}, Lcom/reandroid/arsc/container/SpecTypePair;->getPackageBlock()Lcom/reandroid/arsc/chunk/PackageBlock;

    move-result-object v0

    invoke-virtual {p1}, Lcom/reandroid/arsc/container/SpecTypePair;->getId()I

    move-result p1

    invoke-direct {p0, v0, p1}, Lcom/reandroid/arsc/model/ResourceType;-><init>(Lcom/reandroid/arsc/chunk/PackageBlock;I)V

    return-void
.end method

.method private getResources()Ljava/util/Iterator;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/arsc/model/ResourceEntry;",
            ">;"
        }
    .end annotation

    .line 75
    invoke-direct {p0}, Lcom/reandroid/arsc/model/ResourceType;->getSpecTypePair()Lcom/reandroid/arsc/container/SpecTypePair;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 77
    invoke-virtual {p0}, Lcom/reandroid/arsc/container/SpecTypePair;->getResources()Ljava/util/Iterator;

    move-result-object p0

    return-object p0

    .line 79
    :cond_0
    invoke-static {}, Lcom/reandroid/utils/collection/EmptyIterator;->of()Lcom/reandroid/utils/collection/EmptyIterator;

    move-result-object p0

    return-object p0
.end method

.method private getSpecTypePair()Lcom/reandroid/arsc/container/SpecTypePair;
    .locals 1

    .line 82
    invoke-virtual {p0}, Lcom/reandroid/arsc/model/ResourceType;->getPackageBlock()Lcom/reandroid/arsc/chunk/PackageBlock;

    move-result-object v0

    invoke-virtual {p0}, Lcom/reandroid/arsc/model/ResourceType;->getId()I

    move-result p0

    invoke-virtual {v0, p0}, Lcom/reandroid/arsc/chunk/PackageBlock;->getSpecTypePair(I)Lcom/reandroid/arsc/container/SpecTypePair;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public compareTo(Lcom/reandroid/arsc/model/ResourceType;)I
    .locals 2

    if-nez p1, :cond_0

    const/4 p0, -0x1

    return p0

    :cond_0
    if-ne p1, p0, :cond_1

    const/4 p0, 0x0

    return p0

    .line 115
    :cond_1
    invoke-virtual {p0}, Lcom/reandroid/arsc/model/ResourceType;->getPackageId()I

    move-result v0

    invoke-virtual {p1}, Lcom/reandroid/arsc/model/ResourceType;->getPackageId()I

    move-result v1

    invoke-static {v0, v1}, Lcom/reandroid/utils/CompareUtil;->compare(II)I

    move-result v0

    if-nez v0, :cond_2

    .line 117
    invoke-virtual {p0}, Lcom/reandroid/arsc/model/ResourceType;->getId()I

    move-result p0

    invoke-virtual {p1}, Lcom/reandroid/arsc/model/ResourceType;->getId()I

    move-result p1

    invoke-static {p0, p1}, Lcom/reandroid/utils/CompareUtil;->compare(II)I

    move-result p0

    return p0

    :cond_2
    return v0
.end method

.method public bridge synthetic compareTo(Ljava/lang/Object;)I
    .locals 0

    .line 29
    check-cast p1, Lcom/reandroid/arsc/model/ResourceType;

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/model/ResourceType;->compareTo(Lcom/reandroid/arsc/model/ResourceType;)I

    move-result p0

    return p0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 3

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    .line 130
    :cond_0
    instance-of v1, p1, Lcom/reandroid/arsc/model/ResourceType;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    .line 133
    :cond_1
    check-cast p1, Lcom/reandroid/arsc/model/ResourceType;

    .line 134
    invoke-virtual {p0}, Lcom/reandroid/arsc/model/ResourceType;->getPackageBlock()Lcom/reandroid/arsc/chunk/PackageBlock;

    move-result-object p0

    invoke-virtual {p1}, Lcom/reandroid/arsc/model/ResourceType;->getPackageBlock()Lcom/reandroid/arsc/chunk/PackageBlock;

    move-result-object p1

    if-ne p0, p1, :cond_2

    return v0

    :cond_2
    return v2
.end method

.method public get(I)Lcom/reandroid/arsc/model/ResourceEntry;
    .locals 3

    const/4 v0, 0x0

    if-eqz p1, :cond_1

    ushr-int/lit8 v1, p1, 0x18

    .line 43
    invoke-virtual {p0}, Lcom/reandroid/arsc/model/ResourceType;->getPackageId()I

    move-result v2

    if-ne v1, v2, :cond_1

    .line 46
    invoke-virtual {p0}, Lcom/reandroid/arsc/model/ResourceType;->getId()I

    move-result v1

    if-eqz v1, :cond_1

    shr-int/lit8 v2, p1, 0x10

    and-int/lit16 v2, v2, 0xff

    if-ne v2, v1, :cond_1

    const v1, 0xffff

    and-int/2addr v1, p1

    .line 50
    invoke-virtual {p0}, Lcom/reandroid/arsc/model/ResourceType;->size()I

    move-result v2

    if-le v1, v2, :cond_0

    return-object v0

    .line 53
    :cond_0
    new-instance v0, Lcom/reandroid/arsc/model/ResourceEntry;

    invoke-virtual {p0}, Lcom/reandroid/arsc/model/ResourceType;->getPackageBlock()Lcom/reandroid/arsc/chunk/PackageBlock;

    move-result-object p0

    invoke-direct {v0, p0, p1}, Lcom/reandroid/arsc/model/ResourceEntry;-><init>(Lcom/reandroid/arsc/chunk/PackageBlock;I)V

    :cond_1
    return-object v0
.end method

.method public getId()I
    .locals 0

    .line 101
    iget p0, p0, Lcom/reandroid/arsc/model/ResourceType;->id:I

    return p0
.end method

.method public getIdentifier(Ljava/lang/String;)I
    .locals 1

    .line 56
    invoke-virtual {p0}, Lcom/reandroid/arsc/model/ResourceType;->getPackageBlock()Lcom/reandroid/arsc/chunk/PackageBlock;

    move-result-object v0

    invoke-virtual {v0}, Lcom/reandroid/arsc/chunk/PackageBlock;->getSpecStringPool()Lcom/reandroid/arsc/pool/SpecStringPool;

    move-result-object v0

    .line 57
    invoke-virtual {p0}, Lcom/reandroid/arsc/model/ResourceType;->getId()I

    move-result p0

    invoke-virtual {v0, p0, p1}, Lcom/reandroid/arsc/pool/SpecStringPool;->resolveResourceId(ILjava/lang/String;)I

    move-result p0

    return p0
.end method

.method public getName()Ljava/lang/String;
    .locals 1

    .line 85
    invoke-virtual {p0}, Lcom/reandroid/arsc/model/ResourceType;->getPackageBlock()Lcom/reandroid/arsc/chunk/PackageBlock;

    move-result-object v0

    invoke-virtual {p0}, Lcom/reandroid/arsc/model/ResourceType;->getId()I

    move-result p0

    invoke-virtual {v0, p0}, Lcom/reandroid/arsc/chunk/PackageBlock;->typeNameOf(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getPackageBlock()Lcom/reandroid/arsc/chunk/PackageBlock;
    .locals 0

    .line 98
    iget-object p0, p0, Lcom/reandroid/arsc/model/ResourceType;->packageBlock:Lcom/reandroid/arsc/chunk/PackageBlock;

    return-object p0
.end method

.method public getPackageId()I
    .locals 0

    .line 104
    invoke-virtual {p0}, Lcom/reandroid/arsc/model/ResourceType;->getPackageBlock()Lcom/reandroid/arsc/chunk/PackageBlock;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/PackageBlock;->getId()I

    move-result p0

    return p0
.end method

.method public hashCode()I
    .locals 1

    .line 123
    invoke-virtual {p0}, Lcom/reandroid/arsc/model/ResourceType;->getPackageId()I

    move-result v0

    shl-int/lit8 v0, v0, 0x18

    invoke-virtual {p0}, Lcom/reandroid/arsc/model/ResourceType;->getId()I

    move-result p0

    shl-int/lit8 p0, p0, 0x10

    or-int/2addr v0, p0

    return v0
.end method

.method public isEmpty()Z
    .locals 1

    .line 72
    invoke-virtual {p0}, Lcom/reandroid/arsc/model/ResourceType;->size()I

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/reandroid/arsc/model/ResourceType;->iterator()Ljava/util/Iterator;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    const/4 p0, 0x1

    return p0
.end method

.method public iterator()Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/arsc/model/ResourceEntry;",
            ">;"
        }
    .end annotation

    .line 62
    invoke-direct {p0}, Lcom/reandroid/arsc/model/ResourceType;->getResources()Ljava/util/Iterator;

    move-result-object p0

    new-instance v0, Lcom/reandroid/arsc/model/ResourceType$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lcom/reandroid/arsc/model/ResourceType$$ExternalSyntheticLambda0;-><init>()V

    invoke-static {p0, v0}, Lcom/reandroid/utils/collection/FilterIterator;->of(Ljava/util/Iterator;Ljava/util/function/Predicate;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public setName(Ljava/lang/String;)V
    .locals 2

    .line 88
    invoke-virtual {p0}, Lcom/reandroid/arsc/model/ResourceType;->getPackageBlock()Lcom/reandroid/arsc/chunk/PackageBlock;

    move-result-object v0

    invoke-virtual {v0}, Lcom/reandroid/arsc/chunk/PackageBlock;->getTypeStringPool()Lcom/reandroid/arsc/pool/TypeStringPool;

    move-result-object v0

    .line 89
    invoke-virtual {p0}, Lcom/reandroid/arsc/model/ResourceType;->getId()I

    move-result p0

    .line 90
    invoke-virtual {v0, p0}, Lcom/reandroid/arsc/pool/TypeStringPool;->getById(I)Lcom/reandroid/arsc/item/TypeString;

    move-result-object v1

    if-nez v1, :cond_0

    .line 92
    invoke-virtual {v0, p0, p1}, Lcom/reandroid/arsc/pool/TypeStringPool;->getOrCreate(ILjava/lang/String;)Lcom/reandroid/arsc/item/TypeString;

    return-void

    .line 94
    :cond_0
    invoke-virtual {v1, p1}, Lcom/reandroid/arsc/item/TypeString;->set(Ljava/lang/String;)V

    return-void
.end method

.method public size()I
    .locals 0

    .line 65
    invoke-direct {p0}, Lcom/reandroid/arsc/model/ResourceType;->getSpecTypePair()Lcom/reandroid/arsc/container/SpecTypePair;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 67
    invoke-virtual {p0}, Lcom/reandroid/arsc/container/SpecTypePair;->getHighestEntryCount()I

    move-result p0

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public toString()Ljava/lang/String;
    .locals 0

    .line 138
    invoke-virtual {p0}, Lcom/reandroid/arsc/model/ResourceType;->getName()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
