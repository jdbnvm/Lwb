.class public Lcom/reandroid/arsc/chunk/TypeBlock;
.super Lcom/reandroid/arsc/chunk/Chunk;
.source "TypeBlock.java"

# interfaces
.implements Ljava/lang/Iterable;
.implements Lcom/reandroid/json/JSONConvert;
.implements Ljava/lang/Comparable;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/reandroid/arsc/chunk/Chunk<",
        "Lcom/reandroid/arsc/header/TypeHeader;",
        ">;",
        "Ljava/lang/Iterable<",
        "Lcom/reandroid/arsc/value/Entry;",
        ">;",
        "Lcom/reandroid/json/JSONConvert<",
        "Lcom/reandroid/json/JSONObject;",
        ">;",
        "Ljava/lang/Comparable<",
        "Lcom/reandroid/arsc/chunk/TypeBlock;",
        ">;"
    }
.end annotation


# static fields
.field public static final NAME_config:Ljava/lang/String; = "config"

.field public static final NAME_entries:Ljava/lang/String; = "entries"

.field public static final NAME_id:Ljava/lang/String; = "id"

.field public static final NAME_is_offset16:Ljava/lang/String; = "is_offset16"

.field public static final NAME_is_sparse:Ljava/lang/String; = "is_sparse"

.field public static final NAME_name:Ljava/lang/String; = "name"


# instance fields
.field private final mEntryArray:Lcom/reandroid/arsc/list/EntryItemList;

.field private mTypeString:Lcom/reandroid/arsc/item/TypeString;


# direct methods
.method public constructor <init>()V
    .locals 3

    .line 51
    new-instance v0, Lcom/reandroid/arsc/header/TypeHeader;

    invoke-direct {v0}, Lcom/reandroid/arsc/header/TypeHeader;-><init>()V

    const/4 v1, 0x2

    invoke-direct {p0, v0, v1}, Lcom/reandroid/arsc/chunk/Chunk;-><init>(Lcom/reandroid/arsc/header/HeaderBlock;I)V

    .line 52
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/TypeBlock;->getHeaderBlock()Lcom/reandroid/arsc/header/HeaderBlock;

    move-result-object v0

    check-cast v0, Lcom/reandroid/arsc/header/TypeHeader;

    .line 54
    new-instance v1, Lcom/reandroid/arsc/list/EntryItemOffsetList;

    invoke-virtual {v0}, Lcom/reandroid/arsc/header/TypeHeader;->getCountItem()Lcom/reandroid/arsc/item/IntegerReference;

    move-result-object v2

    invoke-direct {v1, v2}, Lcom/reandroid/arsc/list/EntryItemOffsetList;-><init>(Lcom/reandroid/arsc/item/IntegerReference;)V

    .line 55
    new-instance v2, Lcom/reandroid/arsc/list/EntryItemList;

    invoke-direct {v2, v0, v1}, Lcom/reandroid/arsc/list/EntryItemList;-><init>(Lcom/reandroid/arsc/header/TypeHeader;Lcom/reandroid/arsc/list/EntryItemOffsetList;)V

    iput-object v2, p0, Lcom/reandroid/arsc/chunk/TypeBlock;->mEntryArray:Lcom/reandroid/arsc/list/EntryItemList;

    .line 57
    invoke-virtual {p0, v1}, Lcom/reandroid/arsc/chunk/TypeBlock;->addChild(Lcom/reandroid/arsc/base/Block;)V

    .line 58
    invoke-virtual {p0, v2}, Lcom/reandroid/arsc/chunk/TypeBlock;->addChild(Lcom/reandroid/arsc/base/Block;)V

    return-void
.end method

