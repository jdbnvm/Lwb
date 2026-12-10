.class public Lcom/reandroid/dex/header/DexHeader;
.super Lcom/reandroid/dex/sections/SpecialItem;
.source "DexHeader.java"

# interfaces
.implements Lcom/reandroid/arsc/base/OffsetSupplier;
.implements Lcom/reandroid/arsc/base/DirectStreamReader;


# instance fields
.field public final checksum:Lcom/reandroid/dex/header/DexChecksum;

.field public final class_id:Lcom/reandroid/dex/header/CountAndOffset;

.field public final containerInfo:Lcom/reandroid/dex/header/DexContainerInfo;

.field public final data:Lcom/reandroid/dex/header/CountAndOffset;

.field public final endian:Lcom/reandroid/dex/header/Endian;

.field public final field_id:Lcom/reandroid/dex/header/CountAndOffset;

.field public final fileSize:Lcom/reandroid/arsc/item/IntegerReference;

.field public final headerSize:Lcom/reandroid/arsc/item/IntegerReference;

.field public final magic:Lcom/reandroid/dex/header/Magic;

.field public final map:Lcom/reandroid/arsc/item/IntegerReference;

.field public final method_id:Lcom/reandroid/dex/header/CountAndOffset;

.field public final proto_id:Lcom/reandroid/dex/header/CountAndOffset;

.field public final signature:Lcom/reandroid/dex/header/Signature;

.field public final string_id:Lcom/reandroid/dex/header/CountAndOffset;

.field public final type_id:Lcom/reandroid/dex/header/CountAndOffset;

.field public final unknown:Lcom/reandroid/dex/header/UnknownHeaderBytes;

.field public final version:Lcom/reandroid/dex/header/DexVersion;


