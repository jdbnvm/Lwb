.class public Lcom/reandroid/arsc/header/OverlayablePolicyHeader;
.super Lcom/reandroid/arsc/header/HeaderBlock;
.source "OverlayablePolicyHeader.java"


# instance fields
.field private final entryCount:Lcom/reandroid/arsc/item/IntegerItem;

.field private final flags:Lcom/reandroid/arsc/item/IntegerItem;


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 25
    sget-object v0, Lcom/reandroid/arsc/chunk/ChunkType;->OVERLAYABLE_POLICY:Lcom/reandroid/arsc/chunk/ChunkType;

    iget-short v0, v0, Lcom/reandroid/arsc/chunk/ChunkType;->ID:S

    invoke-direct {p0, v0}, Lcom/reandroid/arsc/header/HeaderBlock;-><init>(S)V

    .line 26
    new-instance v0, Lcom/reandroid/arsc/item/IntegerItem;

    invoke-direct {v0}, Lcom/reandroid/arsc/item/IntegerItem;-><init>()V

    iput-object v0, p0, Lcom/reandroid/arsc/header/OverlayablePolicyHeader;->flags:Lcom/reandroid/arsc/item/IntegerItem;

    .line 27
    new-instance v1, Lcom/reandroid/arsc/item/IntegerItem;

    invoke-direct {v1}, Lcom/reandroid/arsc/item/IntegerItem;-><init>()V

    iput-object v1, p0, Lcom/reandroid/arsc/header/OverlayablePolicyHeader;->entryCount:Lcom/reandroid/arsc/item/IntegerItem;

    .line 29
    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/header/OverlayablePolicyHeader;->addChild(Lcom/reandroid/arsc/base/Block;)V

    .line 30
    invoke-virtual {p0, v1}, Lcom/reandroid/arsc/header/OverlayablePolicyHeader;->addChild(Lcom/reandroid/arsc/base/Block;)V

    return-void
.end method


# virtual methods
.method public getEntryCount()Lcom/reandroid/arsc/item/IntegerItem;
    .locals 0

    .line 36
    iget-object p0, p0, Lcom/reandroid/arsc/header/OverlayablePolicyHeader;->entryCount:Lcom/reandroid/arsc/item/IntegerItem;

    return-object p0
.end method

.method public getFlags()Lcom/reandroid/arsc/item/IntegerItem;
    .locals 0

    .line 33
    iget-object p0, p0, Lcom/reandroid/arsc/header/OverlayablePolicyHeader;->flags:Lcom/reandroid/arsc/item/IntegerItem;

    return-object p0
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 40
    invoke-virtual {p0}, Lcom/reandroid/arsc/header/OverlayablePolicyHeader;->getChunkType()Lcom/reandroid/arsc/chunk/ChunkType;

    move-result-object v0

    sget-object v1, Lcom/reandroid/arsc/chunk/ChunkType;->OVERLAYABLE_POLICY:Lcom/reandroid/arsc/chunk/ChunkType;

    if-eq v0, v1, :cond_0

    .line 41
    invoke-super {p0}, Lcom/reandroid/arsc/header/HeaderBlock;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 43
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " {flags="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 44
    invoke-virtual {p0}, Lcom/reandroid/arsc/header/OverlayablePolicyHeader;->getFlags()Lcom/reandroid/arsc/item/IntegerItem;

    move-result-object v1

    invoke-virtual {v1}, Lcom/reandroid/arsc/item/IntegerItem;->toHex()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", entryCount="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 45
    invoke-virtual {p0}, Lcom/reandroid/arsc/header/OverlayablePolicyHeader;->getEntryCount()Lcom/reandroid/arsc/item/IntegerItem;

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
