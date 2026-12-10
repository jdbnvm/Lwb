.class public Lcom/reandroid/dex/data/StringData;
.super Lcom/reandroid/dex/data/DataItem;
.source "StringData.java"

# interfaces
.implements Lcom/reandroid/dex/smali/SmaliFormat;
.implements Lcom/reandroid/arsc/base/BlockRefresh;
.implements Lcom/reandroid/arsc/base/OffsetSupplier;
.implements Lcom/reandroid/dex/base/OffsetReceiver;
.implements Ljava/lang/Comparable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/reandroid/dex/data/StringData$StringDataContainer;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/reandroid/dex/data/DataItem;",
        "Lcom/reandroid/dex/smali/SmaliFormat;",
        "Lcom/reandroid/arsc/base/BlockRefresh;",
        "Lcom/reandroid/arsc/base/OffsetSupplier;",
        "Lcom/reandroid/dex/base/OffsetReceiver;",
        "Ljava/lang/Comparable<",
        "Lcom/reandroid/dex/data/StringData;",
        ">;"
    }
.end annotation


# instance fields
.field private final mDataContainer:Lcom/reandroid/dex/data/StringData$StringDataContainer;

.field private mKey:Lcom/reandroid/dex/key/StringKey;


# direct methods
.method public constructor <init>()V
    .locals 2

    const/4 v0, 0x1

    .line 47
    invoke-direct {p0, v0}, Lcom/reandroid/dex/data/DataItem;-><init>(I)V

    .line 48
    new-instance v0, Lcom/reandroid/dex/data/StringData$StringDataContainer;

    invoke-direct {v0, p0}, Lcom/reandroid/dex/data/StringData$StringDataContainer;-><init>(Lcom/reandroid/dex/data/StringData;)V

    iput-object v0, p0, Lcom/reandroid/dex/data/StringData;->mDataContainer:Lcom/reandroid/dex/data/StringData$StringDataContainer;

    const/4 v1, 0x0

    .line 49
    invoke-virtual {p0, v1, v0}, Lcom/reandroid/dex/data/StringData;->addChildBlock(ILcom/reandroid/arsc/base/Block;)V

    return-void
.end method