# direct methods
.method public constructor <init>()V
    .locals 19

    move-object/from16 v0, p0

    const/16 v1, 0x11

    .line 60
    invoke-direct {v0, v1}, Lcom/reandroid/dex/sections/SpecialItem;-><init>(I)V

    .line 62
    new-instance v1, Lcom/reandroid/dex/header/Magic;

    invoke-direct {v1}, Lcom/reandroid/dex/header/Magic;-><init>()V

    iput-object v1, v0, Lcom/reandroid/dex/header/DexHeader;->magic:Lcom/reandroid/dex/header/Magic;

    .line 63
    new-instance v2, Lcom/reandroid/dex/header/DexVersion;

    invoke-direct {v2}, Lcom/reandroid/dex/header/DexVersion;-><init>()V

    iput-object v2, v0, Lcom/reandroid/dex/header/DexHeader;->version:Lcom/reandroid/dex/header/DexVersion;

    .line 64
    new-instance v3, Lcom/reandroid/dex/header/DexChecksum;

    invoke-direct {v3}, Lcom/reandroid/dex/header/DexChecksum;-><init>()V

    iput-object v3, v0, Lcom/reandroid/dex/header/DexHeader;->checksum:Lcom/reandroid/dex/header/DexChecksum;

    .line 65
    new-instance v4, Lcom/reandroid/dex/header/Signature;

    invoke-direct {v4}, Lcom/reandroid/dex/header/Signature;-><init>()V

    iput-object v4, v0, Lcom/reandroid/dex/header/DexHeader;->signature:Lcom/reandroid/dex/header/Signature;

    .line 67
    new-instance v5, Lcom/reandroid/arsc/item/IntegerItem;

    invoke-direct {v5}, Lcom/reandroid/arsc/item/IntegerItem;-><init>()V

    iput-object v5, v0, Lcom/reandroid/dex/header/DexHeader;->fileSize:Lcom/reandroid/arsc/item/IntegerReference;

    .line 68
    new-instance v6, Lcom/reandroid/arsc/item/IntegerItem;

    invoke-direct {v6}, Lcom/reandroid/arsc/item/IntegerItem;-><init>()V

    iput-object v6, v0, Lcom/reandroid/dex/header/DexHeader;->headerSize:Lcom/reandroid/arsc/item/IntegerReference;

    .line 70
    new-instance v7, Lcom/reandroid/dex/header/Endian;

    invoke-direct {v7}, Lcom/reandroid/dex/header/Endian;-><init>()V

    iput-object v7, v0, Lcom/reandroid/dex/header/DexHeader;->endian:Lcom/reandroid/dex/header/Endian;

    .line 72
    new-instance v8, Lcom/reandroid/arsc/item/IntegerItem;

    invoke-direct {v8}, Lcom/reandroid/arsc/item/IntegerItem;-><init>()V

    iput-object v8, v0, Lcom/reandroid/dex/header/DexHeader;->map:Lcom/reandroid/arsc/item/IntegerReference;

    .line 74
    new-instance v9, Lcom/reandroid/dex/header/CountAndOffset;

    invoke-direct {v9}, Lcom/reandroid/dex/header/CountAndOffset;-><init>()V

    iput-object v9, v0, Lcom/reandroid/dex/header/DexHeader;->string_id:Lcom/reandroid/dex/header/CountAndOffset;

    .line 75
    new-instance v10, Lcom/reandroid/dex/header/CountAndOffset;

    invoke-direct {v10}, Lcom/reandroid/dex/header/CountAndOffset;-><init>()V

    iput-object v10, v0, Lcom/reandroid/dex/header/DexHeader;->type_id:Lcom/reandroid/dex/header/CountAndOffset;

    .line 76
    new-instance v11, Lcom/reandroid/dex/header/CountAndOffset;

    invoke-direct {v11}, Lcom/reandroid/dex/header/CountAndOffset;-><init>()V

    iput-object v11, v0, Lcom/reandroid/dex/header/DexHeader;->proto_id:Lcom/reandroid/dex/header/CountAndOffset;

    .line 77
    new-instance v12, Lcom/reandroid/dex/header/CountAndOffset;

    invoke-direct {v12}, Lcom/reandroid/dex/header/CountAndOffset;-><init>()V

    iput-object v12, v0, Lcom/reandroid/dex/header/DexHeader;->field_id:Lcom/reandroid/dex/header/CountAndOffset;

    .line 78
    new-instance v13, Lcom/reandroid/dex/header/CountAndOffset;

    invoke-direct {v13}, Lcom/reandroid/dex/header/CountAndOffset;-><init>()V

    iput-object v13, v0, Lcom/reandroid/dex/header/DexHeader;->method_id:Lcom/reandroid/dex/header/CountAndOffset;

    .line 79
    new-instance v14, Lcom/reandroid/dex/header/CountAndOffset;

    invoke-direct {v14}, Lcom/reandroid/dex/header/CountAndOffset;-><init>()V

    iput-object v14, v0, Lcom/reandroid/dex/header/DexHeader;->class_id:Lcom/reandroid/dex/header/CountAndOffset;

    .line 80
    new-instance v15, Lcom/reandroid/dex/header/CountAndOffset;

    invoke-direct {v15}, Lcom/reandroid/dex/header/CountAndOffset;-><init>()V

    iput-object v15, v0, Lcom/reandroid/dex/header/DexHeader;->data:Lcom/reandroid/dex/header/CountAndOffset;

    move-object/from16 v16, v5

    .line 81
    new-instance v5, Lcom/reandroid/dex/header/DexContainerInfo;

    invoke-direct {v5}, Lcom/reandroid/dex/header/DexContainerInfo;-><init>()V

    iput-object v5, v0, Lcom/reandroid/dex/header/DexHeader;->containerInfo:Lcom/reandroid/dex/header/DexContainerInfo;

    move-object/from16 v17, v6

    .line 83
    new-instance v6, Lcom/reandroid/dex/header/UnknownHeaderBytes;

    invoke-direct {v6}, Lcom/reandroid/dex/header/UnknownHeaderBytes;-><init>()V

    iput-object v6, v0, Lcom/reandroid/dex/header/DexHeader;->unknown:Lcom/reandroid/dex/header/UnknownHeaderBytes;

    move-object/from16 v18, v8

    const/4 v8, 0x0

    .line 85
    invoke-virtual {v0, v8, v1}, Lcom/reandroid/dex/header/DexHeader;->addChildBlock(ILcom/reandroid/arsc/base/Block;)V

    const/4 v1, 0x1

    .line 86
    invoke-virtual {v0, v1, v2}, Lcom/reandroid/dex/header/DexHeader;->addChildBlock(ILcom/reandroid/arsc/base/Block;)V

    const/4 v1, 0x2

    .line 87
    invoke-virtual {v0, v1, v3}, Lcom/reandroid/dex/header/DexHeader;->addChildBlock(ILcom/reandroid/arsc/base/Block;)V

    const/4 v1, 0x3

    .line 88
    invoke-virtual {v0, v1, v4}, Lcom/reandroid/dex/header/DexHeader;->addChildBlock(ILcom/reandroid/arsc/base/Block;)V

    const/4 v1, 0x4

    .line 89
    move-object/from16 v2, v16

    check-cast v2, Lcom/reandroid/arsc/base/Block;

    invoke-virtual {v0, v1, v2}, Lcom/reandroid/dex/header/DexHeader;->addChildBlock(ILcom/reandroid/arsc/base/Block;)V

    const/4 v1, 0x5

    .line 90
    move-object/from16 v2, v17

    check-cast v2, Lcom/reandroid/arsc/base/Block;

    invoke-virtual {v0, v1, v2}, Lcom/reandroid/dex/header/DexHeader;->addChildBlock(ILcom/reandroid/arsc/base/Block;)V

    const/4 v1, 0x6

    .line 91
    invoke-virtual {v0, v1, v7}, Lcom/reandroid/dex/header/DexHeader;->addChildBlock(ILcom/reandroid/arsc/base/Block;)V

    const/4 v1, 0x7

    .line 92
    move-object/from16 v8, v18

    check-cast v8, Lcom/reandroid/arsc/base/Block;

    invoke-virtual {v0, v1, v8}, Lcom/reandroid/dex/header/DexHeader;->addChildBlock(ILcom/reandroid/arsc/base/Block;)V

    const/16 v1, 0x8

    .line 94
    invoke-virtual {v0, v1, v9}, Lcom/reandroid/dex/header/DexHeader;->addChildBlock(ILcom/reandroid/arsc/base/Block;)V

    const/16 v1, 0x9

    .line 95
    invoke-virtual {v0, v1, v10}, Lcom/reandroid/dex/header/DexHeader;->addChildBlock(ILcom/reandroid/arsc/base/Block;)V

    const/16 v1, 0xa

    .line 96
    invoke-virtual {v0, v1, v11}, Lcom/reandroid/dex/header/DexHeader;->addChildBlock(ILcom/reandroid/arsc/base/Block;)V

    const/16 v1, 0xb

    .line 97
    invoke-virtual {v0, v1, v12}, Lcom/reandroid/dex/header/DexHeader;->addChildBlock(ILcom/reandroid/arsc/base/Block;)V

    const/16 v1, 0xc

    .line 98
    invoke-virtual {v0, v1, v13}, Lcom/reandroid/dex/header/DexHeader;->addChildBlock(ILcom/reandroid/arsc/base/Block;)V

    const/16 v1, 0xd

    .line 99
    invoke-virtual {v0, v1, v14}, Lcom/reandroid/dex/header/DexHeader;->addChildBlock(ILcom/reandroid/arsc/base/Block;)V

    const/16 v1, 0xe

    .line 100
    invoke-virtual {v0, v1, v15}, Lcom/reandroid/dex/header/DexHeader;->addChildBlock(ILcom/reandroid/arsc/base/Block;)V

    const/16 v1, 0xf

    .line 101
    invoke-virtual {v0, v1, v5}, Lcom/reandroid/dex/header/DexHeader;->addChildBlock(ILcom/reandroid/arsc/base/Block;)V

    const/16 v1, 0x10

    .line 103
    invoke-virtual {v0, v1, v6}, Lcom/reandroid/dex/header/DexHeader;->addChildBlock(ILcom/reandroid/arsc/base/Block;)V

    .line 105
    invoke-virtual {v5}, Lcom/reandroid/dex/header/DexContainerInfo;->getOffsetReference()Lcom/reandroid/arsc/item/IntegerReference;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/reandroid/dex/header/DexHeader;->setOffsetReference(Lcom/reandroid/arsc/item/IntegerReference;)V

    return-void
