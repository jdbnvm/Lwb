.class public Lcom/reandroid/arsc/container/PackageBody;
.super Lcom/reandroid/arsc/container/FixedBlockContainer;
.source "PackageBody.java"


# instance fields
.field private final mLibraryBlock:Lcom/reandroid/arsc/chunk/LibraryBlock;

.field private final mOverlayableList:Lcom/reandroid/arsc/list/OverlayableList;

.field private final mOverlayablePolicyList:Lcom/reandroid/arsc/container/BlockList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/arsc/container/BlockList<",
            "Lcom/reandroid/arsc/chunk/OverlayablePolicy;",
            ">;"
        }
    .end annotation
.end field

.field private final mSpecTypePairArray:Lcom/reandroid/arsc/array/SpecTypePairArray;

.field private final mStagedAliasList:Lcom/reandroid/arsc/list/StagedAliasList;

.field private final mUnknownChunkList:Lcom/reandroid/arsc/container/BlockList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/arsc/container/BlockList<",
            "Lcom/reandroid/arsc/chunk/UnknownChunk;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 7

    const/4 v0, 0x6

    .line 39
    invoke-direct {p0, v0}, Lcom/reandroid/arsc/container/FixedBlockContainer;-><init>(I)V

    .line 40
    new-instance v0, Lcom/reandroid/arsc/array/SpecTypePairArray;

    invoke-direct {v0}, Lcom/reandroid/arsc/array/SpecTypePairArray;-><init>()V

    iput-object v0, p0, Lcom/reandroid/arsc/container/PackageBody;->mSpecTypePairArray:Lcom/reandroid/arsc/array/SpecTypePairArray;

    .line 41
    new-instance v1, Lcom/reandroid/arsc/chunk/LibraryBlock;

    invoke-direct {v1}, Lcom/reandroid/arsc/chunk/LibraryBlock;-><init>()V

    iput-object v1, p0, Lcom/reandroid/arsc/container/PackageBody;->mLibraryBlock:Lcom/reandroid/arsc/chunk/LibraryBlock;

    .line 42
    new-instance v2, Lcom/reandroid/arsc/list/StagedAliasList;

    invoke-direct {v2}, Lcom/reandroid/arsc/list/StagedAliasList;-><init>()V

    iput-object v2, p0, Lcom/reandroid/arsc/container/PackageBody;->mStagedAliasList:Lcom/reandroid/arsc/list/StagedAliasList;

    .line 43
    new-instance v3, Lcom/reandroid/arsc/list/OverlayableList;

    invoke-direct {v3}, Lcom/reandroid/arsc/list/OverlayableList;-><init>()V

    iput-object v3, p0, Lcom/reandroid/arsc/container/PackageBody;->mOverlayableList:Lcom/reandroid/arsc/list/OverlayableList;

    .line 44
    new-instance v4, Lcom/reandroid/arsc/container/BlockList;

    invoke-direct {v4}, Lcom/reandroid/arsc/container/BlockList;-><init>()V

    iput-object v4, p0, Lcom/reandroid/arsc/container/PackageBody;->mOverlayablePolicyList:Lcom/reandroid/arsc/container/BlockList;

    .line 45
    new-instance v5, Lcom/reandroid/arsc/container/BlockList;

    invoke-direct {v5}, Lcom/reandroid/arsc/container/BlockList;-><init>()V

    iput-object v5, p0, Lcom/reandroid/arsc/container/PackageBody;->mUnknownChunkList:Lcom/reandroid/arsc/container/BlockList;

    const/4 v6, 0x0

    .line 47
    invoke-virtual {p0, v6, v0}, Lcom/reandroid/arsc/container/PackageBody;->addChild(ILcom/reandroid/arsc/base/Block;)V

    const/4 v0, 0x1

    .line 48
    invoke-virtual {p0, v0, v1}, Lcom/reandroid/arsc/container/PackageBody;->addChild(ILcom/reandroid/arsc/base/Block;)V

    const/4 v0, 0x2

    .line 49
    invoke-virtual {p0, v0, v2}, Lcom/reandroid/arsc/container/PackageBody;->addChild(ILcom/reandroid/arsc/base/Block;)V

    const/4 v0, 0x3

    .line 50
    invoke-virtual {p0, v0, v3}, Lcom/reandroid/arsc/container/PackageBody;->addChild(ILcom/reandroid/arsc/base/Block;)V

    const/4 v0, 0x4

    .line 51
    invoke-virtual {p0, v0, v4}, Lcom/reandroid/arsc/container/PackageBody;->addChild(ILcom/reandroid/arsc/base/Block;)V

    const/4 v0, 0x5

    .line 52
    invoke-virtual {p0, v0, v5}, Lcom/reandroid/arsc/container/PackageBody;->addChild(ILcom/reandroid/arsc/base/Block;)V

    return-void
