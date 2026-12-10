.class public abstract Lcom/reandroid/arsc/value/ValueItem;
.super Lcom/reandroid/arsc/item/BlockItem;
.source "ValueItem.java"

# interfaces
.implements Lcom/reandroid/arsc/value/Value;
.implements Lcom/reandroid/json/JSONConvert;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/reandroid/arsc/value/ValueItem$ValueStringReference;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/reandroid/arsc/item/BlockItem;",
        "Lcom/reandroid/arsc/value/Value;",
        "Lcom/reandroid/json/JSONConvert<",
        "Lcom/reandroid/json/JSONObject;",
        ">;"
    }
.end annotation


# static fields
.field public static final NAME_data:Ljava/lang/String; = "data"

.field public static final NAME_value_type:Ljava/lang/String; = "value_type"

.field private static final OFFSET_DATA:I = 0x4

.field private static final OFFSET_RES0:I = 0x2

.field private static final OFFSET_SIZE:I = 0x0

.field private static final OFFSET_TYPE:I = 0x3


# instance fields
.field private mStringReference:Lcom/reandroid/arsc/item/ReferenceItem;

.field private final sizeOffset:I


# direct methods
.method public constructor <init>(II)V
    .locals 0

    .line 53
    invoke-direct {p0, p1}, Lcom/reandroid/arsc/item/BlockItem;-><init>(I)V

    .line 54
    iput p2, p0, Lcom/reandroid/arsc/value/ValueItem;->sizeOffset:I

    .line 55
    invoke-direct {p0}, Lcom/reandroid/arsc/value/ValueItem;->writeSize()V

    return-void
.end method

