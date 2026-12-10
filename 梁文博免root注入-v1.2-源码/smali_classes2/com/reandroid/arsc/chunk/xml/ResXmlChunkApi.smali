.class public Lcom/reandroid/arsc/chunk/xml/ResXmlChunkApi;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/reandroid/arsc/base/BlockRefresh;


# instance fields
.field private final chunk:Lcom/reandroid/arsc/chunk/xml/BaseXmlChunk;


# direct methods
.method public constructor <init>(Lcom/reandroid/arsc/chunk/Chunk;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/arsc/chunk/Chunk<",
            "Lcom/reandroid/arsc/header/XmlNodeHeader;",
            ">;)V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    check-cast p1, Lcom/reandroid/arsc/chunk/xml/BaseXmlChunk;

    iput-object p1, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlChunkApi;->chunk:Lcom/reandroid/arsc/chunk/xml/BaseXmlChunk;

    return-void
.end method


# virtual methods
.method public countBytes()I
    .locals 0

    iget-object p0, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlChunkApi;->chunk:Lcom/reandroid/arsc/chunk/xml/BaseXmlChunk;

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/BaseXmlChunk;->countBytes()I

    move-result p0

    return p0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 2

    if-ne p0, p1, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    if-eqz p1, :cond_1

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    if-ne v0, v1, :cond_1

    check-cast p1, Lcom/reandroid/arsc/chunk/xml/ResXmlChunkApi;

    iget-object p0, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlChunkApi;->chunk:Lcom/reandroid/arsc/chunk/xml/BaseXmlChunk;

    iget-object p1, p1, Lcom/reandroid/arsc/chunk/xml/ResXmlChunkApi;->chunk:Lcom/reandroid/arsc/chunk/xml/BaseXmlChunk;

    invoke-static {p0, p1}, Lcom/reandroid/utils/ObjectsUtil;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    return p0

    :cond_1
    const/4 p0, 0x0

    return p0
.end method

.method public getBytes()[B
    .locals 0

    iget-object p0, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlChunkApi;->chunk:Lcom/reandroid/arsc/chunk/xml/BaseXmlChunk;

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/BaseXmlChunk;->getBytes()[B

    move-result-object p0

    return-object p0
.end method

.method public getChunk()Lcom/reandroid/arsc/chunk/Chunk;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/reandroid/arsc/chunk/Chunk<",
            "Lcom/reandroid/arsc/header/XmlNodeHeader;",
            ">;"
        }
    .end annotation

    iget-object p0, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlChunkApi;->chunk:Lcom/reandroid/arsc/chunk/xml/BaseXmlChunk;

    return-object p0
.end method

.method public getComment()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlChunkApi;->chunk:Lcom/reandroid/arsc/chunk/xml/BaseXmlChunk;

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/BaseXmlChunk;->getComment()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getCommentReference()I
    .locals 0

    iget-object p0, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlChunkApi;->chunk:Lcom/reandroid/arsc/chunk/xml/BaseXmlChunk;

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/BaseXmlChunk;->getCommentReference()I

    move-result p0

    return p0
.end method

.method public getHeader()Lcom/reandroid/arsc/header/XmlNodeHeader;
    .locals 0

    iget-object p0, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlChunkApi;->chunk:Lcom/reandroid/arsc/chunk/xml/BaseXmlChunk;

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/BaseXmlChunk;->getHeaderBlock()Lcom/reandroid/arsc/header/HeaderBlock;

    move-result-object p0

    check-cast p0, Lcom/reandroid/arsc/header/XmlNodeHeader;

    return-object p0
.end method

.method public getIndex()I
    .locals 0

    iget-object p0, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlChunkApi;->chunk:Lcom/reandroid/arsc/chunk/xml/BaseXmlChunk;

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/BaseXmlChunk;->getIndex()I

    move-result p0

    return p0
.end method

.method public getLineNumber()I
    .locals 0

    iget-object p0, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlChunkApi;->chunk:Lcom/reandroid/arsc/chunk/xml/BaseXmlChunk;

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/BaseXmlChunk;->getLineNumber()I

    move-result p0

    return p0
.end method

.method public getName()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlChunkApi;->chunk:Lcom/reandroid/arsc/chunk/xml/BaseXmlChunk;

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/BaseXmlChunk;->getName()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getNamespace()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlChunkApi;->chunk:Lcom/reandroid/arsc/chunk/xml/BaseXmlChunk;

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlChunkApi;->getNamespaceReference()I

    move-result p0

    invoke-virtual {v0, p0}, Lcom/reandroid/arsc/chunk/xml/BaseXmlChunk;->getString(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getNamespaceReference()I
    .locals 0

    iget-object p0, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlChunkApi;->chunk:Lcom/reandroid/arsc/chunk/xml/BaseXmlChunk;

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/BaseXmlChunk;->getNamespaceReference()I

    move-result p0

    return p0
.end method

.method public getParent()Lcom/reandroid/arsc/base/Block;
    .locals 0

    iget-object p0, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlChunkApi;->chunk:Lcom/reandroid/arsc/chunk/xml/BaseXmlChunk;

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/BaseXmlChunk;->getParent()Lcom/reandroid/arsc/base/Block;

    move-result-object p0

    return-object p0
.end method

.method public getParent(Ljava/lang/Class;)Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/lang/Class<",
            "TT;>;)TT;"
        }
    .end annotation

    iget-object p0, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlChunkApi;->chunk:Lcom/reandroid/arsc/chunk/xml/BaseXmlChunk;

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/chunk/xml/BaseXmlChunk;->getParent(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public getParentInstance(Ljava/lang/Class;)Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/lang/Class<",
            "TT;>;)TT;"
        }
    .end annotation

    iget-object p0, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlChunkApi;->chunk:Lcom/reandroid/arsc/chunk/xml/BaseXmlChunk;

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/chunk/xml/BaseXmlChunk;->getParentInstance(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public getString()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlChunkApi;->chunk:Lcom/reandroid/arsc/chunk/xml/BaseXmlChunk;

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlChunkApi;->getStringReference()I

    move-result p0

    invoke-virtual {v0, p0}, Lcom/reandroid/arsc/chunk/xml/BaseXmlChunk;->getString(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getStringReference()I
    .locals 0

    iget-object p0, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlChunkApi;->chunk:Lcom/reandroid/arsc/chunk/xml/BaseXmlChunk;

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/BaseXmlChunk;->getStringReference()I

    move-result p0

    return p0
.end method

.method public hashCode()I
    .locals 0

    iget-object p0, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlChunkApi;->chunk:Lcom/reandroid/arsc/chunk/xml/BaseXmlChunk;

    invoke-static {p0}, Lcom/reandroid/utils/ObjectsUtil;->hash(Ljava/lang/Object;)I

    move-result p0

    return p0
.end method

.method public readBytes(Lcom/reandroid/arsc/io/BlockReader;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object p0, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlChunkApi;->chunk:Lcom/reandroid/arsc/chunk/xml/BaseXmlChunk;

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/chunk/xml/BaseXmlChunk;->readBytes(Lcom/reandroid/arsc/io/BlockReader;)V

    return-void
.end method

.method public refresh()V
    .locals 0

    iget-object p0, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlChunkApi;->chunk:Lcom/reandroid/arsc/chunk/xml/BaseXmlChunk;

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/BaseXmlChunk;->refresh()V

    return-void
.end method

.method public setComment(Ljava/lang/String;)V
    .locals 0

    iget-object p0, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlChunkApi;->chunk:Lcom/reandroid/arsc/chunk/xml/BaseXmlChunk;

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/chunk/xml/BaseXmlChunk;->setComment(Ljava/lang/String;)V

    return-void
.end method

.method public setCommentReference(I)V
    .locals 0

    iget-object p0, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlChunkApi;->chunk:Lcom/reandroid/arsc/chunk/xml/BaseXmlChunk;

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/chunk/xml/BaseXmlChunk;->setCommentReference(I)V

    return-void
.end method

.method public setIndex(I)V
    .locals 0

    iget-object p0, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlChunkApi;->chunk:Lcom/reandroid/arsc/chunk/xml/BaseXmlChunk;

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/chunk/xml/BaseXmlChunk;->setIndex(I)V

    return-void
.end method

.method public setLineNumber(I)V
    .locals 0

    iget-object p0, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlChunkApi;->chunk:Lcom/reandroid/arsc/chunk/xml/BaseXmlChunk;

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/chunk/xml/BaseXmlChunk;->setLineNumber(I)V

    return-void
.end method

.method public setName(Ljava/lang/String;)V
    .locals 0

    iget-object p0, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlChunkApi;->chunk:Lcom/reandroid/arsc/chunk/xml/BaseXmlChunk;

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/chunk/xml/BaseXmlChunk;->setString(Ljava/lang/String;)V

    return-void
.end method

.method public setNamespace(Ljava/lang/String;)V
    .locals 1

    iget-object v0, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlChunkApi;->chunk:Lcom/reandroid/arsc/chunk/xml/BaseXmlChunk;

    invoke-virtual {v0, p1}, Lcom/reandroid/arsc/chunk/xml/BaseXmlChunk;->getOrCreateStringReference(Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlChunkApi;->setNamespaceReference(I)V

    return-void
.end method

.method public setNamespaceReference(I)V
    .locals 0

    iget-object p0, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlChunkApi;->chunk:Lcom/reandroid/arsc/chunk/xml/BaseXmlChunk;

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/chunk/xml/BaseXmlChunk;->setNamespaceReference(I)V

    return-void
.end method

.method public setParent(Lcom/reandroid/arsc/base/Block;)V
    .locals 0

    iget-object p0, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlChunkApi;->chunk:Lcom/reandroid/arsc/chunk/xml/BaseXmlChunk;

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/chunk/xml/BaseXmlChunk;->setParent(Lcom/reandroid/arsc/base/Block;)V

    return-void
.end method

.method public setString(Ljava/lang/String;)V
    .locals 0

    iget-object p0, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlChunkApi;->chunk:Lcom/reandroid/arsc/chunk/xml/BaseXmlChunk;

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/chunk/xml/BaseXmlChunk;->setString(Ljava/lang/String;)V

    return-void
.end method

.method public setStringReference(I)V
    .locals 0

    iget-object p0, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlChunkApi;->chunk:Lcom/reandroid/arsc/chunk/xml/BaseXmlChunk;

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/chunk/xml/BaseXmlChunk;->setStringReference(I)V

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlChunkApi;->chunk:Lcom/reandroid/arsc/chunk/xml/BaseXmlChunk;

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/BaseXmlChunk;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public writeBytes(Ljava/io/OutputStream;)I
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object p0, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlChunkApi;->chunk:Lcom/reandroid/arsc/chunk/xml/BaseXmlChunk;

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/chunk/xml/BaseXmlChunk;->writeBytes(Ljava/io/OutputStream;)I

    move-result p0

    return p0
.end method
