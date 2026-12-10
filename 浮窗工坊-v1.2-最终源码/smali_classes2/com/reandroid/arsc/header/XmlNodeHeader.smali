.class public Lcom/reandroid/arsc/header/XmlNodeHeader;
.super Lcom/reandroid/arsc/header/HeaderBlock;
.source "XmlNodeHeader.java"


# instance fields
.field private final chunkType:Lcom/reandroid/arsc/chunk/ChunkType;

.field private final commentReference:Lcom/reandroid/arsc/item/IntegerItem;

.field private final lineNumber:Lcom/reandroid/arsc/item/IntegerItem;


# direct methods
.method public constructor <init>(Lcom/reandroid/arsc/chunk/ChunkType;)V
    .locals 2

    .line 26
    iget-short v0, p1, Lcom/reandroid/arsc/chunk/ChunkType;->ID:S

    invoke-direct {p0, v0}, Lcom/reandroid/arsc/header/HeaderBlock;-><init>(S)V

    .line 27
    iput-object p1, p0, Lcom/reandroid/arsc/header/XmlNodeHeader;->chunkType:Lcom/reandroid/arsc/chunk/ChunkType;

    .line 28
    new-instance p1, Lcom/reandroid/arsc/item/IntegerItem;

    invoke-direct {p1}, Lcom/reandroid/arsc/item/IntegerItem;-><init>()V

    iput-object p1, p0, Lcom/reandroid/arsc/header/XmlNodeHeader;->lineNumber:Lcom/reandroid/arsc/item/IntegerItem;

    .line 29
    new-instance v0, Lcom/reandroid/arsc/item/IntegerItem;

    const/4 v1, -0x1

    invoke-direct {v0, v1}, Lcom/reandroid/arsc/item/IntegerItem;-><init>(I)V

    iput-object v0, p0, Lcom/reandroid/arsc/header/XmlNodeHeader;->commentReference:Lcom/reandroid/arsc/item/IntegerItem;

    .line 31
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/header/XmlNodeHeader;->addChild(Lcom/reandroid/arsc/base/Block;)V

    .line 32
    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/header/XmlNodeHeader;->addChild(Lcom/reandroid/arsc/base/Block;)V

    return-void
.end method


# virtual methods
.method public getCommentReference()Lcom/reandroid/arsc/item/IntegerItem;
    .locals 0

    .line 38
    iget-object p0, p0, Lcom/reandroid/arsc/header/XmlNodeHeader;->commentReference:Lcom/reandroid/arsc/item/IntegerItem;

    return-object p0
.end method

.method public getLineNumber()Lcom/reandroid/arsc/item/IntegerItem;
    .locals 0

    .line 35
    iget-object p0, p0, Lcom/reandroid/arsc/header/XmlNodeHeader;->lineNumber:Lcom/reandroid/arsc/item/IntegerItem;

    return-object p0
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 42
    invoke-virtual {p0}, Lcom/reandroid/arsc/header/XmlNodeHeader;->getChunkType()Lcom/reandroid/arsc/chunk/ChunkType;

    move-result-object v0

    iget-object v1, p0, Lcom/reandroid/arsc/header/XmlNodeHeader;->chunkType:Lcom/reandroid/arsc/chunk/ChunkType;

    if-eq v0, v1, :cond_0

    .line 43
    invoke-super {p0}, Lcom/reandroid/arsc/header/HeaderBlock;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 45
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " {lineNumber="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 46
    invoke-virtual {p0}, Lcom/reandroid/arsc/header/XmlNodeHeader;->getLineNumber()Lcom/reandroid/arsc/item/IntegerItem;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", commentReference="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 47
    invoke-virtual {p0}, Lcom/reandroid/arsc/header/XmlNodeHeader;->getCommentReference()Lcom/reandroid/arsc/item/IntegerItem;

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