.method private decodeAsReferenceString(Lcom/reandroid/arsc/value/ValueType;Z)Ljava/lang/String;
    .locals 2

    .line 467
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ValueItem;->getData()I

    move-result v0

    if-nez v0, :cond_0

    const/4 p0, 0x0

    .line 469
    invoke-static {p0, p1, v0}, Lcom/reandroid/arsc/coder/ValueCoder;->decodeReference(Lcom/reandroid/arsc/chunk/PackageBlock;Lcom/reandroid/arsc/value/ValueType;I)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 471
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ValueItem;->getValueAsReference()Lcom/reandroid/arsc/model/ResourceEntry;

    move-result-object v1

    if-eqz p2, :cond_1

    if-nez v1, :cond_1

    .line 472
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ValueItem;->getPackageBlock()Lcom/reandroid/arsc/chunk/PackageBlock;

    move-result-object p2

    if-nez p2, :cond_1

    .line 473
    new-instance p0, Ljava/lang/NullPointerException;

    const-string p1, "Parent package block is null"

    invoke-direct {p0, p1}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_1
    if-eqz v1, :cond_2

    .line 475
    invoke-virtual {v1}, Lcom/reandroid/arsc/model/ResourceEntry;->isDeclared()Z

    move-result p2

    if-eqz p2, :cond_2

    .line 478
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ValueItem;->getPackageBlock()Lcom/reandroid/arsc/chunk/PackageBlock;

    move-result-object p0

    invoke-virtual {v1, p0, p1}, Lcom/reandroid/arsc/model/ResourceEntry;->buildReference(Lcom/reandroid/arsc/chunk/PackageBlock;Lcom/reandroid/arsc/value/ValueType;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 476
    :cond_2
    sget-object p0, Lcom/reandroid/arsc/value/ValueType;->REFERENCE:Lcom/reandroid/arsc/value/ValueType;

    if-ne p1, p0, :cond_3

    const/4 p0, 0x1

    goto :goto_0

    :cond_3
    const/4 p0, 0x0

    :goto_0
    invoke-static {p0, v0}, Lcom/reandroid/arsc/coder/ValueCoder;->decodeUnknownResourceId(ZI)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private initializeBytes(Lcom/reandroid/arsc/io/BlockReader;)I
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 245
    invoke-virtual {p1}, Lcom/reandroid/arsc/io/BlockReader;->getPosition()I

    move-result v0

    .line 246
    iget v1, p0, Lcom/reandroid/arsc/value/ValueItem;->sizeOffset:I

    .line 247
    invoke-virtual {p1, v1}, Lcom/reandroid/arsc/io/BlockReader;->offset(I)V

    .line 248
    invoke-virtual {p1}, Lcom/reandroid/arsc/io/BlockReader;->readUnsignedShort()I

    move-result v2

    const/16 v3, 0x8

    if-ge v2, v3, :cond_0

    .line 251
    invoke-virtual {p1}, Lcom/reandroid/arsc/io/BlockReader;->available()I

    move-result v4

    if-ge v4, v3, :cond_1

    :cond_0
    move v3, v2

    .line 255
    :cond_1
    invoke-virtual {p1, v0}, Lcom/reandroid/arsc/io/BlockReader;->seek(I)V

    add-int/2addr v1, v3

    const/4 p1, 0x0

    .line 256
    invoke-virtual {p0, v1, p1}, Lcom/reandroid/arsc/value/ValueItem;->setBytesLength(IZ)V

    return v2
.end method

.method private linkStringReference()V
    .locals 2

    .line 190
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ValueItem;->getStringPool()Lcom/reandroid/arsc/pool/StringPool;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 191
    invoke-virtual {v0}, Lcom/reandroid/arsc/pool/StringPool;->isStringLinkLocked()Z

    move-result v1

    if-nez v1, :cond_0

    .line 194
    invoke-direct {p0, v0}, Lcom/reandroid/arsc/value/ValueItem;->linkStringReference(Lcom/reandroid/arsc/pool/StringPool;)V

    :cond_0
    return-void
.end method

.method private linkStringReference(Lcom/reandroid/arsc/pool/StringPool;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/arsc/pool/StringPool<",
            "*>;)V"
        }
    .end annotation

    .line 197
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ValueItem;->getData()I

    move-result v0

    invoke-virtual {p1, v0}, Lcom/reandroid/arsc/pool/StringPool;->get(I)Lcom/reandroid/arsc/item/StringItem;

    move-result-object p1

    if-nez p1, :cond_0

    .line 199
    invoke-direct {p0}, Lcom/reandroid/arsc/value/ValueItem;->unLinkStringReference()V

    return-void

    .line 202
    :cond_0
    iget-object v0, p0, Lcom/reandroid/arsc/value/ValueItem;->mStringReference:Lcom/reandroid/arsc/item/ReferenceItem;

    if-eqz v0, :cond_1

    .line 204
    invoke-direct {p0}, Lcom/reandroid/arsc/value/ValueItem;->unLinkStringReference()V

    .line 206
    :cond_1
    new-instance v0, Lcom/reandroid/arsc/value/ValueItem$ValueStringReference;

    invoke-direct {v0, p0}, Lcom/reandroid/arsc/value/ValueItem$ValueStringReference;-><init>(Lcom/reandroid/arsc/value/ValueItem;)V

    .line 207
    iput-object v0, p0, Lcom/reandroid/arsc/value/ValueItem;->mStringReference:Lcom/reandroid/arsc/item/ReferenceItem;

    .line 208
    invoke-virtual {p1, v0}, Lcom/reandroid/arsc/item/StringItem;->addReference(Lcom/reandroid/arsc/item/ReferenceItem;)V

    return-void
.end method

.method private onTypeChanged(BB)V
    .locals 1

    .line 182
    sget-object v0, Lcom/reandroid/arsc/value/ValueType;->STRING:Lcom/reandroid/arsc/value/ValueType;

    invoke-virtual {v0}, Lcom/reandroid/arsc/value/ValueType;->getByte()B

    move-result v0

    if-ne p1, v0, :cond_0

    .line 184
    invoke-direct {p0}, Lcom/reandroid/arsc/value/ValueItem;->unLinkStringReference()V

    return-void

    :cond_0
    if-ne p2, v0, :cond_1

    .line 186
    invoke-direct {p0}, Lcom/reandroid/arsc/value/ValueItem;->linkStringReference()V

    :cond_1
    return-void
.end method

.method private unLinkStringReference()V
    .locals 2

    .line 211
    iget-object v0, p0, Lcom/reandroid/arsc/value/ValueItem;->mStringReference:Lcom/reandroid/arsc/item/ReferenceItem;

    if-nez v0, :cond_0

    return-void

    :cond_0
    const/4 v1, 0x0

    .line 215
    iput-object v1, p0, Lcom/reandroid/arsc/value/ValueItem;->mStringReference:Lcom/reandroid/arsc/item/ReferenceItem;

    .line 216
    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/value/ValueItem;->onUnlinkDataString(Lcom/reandroid/arsc/item/ReferenceItem;)V

    return-void
.end method

.method private writeSize()V
    .locals 2

    .line 127
    iget v0, p0, Lcom/reandroid/arsc/value/ValueItem;->sizeOffset:I

    .line 128
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ValueItem;->countBytes()I

    move-result v1

    sub-int/2addr v1, v0

    .line 129
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ValueItem;->getBytesInternal()[B

    move-result-object p0

    int-to-short v1, v1

    invoke-static {p0, v0, v1}, Lcom/reandroid/arsc/value/ValueItem;->putShort([BIS)V

    return-void
.end method


# virtual methods
.method public decodeValue()Ljava/lang/String;
    .locals 1

    const/4 v0, 0x1

    .line 451
    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/value/ValueItem;->decodeValue(Z)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public decodeValue(Z)Ljava/lang/String;
    .locals 2

    .line 454
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ValueItem;->getValueType()Lcom/reandroid/arsc/value/ValueType;

    move-result-object v0

    if-nez v0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 458
    :cond_0
    invoke-virtual {v0}, Lcom/reandroid/arsc/value/ValueType;->isReference()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 459
    invoke-direct {p0, v0, p1}, Lcom/reandroid/arsc/value/ValueItem;->decodeAsReferenceString(Lcom/reandroid/arsc/value/ValueType;Z)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 461
    :cond_1
    sget-object p1, Lcom/reandroid/arsc/value/ValueType;->STRING:Lcom/reandroid/arsc/value/ValueType;

    if-ne v0, p1, :cond_2

    .line 462
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ValueItem;->getValueAsString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 464
    :cond_2
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ValueItem;->getData()I

    move-result p0

    invoke-static {v0, p0}, Lcom/reandroid/arsc/coder/ValueCoder;->decode(Lcom/reandroid/arsc/value/ValueType;I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic fromJson(Lcom/reandroid/json/JSONItem;)V
    .locals 0

    .line 46
    check-cast p1, Lcom/reandroid/json/JSONObject;

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/value/ValueItem;->fromJson(Lcom/reandroid/json/JSONObject;)V

    return-void
.end method

.method public fromJson(Lcom/reandroid/json/JSONObject;)V
    .locals 4

    if-eqz p1, :cond_3

    .line 505
    const-string v0, "value_type"

    invoke-virtual {p1, v0}, Lcom/reandroid/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/reandroid/arsc/value/ValueType;->fromName(Ljava/lang/String;)Lcom/reandroid/arsc/value/ValueType;

    move-result-object v0

    .line 506
    sget-object v1, Lcom/reandroid/arsc/value/ValueType;->STRING:Lcom/reandroid/arsc/value/ValueType;

    const-string v2, "data"

    if-ne v0, v1, :cond_1

    .line 507
    invoke-virtual {p1, v2}, Lcom/reandroid/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lcom/reandroid/json/JSONObject;

    move-result-object v1

    .line 508
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ValueItem;->getStringPool()Lcom/reandroid/arsc/pool/StringPool;

    move-result-object v3

    if-eqz v1, :cond_0

    .line 511
    invoke-virtual {v3, v1}, Lcom/reandroid/arsc/pool/StringPool;->getOrCreate(Lcom/reandroid/json/JSONObject;)Lcom/reandroid/arsc/item/StringItem;

    move-result-object p1

    goto :goto_0

    .line 513
    :cond_0
    invoke-virtual {p1, v2}, Lcom/reandroid/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v3, p1}, Lcom/reandroid/arsc/pool/StringPool;->getOrCreate(Ljava/lang/String;)Lcom/reandroid/arsc/item/StringItem;

    move-result-object p1

    .line 515
    :goto_0
    invoke-virtual {p1}, Lcom/reandroid/arsc/item/StringItem;->getIndex()I

    move-result p1

    invoke-virtual {p0, v0, p1}, Lcom/reandroid/arsc/value/ValueItem;->setTypeAndData(Lcom/reandroid/arsc/value/ValueType;I)V

    return-void

    .line 516
    :cond_1
    sget-object v1, Lcom/reandroid/arsc/value/ValueType;->BOOLEAN:Lcom/reandroid/arsc/value/ValueType;

    if-ne v0, v1, :cond_2

    .line 517
    invoke-virtual {p1, v2}, Lcom/reandroid/json/JSONObject;->getBoolean(Ljava/lang/String;)Z

    move-result p1

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/value/ValueItem;->setValueAsBoolean(Z)V

    return-void

    .line 519
    :cond_2
    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/value/ValueItem;->setValueType(Lcom/reandroid/arsc/value/ValueType;)V

    .line 520
    invoke-virtual {p1, v2}, Lcom/reandroid/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/value/ValueItem;->setData(I)V

    :cond_3
    return-void
.end method

.method public getData()I
    .locals 1

    .line 152
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ValueItem;->getBytesInternal()[B

    move-result-object v0

    iget p0, p0, Lcom/reandroid/arsc/value/ValueItem;->sizeOffset:I

    add-int/lit8 p0, p0, 0x4

    invoke-static {v0, p0}, Lcom/reandroid/arsc/value/ValueItem;->getInteger([BI)I

    move-result p0

    return p0
.end method

.method public getDataAsPoolString()Lcom/reandroid/arsc/item/StringItem;
    .locals 3

    .line 172
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ValueItem;->getValueType()Lcom/reandroid/arsc/value/ValueType;

    move-result-object v0

    sget-object v1, Lcom/reandroid/arsc/value/ValueType;->STRING:Lcom/reandroid/arsc/value/ValueType;

    const/4 v2, 0x0

    if-eq v0, v1, :cond_0

    return-object v2

    .line 175
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ValueItem;->getStringPool()Lcom/reandroid/arsc/pool/StringPool;

    move-result-object v0

    if-nez v0, :cond_1

    return-object v2

    .line 179
    :cond_1
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ValueItem;->getData()I

    move-result p0

    invoke-virtual {v0, p0}, Lcom/reandroid/arsc/pool/StringPool;->get(I)Lcom/reandroid/arsc/item/StringItem;

    move-result-object p0

    return-object p0
.end method

.method public getPackageBlock()Lcom/reandroid/arsc/chunk/PackageBlock;
    .locals 0

    .line 73
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ValueItem;->getParentChunk()Lcom/reandroid/arsc/chunk/ParentChunk;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 75
    invoke-interface {p0}, Lcom/reandroid/arsc/chunk/ParentChunk;->getPackageBlock()Lcom/reandroid/arsc/chunk/PackageBlock;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method getRes0()B
    .locals 1

    .line 96
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ValueItem;->getBytesInternal()[B

    move-result-object v0

    iget p0, p0, Lcom/reandroid/arsc/value/ValueItem;->sizeOffset:I

    add-int/lit8 p0, p0, 0x2

    aget-byte p0, v0, p0

    return p0
.end method

.method public getSize()I
    .locals 1

    .line 116
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ValueItem;->getBytesInternal()[B

    move-result-object v0

    iget p0, p0, Lcom/reandroid/arsc/value/ValueItem;->sizeOffset:I

    invoke-static {v0, p0}, Lcom/reandroid/arsc/value/ValueItem;->getShort([BI)S

    move-result p0

    const v0, 0xffff

    and-int/2addr p0, v0

    return p0
.end method

.method public getStringPool()Lcom/reandroid/arsc/pool/StringPool;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/reandroid/arsc/pool/StringPool<",
            "*>;"
        }
    .end annotation

    .line 226
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ValueItem;->getParent()Lcom/reandroid/arsc/base/Block;

    move-result-object p0

    :goto_0
    if-eqz p0, :cond_1

    .line 228
    instance-of v0, p0, Lcom/reandroid/arsc/chunk/MainChunk;

    if-eqz v0, :cond_0

    .line 229
    check-cast p0, Lcom/reandroid/arsc/chunk/MainChunk;

    invoke-interface {p0}, Lcom/reandroid/arsc/chunk/MainChunk;->getStringPool()Lcom/reandroid/arsc/pool/StringPool;

    move-result-object p0

    return-object p0

    .line 231
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/arsc/base/Block;->getParent()Lcom/reandroid/arsc/base/Block;

    move-result-object p0

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method public getType()B
    .locals 1

    .line 102
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ValueItem;->getBytesInternal()[B

    move-result-object v0

    iget p0, p0, Lcom/reandroid/arsc/value/ValueItem;->sizeOffset:I

    add-int/lit8 p0, p0, 0x3

    aget-byte p0, v0, p0

    return p0
.end method

.method public getValueAsBoolean()Z
    .locals 0

    .line 365
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ValueItem;->getData()I

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public getValueAsEncoded()Ljava/lang/Object;
    .locals 2

    .line 272
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ValueItem;->getValueType()Lcom/reandroid/arsc/value/ValueType;

    move-result-object v0

    .line 273
    sget-object v1, Lcom/reandroid/arsc/value/ValueType;->STRING:Lcom/reandroid/arsc/value/ValueType;

    if-ne v0, v1, :cond_0

    .line 274
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ValueItem;->getValueAsString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 276
    :cond_0
    sget-object v1, Lcom/reandroid/arsc/value/ValueType;->BOOLEAN:Lcom/reandroid/arsc/value/ValueType;

    if-ne v0, v1, :cond_1

    .line 277
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ValueItem;->getValueAsBoolean()Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0

    .line 279
    :cond_1
    sget-object v1, Lcom/reandroid/arsc/value/ValueType;->DEC:Lcom/reandroid/arsc/value/ValueType;

    if-eq v0, v1, :cond_3

    sget-object v1, Lcom/reandroid/arsc/value/ValueType;->HEX:Lcom/reandroid/arsc/value/ValueType;

    if-eq v0, v1, :cond_3

    .line 282
    sget-object v1, Lcom/reandroid/arsc/value/ValueType;->FLOAT:Lcom/reandroid/arsc/value/ValueType;

    if-ne v0, v1, :cond_2

    .line 283
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ValueItem;->getValueAsFloat()Ljava/lang/Float;

    move-result-object p0

    return-object p0

    :cond_2
    const/4 p0, 0x0

    return-object p0

    .line 280
    :cond_3
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ValueItem;->getData()I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0
.end method

.method public getValueAsString()Ljava/lang/String;
    .locals 0

    .line 261
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ValueItem;->getDataAsPoolString()Lcom/reandroid/arsc/item/StringItem;

    move-result-object p0

    if-eqz p0, :cond_1

    .line 263
    invoke-virtual {p0}, Lcom/reandroid/arsc/item/StringItem;->getXml()Ljava/lang/String;

    move-result-object p0

    if-nez p0, :cond_0

    .line 265
    const-string p0, ""

    :cond_0
    return-object p0

    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method public getValueAsStyleDocument()Lcom/reandroid/xml/StyleDocument;
    .locals 0

    .line 288
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ValueItem;->getDataAsPoolString()Lcom/reandroid/arsc/item/StringItem;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 290
    invoke-virtual {p0}, Lcom/reandroid/arsc/item/StringItem;->getStyleDocument()Lcom/reandroid/xml/StyleDocument;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public getValueType()Lcom/reandroid/arsc/value/ValueType;
    .locals 0

    .line 140
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ValueItem;->getType()B

    move-result p0

    invoke-static {p0}, Lcom/reandroid/arsc/value/ValueType;->valueOf(B)Lcom/reandroid/arsc/value/ValueType;

    move-result-object p0

    return-object p0
.end method

.method public isUndefined()Z
    .locals 2

    .line 59
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ValueItem;->getValueType()Lcom/reandroid/arsc/value/ValueType;

    move-result-object v0

    sget-object v1, Lcom/reandroid/arsc/value/ValueType;->NULL:Lcom/reandroid/arsc/value/ValueType;

    if-ne v0, v1, :cond_0

    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ValueItem;->getData()I

    move-result p0

    if-nez p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method linkTableStrings(Lcom/reandroid/arsc/pool/TableStringPool;)V
    .locals 2

    .line 81
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ValueItem;->getValueType()Lcom/reandroid/arsc/value/ValueType;

    move-result-object v0

    sget-object v1, Lcom/reandroid/arsc/value/ValueType;->STRING:Lcom/reandroid/arsc/value/ValueType;

    if-ne v0, v1, :cond_0

    .line 82
    invoke-direct {p0, p1}, Lcom/reandroid/arsc/value/ValueItem;->linkStringReference(Lcom/reandroid/arsc/pool/StringPool;)V

    :cond_0
    return-void
.end method

.method public merge(Lcom/reandroid/arsc/value/ValueItem;)V
    .locals 2

    if-eqz p1, :cond_3

    if-eq p1, p0, :cond_3

    .line 386
    invoke-virtual {p1}, Lcom/reandroid/arsc/value/ValueItem;->getSize()I

    move-result v0

    if-eqz v0, :cond_0

    .line 388
    invoke-virtual {p1}, Lcom/reandroid/arsc/value/ValueItem;->getSize()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/value/ValueItem;->setSize(I)V

    .line 390
    :cond_0
    invoke-virtual {p1}, Lcom/reandroid/arsc/value/ValueItem;->getValueType()Lcom/reandroid/arsc/value/ValueType;

    move-result-object v0

    .line 391
    sget-object v1, Lcom/reandroid/arsc/value/ValueType;->STRING:Lcom/reandroid/arsc/value/ValueType;

    if-ne v0, v1, :cond_2

    .line 392
    invoke-virtual {p1}, Lcom/reandroid/arsc/value/ValueItem;->getDataAsPoolString()Lcom/reandroid/arsc/item/StringItem;

    move-result-object p1

    if-eqz p1, :cond_3

    .line 394
    invoke-virtual {p1}, Lcom/reandroid/arsc/item/StringItem;->getStyleDocument()Lcom/reandroid/xml/StyleDocument;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 396
    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/value/ValueItem;->setValueAsString(Lcom/reandroid/xml/StyleDocument;)V

    return-void

    .line 398
    :cond_1
    invoke-virtual {p1}, Lcom/reandroid/arsc/item/StringItem;->get()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/value/ValueItem;->setValueAsString(Ljava/lang/String;)V

    return-void

    .line 402
    :cond_2
    invoke-virtual {p1}, Lcom/reandroid/arsc/value/ValueItem;->getData()I

    move-result p1

    invoke-virtual {p0, v0, p1}, Lcom/reandroid/arsc/value/ValueItem;->setTypeAndData(Lcom/reandroid/arsc/value/ValueType;I)V

    :cond_3
    return-void
.end method

.method public mergeWithName(Lcom/reandroid/arsc/refactor/ResourceMergeOption;Lcom/reandroid/arsc/value/ValueItem;)V
    .locals 3

    if-eqz p2, :cond_8

    if-eq p2, p0, :cond_8

    .line 409
    invoke-virtual {p2}, Lcom/reandroid/arsc/value/ValueItem;->getSize()I

    move-result v0

    if-eqz v0, :cond_0

    .line 411
    invoke-virtual {p2}, Lcom/reandroid/arsc/value/ValueItem;->getSize()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/value/ValueItem;->setSize(I)V

    .line 413
    :cond_0
    invoke-virtual {p2}, Lcom/reandroid/arsc/value/ValueItem;->getValueType()Lcom/reandroid/arsc/value/ValueType;

    move-result-object v0

    .line 414
    sget-object v1, Lcom/reandroid/arsc/value/ValueType;->STRING:Lcom/reandroid/arsc/value/ValueType;

    if-ne v0, v1, :cond_2

    .line 415
    invoke-virtual {p2}, Lcom/reandroid/arsc/value/ValueItem;->getValueAsStyleDocument()Lcom/reandroid/xml/StyleDocument;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 417
    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/value/ValueItem;->setValueAsString(Lcom/reandroid/xml/StyleDocument;)V

    return-void

    .line 419
    :cond_1
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ValueItem;->getPackageBlock()Lcom/reandroid/arsc/chunk/PackageBlock;

    move-result-object v0

    invoke-virtual {v0}, Lcom/reandroid/arsc/chunk/PackageBlock;->getTableBlock()Lcom/reandroid/arsc/chunk/TableBlock;

    move-result-object v0

    invoke-virtual {v0}, Lcom/reandroid/arsc/chunk/TableBlock;->getApkFile()Lcom/reandroid/arsc/ApkFile;

    move-result-object v0

    .line 420
    invoke-virtual {p2}, Lcom/reandroid/arsc/value/ValueItem;->getPackageBlock()Lcom/reandroid/arsc/chunk/PackageBlock;

    move-result-object v1

    invoke-virtual {v1}, Lcom/reandroid/arsc/chunk/PackageBlock;->getTableBlock()Lcom/reandroid/arsc/chunk/TableBlock;

    move-result-object v1

    invoke-virtual {v1}, Lcom/reandroid/arsc/chunk/TableBlock;->getApkFile()Lcom/reandroid/arsc/ApkFile;

    move-result-object v1

    .line 421
    invoke-virtual {p2}, Lcom/reandroid/arsc/value/ValueItem;->getValueAsString()Ljava/lang/String;

    move-result-object p2

    .line 422
    invoke-virtual {p0, p2}, Lcom/reandroid/arsc/value/ValueItem;->setValueAsString(Ljava/lang/String;)V

    if-eqz v0, :cond_8

    if-eqz v1, :cond_8

    .line 424
    invoke-interface {v0, p1, v1, p2}, Lcom/reandroid/arsc/ApkFile;->mergeWithName(Lcom/reandroid/arsc/refactor/ResourceMergeOption;Lcom/reandroid/arsc/ApkFile;Ljava/lang/String;)V

    return-void

    .line 427
    :cond_2
    invoke-virtual {v0}, Lcom/reandroid/arsc/value/ValueType;->isReference()Z

    move-result v1

    if-eqz v1, :cond_7

    .line 429
    invoke-virtual {p2}, Lcom/reandroid/arsc/value/ValueItem;->getValueAsReference()Lcom/reandroid/arsc/model/ResourceEntry;

    move-result-object v1

    if-nez v1, :cond_3

    .line 431
    invoke-virtual {p2}, Lcom/reandroid/arsc/value/ValueItem;->getData()I

    move-result p1

    goto :goto_1

    .line 432
    :cond_3
    invoke-virtual {p2}, Lcom/reandroid/arsc/value/ValueItem;->getPackageBlock()Lcom/reandroid/arsc/chunk/PackageBlock;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/reandroid/arsc/model/ResourceEntry;->isContext(Lcom/reandroid/arsc/chunk/PackageBlock;)Z

    move-result v2

    if-eqz v2, :cond_6

    .line 434
    invoke-virtual {v1}, Lcom/reandroid/arsc/model/ResourceEntry;->isDeclared()Z

    move-result p2

    if-eqz p2, :cond_4

    .line 435
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ValueItem;->getPackageBlock()Lcom/reandroid/arsc/chunk/PackageBlock;

    move-result-object p2

    invoke-virtual {p2, p1, v1}, Lcom/reandroid/arsc/chunk/PackageBlock;->mergeWithName(Lcom/reandroid/arsc/refactor/ResourceMergeOption;Lcom/reandroid/arsc/model/ResourceEntry;)Lcom/reandroid/arsc/model/ResourceEntry;

    move-result-object p1

    goto :goto_0

    .line 437
    :cond_4
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ValueItem;->getPackageBlock()Lcom/reandroid/arsc/chunk/PackageBlock;

    move-result-object p2

    invoke-virtual {p1, p2, v1}, Lcom/reandroid/arsc/refactor/ResourceMergeOption;->resolveUndeclared(Lcom/reandroid/arsc/chunk/PackageBlock;Lcom/reandroid/arsc/model/ResourceEntry;)Lcom/reandroid/arsc/model/ResourceEntry;

    move-result-object p1

    :goto_0
    if-eqz p1, :cond_5

    .line 440
    invoke-virtual {p1}, Lcom/reandroid/arsc/model/ResourceEntry;->getResourceId()I

    move-result p1

    goto :goto_1

    :cond_5
    const/4 p1, 0x0

    goto :goto_1

    .line 443
    :cond_6
    invoke-virtual {p2}, Lcom/reandroid/arsc/value/ValueItem;->getData()I

    move-result p1

    .line 445
    :goto_1
    invoke-virtual {p0, v0, p1}, Lcom/reandroid/arsc/value/ValueItem;->setTypeAndData(Lcom/reandroid/arsc/value/ValueType;I)V

    return-void

    .line 447
    :cond_7
    invoke-virtual {p2}, Lcom/reandroid/arsc/value/ValueItem;->getData()I

    move-result p1

    invoke-virtual {p0, v0, p1}, Lcom/reandroid/arsc/value/ValueItem;->setTypeAndData(Lcom/reandroid/arsc/value/ValueType;I)V

    :cond_8
    return-void
.end method

.method protected onDataChanged()V
    .locals 0

    return-void
.end method

.method protected onDataLoaded()V
    .locals 2

    .line 132
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ValueItem;->getValueType()Lcom/reandroid/arsc/value/ValueType;

    move-result-object v0

    sget-object v1, Lcom/reandroid/arsc/value/ValueType;->STRING:Lcom/reandroid/arsc/value/ValueType;

    if-ne v0, v1, :cond_0

    .line 133
    invoke-direct {p0}, Lcom/reandroid/arsc/value/ValueItem;->linkStringReference()V

    return-void

    .line 135
    :cond_0
    invoke-direct {p0}, Lcom/reandroid/arsc/value/ValueItem;->unLinkStringReference()V

    return-void
.end method

.method public onReadBytes(Lcom/reandroid/arsc/io/BlockReader;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 237
    invoke-direct {p0, p1}, Lcom/reandroid/arsc/value/ValueItem;->initializeBytes(Lcom/reandroid/arsc/io/BlockReader;)I

    move-result v0

    .line 238
    invoke-super {p0, p1}, Lcom/reandroid/arsc/item/BlockItem;->onReadBytes(Lcom/reandroid/arsc/io/BlockReader;)V

    const/16 p1, 0x8

    if-ge v0, p1, :cond_0

    .line 240
    iget v0, p0, Lcom/reandroid/arsc/value/ValueItem;->sizeOffset:I

    add-int/2addr v0, p1

    const/4 p1, 0x0

    invoke-virtual {p0, v0, p1}, Lcom/reandroid/arsc/value/ValueItem;->setBytesLength(IZ)V

    .line 241
    invoke-direct {p0}, Lcom/reandroid/arsc/value/ValueItem;->writeSize()V

    :cond_0
    return-void
.end method

.method public onRemoved()V
    .locals 0

    .line 86
    invoke-direct {p0}, Lcom/reandroid/arsc/value/ValueItem;->unLinkStringReference()V

    return-void
.end method

.method protected onUnlinkDataString(Lcom/reandroid/arsc/item/ReferenceItem;)V
    .locals 0

    .line 219
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ValueItem;->getStringPool()Lcom/reandroid/arsc/pool/StringPool;

    move-result-object p0

    if-nez p0, :cond_0

    return-void

    .line 223
    :cond_0
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/pool/StringPool;->removeReference(Lcom/reandroid/arsc/item/ReferenceItem;)Lcom/reandroid/arsc/item/StringItem;

    return-void
.end method

.method public refresh()V
    .locals 0

    .line 91
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ValueItem;->updateSize()V

    return-void
.end method

.method public resolve(I)Lcom/reandroid/arsc/model/ResourceEntry;
    .locals 2

    .line 62
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ValueItem;->getPackageBlock()Lcom/reandroid/arsc/chunk/PackageBlock;

    move-result-object p0

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return-object v0

    .line 66
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/PackageBlock;->getTableBlock()Lcom/reandroid/arsc/chunk/TableBlock;

    move-result-object v1

    if-nez v1, :cond_1

    return-object v0

    .line 70
    :cond_1
    invoke-virtual {v1, p0, p1}, Lcom/reandroid/arsc/chunk/TableBlock;->getResource(Lcom/reandroid/arsc/chunk/PackageBlock;I)Lcom/reandroid/arsc/model/ResourceEntry;

    move-result-object p0

    return-object p0
.end method

.method public serializeAttribute(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;Ljava/lang/String;Z)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 345
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ValueItem;->getValueType()Lcom/reandroid/arsc/value/ValueType;

    move-result-object v0

    sget-object v1, Lcom/reandroid/arsc/value/ValueType;->STRING:Lcom/reandroid/arsc/value/ValueType;

    if-ne v0, v1, :cond_1

    .line 346
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ValueItem;->getDataAsPoolString()Lcom/reandroid/arsc/item/StringItem;

    move-result-object p4

    if-eqz p4, :cond_0

    .line 348
    invoke-virtual {p4, p1, p2, p3}, Lcom/reandroid/arsc/item/StringItem;->serializeAttribute(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 351
    :cond_0
    sget-object p4, Lcom/reandroid/arsc/coder/CoderUnknownStringRef;->INS:Lcom/reandroid/arsc/coder/CoderUnknownStringRef;

    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ValueItem;->getData()I

    move-result p0

    invoke-virtual {p4, p0}, Lcom/reandroid/arsc/coder/CoderUnknownStringRef;->decode(I)Ljava/lang/String;

    move-result-object p0

    invoke-interface {p1, p2, p3, p0}, Lorg/xmlpull/v1/XmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    return-void

    .line 355
    :cond_1
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ValueItem;->decodeValue()Ljava/lang/String;

    move-result-object p0

    if-eqz p4, :cond_2

    .line 356
    invoke-static {p0}, Lcom/reandroid/utils/StringsUtil;->isEmpty(Ljava/lang/String;)Z

    move-result p4

    if-eqz p4, :cond_2

    return-void

    :cond_2
    if-nez p0, :cond_3

    .line 360
    const-string p0, ""

    .line 362
    :cond_3
    invoke-interface {p1, p2, p3, p0}, Lorg/xmlpull/v1/XmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    return-void
.end method

.method public serializeAttribute(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;Z)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 342
    invoke-virtual {p0, p1, v0, p2, p3}, Lcom/reandroid/arsc/value/ValueItem;->serializeAttribute(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;Ljava/lang/String;Z)V

    return-void
.end method

.method public serializeText(Lorg/xmlpull/v1/XmlSerializer;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 322
    invoke-virtual {p0, p1, v0}, Lcom/reandroid/arsc/value/ValueItem;->serializeText(Lorg/xmlpull/v1/XmlSerializer;Z)V

    return-void
.end method

.method public serializeText(Lorg/xmlpull/v1/XmlSerializer;Z)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 325
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ValueItem;->getValueType()Lcom/reandroid/arsc/value/ValueType;

    move-result-object v0

    sget-object v1, Lcom/reandroid/arsc/value/ValueType;->STRING:Lcom/reandroid/arsc/value/ValueType;

    if-ne v0, v1, :cond_1

    .line 326
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ValueItem;->getDataAsPoolString()Lcom/reandroid/arsc/item/StringItem;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 328
    invoke-virtual {v0, p1, p2}, Lcom/reandroid/arsc/item/StringItem;->serializeText(Lorg/xmlpull/v1/XmlSerializer;Z)V

    return-void

    .line 330
    :cond_0
    sget-object p2, Lcom/reandroid/arsc/coder/CoderUnknownStringRef;->INS:Lcom/reandroid/arsc/coder/CoderUnknownStringRef;

    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ValueItem;->getData()I

    move-result p0

    invoke-virtual {p2, p0}, Lcom/reandroid/arsc/coder/CoderUnknownStringRef;->decode(I)Ljava/lang/String;

    move-result-object p0

    invoke-interface {p1, p0}, Lorg/xmlpull/v1/XmlSerializer;->text(Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    return-void

    .line 334
    :cond_1
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ValueItem;->decodeValue()Ljava/lang/String;

    move-result-object p0

    if-nez p0, :cond_2

    .line 337
    const-string p0, ""

    .line 339
    :cond_2
    invoke-interface {p1, p0}, Lorg/xmlpull/v1/XmlSerializer;->text(Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    return-void
.end method

.method public setData(I)V
    .locals 1

    .line 156
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ValueItem;->getData()I

    move-result v0

    if-ne v0, p1, :cond_0

    return-void

    .line 160
    :cond_0
    invoke-direct {p0}, Lcom/reandroid/arsc/value/ValueItem;->unLinkStringReference()V

    .line 161
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/value/ValueItem;->writeData(I)V

    .line 162
    sget-object p1, Lcom/reandroid/arsc/value/ValueType;->STRING:Lcom/reandroid/arsc/value/ValueType;

    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ValueItem;->getValueType()Lcom/reandroid/arsc/value/ValueType;

    move-result-object v0

    if-ne p1, v0, :cond_1

    .line 163
    invoke-direct {p0}, Lcom/reandroid/arsc/value/ValueItem;->linkStringReference()V

    .line 165
    :cond_1
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ValueItem;->onDataChanged()V

    return-void
.end method

.method setRes0(B)V
    .locals 1

    .line 99
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ValueItem;->getBytesInternal()[B

    move-result-object v0

    iget p0, p0, Lcom/reandroid/arsc/value/ValueItem;->sizeOffset:I

    add-int/lit8 p0, p0, 0x2

    aput-byte p1, v0, p0

    return-void
.end method

.method public setSize(I)V
    .locals 1

    .line 119
    iget v0, p0, Lcom/reandroid/arsc/value/ValueItem;->sizeOffset:I

    add-int/2addr v0, p1

    const/4 p1, 0x0

    .line 120
    invoke-virtual {p0, v0, p1}, Lcom/reandroid/arsc/value/ValueItem;->setBytesLength(IZ)V

    .line 121
    invoke-direct {p0}, Lcom/reandroid/arsc/value/ValueItem;->writeSize()V

    return-void
.end method

.method public setType(B)V
    .locals 3

    .line 105
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ValueItem;->getType()B

    move-result v0

    if-ne p1, v0, :cond_0

    return-void

    .line 108
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ValueItem;->getBytesInternal()[B

    move-result-object v0

    .line 109
    iget v1, p0, Lcom/reandroid/arsc/value/ValueItem;->sizeOffset:I

    add-int/lit8 v1, v1, 0x3

    .line 110
    aget-byte v2, v0, v1

    .line 111
    aput-byte p1, v0, v1

    .line 112
    invoke-direct {p0, v2, p1}, Lcom/reandroid/arsc/value/ValueItem;->onTypeChanged(BB)V

    .line 113
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ValueItem;->onDataChanged()V

    return-void
.end method

.method public setValue(Lcom/reandroid/arsc/coder/EncodeResult;)V
    .locals 2

    .line 374
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 376
    invoke-virtual {p1}, Lcom/reandroid/arsc/coder/EncodeResult;->isError()Z

    move-result v0

    if-nez v0, :cond_0

    .line 380
    iget-object v0, p1, Lcom/reandroid/arsc/coder/EncodeResult;->valueType:Lcom/reandroid/arsc/value/ValueType;

    iget p1, p1, Lcom/reandroid/arsc/coder/EncodeResult;->value:I

    invoke-virtual {p0, v0, p1}, Lcom/reandroid/arsc/value/ValueItem;->setTypeAndData(Lcom/reandroid/arsc/value/ValueType;I)V

    return-void

    .line 377
    :cond_0
    new-instance p0, Ljava/lang/IllegalArgumentException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Can not set error value: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 378
    invoke-virtual {p1}, Lcom/reandroid/arsc/coder/EncodeResult;->getError()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public setValueAsBoolean(Z)V
    .locals 1

    .line 368
    sget-object v0, Lcom/reandroid/arsc/value/ValueType;->BOOLEAN:Lcom/reandroid/arsc/value/ValueType;

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/value/ValueItem;->setValueType(Lcom/reandroid/arsc/value/ValueType;)V

    if-eqz p1, :cond_0

    const/4 p1, -0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    .line 369
    :goto_0
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/value/ValueItem;->setData(I)V

    return-void
.end method

.method public setValueAsString(Lcom/reandroid/xml/StyleDocument;)V
    .locals 2

    if-nez p1, :cond_0

    .line 296
    const-string p1, ""

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/value/ValueItem;->setValueAsString(Ljava/lang/String;)V

    return-void

    .line 299
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ValueItem;->getStringPool()Lcom/reandroid/arsc/pool/StringPool;

    move-result-object v0

    .line 300
    invoke-virtual {p1}, Lcom/reandroid/xml/StyleDocument;->hasElements()Z

    move-result v1

    if-nez v1, :cond_1

    const/4 v0, 0x0

    .line 301
    invoke-virtual {p1, v0}, Lcom/reandroid/xml/StyleDocument;->getXml(Z)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/reandroid/arsc/coder/XmlSanitizer;->unEscapeUnQuote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/value/ValueItem;->setValueAsString(Ljava/lang/String;)V

    return-void

    .line 304
    :cond_1
    invoke-virtual {v0, p1}, Lcom/reandroid/arsc/pool/StringPool;->getOrCreate(Lcom/reandroid/xml/StyleDocument;)Lcom/reandroid/arsc/item/StringItem;

    move-result-object p1

    .line 305
    invoke-virtual {p1}, Lcom/reandroid/arsc/item/StringItem;->getIndex()I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/value/ValueItem;->setData(I)V

    .line 306
    sget-object p1, Lcom/reandroid/arsc/value/ValueType;->STRING:Lcom/reandroid/arsc/value/ValueType;

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/value/ValueItem;->setValueType(Lcom/reandroid/arsc/value/ValueType;)V

    return-void
.end method

.method public setValueAsString(Ljava/lang/String;)V
    .locals 2

    .line 310
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ValueItem;->getValueType()Lcom/reandroid/arsc/value/ValueType;

    move-result-object v0

    sget-object v1, Lcom/reandroid/arsc/value/ValueType;->STRING:Lcom/reandroid/arsc/value/ValueType;

    if-ne v0, v1, :cond_0

    .line 311
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ValueItem;->getValueAsString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    if-nez p1, :cond_1

    .line 315
    const-string p1, ""

    .line 317
    :cond_1
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ValueItem;->getStringPool()Lcom/reandroid/arsc/pool/StringPool;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/reandroid/arsc/pool/StringPool;->getOrCreate(Ljava/lang/String;)Lcom/reandroid/arsc/item/StringItem;

    move-result-object p1

    .line 318
    invoke-virtual {p1}, Lcom/reandroid/arsc/item/StringItem;->getIndex()I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/value/ValueItem;->setData(I)V

    .line 319
    sget-object p1, Lcom/reandroid/arsc/value/ValueType;->STRING:Lcom/reandroid/arsc/value/ValueType;

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/value/ValueItem;->setValueType(Lcom/reandroid/arsc/value/ValueType;)V

    return-void
.end method

.method public setValueType(Lcom/reandroid/arsc/value/ValueType;)V
    .locals 0

    if-eqz p1, :cond_0

    .line 146
    invoke-virtual {p1}, Lcom/reandroid/arsc/value/ValueType;->getByte()B

    move-result p1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    .line 148
    :goto_0
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/value/ValueItem;->setType(B)V

    return-void
.end method

.method public bridge synthetic toJson()Lcom/reandroid/json/JSONItem;
    .locals 0

    .line 46
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ValueItem;->toJson()Lcom/reandroid/json/JSONObject;

    move-result-object p0

    return-object p0
.end method

.method public toJson()Lcom/reandroid/json/JSONObject;
    .locals 4

    .line 482
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ValueItem;->isNull()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 485
    :cond_0
    new-instance v0, Lcom/reandroid/json/JSONObject;

    invoke-direct {v0}, Lcom/reandroid/json/JSONObject;-><init>()V

    .line 486
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ValueItem;->getValueType()Lcom/reandroid/arsc/value/ValueType;

    move-result-object v1

    .line 487
    const-string v2, "value_type"

    invoke-virtual {v1}, Lcom/reandroid/arsc/value/ValueType;->name()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v2, v3}, Lcom/reandroid/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lcom/reandroid/json/JSONObject;

    .line 488
    sget-object v2, Lcom/reandroid/arsc/value/ValueType;->STRING:Lcom/reandroid/arsc/value/ValueType;

    const-string v3, "data"

    if-ne v1, v2, :cond_2

    .line 489
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ValueItem;->getDataAsPoolString()Lcom/reandroid/arsc/item/StringItem;

    move-result-object v1

    .line 490
    invoke-virtual {v1}, Lcom/reandroid/arsc/item/StringItem;->hasStyle()Z

    move-result v2

    if-eqz v2, :cond_1

    .line 491
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ValueItem;->getDataAsPoolString()Lcom/reandroid/arsc/item/StringItem;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/arsc/item/StringItem;->toJson()Lcom/reandroid/json/JSONObject;

    move-result-object p0

    invoke-virtual {v0, v3, p0}, Lcom/reandroid/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lcom/reandroid/json/JSONObject;

    return-object v0

    .line 493
    :cond_1
    invoke-virtual {v1}, Lcom/reandroid/arsc/item/StringItem;->get()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, v3, p0}, Lcom/reandroid/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lcom/reandroid/json/JSONObject;

    return-object v0

    .line 495
    :cond_2
    sget-object v2, Lcom/reandroid/arsc/value/ValueType;->BOOLEAN:Lcom/reandroid/arsc/value/ValueType;

    if-ne v1, v2, :cond_3

    .line 496
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ValueItem;->getValueAsBoolean()Z

    move-result p0

    invoke-virtual {v0, v3, p0}, Lcom/reandroid/json/JSONObject;->put(Ljava/lang/String;Z)Lcom/reandroid/json/JSONObject;

    return-object v0

    .line 498
    :cond_3
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ValueItem;->getData()I

    move-result p0

    invoke-virtual {v0, v3, p0}, Lcom/reandroid/json/JSONObject;->put(Ljava/lang/String;I)Lcom/reandroid/json/JSONObject;

    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .locals 4

    .line 527
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ValueItem;->getPackageBlock()Lcom/reandroid/arsc/chunk/PackageBlock;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 528
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ValueItem;->getValueType()Lcom/reandroid/arsc/value/ValueType;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ":"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ValueItem;->getData()I

    move-result v1

    invoke-static {v1}, Lcom/reandroid/utils/HexUtil;->toHex8(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ValueItem;->decodeValue()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 530
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 531
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ValueItem;->getSize()I

    move-result v1

    const/16 v2, 0x8

    if-eq v1, v2, :cond_1

    .line 533
    const-string v1, "size="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ValueItem;->getSize()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 534
    const-string v1, ", "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 536
    :cond_1
    const-string v1, "type="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 537
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ValueItem;->getValueType()Lcom/reandroid/arsc/value/ValueType;

    move-result-object v1

    if-eqz v1, :cond_2

    .line 539
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 541
    :cond_2
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ValueItem;->getType()B

    move-result v2

    invoke-static {v2}, Lcom/reandroid/utils/HexUtil;->toHex2(B)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 543
    :goto_0
    const-string v2, ", data="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 544
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ValueItem;->getData()I

    move-result v2

    .line 545
    sget-object v3, Lcom/reandroid/arsc/value/ValueType;->STRING:Lcom/reandroid/arsc/value/ValueType;

    if-ne v1, v3, :cond_4

    .line 546
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ValueItem;->getDataAsPoolString()Lcom/reandroid/arsc/item/StringItem;

    move-result-object p0

    if-eqz p0, :cond_3

    .line 548
    invoke-virtual {p0}, Lcom/reandroid/arsc/item/StringItem;->getHtml()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_1

    .line 550
    :cond_3
    invoke-static {v2}, Lcom/reandroid/utils/HexUtil;->toHex8(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_1

    .line 553
    :cond_4
    invoke-static {v2}, Lcom/reandroid/utils/HexUtil;->toHex8(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 555
    :goto_1
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method updateSize()V
    .locals 0

    .line 124
    invoke-direct {p0}, Lcom/reandroid/arsc/value/ValueItem;->writeSize()V

    return-void
.end method

.method writeData(I)V
    .locals 1

    .line 168
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ValueItem;->getBytesInternal()[B

    move-result-object v0

    iget p0, p0, Lcom/reandroid/arsc/value/ValueItem;->sizeOffset:I

    add-int/lit8 p0, p0, 0x4

    invoke-static {v0, p0, p1}, Lcom/reandroid/arsc/value/ValueItem;->putInteger([BII)V

    return-void
.end method
