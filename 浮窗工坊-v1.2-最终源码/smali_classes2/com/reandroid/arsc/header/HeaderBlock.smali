.class public Lcom/reandroid/arsc/header/HeaderBlock;
.super Lcom/reandroid/arsc/container/ExpandableBlockContainer;
.source "HeaderBlock.java"

# interfaces
.implements Lcom/reandroid/arsc/io/BlockLoad;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/reandroid/arsc/header/HeaderBlock$HeaderLoaded;
    }
.end annotation


# instance fields
.field private final extraBytes:Lcom/reandroid/arsc/item/ByteArray;

.field private final mChunkSize:Lcom/reandroid/arsc/item/IntegerItem;

.field private mHeaderLoaded:Lcom/reandroid/arsc/header/HeaderBlock$HeaderLoaded;

.field private final mHeaderSize:Lcom/reandroid/arsc/item/ShortItem;

.field private final mType:Lcom/reandroid/arsc/item/ShortItem;


# direct methods
.method public constructor <init>(Lcom/reandroid/arsc/chunk/ChunkType;)V
    .locals 0

    .line 55
    iget-short p1, p1, Lcom/reandroid/arsc/chunk/ChunkType;->ID:S

    invoke-direct {p0, p1}, Lcom/reandroid/arsc/header/HeaderBlock;-><init>(S)V

    return-void
.end method

.method public constructor <init>(S)V
    .locals 3

    const/4 v0, 0x3

    .line 42
    invoke-direct {p0, v0}, Lcom/reandroid/arsc/container/ExpandableBlockContainer;-><init>(I)V

    .line 43
    new-instance v0, Lcom/reandroid/arsc/item/ShortItem;

    invoke-direct {v0, p1}, Lcom/reandroid/arsc/item/ShortItem;-><init>(S)V

    iput-object v0, p0, Lcom/reandroid/arsc/header/HeaderBlock;->mType:Lcom/reandroid/arsc/item/ShortItem;

    .line 44
    new-instance p1, Lcom/reandroid/arsc/item/ShortItem;

    invoke-direct {p1}, Lcom/reandroid/arsc/item/ShortItem;-><init>()V

    iput-object p1, p0, Lcom/reandroid/arsc/header/HeaderBlock;->mHeaderSize:Lcom/reandroid/arsc/item/ShortItem;

    .line 45
    new-instance v1, Lcom/reandroid/arsc/item/IntegerItem;

    invoke-direct {v1}, Lcom/reandroid/arsc/item/IntegerItem;-><init>()V

    iput-object v1, p0, Lcom/reandroid/arsc/header/HeaderBlock;->mChunkSize:Lcom/reandroid/arsc/item/IntegerItem;

    .line 46
    new-instance v2, Lcom/reandroid/arsc/item/ByteArray;

    invoke-direct {v2}, Lcom/reandroid/arsc/item/ByteArray;-><init>()V

    iput-object v2, p0, Lcom/reandroid/arsc/header/HeaderBlock;->extraBytes:Lcom/reandroid/arsc/item/ByteArray;

    .line 47
    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/header/HeaderBlock;->addChild(Lcom/reandroid/arsc/base/Block;)V

    .line 48
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/header/HeaderBlock;->addChild(Lcom/reandroid/arsc/base/Block;)V

    .line 49
    invoke-virtual {p0, v1}, Lcom/reandroid/arsc/header/HeaderBlock;->addChild(Lcom/reandroid/arsc/base/Block;)V

    .line 50
    invoke-virtual {v0, p0}, Lcom/reandroid/arsc/item/ShortItem;->setBlockLoad(Lcom/reandroid/arsc/io/BlockLoad;)V

    .line 51
    invoke-virtual {p1, p0}, Lcom/reandroid/arsc/item/ShortItem;->setBlockLoad(Lcom/reandroid/arsc/io/BlockLoad;)V

    .line 52
    invoke-virtual {v1, p0}, Lcom/reandroid/arsc/item/IntegerItem;->setBlockLoad(Lcom/reandroid/arsc/io/BlockLoad;)V

    return-void
.end method

