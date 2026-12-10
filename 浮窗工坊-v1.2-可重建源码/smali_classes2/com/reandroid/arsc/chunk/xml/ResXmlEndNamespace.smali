.class public Lcom/reandroid/arsc/chunk/xml/ResXmlEndNamespace;
.super Lcom/reandroid/arsc/chunk/xml/ResXmlNamespaceChunk;
.source "ResXmlEndNamespace.java"

# interfaces
.implements Ljava/lang/Comparable;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/reandroid/arsc/chunk/xml/ResXmlNamespaceChunk;",
        "Ljava/lang/Comparable<",
        "Lcom/reandroid/arsc/chunk/xml/ResXmlEndNamespace;",
        ">;"
    }
.end annotation


# instance fields
.field private mStartNamespace:Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespace;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 31
    sget-object v0, Lcom/reandroid/arsc/chunk/ChunkType;->XML_END_NAMESPACE:Lcom/reandroid/arsc/chunk/ChunkType;

    invoke-direct {p0, v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlNamespaceChunk;-><init>(Lcom/reandroid/arsc/chunk/ChunkType;)V

    return-void
.end method


# virtual methods
.method public compareTo(Lcom/reandroid/arsc/chunk/xml/ResXmlEndNamespace;)I
    .locals 0

    if-ne p1, p0, :cond_0

    const/4 p0, 0x0

    return p0

    .line 67
    :cond_0
    invoke-virtual {p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlEndNamespace;->getStartIndex()I

    move-result p1

    .line 68
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlEndNamespace;->getStartIndex()I

    move-result p0

    .line 66
    invoke-static {p1, p0}, Lcom/reandroid/utils/CompareUtil;->compareUnsigned(II)I

    move-result p0

    return p0
.end method

.method public bridge synthetic compareTo(Ljava/lang/Object;)I
    .locals 0

    .line 25
    check-cast p1, Lcom/reandroid/arsc/chunk/xml/ResXmlEndNamespace;

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlEndNamespace;->compareTo(Lcom/reandroid/arsc/chunk/xml/ResXmlEndNamespace;)I

    move-result p0

    return p0
.end method

.method public bridge synthetic getComment()Ljava/lang/String;
    .locals 0

    .line 25
    invoke-super {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlNamespaceChunk;->getComment()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic getCommentReference()I
    .locals 0

    .line 25
    invoke-super {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlNamespaceChunk;->getCommentReference()I

    move-result p0

    return p0
.end method

.method public bridge synthetic getLineNumber()I
    .locals 0

    .line 25
    invoke-super {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlNamespaceChunk;->getLineNumber()I

    move-result p0

    return p0
.end method

.method public bridge synthetic getName()Ljava/lang/String;
    .locals 0

    .line 25
    invoke-super {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlNamespaceChunk;->getName()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic getNodeElement()Lcom/reandroid/arsc/chunk/xml/ResXmlElement;
    .locals 0

    .line 25
    invoke-super {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlNamespaceChunk;->getNodeElement()Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic getPrefix()Ljava/lang/String;
    .locals 0

    .line 25
    invoke-super {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlNamespaceChunk;->getPrefix()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic getPrefixReference()I
    .locals 0

    .line 25
    invoke-super {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlNamespaceChunk;->getPrefixReference()I

    move-result p0

    return p0
.end method

.method public getStart()Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespace;
    .locals 0

    .line 35
    iget-object p0, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlEndNamespace;->mStartNamespace:Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespace;

    return-object p0
.end method

.method getStartIndex()I
    .locals 0

    .line 57
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlEndNamespace;->getStart()Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespace;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespace;->getIndex()I

    move-result p0

    return p0
.end method

.method public bridge synthetic getUri()Ljava/lang/String;
    .locals 0

    .line 25
    invoke-super {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlNamespaceChunk;->getUri()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic getUriReference()I
    .locals 0

    .line 25
    invoke-super {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlNamespaceChunk;->getUriReference()I

    move-result p0

    return p0
.end method

.method public bridge synthetic isRemoved()Z
    .locals 0

    .line 25
    invoke-super {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlNamespaceChunk;->isRemoved()Z

    move-result p0

    return p0
.end method

.method public bridge synthetic isUnused()Z
    .locals 0

    .line 25
    invoke-super {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlNamespaceChunk;->isUnused()Z

    move-result p0

    return p0
.end method

.method public onReadBytes(Lcom/reandroid/arsc/io/BlockReader;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 48
    invoke-virtual {p1}, Lcom/reandroid/arsc/io/BlockReader;->readHeaderBlock()Lcom/reandroid/arsc/header/InfoHeader;

    move-result-object v0

    .line 49
    invoke-virtual {v0}, Lcom/reandroid/arsc/header/HeaderBlock;->getChunkSize()I

    move-result v0

    const/16 v1, 0x8

    if-ge v0, v1, :cond_0

    .line 50
    invoke-super {p0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlNamespaceChunk;->onReadChildes(Lcom/reandroid/arsc/io/BlockReader;)V

    return-void

    .line 52
    :cond_0
    invoke-super {p0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlNamespaceChunk;->onReadBytes(Lcom/reandroid/arsc/io/BlockReader;)V

    return-void
.end method

.method public bridge synthetic setComment(Ljava/lang/String;)V
    .locals 0

    .line 25
    invoke-super {p0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlNamespaceChunk;->setComment(Ljava/lang/String;)V

    return-void
.end method

.method public bridge synthetic setCommentReference(I)V
    .locals 0

    .line 25
    invoke-super {p0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlNamespaceChunk;->setCommentReference(I)V

    return-void
.end method

.method public bridge synthetic setLineNumber(I)V
    .locals 0

    .line 25
    invoke-super {p0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlNamespaceChunk;->setLineNumber(I)V

    return-void
.end method

.method public bridge synthetic setPrefix(Ljava/lang/String;)V
    .locals 0

    .line 25
    invoke-super {p0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlNamespaceChunk;->setPrefix(Ljava/lang/String;)V

    return-void
.end method

.method public bridge synthetic setPrefixReference(I)V
    .locals 0

    .line 25
    invoke-super {p0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlNamespaceChunk;->setPrefixReference(I)V

    return-void
.end method

.method setStart(Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespace;)V
    .locals 2

    .line 39
    invoke-virtual {p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespace;->getEnd()Lcom/reandroid/arsc/chunk/xml/ResXmlEndNamespace;

    move-result-object v0

    if-ne v0, p0, :cond_0

    .line 43
    iput-object p1, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlEndNamespace;->mStartNamespace:Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespace;

    return-void

    .line 40
    :cond_0
    new-instance p0, Ljava/lang/IllegalArgumentException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Invalid start namespace: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public bridge synthetic setUri(Ljava/lang/String;)V
    .locals 0

    .line 25
    invoke-super {p0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlNamespaceChunk;->setUri(Ljava/lang/String;)V

    return-void
.end method

.method public bridge synthetic toString()Ljava/lang/String;
    .locals 0

    .line 25
    invoke-super {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlNamespaceChunk;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
