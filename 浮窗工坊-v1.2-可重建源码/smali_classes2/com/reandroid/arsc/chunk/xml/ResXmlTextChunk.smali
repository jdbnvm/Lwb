.class public Lcom/reandroid/arsc/chunk/xml/ResXmlTextChunk;
.super Lcom/reandroid/arsc/chunk/xml/BaseXmlChunk;
.source "ResXmlTextChunk.java"


# instance fields
.field private final mReserved:Lcom/reandroid/arsc/item/IntegerItem;


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 28
    sget-object v0, Lcom/reandroid/arsc/chunk/ChunkType;->XML_CDATA:Lcom/reandroid/arsc/chunk/ChunkType;

    const/4 v1, 0x1

    invoke-direct {p0, v0, v1}, Lcom/reandroid/arsc/chunk/xml/BaseXmlChunk;-><init>(Lcom/reandroid/arsc/chunk/ChunkType;I)V

    .line 29
    new-instance v0, Lcom/reandroid/arsc/item/IntegerItem;

    invoke-direct {v0}, Lcom/reandroid/arsc/item/IntegerItem;-><init>()V

    iput-object v0, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlTextChunk;->mReserved:Lcom/reandroid/arsc/item/IntegerItem;

    .line 30
    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlTextChunk;->addChild(Lcom/reandroid/arsc/base/Block;)V

    const/4 v0, 0x0

    .line 31
    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlTextChunk;->setStringReference(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic getComment()Ljava/lang/String;
    .locals 0

    .line 23
    invoke-super {p0}, Lcom/reandroid/arsc/chunk/xml/BaseXmlChunk;->getComment()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic getCommentReference()I
    .locals 0

    .line 23
    invoke-super {p0}, Lcom/reandroid/arsc/chunk/xml/BaseXmlChunk;->getCommentReference()I

    move-result p0

    return p0
.end method

.method public bridge synthetic getLineNumber()I
    .locals 0

    .line 23
    invoke-super {p0}, Lcom/reandroid/arsc/chunk/xml/BaseXmlChunk;->getLineNumber()I

    move-result p0

    return p0
.end method

.method public bridge synthetic getName()Ljava/lang/String;
    .locals 0

    .line 23
    invoke-super {p0}, Lcom/reandroid/arsc/chunk/xml/BaseXmlChunk;->getName()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic getNodeElement()Lcom/reandroid/arsc/chunk/xml/ResXmlElement;
    .locals 0

    .line 23
    invoke-super {p0}, Lcom/reandroid/arsc/chunk/xml/BaseXmlChunk;->getNodeElement()Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    move-result-object p0

    return-object p0
.end method

.method public getText()Ljava/lang/String;
    .locals 1

    .line 34
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlTextChunk;->getTextReference()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlTextChunk;->getResXmlString(I)Lcom/reandroid/arsc/item/ResXmlString;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 36
    invoke-virtual {p0}, Lcom/reandroid/arsc/item/ResXmlString;->getXml()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public getTextReference()I
    .locals 0

    .line 41
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlTextChunk;->getNamespaceReference()I

    move-result p0

    return p0
.end method

.method public bridge synthetic getUri()Ljava/lang/String;
    .locals 0

    .line 23
    invoke-super {p0}, Lcom/reandroid/arsc/chunk/xml/BaseXmlChunk;->getUri()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public isNull()Z
    .locals 1

    .line 65
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlTextChunk;->getComment()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_0

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlTextChunk;->getText()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 66
    :cond_0
    invoke-super {p0}, Lcom/reandroid/arsc/chunk/xml/BaseXmlChunk;->isNull()Z

    move-result p0

    if-eqz p0, :cond_2

    :cond_1
    const/4 p0, 0x1

    return p0

    :cond_2
    const/4 p0, 0x0

    return p0
.end method

.method protected onPreRefresh()V
    .locals 1

    .line 70
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlTextChunk;->getComment()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlTextChunk;->getText()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_0

    .line 71
    const-string v0, ""

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlTextChunk;->setText(Ljava/lang/String;)V

    .line 73
    :cond_0
    invoke-super {p0}, Lcom/reandroid/arsc/chunk/xml/BaseXmlChunk;->onPreRefresh()V

    return-void
.end method

.method public setComment(Ljava/lang/String;)V
    .locals 0

    .line 57
    invoke-super {p0, p1}, Lcom/reandroid/arsc/chunk/xml/BaseXmlChunk;->setComment(Ljava/lang/String;)V

    if-eqz p1, :cond_0

    .line 58
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlTextChunk;->getText()Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_0

    .line 59
    const-string p1, ""

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlTextChunk;->setText(Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public bridge synthetic setCommentReference(I)V
    .locals 0

    .line 23
    invoke-super {p0, p1}, Lcom/reandroid/arsc/chunk/xml/BaseXmlChunk;->setCommentReference(I)V

    return-void
.end method

.method public bridge synthetic setLineNumber(I)V
    .locals 0

    .line 23
    invoke-super {p0, p1}, Lcom/reandroid/arsc/chunk/xml/BaseXmlChunk;->setLineNumber(I)V

    return-void
.end method

.method public setText(Ljava/lang/String;)V
    .locals 1

    .line 47
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlTextChunk;->getStringPool()Lcom/reandroid/arsc/pool/ResXmlStringPool;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    .line 51
    :cond_0
    invoke-virtual {v0, p1}, Lcom/reandroid/arsc/pool/ResXmlStringPool;->getOrCreate(Ljava/lang/String;)Lcom/reandroid/arsc/item/ResXmlString;

    move-result-object p1

    .line 52
    invoke-virtual {p1}, Lcom/reandroid/arsc/item/ResXmlString;->getIndex()I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlTextChunk;->setTextReference(I)V

    return-void
.end method

.method public setTextReference(I)V
    .locals 0

    .line 44
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlTextChunk;->setNamespaceReference(I)V

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 1

    .line 78
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlTextChunk;->getText()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    return-object v0

    .line 82
    :cond_0
    invoke-super {p0}, Lcom/reandroid/arsc/chunk/xml/BaseXmlChunk;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
