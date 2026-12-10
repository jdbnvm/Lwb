.class public Lcom/reandroid/arsc/container/SpecTypePair;
.super Lcom/reandroid/arsc/base/BlockContainer;
.source "SpecTypePair.java"

# interfaces
.implements Ljava/lang/Iterable;
.implements Lcom/reandroid/json/JSONConvert;
.implements Ljava/lang/Comparable;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/reandroid/arsc/base/BlockContainer<",
        "Lcom/reandroid/arsc/base/Block;",
        ">;",
        "Ljava/lang/Iterable<",
        "Lcom/reandroid/arsc/chunk/TypeBlock;",
        ">;",
        "Lcom/reandroid/json/JSONConvert<",
        "Lcom/reandroid/json/JSONObject;",
        ">;",
        "Ljava/lang/Comparable<",
        "Lcom/reandroid/arsc/container/SpecTypePair;",
        ">;"
    }
.end annotation


# static fields
.field public static final NAME_sparse_types:Ljava/lang/String; = "sparse_types"

.field public static final NAME_types:Ljava/lang/String; = "types"


# instance fields
.field private final mChildes:[Lcom/reandroid/arsc/base/Block;

.field private final mSpecBlock:Lcom/reandroid/arsc/chunk/SpecBlock;

.field private final mTypeBlockArray:Lcom/reandroid/arsc/array/TypeBlockArray;


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 66
    new-instance v0, Lcom/reandroid/arsc/chunk/SpecBlock;

    invoke-direct {v0}, Lcom/reandroid/arsc/chunk/SpecBlock;-><init>()V

    new-instance v1, Lcom/reandroid/arsc/array/TypeBlockArray;

    invoke-direct {v1}, Lcom/reandroid/arsc/array/TypeBlockArray;-><init>()V

    invoke-direct {p0, v0, v1}, Lcom/reandroid/arsc/container/SpecTypePair;-><init>(Lcom/reandroid/arsc/chunk/SpecBlock;Lcom/reandroid/arsc/array/TypeBlockArray;)V

    return-void
.end method

.method public constructor <init>(Lcom/reandroid/arsc/chunk/SpecBlock;Lcom/reandroid/arsc/array/TypeBlockArray;)V
    .locals 3

    .line 53
    invoke-direct {p0}, Lcom/reandroid/arsc/base/BlockContainer;-><init>()V

    .line 54
    iput-object p1, p0, Lcom/reandroid/arsc/container/SpecTypePair;->mSpecBlock:Lcom/reandroid/arsc/chunk/SpecBlock;

    .line 55
    iput-object p2, p0, Lcom/reandroid/arsc/container/SpecTypePair;->mTypeBlockArray:Lcom/reandroid/arsc/array/TypeBlockArray;

    const/4 v0, 0x2

    .line 57
    new-array v0, v0, [Lcom/reandroid/arsc/base/Block;

    const/4 v1, 0x0

    aput-object p1, v0, v1

    const/4 v2, 0x1

    aput-object p2, v0, v2

    iput-object v0, p0, Lcom/reandroid/arsc/container/SpecTypePair;->mChildes:[Lcom/reandroid/arsc/base/Block;

    .line 59
    invoke-virtual {p1, v1}, Lcom/reandroid/arsc/chunk/SpecBlock;->setIndex(I)V

    .line 60
    invoke-virtual {p2, v2}, Lcom/reandroid/arsc/array/TypeBlockArray;->setIndex(I)V

    .line 62
    invoke-virtual {p1, p0}, Lcom/reandroid/arsc/chunk/SpecBlock;->setParent(Lcom/reandroid/arsc/base/Block;)V

    .line 63
    invoke-virtual {p2, p0}, Lcom/reandroid/arsc/array/TypeBlockArray;->setParent(Lcom/reandroid/arsc/base/Block;)V

    return-void
.end method

.method static synthetic lambda$getEntries$0(IZLcom/reandroid/arsc/chunk/TypeBlock;)Lcom/reandroid/arsc/value/Entry;
    .locals 0

    .line 151
    invoke-virtual {p2, p0}, Lcom/reandroid/arsc/chunk/TypeBlock;->getEntry(I)Lcom/reandroid/arsc/value/Entry;

    move-result-object p0

    if-eqz p0, :cond_1

    if-eqz p1, :cond_0

    .line 152
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/Entry;->isNull()Z

    move-result p1

    if-nez p1, :cond_1

    :cond_0
    return-object p0

    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method private readTypeBlock(Lcom/reandroid/arsc/io/BlockReader;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 367
    iget-object p0, p0, Lcom/reandroid/arsc/container/SpecTypePair;->mTypeBlockArray:Lcom/reandroid/arsc/array/TypeBlockArray;

    invoke-virtual {p0}, Lcom/reandroid/arsc/array/TypeBlockArray;->createNext()Lcom/reandroid/arsc/base/Block;

    move-result-object p0

    check-cast p0, Lcom/reandroid/arsc/chunk/TypeBlock;

    .line 368
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/chunk/TypeBlock;->readBytes(Lcom/reandroid/arsc/io/BlockReader;)V

    return-void
.end method

.method private readUnexpectedNonSpecBlock(Lcom/reandroid/arsc/io/BlockReader;Lcom/reandroid/arsc/header/HeaderBlock;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 371
    new-instance p0, Ljava/io/IOException;

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "Unexpected block: "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2}, Lcom/reandroid/arsc/header/HeaderBlock;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, ", Should be: "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    sget-object p2, Lcom/reandroid/arsc/chunk/ChunkType;->SPEC:Lcom/reandroid/arsc/chunk/ChunkType;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
.end method


# virtual methods
.method public allValues()Ljava/util/Iterator;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/arsc/value/ValueItem;",
            ">;"
        }
    .end annotation

    .line 70
    new-instance v0, Lcom/reandroid/utils/collection/MergingIterator;

    new-instance v1, Lcom/reandroid/utils/collection/ComputeIterator;

    invoke-virtual {p0}, Lcom/reandroid/arsc/container/SpecTypePair;->getTypeBlocks()Ljava/util/Iterator;

    move-result-object p0

    new-instance v2, Lcom/reandroid/arsc/container/SpecTypePair$$ExternalSyntheticLambda1;

    invoke-direct {v2}, Lcom/reandroid/arsc/container/SpecTypePair$$ExternalSyntheticLambda1;-><init>()V

    invoke-direct {v1, p0, v2}, Lcom/reandroid/utils/collection/ComputeIterator;-><init>(Ljava/util/Iterator;Ljava/util/function/Function;)V

    invoke-direct {v0, v1}, Lcom/reandroid/utils/collection/MergingIterator;-><init>(Ljava/util/Iterator;)V

    return-object v0
.end method

.method public compareTo(Lcom/reandroid/arsc/container/SpecTypePair;)I
    .locals 0

    .line 432
    invoke-virtual {p0}, Lcom/reandroid/arsc/container/SpecTypePair;->getId()I

    move-result p0

    invoke-virtual {p1}, Lcom/reandroid/arsc/container/SpecTypePair;->getId()I

    move-result p1

    invoke-static {p0, p1}, Ljava/lang/Integer;->compare(II)I

    move-result p0

    return p0
.end method

.method public bridge synthetic compareTo(Ljava/lang/Object;)I
    .locals 0

    .line 47
    check-cast p1, Lcom/reandroid/arsc/container/SpecTypePair;

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/container/SpecTypePair;->compareTo(Lcom/reandroid/arsc/container/SpecTypePair;)I

    move-result p0

    return p0
.end method

.method public countTypeBlocks()I
    .locals 0

    .line 241
    invoke-virtual {p0}, Lcom/reandroid/arsc/container/SpecTypePair;->getTypeBlockArray()Lcom/reandroid/arsc/array/TypeBlockArray;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/arsc/array/TypeBlockArray;->size()I

    move-result p0

    return p0
.end method

.method public destroy()V
    .locals 1

    .line 181
    invoke-virtual {p0}, Lcom/reandroid/arsc/container/SpecTypePair;->getSpecBlock()Lcom/reandroid/arsc/chunk/SpecBlock;

    move-result-object v0

    invoke-virtual {v0}, Lcom/reandroid/arsc/chunk/SpecBlock;->destroy()V

    .line 182
    invoke-virtual {p0}, Lcom/reandroid/arsc/container/SpecTypePair;->getTypeBlockArray()Lcom/reandroid/arsc/array/TypeBlockArray;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/arsc/array/TypeBlockArray;->destroy()V

    return-void
.end method

.method public bridge synthetic fromJson(Lcom/reandroid/json/JSONItem;)V
    .locals 0

    .line 47
    check-cast p1, Lcom/reandroid/json/JSONObject;

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/container/SpecTypePair;->fromJson(Lcom/reandroid/json/JSONObject;)V

    return-void
.end method

.method public fromJson(Lcom/reandroid/json/JSONObject;)V
    .locals 2

    .line 408
    invoke-virtual {p0}, Lcom/reandroid/arsc/container/SpecTypePair;->getSpecBlock()Lcom/reandroid/arsc/chunk/SpecBlock;

    move-result-object v0

    const-string v1, "spec"

    invoke-virtual {p1, v1}, Lcom/reandroid/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lcom/reandroid/json/JSONObject;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/reandroid/arsc/chunk/SpecBlock;->fromJson(Lcom/reandroid/json/JSONObject;)V

    .line 409
    invoke-virtual {p0}, Lcom/reandroid/arsc/container/SpecTypePair;->getTypeBlockArray()Lcom/reandroid/arsc/array/TypeBlockArray;

    move-result-object p0

    const-string v0, "types"

    invoke-virtual {p1, v0}, Lcom/reandroid/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lcom/reandroid/json/JSONArray;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/array/TypeBlockArray;->fromJson(Lcom/reandroid/json/JSONArray;)V

    return-void
.end method

.method public getAnyEntry(Ljava/lang/String;)Lcom/reandroid/arsc/value/Entry;
    .locals 1

    .line 203
    invoke-virtual {p0}, Lcom/reandroid/arsc/container/SpecTypePair;->getTypeBlockArray()Lcom/reandroid/arsc/array/TypeBlockArray;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/arsc/array/TypeBlockArray;->iterator()Ljava/util/Iterator;

    move-result-object p0

    .line 204
    :cond_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 205
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/arsc/chunk/TypeBlock;

    if-eqz v0, :cond_0

    .line 209
    invoke-virtual {v0, p1}, Lcom/reandroid/arsc/chunk/TypeBlock;->getEntry(Ljava/lang/String;)Lcom/reandroid/arsc/value/Entry;

    move-result-object v0

    if-eqz v0, :cond_0

    return-object v0

    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method public getAnyEntry(S)Lcom/reandroid/arsc/value/Entry;
    .locals 3

    .line 186
    invoke-virtual {p0}, Lcom/reandroid/arsc/container/SpecTypePair;->getTypeBlockArray()Lcom/reandroid/arsc/array/TypeBlockArray;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/arsc/array/TypeBlockArray;->iterator()Ljava/util/Iterator;

    move-result-object p0

    const/4 v0, 0x0

    .line 187
    :cond_0
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    .line 188
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/reandroid/arsc/chunk/TypeBlock;

    .line 189
    invoke-virtual {v1, p1}, Lcom/reandroid/arsc/chunk/TypeBlock;->getEntry(S)Lcom/reandroid/arsc/value/Entry;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 193
    invoke-virtual {v1}, Lcom/reandroid/arsc/value/Entry;->isNull()Z

    move-result v2

    if-nez v2, :cond_1

    return-object v1

    :cond_1
    if-nez v0, :cond_0

    move-object v0, v1

    goto :goto_0

    :cond_2
    return-object v0
.end method

.method public getChildes()[Lcom/reandroid/arsc/base/Block;
    .locals 0

    .line 347
    iget-object p0, p0, Lcom/reandroid/arsc/container/SpecTypePair;->mChildes:[Lcom/reandroid/arsc/base/Block;

    return-object p0
.end method

.method public getChildesCount()I
    .locals 0

    .line 343
    iget-object p0, p0, Lcom/reandroid/arsc/container/SpecTypePair;->mChildes:[Lcom/reandroid/arsc/base/Block;

    array-length p0, p0

    return p0
.end method

.method public getEntries(I)Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/arsc/value/Entry;",
            ">;"
        }
    .end annotation

    const/4 v0, 0x0

    .line 147
    invoke-virtual {p0, p1, v0}, Lcom/reandroid/arsc/container/SpecTypePair;->getEntries(IZ)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public getEntries(IZ)Ljava/util/Iterator;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(IZ)",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/arsc/value/Entry;",
            ">;"
        }
    .end annotation

    .line 150
    new-instance v0, Lcom/reandroid/utils/collection/ComputeIterator;

    invoke-virtual {p0}, Lcom/reandroid/arsc/container/SpecTypePair;->getTypeBlocks()Ljava/util/Iterator;

    move-result-object p0

    new-instance v1, Lcom/reandroid/arsc/container/SpecTypePair$$ExternalSyntheticLambda0;

    invoke-direct {v1, p1, p2}, Lcom/reandroid/arsc/container/SpecTypePair$$ExternalSyntheticLambda0;-><init>(IZ)V

    invoke-direct {v0, p0, v1}, Lcom/reandroid/utils/collection/ComputeIterator;-><init>(Ljava/util/Iterator;Ljava/util/function/Function;)V

    return-object v0
.end method

.method public getEntry(Lcom/reandroid/arsc/value/ResConfig;I)Lcom/reandroid/arsc/value/Entry;
    .locals 0

    .line 220
    invoke-virtual {p0}, Lcom/reandroid/arsc/container/SpecTypePair;->getTypeBlockArray()Lcom/reandroid/arsc/array/TypeBlockArray;

    move-result-object p0

    invoke-virtual {p0, p1, p2}, Lcom/reandroid/arsc/array/TypeBlockArray;->getEntry(Lcom/reandroid/arsc/value/ResConfig;I)Lcom/reandroid/arsc/value/Entry;

    move-result-object p0

    return-object p0
.end method

.method public getEntry(Lcom/reandroid/arsc/value/ResConfig;Ljava/lang/String;)Lcom/reandroid/arsc/value/Entry;
    .locals 0

    .line 217
    invoke-virtual {p0}, Lcom/reandroid/arsc/container/SpecTypePair;->getTypeBlockArray()Lcom/reandroid/arsc/array/TypeBlockArray;

    move-result-object p0

    invoke-virtual {p0, p1, p2}, Lcom/reandroid/arsc/array/TypeBlockArray;->getEntry(Lcom/reandroid/arsc/value/ResConfig;Ljava/lang/String;)Lcom/reandroid/arsc/value/Entry;

    move-result-object p0

    return-object p0
.end method

.method public getEntry(SLjava/lang/String;)Lcom/reandroid/arsc/value/Entry;
    .locals 0

    .line 250
    invoke-virtual {p0}, Lcom/reandroid/arsc/container/SpecTypePair;->getTypeBlockArray()Lcom/reandroid/arsc/array/TypeBlockArray;

    move-result-object p0

    invoke-virtual {p0, p1, p2}, Lcom/reandroid/arsc/array/TypeBlockArray;->getEntry(SLjava/lang/String;)Lcom/reandroid/arsc/value/Entry;

    move-result-object p0

    return-object p0
.end method

.method public getHighestEntryCount()I
    .locals 0

    .line 374
    invoke-virtual {p0}, Lcom/reandroid/arsc/container/SpecTypePair;->getTypeBlockArray()Lcom/reandroid/arsc/array/TypeBlockArray;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/arsc/array/TypeBlockArray;->getHighestEntryCount()I

    move-result p0

    return p0
.end method

.method public getHighestEntryId()I
    .locals 0

    .line 377
    invoke-virtual {p0}, Lcom/reandroid/arsc/container/SpecTypePair;->getTypeBlockArray()Lcom/reandroid/arsc/array/TypeBlockArray;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/arsc/array/TypeBlockArray;->getHighestEntryId()I

    move-result p0

    return p0
.end method

.method public getId()I
    .locals 0

    .line 281
    iget-object p0, p0, Lcom/reandroid/arsc/container/SpecTypePair;->mSpecBlock:Lcom/reandroid/arsc/chunk/SpecBlock;

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/SpecBlock;->getId()I

    move-result p0

    return p0
.end method

.method public getOrCreateEntry(SLcom/reandroid/arsc/value/ResConfig;)Lcom/reandroid/arsc/value/Entry;
    .locals 0

    .line 247
    invoke-virtual {p0}, Lcom/reandroid/arsc/container/SpecTypePair;->getTypeBlockArray()Lcom/reandroid/arsc/array/TypeBlockArray;

    move-result-object p0

    invoke-virtual {p0, p1, p2}, Lcom/reandroid/arsc/array/TypeBlockArray;->getOrCreateEntry(SLcom/reandroid/arsc/value/ResConfig;)Lcom/reandroid/arsc/value/Entry;

    move-result-object p0

    return-object p0
.end method

.method public getOrCreateEntry(SLjava/lang/String;)Lcom/reandroid/arsc/value/Entry;
    .locals 0

    .line 244
    invoke-virtual {p0}, Lcom/reandroid/arsc/container/SpecTypePair;->getTypeBlockArray()Lcom/reandroid/arsc/array/TypeBlockArray;

    move-result-object p0

    invoke-virtual {p0, p1, p2}, Lcom/reandroid/arsc/array/TypeBlockArray;->getOrCreateEntry(SLjava/lang/String;)Lcom/reandroid/arsc/value/Entry;

    move-result-object p0

    return-object p0
.end method

.method public getOrCreateTypeBlock(Lcom/reandroid/arsc/value/ResConfig;)Lcom/reandroid/arsc/chunk/TypeBlock;
    .locals 0

    .line 256
    invoke-virtual {p0}, Lcom/reandroid/arsc/container/SpecTypePair;->getTypeBlockArray()Lcom/reandroid/arsc/array/TypeBlockArray;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/array/TypeBlockArray;->getOrCreate(Lcom/reandroid/arsc/value/ResConfig;)Lcom/reandroid/arsc/chunk/TypeBlock;

    move-result-object p0

    return-object p0
.end method

.method public getOrCreateTypeBlock(Ljava/lang/String;)Lcom/reandroid/arsc/chunk/TypeBlock;
    .locals 0

    .line 253
    invoke-virtual {p0}, Lcom/reandroid/arsc/container/SpecTypePair;->getTypeBlockArray()Lcom/reandroid/arsc/array/TypeBlockArray;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/array/TypeBlockArray;->getOrCreate(Ljava/lang/String;)Lcom/reandroid/arsc/chunk/TypeBlock;

    move-result-object p0

    return-object p0
.end method

.method public getPackageBlock()Lcom/reandroid/arsc/chunk/PackageBlock;
    .locals 1

    .line 305
    const-class v0, Lcom/reandroid/arsc/chunk/PackageBlock;

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/container/SpecTypePair;->getParent(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/reandroid/arsc/chunk/PackageBlock;

    return-object p0
.end method

.method public getResConfigs()Ljava/util/Iterator;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/arsc/value/ResConfig;",
            ">;"
        }
    .end annotation

    .line 268
    iget-object p0, p0, Lcom/reandroid/arsc/container/SpecTypePair;->mTypeBlockArray:Lcom/reandroid/arsc/array/TypeBlockArray;

    invoke-virtual {p0}, Lcom/reandroid/arsc/array/TypeBlockArray;->getResConfigs()Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public getResource(I)Lcom/reandroid/arsc/model/ResourceEntry;
    .locals 2

    const/4 v0, 0x0

    if-ltz p1, :cond_1

    .line 97
    invoke-virtual {p0}, Lcom/reandroid/arsc/container/SpecTypePair;->getHighestEntryId()I

    move-result v1

    if-gt p1, v1, :cond_1

    .line 100
    invoke-virtual {p0}, Lcom/reandroid/arsc/container/SpecTypePair;->getPackageBlock()Lcom/reandroid/arsc/chunk/PackageBlock;

    move-result-object v1

    if-nez v1, :cond_0

    return-object v0

    .line 104
    :cond_0
    invoke-virtual {v1}, Lcom/reandroid/arsc/chunk/PackageBlock;->getId()I

    move-result v0

    shl-int/lit8 v0, v0, 0x18

    .line 105
    invoke-virtual {p0}, Lcom/reandroid/arsc/container/SpecTypePair;->getId()I

    move-result p0

    shl-int/lit8 p0, p0, 0x10

    or-int/2addr v0, p0

    or-int/2addr v0, p1

    .line 107
    new-instance p0, Lcom/reandroid/arsc/model/ResourceEntry;

    invoke-direct {p0, v1, v0}, Lcom/reandroid/arsc/model/ResourceEntry;-><init>(Lcom/reandroid/arsc/chunk/PackageBlock;I)V

    return-object p0

    :cond_1
    return-object v0
.end method

.method public getResource(Ljava/lang/String;)Lcom/reandroid/arsc/model/ResourceEntry;
    .locals 3

    .line 110
    invoke-virtual {p0}, Lcom/reandroid/arsc/container/SpecTypePair;->getPackageBlock()Lcom/reandroid/arsc/chunk/PackageBlock;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return-object v1

    .line 114
    :cond_0
    invoke-virtual {v0}, Lcom/reandroid/arsc/chunk/PackageBlock;->getSpecStringPool()Lcom/reandroid/arsc/pool/SpecStringPool;

    move-result-object v2

    .line 116
    invoke-virtual {v2, p0, p1}, Lcom/reandroid/arsc/pool/SpecStringPool;->resolveResourceId(Lcom/reandroid/arsc/base/Block;Ljava/lang/String;)I

    move-result p0

    if-nez p0, :cond_1

    return-object v1

    .line 120
    :cond_1
    new-instance p1, Lcom/reandroid/arsc/model/ResourceEntry;

    invoke-direct {p1, v0, p0}, Lcom/reandroid/arsc/model/ResourceEntry;-><init>(Lcom/reandroid/arsc/chunk/PackageBlock;I)V

    return-object p1
.end method

.method public getResources()Ljava/util/Iterator;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/arsc/model/ResourceEntry;",
            ">;"
        }
    .end annotation

    .line 123
    invoke-virtual {p0}, Lcom/reandroid/arsc/container/SpecTypePair;->getPackageBlock()Lcom/reandroid/arsc/chunk/PackageBlock;

    move-result-object v0

    if-nez v0, :cond_0

    .line 125
    invoke-static {}, Lcom/reandroid/utils/collection/EmptyIterator;->of()Lcom/reandroid/utils/collection/EmptyIterator;

    move-result-object p0

    return-object p0

    .line 127
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/arsc/container/SpecTypePair;->getHighestEntryId()I

    move-result v1

    .line 128
    invoke-virtual {v0}, Lcom/reandroid/arsc/chunk/PackageBlock;->getId()I

    move-result v2

    shl-int/lit8 v2, v2, 0x18

    invoke-virtual {p0}, Lcom/reandroid/arsc/container/SpecTypePair;->getId()I

    move-result v3

    shl-int/lit8 v3, v3, 0x10

    or-int/2addr v2, v3

    .line 129
    new-instance v3, Lcom/reandroid/arsc/container/SpecTypePair$1;

    invoke-direct {v3, p0, v1, v2, v0}, Lcom/reandroid/arsc/container/SpecTypePair$1;-><init>(Lcom/reandroid/arsc/container/SpecTypePair;IILcom/reandroid/arsc/chunk/PackageBlock;)V

    return-object v3
.end method

.method public getSpecBlock()Lcom/reandroid/arsc/chunk/SpecBlock;
    .locals 0

    .line 299
    iget-object p0, p0, Lcom/reandroid/arsc/container/SpecTypePair;->mSpecBlock:Lcom/reandroid/arsc/chunk/SpecBlock;

    return-object p0
.end method

.method public getTypeBlock(Lcom/reandroid/arsc/value/ResConfig;)Lcom/reandroid/arsc/chunk/TypeBlock;
    .locals 0

    .line 262
    invoke-virtual {p0}, Lcom/reandroid/arsc/container/SpecTypePair;->getTypeBlockArray()Lcom/reandroid/arsc/array/TypeBlockArray;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/array/TypeBlockArray;->getTypeBlock(Lcom/reandroid/arsc/value/ResConfig;)Lcom/reandroid/arsc/chunk/TypeBlock;

    move-result-object p0

    return-object p0
.end method

.method public getTypeBlock(Ljava/lang/String;)Lcom/reandroid/arsc/chunk/TypeBlock;
    .locals 0

    .line 259
    invoke-virtual {p0}, Lcom/reandroid/arsc/container/SpecTypePair;->getTypeBlockArray()Lcom/reandroid/arsc/array/TypeBlockArray;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/array/TypeBlockArray;->getTypeBlock(Ljava/lang/String;)Lcom/reandroid/arsc/chunk/TypeBlock;

    move-result-object p0

    return-object p0
.end method

.method public getTypeBlockArray()Lcom/reandroid/arsc/array/TypeBlockArray;
    .locals 0

    .line 302
    iget-object p0, p0, Lcom/reandroid/arsc/container/SpecTypePair;->mTypeBlockArray:Lcom/reandroid/arsc/array/TypeBlockArray;

    return-object p0
.end method

.method public getTypeBlocks()Ljava/util/Iterator;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/arsc/chunk/TypeBlock;",
            ">;"
        }
    .end annotation

    .line 159
    invoke-virtual {p0}, Lcom/reandroid/arsc/container/SpecTypePair;->getTypeBlockArray()Lcom/reandroid/arsc/array/TypeBlockArray;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/arsc/array/TypeBlockArray;->iterator()Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public getTypeBlocks(Lcom/reandroid/arsc/value/ResConfig;)Ljava/util/Iterator;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/arsc/value/ResConfig;",
            ")",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/arsc/chunk/TypeBlock;",
            ">;"
        }
    .end annotation

    .line 165
    invoke-virtual {p0}, Lcom/reandroid/arsc/container/SpecTypePair;->getTypeBlockArray()Lcom/reandroid/arsc/array/TypeBlockArray;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/array/TypeBlockArray;->iterator(Lcom/reandroid/arsc/value/ResConfig;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public getTypeBlocks(Ljava/util/function/Predicate;)Ljava/util/Iterator;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/function/Predicate<",
            "Lcom/reandroid/arsc/chunk/TypeBlock;",
            ">;)",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/arsc/chunk/TypeBlock;",
            ">;"
        }
    .end annotation

    .line 162
    invoke-virtual {p0}, Lcom/reandroid/arsc/container/SpecTypePair;->getTypeBlockArray()Lcom/reandroid/arsc/array/TypeBlockArray;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/array/TypeBlockArray;->iterator(Ljava/util/function/Predicate;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public getTypeId()B
    .locals 0

    .line 278
    iget-object p0, p0, Lcom/reandroid/arsc/container/SpecTypePair;->mSpecBlock:Lcom/reandroid/arsc/chunk/SpecBlock;

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/SpecBlock;->getTypeId()B

    move-result p0

    return p0
.end method

.method public getTypeName()Ljava/lang/String;
    .locals 0

    .line 288
    invoke-virtual {p0}, Lcom/reandroid/arsc/container/SpecTypePair;->getTypeString()Lcom/reandroid/arsc/item/TypeString;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 290
    invoke-virtual {p0}, Lcom/reandroid/arsc/item/TypeString;->get()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public getTypeString()Lcom/reandroid/arsc/item/TypeString;
    .locals 1

    .line 380
    invoke-virtual {p0}, Lcom/reandroid/arsc/container/SpecTypePair;->getPackageBlock()Lcom/reandroid/arsc/chunk/PackageBlock;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 382
    invoke-virtual {v0}, Lcom/reandroid/arsc/chunk/PackageBlock;->getTypeStringPool()Lcom/reandroid/arsc/pool/TypeStringPool;

    move-result-object v0

    invoke-virtual {p0}, Lcom/reandroid/arsc/container/SpecTypePair;->getId()I

    move-result p0

    invoke-virtual {v0, p0}, Lcom/reandroid/arsc/pool/TypeStringPool;->getById(I)Lcom/reandroid/arsc/item/TypeString;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public hasComplexEntry()Ljava/lang/Boolean;
    .locals 0

    .line 168
    invoke-virtual {p0}, Lcom/reandroid/arsc/container/SpecTypePair;->getTypeBlockArray()Lcom/reandroid/arsc/array/TypeBlockArray;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/arsc/array/TypeBlockArray;->hasComplexEntry()Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public hasDuplicateResConfig(Z)Z
    .locals 0

    .line 274
    iget-object p0, p0, Lcom/reandroid/arsc/container/SpecTypePair;->mTypeBlockArray:Lcom/reandroid/arsc/array/TypeBlockArray;

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/array/TypeBlockArray;->hasDuplicateResConfig(Z)Z

    move-result p0

    return p0
.end method

.method public isEmpty()Z
    .locals 0

    .line 238
    invoke-virtual {p0}, Lcom/reandroid/arsc/container/SpecTypePair;->getTypeBlockArray()Lcom/reandroid/arsc/array/TypeBlockArray;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/arsc/array/TypeBlockArray;->isEmpty()Z

    move-result p0

    return p0
.end method

.method public isEqualTypeName(Ljava/lang/String;)Z
    .locals 0

    .line 295
    invoke-virtual {p0}, Lcom/reandroid/arsc/container/SpecTypePair;->getTypeName()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0, p1}, Lcom/reandroid/arsc/chunk/TypeBlock;->isEqualTypeName(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public isTypeAttr()Z
    .locals 0

    .line 82
    invoke-virtual {p0}, Lcom/reandroid/arsc/container/SpecTypePair;->getTypeString()Lcom/reandroid/arsc/item/TypeString;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 84
    invoke-virtual {p0}, Lcom/reandroid/arsc/item/TypeString;->isTypeAttr()Z

    move-result p0

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public isTypeId()Z
    .locals 0

    .line 90
    invoke-virtual {p0}, Lcom/reandroid/arsc/container/SpecTypePair;->getTypeString()Lcom/reandroid/arsc/item/TypeString;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 92
    invoke-virtual {p0}, Lcom/reandroid/arsc/item/TypeString;->isTypeId()Z

    move-result p0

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
            "Lcom/reandroid/arsc/chunk/TypeBlock;",
            ">;"
        }
    .end annotation

    .line 335
    invoke-virtual {p0}, Lcom/reandroid/arsc/container/SpecTypePair;->getTypeBlockArray()Lcom/reandroid/arsc/array/TypeBlockArray;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/arsc/array/TypeBlockArray;->iterator()Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public iteratorNonEmpty()Ljava/util/Iterator;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/arsc/chunk/TypeBlock;",
            ">;"
        }
    .end annotation

    .line 271
    iget-object p0, p0, Lcom/reandroid/arsc/container/SpecTypePair;->mTypeBlockArray:Lcom/reandroid/arsc/array/TypeBlockArray;

    invoke-virtual {p0}, Lcom/reandroid/arsc/array/TypeBlockArray;->iteratorNonEmpty()Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public linkSpecStringsInternal(Lcom/reandroid/arsc/pool/SpecStringPool;)V
    .locals 1

    .line 176
    invoke-virtual {p0}, Lcom/reandroid/arsc/container/SpecTypePair;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/arsc/chunk/TypeBlock;

    .line 177
    invoke-virtual {v0}, Lcom/reandroid/arsc/chunk/TypeBlock;->getEntryArray()Lcom/reandroid/arsc/list/EntryItemList;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/reandroid/arsc/list/EntryItemList;->linkSpecStringsInternal(Lcom/reandroid/arsc/pool/SpecStringPool;)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public linkTableStringsInternal(Lcom/reandroid/arsc/pool/TableStringPool;)V
    .locals 1

    .line 171
    invoke-virtual {p0}, Lcom/reandroid/arsc/container/SpecTypePair;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/arsc/chunk/TypeBlock;

    .line 172
    invoke-virtual {v0}, Lcom/reandroid/arsc/chunk/TypeBlock;->getEntryArray()Lcom/reandroid/arsc/list/EntryItemList;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/reandroid/arsc/list/EntryItemList;->linkTableStringsInternal(Lcom/reandroid/arsc/pool/TableStringPool;)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public listEntries(I)Ljava/util/List;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Ljava/util/List<",
            "Lcom/reandroid/arsc/value/Entry;",
            ">;"
        }
    .end annotation

    .line 308
    new-instance v0, Lcom/reandroid/utils/collection/ArrayCollection;

    invoke-direct {v0}, Lcom/reandroid/utils/collection/ArrayCollection;-><init>()V

    .line 309
    iget-object p0, p0, Lcom/reandroid/arsc/container/SpecTypePair;->mTypeBlockArray:Lcom/reandroid/arsc/array/TypeBlockArray;

    const/4 v1, 0x1

    invoke-virtual {p0, v1}, Lcom/reandroid/arsc/array/TypeBlockArray;->iterator(Z)Ljava/util/Iterator;

    move-result-object p0

    .line 310
    :cond_0
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 311
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/reandroid/arsc/chunk/TypeBlock;

    .line 312
    invoke-virtual {v1, p1}, Lcom/reandroid/arsc/chunk/TypeBlock;->getEntry(I)Lcom/reandroid/arsc/value/Entry;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 313
    invoke-virtual {v1}, Lcom/reandroid/arsc/value/Entry;->isNull()Z

    move-result v2

    if-nez v2, :cond_0

    .line 316
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_1
    return-object v0
