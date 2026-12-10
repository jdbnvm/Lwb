.class public Lcom/reandroid/arsc/array/TypeBlockArray;
.super Lcom/reandroid/arsc/base/BlockArray;
.source "TypeBlockArray.java"

# interfaces
.implements Lcom/reandroid/json/JSONConvert;
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/reandroid/arsc/base/BlockArray<",
        "Lcom/reandroid/arsc/chunk/TypeBlock;",
        ">;",
        "Lcom/reandroid/json/JSONConvert<",
        "Lcom/reandroid/json/JSONArray;",
        ">;",
        "Ljava/util/Comparator<",
        "Lcom/reandroid/arsc/chunk/TypeBlock;",
        ">;"
    }
.end annotation


# instance fields
.field private mHasComplexEntry:Ljava/lang/Boolean;

.field private mQualifiersMap:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/reandroid/arsc/chunk/TypeBlock;",
            ">;"
        }
    .end annotation
.end field

.field private mTypeId:B


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 49
    invoke-direct {p0}, Lcom/reandroid/arsc/base/BlockArray;-><init>()V

    return-void
.end method

.method private buildQualifiersMap()V
    .locals 3

    .line 200
    new-instance v0, Ljava/util/HashMap;

    invoke-virtual {p0}, Lcom/reandroid/arsc/array/TypeBlockArray;->size()I

    move-result v1

    invoke-direct {v0, v1}, Ljava/util/HashMap;-><init>(I)V

    .line 201
    iput-object v0, p0, Lcom/reandroid/arsc/array/TypeBlockArray;->mQualifiersMap:Ljava/util/Map;

    .line 202
    invoke-virtual {p0}, Lcom/reandroid/arsc/array/TypeBlockArray;->iterator()Ljava/util/Iterator;

    move-result-object p0

    .line 203
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 204
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/reandroid/arsc/chunk/TypeBlock;

    .line 205
    invoke-virtual {v1}, Lcom/reandroid/arsc/chunk/TypeBlock;->getQualifiers()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    :cond_0
    return-void
.end method

