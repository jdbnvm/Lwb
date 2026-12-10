.class public Lcom/reandroid/arsc/header/OverlayableHeader;
.super Lcom/reandroid/arsc/header/HeaderBlock;


# instance fields
.field private final actor:Lcom/reandroid/arsc/item/FixedLengthString;

.field private final name:Lcom/reandroid/arsc/item/FixedLengthString;


# direct methods
.method public constructor <init>()V
    .locals 3

    sget-object v0, Lcom/reandroid/arsc/chunk/ChunkType;->OVERLAYABLE:Lcom/reandroid/arsc/chunk/ChunkType;

    iget-short v0, v0, Lcom/reandroid/arsc/chunk/ChunkType;->ID:S

    invoke-direct {p0, v0}, Lcom/reandroid/arsc/header/HeaderBlock;-><init>(S)V

    new-instance v0, Lcom/reandroid/arsc/item/FixedLengthString;

    const/16 v1, 0x200

    invoke-direct {v0, v1}, Lcom/reandroid/arsc/item/FixedLengthString;-><init>(I)V

    iput-object v0, p0, Lcom/reandroid/arsc/header/OverlayableHeader;->name:Lcom/reandroid/arsc/item/FixedLengthString;

    new-instance v2, Lcom/reandroid/arsc/item/FixedLengthString;

    invoke-direct {v2, v1}, Lcom/reandroid/arsc/item/FixedLengthString;-><init>(I)V

    iput-object v2, p0, Lcom/reandroid/arsc/header/OverlayableHeader;->actor:Lcom/reandroid/arsc/item/FixedLengthString;

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/header/OverlayableHeader;->addChild(Lcom/reandroid/arsc/base/Block;)V

    invoke-virtual {p0, v2}, Lcom/reandroid/arsc/header/OverlayableHeader;->addChild(Lcom/reandroid/arsc/base/Block;)V

    return-void
.end method


# virtual methods
.method public getActor()Lcom/reandroid/arsc/item/FixedLengthString;
    .locals 0

    iget-object p0, p0, Lcom/reandroid/arsc/header/OverlayableHeader;->actor:Lcom/reandroid/arsc/item/FixedLengthString;

    return-object p0
.end method

.method public getName()Lcom/reandroid/arsc/item/FixedLengthString;
    .locals 0

    iget-object p0, p0, Lcom/reandroid/arsc/header/OverlayableHeader;->name:Lcom/reandroid/arsc/item/FixedLengthString;

    return-object p0
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    invoke-virtual {p0}, Lcom/reandroid/arsc/header/OverlayableHeader;->getChunkType()Lcom/reandroid/arsc/chunk/ChunkType;

    move-result-object v0

    sget-object v1, Lcom/reandroid/arsc/chunk/ChunkType;->OVERLAYABLE:Lcom/reandroid/arsc/chunk/ChunkType;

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

    const-string v1, " {count="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Lcom/reandroid/arsc/header/OverlayableHeader;->getName()Lcom/reandroid/arsc/item/FixedLengthString;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", actor="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Lcom/reandroid/arsc/header/OverlayableHeader;->getActor()Lcom/reandroid/arsc/item/FixedLengthString;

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
