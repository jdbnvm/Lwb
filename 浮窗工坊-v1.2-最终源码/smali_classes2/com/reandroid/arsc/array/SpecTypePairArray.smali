.class public Lcom/reandroid/arsc/array/SpecTypePairArray;
.super Lcom/reandroid/arsc/base/BlockArray;
.source "SpecTypePairArray.java"

# interfaces
.implements Lcom/reandroid/json/JSONConvert;
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/reandroid/arsc/base/BlockArray<",
        "Lcom/reandroid/arsc/container/SpecTypePair;",
        ">;",
        "Lcom/reandroid/json/JSONConvert<",
        "Lcom/reandroid/json/JSONArray;",
        ">;",
        "Ljava/util/Comparator<",
        "Lcom/reandroid/arsc/container/SpecTypePair;",
        ">;"
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 39
    invoke-direct {p0}, Lcom/reandroid/arsc/base/BlockArray;-><init>()V

    return-void
.end method

.method private getOrCreateTypeString(Ljava/lang/String;)Lcom/reandroid/arsc/item/TypeString;
    .locals 1

    .line 277
    invoke-direct {p0}, Lcom/reandroid/arsc/array/SpecTypePairArray;->getTypeStringPool()Lcom/reandroid/arsc/pool/TypeStringPool;

    move-result-object p0

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 281
    :cond_0
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/pool/TypeStringPool;->getString(Ljava/lang/String;)Lcom/reandroid/arsc/item/StringItem;

    move-result-object v0

    check-cast v0, Lcom/reandroid/arsc/item/TypeString;

    if-eqz v0, :cond_1

    return-object v0

    .line 285
    :cond_1
    invoke-virtual {p0}, Lcom/reandroid/arsc/pool/TypeStringPool;->getLastId()I

    move-result v0

    add-int/lit8 v0, v0, 0x1

    .line 286
    invoke-virtual {p0, v0, p1}, Lcom/reandroid/arsc/pool/TypeStringPool;->getOrCreate(ILjava/lang/String;)Lcom/reandroid/arsc/item/TypeString;

    move-result-object p0

    return-object p0
.end method