.method private onReadBytes(Ljava/io/InputStream;)I
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 120
    invoke-direct {p0, p1, p0}, Lcom/reandroid/arsc/header/HeaderBlock;->readBytes(Ljava/io/InputStream;Lcom/reandroid/arsc/base/Block;)I

    move-result v0

    .line 121
    invoke-virtual {p0}, Lcom/reandroid/arsc/header/HeaderBlock;->getHeaderSize()I

    move-result v1

    sub-int/2addr v1, v0

    .line 122
    iget-object v2, p0, Lcom/reandroid/arsc/header/HeaderBlock;->extraBytes:Lcom/reandroid/arsc/item/ByteArray;

    invoke-virtual {p0, v2, v1}, Lcom/reandroid/arsc/header/HeaderBlock;->initExtraBytes(Lcom/reandroid/arsc/item/ByteArray;I)V

    .line 123
    iget-object v1, p0, Lcom/reandroid/arsc/header/HeaderBlock;->extraBytes:Lcom/reandroid/arsc/item/ByteArray;

    invoke-virtual {v1}, Lcom/reandroid/arsc/item/ByteArray;->size()I

    move-result v1

    if-lez v1, :cond_0

    .line 124
    iget-object p0, p0, Lcom/reandroid/arsc/header/HeaderBlock;->extraBytes:Lcom/reandroid/arsc/item/ByteArray;

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/item/ByteArray;->readBytes(Ljava/io/InputStream;)I

    move-result p0

    add-int/2addr v0, p0

    :cond_0
    return v0
.end method