.end method

.method public listEntries(Ljava/lang/String;)Ljava/util/List;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Lcom/reandroid/arsc/value/Entry;",
            ">;"
        }
    .end annotation

    .line 321
    new-instance v0, Lcom/reandroid/utils/collection/ArrayCollection;

    invoke-direct {v0}, Lcom/reandroid/utils/collection/ArrayCollection;-><init>()V

    .line 322
    iget-object p0, p0, Lcom/reandroid/arsc/container/SpecTypePair;->mTypeBlockArray:Lcom/reandroid/arsc/array/TypeBlockArray;

    const/4 v1, 0x1

    invoke-virtual {p0, v1}, Lcom/reandroid/arsc/array/TypeBlockArray;->iterator(Z)Ljava/util/Iterator;

    move-result-object p0

    .line 323
    :cond_0
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 324
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/reandroid/arsc/chunk/TypeBlock;

    .line 325
    invoke-virtual {v1, p1}, Lcom/reandroid/arsc/chunk/TypeBlock;->getEntry(Ljava/lang/String;)Lcom/reandroid/arsc/value/Entry;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 327
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_1
    return-object v0
.end method

.method public listResConfig()Ljava/util/Set;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Lcom/reandroid/arsc/value/ResConfig;",
            ">;"
        }
    .end annotation

    .line 265
    iget-object p0, p0, Lcom/reandroid/arsc/container/SpecTypePair;->mTypeBlockArray:Lcom/reandroid/arsc/array/TypeBlockArray;

    invoke-virtual {p0}, Lcom/reandroid/arsc/array/TypeBlockArray;->listResConfig()Ljava/util/Set;

    move-result-object p0

    return-object p0