.method private getPackageBlock()Lcom/reandroid/arsc/chunk/PackageBlock;
    .locals 1

    .line 296
    const-class v0, Lcom/reandroid/arsc/chunk/PackageBlock;

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/array/SpecTypePairArray;->getParentInstance(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/reandroid/arsc/chunk/PackageBlock;

    return-object p0
.end method

.method private getTypeStringPool()Lcom/reandroid/arsc/pool/TypeStringPool;
    .locals 0

    .line 289
    invoke-direct {p0}, Lcom/reandroid/arsc/array/SpecTypePairArray;->getPackageBlock()Lcom/reandroid/arsc/chunk/PackageBlock;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 291
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/PackageBlock;->getTypeStringPool()Lcom/reandroid/arsc/pool/TypeStringPool;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method private mapHighestEntryCount()Ljava/util/Map;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/Byte;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 234
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 235
    invoke-virtual {p0}, Lcom/reandroid/arsc/array/SpecTypePairArray;->iterator()Ljava/util/Iterator;

    move-result-object p0

    .line 236
    :cond_0
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    .line 237
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/reandroid/arsc/container/SpecTypePair;

    .line 238
    invoke-virtual {v1}, Lcom/reandroid/arsc/container/SpecTypePair;->getHighestEntryCount()I

    move-result v2

    .line 239
    invoke-virtual {v1}, Lcom/reandroid/arsc/container/SpecTypePair;->getTypeId()B

    move-result v1

    .line 240
    invoke-static {v1}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v3

    invoke-interface {v0, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    if-eqz v3, :cond_1

    .line 241
    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    if-le v2, v3, :cond_0

    .line 242
    :cond_1
    invoke-static {v1}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v1

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    :cond_2
    return-object v0
.end method

.method private validateEntryCounts()V
    .locals 4

    .line 224
    invoke-direct {p0}, Lcom/reandroid/arsc/array/SpecTypePairArray;->mapHighestEntryCount()Ljava/util/Map;

    move-result-object v0

    .line 225
    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    .line 226
    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Byte;

    invoke-virtual {v2}, Ljava/lang/Byte;->byteValue()B

    move-result v2

    .line 227
    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    .line 228
    invoke-virtual {p0, v2}, Lcom/reandroid/arsc/array/SpecTypePairArray;->getSpecTypePair(B)Lcom/reandroid/arsc/container/SpecTypePair;

    move-result-object v2

    .line 229
    invoke-virtual {v2}, Lcom/reandroid/arsc/container/SpecTypePair;->getSpecBlock()Lcom/reandroid/arsc/chunk/SpecBlock;

    move-result-object v3

    invoke-virtual {v3, v1}, Lcom/reandroid/arsc/chunk/SpecBlock;->setEntryCount(I)V

    .line 230
    invoke-virtual {v2}, Lcom/reandroid/arsc/container/SpecTypePair;->getTypeBlockArray()Lcom/reandroid/arsc/array/TypeBlockArray;

    move-result-object v2

    invoke-virtual {v2, v1}, Lcom/reandroid/arsc/array/TypeBlockArray;->setEntryCount(I)V

    goto :goto_0

    :cond_0
    return-void
.end method


# virtual methods
.method public compare(Lcom/reandroid/arsc/container/SpecTypePair;Lcom/reandroid/arsc/container/SpecTypePair;)I
    .locals 0

    .line 361
    invoke-virtual {p1, p2}, Lcom/reandroid/arsc/container/SpecTypePair;->compareTo(Lcom/reandroid/arsc/container/SpecTypePair;)I

    move-result p0

    return p0
.end method

.method public bridge synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 0

    .line 36
    check-cast p1, Lcom/reandroid/arsc/container/SpecTypePair;

    check-cast p2, Lcom/reandroid/arsc/container/SpecTypePair;

    invoke-virtual {p0, p1, p2}, Lcom/reandroid/arsc/array/SpecTypePairArray;->compare(Lcom/reandroid/arsc/container/SpecTypePair;Lcom/reandroid/arsc/container/SpecTypePair;)I

    move-result p0

    return p0
.end method

.method public fromJson(Lcom/reandroid/json/JSONArray;)V
    .locals 5

    if-eqz p1, :cond_0

    .line 307
    invoke-virtual {p1}, Lcom/reandroid/json/JSONArray;->length()I

    move-result v0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_0

    .line 309
    invoke-virtual {p1, v1}, Lcom/reandroid/json/JSONArray;->getJSONObject(I)Lcom/reandroid/json/JSONObject;

    move-result-object v2

    .line 310
    const-string v3, "spec"

    invoke-virtual {v2, v3}, Lcom/reandroid/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lcom/reandroid/json/JSONObject;

    move-result-object v3

    const-string v4, "id"

    .line 311
    invoke-virtual {v3, v4}, Lcom/reandroid/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v3

    int-to-byte v3, v3

    .line 312
    invoke-virtual {p0, v3}, Lcom/reandroid/arsc/array/SpecTypePairArray;->getOrCreate(B)Lcom/reandroid/arsc/container/SpecTypePair;

    move-result-object v3

    .line 313
    invoke-virtual {v3, v2}, Lcom/reandroid/arsc/container/SpecTypePair;->fromJson(Lcom/reandroid/json/JSONObject;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public bridge synthetic fromJson(Lcom/reandroid/json/JSONItem;)V
    .locals 0

    .line 36
    check-cast p1, Lcom/reandroid/json/JSONArray;

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/array/SpecTypePairArray;->fromJson(Lcom/reandroid/json/JSONArray;)V

    return-void
.end method

.method public getAnyEntry(BS)Lcom/reandroid/arsc/value/Entry;
    .locals 1

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return-object v0

    .line 184
    :cond_0
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/array/SpecTypePairArray;->getSpecTypePair(B)Lcom/reandroid/arsc/container/SpecTypePair;

    move-result-object p0

    if-eqz p0, :cond_1

    .line 186
    invoke-virtual {p0, p2}, Lcom/reandroid/arsc/container/SpecTypePair;->getAnyEntry(S)Lcom/reandroid/arsc/value/Entry;

    move-result-object p0

    return-object p0

    :cond_1
    return-object v0
.end method

.method public getAnyEntry(Ljava/lang/String;Ljava/lang/String;)Lcom/reandroid/arsc/value/Entry;
    .locals 0

    .line 191
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/array/SpecTypePairArray;->getSpecTypePair(Ljava/lang/String;)Lcom/reandroid/arsc/container/SpecTypePair;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 193
    invoke-virtual {p0, p2}, Lcom/reandroid/arsc/container/SpecTypePair;->getAnyEntry(Ljava/lang/String;)Lcom/reandroid/arsc/value/Entry;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public getEntry(BSLjava/lang/String;)Lcom/reandroid/arsc/value/Entry;
    .locals 0

    .line 84
    invoke-virtual {p0, p1, p3}, Lcom/reandroid/arsc/array/SpecTypePairArray;->getTypeBlock(BLjava/lang/String;)Lcom/reandroid/arsc/chunk/TypeBlock;

    move-result-object p0

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 88
    :cond_0
    invoke-virtual {p0, p2}, Lcom/reandroid/arsc/chunk/TypeBlock;->getEntry(S)Lcom/reandroid/arsc/value/Entry;

    move-result-object p0

    return-object p0
.end method

.method public getEntry(Lcom/reandroid/arsc/value/ResConfig;II)Lcom/reandroid/arsc/value/Entry;
    .locals 0

    .line 91
    invoke-virtual {p0, p2}, Lcom/reandroid/arsc/array/SpecTypePairArray;->getSpecTypePair(I)Lcom/reandroid/arsc/container/SpecTypePair;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 93
    invoke-virtual {p0, p1, p3}, Lcom/reandroid/arsc/container/SpecTypePair;->getEntry(Lcom/reandroid/arsc/value/ResConfig;I)Lcom/reandroid/arsc/value/Entry;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public getEntry(Lcom/reandroid/arsc/value/ResConfig;Ljava/lang/String;Ljava/lang/String;)Lcom/reandroid/arsc/value/Entry;
    .locals 0

    .line 203
    invoke-virtual {p0, p2}, Lcom/reandroid/arsc/array/SpecTypePairArray;->getSpecTypePair(Ljava/lang/String;)Lcom/reandroid/arsc/container/SpecTypePair;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 205
    invoke-virtual {p0, p1, p3}, Lcom/reandroid/arsc/container/SpecTypePair;->getEntry(Lcom/reandroid/arsc/value/ResConfig;Ljava/lang/String;)Lcom/reandroid/arsc/value/Entry;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public getEntry(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/reandroid/arsc/value/Entry;
    .locals 1

    .line 198
    new-instance v0, Lcom/reandroid/arsc/value/ResConfig;

    invoke-direct {v0}, Lcom/reandroid/arsc/value/ResConfig;-><init>()V

    .line 199
    invoke-virtual {v0, p1}, Lcom/reandroid/arsc/value/ResConfig;->parseQualifiers(Ljava/lang/String;)[Ljava/lang/String;

    .line 200
    invoke-virtual {p0, v0, p2, p3}, Lcom/reandroid/arsc/array/SpecTypePairArray;->getEntry(Lcom/reandroid/arsc/value/ResConfig;Ljava/lang/String;Ljava/lang/String;)Lcom/reandroid/arsc/value/Entry;

    move-result-object p0

    return-object p0
.end method

.method public getHighestTypeId()I
    .locals 2

    .line 266
    invoke-virtual {p0}, Lcom/reandroid/arsc/array/SpecTypePairArray;->iterator()Ljava/util/Iterator;

    move-result-object p0

    const/4 v0, 0x0

    .line 267
    :cond_0
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 268
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/reandroid/arsc/container/SpecTypePair;

    .line 269
    invoke-virtual {v1}, Lcom/reandroid/arsc/container/SpecTypePair;->getId()I

    move-result v1

    if-le v1, v0, :cond_0

    move v0, v1

    goto :goto_0

    :cond_1
    return v0
.end method

.method public getOrCreate(BLcom/reandroid/arsc/value/ResConfig;)Lcom/reandroid/arsc/chunk/TypeBlock;
    .locals 0

    .line 113
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/array/SpecTypePairArray;->getOrCreate(B)Lcom/reandroid/arsc/container/SpecTypePair;

    move-result-object p0

    .line 114
    invoke-virtual {p0}, Lcom/reandroid/arsc/container/SpecTypePair;->getTypeBlockArray()Lcom/reandroid/arsc/array/TypeBlockArray;

    move-result-object p0

    invoke-virtual {p0, p2}, Lcom/reandroid/arsc/array/TypeBlockArray;->getOrCreate(Lcom/reandroid/arsc/value/ResConfig;)Lcom/reandroid/arsc/chunk/TypeBlock;

    move-result-object p0

    return-object p0
.end method

.method public getOrCreate(B)Lcom/reandroid/arsc/container/SpecTypePair;
    .locals 1

    .line 117
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/array/SpecTypePairArray;->getSpecTypePair(B)Lcom/reandroid/arsc/container/SpecTypePair;

    move-result-object v0

    if-eqz v0, :cond_0

    return-object v0

    .line 121
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/arsc/array/SpecTypePairArray;->createNext()Lcom/reandroid/arsc/base/Block;

    move-result-object p0

    check-cast p0, Lcom/reandroid/arsc/container/SpecTypePair;

    .line 122
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/container/SpecTypePair;->setTypeId(B)V

    return-object p0
.end method

.method public getOrCreate(Ljava/lang/String;)Lcom/reandroid/arsc/container/SpecTypePair;
    .locals 1

    .line 126
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/array/SpecTypePairArray;->getSpecTypePair(Ljava/lang/String;)Lcom/reandroid/arsc/container/SpecTypePair;

    move-result-object v0

    if-eqz v0, :cond_0

    return-object v0

    .line 130
    :cond_0
    invoke-direct {p0, p1}, Lcom/reandroid/arsc/array/SpecTypePairArray;->getOrCreateTypeString(Ljava/lang/String;)Lcom/reandroid/arsc/item/TypeString;

    move-result-object p1

    .line 131
    invoke-virtual {p1}, Lcom/reandroid/arsc/item/TypeString;->getId()I

    move-result p1

    int-to-byte p1, p1

    .line 132
    invoke-virtual {p0}, Lcom/reandroid/arsc/array/SpecTypePairArray;->createNext()Lcom/reandroid/arsc/base/Block;

    move-result-object p0

    check-cast p0, Lcom/reandroid/arsc/container/SpecTypePair;

    .line 133
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/container/SpecTypePair;->setTypeId(B)V

    return-object p0
.end method

.method public getOrCreateEntry(BSLcom/reandroid/arsc/value/ResConfig;)Lcom/reandroid/arsc/value/Entry;
    .locals 0

    .line 80
    invoke-virtual {p0, p1, p3}, Lcom/reandroid/arsc/array/SpecTypePairArray;->getOrCreateTypeBlock(BLcom/reandroid/arsc/value/ResConfig;)Lcom/reandroid/arsc/chunk/TypeBlock;

    move-result-object p0

    const p1, 0xffff

    and-int/2addr p2, p1

    .line 81
    invoke-virtual {p0, p2}, Lcom/reandroid/arsc/chunk/TypeBlock;->getOrCreateEntry(I)Lcom/reandroid/arsc/value/Entry;

    move-result-object p0

    return-object p0
.end method

.method public getOrCreateEntry(BSLjava/lang/String;)Lcom/reandroid/arsc/value/Entry;
    .locals 0

    .line 76
    invoke-virtual {p0, p1, p3}, Lcom/reandroid/arsc/array/SpecTypePairArray;->getOrCreateTypeBlock(BLjava/lang/String;)Lcom/reandroid/arsc/chunk/TypeBlock;

    move-result-object p0

    const p1, 0xffff

    and-int/2addr p2, p1

    .line 77
    invoke-virtual {p0, p2}, Lcom/reandroid/arsc/chunk/TypeBlock;->getOrCreateEntry(I)Lcom/reandroid/arsc/value/Entry;

    move-result-object p0

    return-object p0
.end method

.method public getOrCreateTypeBlock(BLcom/reandroid/arsc/value/ResConfig;)Lcom/reandroid/arsc/chunk/TypeBlock;
    .locals 0

    .line 102
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/array/SpecTypePairArray;->getOrCreate(B)Lcom/reandroid/arsc/container/SpecTypePair;

    move-result-object p0

    .line 103
    invoke-virtual {p0, p2}, Lcom/reandroid/arsc/container/SpecTypePair;->getOrCreateTypeBlock(Lcom/reandroid/arsc/value/ResConfig;)Lcom/reandroid/arsc/chunk/TypeBlock;

    move-result-object p0

    return-object p0
.end method

.method public getOrCreateTypeBlock(BLjava/lang/String;)Lcom/reandroid/arsc/chunk/TypeBlock;
    .locals 0

    .line 98
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/array/SpecTypePairArray;->getOrCreate(B)Lcom/reandroid/arsc/container/SpecTypePair;

    move-result-object p0

    .line 99
    invoke-virtual {p0, p2}, Lcom/reandroid/arsc/container/SpecTypePair;->getOrCreateTypeBlock(Ljava/lang/String;)Lcom/reandroid/arsc/chunk/TypeBlock;

    move-result-object p0

    return-object p0
.end method

.method public getOrCreateTypeBlock(Ljava/lang/String;Lcom/reandroid/arsc/value/ResConfig;)Lcom/reandroid/arsc/chunk/TypeBlock;
    .locals 0

    .line 137
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/array/SpecTypePairArray;->getOrCreate(Ljava/lang/String;)Lcom/reandroid/arsc/container/SpecTypePair;

    move-result-object p0

    invoke-virtual {p0, p2}, Lcom/reandroid/arsc/container/SpecTypePair;->getOrCreateTypeBlock(Lcom/reandroid/arsc/value/ResConfig;)Lcom/reandroid/arsc/chunk/TypeBlock;

    move-result-object p0

    return-object p0
.end method

.method public getOrCreateTypeBlock(Ljava/lang/String;Ljava/lang/String;)Lcom/reandroid/arsc/chunk/TypeBlock;
    .locals 0

    .line 140
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/array/SpecTypePairArray;->getOrCreate(Ljava/lang/String;)Lcom/reandroid/arsc/container/SpecTypePair;

    move-result-object p0

    invoke-virtual {p0, p2}, Lcom/reandroid/arsc/container/SpecTypePair;->getOrCreateTypeBlock(Ljava/lang/String;)Lcom/reandroid/arsc/chunk/TypeBlock;

    move-result-object p0

    return-object p0
.end method

.method public getSmallestTypeId()I
    .locals 3

    .line 250
    invoke-virtual {p0}, Lcom/reandroid/arsc/array/SpecTypePairArray;->iterator()Ljava/util/Iterator;

    move-result-object p0

    const/4 v0, 0x0

    move v1, v0

    .line 251
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    .line 252
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/reandroid/arsc/container/SpecTypePair;

    .line 253
    invoke-virtual {v2}, Lcom/reandroid/arsc/container/SpecTypePair;->getId()I

    move-result v2

    if-nez v1, :cond_0

    move v0, v2

    :cond_0
    if-ge v2, v0, :cond_1

    move v0, v2

    :cond_1
    const/4 v1, 0x1

    goto :goto_0

    :cond_2
    return v0
.end method

.method public getSpecTypePair(B)Lcom/reandroid/arsc/container/SpecTypePair;
    .locals 2

    and-int/lit16 v0, p1, 0xff

    add-int/lit8 v0, v0, -0x1

    .line 146
    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/array/SpecTypePairArray;->get(I)Lcom/reandroid/arsc/base/Block;

    move-result-object v0

    check-cast v0, Lcom/reandroid/arsc/container/SpecTypePair;

    if-eqz v0, :cond_0

    .line 147
    invoke-virtual {v0}, Lcom/reandroid/arsc/container/SpecTypePair;->getTypeId()B

    move-result v1

    if-ne v1, p1, :cond_0

    return-object v0

    .line 150
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/arsc/array/SpecTypePairArray;->iterator()Ljava/util/Iterator;

    move-result-object p0

    .line 151
    :cond_1
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 152
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/arsc/container/SpecTypePair;

    if-eqz v0, :cond_1

    .line 153
    invoke-virtual {v0}, Lcom/reandroid/arsc/container/SpecTypePair;->getTypeId()B

    move-result v1

    if-ne v1, p1, :cond_1

    return-object v0

    :cond_2
    const/4 p0, 0x0

    return-object p0
.end method

.method public getSpecTypePair(I)Lcom/reandroid/arsc/container/SpecTypePair;
    .locals 0

    int-to-byte p1, p1

    .line 143
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/array/SpecTypePairArray;->getSpecTypePair(B)Lcom/reandroid/arsc/container/SpecTypePair;

    move-result-object p0

    return-object p0
.end method

.method public getSpecTypePair(Ljava/lang/String;)Lcom/reandroid/arsc/container/SpecTypePair;
    .locals 3

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return-object v0

    .line 163
    :cond_0
    invoke-direct {p0}, Lcom/reandroid/arsc/array/SpecTypePairArray;->getPackageBlock()Lcom/reandroid/arsc/chunk/PackageBlock;

    move-result-object v1

    if-eqz v1, :cond_1

    .line 166
    invoke-virtual {v1, p1}, Lcom/reandroid/arsc/chunk/PackageBlock;->typeIdOf(Ljava/lang/String;)I

    move-result v1

    .line 165
    invoke-virtual {p0, v1}, Lcom/reandroid/arsc/array/SpecTypePairArray;->getSpecTypePair(I)Lcom/reandroid/arsc/container/SpecTypePair;

    move-result-object v1

    if-eqz v1, :cond_1

    return-object v1

    :cond_1
    const/4 v1, 0x1

    .line 171
    invoke-virtual {p0, v1}, Lcom/reandroid/arsc/array/SpecTypePairArray;->iterator(Z)Ljava/util/Iterator;

    move-result-object p0

    .line 172
    :cond_2
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3

    .line 173
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/reandroid/arsc/container/SpecTypePair;

    .line 174
    invoke-virtual {v1, p1}, Lcom/reandroid/arsc/container/SpecTypePair;->isEqualTypeName(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_2

    return-object v1

    :cond_3
    return-object v0
.end method

.method public getTypeBlock(BLjava/lang/String;)Lcom/reandroid/arsc/chunk/TypeBlock;
    .locals 0

    .line 106
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/array/SpecTypePairArray;->getSpecTypePair(B)Lcom/reandroid/arsc/container/SpecTypePair;

    move-result-object p0

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 110
    :cond_0
    invoke-virtual {p0, p2}, Lcom/reandroid/arsc/container/SpecTypePair;->getTypeBlock(Ljava/lang/String;)Lcom/reandroid/arsc/chunk/TypeBlock;

    move-result-object p0

    return-object p0
.end method

.method public isEmpty()Z
    .locals 2

    const/4 v0, 0x1

    .line 66
    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/array/SpecTypePairArray;->iterator(Z)Ljava/util/Iterator;

    move-result-object p0

    .line 67
    :cond_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 68
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/reandroid/arsc/container/SpecTypePair;

    .line 69
    invoke-virtual {v1}, Lcom/reandroid/arsc/container/SpecTypePair;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_1
    return v0
.end method

.method public merge(Lcom/reandroid/arsc/array/SpecTypePairArray;)V
    .locals 2

    if-eqz p1, :cond_1

    if-eq p1, p0, :cond_1

    .line 333
    invoke-virtual {p1}, Lcom/reandroid/arsc/array/SpecTypePairArray;->listItems()Ljava/lang/Iterable;

    move-result-object p1

    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_0
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/arsc/container/SpecTypePair;

    .line 334
    invoke-virtual {v0}, Lcom/reandroid/arsc/container/SpecTypePair;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_0

    .line 337
    invoke-virtual {v0}, Lcom/reandroid/arsc/container/SpecTypePair;->getTypeId()B

    move-result v1

    invoke-virtual {p0, v1}, Lcom/reandroid/arsc/array/SpecTypePairArray;->getOrCreate(B)Lcom/reandroid/arsc/container/SpecTypePair;

    move-result-object v1

    .line 338
    invoke-virtual {v1, v0}, Lcom/reandroid/arsc/container/SpecTypePair;->merge(Lcom/reandroid/arsc/container/SpecTypePair;)V

    goto :goto_0

    :cond_1
    return-void
.end method

.method public bridge synthetic newInstance()Lcom/reandroid/arsc/base/Block;
    .locals 0

    .line 36
    invoke-virtual {p0}, Lcom/reandroid/arsc/array/SpecTypePairArray;->newInstance()Lcom/reandroid/arsc/container/SpecTypePair;

    move-result-object p0

    return-object p0
.end method

.method public newInstance()Lcom/reandroid/arsc/container/SpecTypePair;
    .locals 0

    .line 211
    new-instance p0, Lcom/reandroid/arsc/container/SpecTypePair;

    invoke-direct {p0}, Lcom/reandroid/arsc/container/SpecTypePair;-><init>()V

    return-object p0
.end method

.method protected onPreRefresh()V
    .locals 0

    .line 220
    invoke-direct {p0}, Lcom/reandroid/arsc/array/SpecTypePairArray;->validateEntryCounts()V

    return-void
.end method

.method protected onRefreshed()V
    .locals 0

    return-void
.end method

.method public removeEmptyPairs()V
    .locals 3

    .line 56
    invoke-virtual {p0}, Lcom/reandroid/arsc/array/SpecTypePairArray;->clonedIterator()Ljava/util/Iterator;

    move-result-object v0

    .line 57
    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 58
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/reandroid/arsc/container/SpecTypePair;

    .line 59
    invoke-virtual {v1}, Lcom/reandroid/arsc/container/SpecTypePair;->removeEmptyTypeBlocks()V

    .line 60
    invoke-virtual {v1}, Lcom/reandroid/arsc/container/SpecTypePair;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 61
    invoke-super {p0, v1}, Lcom/reandroid/arsc/base/BlockArray;->remove(Lcom/reandroid/arsc/base/Block;)Z

    goto :goto_0

    :cond_1
    return-void
.end method

.method public searchByTypeName(Ljava/lang/String;)Lcom/reandroid/arsc/container/SpecTypePair;
    .locals 3
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return-object v0

    .line 350
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/arsc/array/SpecTypePairArray;->iterator()Ljava/util/Iterator;

    move-result-object p0

    .line 351
    :cond_1
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    .line 352
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/reandroid/arsc/container/SpecTypePair;

    .line 353
    invoke-virtual {v1}, Lcom/reandroid/arsc/container/SpecTypePair;->getTypeName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    return-object v1

    :cond_2
    return-object v0
.end method

.method public sort()V
    .locals 2

    .line 50
    invoke-virtual {p0}, Lcom/reandroid/arsc/array/SpecTypePairArray;->listItems()Ljava/lang/Iterable;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/reandroid/arsc/container/SpecTypePair;

    .line 51
    invoke-virtual {v1}, Lcom/reandroid/arsc/container/SpecTypePair;->sortTypes()V

    goto :goto_0

    .line 53
    :cond_0
    invoke-virtual {p0, p0}, Lcom/reandroid/arsc/array/SpecTypePairArray;->sort(Ljava/util/Comparator;)Z

    return-void
.end method

.method public toJson()Lcom/reandroid/json/JSONArray;
    .locals 1

    const/4 v0, 0x0

    .line 300
    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/array/SpecTypePairArray;->toJson(Z)Lcom/reandroid/json/JSONArray;

    move-result-object p0

    return-object p0
.end method

.method public toJson(Z)Lcom/reandroid/json/JSONArray;
    .locals 3

    .line 317
    new-instance v0, Lcom/reandroid/json/JSONArray;

    invoke-direct {v0}, Lcom/reandroid/json/JSONArray;-><init>()V

    .line 319
    invoke-virtual {p0}, Lcom/reandroid/arsc/array/SpecTypePairArray;->listItems()Ljava/lang/Iterable;

    move-result-object p0

    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    const/4 v1, 0x0

    :cond_0
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/reandroid/arsc/container/SpecTypePair;

    .line 320
    invoke-virtual {v2, p1}, Lcom/reandroid/arsc/container/SpecTypePair;->toJson(Z)Lcom/reandroid/json/JSONObject;

    move-result-object v2

    if-eqz v2, :cond_0

    .line 324
    invoke-virtual {v0, v1, v2}, Lcom/reandroid/json/JSONArray;->put(ILjava/lang/Object;)Lcom/reandroid/json/JSONArray;

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return-object v0
.end method

.method public bridge synthetic toJson()Lcom/reandroid/json/JSONItem;
    .locals 0

    .line 36
    invoke-virtual {p0}, Lcom/reandroid/arsc/array/SpecTypePairArray;->toJson()Lcom/reandroid/json/JSONArray;

    move-result-object p0

    return-object p0
.end method

.method public trimConfigSizes(I)V
    .locals 1

    const/4 v0, 0x1

    .line 44
    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/array/SpecTypePairArray;->iterator(Z)Ljava/util/Iterator;

    move-result-object p0

    .line 45
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 46
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/arsc/container/SpecTypePair;

    invoke-virtual {v0, p1}, Lcom/reandroid/arsc/container/SpecTypePair;->trimConfigSizes(I)V

    goto :goto_0

    :cond_0
    return-void
.end method
