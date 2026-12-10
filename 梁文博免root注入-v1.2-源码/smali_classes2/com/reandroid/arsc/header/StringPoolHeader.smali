.class public Lcom/reandroid/arsc/header/StringPoolHeader;
.super Lcom/reandroid/arsc/header/HeaderBlock;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/reandroid/arsc/header/StringPoolHeader$EncodingChangedListener;
    }
.end annotation


# instance fields
.field private final countStrings:Lcom/reandroid/arsc/item/IntegerItem;

.field private final countStyles:Lcom/reandroid/arsc/item/IntegerItem;

.field private encodingChangedListener:Lcom/reandroid/arsc/header/StringPoolHeader$EncodingChangedListener;

.field private final flagExtra:Lcom/reandroid/arsc/item/ShortItem;

.field private final flagSorted:Lcom/reandroid/arsc/item/ByteItem;

.field private final flagUtf8:Lcom/reandroid/arsc/item/ByteItem;

.field private final startStrings:Lcom/reandroid/arsc/item/IntegerItem;

.field private final startStyles:Lcom/reandroid/arsc/item/IntegerItem;


# direct methods
.method public constructor <init>()V
    .locals 7

    sget-object v0, Lcom/reandroid/arsc/chunk/ChunkType;->STRING:Lcom/reandroid/arsc/chunk/ChunkType;

    iget-short v0, v0, Lcom/reandroid/arsc/chunk/ChunkType;->ID:S

    invoke-direct {p0, v0}, Lcom/reandroid/arsc/header/HeaderBlock;-><init>(S)V

    new-instance v0, Lcom/reandroid/arsc/item/IntegerItem;

    invoke-direct {v0}, Lcom/reandroid/arsc/item/IntegerItem;-><init>()V

    iput-object v0, p0, Lcom/reandroid/arsc/header/StringPoolHeader;->countStrings:Lcom/reandroid/arsc/item/IntegerItem;

    new-instance v1, Lcom/reandroid/arsc/item/IntegerItem;

    invoke-direct {v1}, Lcom/reandroid/arsc/item/IntegerItem;-><init>()V

    iput-object v1, p0, Lcom/reandroid/arsc/header/StringPoolHeader;->countStyles:Lcom/reandroid/arsc/item/IntegerItem;

    new-instance v2, Lcom/reandroid/arsc/item/ByteItem;

    invoke-direct {v2}, Lcom/reandroid/arsc/item/ByteItem;-><init>()V

    iput-object v2, p0, Lcom/reandroid/arsc/header/StringPoolHeader;->flagSorted:Lcom/reandroid/arsc/item/ByteItem;

    new-instance v3, Lcom/reandroid/arsc/item/ByteItem;

    invoke-direct {v3}, Lcom/reandroid/arsc/item/ByteItem;-><init>()V

    iput-object v3, p0, Lcom/reandroid/arsc/header/StringPoolHeader;->flagUtf8:Lcom/reandroid/arsc/item/ByteItem;

    new-instance v4, Lcom/reandroid/arsc/item/ShortItem;

    invoke-direct {v4}, Lcom/reandroid/arsc/item/ShortItem;-><init>()V

    iput-object v4, p0, Lcom/reandroid/arsc/header/StringPoolHeader;->flagExtra:Lcom/reandroid/arsc/item/ShortItem;

    new-instance v5, Lcom/reandroid/arsc/item/IntegerItem;

    invoke-direct {v5}, Lcom/reandroid/arsc/item/IntegerItem;-><init>()V

    iput-object v5, p0, Lcom/reandroid/arsc/header/StringPoolHeader;->startStrings:Lcom/reandroid/arsc/item/IntegerItem;

    new-instance v6, Lcom/reandroid/arsc/item/IntegerItem;

    invoke-direct {v6}, Lcom/reandroid/arsc/item/IntegerItem;-><init>()V

    iput-object v6, p0, Lcom/reandroid/arsc/header/StringPoolHeader;->startStyles:Lcom/reandroid/arsc/item/IntegerItem;

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/header/StringPoolHeader;->addChild(Lcom/reandroid/arsc/base/Block;)V

    invoke-virtual {p0, v1}, Lcom/reandroid/arsc/header/StringPoolHeader;->addChild(Lcom/reandroid/arsc/base/Block;)V

    invoke-virtual {p0, v2}, Lcom/reandroid/arsc/header/StringPoolHeader;->addChild(Lcom/reandroid/arsc/base/Block;)V

    invoke-virtual {p0, v3}, Lcom/reandroid/arsc/header/StringPoolHeader;->addChild(Lcom/reandroid/arsc/base/Block;)V

    invoke-virtual {p0, v4}, Lcom/reandroid/arsc/header/StringPoolHeader;->addChild(Lcom/reandroid/arsc/base/Block;)V

    invoke-virtual {p0, v5}, Lcom/reandroid/arsc/header/StringPoolHeader;->addChild(Lcom/reandroid/arsc/base/Block;)V

    invoke-virtual {p0, v6}, Lcom/reandroid/arsc/header/StringPoolHeader;->addChild(Lcom/reandroid/arsc/base/Block;)V

    return-void