.method private decodeString()Ljava/lang/String;
    .locals 0

    .line 222
    :try_start_0
    iget-object p0, p0, Lcom/reandroid/dex/data/StringData;->mDataContainer:Lcom/reandroid/dex/data/StringData$StringDataContainer;

    invoke-virtual {p0}, Lcom/reandroid/dex/data/StringData$StringDataContainer;->getBytesInternal()[B

    move-result-object p0

    invoke-static {p0}, Lcom/reandroid/dex/io/StreamUtil;->createByteReader([B)Lcom/reandroid/dex/io/ByteReader;

    move-result-object p0

    invoke-static {p0}, Lcom/reandroid/dex/data/StringData;->decodeString(Lcom/reandroid/dex/io/ByteReader;)Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    const/4 p0, 0x0

    return-object p0
.end method

.method private static decodeString(Lcom/reandroid/dex/io/ByteReader;)Ljava/lang/String;
    .locals 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 250
    invoke-static {p0}, Lcom/reandroid/dex/base/DexBlockItem;->readUleb128(Lcom/reandroid/dex/io/ByteReader;)I

    move-result v0

    .line 251
    new-array v1, v0, [C

    const/4 v2, 0x0

    move v3, v2

    move v4, v3

    :goto_0
    if-lez v0, :cond_6

    .line 256
    invoke-interface {p0}, Lcom/reandroid/dex/io/ByteReader;->read()I

    move-result v5

    shr-int/lit8 v6, v5, 0x4

    const/16 v7, 0x80

    packed-switch v6, :pswitch_data_0

    .line 313
    :pswitch_0
    invoke-static {v5, v4}, Lcom/reandroid/dex/data/StringData;->throwBadUtf8(II)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 290
    :pswitch_1
    invoke-interface {p0}, Lcom/reandroid/dex/io/ByteReader;->read()I

    move-result v6

    and-int/lit16 v8, v6, 0xc0

    if-eq v8, v7, :cond_0

    add-int/lit8 v4, v4, 0x1

    .line 292
    invoke-static {v6, v4}, Lcom/reandroid/dex/data/StringData;->throwBadUtf8(II)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 294
    :cond_0
    invoke-interface {p0}, Lcom/reandroid/dex/io/ByteReader;->read()I

    move-result v8

    and-int/lit16 v9, v8, 0xc0

    if-eq v9, v7, :cond_1

    add-int/lit8 v4, v4, 0x2

    .line 296
    invoke-static {v8, v4}, Lcom/reandroid/dex/data/StringData;->throwBadUtf8(II)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_1
    and-int/lit8 v5, v5, 0xf

    shl-int/lit8 v5, v5, 0xc

    and-int/lit8 v6, v6, 0x3f

    shl-int/lit8 v6, v6, 0x6

    or-int/2addr v5, v6

    and-int/lit8 v6, v8, 0x3f

    or-int/2addr v5, v6

    const/16 v6, 0x800

    if-ge v5, v6, :cond_2

    add-int/lit8 v4, v4, 0x2

    .line 305
    invoke-static {v8, v4}, Lcom/reandroid/dex/data/StringData;->throwBadUtf8(II)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_2
    int-to-char v5, v5

    add-int/lit8 v4, v4, 0x3

    goto :goto_1

    .line 272
    :pswitch_2
    invoke-interface {p0}, Lcom/reandroid/dex/io/ByteReader;->read()I

    move-result v6

    and-int/lit16 v8, v6, 0xff

    and-int/lit16 v9, v6, 0xc0

    if-eq v9, v7, :cond_3

    add-int/lit8 v4, v4, 0x1

    .line 274
    invoke-static {v8, v4}, Lcom/reandroid/dex/data/StringData;->throwBadUtf8(II)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_3
    and-int/lit8 v5, v5, 0x1f

    shl-int/lit8 v5, v5, 0x6

    and-int/lit8 v6, v6, 0x3f

    or-int/2addr v5, v6

    if-eqz v5, :cond_4

    if-ge v5, v7, :cond_4

    add-int/lit8 v4, v4, 0x1

    .line 282
    invoke-static {v8, v4}, Lcom/reandroid/dex/data/StringData;->throwBadUtf8(II)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_4
    int-to-char v5, v5

    add-int/lit8 v4, v4, 0x2

    goto :goto_1

    :pswitch_3
    if-nez v5, :cond_5

    .line 264
    invoke-static {v5, v4}, Lcom/reandroid/dex/data/StringData;->throwBadUtf8(II)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_5
    int-to-char v5, v5

    add-int/lit8 v4, v4, 0x1

    .line 316
    :goto_1
    aput-char v5, v1, v3

    add-int/lit8 v3, v3, 0x1

    add-int/lit8 v0, v0, -0x1

    goto/16 :goto_0

    .line 319
    :cond_6
    new-instance p0, Ljava/lang/String;

    invoke-direct {p0, v1, v2, v3}, Ljava/lang/String;-><init>([CII)V

    return-object p0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_3
        :pswitch_3
        :pswitch_3
        :pswitch_3
        :pswitch_3
        :pswitch_3
        :pswitch_3
        :pswitch_3
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_2
        :pswitch_2
        :pswitch_1
    .end packed-switch
.end method

.method private encodeString(Ljava/lang/String;)V
    .locals 10

    .line 229
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    .line 230
    iget-object v1, p0, Lcom/reandroid/dex/data/StringData;->mDataContainer:Lcom/reandroid/dex/data/StringData$StringDataContainer;

    mul-int/lit8 v2, v0, 0x3

    add-int/lit8 v2, v2, 0x4

    invoke-virtual {v1, v2}, Lcom/reandroid/dex/data/StringData$StringDataContainer;->setLength(I)V

    .line 231
    iget-object v1, p0, Lcom/reandroid/dex/data/StringData;->mDataContainer:Lcom/reandroid/dex/data/StringData$StringDataContainer;

    invoke-virtual {v1}, Lcom/reandroid/dex/data/StringData$StringDataContainer;->getBytesInternal()[B

    move-result-object v1

    const/4 v2, 0x0

    .line 232
    invoke-static {v1, v2, v0}, Lcom/reandroid/dex/base/DexBlockItem;->writeUleb128([BII)I

    move-result v3

    move v4, v2

    :goto_0
    if-ge v4, v0, :cond_2

    .line 234
    invoke-virtual {p1, v4}, Ljava/lang/String;->charAt(I)C

    move-result v5

    const/16 v6, 0x80

    if-eqz v5, :cond_0

    if-ge v5, v6, :cond_0

    add-int/lit8 v6, v3, 0x1

    int-to-byte v5, v5

    .line 236
    aput-byte v5, v1, v3

    move v3, v6

    goto :goto_1

    :cond_0
    const/16 v7, 0x800

    if-ge v5, v7, :cond_1

    add-int/lit8 v7, v3, 0x1

    shr-int/lit8 v8, v5, 0x6

    and-int/lit8 v8, v8, 0x1f

    or-int/lit16 v8, v8, 0xc0

    int-to-byte v8, v8

    .line 238
    aput-byte v8, v1, v3

    add-int/lit8 v3, v3, 0x2

    and-int/lit8 v5, v5, 0x3f

    or-int/2addr v5, v6

    int-to-byte v5, v5

    .line 239
    aput-byte v5, v1, v7

    goto :goto_1

    :cond_1
    add-int/lit8 v7, v3, 0x1

    shr-int/lit8 v8, v5, 0xc

    and-int/lit8 v8, v8, 0xf

    or-int/lit16 v8, v8, 0xe0

    int-to-byte v8, v8

    .line 241
    aput-byte v8, v1, v3

    add-int/lit8 v8, v3, 0x2

    shr-int/lit8 v9, v5, 0x6

    and-int/lit8 v9, v9, 0x3f

    or-int/2addr v9, v6

    int-to-byte v9, v9

    .line 242
    aput-byte v9, v1, v7

    add-int/lit8 v3, v3, 0x3

    and-int/lit8 v5, v5, 0x3f

    or-int/2addr v5, v6

    int-to-byte v5, v5

    .line 243
    aput-byte v5, v1, v8

    :goto_1
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_2
    add-int/lit8 p1, v3, 0x1

    .line 246
    aput-byte v2, v1, v3

    .line 247
    iget-object p0, p0, Lcom/reandroid/dex/data/StringData;->mDataContainer:Lcom/reandroid/dex/data/StringData$StringDataContainer;

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/data/StringData$StringDataContainer;->setLength(I)V

    return-void
.end method

.method private static throwBadUtf8(II)Ljava/lang/String;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 322
    new-instance v0, Ljava/io/IOException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "bad utf-8 byte "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v2, ""

    int-to-byte p0, p0

    invoke-static {v2, p0}, Lcom/reandroid/utils/HexUtil;->toHex2(Ljava/lang/String;B)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v1, " at offset "

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private writeKey(Lcom/reandroid/dex/key/StringKey;)Lcom/reandroid/dex/key/StringKey;
    .locals 2

    .line 113
    invoke-virtual {p0}, Lcom/reandroid/dex/data/StringData;->getKey()Lcom/reandroid/dex/key/StringKey;

    move-result-object v0

    .line 114
    invoke-virtual {p1, v0}, Lcom/reandroid/dex/key/StringKey;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    return-object v0

    .line 117
    :cond_0
    invoke-virtual {p1}, Lcom/reandroid/dex/key/StringKey;->getString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/reandroid/dex/data/StringData;->encodeString(Ljava/lang/String;)V

    .line 118
    iput-object p1, p0, Lcom/reandroid/dex/data/StringData;->mKey:Lcom/reandroid/dex/key/StringKey;

    return-object p1
.end method


# virtual methods
.method public append(Lcom/reandroid/dex/smali/SmaliWriter;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 192
    invoke-virtual {p0}, Lcom/reandroid/dex/data/StringData;->isRemoved()Z

    move-result v0

    if-nez v0, :cond_1

    .line 195
    invoke-virtual {p0}, Lcom/reandroid/dex/data/StringData;->getKey()Lcom/reandroid/dex/key/StringKey;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 199
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliWriter;->isCommentUnicodeStrings()Z

    move-result p0

    invoke-virtual {v0, p1, p0}, Lcom/reandroid/dex/key/StringKey;->append(Lcom/reandroid/dex/smali/SmaliWriter;Z)V

    return-void

    .line 197
    :cond_0
    new-instance p1, Ljava/io/IOException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Null string key: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/reandroid/dex/data/StringData;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 193
    :cond_1
    new-instance p0, Ljava/io/IOException;

    const-string p1, "REMOVED string data"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public compareTo(Lcom/reandroid/dex/data/StringData;)I
    .locals 0

    if-nez p1, :cond_0

    const/4 p0, -0x1

    return p0

    :cond_0
    if-ne p1, p0, :cond_1

    const/4 p0, 0x0

    return p0

    .line 209
    :cond_1
    invoke-virtual {p0}, Lcom/reandroid/dex/data/StringData;->getString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1}, Lcom/reandroid/dex/data/StringData;->getString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/String;->compareTo(Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method public bridge synthetic compareTo(Ljava/lang/Object;)I
    .locals 0

    .line 39
    check-cast p1, Lcom/reandroid/dex/data/StringData;

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/data/StringData;->compareTo(Lcom/reandroid/dex/data/StringData;)I

    move-result p0

    return p0
.end method

.method public countBytes()I
    .locals 0

    .line 128
    iget-object p0, p0, Lcom/reandroid/dex/data/StringData;->mDataContainer:Lcom/reandroid/dex/data/StringData$StringDataContainer;

    invoke-virtual {p0}, Lcom/reandroid/dex/data/StringData$StringDataContainer;->countBytes()I

    move-result p0

    return p0
.end method

.method public getBytes()[B
    .locals 0

    .line 132
    iget-object p0, p0, Lcom/reandroid/dex/data/StringData;->mDataContainer:Lcom/reandroid/dex/data/StringData$StringDataContainer;

    invoke-virtual {p0}, Lcom/reandroid/dex/data/StringData$StringDataContainer;->getBytes()[B

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic getKey()Lcom/reandroid/dex/key/Key;
    .locals 0

    .line 39
    invoke-virtual {p0}, Lcom/reandroid/dex/data/StringData;->getKey()Lcom/reandroid/dex/key/StringKey;

    move-result-object p0

    return-object p0
.end method

.method public getKey()Lcom/reandroid/dex/key/StringKey;
    .locals 0

    .line 65
    iget-object p0, p0, Lcom/reandroid/dex/data/StringData;->mKey:Lcom/reandroid/dex/key/StringKey;

    return-object p0
.end method

.method public bridge synthetic getOffsetReference()Lcom/reandroid/arsc/item/IntegerReference;
    .locals 0

    .line 39
    invoke-virtual {p0}, Lcom/reandroid/dex/data/StringData;->getOffsetReference()Lcom/reandroid/dex/id/StringId;

    move-result-object p0

    return-object p0
.end method

.method public getOffsetReference()Lcom/reandroid/dex/id/StringId;
    .locals 0

    .line 88
    invoke-super {p0}, Lcom/reandroid/dex/data/DataItem;->getOffsetReference()Lcom/reandroid/arsc/item/IntegerReference;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/id/StringId;

    return-object p0
.end method

.method public getSectionType()Lcom/reandroid/dex/sections/SectionType;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/reandroid/dex/sections/SectionType<",
            "Lcom/reandroid/dex/data/StringData;",
            ">;"
        }
    .end annotation

    .line 100
    sget-object p0, Lcom/reandroid/dex/sections/SectionType;->STRING_DATA:Lcom/reandroid/dex/sections/SectionType;

    return-object p0
.end method

.method public getString()Ljava/lang/String;
    .locals 0

    .line 103
    invoke-virtual {p0}, Lcom/reandroid/dex/data/StringData;->getKey()Lcom/reandroid/dex/key/StringKey;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 105
    invoke-virtual {p0}, Lcom/reandroid/dex/key/StringKey;->getString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public getUsageType()I
    .locals 0

    .line 178
    invoke-virtual {p0}, Lcom/reandroid/dex/data/StringData;->getOffsetReference()Lcom/reandroid/dex/id/StringId;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 180
    invoke-virtual {p0}, Lcom/reandroid/dex/id/StringId;->getUsageType()I

    move-result p0

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public isBlank()Z
    .locals 0

    .line 187
    invoke-virtual {p0}, Lcom/reandroid/dex/data/StringData;->getOffsetReference()Lcom/reandroid/dex/id/StringId;

    move-result-object p0

    if-nez p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public onCountUpTo(Lcom/reandroid/arsc/base/BlockCounter;)V
    .locals 1

    .line 137
    iget-boolean v0, p1, Lcom/reandroid/arsc/base/BlockCounter;->FOUND:Z

    if-eqz v0, :cond_0

    return-void

    .line 140
    :cond_0
    invoke-virtual {p1, p0}, Lcom/reandroid/arsc/base/BlockCounter;->setCurrent(Lcom/reandroid/arsc/base/Block;)V

    .line 141
    iget-object v0, p1, Lcom/reandroid/arsc/base/BlockCounter;->END:Lcom/reandroid/arsc/base/Block;

    if-ne v0, p0, :cond_1

    const/4 p0, 0x1

    .line 142
    iput-boolean p0, p1, Lcom/reandroid/arsc/base/BlockCounter;->FOUND:Z

    return-void

    .line 145
    :cond_1
    invoke-virtual {p0}, Lcom/reandroid/dex/data/StringData;->countBytes()I

    move-result p0

    invoke-virtual {p1, p0}, Lcom/reandroid/arsc/base/BlockCounter;->addCount(I)V

    return-void
.end method

.method public onReadBytes(Lcom/reandroid/arsc/io/BlockReader;)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 150
    invoke-virtual {p1}, Lcom/reandroid/arsc/io/BlockReader;->getPosition()I

    move-result v0

    .line 151
    invoke-virtual {p0}, Lcom/reandroid/dex/data/StringData;->getOffset()I

    move-result v1

    .line 152
    invoke-virtual {p1, v1}, Lcom/reandroid/arsc/io/BlockReader;->seek(I)V

    .line 153
    invoke-static {p1}, Lcom/reandroid/dex/io/StreamUtil;->createByteReader(Ljava/io/InputStream;)Lcom/reandroid/dex/io/ByteReader;

    move-result-object v2

    invoke-static {v2}, Lcom/reandroid/dex/data/StringData;->decodeString(Lcom/reandroid/dex/io/ByteReader;)Ljava/lang/String;

    move-result-object v2

    .line 154
    invoke-virtual {p1}, Lcom/reandroid/arsc/io/BlockReader;->getPosition()I

    move-result v3

    sub-int/2addr v3, v1

    .line 155
    invoke-virtual {p1, v1}, Lcom/reandroid/arsc/io/BlockReader;->seek(I)V

    .line 156
    iget-object v1, p0, Lcom/reandroid/dex/data/StringData;->mDataContainer:Lcom/reandroid/dex/data/StringData$StringDataContainer;

    add-int/lit8 v3, v3, 0x1

    .line 157
    invoke-virtual {v1, v3}, Lcom/reandroid/dex/data/StringData$StringDataContainer;->setLength(I)V

    .line 158
    invoke-virtual {v1}, Lcom/reandroid/dex/data/StringData$StringDataContainer;->getBytesInternal()[B

    move-result-object v1

    invoke-virtual {p1, v1}, Lcom/reandroid/arsc/io/BlockReader;->readFully([B)I

    .line 159
    invoke-virtual {p1, v0}, Lcom/reandroid/arsc/io/BlockReader;->seek(I)V

    .line 160
    invoke-static {v2}, Lcom/reandroid/dex/key/StringKey;->create(Ljava/lang/String;)Lcom/reandroid/dex/key/StringKey;

    move-result-object p1

    iput-object p1, p0, Lcom/reandroid/dex/data/StringData;->mKey:Lcom/reandroid/dex/key/StringKey;

    return-void
.end method

.method public onRemovedInternal()V
    .locals 1

    .line 170
    invoke-super {p0}, Lcom/reandroid/dex/data/DataItem;->onRemovedInternal()V

    const/4 v0, 0x0

    .line 171
    invoke-virtual {p0, v0}, Lcom/reandroid/dex/data/StringData;->setOffsetReference(Lcom/reandroid/arsc/item/IntegerReference;)V

    .line 172
    iput-object v0, p0, Lcom/reandroid/dex/data/StringData;->mKey:Lcom/reandroid/dex/key/StringKey;

    .line 173
    iget-object p0, p0, Lcom/reandroid/dex/data/StringData;->mDataContainer:Lcom/reandroid/dex/data/StringData$StringDataContainer;

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/data/StringData$StringDataContainer;->setLength(I)V

    return-void
.end method

.method onStringBytesChanged()V
    .locals 1

    .line 123
    invoke-direct {p0}, Lcom/reandroid/dex/data/StringData;->decodeString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/reandroid/dex/key/StringKey;->create(Ljava/lang/String;)Lcom/reandroid/dex/key/StringKey;

    move-result-object v0

    iput-object v0, p0, Lcom/reandroid/dex/data/StringData;->mKey:Lcom/reandroid/dex/key/StringKey;

    return-void
.end method

.method public onWriteBytes(Ljava/io/OutputStream;)I
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 165
    iget-object p0, p0, Lcom/reandroid/dex/data/StringData;->mDataContainer:Lcom/reandroid/dex/data/StringData$StringDataContainer;

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/data/StringData$StringDataContainer;->onWriteBytes(Ljava/io/OutputStream;)I

    move-result p0

    return p0
.end method

.method public removeSelf()V
    .locals 1

    .line 53
    new-instance p0, Lcom/reandroid/dex/base/DexException;

    const-string v0, "Remove STRING_ID first before STRING_DATA"

    invoke-direct {p0, v0}, Lcom/reandroid/dex/base/DexException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public removeSelf(Lcom/reandroid/dex/id/StringId;)V
    .locals 1

    .line 56
    invoke-virtual {p0}, Lcom/reandroid/dex/data/StringData;->getOffsetReference()Lcom/reandroid/dex/id/StringId;

    move-result-object v0

    if-ne p1, v0, :cond_0

    .line 57
    invoke-super {p0}, Lcom/reandroid/dex/data/DataItem;->removeSelf()V

    return-void

    .line 58
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/dex/data/StringData;->isRemoved()Z

    move-result p0

    if-eqz p0, :cond_1

    return-void

    .line 59
    :cond_1
    new-instance p0, Lcom/reandroid/dex/base/DexException;

    const-string p1, "Invalid remove request"

    invoke-direct {p0, p1}, Lcom/reandroid/dex/base/DexException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public setOffsetReference(Lcom/reandroid/arsc/item/IntegerReference;)V
    .locals 2

    .line 76
    move-object v0, p1

    check-cast v0, Lcom/reandroid/dex/id/StringId;

    .line 77
    invoke-virtual {p0}, Lcom/reandroid/dex/data/StringData;->getOffsetReference()Lcom/reandroid/dex/id/StringId;

    move-result-object v1

    if-ne v0, v1, :cond_0

    return-void

    :cond_0
    if-eqz v0, :cond_1

    if-eqz v1, :cond_1

    .line 82
    new-instance p1, Ljava/lang/IllegalArgumentException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "String data already linked: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/reandroid/dex/data/StringData;->getString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 84
    :cond_1
    invoke-super {p0, p1}, Lcom/reandroid/dex/data/DataItem;->setOffsetReference(Lcom/reandroid/arsc/item/IntegerReference;)V

    return-void
.end method

.method public setPosition(I)V
    .locals 0

    .line 92
    invoke-virtual {p0}, Lcom/reandroid/dex/data/StringData;->getOffsetReference()Lcom/reandroid/dex/id/StringId;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 94
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/id/StringId;->set(I)V

    :cond_0
    return-void
.end method

.method public setString(Ljava/lang/String;)V
    .locals 0

    .line 110
    invoke-static {p1}, Lcom/reandroid/dex/key/StringKey;->create(Ljava/lang/String;)Lcom/reandroid/dex/key/StringKey;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/data/StringData;->updateString(Lcom/reandroid/dex/key/StringKey;)Lcom/reandroid/dex/key/StringKey;

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 0

    .line 213
    invoke-virtual {p0}, Lcom/reandroid/dex/data/StringData;->getString()Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_0

    return-object p0

    .line 217
    :cond_0
    const-string p0, "NULL"

    return-object p0
.end method

.method public updateString(Lcom/reandroid/dex/key/StringKey;)Lcom/reandroid/dex/key/StringKey;
    .locals 0

    if-nez p1, :cond_0

    .line 69
    sget-object p1, Lcom/reandroid/dex/key/StringKey;->EMPTY:Lcom/reandroid/dex/key/StringKey;

    .line 71
    :cond_0
    invoke-direct {p0, p1}, Lcom/reandroid/dex/data/StringData;->writeKey(Lcom/reandroid/dex/key/StringKey;)Lcom/reandroid/dex/key/StringKey;

    move-result-object p0

    return-object p0
.end method