.method public static canHaveResourceFile(Ljava/lang/String;)Z
    .locals 1

    .line 373
    const-string v0, "string"

    invoke-static {v0, p0}, Lcom/reandroid/arsc/chunk/TypeBlock;->isEqualTypeName(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p0

    xor-int/lit8 p0, p0, 0x1

    return p0
.end method

.method private getTypeStringPool()Lcom/reandroid/arsc/pool/TypeStringPool;
    .locals 0

    .line 159
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/TypeBlock;->getPackageBlock()Lcom/reandroid/arsc/chunk/PackageBlock;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 161
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/PackageBlock;->getTypeStringPool()Lcom/reandroid/arsc/pool/TypeStringPool;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    .line 163
    invoke-static {p0}, Lcom/reandroid/utils/ObjectsUtil;->cast(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/reandroid/arsc/pool/TypeStringPool;

    return-object p0
.end method

.method public static isEqualTypeName(Ljava/lang/String;Ljava/lang/String;)Z
    .locals 2

    const/4 v0, 0x1

    const/4 v1, 0x0

    if-nez p0, :cond_1

    if-nez p1, :cond_0

    return v0

    :cond_0
    return v1

    :cond_1
    if-nez p1, :cond_2

    return v1

    .line 382
    :cond_2
    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3

    return v0

    .line 385
    :cond_3
    invoke-static {p0}, Lcom/reandroid/arsc/chunk/TypeBlock;->trimTypeName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p1}, Lcom/reandroid/arsc/chunk/TypeBlock;->trimTypeName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method private static isWildTypeNamePrefix(C)Z
    .locals 1

    const/16 v0, 0x2a

    if-eq p0, v0, :cond_0

    const/16 v0, 0x2b

    if-eq p0, v0, :cond_0

    const/16 v0, 0x5e

    if-eq p0, v0, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    const/4 p0, 0x1

    return p0
.end method

.method private onSetEntryCount(I)V
    .locals 0

    .line 281
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/TypeBlock;->getEntryArray()Lcom/reandroid/arsc/list/EntryItemList;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/list/EntryItemList;->setSize(I)V

    return-void
.end method

.method private static trimTypeName(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 388
    :goto_0
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_0

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Ljava/lang/String;->charAt(I)C

    move-result v0

    invoke-static {v0}, Lcom/reandroid/arsc/chunk/TypeBlock;->isWildTypeNamePrefix(C)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    .line 389
    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    goto :goto_0

    :cond_0
    return-object p0
.end method


# virtual methods
.method public allValues()Ljava/util/Iterator;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/arsc/value/ValueItem;",
            ">;"
        }
    .end annotation

    .line 62
    new-instance v0, Lcom/reandroid/arsc/chunk/TypeBlock$1;

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/TypeBlock;->iterator()Ljava/util/Iterator;

    move-result-object v1

    invoke-direct {v0, p0, v1}, Lcom/reandroid/arsc/chunk/TypeBlock$1;-><init>(Lcom/reandroid/arsc/chunk/TypeBlock;Ljava/util/Iterator;)V

    return-object v0
.end method

.method public buildUniqueDirectoryName()Ljava/lang/String;
    .locals 2

    .line 84
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/TypeBlock;->getPackageBlock()Lcom/reandroid/arsc/chunk/PackageBlock;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 85
    invoke-virtual {v0}, Lcom/reandroid/arsc/chunk/PackageBlock;->hasValidTypeNames()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 86
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/TypeBlock;->getTypeName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/TypeBlock;->getResConfig()Lcom/reandroid/arsc/value/ResConfig;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ResConfig;->getQualifiers()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 88
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "type_"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/TypeBlock;->getTypeId()B

    move-result v1

    invoke-static {v1}, Lcom/reandroid/utils/HexUtil;->toHex2(B)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 89
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/TypeBlock;->getResConfig()Lcom/reandroid/arsc/value/ResConfig;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ResConfig;->getQualifiers()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public clear()V
    .locals 0

    .line 249
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/TypeBlock;->getEntryArray()Lcom/reandroid/arsc/list/EntryItemList;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/arsc/list/EntryItemList;->clear()V

    return-void
.end method

.method public compareTo(Lcom/reandroid/arsc/chunk/TypeBlock;)I
    .locals 4

    .line 353
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/TypeBlock;->getId()I

    move-result v0

    .line 354
    invoke-virtual {p1}, Lcom/reandroid/arsc/chunk/TypeBlock;->getId()I

    move-result v1

    if-eq v0, v1, :cond_0

    .line 356
    invoke-static {v0, v1}, Lcom/reandroid/utils/CompareUtil;->compare(II)I

    move-result p0

    return p0

    .line 358
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/TypeBlock;->isSparse()Z

    move-result v1

    const-string v2, "1"

    const-string v3, "0"

    if-eqz v1, :cond_1

    move-object v1, v2

    goto :goto_0

    :cond_1
    move-object v1, v3

    :goto_0
    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 359
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/TypeBlock;->getResConfig()Lcom/reandroid/arsc/value/ResConfig;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ResConfig;->getQualifiers()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 360
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/reandroid/arsc/chunk/TypeBlock;->isSparse()Z

    move-result v1

    if-nez v1, :cond_2

    move-object v2, v3

    :cond_2
    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 361
    invoke-virtual {p1}, Lcom/reandroid/arsc/chunk/TypeBlock;->getResConfig()Lcom/reandroid/arsc/value/ResConfig;

    move-result-object p1

    invoke-virtual {p1}, Lcom/reandroid/arsc/value/ResConfig;->getQualifiers()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 362
    invoke-virtual {p0, p1}, Ljava/lang/String;->compareTo(Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method public bridge synthetic compareTo(Ljava/lang/Object;)I
    .locals 0

    .line 43
    check-cast p1, Lcom/reandroid/arsc/chunk/TypeBlock;

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/chunk/TypeBlock;->compareTo(Lcom/reandroid/arsc/chunk/TypeBlock;)I

    move-result p0

    return p0
.end method

.method public destroy()V
    .locals 1

    .line 98
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/TypeBlock;->getEntryArray()Lcom/reandroid/arsc/list/EntryItemList;

    move-result-object v0

    invoke-virtual {v0}, Lcom/reandroid/arsc/list/EntryItemList;->destroy()V

    const/4 v0, 0x0

    .line 99
    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/chunk/TypeBlock;->setId(I)V

    const/4 v0, 0x0

    .line 100
    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/chunk/TypeBlock;->setParent(Lcom/reandroid/arsc/base/Block;)V

    return-void
.end method

.method public ensureEntriesCount(I)V
    .locals 0

    .line 271
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/TypeBlock;->getEntryArray()Lcom/reandroid/arsc/list/EntryItemList;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/list/EntryItemList;->ensureSize(I)V

    return-void
.end method

.method public bridge synthetic fromJson(Lcom/reandroid/json/JSONItem;)V
    .locals 0

    .line 43
    check-cast p1, Lcom/reandroid/json/JSONObject;

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/chunk/TypeBlock;->fromJson(Lcom/reandroid/json/JSONObject;)V

    return-void
.end method

.method public fromJson(Lcom/reandroid/json/JSONObject;)V
    .locals 4

    .line 323
    const-string v0, "id"

    invoke-virtual {p1, v0}, Lcom/reandroid/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/chunk/TypeBlock;->setId(I)V

    .line 324
    const-string v0, "name"

    invoke-virtual {p1, v0}, Lcom/reandroid/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 326
    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/chunk/TypeBlock;->setTypeName(Ljava/lang/String;)V

    .line 328
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/TypeBlock;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 329
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/TypeBlock;->getHeaderBlock()Lcom/reandroid/arsc/header/HeaderBlock;

    move-result-object v0

    check-cast v0, Lcom/reandroid/arsc/header/TypeHeader;

    const-string v1, "is_sparse"

    const/4 v2, 0x0

    .line 330
    invoke-virtual {p1, v1, v2}, Lcom/reandroid/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v1

    const-string v3, "is_offset16"

    .line 331
    invoke-virtual {p1, v3, v2}, Lcom/reandroid/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v2

    .line 329
    invoke-virtual {v0, v1, v2}, Lcom/reandroid/arsc/header/TypeHeader;->setOffsetType(ZZ)V

    .line 333
    :cond_1
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/TypeBlock;->getResConfig()Lcom/reandroid/arsc/value/ResConfig;

    move-result-object v0

    const-string v1, "config"

    invoke-virtual {p1, v1}, Lcom/reandroid/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lcom/reandroid/json/JSONObject;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/reandroid/arsc/value/ResConfig;->fromJson(Lcom/reandroid/json/JSONObject;)V

    .line 334
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/TypeBlock;->getEntryArray()Lcom/reandroid/arsc/list/EntryItemList;

    move-result-object p0

    const-string v0, "entries"

    invoke-virtual {p1, v0}, Lcom/reandroid/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lcom/reandroid/json/JSONArray;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/list/EntryItemList;->fromJson(Lcom/reandroid/json/JSONArray;)V

    return-void
.end method

.method public getBytes()[B
    .locals 1

    .line 298
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 300
    :try_start_0
    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/chunk/TypeBlock;->writeBytes(Ljava/io/OutputStream;)I

    .line 301
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->close()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 304
    :catch_0
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p0

    return-object p0
.end method

.method public getEntry(I)Lcom/reandroid/arsc/value/Entry;
    .locals 0

    .line 277
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/TypeBlock;->getEntryArray()Lcom/reandroid/arsc/list/EntryItemList;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/list/EntryItemList;->getEntry(I)Lcom/reandroid/arsc/value/Entry;

    move-result-object p0

    return-object p0
.end method

.method public getEntry(Ljava/lang/String;)Lcom/reandroid/arsc/value/Entry;
    .locals 0

    .line 255
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/TypeBlock;->getEntryArray()Lcom/reandroid/arsc/list/EntryItemList;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/list/EntryItemList;->getEntry(Ljava/lang/String;)Lcom/reandroid/arsc/value/Entry;

    move-result-object p0

    return-object p0
.end method

.method public getEntry(S)Lcom/reandroid/arsc/value/Entry;
    .locals 0

    .line 236
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/TypeBlock;->getEntryArray()Lcom/reandroid/arsc/list/EntryItemList;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/list/EntryItemList;->getEntry(I)Lcom/reandroid/arsc/value/Entry;

    move-result-object p0

    return-object p0
.end method

.method public getEntryArray()Lcom/reandroid/arsc/list/EntryItemList;
    .locals 0

    .line 268
    iget-object p0, p0, Lcom/reandroid/arsc/chunk/TypeBlock;->mEntryArray:Lcom/reandroid/arsc/list/EntryItemList;

    return-object p0
.end method

.method public getId()I
    .locals 0

    .line 141
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/TypeBlock;->getHeaderBlock()Lcom/reandroid/arsc/header/HeaderBlock;

    move-result-object p0

    check-cast p0, Lcom/reandroid/arsc/header/TypeHeader;

    invoke-virtual {p0}, Lcom/reandroid/arsc/header/TypeHeader;->getId()Lcom/reandroid/arsc/item/ByteItem;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/arsc/item/ByteItem;->get()I

    move-result p0

    return p0
.end method

.method public getOrCreateDefinedEntry(Ljava/lang/String;)Lcom/reandroid/arsc/value/Entry;
    .locals 3

    .line 189
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/chunk/TypeBlock;->getEntry(Ljava/lang/String;)Lcom/reandroid/arsc/value/Entry;

    move-result-object v0

    if-eqz v0, :cond_0

    return-object v0

    .line 193
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/TypeBlock;->getPackageBlock()Lcom/reandroid/arsc/chunk/PackageBlock;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_1

    return-object v1

    .line 197
    :cond_1
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/TypeBlock;->getId()I

    move-result v2

    invoke-virtual {v0, v2, p1}, Lcom/reandroid/arsc/chunk/PackageBlock;->resolveResourceId(ILjava/lang/String;)I

    move-result v2

    if-nez v2, :cond_2

    return-object v1

    .line 201
    :cond_2
    invoke-virtual {v0}, Lcom/reandroid/arsc/chunk/PackageBlock;->getSpecStringPool()Lcom/reandroid/arsc/pool/SpecStringPool;

    move-result-object v0

    .line 202
    invoke-virtual {v0, p1}, Lcom/reandroid/arsc/pool/SpecStringPool;->getOrCreate(Ljava/lang/String;)Lcom/reandroid/arsc/item/StringItem;

    move-result-object p1

    check-cast p1, Lcom/reandroid/arsc/item/SpecString;

    const v0, 0xffff

    and-int/2addr v2, v0

    .line 203
    invoke-virtual {p0, v2}, Lcom/reandroid/arsc/chunk/TypeBlock;->getOrCreateEntry(I)Lcom/reandroid/arsc/value/Entry;

    move-result-object p0

    .line 204
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/value/Entry;->setSpecReference(Lcom/reandroid/arsc/item/SpecString;)V

    return-object p0
.end method

.method public getOrCreateEntry(I)Lcom/reandroid/arsc/value/Entry;
    .locals 0

    .line 233
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/TypeBlock;->getEntryArray()Lcom/reandroid/arsc/list/EntryItemList;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/list/EntryItemList;->getOrCreate(I)Lcom/reandroid/arsc/value/Entry;

    move-result-object p0

    return-object p0
.end method

.method public getOrCreateEntry(Ljava/lang/String;)Lcom/reandroid/arsc/value/Entry;
    .locals 3

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return-object v0

    .line 211
    :cond_0
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/chunk/TypeBlock;->getEntry(Ljava/lang/String;)Lcom/reandroid/arsc/value/Entry;

    move-result-object v1

    if-eqz v1, :cond_1

    return-object v1

    .line 215
    :cond_1
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/TypeBlock;->getPackageBlock()Lcom/reandroid/arsc/chunk/PackageBlock;

    move-result-object v1

    if-nez v1, :cond_2

    return-object v0

    .line 219
    :cond_2
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/TypeBlock;->getId()I

    move-result v0

    invoke-virtual {v1, v0, p1}, Lcom/reandroid/arsc/chunk/PackageBlock;->resolveResourceId(ILjava/lang/String;)I

    move-result v0

    const v2, 0xffff

    if-eqz v0, :cond_3

    and-int/2addr v0, v2

    goto :goto_0

    .line 223
    :cond_3
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/TypeBlock;->getParentSpecTypePair()Lcom/reandroid/arsc/container/SpecTypePair;

    move-result-object v0

    invoke-virtual {v0}, Lcom/reandroid/arsc/container/SpecTypePair;->getHighestEntryId()I

    move-result v0

    add-int/lit8 v0, v0, 0x1

    .line 226
    :goto_0
    invoke-virtual {v1}, Lcom/reandroid/arsc/chunk/PackageBlock;->getSpecStringPool()Lcom/reandroid/arsc/pool/SpecStringPool;

    move-result-object v1

    .line 227
    invoke-virtual {v1, p1}, Lcom/reandroid/arsc/pool/SpecStringPool;->getOrCreate(Ljava/lang/String;)Lcom/reandroid/arsc/item/StringItem;

    move-result-object p1

    check-cast p1, Lcom/reandroid/arsc/item/SpecString;

    and-int/2addr v0, v2

    .line 228
    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/chunk/TypeBlock;->getOrCreateEntry(I)Lcom/reandroid/arsc/value/Entry;

    move-result-object p0

    .line 229
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/value/Entry;->setSpecReference(Lcom/reandroid/arsc/item/SpecString;)V

    return-object p0
.end method

.method public getPackageBlock()Lcom/reandroid/arsc/chunk/PackageBlock;
    .locals 1

    .line 109
    const-class v0, Lcom/reandroid/arsc/container/SpecTypePair;

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/chunk/TypeBlock;->getParent(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/reandroid/arsc/container/SpecTypePair;

    if-eqz p0, :cond_0

    .line 111
    invoke-virtual {p0}, Lcom/reandroid/arsc/container/SpecTypePair;->getPackageBlock()Lcom/reandroid/arsc/chunk/PackageBlock;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public getParentSpecTypePair()Lcom/reandroid/arsc/container/SpecTypePair;
    .locals 1

    .line 186
    const-class v0, Lcom/reandroid/arsc/container/SpecTypePair;

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/chunk/TypeBlock;->getParent(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/reandroid/arsc/container/SpecTypePair;

    return-object p0
.end method

.method public getQualifiers()Ljava/lang/String;
    .locals 0

    .line 180
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/TypeBlock;->getResConfig()Lcom/reandroid/arsc/value/ResConfig;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ResConfig;->getQualifiers()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getResConfig()Lcom/reandroid/arsc/value/ResConfig;
    .locals 0

    .line 265
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/TypeBlock;->getHeaderBlock()Lcom/reandroid/arsc/header/HeaderBlock;

    move-result-object p0

    check-cast p0, Lcom/reandroid/arsc/header/TypeHeader;

    invoke-virtual {p0}, Lcom/reandroid/arsc/header/TypeHeader;->getConfig()Lcom/reandroid/arsc/value/ResConfig;

    move-result-object p0

    return-object p0
.end method

.method public getTypeId()B
    .locals 0

    .line 138
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/TypeBlock;->getHeaderBlock()Lcom/reandroid/arsc/header/HeaderBlock;

    move-result-object p0

    check-cast p0, Lcom/reandroid/arsc/header/TypeHeader;

    invoke-virtual {p0}, Lcom/reandroid/arsc/header/TypeHeader;->getId()Lcom/reandroid/arsc/item/ByteItem;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/arsc/item/ByteItem;->getByte()B

    move-result p0

    return p0
.end method

.method public getTypeName()Ljava/lang/String;
    .locals 0

    .line 116
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/TypeBlock;->getTypeString()Lcom/reandroid/arsc/item/TypeString;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 118
    invoke-virtual {p0}, Lcom/reandroid/arsc/item/TypeString;->get()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public getTypeString()Lcom/reandroid/arsc/item/TypeString;
    .locals 3

    .line 123
    iget-object v0, p0, Lcom/reandroid/arsc/chunk/TypeBlock;->mTypeString:Lcom/reandroid/arsc/item/TypeString;

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    .line 124
    invoke-virtual {v0}, Lcom/reandroid/arsc/item/TypeString;->getId()I

    move-result v0

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/TypeBlock;->getTypeId()B

    move-result v2

    if-ne v0, v2, :cond_0

    .line 125
    iget-object p0, p0, Lcom/reandroid/arsc/chunk/TypeBlock;->mTypeString:Lcom/reandroid/arsc/item/TypeString;

    return-object p0

    .line 127
    :cond_0
    iput-object v1, p0, Lcom/reandroid/arsc/chunk/TypeBlock;->mTypeString:Lcom/reandroid/arsc/item/TypeString;

    .line 129
    :cond_1
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/TypeBlock;->getPackageBlock()Lcom/reandroid/arsc/chunk/PackageBlock;

    move-result-object v0

    if-nez v0, :cond_2

    return-object v1

    .line 133
    :cond_2
    invoke-virtual {v0}, Lcom/reandroid/arsc/chunk/PackageBlock;->getTypeStringPool()Lcom/reandroid/arsc/pool/TypeStringPool;

    move-result-object v0

    .line 134
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/TypeBlock;->getId()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/reandroid/arsc/pool/TypeStringPool;->getById(I)Lcom/reandroid/arsc/item/TypeString;

    move-result-object v0

    iput-object v0, p0, Lcom/reandroid/arsc/chunk/TypeBlock;->mTypeString:Lcom/reandroid/arsc/item/TypeString;

    return-object v0
.end method

.method public hasComplexEntry()Ljava/lang/Boolean;
    .locals 0

    .line 258
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/TypeBlock;->getParentSpecTypePair()Lcom/reandroid/arsc/container/SpecTypePair;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 260
    invoke-virtual {p0}, Lcom/reandroid/arsc/container/SpecTypePair;->hasComplexEntry()Ljava/lang/Boolean;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public isDefault()Z
    .locals 0

    .line 177
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/TypeBlock;->getResConfig()Lcom/reandroid/arsc/value/ResConfig;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ResConfig;->isDefault()Z

    move-result p0

    return p0
.end method

.method public isEmpty()Z
    .locals 0

    .line 174
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/TypeBlock;->getEntryArray()Lcom/reandroid/arsc/list/EntryItemList;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/arsc/list/EntryItemList;->isEmptyEntries()Z

    move-result p0

    return p0
.end method

.method public isEqualTypeName(Ljava/lang/String;)Z
    .locals 0

    .line 365
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/TypeBlock;->getTypeName()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0, p1}, Lcom/reandroid/arsc/chunk/TypeBlock;->isEqualTypeName(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public isOffset16()Z
    .locals 0

    .line 95
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/TypeBlock;->getHeaderBlock()Lcom/reandroid/arsc/header/HeaderBlock;

    move-result-object p0

    check-cast p0, Lcom/reandroid/arsc/header/TypeHeader;

    invoke-virtual {p0}, Lcom/reandroid/arsc/header/TypeHeader;->isOffset16()Z

    move-result p0

    return p0
.end method

.method public isSparse()Z
    .locals 0

    .line 92
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/TypeBlock;->getHeaderBlock()Lcom/reandroid/arsc/header/HeaderBlock;

    move-result-object p0

    check-cast p0, Lcom/reandroid/arsc/header/TypeHeader;

    invoke-virtual {p0}, Lcom/reandroid/arsc/header/TypeHeader;->isSparse()Z

    move-result p0

    return p0
.end method

.method public isTypeAttr()Z
    .locals 0

    .line 70
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/TypeBlock;->getTypeString()Lcom/reandroid/arsc/item/TypeString;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 72
    invoke-virtual {p0}, Lcom/reandroid/arsc/item/TypeString;->isTypeAttr()Z

    move-result p0

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public isTypeId()Z
    .locals 0

    .line 77
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/TypeBlock;->getTypeString()Lcom/reandroid/arsc/item/TypeString;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 79
    invoke-virtual {p0}, Lcom/reandroid/arsc/item/TypeString;->isTypeId()Z

    move-result p0

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public iterator()Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/arsc/value/Entry;",
            ">;"
        }
    .end annotation

    .line 246
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/TypeBlock;->getEntryArray()Lcom/reandroid/arsc/list/EntryItemList;

    move-result-object p0

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/list/EntryItemList;->iterator(Z)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public listEntries(Z)Ljava/util/List;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(Z)",
            "Ljava/util/List<",
            "Lcom/reandroid/arsc/value/Entry;",
            ">;"
        }
    .end annotation

    .line 274
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/TypeBlock;->getEntryArray()Lcom/reandroid/arsc/list/EntryItemList;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/list/EntryItemList;->iterator(Z)Ljava/util/Iterator;

    move-result-object p0

    invoke-static {p0}, Lcom/reandroid/utils/collection/CollectionUtil;->toList(Ljava/util/Iterator;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public merge(Lcom/reandroid/arsc/chunk/TypeBlock;)V
    .locals 3

    if-eqz p1, :cond_2

    if-eq p1, p0, :cond_2

    .line 340
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/TypeBlock;->getTypeId()B

    move-result v0

    invoke-virtual {p1}, Lcom/reandroid/arsc/chunk/TypeBlock;->getTypeId()B

    move-result v1

    if-ne v0, v1, :cond_1

    .line 344
    invoke-virtual {p1}, Lcom/reandroid/arsc/chunk/TypeBlock;->getTypeName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/chunk/TypeBlock;->setTypeName(Ljava/lang/String;)V

    .line 345
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/TypeBlock;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 346
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/TypeBlock;->getHeaderBlock()Lcom/reandroid/arsc/header/HeaderBlock;

    move-result-object v0

    check-cast v0, Lcom/reandroid/arsc/header/TypeHeader;

    .line 347
    invoke-virtual {p1}, Lcom/reandroid/arsc/chunk/TypeBlock;->getHeaderBlock()Lcom/reandroid/arsc/header/HeaderBlock;

    move-result-object v1

    check-cast v1, Lcom/reandroid/arsc/header/TypeHeader;

    invoke-virtual {v1}, Lcom/reandroid/arsc/header/TypeHeader;->getOffsetType()I

    move-result v1

    .line 346
    invoke-virtual {v0, v1}, Lcom/reandroid/arsc/header/TypeHeader;->setOffsetType(I)V

    .line 349
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/TypeBlock;->getEntryArray()Lcom/reandroid/arsc/list/EntryItemList;

    move-result-object p0

    invoke-virtual {p1}, Lcom/reandroid/arsc/chunk/TypeBlock;->getEntryArray()Lcom/reandroid/arsc/list/EntryItemList;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/list/EntryItemList;->merge(Lcom/reandroid/arsc/list/EntryItemList;)V

    return-void

    .line 341
    :cond_1
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Can not merge different id types: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 342
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/TypeBlock;->getTypeId()B

    move-result p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v1, "!="

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p1}, Lcom/reandroid/arsc/chunk/TypeBlock;->getTypeId()B

    move-result p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_2
    return-void
.end method

.method protected onChunkRefreshed()V
    .locals 0

    return-void
.end method

.method protected onPreRefresh()V
    .locals 1

    .line 289
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/TypeBlock;->getHeaderBlock()Lcom/reandroid/arsc/header/HeaderBlock;

    move-result-object v0

    check-cast v0, Lcom/reandroid/arsc/header/TypeHeader;

    invoke-virtual {v0}, Lcom/reandroid/arsc/header/TypeHeader;->getConfig()Lcom/reandroid/arsc/value/ResConfig;

    move-result-object v0

    invoke-virtual {v0}, Lcom/reandroid/arsc/value/ResConfig;->refresh()V

    .line 290
    invoke-super {p0}, Lcom/reandroid/arsc/chunk/Chunk;->onPreRefresh()V

    return-void
.end method

.method public realSize()I
    .locals 0

    .line 239
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/TypeBlock;->getEntryArray()Lcom/reandroid/arsc/list/EntryItemList;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/arsc/list/EntryItemList;->countNonNull()I

    move-result p0

    return p0
.end method

.method public removeNullEntries(I)Z
    .locals 1

    const v0, 0xffff

    and-int/2addr p1, v0

    .line 104
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/TypeBlock;->getEntryArray()Lcom/reandroid/arsc/list/EntryItemList;

    move-result-object p0

    .line 105
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/list/EntryItemList;->removeAllNull(I)V

    .line 106
    invoke-virtual {p0}, Lcom/reandroid/arsc/list/EntryItemList;->size()I

    move-result p0

    if-ne p0, p1, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public setEntryCount(I)V
    .locals 2

    .line 166
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/TypeBlock;->getHeaderBlock()Lcom/reandroid/arsc/header/HeaderBlock;

    move-result-object v0

    check-cast v0, Lcom/reandroid/arsc/header/TypeHeader;

    invoke-virtual {v0}, Lcom/reandroid/arsc/header/TypeHeader;->getCountItem()Lcom/reandroid/arsc/item/IntegerReference;

    move-result-object v0

    .line 167
    invoke-interface {v0}, Lcom/reandroid/arsc/item/IntegerReference;->get()I

    move-result v1

    if-ne p1, v1, :cond_0

    return-void

    .line 170
    :cond_0
    invoke-interface {v0, p1}, Lcom/reandroid/arsc/item/IntegerReference;->set(I)V

    .line 171
    invoke-direct {p0, p1}, Lcom/reandroid/arsc/chunk/TypeBlock;->onSetEntryCount(I)V

    return-void
.end method

.method public setId(I)V
    .locals 0

    and-int/lit16 p1, p1, 0xff

    int-to-byte p1, p1

    .line 144
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/chunk/TypeBlock;->setTypeId(B)V

    return-void
.end method

.method public setQualifiers(Ljava/lang/String;)V
    .locals 0

    .line 183
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/TypeBlock;->getResConfig()Lcom/reandroid/arsc/value/ResConfig;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/value/ResConfig;->parseQualifiers(Ljava/lang/String;)[Ljava/lang/String;

    return-void
.end method

.method public setTypeId(B)V
    .locals 0

    .line 147
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/TypeBlock;->getHeaderBlock()Lcom/reandroid/arsc/header/HeaderBlock;

    move-result-object p0

    check-cast p0, Lcom/reandroid/arsc/header/TypeHeader;

    invoke-virtual {p0}, Lcom/reandroid/arsc/header/TypeHeader;->getId()Lcom/reandroid/arsc/item/ByteItem;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/item/ByteItem;->set(B)V

    return-void
.end method

.method public setTypeName(Ljava/lang/String;)V
    .locals 2

    .line 150
    invoke-direct {p0}, Lcom/reandroid/arsc/chunk/TypeBlock;->getTypeStringPool()Lcom/reandroid/arsc/pool/TypeStringPool;

    move-result-object v0

    .line 151
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/TypeBlock;->getId()I

    move-result p0

    .line 152
    invoke-virtual {v0, p0}, Lcom/reandroid/arsc/pool/TypeStringPool;->getById(I)Lcom/reandroid/arsc/item/TypeString;

    move-result-object v1

    if-nez v1, :cond_0

    .line 154
    invoke-virtual {v0, p0, p1}, Lcom/reandroid/arsc/pool/TypeStringPool;->getOrCreate(ILjava/lang/String;)Lcom/reandroid/arsc/item/TypeString;

    move-result-object v1

    .line 156
    :cond_0
    invoke-virtual {v1, p1}, Lcom/reandroid/arsc/item/TypeString;->set(Ljava/lang/String;)V

    return-void
.end method

.method public size()I
    .locals 0

    .line 242
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/TypeBlock;->getEntryArray()Lcom/reandroid/arsc/list/EntryItemList;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/arsc/list/EntryItemList;->size()I

    move-result p0

    return p0
.end method

.method public bridge synthetic toJson()Lcom/reandroid/json/JSONItem;
    .locals 0

    .line 43
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/TypeBlock;->toJson()Lcom/reandroid/json/JSONObject;

    move-result-object p0

    return-object p0
.end method

.method public toJson()Lcom/reandroid/json/JSONObject;
    .locals 3

    .line 308
    new-instance v0, Lcom/reandroid/json/JSONObject;

    invoke-direct {v0}, Lcom/reandroid/json/JSONObject;-><init>()V

    .line 309
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/TypeBlock;->isSparse()Z

    move-result v1

    const/4 v2, 0x1

    if-eqz v1, :cond_0

    .line 310
    const-string v1, "is_sparse"

    invoke-virtual {v0, v1, v2}, Lcom/reandroid/json/JSONObject;->put(Ljava/lang/String;Z)Lcom/reandroid/json/JSONObject;

    .line 312
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/TypeBlock;->isOffset16()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 313
    const-string v1, "is_offset16"

    invoke-virtual {v0, v1, v2}, Lcom/reandroid/json/JSONObject;->put(Ljava/lang/String;Z)Lcom/reandroid/json/JSONObject;

    .line 315
    :cond_1
    const-string v1, "id"

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/TypeBlock;->getId()I

    move-result v2

    invoke-virtual {v0, v1, v2}, Lcom/reandroid/json/JSONObject;->put(Ljava/lang/String;I)Lcom/reandroid/json/JSONObject;

    .line 316
    const-string v1, "name"

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/TypeBlock;->getTypeName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/reandroid/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lcom/reandroid/json/JSONObject;

    .line 317
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/TypeBlock;->getResConfig()Lcom/reandroid/arsc/value/ResConfig;

    move-result-object v1

    invoke-virtual {v1}, Lcom/reandroid/arsc/value/ResConfig;->toJson()Lcom/reandroid/json/JSONObject;

    move-result-object v1

    const-string v2, "config"

    invoke-virtual {v0, v2, v1}, Lcom/reandroid/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lcom/reandroid/json/JSONObject;

    .line 318
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/TypeBlock;->getEntryArray()Lcom/reandroid/arsc/list/EntryItemList;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/arsc/list/EntryItemList;->toJson()Lcom/reandroid/json/JSONArray;

    move-result-object p0

    const-string v1, "entries"

    invoke-virtual {v0, v1, p0}, Lcom/reandroid/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lcom/reandroid/json/JSONObject;

    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 369
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/TypeBlock;->getTypeName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v1, 0x7b

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/TypeBlock;->getHeaderBlock()Lcom/reandroid/arsc/header/HeaderBlock;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    const/16 v0, 0x7d

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