.end method

.method public merge(Lcom/reandroid/arsc/container/SpecTypePair;)V
    .locals 3

    if-eqz p1, :cond_1

    if-eq p1, p0, :cond_1

    .line 423
    invoke-virtual {p0}, Lcom/reandroid/arsc/container/SpecTypePair;->getTypeId()B

    move-result v0

    invoke-virtual {p1}, Lcom/reandroid/arsc/container/SpecTypePair;->getTypeId()B

    move-result v1

    if-ne v0, v1, :cond_0

    .line 427
    invoke-virtual {p0}, Lcom/reandroid/arsc/container/SpecTypePair;->getSpecBlock()Lcom/reandroid/arsc/chunk/SpecBlock;

    move-result-object v0

    invoke-virtual {p1}, Lcom/reandroid/arsc/container/SpecTypePair;->getSpecBlock()Lcom/reandroid/arsc/chunk/SpecBlock;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/reandroid/arsc/chunk/SpecBlock;->merge(Lcom/reandroid/arsc/chunk/SpecBlock;)V

    .line 428
    invoke-virtual {p0}, Lcom/reandroid/arsc/container/SpecTypePair;->getTypeBlockArray()Lcom/reandroid/arsc/array/TypeBlockArray;

    move-result-object p0

    invoke-virtual {p1}, Lcom/reandroid/arsc/container/SpecTypePair;->getTypeBlockArray()Lcom/reandroid/arsc/array/TypeBlockArray;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/array/TypeBlockArray;->merge(Lcom/reandroid/arsc/array/TypeBlockArray;)V

    return-void

    .line 424
    :cond_0
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Can not merge different id types: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 425
    invoke-virtual {p0}, Lcom/reandroid/arsc/container/SpecTypePair;->getTypeId()B

    move-result p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v1, "!="

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p1}, Lcom/reandroid/arsc/container/SpecTypePair;->getTypeId()B

    move-result p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_1
    return-void
