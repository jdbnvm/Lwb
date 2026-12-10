.class public Lcom/reandroid/arsc/chunk/xml/ResXmlEndElement;
.super Lcom/reandroid/arsc/chunk/xml/BaseXmlChunk;
.source "ResXmlEndElement.java"


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 23
    sget-object v0, Lcom/reandroid/arsc/chunk/ChunkType;->XML_END_ELEMENT:Lcom/reandroid/arsc/chunk/ChunkType;

    const/4 v1, 0x0

    invoke-direct {p0, v0, v1}, Lcom/reandroid/arsc/chunk/xml/BaseXmlChunk;-><init>(Lcom/reandroid/arsc/chunk/ChunkType;I)V

    return-void
.end method

.method private getStartElement()Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement;
    .locals 1

    .line 42
    const-class v0, Lcom/reandroid/arsc/chunk/xml/ResXmlElementChunk;

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlEndElement;->getParentInstance(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/reandroid/arsc/chunk/xml/ResXmlElementChunk;

    if-eqz p0, :cond_0

    .line 44
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlElementChunk;->getStartElement()Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method private syncWithStartElement()V
    .locals 2

    .line 33
    invoke-direct {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlEndElement;->getStartElement()Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    .line 37
    :cond_0
    invoke-virtual {v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement;->getStringReference()I

    move-result v1

    invoke-virtual {p0, v1}, Lcom/reandroid/arsc/chunk/xml/ResXmlEndElement;->setStringReference(I)V

    .line 38
    invoke-virtual {v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement;->getNamespaceReference()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlEndElement;->setNamespaceReference(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic getComment()Ljava/lang/String;
    .locals 0

    .line 20
    invoke-super {p0}, Lcom/reandroid/arsc/chunk/xml/BaseXmlChunk;->getComment()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic getCommentReference()I
    .locals 0

    .line 20
    invoke-super {p0}, Lcom/reandroid/arsc/chunk/xml/BaseXmlChunk;->getCommentReference()I

    move-result p0

    return p0
.end method

.method public bridge synthetic getLineNumber()I
    .locals 0

    .line 20
    invoke-super {p0}, Lcom/reandroid/arsc/chunk/xml/BaseXmlChunk;->getLineNumber()I

    move-result p0

    return p0
.end method

.method public getName()Ljava/lang/String;
    .locals 0

    .line 51
    invoke-super {p0}, Lcom/reandroid/arsc/chunk/xml/BaseXmlChunk;->getName()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic getNodeElement()Lcom/reandroid/arsc/chunk/xml/ResXmlElement;
    .locals 0

    .line 20
    invoke-super {p0}, Lcom/reandroid/arsc/chunk/xml/BaseXmlChunk;->getNodeElement()Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic getUri()Ljava/lang/String;
    .locals 0

    .line 20
    invoke-super {p0}, Lcom/reandroid/arsc/chunk/xml/BaseXmlChunk;->getUri()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method protected onPreRefresh()V
    .locals 0

    .line 28
    invoke-super {p0}, Lcom/reandroid/arsc/chunk/xml/BaseXmlChunk;->onPreRefresh()V

    .line 29
    invoke-direct {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlEndElement;->syncWithStartElement()V

    return-void
.end method

.method public bridge synthetic setComment(Ljava/lang/String;)V
    .locals 0

    .line 20
    invoke-super {p0, p1}, Lcom/reandroid/arsc/chunk/xml/BaseXmlChunk;->setComment(Ljava/lang/String;)V

    return-void
.end method

.method public bridge synthetic setCommentReference(I)V
    .locals 0

    .line 20
    invoke-super {p0, p1}, Lcom/reandroid/arsc/chunk/xml/BaseXmlChunk;->setCommentReference(I)V

    return-void
.end method

.method public bridge synthetic setLineNumber(I)V
    .locals 0

    .line 20
    invoke-super {p0, p1}, Lcom/reandroid/arsc/chunk/xml/BaseXmlChunk;->setLineNumber(I)V

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 56
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "</"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlEndElement;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, ">"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
