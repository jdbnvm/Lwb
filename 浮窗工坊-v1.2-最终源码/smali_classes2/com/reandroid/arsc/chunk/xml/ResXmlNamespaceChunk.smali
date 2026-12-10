.class abstract Lcom/reandroid/arsc/chunk/xml/ResXmlNamespaceChunk;
.super Lcom/reandroid/arsc/chunk/xml/BaseXmlChunk;
.source "ResXmlNamespaceChunk.java"

# interfaces
.implements Lcom/reandroid/arsc/chunk/xml/ResXmlNamespace;


# direct methods
.method constructor <init>(Lcom/reandroid/arsc/chunk/ChunkType;)V
    .locals 1

    const/4 v0, 0x0

    .line 24
    invoke-direct {p0, p1, v0}, Lcom/reandroid/arsc/chunk/xml/BaseXmlChunk;-><init>(Lcom/reandroid/arsc/chunk/ChunkType;I)V

    return-void
.end method


# virtual methods
.method public getPrefix()Ljava/lang/String;
    .locals 1

    .line 47
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlNamespaceChunk;->getPrefixReference()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlNamespaceChunk;->getString(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getPrefixReference()I
    .locals 0

    .line 85
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlNamespaceChunk;->getNamespaceReference()I

    move-result p0

    return p0
.end method

.method public getUri()Ljava/lang/String;
    .locals 1

    .line 29
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlNamespaceChunk;->getUriReference()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlNamespaceChunk;->getString(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getUriReference()I
    .locals 0

    .line 72
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlNamespaceChunk;->getStringReference()I

    move-result p0

    return p0
.end method

.method public isRemoved()Z
    .locals 0

    .line 95
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlNamespaceChunk;->getParent()Lcom/reandroid/arsc/base/Block;

    move-result-object p0

    if-nez p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public isUnused()Z
    .locals 0

    .line 99
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlNamespaceChunk;->isRemoved()Z

    move-result p0

    return p0
.end method

.method onUriReferenceChanged(I)V
    .locals 0

    return-void
.end method

.method public setLineNumber(I)V
    .locals 0

    .line 92
    invoke-super {p0, p1}, Lcom/reandroid/arsc/chunk/xml/BaseXmlChunk;->setLineNumber(I)V

    return-void
.end method

.method public setPrefix(Ljava/lang/String;)V
    .locals 1

    if-nez p1, :cond_0

    .line 53
    sget p1, Lcom/reandroid/arsc/chunk/xml/ResXmlNamespaceChunk;->NULL_REFERENCE:I

    goto :goto_1

    .line 56
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlNamespaceChunk;->getUriReference()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlNamespaceChunk;->getResXmlString(I)Lcom/reandroid/arsc/item/ResXmlString;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 58
    invoke-virtual {v0}, Lcom/reandroid/arsc/item/ResXmlString;->getNamespacePrefix()Lcom/reandroid/arsc/item/ResXmlString;

    move-result-object v0

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    :goto_0
    if-nez v0, :cond_2

    .line 61
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlNamespaceChunk;->getOrCreateString(Ljava/lang/String;)Lcom/reandroid/arsc/item/ResXmlString;

    move-result-object v0

    :cond_2
    if-eqz v0, :cond_3

    .line 66
    invoke-virtual {v0}, Lcom/reandroid/arsc/item/ResXmlString;->getIndex()I

    move-result p1

    .line 68
    :goto_1
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlNamespaceChunk;->setPrefixReference(I)V

    return-void

    .line 64
    :cond_3
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "Null ResXmlString, add to parent element first"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public setPrefixReference(I)V
    .locals 0

    .line 88
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlNamespaceChunk;->setNamespaceReference(I)V

    return-void
.end method

.method public setUri(Ljava/lang/String;)V
    .locals 0

    if-nez p1, :cond_0

    .line 35
    sget p1, Lcom/reandroid/arsc/chunk/xml/ResXmlNamespaceChunk;->NULL_REFERENCE:I

    goto :goto_0

    .line 37
    :cond_0
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlNamespaceChunk;->getOrCreateString(Ljava/lang/String;)Lcom/reandroid/arsc/item/ResXmlString;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 41
    invoke-virtual {p1}, Lcom/reandroid/arsc/item/ResXmlString;->getIndex()I

    move-result p1

    .line 43
    :goto_0
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlNamespaceChunk;->setUriReference(I)V

    return-void

    .line 39
    :cond_1
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "Null ResXmlString, add to parent element first"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method setUriReference(I)V
    .locals 1

    .line 75
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlNamespaceChunk;->getUriReference()I

    move-result v0

    .line 76
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlNamespaceChunk;->setStringReference(I)V

    if-eq v0, p1, :cond_0

    .line 78
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlNamespaceChunk;->onUriReferenceChanged(I)V

    :cond_0
    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 103
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "xmlns:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlNamespaceChunk;->getPrefix()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "=\""

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlNamespaceChunk;->getUri()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, "\""

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
