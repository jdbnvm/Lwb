.class public Lcom/reandroid/arsc/header/SpecHeader;
.super Lcom/reandroid/arsc/header/HeaderBlock;


# instance fields
.field private final entryCount:Lcom/reandroid/arsc/item/IntegerItem;

.field private final id:Lcom/reandroid/arsc/item/ByteItem;


# direct methods
.method public constructor <init>()V
    .locals 4

    sget-object v0, Lcom/reandroid/arsc/chunk/ChunkType;->SPEC:Lcom/reandroid/arsc/chunk/ChunkType;

    iget-short v0, v0, Lcom/reandroid/arsc/chunk/ChunkType;->ID:S

    invoke-direct {p0, v0}, Lcom/reandroid/arsc/header/HeaderBlock;-><init>(S)V

    new-instance v0, Lcom/reandroid/arsc/item/ByteItem;

    invoke-direct {v0}, Lcom/reandroid/arsc/item/ByteItem;-><init>()V

    iput-object v0, p0, Lcom/reandroid/arsc/header/SpecHeader;->id:Lcom/reandroid/arsc/item/ByteItem;

    new-instance v1, Lcom/reandroid/arsc/item/ByteItem;

    invoke-direct {v1}, Lcom/reandroid/arsc/item/ByteItem;-><init>()V

    new-instance v2, Lcom/reandroid/arsc/item/ShortItem;

    invoke-direct {v2}, Lcom/reandroid/arsc/item/ShortItem;-><init>()V

    new-instance v3, Lcom/reandroid/arsc/item/IntegerItem;

    invoke-direct {v3}, Lcom/reandroid/arsc/item/IntegerItem;-><init>()V

    iput-object v3, p0, Lcom/reandroid/arsc/header/SpecHeader;->entryCount:Lcom/reandroid/arsc/item/IntegerItem;

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/header/SpecHeader;->addChild(Lcom/reandroid/arsc/base/Block;)V

    invoke-virtual {p0, v1}, Lcom/reandroid/arsc/header/SpecHeader;->addChild(Lcom/reandroid/arsc/base/Block;)V

    invoke-virtual {p0, v2}, Lcom/reandroid/arsc/header/SpecHeader;->addChild(Lcom/reandroid/arsc/base/Block;)V

    invoke-virtual {p0, v3}, Lcom/reandroid/arsc/header/SpecHeader;->addChild(Lcom/reandroid/arsc/base/Block;)V

    return-void
.end method

.method public static read(Lcom/reandroid/arsc/io/BlockReader;)Lcom/reandroid/arsc/header/SpecHeader;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    new-instance v0, Lcom/reandroid/arsc/header/SpecHeader;

    invoke-direct {v0}, Lcom/reandroid/arsc/header/SpecHeader;-><init>()V

    invoke-virtual {p0}, Lcom/reandroid/arsc/io/BlockReader;->available()I

    move-result v1

    invoke-virtual {v0}, Lcom/reandroid/arsc/header/SpecHeader;->countBytes()I

    move-result v2

    if-lt v1, v2, :cond_0

    invoke-virtual {p0}, Lcom/reandroid/arsc/io/BlockReader;->getPosition()I

    move-result v1

    invoke-virtual {v0, p0}, Lcom/reandroid/arsc/header/SpecHeader;->readBytes(Lcom/reandroid/arsc/io/BlockReader;)V

    invoke-virtual {p0, v1}, Lcom/reandroid/arsc/io/BlockReader;->seek(I)V

    return-object v0

    :cond_0
    new-instance v0, Ljava/io/IOException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Too few bytes to read spec header, available = "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/reandroid/arsc/io/BlockReader;->available()I

    move-result p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
.end method


# virtual methods
.method public getEntryCount()Lcom/reandroid/arsc/item/IntegerItem;
    .locals 0

    iget-object p0, p0, Lcom/reandroid/arsc/header/SpecHeader;->entryCount:Lcom/reandroid/arsc/item/IntegerItem;

    return-object p0
.end method

.method public getId()Lcom/reandroid/arsc/item/ByteItem;
    .locals 0

    iget-object p0, p0, Lcom/reandroid/arsc/header/SpecHeader;->id:Lcom/reandroid/arsc/item/ByteItem;

    return-object p0
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    invoke-virtual {p0}, Lcom/reandroid/arsc/header/SpecHeader;->getChunkType()Lcom/reandroid/arsc/chunk/ChunkType;

    move-result-object v0

    sget-object v1, Lcom/reandroid/arsc/chunk/ChunkType;->SPEC:Lcom/reandroid/arsc/chunk/ChunkType;

    if-eq v0, v1, :cond_0

    invoke-super {p0}, Lcom/reandroid/arsc/header/HeaderBlock;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " {id="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Lcom/reandroid/arsc/header/SpecHeader;->getId()Lcom/reandroid/arsc/item/ByteItem;

    move-result-object v1

    invoke-virtual {v1}, Lcom/reandroid/arsc/item/ByteItem;->toHex()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", entryCount="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Lcom/reandroid/arsc/header/SpecHeader;->getEntryCount()Lcom/reandroid/arsc/item/IntegerItem;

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