.end method


# virtual methods
.method public getCountStrings()Lcom/reandroid/arsc/item/IntegerItem;
    .locals 0

    iget-object p0, p0, Lcom/reandroid/arsc/header/StringPoolHeader;->countStrings:Lcom/reandroid/arsc/item/IntegerItem;

    return-object p0
.end method

.method public getCountStyles()Lcom/reandroid/arsc/item/IntegerItem;
    .locals 0

    iget-object p0, p0, Lcom/reandroid/arsc/header/StringPoolHeader;->countStyles:Lcom/reandroid/arsc/item/IntegerItem;

    return-object p0
.end method

.method public getFlagExtra()Lcom/reandroid/arsc/item/ShortItem;
    .locals 0

    iget-object p0, p0, Lcom/reandroid/arsc/header/StringPoolHeader;->flagExtra:Lcom/reandroid/arsc/item/ShortItem;

    return-object p0
.end method

.method public getFlagSorted()Lcom/reandroid/arsc/item/ByteItem;
    .locals 0

    iget-object p0, p0, Lcom/reandroid/arsc/header/StringPoolHeader;->flagSorted:Lcom/reandroid/arsc/item/ByteItem;

    return-object p0
.end method

.method public getFlagUtf8()Lcom/reandroid/arsc/item/ByteItem;
    .locals 0

    iget-object p0, p0, Lcom/reandroid/arsc/header/StringPoolHeader;->flagUtf8:Lcom/reandroid/arsc/item/ByteItem;

    return-object p0
.end method

.method public getStartStrings()Lcom/reandroid/arsc/item/IntegerItem;
    .locals 0

    iget-object p0, p0, Lcom/reandroid/arsc/header/StringPoolHeader;->startStrings:Lcom/reandroid/arsc/item/IntegerItem;

    return-object p0
.end method

.method public getStartStyles()Lcom/reandroid/arsc/item/IntegerItem;
    .locals 0

    iget-object p0, p0, Lcom/reandroid/arsc/header/StringPoolHeader;->startStyles:Lcom/reandroid/arsc/item/IntegerItem;

    return-object p0
.end method