.end method

.method private readLibraryBlock(Lcom/reandroid/arsc/io/BlockReader;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 129
    new-instance v0, Lcom/reandroid/arsc/chunk/LibraryBlock;

    invoke-direct {v0}, Lcom/reandroid/arsc/chunk/LibraryBlock;-><init>()V

    .line 130
    invoke-virtual {v0, p1}, Lcom/reandroid/arsc/chunk/LibraryBlock;->readBytes(Lcom/reandroid/arsc/io/BlockReader;)V

    .line 131
    iget-object p0, p0, Lcom/reandroid/arsc/container/PackageBody;->mLibraryBlock:Lcom/reandroid/arsc/chunk/LibraryBlock;

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/chunk/LibraryBlock;->addLibraryInfo(Lcom/reandroid/arsc/chunk/LibraryBlock;)V

    return-void
.end method

.method private readNextBlock(Lcom/reandroid/arsc/io/BlockReader;)Z
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 94
    invoke-virtual {p1}, Lcom/reandroid/arsc/io/BlockReader;->readHeaderBlock()Lcom/reandroid/arsc/header/InfoHeader;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 98
    :cond_0
    invoke-virtual {p1}, Lcom/reandroid/arsc/io/BlockReader;->getPosition()I

    move-result v2

    .line 99
    invoke-virtual {v0}, Lcom/reandroid/arsc/header/HeaderBlock;->getChunkType()Lcom/reandroid/arsc/chunk/ChunkType;

    move-result-object v0

    .line 100
    sget-object v3, Lcom/reandroid/arsc/chunk/ChunkType;->SPEC:Lcom/reandroid/arsc/chunk/ChunkType;

    if-ne v0, v3, :cond_1

    .line 101
    invoke-direct {p0, p1}, Lcom/reandroid/arsc/container/PackageBody;->readSpecBlock(Lcom/reandroid/arsc/io/BlockReader;)V

    goto :goto_0

    .line 102
    :cond_1
    sget-object v3, Lcom/reandroid/arsc/chunk/ChunkType;->TYPE:Lcom/reandroid/arsc/chunk/ChunkType;

    if-ne v0, v3, :cond_2

    .line 103
    invoke-direct {p0, p1}, Lcom/reandroid/arsc/container/PackageBody;->readTypeBlock(Lcom/reandroid/arsc/io/BlockReader;)V

    goto :goto_0

    .line 104
    :cond_2
    sget-object v3, Lcom/reandroid/arsc/chunk/ChunkType;->LIBRARY:Lcom/reandroid/arsc/chunk/ChunkType;

    if-ne v0, v3, :cond_3

    .line 105
    invoke-direct {p0, p1}, Lcom/reandroid/arsc/container/PackageBody;->readLibraryBlock(Lcom/reandroid/arsc/io/BlockReader;)V

    goto :goto_0

    .line 106
    :cond_3
    sget-object v3, Lcom/reandroid/arsc/chunk/ChunkType;->OVERLAYABLE:Lcom/reandroid/arsc/chunk/ChunkType;

    if-ne v0, v3, :cond_4

    .line 107
    invoke-direct {p0, p1}, Lcom/reandroid/arsc/container/PackageBody;->readOverlayable(Lcom/reandroid/arsc/io/BlockReader;)V

    goto :goto_0

    .line 108
    :cond_4
    sget-object v3, Lcom/reandroid/arsc/chunk/ChunkType;->OVERLAYABLE_POLICY:Lcom/reandroid/arsc/chunk/ChunkType;

    if-ne v0, v3, :cond_5

    .line 109
    invoke-direct {p0, p1}, Lcom/reandroid/arsc/container/PackageBody;->readOverlayablePolicy(Lcom/reandroid/arsc/io/BlockReader;)V

    goto :goto_0

    .line 110
    :cond_5
    sget-object v3, Lcom/reandroid/arsc/chunk/ChunkType;->STAGED_ALIAS:Lcom/reandroid/arsc/chunk/ChunkType;

    if-ne v0, v3, :cond_6

    .line 111
    invoke-direct {p0, p1}, Lcom/reandroid/arsc/container/PackageBody;->readStagedAlias(Lcom/reandroid/arsc/io/BlockReader;)V

    goto :goto_0

    .line 113
    :cond_6
    invoke-direct {p0, p1}, Lcom/reandroid/arsc/container/PackageBody;->readUnknownChunk(Lcom/reandroid/arsc/io/BlockReader;)V

    .line 115
    :goto_0
    invoke-virtual {p1}, Lcom/reandroid/arsc/io/BlockReader;->getPosition()I

    move-result p0

    if-eq v2, p0, :cond_7

    const/4 p0, 0x1

    return p0

    :cond_7
    return v1
.end method

.method private readOverlayable(Lcom/reandroid/arsc/io/BlockReader;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 139
    invoke-virtual {p0}, Lcom/reandroid/arsc/container/PackageBody;->getOverlayableList()Lcom/reandroid/arsc/list/OverlayableList;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/arsc/list/OverlayableList;->createNext()Lcom/reandroid/arsc/chunk/Overlayable;

    move-result-object p0

    .line 140
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/chunk/Overlayable;->readBytes(Lcom/reandroid/arsc/io/BlockReader;)V

    return-void
.end method

.method private readOverlayablePolicy(Lcom/reandroid/arsc/io/BlockReader;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 143
    new-instance v0, Lcom/reandroid/arsc/chunk/OverlayablePolicy;

    invoke-direct {v0}, Lcom/reandroid/arsc/chunk/OverlayablePolicy;-><init>()V

    .line 144
    iget-object p0, p0, Lcom/reandroid/arsc/container/PackageBody;->mOverlayablePolicyList:Lcom/reandroid/arsc/container/BlockList;

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/container/BlockList;->add(Lcom/reandroid/arsc/base/Block;)Z

    .line 145
    invoke-virtual {v0, p1}, Lcom/reandroid/arsc/chunk/OverlayablePolicy;->readBytes(Lcom/reandroid/arsc/io/BlockReader;)V

    return-void
.end method

.method private readSpecBlock(Lcom/reandroid/arsc/io/BlockReader;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 118
    invoke-static {p1}, Lcom/reandroid/arsc/header/SpecHeader;->read(Lcom/reandroid/arsc/io/BlockReader;)Lcom/reandroid/arsc/header/SpecHeader;

    move-result-object v0

    .line 119
    iget-object p0, p0, Lcom/reandroid/arsc/container/PackageBody;->mSpecTypePairArray:Lcom/reandroid/arsc/array/SpecTypePairArray;

    invoke-virtual {v0}, Lcom/reandroid/arsc/header/SpecHeader;->getId()Lcom/reandroid/arsc/item/ByteItem;

    move-result-object v0

    invoke-virtual {v0}, Lcom/reandroid/arsc/item/ByteItem;->getByte()B

    move-result v0

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/array/SpecTypePairArray;->getOrCreate(B)Lcom/reandroid/arsc/container/SpecTypePair;

    move-result-object p0

    .line 120
    invoke-virtual {p0}, Lcom/reandroid/arsc/container/SpecTypePair;->getSpecBlock()Lcom/reandroid/arsc/chunk/SpecBlock;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/chunk/SpecBlock;->readBytes(Lcom/reandroid/arsc/io/BlockReader;)V

    return-void
.end method

.method private readStagedAlias(Lcom/reandroid/arsc/io/BlockReader;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 134
    new-instance v0, Lcom/reandroid/arsc/chunk/StagedAlias;

    invoke-direct {v0}, Lcom/reandroid/arsc/chunk/StagedAlias;-><init>()V

    .line 135
    invoke-virtual {v0, p1}, Lcom/reandroid/arsc/chunk/StagedAlias;->readBytes(Lcom/reandroid/arsc/io/BlockReader;)V

    .line 136
    iget-object p0, p0, Lcom/reandroid/arsc/container/PackageBody;->mStagedAliasList:Lcom/reandroid/arsc/list/StagedAliasList;

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/list/StagedAliasList;->add(Lcom/reandroid/arsc/base/Block;)Z

    return-void
.end method

.method private readTypeBlock(Lcom/reandroid/arsc/io/BlockReader;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 123
    invoke-static {p1}, Lcom/reandroid/arsc/header/TypeHeader;->read(Lcom/reandroid/arsc/io/BlockReader;)Lcom/reandroid/arsc/header/TypeHeader;

    move-result-object v0

    .line 124
    iget-object p0, p0, Lcom/reandroid/arsc/container/PackageBody;->mSpecTypePairArray:Lcom/reandroid/arsc/array/SpecTypePairArray;

    invoke-virtual {v0}, Lcom/reandroid/arsc/header/TypeHeader;->getId()Lcom/reandroid/arsc/item/ByteItem;

    move-result-object v0

    invoke-virtual {v0}, Lcom/reandroid/arsc/item/ByteItem;->getByte()B

    move-result v0

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/array/SpecTypePairArray;->getOrCreate(B)Lcom/reandroid/arsc/container/SpecTypePair;

    move-result-object p0

    .line 125
    invoke-virtual {p0}, Lcom/reandroid/arsc/container/SpecTypePair;->getTypeBlockArray()Lcom/reandroid/arsc/array/TypeBlockArray;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/arsc/array/TypeBlockArray;->createNext()Lcom/reandroid/arsc/base/Block;

    move-result-object p0

    check-cast p0, Lcom/reandroid/arsc/chunk/TypeBlock;

    .line 126
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/chunk/TypeBlock;->readBytes(Lcom/reandroid/arsc/io/BlockReader;)V

    return-void
.end method

.method private readUnknownChunk(Lcom/reandroid/arsc/io/BlockReader;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 148
    new-instance v0, Lcom/reandroid/arsc/chunk/UnknownChunk;

    invoke-direct {v0}, Lcom/reandroid/arsc/chunk/UnknownChunk;-><init>()V

    .line 149
    invoke-virtual {v0, p1}, Lcom/reandroid/arsc/chunk/UnknownChunk;->readBytes(Lcom/reandroid/arsc/io/BlockReader;)V

    .line 150
    iget-object p0, p0, Lcom/reandroid/arsc/container/PackageBody;->mUnknownChunkList:Lcom/reandroid/arsc/container/BlockList;

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/container/BlockList;->add(Lcom/reandroid/arsc/base/Block;)Z

    return-void
.end method


# virtual methods
.method public destroy()V
    .locals 1

    .line 64
    invoke-virtual {p0}, Lcom/reandroid/arsc/container/PackageBody;->getSpecTypePairArray()Lcom/reandroid/arsc/array/SpecTypePairArray;

    move-result-object v0

    invoke-virtual {v0}, Lcom/reandroid/arsc/array/SpecTypePairArray;->clear()V

    .line 65
    invoke-virtual {p0}, Lcom/reandroid/arsc/container/PackageBody;->getLibraryBlock()Lcom/reandroid/arsc/chunk/LibraryBlock;

    move-result-object v0

    invoke-virtual {v0}, Lcom/reandroid/arsc/chunk/LibraryBlock;->getLibraryInfoArray()Lcom/reandroid/arsc/array/LibraryInfoArray;

    move-result-object v0

    invoke-virtual {v0}, Lcom/reandroid/arsc/array/LibraryInfoArray;->clear()V

    .line 66
    invoke-virtual {p0}, Lcom/reandroid/arsc/container/PackageBody;->getStagedAliasList()Lcom/reandroid/arsc/list/StagedAliasList;

    move-result-object v0

    invoke-virtual {v0}, Lcom/reandroid/arsc/list/StagedAliasList;->clearChildes()V

    .line 67
    invoke-virtual {p0}, Lcom/reandroid/arsc/container/PackageBody;->getOverlayableList()Lcom/reandroid/arsc/list/OverlayableList;

    move-result-object v0

    invoke-virtual {v0}, Lcom/reandroid/arsc/list/OverlayableList;->clearChildes()V

    .line 68
    invoke-virtual {p0}, Lcom/reandroid/arsc/container/PackageBody;->getUnknownChunkList()Lcom/reandroid/arsc/container/BlockList;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/arsc/container/BlockList;->clearChildes()V

    return-void
.end method

.method public getLibraryBlock()Lcom/reandroid/arsc/chunk/LibraryBlock;
    .locals 0

    .line 77
    iget-object p0, p0, Lcom/reandroid/arsc/container/PackageBody;->mLibraryBlock:Lcom/reandroid/arsc/chunk/LibraryBlock;

    return-object p0
.end method

.method public getOverlayableList()Lcom/reandroid/arsc/list/OverlayableList;
    .locals 0

    .line 71
    iget-object p0, p0, Lcom/reandroid/arsc/container/PackageBody;->mOverlayableList:Lcom/reandroid/arsc/list/OverlayableList;

    return-object p0
.end method

.method public getSpecTypePairArray()Lcom/reandroid/arsc/array/SpecTypePairArray;
    .locals 0

    .line 80
    iget-object p0, p0, Lcom/reandroid/arsc/container/PackageBody;->mSpecTypePairArray:Lcom/reandroid/arsc/array/SpecTypePairArray;

    return-object p0
.end method

.method public getStagedAliasList()Lcom/reandroid/arsc/list/StagedAliasList;
    .locals 0

    .line 74
    iget-object p0, p0, Lcom/reandroid/arsc/container/PackageBody;->mStagedAliasList:Lcom/reandroid/arsc/list/StagedAliasList;

    return-object p0
.end method

.method public getUnknownChunkList()Lcom/reandroid/arsc/container/BlockList;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/reandroid/arsc/container/BlockList<",
            "Lcom/reandroid/arsc/chunk/UnknownChunk;",
            ">;"
        }
    .end annotation

    .line 83
    iget-object p0, p0, Lcom/reandroid/arsc/container/PackageBody;->mUnknownChunkList:Lcom/reandroid/arsc/container/BlockList;

    return-object p0
.end method

.method public isEmpty()Z
    .locals 1

    .line 56
    invoke-virtual {p0}, Lcom/reandroid/arsc/container/PackageBody;->getSpecTypePairArray()Lcom/reandroid/arsc/array/SpecTypePairArray;

    move-result-object v0

    invoke-virtual {v0}, Lcom/reandroid/arsc/array/SpecTypePairArray;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 57
    invoke-virtual {p0}, Lcom/reandroid/arsc/container/PackageBody;->getLibraryBlock()Lcom/reandroid/arsc/chunk/LibraryBlock;

    move-result-object v0

    invoke-virtual {v0}, Lcom/reandroid/arsc/chunk/LibraryBlock;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 58
    invoke-virtual {p0}, Lcom/reandroid/arsc/container/PackageBody;->getStagedAliasList()Lcom/reandroid/arsc/list/StagedAliasList;

    move-result-object v0

    invoke-virtual {v0}, Lcom/reandroid/arsc/list/StagedAliasList;->size()I

    move-result v0

    if-nez v0, :cond_0

    .line 59
    invoke-virtual {p0}, Lcom/reandroid/arsc/container/PackageBody;->getOverlayableList()Lcom/reandroid/arsc/list/OverlayableList;

    move-result-object v0

    invoke-virtual {v0}, Lcom/reandroid/arsc/list/OverlayableList;->size()I

    move-result v0

    if-nez v0, :cond_0

    .line 60
    invoke-virtual {p0}, Lcom/reandroid/arsc/container/PackageBody;->getUnknownChunkList()Lcom/reandroid/arsc/container/BlockList;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/arsc/container/BlockList;->size()I

    move-result p0

    if-nez p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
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

    .line 90
    invoke-direct {p0, p1}, Lcom/reandroid/arsc/container/PackageBody;->readNextBlock(Lcom/reandroid/arsc/io/BlockReader;)Z

    move-result v0

    goto :goto_0

    :cond_0
    return-void
.end method