.end method

.method public static readHeader(Ljava/io/File;)Lcom/reandroid/dex/header/DexHeader;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 226
    invoke-static {p0}, Lcom/reandroid/utils/io/FileUtil;->inputStream(Ljava/io/File;)Ljava/io/InputStream;

    move-result-object p0

    .line 227
    invoke-static {p0}, Lcom/reandroid/dex/header/DexHeader;->readHeader(Ljava/io/InputStream;)Lcom/reandroid/dex/header/DexHeader;

    move-result-object v0

    .line 228
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V

    return-object v0
.end method

.method public static readHeader(Ljava/io/InputStream;)Lcom/reandroid/dex/header/DexHeader;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 232
    new-instance v0, Lcom/reandroid/dex/header/DexHeader;

    invoke-direct {v0}, Lcom/reandroid/dex/header/DexHeader;-><init>()V

    .line 233
    iget-object v1, v0, Lcom/reandroid/dex/header/DexHeader;->magic:Lcom/reandroid/dex/header/Magic;

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Lcom/reandroid/dex/header/Magic;->setDisableVerification(Z)V

    .line 234
    invoke-virtual {v0, p0}, Lcom/reandroid/dex/header/DexHeader;->readBytes(Ljava/io/InputStream;)I

    move-result p0

    .line 235
    invoke-virtual {v0}, Lcom/reandroid/dex/header/DexHeader;->countBytes()I

    move-result v1

    if-lt p0, v1, :cond_0

    return-object v0

    .line 236
    :cond_0
    new-instance v0, Ljava/io/IOException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Few bytes to read header: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static readHeader([B)Lcom/reandroid/dex/header/DexHeader;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 241
    new-instance v0, Lcom/reandroid/dex/header/DexHeader;

    invoke-direct {v0}, Lcom/reandroid/dex/header/DexHeader;-><init>()V

    .line 242
    iget-object v1, v0, Lcom/reandroid/dex/header/DexHeader;->magic:Lcom/reandroid/dex/header/Magic;

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Lcom/reandroid/dex/header/Magic;->setDisableVerification(Z)V

    .line 243
    array-length v1, p0

    invoke-virtual {v0}, Lcom/reandroid/dex/header/DexHeader;->countBytes()I

    move-result v2

    if-lt v1, v2, :cond_0

    .line 246
    new-instance v1, Lcom/reandroid/arsc/io/BlockReader;

    invoke-direct {v1, p0}, Lcom/reandroid/arsc/io/BlockReader;-><init>([B)V

    invoke-virtual {v0, v1}, Lcom/reandroid/dex/header/DexHeader;->readBytes(Lcom/reandroid/arsc/io/BlockReader;)V

    return-object v0

    .line 244
    :cond_0
    new-instance v0, Ljava/io/IOException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Few bytes to read header: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    array-length p0, p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
.end method


# virtual methods
.method public get(Lcom/reandroid/dex/sections/SectionType;)Lcom/reandroid/dex/header/CountAndOffset;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/sections/SectionType<",
            "*>;)",
            "Lcom/reandroid/dex/header/CountAndOffset;"
        }
    .end annotation

    .line 120
    sget-object v0, Lcom/reandroid/dex/sections/SectionType;->STRING_ID:Lcom/reandroid/dex/sections/SectionType;

    if-ne p1, v0, :cond_0

    .line 121
    iget-object p0, p0, Lcom/reandroid/dex/header/DexHeader;->string_id:Lcom/reandroid/dex/header/CountAndOffset;

    return-object p0

    .line 123
    :cond_0
    sget-object v0, Lcom/reandroid/dex/sections/SectionType;->TYPE_ID:Lcom/reandroid/dex/sections/SectionType;

    if-ne p1, v0, :cond_1

    .line 124
    iget-object p0, p0, Lcom/reandroid/dex/header/DexHeader;->type_id:Lcom/reandroid/dex/header/CountAndOffset;

    return-object p0

    .line 126
    :cond_1
    sget-object v0, Lcom/reandroid/dex/sections/SectionType;->PROTO_ID:Lcom/reandroid/dex/sections/SectionType;

    if-ne p1, v0, :cond_2

    .line 127
    iget-object p0, p0, Lcom/reandroid/dex/header/DexHeader;->proto_id:Lcom/reandroid/dex/header/CountAndOffset;

    return-object p0

    .line 129
    :cond_2
    sget-object v0, Lcom/reandroid/dex/sections/SectionType;->FIELD_ID:Lcom/reandroid/dex/sections/SectionType;

    if-ne p1, v0, :cond_3

    .line 130
    iget-object p0, p0, Lcom/reandroid/dex/header/DexHeader;->field_id:Lcom/reandroid/dex/header/CountAndOffset;

    return-object p0

    .line 132
    :cond_3
    sget-object v0, Lcom/reandroid/dex/sections/SectionType;->METHOD_ID:Lcom/reandroid/dex/sections/SectionType;

    if-ne p1, v0, :cond_4

    .line 133
    iget-object p0, p0, Lcom/reandroid/dex/header/DexHeader;->method_id:Lcom/reandroid/dex/header/CountAndOffset;

    return-object p0

    .line 135
    :cond_4
    sget-object v0, Lcom/reandroid/dex/sections/SectionType;->CLASS_ID:Lcom/reandroid/dex/sections/SectionType;

    if-ne p1, v0, :cond_5

    .line 136
    iget-object p0, p0, Lcom/reandroid/dex/header/DexHeader;->class_id:Lcom/reandroid/dex/header/CountAndOffset;

    return-object p0

    :cond_5
    const/4 p0, 0x0

    return-object p0
.end method

.method public getFileSize()I
    .locals 0

    .line 152
    iget-object p0, p0, Lcom/reandroid/dex/header/DexHeader;->fileSize:Lcom/reandroid/arsc/item/IntegerReference;

    invoke-interface {p0}, Lcom/reandroid/arsc/item/IntegerReference;->get()I

    move-result p0

    return p0
.end method

.method public getOffsetReference()Lcom/reandroid/arsc/item/IntegerReference;
    .locals 0

    .line 142
    iget-object p0, p0, Lcom/reandroid/dex/header/DexHeader;->containerInfo:Lcom/reandroid/dex/header/DexContainerInfo;

    invoke-virtual {p0}, Lcom/reandroid/dex/header/DexContainerInfo;->getOffsetReference()Lcom/reandroid/arsc/item/IntegerReference;

    move-result-object p0

    return-object p0
.end method

.method public getSectionType()Lcom/reandroid/dex/sections/SectionType;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/reandroid/dex/sections/SectionType<",
            "Lcom/reandroid/dex/header/DexHeader;",
            ">;"
        }
    .end annotation

    .line 110
    sget-object p0, Lcom/reandroid/dex/sections/SectionType;->HEADER:Lcom/reandroid/dex/sections/SectionType;

    return-object p0