.method public isSorted()Z
    .locals 1

    invoke-virtual {p0}, Lcom/reandroid/arsc/header/StringPoolHeader;->getFlagSorted()Lcom/reandroid/arsc/item/ByteItem;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/arsc/item/ByteItem;->getByte()B

    move-result p0

    const/4 v0, 0x1

    and-int/2addr p0, v0

    if-eqz p0, :cond_0

    return v0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public isUtf8()Z
    .locals 1

    invoke-virtual {p0}, Lcom/reandroid/arsc/header/StringPoolHeader;->getFlagUtf8()Lcom/reandroid/arsc/item/ByteItem;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/arsc/item/ByteItem;->getByte()B

    move-result p0

    const/4 v0, 0x1

    and-int/2addr p0, v0

    if-eqz p0, :cond_0

    return v0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public setEncodingChangedListener(Lcom/reandroid/arsc/header/StringPoolHeader$EncodingChangedListener;)V
    .locals 0

    iput-object p1, p0, Lcom/reandroid/arsc/header/StringPoolHeader;->encodingChangedListener:Lcom/reandroid/arsc/header/StringPoolHeader$EncodingChangedListener;

    return-void
.end method

.method public setSorted(Z)V
    .locals 0

    invoke-virtual {p0}, Lcom/reandroid/arsc/header/StringPoolHeader;->getFlagSorted()Lcom/reandroid/arsc/item/ByteItem;

    move-result-object p0

    int-to-byte p1, p1

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/item/ByteItem;->set(B)V

    return-void
.end method

.method public setUtf8(Z)V
    .locals 1

    invoke-virtual {p0}, Lcom/reandroid/arsc/header/StringPoolHeader;->isUtf8()Z

    move-result v0

    if-eq v0, p1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/header/StringPoolHeader;->setUtf8Flag(Z)V

    if-eqz v0, :cond_1

    iget-object p0, p0, Lcom/reandroid/arsc/header/StringPoolHeader;->encodingChangedListener:Lcom/reandroid/arsc/header/StringPoolHeader$EncodingChangedListener;

    if-eqz p0, :cond_1

    invoke-interface {p0, p1}, Lcom/reandroid/arsc/header/StringPoolHeader$EncodingChangedListener;->onEncodingChanged(Z)V

    :cond_1
    return-void
.end method

.method public setUtf8Flag(Z)V
    .locals 0

    invoke-virtual {p0}, Lcom/reandroid/arsc/header/StringPoolHeader;->getFlagUtf8()Lcom/reandroid/arsc/item/ByteItem;

    move-result-object p0

    int-to-byte p1, p1

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/item/ByteItem;->set(B)V

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    invoke-virtual {p0}, Lcom/reandroid/arsc/header/StringPoolHeader;->getChunkType()Lcom/reandroid/arsc/chunk/ChunkType;

    move-result-object v0

    sget-object v1, Lcom/reandroid/arsc/chunk/ChunkType;->STRING:Lcom/reandroid/arsc/chunk/ChunkType;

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

    const-string v1, " {strings="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Lcom/reandroid/arsc/header/StringPoolHeader;->getCountStrings()Lcom/reandroid/arsc/item/IntegerItem;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", styles="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Lcom/reandroid/arsc/header/StringPoolHeader;->getCountStyles()Lcom/reandroid/arsc/item/IntegerItem;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", utf8="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Lcom/reandroid/arsc/header/StringPoolHeader;->isUtf8()Z

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", sorted="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Lcom/reandroid/arsc/header/StringPoolHeader;->isSorted()Z

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", flagExtra="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Lcom/reandroid/arsc/header/StringPoolHeader;->getFlagExtra()Lcom/reandroid/arsc/item/ShortItem;

    move-result-object v1

    invoke-virtual {v1}, Lcom/reandroid/arsc/item/ShortItem;->toHex()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", offset-strings="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Lcom/reandroid/arsc/header/StringPoolHeader;->getStartStrings()Lcom/reandroid/arsc/item/IntegerItem;

    move-result-object v1

    invoke-virtual {v1}, Lcom/reandroid/arsc/item/IntegerItem;->get()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", offset-styles="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Lcom/reandroid/arsc/header/StringPoolHeader;->getStartStyles()Lcom/reandroid/arsc/item/IntegerItem;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/arsc/item/IntegerItem;->get()I

    move-result p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const/16 v0, 0x7d

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