.end method

.method public onReadBytes(Lcom/reandroid/arsc/io/BlockReader;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 352
    invoke-virtual {p1}, Lcom/reandroid/arsc/io/BlockReader;->readHeaderBlock()Lcom/reandroid/arsc/header/InfoHeader;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    .line 356
    :cond_0
    invoke-virtual {v0}, Lcom/reandroid/arsc/header/HeaderBlock;->getChunkType()Lcom/reandroid/arsc/chunk/ChunkType;

    move-result-object v1

    .line 357
    sget-object v2, Lcom/reandroid/arsc/chunk/ChunkType;->TYPE:Lcom/reandroid/arsc/chunk/ChunkType;

    if-ne v1, v2, :cond_1

    .line 358
    invoke-direct {p0, p1}, Lcom/reandroid/arsc/container/SpecTypePair;->readTypeBlock(Lcom/reandroid/arsc/io/BlockReader;)V

    return-void

    .line 361
    :cond_1
    sget-object v2, Lcom/reandroid/arsc/chunk/ChunkType;->SPEC:Lcom/reandroid/arsc/chunk/ChunkType;

    if-eq v1, v2, :cond_2

    .line 362
    invoke-direct {p0, p1, v0}, Lcom/reandroid/arsc/container/SpecTypePair;->readUnexpectedNonSpecBlock(Lcom/reandroid/arsc/io/BlockReader;Lcom/reandroid/arsc/header/HeaderBlock;)V

    .line 364
    :cond_2
    iget-object p0, p0, Lcom/reandroid/arsc/container/SpecTypePair;->mSpecBlock:Lcom/reandroid/arsc/chunk/SpecBlock;

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/chunk/SpecBlock;->readBytes(Lcom/reandroid/arsc/io/BlockReader;)V

    return-void
.end method

.method protected onRefreshed()V
    .locals 0

    return-void
.end method

.method public removeEmptyTypeBlocks()V
    .locals 0

    .line 235
    invoke-virtual {p0}, Lcom/reandroid/arsc/container/SpecTypePair;->getTypeBlockArray()Lcom/reandroid/arsc/array/TypeBlockArray;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/arsc/array/TypeBlockArray;->removeEmptyBlocks()V

    return-void
.end method

.method public removeNullEntries(I)Z
    .locals 1

    const v0, 0xffff

    and-int/2addr p1, v0

    .line 227
    invoke-virtual {p0}, Lcom/reandroid/arsc/container/SpecTypePair;->getTypeBlockArray()Lcom/reandroid/arsc/array/TypeBlockArray;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/reandroid/arsc/array/TypeBlockArray;->removeNullEntries(I)Z

    move-result v0

    if-nez v0, :cond_0

    const/4 p0, 0x0

    return p0

    .line 231
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/arsc/container/SpecTypePair;->getSpecBlock()Lcom/reandroid/arsc/chunk/SpecBlock;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/chunk/SpecBlock;->setEntryCount(I)V

    const/4 p0, 0x1

    return p0
.end method

.method public serializePublicXml(Lorg/xmlpull/v1/XmlSerializer;)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 388
    invoke-virtual {p0}, Lcom/reandroid/arsc/container/SpecTypePair;->getHighestEntryId()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/container/SpecTypePair;->getResource(I)Lcom/reandroid/arsc/model/ResourceEntry;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 391
    invoke-virtual {v0, p1}, Lcom/reandroid/arsc/model/ResourceEntry;->serializePublicXml(Lorg/xmlpull/v1/XmlSerializer;)Z

    move-result v1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    .line 393
    :goto_0
    invoke-virtual {p0}, Lcom/reandroid/arsc/container/SpecTypePair;->getResources()Ljava/util/Iterator;

    move-result-object p0

    .line 394
    :cond_1
    :goto_1
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3

    .line 395
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/reandroid/arsc/model/ResourceEntry;

    if-eqz v1, :cond_2

    .line 396
    invoke-virtual {v2, v0}, Lcom/reandroid/arsc/model/ResourceEntry;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_1

    .line 399
    :cond_2
    invoke-virtual {v2, p1}, Lcom/reandroid/arsc/model/ResourceEntry;->serializePublicXml(Lorg/xmlpull/v1/XmlSerializer;)Z

    goto :goto_1

    :cond_3
    return-void
.end method

.method public setTypeId(B)V
    .locals 1

    .line 284
    iget-object v0, p0, Lcom/reandroid/arsc/container/SpecTypePair;->mSpecBlock:Lcom/reandroid/arsc/chunk/SpecBlock;

    invoke-virtual {v0, p1}, Lcom/reandroid/arsc/chunk/SpecBlock;->setTypeId(B)V

    .line 285
    iget-object p0, p0, Lcom/reandroid/arsc/container/SpecTypePair;->mTypeBlockArray:Lcom/reandroid/arsc/array/TypeBlockArray;

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/array/TypeBlockArray;->setTypeId(B)V

    return-void
.end method

.method public sortTypes()V
    .locals 0

    .line 223
    invoke-virtual {p0}, Lcom/reandroid/arsc/container/SpecTypePair;->getTypeBlockArray()Lcom/reandroid/arsc/array/TypeBlockArray;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/arsc/array/TypeBlockArray;->sort()V

    return-void
.end method

.method public bridge synthetic toJson()Lcom/reandroid/json/JSONItem;
    .locals 0

    .line 47
    invoke-virtual {p0}, Lcom/reandroid/arsc/container/SpecTypePair;->toJson()Lcom/reandroid/json/JSONObject;

    move-result-object p0

    return-object p0
.end method

.method public toJson()Lcom/reandroid/json/JSONObject;
    .locals 1

    const/4 v0, 0x0

    .line 404
    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/container/SpecTypePair;->toJson(Z)Lcom/reandroid/json/JSONObject;

    move-result-object p0

    return-object p0
.end method

.method public toJson(Z)Lcom/reandroid/json/JSONObject;
    .locals 3

    .line 412
    new-instance v0, Lcom/reandroid/json/JSONObject;

    invoke-direct {v0}, Lcom/reandroid/json/JSONObject;-><init>()V

    .line 413
    invoke-virtual {p0}, Lcom/reandroid/arsc/container/SpecTypePair;->getSpecBlock()Lcom/reandroid/arsc/chunk/SpecBlock;

    move-result-object v1

    invoke-virtual {v1}, Lcom/reandroid/arsc/chunk/SpecBlock;->toJson()Lcom/reandroid/json/JSONObject;

    move-result-object v1

    const-string v2, "spec"

    invoke-virtual {v0, v2, v1}, Lcom/reandroid/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lcom/reandroid/json/JSONObject;

    if-nez p1, :cond_0

    .line 415
    invoke-virtual {p0}, Lcom/reandroid/arsc/container/SpecTypePair;->getTypeBlockArray()Lcom/reandroid/arsc/array/TypeBlockArray;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/arsc/array/TypeBlockArray;->toJson()Lcom/reandroid/json/JSONArray;

    move-result-object p0

    const-string p1, "types"

    invoke-virtual {v0, p1, p0}, Lcom/reandroid/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lcom/reandroid/json/JSONObject;

    :cond_0
    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 436
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 437
    invoke-virtual {p0}, Lcom/reandroid/arsc/container/SpecTypePair;->getTypeId()B

    move-result v1

    invoke-static {v1}, Lcom/reandroid/utils/HexUtil;->toHex2(B)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 438
    const-string v1, " ("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 439
    invoke-virtual {p0}, Lcom/reandroid/arsc/container/SpecTypePair;->getTypeString()Lcom/reandroid/arsc/item/TypeString;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 441
    invoke-virtual {v1}, Lcom/reandroid/arsc/item/TypeString;->get()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 443
    :cond_0
    const-string v1, "null"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 445
    :goto_0
    const-string v1, ") config count="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 446
    invoke-virtual {p0}, Lcom/reandroid/arsc/container/SpecTypePair;->getTypeBlockArray()Lcom/reandroid/arsc/array/TypeBlockArray;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/arsc/array/TypeBlockArray;->size()I

    move-result p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 447
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public trimConfigSizes(I)V
    .locals 1

    .line 74
    invoke-virtual {p0}, Lcom/reandroid/arsc/container/SpecTypePair;->getTypeBlocks()Ljava/util/Iterator;

    move-result-object p0

    .line 75
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 76
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/arsc/chunk/TypeBlock;

    invoke-virtual {v0}, Lcom/reandroid/arsc/chunk/TypeBlock;->getResConfig()Lcom/reandroid/arsc/value/ResConfig;

    move-result-object v0

    .line 77
    invoke-virtual {v0, p1}, Lcom/reandroid/arsc/value/ResConfig;->trimToSize(I)Z

    goto :goto_0

    :cond_0
    return-void
.end method