.method private getFromQualifiersMap(Ljava/lang/String;)Lcom/reandroid/arsc/chunk/TypeBlock;
    .locals 2

    .line 164
    iget-object v0, p0, Lcom/reandroid/arsc/array/TypeBlockArray;->mQualifiersMap:Ljava/util/Map;

    if-nez v0, :cond_0

    .line 166
    invoke-direct {p0}, Lcom/reandroid/arsc/array/TypeBlockArray;->buildQualifiersMap()V

    .line 167
    iget-object p0, p0, Lcom/reandroid/arsc/array/TypeBlockArray;->mQualifiersMap:Ljava/util/Map;

    .line 168
    invoke-interface {p0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/reandroid/arsc/chunk/TypeBlock;

    return-object p0

    .line 170
    :cond_0
    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/arsc/chunk/TypeBlock;

    if-eqz v0, :cond_2

    .line 171
    invoke-virtual {v0}, Lcom/reandroid/arsc/chunk/TypeBlock;->getQualifiers()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 172
    invoke-virtual {v0}, Lcom/reandroid/arsc/chunk/TypeBlock;->getParent()Lcom/reandroid/arsc/base/Block;

    move-result-object v1

    if-nez v1, :cond_2

    .line 173
    :cond_1
    invoke-direct {p0}, Lcom/reandroid/arsc/array/TypeBlockArray;->buildQualifiersMap()V

    .line 174
    iget-object p0, p0, Lcom/reandroid/arsc/array/TypeBlockArray;->mQualifiersMap:Ljava/util/Map;

    .line 175
    invoke-interface {p0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/reandroid/arsc/chunk/TypeBlock;

    return-object p0

    :cond_2
    return-object v0
.end method

.method private getSpecBlock()Lcom/reandroid/arsc/chunk/SpecBlock;
    .locals 1

    .line 288
    const-class v0, Lcom/reandroid/arsc/container/SpecTypePair;

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/array/TypeBlockArray;->getParent(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/reandroid/arsc/container/SpecTypePair;

    if-eqz p0, :cond_0

    .line 290
    invoke-virtual {p0}, Lcom/reandroid/arsc/container/SpecTypePair;->getSpecBlock()Lcom/reandroid/arsc/chunk/SpecBlock;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method static synthetic lambda$iterator$1(Lcom/reandroid/arsc/value/ResConfig;Lcom/reandroid/arsc/chunk/TypeBlock;)Z
    .locals 0

    .line 267
    invoke-virtual {p1}, Lcom/reandroid/arsc/chunk/TypeBlock;->getResConfig()Lcom/reandroid/arsc/value/ResConfig;

    move-result-object p1

    invoke-virtual {p1, p0}, Lcom/reandroid/arsc/value/ResConfig;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method static synthetic lambda$iteratorNonEmpty$0(Lcom/reandroid/arsc/chunk/TypeBlock;)Z
    .locals 1

    if-eqz p0, :cond_0

    .line 260
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/TypeBlock;->isNull()Z

    move-result v0

    if-nez v0, :cond_0

    .line 263
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/TypeBlock;->isEmpty()Z

    move-result p0

    xor-int/lit8 p0, p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method private readTypeBlockArray(Lcom/reandroid/arsc/io/BlockReader;)Z
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 321
    invoke-virtual {p1}, Lcom/reandroid/arsc/io/BlockReader;->readHeaderBlock()Lcom/reandroid/arsc/header/InfoHeader;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 325
    :cond_0
    invoke-virtual {v0}, Lcom/reandroid/arsc/header/HeaderBlock;->getChunkType()Lcom/reandroid/arsc/chunk/ChunkType;

    move-result-object v0

    .line 326
    sget-object v2, Lcom/reandroid/arsc/chunk/ChunkType;->TYPE:Lcom/reandroid/arsc/chunk/ChunkType;

    if-eq v0, v2, :cond_1

    return v1

    .line 329
    :cond_1
    invoke-static {p1}, Lcom/reandroid/arsc/header/TypeHeader;->read(Lcom/reandroid/arsc/io/BlockReader;)Lcom/reandroid/arsc/header/TypeHeader;

    move-result-object v0

    .line 330
    invoke-virtual {p0}, Lcom/reandroid/arsc/array/TypeBlockArray;->getTypeId()B

    move-result v2

    if-eqz v2, :cond_2

    .line 331
    invoke-virtual {v0}, Lcom/reandroid/arsc/header/TypeHeader;->getId()Lcom/reandroid/arsc/item/ByteItem;

    move-result-object v0

    invoke-virtual {v0}, Lcom/reandroid/arsc/item/ByteItem;->get()I

    move-result v0

    if-eq v0, v2, :cond_2

    return v1

    .line 334
    :cond_2
    invoke-virtual {p1}, Lcom/reandroid/arsc/io/BlockReader;->getPosition()I

    move-result v0

    .line 335
    invoke-virtual {p0}, Lcom/reandroid/arsc/array/TypeBlockArray;->createNext()Lcom/reandroid/arsc/base/Block;

    move-result-object p0

    check-cast p0, Lcom/reandroid/arsc/chunk/TypeBlock;

    .line 336
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/chunk/TypeBlock;->readBytes(Lcom/reandroid/arsc/io/BlockReader;)V

    .line 337
    invoke-virtual {p1}, Lcom/reandroid/arsc/io/BlockReader;->getPosition()I

    move-result p0

    if-le p0, v0, :cond_3

    const/4 p0, 0x1

    return p0

    :cond_3
    return v1
.end method


# virtual methods
.method public compare(Lcom/reandroid/arsc/chunk/TypeBlock;Lcom/reandroid/arsc/chunk/TypeBlock;)I
    .locals 0

    .line 416
    invoke-virtual {p1, p2}, Lcom/reandroid/arsc/chunk/TypeBlock;->compareTo(Lcom/reandroid/arsc/chunk/TypeBlock;)I

    move-result p0

    return p0
.end method

.method public bridge synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 0

    .line 42
    check-cast p1, Lcom/reandroid/arsc/chunk/TypeBlock;

    check-cast p2, Lcom/reandroid/arsc/chunk/TypeBlock;

    invoke-virtual {p0, p1, p2}, Lcom/reandroid/arsc/array/TypeBlockArray;->compare(Lcom/reandroid/arsc/chunk/TypeBlock;Lcom/reandroid/arsc/chunk/TypeBlock;)I

    move-result p0

    return p0
.end method

.method public destroy()V
    .locals 2

    .line 65
    invoke-virtual {p0}, Lcom/reandroid/arsc/array/TypeBlockArray;->listItems()Ljava/lang/Iterable;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/reandroid/arsc/chunk/TypeBlock;

    if-eqz v1, :cond_0

    .line 67
    invoke-virtual {v1}, Lcom/reandroid/arsc/chunk/TypeBlock;->destroy()V

    goto :goto_0

    .line 70
    :cond_1
    invoke-virtual {p0}, Lcom/reandroid/arsc/array/TypeBlockArray;->clear()V

    return-void
.end method

.method public fromJson(Lcom/reandroid/json/JSONArray;)V
    .locals 4

    if-eqz p1, :cond_0

    .line 398
    invoke-virtual {p1}, Lcom/reandroid/json/JSONArray;->length()I

    move-result v0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_0

    .line 400
    invoke-virtual {p0}, Lcom/reandroid/arsc/array/TypeBlockArray;->createNext()Lcom/reandroid/arsc/base/Block;

    move-result-object v2

    check-cast v2, Lcom/reandroid/arsc/chunk/TypeBlock;

    invoke-virtual {p1, v1}, Lcom/reandroid/json/JSONArray;->getJSONObject(I)Lcom/reandroid/json/JSONObject;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/reandroid/arsc/chunk/TypeBlock;->fromJson(Lcom/reandroid/json/JSONObject;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public bridge synthetic fromJson(Lcom/reandroid/json/JSONItem;)V
    .locals 0

    .line 42
    check-cast p1, Lcom/reandroid/json/JSONArray;

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/array/TypeBlockArray;->fromJson(Lcom/reandroid/json/JSONArray;)V

    return-void
.end method

.method public getEntry(Lcom/reandroid/arsc/value/ResConfig;I)Lcom/reandroid/arsc/value/Entry;
    .locals 0

    .line 117
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/array/TypeBlockArray;->getTypeBlock(Lcom/reandroid/arsc/value/ResConfig;)Lcom/reandroid/arsc/chunk/TypeBlock;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 119
    invoke-virtual {p0, p2}, Lcom/reandroid/arsc/chunk/TypeBlock;->getEntry(I)Lcom/reandroid/arsc/value/Entry;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public getEntry(Lcom/reandroid/arsc/value/ResConfig;Ljava/lang/String;)Lcom/reandroid/arsc/value/Entry;
    .locals 0

    .line 110
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/array/TypeBlockArray;->getTypeBlock(Lcom/reandroid/arsc/value/ResConfig;)Lcom/reandroid/arsc/chunk/TypeBlock;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 112
    invoke-virtual {p0, p2}, Lcom/reandroid/arsc/chunk/TypeBlock;->getEntry(Ljava/lang/String;)Lcom/reandroid/arsc/value/Entry;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public getEntry(SLjava/lang/String;)Lcom/reandroid/arsc/value/Entry;
    .locals 0

    .line 103
    invoke-virtual {p0, p2}, Lcom/reandroid/arsc/array/TypeBlockArray;->getTypeBlock(Ljava/lang/String;)Lcom/reandroid/arsc/chunk/TypeBlock;

    move-result-object p0

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 107
    :cond_0
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/chunk/TypeBlock;->getEntry(S)Lcom/reandroid/arsc/value/Entry;

    move-result-object p0

    return-object p0
.end method

.method public getHighestEntryCount()I
    .locals 2

    .line 353
    invoke-virtual {p0}, Lcom/reandroid/arsc/array/TypeBlockArray;->iterator()Ljava/util/Iterator;

    move-result-object p0

    const/4 v0, 0x0

    .line 354
    :cond_0
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 355
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/reandroid/arsc/chunk/TypeBlock;

    .line 356
    invoke-virtual {v1}, Lcom/reandroid/arsc/chunk/TypeBlock;->getEntryArray()Lcom/reandroid/arsc/list/EntryItemList;

    move-result-object v1

    invoke-virtual {v1}, Lcom/reandroid/arsc/list/EntryItemList;->size()I

    move-result v1

    if-le v1, v0, :cond_0

    move v0, v1

    goto :goto_0

    :cond_1
    return v0
.end method

.method public getHighestEntryId()I
    .locals 2

    .line 341
    invoke-virtual {p0}, Lcom/reandroid/arsc/array/TypeBlockArray;->iterator()Ljava/util/Iterator;

    move-result-object p0

    const/4 v0, -0x1

    .line 342
    :cond_0
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 343
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/reandroid/arsc/chunk/TypeBlock;

    .line 344
    invoke-virtual {v1}, Lcom/reandroid/arsc/chunk/TypeBlock;->getEntryArray()Lcom/reandroid/arsc/list/EntryItemList;

    move-result-object v1

    invoke-virtual {v1}, Lcom/reandroid/arsc/list/EntryItemList;->getHighestEntryId()I

    move-result v1

    if-le v1, v0, :cond_0

    move v0, v1

    goto :goto_0

    :cond_1
    return v0
.end method

.method public getOrCreate(Lcom/reandroid/arsc/value/ResConfig;)Lcom/reandroid/arsc/chunk/TypeBlock;
    .locals 1

    .line 124
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/array/TypeBlockArray;->getTypeBlock(Lcom/reandroid/arsc/value/ResConfig;)Lcom/reandroid/arsc/chunk/TypeBlock;

    move-result-object v0

    if-eqz v0, :cond_0

    return-object v0

    .line 128
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/arsc/array/TypeBlockArray;->createNext()Lcom/reandroid/arsc/base/Block;

    move-result-object v0

    check-cast v0, Lcom/reandroid/arsc/chunk/TypeBlock;

    .line 129
    invoke-virtual {p0}, Lcom/reandroid/arsc/array/TypeBlockArray;->getTypeId()B

    move-result p0

    and-int/lit16 p0, p0, 0xff

    invoke-virtual {v0, p0}, Lcom/reandroid/arsc/chunk/TypeBlock;->setId(I)V

    .line 130
    invoke-virtual {v0}, Lcom/reandroid/arsc/chunk/TypeBlock;->getResConfig()Lcom/reandroid/arsc/value/ResConfig;

    move-result-object p0

    .line 131
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/value/ResConfig;->copyFrom(Lcom/reandroid/arsc/value/ResConfig;)V

    return-object v0
.end method

.method public getOrCreate(Ljava/lang/String;)Lcom/reandroid/arsc/chunk/TypeBlock;
    .locals 1

    .line 135
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/array/TypeBlockArray;->getTypeBlock(Ljava/lang/String;)Lcom/reandroid/arsc/chunk/TypeBlock;

    move-result-object v0

    if-eqz v0, :cond_0

    return-object v0

    .line 139
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/arsc/array/TypeBlockArray;->getHighestEntryCount()I

    move-result v0

    .line 140
    invoke-virtual {p0}, Lcom/reandroid/arsc/array/TypeBlockArray;->createNext()Lcom/reandroid/arsc/base/Block;

    move-result-object p0

    check-cast p0, Lcom/reandroid/arsc/chunk/TypeBlock;

    .line 141
    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/chunk/TypeBlock;->ensureEntriesCount(I)V

    .line 142
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/TypeBlock;->getResConfig()Lcom/reandroid/arsc/value/ResConfig;

    move-result-object v0

    .line 143
    invoke-virtual {v0, p1}, Lcom/reandroid/arsc/value/ResConfig;->parseQualifiers(Ljava/lang/String;)[Ljava/lang/String;

    return-object p0
.end method

.method public getOrCreateEntry(SLcom/reandroid/arsc/value/ResConfig;)Lcom/reandroid/arsc/value/Entry;
    .locals 0

    .line 91
    invoke-virtual {p0, p2}, Lcom/reandroid/arsc/array/TypeBlockArray;->getOrCreate(Lcom/reandroid/arsc/value/ResConfig;)Lcom/reandroid/arsc/chunk/TypeBlock;

    move-result-object p0

    const p2, 0xffff

    and-int/2addr p1, p2

    .line 92
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/chunk/TypeBlock;->getOrCreateEntry(I)Lcom/reandroid/arsc/value/Entry;

    move-result-object p0

    return-object p0
.end method

.method public getOrCreateEntry(SLjava/lang/String;)Lcom/reandroid/arsc/value/Entry;
    .locals 0

    .line 87
    invoke-virtual {p0, p2}, Lcom/reandroid/arsc/array/TypeBlockArray;->getOrCreate(Ljava/lang/String;)Lcom/reandroid/arsc/chunk/TypeBlock;

    move-result-object p0

    const p2, 0xffff

    and-int/2addr p1, p2

    .line 88
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/chunk/TypeBlock;->getOrCreateEntry(I)Lcom/reandroid/arsc/value/Entry;

    move-result-object p0

    return-object p0
.end method

.method public getResConfigs()Ljava/util/Iterator;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/arsc/value/ResConfig;",
            ">;"
        }
    .end annotation

    .line 255
    new-instance v0, Lcom/reandroid/utils/collection/ComputeIterator;

    const/4 v1, 0x1

    invoke-super {p0, v1}, Lcom/reandroid/arsc/base/BlockArray;->iterator(Z)Ljava/util/Iterator;

    move-result-object p0

    new-instance v1, Lcom/reandroid/arsc/array/TypeBlockArray$$ExternalSyntheticLambda3;

    invoke-direct {v1}, Lcom/reandroid/arsc/array/TypeBlockArray$$ExternalSyntheticLambda3;-><init>()V

    invoke-direct {v0, p0, v1}, Lcom/reandroid/utils/collection/ComputeIterator;-><init>(Ljava/util/Iterator;Ljava/util/function/Function;)V

    return-object v0
.end method

.method public getTypeBlock(Lcom/reandroid/arsc/value/ResConfig;)Lcom/reandroid/arsc/chunk/TypeBlock;
    .locals 3

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return-object v0

    .line 183
    :cond_0
    invoke-virtual {p1}, Lcom/reandroid/arsc/value/ResConfig;->getQualifiers()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/reandroid/arsc/array/TypeBlockArray;->getFromQualifiersMap(Ljava/lang/String;)Lcom/reandroid/arsc/chunk/TypeBlock;

    move-result-object v1

    if-eqz v1, :cond_1

    return-object v1

    .line 187
    :cond_1
    invoke-virtual {p0}, Lcom/reandroid/arsc/array/TypeBlockArray;->iterator()Ljava/util/Iterator;

    move-result-object p0

    .line 188
    :cond_2
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3

    .line 189
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/reandroid/arsc/chunk/TypeBlock;

    if-eqz v1, :cond_2

    .line 193
    invoke-virtual {v1}, Lcom/reandroid/arsc/chunk/TypeBlock;->getResConfig()Lcom/reandroid/arsc/value/ResConfig;

    move-result-object v2

    invoke-virtual {p1, v2}, Lcom/reandroid/arsc/value/ResConfig;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    return-object v1

    :cond_3
    return-object v0
.end method

.method public getTypeBlock(Ljava/lang/String;)Lcom/reandroid/arsc/chunk/TypeBlock;
    .locals 3

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return-object v0

    .line 150
    :cond_0
    invoke-direct {p0, p1}, Lcom/reandroid/arsc/array/TypeBlockArray;->getFromQualifiersMap(Ljava/lang/String;)Lcom/reandroid/arsc/chunk/TypeBlock;

    move-result-object v1

    if-eqz v1, :cond_1

    return-object v1

    .line 154
    :cond_1
    invoke-virtual {p0}, Lcom/reandroid/arsc/array/TypeBlockArray;->iterator()Ljava/util/Iterator;

    move-result-object p0

    .line 155
    :cond_2
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3

    .line 156
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/reandroid/arsc/chunk/TypeBlock;

    .line 157
    invoke-virtual {v1}, Lcom/reandroid/arsc/chunk/TypeBlock;->getResConfig()Lcom/reandroid/arsc/value/ResConfig;

    move-result-object v2

    invoke-virtual {v2, p1}, Lcom/reandroid/arsc/value/ResConfig;->isEqualQualifiers(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_2

    return-object v1

    :cond_3
    return-object v0
.end method

.method public getTypeId()B
    .locals 3

    .line 217
    invoke-direct {p0}, Lcom/reandroid/arsc/array/TypeBlockArray;->getSpecBlock()Lcom/reandroid/arsc/chunk/SpecBlock;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 219
    invoke-virtual {v0}, Lcom/reandroid/arsc/chunk/SpecBlock;->getTypeId()B

    move-result v1

    if-eqz v1, :cond_0

    return v1

    .line 224
    :cond_0
    iget-byte v1, p0, Lcom/reandroid/arsc/array/TypeBlockArray;->mTypeId:B

    if-eqz v1, :cond_1

    return v1

    .line 227
    :cond_1
    invoke-virtual {p0}, Lcom/reandroid/arsc/array/TypeBlockArray;->iterator()Ljava/util/Iterator;

    move-result-object v1

    .line 228
    :cond_2
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_4

    .line 229
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/reandroid/arsc/chunk/TypeBlock;

    if-eqz v2, :cond_2

    .line 233
    invoke-virtual {v2}, Lcom/reandroid/arsc/chunk/TypeBlock;->getTypeId()B

    move-result v2

    if-eqz v2, :cond_2

    if-eqz v0, :cond_3

    .line 238
    invoke-virtual {v0, v2}, Lcom/reandroid/arsc/chunk/SpecBlock;->setTypeId(B)V

    .line 240
    :cond_3
    iput-byte v2, p0, Lcom/reandroid/arsc/array/TypeBlockArray;->mTypeId:B

    return v2

    :cond_4
    const/4 p0, 0x0

    return p0
.end method

.method public getTypeString()Lcom/reandroid/arsc/item/TypeString;
    .locals 1

    .line 373
    invoke-virtual {p0}, Lcom/reandroid/arsc/array/TypeBlockArray;->iterator()Ljava/util/Iterator;

    move-result-object p0

    .line 374
    :cond_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 375
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/arsc/chunk/TypeBlock;

    .line 376
    invoke-virtual {v0}, Lcom/reandroid/arsc/chunk/TypeBlock;->getTypeString()Lcom/reandroid/arsc/item/TypeString;

    move-result-object v0

    if-eqz v0, :cond_0

    return-object v0

    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method public hasComplexEntry()Ljava/lang/Boolean;
    .locals 2

    .line 53
    iget-object v0, p0, Lcom/reandroid/arsc/array/TypeBlockArray;->mHasComplexEntry:Ljava/lang/Boolean;

    if-eqz v0, :cond_0

    return-object v0

    :cond_0
    const/4 v0, 0x1

    .line 56
    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/array/TypeBlockArray;->listItems(Z)Ljava/lang/Iterable;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_1
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/reandroid/arsc/chunk/TypeBlock;

    .line 57
    invoke-virtual {v1}, Lcom/reandroid/arsc/chunk/TypeBlock;->getEntryArray()Lcom/reandroid/arsc/list/EntryItemList;

    move-result-object v1

    invoke-virtual {v1}, Lcom/reandroid/arsc/list/EntryItemList;->hasComplexEntry()Ljava/lang/Boolean;

    move-result-object v1

    if-eqz v1, :cond_1

    .line 59
    iput-object v1, p0, Lcom/reandroid/arsc/array/TypeBlockArray;->mHasComplexEntry:Ljava/lang/Boolean;

    goto :goto_0

    .line 62
    :cond_2
    iget-object p0, p0, Lcom/reandroid/arsc/array/TypeBlockArray;->mHasComplexEntry:Ljava/lang/Boolean;

    return-object p0
.end method

.method public hasDuplicateResConfig(Z)Z
    .locals 3

    .line 270
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    const/4 v1, 0x1

    if-eqz p1, :cond_0

    .line 273
    invoke-virtual {p0}, Lcom/reandroid/arsc/array/TypeBlockArray;->iteratorNonEmpty()Ljava/util/Iterator;

    move-result-object p0

    goto :goto_0

    .line 275
    :cond_0
    invoke-virtual {p0, v1}, Lcom/reandroid/arsc/array/TypeBlockArray;->iterator(Z)Ljava/util/Iterator;

    move-result-object p0

    .line 277
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_2

    .line 278
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/reandroid/arsc/chunk/TypeBlock;

    .line 279
    invoke-virtual {p1}, Lcom/reandroid/arsc/chunk/TypeBlock;->getResConfig()Lcom/reandroid/arsc/value/ResConfig;

    move-result-object p1

    invoke-virtual {p1}, Lcom/reandroid/arsc/value/ResConfig;->hashCode()I

    move-result p1

    .line 278
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    .line 280
    invoke-interface {v0, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    return v1

    .line 283
    :cond_1
    invoke-interface {v0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_2
    const/4 p0, 0x0

    return p0
.end method

.method public isEmpty()Z
    .locals 1

    .line 95
    invoke-virtual {p0}, Lcom/reandroid/arsc/array/TypeBlockArray;->listItems()Ljava/lang/Iterable;

    move-result-object p0

    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/arsc/chunk/TypeBlock;

    if-eqz v0, :cond_0

    .line 96
    invoke-virtual {v0}, Lcom/reandroid/arsc/chunk/TypeBlock;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_1
    const/4 p0, 0x1

    return p0
.end method

.method public iterator(Lcom/reandroid/arsc/value/ResConfig;)Ljava/util/Iterator;
    .locals 1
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

    .line 267
    new-instance v0, Lcom/reandroid/arsc/array/TypeBlockArray$$ExternalSyntheticLambda0;

    invoke-direct {v0, p1}, Lcom/reandroid/arsc/array/TypeBlockArray$$ExternalSyntheticLambda0;-><init>(Lcom/reandroid/arsc/value/ResConfig;)V

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/array/TypeBlockArray;->iterator(Ljava/util/function/Predicate;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public iteratorNonEmpty()Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/arsc/chunk/TypeBlock;",
            ">;"
        }
    .end annotation

    .line 259
    new-instance v0, Lcom/reandroid/arsc/array/TypeBlockArray$$ExternalSyntheticLambda2;

    invoke-direct {v0}, Lcom/reandroid/arsc/array/TypeBlockArray$$ExternalSyntheticLambda2;-><init>()V

    invoke-super {p0, v0}, Lcom/reandroid/arsc/base/BlockArray;->iterator(Ljava/util/function/Predicate;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public listResConfig()Ljava/util/Set;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Lcom/reandroid/arsc/value/ResConfig;",
            ">;"
        }
    .end annotation

    .line 246
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    .line 247
    invoke-virtual {p0}, Lcom/reandroid/arsc/array/TypeBlockArray;->iterator()Ljava/util/Iterator;

    move-result-object p0

    .line 248
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 249
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/reandroid/arsc/chunk/TypeBlock;

    .line 250
    invoke-virtual {v1}, Lcom/reandroid/arsc/chunk/TypeBlock;->getResConfig()Lcom/reandroid/arsc/value/ResConfig;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_0
    return-object v0
.end method

.method public merge(Lcom/reandroid/arsc/array/TypeBlockArray;)V
    .locals 4

    if-eqz p1, :cond_0

    if-eq p1, p0, :cond_0

    .line 406
    invoke-virtual {p1}, Lcom/reandroid/arsc/array/TypeBlockArray;->size()I

    move-result v0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_0

    .line 408
    invoke-virtual {p1, v1}, Lcom/reandroid/arsc/array/TypeBlockArray;->get(I)Lcom/reandroid/arsc/base/Block;

    move-result-object v2

    check-cast v2, Lcom/reandroid/arsc/chunk/TypeBlock;

    .line 409
    invoke-virtual {v2}, Lcom/reandroid/arsc/chunk/TypeBlock;->getResConfig()Lcom/reandroid/arsc/value/ResConfig;

    move-result-object v3

    invoke-virtual {p0, v3}, Lcom/reandroid/arsc/array/TypeBlockArray;->getOrCreate(Lcom/reandroid/arsc/value/ResConfig;)Lcom/reandroid/arsc/chunk/TypeBlock;

    move-result-object v3

    .line 410
    invoke-virtual {v3, v2}, Lcom/reandroid/arsc/chunk/TypeBlock;->merge(Lcom/reandroid/arsc/chunk/TypeBlock;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public bridge synthetic newInstance()Lcom/reandroid/arsc/base/Block;
    .locals 0

    .line 42
    invoke-virtual {p0}, Lcom/reandroid/arsc/array/TypeBlockArray;->newInstance()Lcom/reandroid/arsc/chunk/TypeBlock;

    move-result-object p0

    return-object p0
.end method

.method public newInstance()Lcom/reandroid/arsc/chunk/TypeBlock;
    .locals 1

    .line 296
    invoke-virtual {p0}, Lcom/reandroid/arsc/array/TypeBlockArray;->getTypeId()B

    move-result p0

    .line 297
    new-instance v0, Lcom/reandroid/arsc/chunk/TypeBlock;

    invoke-direct {v0}, Lcom/reandroid/arsc/chunk/TypeBlock;-><init>()V

    .line 298
    invoke-virtual {v0, p0}, Lcom/reandroid/arsc/chunk/TypeBlock;->setTypeId(B)V

    return-object v0
.end method

.method public onChanged()V
    .locals 1

    .line 308
    invoke-super {p0}, Lcom/reandroid/arsc/base/BlockArray;->onChanged()V

    const/4 v0, 0x0

    .line 309
    iput-object v0, p0, Lcom/reandroid/arsc/array/TypeBlockArray;->mQualifiersMap:Ljava/util/Map;

    return-void
.end method

.method public onReadBytes(Lcom/reandroid/arsc/io/BlockReader;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x1

    :goto_0
    if-eqz v0, :cond_0

    .line 316
    invoke-direct {p0, p1}, Lcom/reandroid/arsc/array/TypeBlockArray;->readTypeBlockArray(Lcom/reandroid/arsc/io/BlockReader;)Z

    move-result v0

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    .line 318
    iput-object p1, p0, Lcom/reandroid/arsc/array/TypeBlockArray;->mQualifiersMap:Ljava/util/Map;

    return-void
.end method

.method protected onRefreshed()V
    .locals 1

    const/4 v0, 0x0

    .line 304
    iput-object v0, p0, Lcom/reandroid/arsc/array/TypeBlockArray;->mQualifiersMap:Ljava/util/Map;

    return-void
.end method

.method public removeEmptyBlocks()V
    .locals 1

    .line 84
    new-instance v0, Lcom/reandroid/arsc/array/TypeBlockArray$$ExternalSyntheticLambda1;

    invoke-direct {v0}, Lcom/reandroid/arsc/array/TypeBlockArray$$ExternalSyntheticLambda1;-><init>()V

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/array/TypeBlockArray;->removeIf(Ljava/util/function/Predicate;)Z

    return-void
.end method

.method public removeNullEntries(I)Z
    .locals 3

    .line 77
    invoke-virtual {p0}, Lcom/reandroid/arsc/array/TypeBlockArray;->listItems()Ljava/lang/Iterable;

    move-result-object p0

    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    const/4 v0, 0x1

    :cond_0
    move v1, v0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/reandroid/arsc/chunk/TypeBlock;

    .line 78
    invoke-virtual {v2, p1}, Lcom/reandroid/arsc/chunk/TypeBlock;->removeNullEntries(I)Z

    move-result v2

    if-eqz v1, :cond_1

    if-nez v2, :cond_0

    :cond_1
    const/4 v1, 0x0

    goto :goto_0

    :cond_2
    return v1
.end method

.method public setEntryCount(I)V
    .locals 2

    .line 364
    invoke-virtual {p0}, Lcom/reandroid/arsc/array/TypeBlockArray;->iterator()Ljava/util/Iterator;

    move-result-object p0

    .line 365
    :cond_0
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 366
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/arsc/chunk/TypeBlock;

    .line 367
    invoke-virtual {v0}, Lcom/reandroid/arsc/chunk/TypeBlock;->isSparse()Z

    move-result v1

    if-nez v1, :cond_0

    .line 368
    invoke-virtual {v0, p1}, Lcom/reandroid/arsc/chunk/TypeBlock;->setEntryCount(I)V

    goto :goto_0

    :cond_1
    return-void
.end method

.method public setTypeId(B)V
    .locals 1

    .line 209
    iput-byte p1, p0, Lcom/reandroid/arsc/array/TypeBlockArray;->mTypeId:B

    .line 210
    invoke-virtual {p0}, Lcom/reandroid/arsc/array/TypeBlockArray;->iterator()Ljava/util/Iterator;

    move-result-object p0

    .line 211
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 212
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/arsc/chunk/TypeBlock;

    .line 213
    invoke-virtual {v0, p1}, Lcom/reandroid/arsc/chunk/TypeBlock;->setTypeId(B)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public sort()V
    .locals 0

    .line 73
    invoke-virtual {p0, p0}, Lcom/reandroid/arsc/array/TypeBlockArray;->sort(Ljava/util/Comparator;)Z

    return-void
.end method

.method public toJson()Lcom/reandroid/json/JSONArray;
    .locals 4

    .line 385
    invoke-virtual {p0}, Lcom/reandroid/arsc/array/TypeBlockArray;->size()I

    move-result v0

    .line 386
    new-instance v1, Lcom/reandroid/json/JSONArray;

    invoke-direct {v1, v0}, Lcom/reandroid/json/JSONArray;-><init>(I)V

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_1

    .line 388
    invoke-virtual {p0, v2}, Lcom/reandroid/arsc/array/TypeBlockArray;->get(I)Lcom/reandroid/arsc/base/Block;

    move-result-object v3

    check-cast v3, Lcom/reandroid/arsc/chunk/TypeBlock;

    invoke-virtual {v3}, Lcom/reandroid/arsc/chunk/TypeBlock;->toJson()Lcom/reandroid/json/JSONObject;

    move-result-object v3

    if-eqz v3, :cond_0

    .line 390
    invoke-virtual {v1, v3}, Lcom/reandroid/json/JSONArray;->put(Ljava/lang/Object;)Lcom/reandroid/json/JSONArray;

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    return-object v1
.end method

.method public bridge synthetic toJson()Lcom/reandroid/json/JSONItem;
    .locals 0

    .line 42
    invoke-virtual {p0}, Lcom/reandroid/arsc/array/TypeBlockArray;->toJson()Lcom/reandroid/json/JSONArray;

    move-result-object p0

    return-object p0
.end method