.method private readBytes(Ljava/io/InputStream;Lcom/reandroid/arsc/base/Block;)I
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 130
    instance-of v0, p2, Lcom/reandroid/arsc/item/BlockItem;

    if-eqz v0, :cond_0

    .line 131
    check-cast p2, Lcom/reandroid/arsc/item/BlockItem;

    invoke-virtual {p2, p1}, Lcom/reandroid/arsc/item/BlockItem;->readBytes(Ljava/io/InputStream;)I

    move-result p0

    return p0

    .line 132
    :cond_0
    instance-of v0, p2, Lcom/reandroid/arsc/container/BlockList;

    const/4 v1, 0x0

    if-eqz v0, :cond_2

    .line 133
    check-cast p2, Lcom/reandroid/arsc/container/BlockList;

    .line 134
    invoke-virtual {p2}, Lcom/reandroid/arsc/container/BlockList;->getChildes()Ljava/util/List;

    move-result-object p2

    .line 135
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_0
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/arsc/base/Block;

    .line 136
    invoke-direct {p0, p1, v0}, Lcom/reandroid/arsc/header/HeaderBlock;->readBytes(Ljava/io/InputStream;Lcom/reandroid/arsc/base/Block;)I

    move-result v0

    add-int/2addr v1, v0

    goto :goto_0

    :cond_1
    return v1

    .line 138
    :cond_2
    instance-of v0, p2, Lcom/reandroid/arsc/base/BlockContainer;

    if-eqz v0, :cond_4

    .line 139
    check-cast p2, Lcom/reandroid/arsc/base/BlockContainer;

    .line 140
    invoke-virtual {p2}, Lcom/reandroid/arsc/base/BlockContainer;->getChildes()[Lcom/reandroid/arsc/base/Block;

    move-result-object p2

    .line 141
    array-length v0, p2

    move v2, v1

    :goto_1
    if-ge v1, v0, :cond_3

    aget-object v3, p2, v1

    .line 142
    invoke-direct {p0, p1, v3}, Lcom/reandroid/arsc/header/HeaderBlock;->readBytes(Ljava/io/InputStream;Lcom/reandroid/arsc/base/Block;)I

    move-result v3

    add-int/2addr v2, v3

    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    :cond_3
    return v2

    .line 145
    :cond_4
    new-instance p0, Ljava/io/IOException;

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "Can not read block type: "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private refreshChunkSize()V
    .locals 1

    .line 106
    invoke-virtual {p0}, Lcom/reandroid/arsc/header/HeaderBlock;->getParent()Lcom/reandroid/arsc/base/Block;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    .line 110
    :cond_0
    invoke-virtual {v0}, Lcom/reandroid/arsc/base/Block;->countBytes()I

    move-result v0

    .line 111
    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/header/HeaderBlock;->setChunkSize(I)V

    return-void
.end method

.method private refreshHeaderSize()V
    .locals 1

    .line 103
    invoke-virtual {p0}, Lcom/reandroid/arsc/header/HeaderBlock;->countBytes()I

    move-result v0

    int-to-short v0, v0

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/header/HeaderBlock;->setHeaderSize(S)V

    return-void
.end method


# virtual methods
.method public getChunkSize()I
    .locals 0

    .line 92
    iget-object p0, p0, Lcom/reandroid/arsc/header/HeaderBlock;->mChunkSize:Lcom/reandroid/arsc/item/IntegerItem;

    invoke-virtual {p0}, Lcom/reandroid/arsc/item/IntegerItem;->get()I

    move-result p0

    return p0
.end method

.method public getChunkType()Lcom/reandroid/arsc/chunk/ChunkType;
    .locals 0

    .line 67
    iget-object p0, p0, Lcom/reandroid/arsc/header/HeaderBlock;->mType:Lcom/reandroid/arsc/item/ShortItem;

    invoke-virtual {p0}, Lcom/reandroid/arsc/item/ShortItem;->getShort()S

    move-result p0

    invoke-static {p0}, Lcom/reandroid/arsc/chunk/ChunkType;->get(S)Lcom/reandroid/arsc/chunk/ChunkType;

    move-result-object p0

    return-object p0
.end method

.method public getExtraBytes()Lcom/reandroid/arsc/item/ByteArray;
    .locals 0

    .line 61
    iget-object p0, p0, Lcom/reandroid/arsc/header/HeaderBlock;->extraBytes:Lcom/reandroid/arsc/item/ByteArray;

    return-object p0
.end method

.method public getHeaderSize()I
    .locals 0

    .line 86
    iget-object p0, p0, Lcom/reandroid/arsc/header/HeaderBlock;->mHeaderSize:Lcom/reandroid/arsc/item/ShortItem;

    invoke-virtual {p0}, Lcom/reandroid/arsc/item/ShortItem;->unsignedInt()I

    move-result p0

    return p0
.end method

.method public getMinimumSize()I
    .locals 0

    .line 58
    invoke-virtual {p0}, Lcom/reandroid/arsc/header/HeaderBlock;->countBytes()I

    move-result p0

    return p0
.end method

.method public getType()S
    .locals 0

    .line 70
    iget-object p0, p0, Lcom/reandroid/arsc/header/HeaderBlock;->mType:Lcom/reandroid/arsc/item/ShortItem;

    invoke-virtual {p0}, Lcom/reandroid/arsc/item/ShortItem;->getShort()S

    move-result p0

    return p0
.end method

.method initExtraBytes(Lcom/reandroid/arsc/item/ByteArray;I)V
    .locals 1

    if-nez p2, :cond_0

    return-void

    .line 184
    :cond_0
    invoke-virtual {p1}, Lcom/reandroid/arsc/item/ByteArray;->getParent()Lcom/reandroid/arsc/base/Block;

    move-result-object v0

    if-nez v0, :cond_1

    .line 185
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/header/HeaderBlock;->addChild(Lcom/reandroid/arsc/base/Block;)V

    .line 187
    :cond_1
    invoke-virtual {p1, p2}, Lcom/reandroid/arsc/item/ByteArray;->setSize(I)V

    return-void
.end method

.method public onBlockLoaded(Lcom/reandroid/arsc/io/BlockReader;Lcom/reandroid/arsc/base/Block;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 162
    iget-object p1, p0, Lcom/reandroid/arsc/header/HeaderBlock;->mType:Lcom/reandroid/arsc/item/ShortItem;

    if-ne p2, p1, :cond_0

    .line 163
    invoke-virtual {p1}, Lcom/reandroid/arsc/item/ShortItem;->getShort()S

    move-result p1

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/header/HeaderBlock;->onChunkTypeLoaded(S)V

    return-void

    .line 164
    :cond_0
    iget-object p1, p0, Lcom/reandroid/arsc/header/HeaderBlock;->mHeaderSize:Lcom/reandroid/arsc/item/ShortItem;

    if-ne p2, p1, :cond_1

    .line 165
    invoke-virtual {p1}, Lcom/reandroid/arsc/item/ShortItem;->unsignedInt()I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/header/HeaderBlock;->onHeaderSizeLoaded(I)V

    return-void

    .line 166
    :cond_1
    iget-object v0, p0, Lcom/reandroid/arsc/header/HeaderBlock;->mChunkSize:Lcom/reandroid/arsc/item/IntegerItem;

    if-ne p2, v0, :cond_2

    .line 167
    invoke-virtual {p1}, Lcom/reandroid/arsc/item/ShortItem;->unsignedInt()I

    move-result p1

    iget-object p2, p0, Lcom/reandroid/arsc/header/HeaderBlock;->mChunkSize:Lcom/reandroid/arsc/item/IntegerItem;

    .line 168
    invoke-virtual {p2}, Lcom/reandroid/arsc/item/IntegerItem;->get()I

    move-result p2

    .line 167
    invoke-virtual {p0, p1, p2}, Lcom/reandroid/arsc/header/HeaderBlock;->onChunkSizeLoaded(II)V

    :cond_2
    return-void
.end method

.method onChunkSizeLoaded(II)V
    .locals 0

    .line 202
    iget-object p0, p0, Lcom/reandroid/arsc/header/HeaderBlock;->mHeaderLoaded:Lcom/reandroid/arsc/header/HeaderBlock$HeaderLoaded;

    if-eqz p0, :cond_0

    .line 204
    invoke-interface {p0, p1, p2}, Lcom/reandroid/arsc/header/HeaderBlock$HeaderLoaded;->onChunkSizeLoaded(II)V

    :cond_0
    return-void
.end method

.method onChunkTypeLoaded(S)V
    .locals 0

    .line 190
    iget-object p0, p0, Lcom/reandroid/arsc/header/HeaderBlock;->mHeaderLoaded:Lcom/reandroid/arsc/header/HeaderBlock$HeaderLoaded;

    if-eqz p0, :cond_0

    .line 192
    invoke-interface {p0, p1}, Lcom/reandroid/arsc/header/HeaderBlock$HeaderLoaded;->onChunkTypeLoaded(S)V

    :cond_0
    return-void
.end method

.method onHeaderSizeLoaded(I)V
    .locals 0

    .line 196
    iget-object p0, p0, Lcom/reandroid/arsc/header/HeaderBlock;->mHeaderLoaded:Lcom/reandroid/arsc/header/HeaderBlock$HeaderLoaded;

    if-eqz p0, :cond_0

    .line 198
    invoke-interface {p0, p1}, Lcom/reandroid/arsc/header/HeaderBlock$HeaderLoaded;->onHeaderSizeLoaded(I)V

    :cond_0
    return-void
.end method

.method public onReadBytes(Lcom/reandroid/arsc/io/BlockReader;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 151
    invoke-virtual {p1}, Lcom/reandroid/arsc/io/BlockReader;->getPosition()I

    move-result v0

    .line 152
    invoke-super {p0, p1}, Lcom/reandroid/arsc/container/ExpandableBlockContainer;->onReadBytes(Lcom/reandroid/arsc/io/BlockReader;)V

    .line 153
    invoke-virtual {p1}, Lcom/reandroid/arsc/io/BlockReader;->getPosition()I

    move-result v1

    sub-int/2addr v1, v0

    .line 154
    invoke-virtual {p0}, Lcom/reandroid/arsc/header/HeaderBlock;->getHeaderSize()I

    move-result v0

    sub-int/2addr v0, v1

    .line 155
    iget-object v1, p0, Lcom/reandroid/arsc/header/HeaderBlock;->extraBytes:Lcom/reandroid/arsc/item/ByteArray;

    invoke-virtual {p0, v1, v0}, Lcom/reandroid/arsc/header/HeaderBlock;->initExtraBytes(Lcom/reandroid/arsc/item/ByteArray;I)V

    .line 156
    iget-object v0, p0, Lcom/reandroid/arsc/header/HeaderBlock;->extraBytes:Lcom/reandroid/arsc/item/ByteArray;

    invoke-virtual {v0}, Lcom/reandroid/arsc/item/ByteArray;->size()I

    move-result v0

    if-lez v0, :cond_0

    .line 157
    iget-object p0, p0, Lcom/reandroid/arsc/header/HeaderBlock;->extraBytes:Lcom/reandroid/arsc/item/ByteArray;

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/item/ByteArray;->readBytes(Lcom/reandroid/arsc/io/BlockReader;)V

    :cond_0
    return-void
.end method

.method protected onRefreshed()V
    .locals 0

    return-void
.end method

.method public readBytes(Ljava/io/InputStream;)I
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 115
    invoke-direct {p0, p1}, Lcom/reandroid/arsc/header/HeaderBlock;->onReadBytes(Ljava/io/InputStream;)I

    move-result p1

    .line 116
    invoke-super {p0}, Lcom/reandroid/arsc/container/ExpandableBlockContainer;->notifyBlockLoad()V

    return p1
.end method

.method protected refreshChildes()V
    .locals 0

    return-void
.end method

.method public final refreshHeader()V
    .locals 0

    .line 99
    invoke-direct {p0}, Lcom/reandroid/arsc/header/HeaderBlock;->refreshHeaderSize()V

    .line 100
    invoke-direct {p0}, Lcom/reandroid/arsc/header/HeaderBlock;->refreshChunkSize()V

    return-void
.end method

.method public setChunkSize(I)V
    .locals 0

    .line 95
    iget-object p0, p0, Lcom/reandroid/arsc/header/HeaderBlock;->mChunkSize:Lcom/reandroid/arsc/item/IntegerItem;

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/item/IntegerItem;->set(I)V

    return-void
.end method

.method public setHeaderLoaded(Lcom/reandroid/arsc/header/HeaderBlock$HeaderLoaded;)V
    .locals 0

    .line 64
    iput-object p1, p0, Lcom/reandroid/arsc/header/HeaderBlock;->mHeaderLoaded:Lcom/reandroid/arsc/header/HeaderBlock$HeaderLoaded;

    return-void
.end method

.method public setHeaderSize(S)V
    .locals 0

    .line 89
    iget-object p0, p0, Lcom/reandroid/arsc/header/HeaderBlock;->mHeaderSize:Lcom/reandroid/arsc/item/ShortItem;

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/item/ShortItem;->set(S)V

    return-void
.end method

.method public setType(Lcom/reandroid/arsc/chunk/ChunkType;)V
    .locals 0

    if-nez p1, :cond_0

    const/4 p1, 0x0

    goto :goto_0

    .line 77
    :cond_0
    iget-short p1, p1, Lcom/reandroid/arsc/chunk/ChunkType;->ID:S

    .line 79
    :goto_0
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/header/HeaderBlock;->setType(S)V

    return-void
.end method

.method public setType(S)V
    .locals 0

    .line 82
    iget-object p0, p0, Lcom/reandroid/arsc/header/HeaderBlock;->mType:Lcom/reandroid/arsc/item/ShortItem;

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/item/ShortItem;->set(S)V

    return-void
.end method

.method public toHex()Ljava/lang/String;
    .locals 0

    .line 211
    invoke-virtual {p0}, Lcom/reandroid/arsc/header/HeaderBlock;->getBytes()[B

    move-result-object p0

    invoke-static {p0}, Lcom/reandroid/utils/HexBytesWriter;->toHex([B)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public toString()Ljava/lang/String;
    .locals 3

    .line 215
    invoke-virtual {p0}, Lcom/reandroid/arsc/header/HeaderBlock;->getType()S

    move-result v0

    .line 216
    invoke-static {v0}, Lcom/reandroid/arsc/chunk/ChunkType;->get(S)Lcom/reandroid/arsc/chunk/ChunkType;

    move-result-object v1

    .line 217
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    if-eqz v1, :cond_0

    .line 219
    invoke-virtual {v1}, Lcom/reandroid/arsc/chunk/ChunkType;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 221
    :cond_0
    const-string v1, "Unknown type="

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 222
    invoke-static {v0}, Lcom/reandroid/utils/HexUtil;->toHex4(S)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 224
    :goto_0
    const-string v0, "{ValueHeader="

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 225
    invoke-virtual {p0}, Lcom/reandroid/arsc/header/HeaderBlock;->getHeaderSize()I

    move-result v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 226
    const-string v0, ", Chunk="

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 227
    invoke-virtual {p0}, Lcom/reandroid/arsc/header/HeaderBlock;->getChunkSize()I

    move-result p0

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 228
    const-string p0, "}"

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 229
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