.end method

.method public getVersion()I
    .locals 0

    .line 114
    iget-object p0, p0, Lcom/reandroid/dex/header/DexHeader;->version:Lcom/reandroid/dex/header/DexVersion;

    invoke-virtual {p0}, Lcom/reandroid/dex/header/DexVersion;->getVersionAsInteger()I

    move-result p0

    return p0
.end method

.method public isClassDefinitionOrderEnforced()Z
    .locals 0

    .line 160
    iget-object p0, p0, Lcom/reandroid/dex/header/DexHeader;->version:Lcom/reandroid/dex/header/DexVersion;

    invoke-virtual {p0}, Lcom/reandroid/dex/header/DexVersion;->isClassDefinitionOrderEnforced()Z

    move-result p0

    return p0
.end method

.method public isMultiLayoutVersion()Z
    .locals 0

    .line 163
    iget-object p0, p0, Lcom/reandroid/dex/header/DexHeader;->version:Lcom/reandroid/dex/header/DexVersion;

    invoke-virtual {p0}, Lcom/reandroid/dex/header/DexVersion;->isMultiLayoutVersion()Z

    move-result p0

    return p0
.end method

.method protected isValidOffset(I)Z
    .locals 0

    if-ltz p1, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public onReadBytes(Lcom/reandroid/arsc/io/BlockReader;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 178
    invoke-super {p0, p1}, Lcom/reandroid/dex/sections/SpecialItem;->nonCheckRead(Lcom/reandroid/arsc/io/BlockReader;)V

    return-void
.end method

.method protected onRefreshed()V
    .locals 1

    .line 183
    invoke-super {p0}, Lcom/reandroid/dex/sections/SpecialItem;->onRefreshed()V

    .line 184
    iget-object v0, p0, Lcom/reandroid/dex/header/DexHeader;->headerSize:Lcom/reandroid/arsc/item/IntegerReference;

    invoke-virtual {p0}, Lcom/reandroid/dex/header/DexHeader;->countBytes()I

    move-result p0

    invoke-interface {v0, p0}, Lcom/reandroid/arsc/item/IntegerReference;->set(I)V

    return-void
.end method

.method public readBytes(Ljava/io/InputStream;)I
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    move v1, v0

    :goto_0
    const/16 v2, 0x11

    if-ge v0, v2, :cond_0

    .line 171
    invoke-virtual {p0, v0}, Lcom/reandroid/dex/header/DexHeader;->getChildBlockAt(I)Lcom/reandroid/arsc/base/Block;

    move-result-object v2

    .line 172
    check-cast v2, Lcom/reandroid/arsc/base/DirectStreamReader;

    invoke-interface {v2, p1}, Lcom/reandroid/arsc/base/DirectStreamReader;->readBytes(Ljava/io/InputStream;)I

    move-result v2

    add-int/2addr v1, v2

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return v1
.end method

.method public setOffsetReference(Lcom/reandroid/arsc/item/IntegerReference;)V
    .locals 0

    .line 146
    iget-object p0, p0, Lcom/reandroid/dex/header/DexHeader;->containerInfo:Lcom/reandroid/dex/header/DexContainerInfo;

    invoke-virtual {p0}, Lcom/reandroid/dex/header/DexContainerInfo;->getOffsetReference()Lcom/reandroid/arsc/item/IntegerReference;

    move-result-object p0

    if-ne p1, p0, :cond_0

    return-void

    .line 147
    :cond_0
    new-instance p0, Ljava/lang/RuntimeException;

    const-string p1, "Header already has offset reference"

    invoke-direct {p0, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public setVersion(I)V
    .locals 0

    .line 117
    iget-object p0, p0, Lcom/reandroid/dex/header/DexHeader;->version:Lcom/reandroid/dex/header/DexVersion;

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/header/DexVersion;->setVersionAsInteger(I)V

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 204
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Header {magic="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/reandroid/dex/header/DexHeader;->magic:Lcom/reandroid/dex/header/Magic;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", version="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/reandroid/dex/header/DexHeader;->version:Lcom/reandroid/dex/header/DexVersion;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", checksum="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/reandroid/dex/header/DexHeader;->checksum:Lcom/reandroid/dex/header/DexChecksum;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", signature="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/reandroid/dex/header/DexHeader;->signature:Lcom/reandroid/dex/header/Signature;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", fileSize="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/reandroid/dex/header/DexHeader;->fileSize:Lcom/reandroid/arsc/item/IntegerReference;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", headerSize="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/reandroid/dex/header/DexHeader;->headerSize:Lcom/reandroid/arsc/item/IntegerReference;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", endian="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/reandroid/dex/header/DexHeader;->endian:Lcom/reandroid/dex/header/Endian;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", map="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/reandroid/dex/header/DexHeader;->map:Lcom/reandroid/arsc/item/IntegerReference;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", strings="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/reandroid/dex/header/DexHeader;->string_id:Lcom/reandroid/dex/header/CountAndOffset;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", type="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/reandroid/dex/header/DexHeader;->type_id:Lcom/reandroid/dex/header/CountAndOffset;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", proto="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/reandroid/dex/header/DexHeader;->proto_id:Lcom/reandroid/dex/header/CountAndOffset;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", field="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/reandroid/dex/header/DexHeader;->field_id:Lcom/reandroid/dex/header/CountAndOffset;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", method="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/reandroid/dex/header/DexHeader;->method_id:Lcom/reandroid/dex/header/CountAndOffset;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", clazz="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/reandroid/dex/header/DexHeader;->class_id:Lcom/reandroid/dex/header/CountAndOffset;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", data="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/reandroid/dex/header/DexHeader;->data:Lcom/reandroid/dex/header/CountAndOffset;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", container-v41"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/reandroid/dex/header/DexHeader;->containerInfo:Lcom/reandroid/dex/header/DexContainerInfo;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", unknown="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object p0, p0, Lcom/reandroid/dex/header/DexHeader;->unknown:Lcom/reandroid/dex/header/UnknownHeaderBytes;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    const/16 v0, 0x7d

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public updateChecksum()Z
    .locals 0

    .line 192
    iget-object p0, p0, Lcom/reandroid/dex/header/DexHeader;->checksum:Lcom/reandroid/dex/header/DexChecksum;

    invoke-virtual {p0}, Lcom/reandroid/dex/header/DexChecksum;->update()Z

    move-result p0

    return p0
.end method

.method public updateSignature()V
    .locals 0

    .line 199
    iget-object p0, p0, Lcom/reandroid/dex/header/DexHeader;->signature:Lcom/reandroid/dex/header/Signature;

    invoke-virtual {p0}, Lcom/reandroid/dex/header/Signature;->update()V

    return-void
.end method
