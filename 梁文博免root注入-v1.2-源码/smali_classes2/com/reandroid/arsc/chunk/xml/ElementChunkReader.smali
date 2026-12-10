.class Lcom/reandroid/arsc/chunk/xml/ElementChunkReader;
.super Ljava/lang/Object;


# instance fields
.field private final elementChunk:Lcom/reandroid/arsc/chunk/xml/ResXmlElementChunk;

.field private endElementRead:Z

.field private endNamespaceStack:Lcom/reandroid/utils/collection/ArrayCollection;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/utils/collection/ArrayCollection<",
            "Lcom/reandroid/arsc/chunk/xml/ResXmlEndNamespace;",
            ">;"
        }
    .end annotation
.end field

.field private startElementRead:Z


# direct methods
.method public constructor <init>(Lcom/reandroid/arsc/chunk/xml/ResXmlElementChunk;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/reandroid/arsc/chunk/xml/ElementChunkReader;->startElementRead:Z

    iput-boolean v0, p0, Lcom/reandroid/arsc/chunk/xml/ElementChunkReader;->endElementRead:Z

    iput-object p1, p0, Lcom/reandroid/arsc/chunk/xml/ElementChunkReader;->elementChunk:Lcom/reandroid/arsc/chunk/xml/ResXmlElementChunk;

    new-instance p1, Lcom/reandroid/utils/collection/ArrayCollection;

    invoke-direct {p1}, Lcom/reandroid/utils/collection/ArrayCollection;-><init>()V

    iput-object p1, p0, Lcom/reandroid/arsc/chunk/xml/ElementChunkReader;->endNamespaceStack:Lcom/reandroid/utils/collection/ArrayCollection;

    return-void
.end method

.method private getNext(Lcom/reandroid/arsc/header/HeaderBlock;)Lcom/reandroid/arsc/base/Block;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-boolean v0, p0, Lcom/reandroid/arsc/chunk/xml/ElementChunkReader;->startElementRead:Z

    if-nez v0, :cond_0

    invoke-direct {p0, p1}, Lcom/reandroid/arsc/chunk/xml/ElementChunkReader;->onElementNotStarted(Lcom/reandroid/arsc/header/HeaderBlock;)Lcom/reandroid/arsc/base/Block;

    move-result-object p0

    return-object p0

    :cond_0
    iget-boolean v0, p0, Lcom/reandroid/arsc/chunk/xml/ElementChunkReader;->endElementRead:Z

    if-nez v0, :cond_1

    invoke-direct {p0, p1}, Lcom/reandroid/arsc/chunk/xml/ElementChunkReader;->onElementNotEnded(Lcom/reandroid/arsc/header/HeaderBlock;)Lcom/reandroid/arsc/base/Block;

    move-result-object p0

    return-object p0

    :cond_1
    invoke-direct {p0, p1}, Lcom/reandroid/arsc/chunk/xml/ElementChunkReader;->onElementEnded(Lcom/reandroid/arsc/header/HeaderBlock;)Lcom/reandroid/arsc/base/Block;

    move-result-object p0

    return-object p0
.end method

.method private hasEndNamespaceStack()Z
    .locals 0

    iget-object p0, p0, Lcom/reandroid/arsc/chunk/xml/ElementChunkReader;->endNamespaceStack:Lcom/reandroid/utils/collection/ArrayCollection;

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Lcom/reandroid/utils/collection/ArrayCollection;->isEmpty()Z

    move-result p0

    if-nez p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method private newDiscardingChunk()Lcom/reandroid/arsc/base/Block;
    .locals 0

    new-instance p0, Lcom/reandroid/arsc/chunk/UnknownChunk;

    invoke-direct {p0}, Lcom/reandroid/arsc/chunk/UnknownChunk;-><init>()V

    return-object p0
.end method

.method private newNamespace()Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespace;
    .locals 2

    iget-object v0, p0, Lcom/reandroid/arsc/chunk/xml/ElementChunkReader;->elementChunk:Lcom/reandroid/arsc/chunk/xml/ResXmlElementChunk;

    invoke-virtual {v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlElementChunk;->getStartNamespaceList()Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespaceList;

    move-result-object v0

    invoke-virtual {v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespaceList;->createNext()Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespace;

    move-result-object v0

    invoke-virtual {v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespace;->getEnd()Lcom/reandroid/arsc/chunk/xml/ResXmlEndNamespace;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/reandroid/arsc/chunk/xml/ElementChunkReader;->putEndNamespace(Lcom/reandroid/arsc/chunk/xml/ResXmlEndNamespace;)V

    return-object v0
.end method

.method private onElementEnded(Lcom/reandroid/arsc/header/HeaderBlock;)Lcom/reandroid/arsc/base/Block;
    .locals 2

    invoke-direct {p0}, Lcom/reandroid/arsc/chunk/xml/ElementChunkReader;->hasEndNamespaceStack()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return-object v1

    :cond_0
    invoke-virtual {p1}, Lcom/reandroid/arsc/header/HeaderBlock;->getChunkType()Lcom/reandroid/arsc/chunk/ChunkType;

    move-result-object p1

    sget-object v0, Lcom/reandroid/arsc/chunk/ChunkType;->XML_END_NAMESPACE:Lcom/reandroid/arsc/chunk/ChunkType;

    if-ne p1, v0, :cond_1

    invoke-direct {p0}, Lcom/reandroid/arsc/chunk/xml/ElementChunkReader;->pickEndNamespace()Lcom/reandroid/arsc/chunk/xml/ResXmlEndNamespace;

    move-result-object p0

    return-object p0

    :cond_1
    return-object v1
.end method

.method private onElementNotEnded(Lcom/reandroid/arsc/header/HeaderBlock;)Lcom/reandroid/arsc/base/Block;
    .locals 1

    invoke-virtual {p1}, Lcom/reandroid/arsc/header/HeaderBlock;->getChunkType()Lcom/reandroid/arsc/chunk/ChunkType;

    move-result-object p1

    sget-object v0, Lcom/reandroid/arsc/chunk/ChunkType;->XML_END_ELEMENT:Lcom/reandroid/arsc/chunk/ChunkType;

    if-ne p1, v0, :cond_0

    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/reandroid/arsc/chunk/xml/ElementChunkReader;->endElementRead:Z

    iget-object p0, p0, Lcom/reandroid/arsc/chunk/xml/ElementChunkReader;->elementChunk:Lcom/reandroid/arsc/chunk/xml/ResXmlElementChunk;

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlElementChunk;->getEndElement()Lcom/reandroid/arsc/chunk/xml/ResXmlEndElement;

    move-result-object p0

    return-object p0

    :cond_0
    sget-object v0, Lcom/reandroid/arsc/chunk/ChunkType;->XML_END_NAMESPACE:Lcom/reandroid/arsc/chunk/ChunkType;

    if-ne p1, v0, :cond_2

    invoke-direct {p0}, Lcom/reandroid/arsc/chunk/xml/ElementChunkReader;->pickEndNamespace()Lcom/reandroid/arsc/chunk/xml/ResXmlEndNamespace;

    move-result-object p1

    if-nez p1, :cond_1

    invoke-direct {p0}, Lcom/reandroid/arsc/chunk/xml/ElementChunkReader;->newDiscardingChunk()Lcom/reandroid/arsc/base/Block;

    move-result-object p0

    return-object p0

    :cond_1
    return-object p1

    :cond_2
    sget-object v0, Lcom/reandroid/arsc/chunk/ChunkType;->XML_START_ELEMENT:Lcom/reandroid/arsc/chunk/ChunkType;

    if-eq p1, v0, :cond_5

    sget-object v0, Lcom/reandroid/arsc/chunk/ChunkType;->XML_START_NAMESPACE:Lcom/reandroid/arsc/chunk/ChunkType;

    if-eq p1, v0, :cond_5

    sget-object v0, Lcom/reandroid/arsc/chunk/ChunkType;->XML_CDATA:Lcom/reandroid/arsc/chunk/ChunkType;

    if-ne p1, v0, :cond_3

    iget-object p0, p0, Lcom/reandroid/arsc/chunk/xml/ElementChunkReader;->elementChunk:Lcom/reandroid/arsc/chunk/xml/ResXmlElementChunk;

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlElementChunk;->element()Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->newText()Lcom/reandroid/arsc/chunk/xml/ResXmlTextNode;

    move-result-object p0

    return-object p0

    :cond_3
    sget-object v0, Lcom/reandroid/arsc/chunk/ChunkType;->XML:Lcom/reandroid/arsc/chunk/ChunkType;

    iget-object p0, p0, Lcom/reandroid/arsc/chunk/xml/ElementChunkReader;->elementChunk:Lcom/reandroid/arsc/chunk/xml/ResXmlElementChunk;

    if-ne p1, v0, :cond_4

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlElementChunk;->element()Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->newDocument()Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;

    move-result-object p0

    return-object p0

    :cond_4
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlElementChunk;->element()Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->newUnknown()Lcom/reandroid/arsc/chunk/xml/UnknownResXmlNode;

    move-result-object p0

    return-object p0

    :cond_5
    iget-object p0, p0, Lcom/reandroid/arsc/chunk/xml/ElementChunkReader;->elementChunk:Lcom/reandroid/arsc/chunk/xml/ResXmlElementChunk;

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlElementChunk;->element()Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->newElement()Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    move-result-object p0

    return-object p0
.end method

.method private onElementNotStarted(Lcom/reandroid/arsc/header/HeaderBlock;)Lcom/reandroid/arsc/base/Block;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p1}, Lcom/reandroid/arsc/header/HeaderBlock;->getChunkType()Lcom/reandroid/arsc/chunk/ChunkType;

    move-result-object v0

    sget-object v1, Lcom/reandroid/arsc/chunk/ChunkType;->XML_START_ELEMENT:Lcom/reandroid/arsc/chunk/ChunkType;

    const/4 v2, 0x1

    if-ne v0, v1, :cond_0

    iput-boolean v2, p0, Lcom/reandroid/arsc/chunk/xml/ElementChunkReader;->startElementRead:Z

    iget-object p0, p0, Lcom/reandroid/arsc/chunk/xml/ElementChunkReader;->elementChunk:Lcom/reandroid/arsc/chunk/xml/ResXmlElementChunk;

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlElementChunk;->getStartElement()Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement;

    move-result-object p0

    return-object p0

    :cond_0
    sget-object v1, Lcom/reandroid/arsc/chunk/ChunkType;->XML_END_ELEMENT:Lcom/reandroid/arsc/chunk/ChunkType;

    if-eq v0, v1, :cond_5

    sget-object v1, Lcom/reandroid/arsc/chunk/ChunkType;->XML_START_NAMESPACE:Lcom/reandroid/arsc/chunk/ChunkType;

    if-ne v0, v1, :cond_1

    invoke-direct {p0}, Lcom/reandroid/arsc/chunk/xml/ElementChunkReader;->newNamespace()Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespace;

    move-result-object p0

    return-object p0

    :cond_1
    sget-object v1, Lcom/reandroid/arsc/chunk/ChunkType;->XML_END_NAMESPACE:Lcom/reandroid/arsc/chunk/ChunkType;

    if-ne v0, v1, :cond_3

    invoke-direct {p0}, Lcom/reandroid/arsc/chunk/xml/ElementChunkReader;->pickEndNamespace()Lcom/reandroid/arsc/chunk/xml/ResXmlEndNamespace;

    move-result-object p1

    if-nez p1, :cond_2

    iput-boolean v2, p0, Lcom/reandroid/arsc/chunk/xml/ElementChunkReader;->startElementRead:Z

    iput-boolean v2, p0, Lcom/reandroid/arsc/chunk/xml/ElementChunkReader;->endElementRead:Z

    invoke-direct {p0}, Lcom/reandroid/arsc/chunk/xml/ElementChunkReader;->newDiscardingChunk()Lcom/reandroid/arsc/base/Block;

    move-result-object p0

    return-object p0

    :cond_2
    return-object p1

    :cond_3
    sget-object v1, Lcom/reandroid/arsc/chunk/ChunkType;->XML_CDATA:Lcom/reandroid/arsc/chunk/ChunkType;

    if-ne v0, v1, :cond_4

    iget-object p0, p0, Lcom/reandroid/arsc/chunk/xml/ElementChunkReader;->elementChunk:Lcom/reandroid/arsc/chunk/xml/ResXmlElementChunk;

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlElementChunk;->element()Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->getParentNode()Lcom/reandroid/arsc/chunk/xml/ResXmlNodeTree;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlNodeTree;->newText()Lcom/reandroid/arsc/chunk/xml/ResXmlNode;

    move-result-object p0

    return-object p0

    :cond_4
    new-instance p0, Ljava/io/IOException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Unexpected chunk: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_5
    new-instance p0, Ljava/io/IOException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "END element detected before START: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private pickEndNamespace()Lcom/reandroid/arsc/chunk/xml/ResXmlEndNamespace;
    .locals 1

    iget-object p0, p0, Lcom/reandroid/arsc/chunk/xml/ElementChunkReader;->endNamespaceStack:Lcom/reandroid/utils/collection/ArrayCollection;

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Lcom/reandroid/utils/collection/ArrayCollection;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {p0}, Lcom/reandroid/utils/collection/ArrayCollection;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    invoke-virtual {p0, v0}, Lcom/reandroid/utils/collection/ArrayCollection;->remove(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/reandroid/arsc/chunk/xml/ResXmlEndNamespace;

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method private putEndNamespace(Lcom/reandroid/arsc/chunk/xml/ResXmlEndNamespace;)V
    .locals 1

    iget-object v0, p0, Lcom/reandroid/arsc/chunk/xml/ElementChunkReader;->endNamespaceStack:Lcom/reandroid/utils/collection/ArrayCollection;

    if-nez v0, :cond_0

    new-instance v0, Lcom/reandroid/utils/collection/ArrayCollection;

    invoke-direct {v0}, Lcom/reandroid/utils/collection/ArrayCollection;-><init>()V

    iput-object v0, p0, Lcom/reandroid/arsc/chunk/xml/ElementChunkReader;->endNamespaceStack:Lcom/reandroid/utils/collection/ArrayCollection;

    :cond_0
    invoke-virtual {v0, p1}, Lcom/reandroid/utils/collection/ArrayCollection;->add(Ljava/lang/Object;)Z

    return-void
.end method


# virtual methods
.method public read(Lcom/reandroid/arsc/io/BlockReader;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    :goto_0
    invoke-virtual {p1}, Lcom/reandroid/arsc/io/BlockReader;->isAvailable()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p1}, Lcom/reandroid/arsc/io/BlockReader;->readHeaderBlock()Lcom/reandroid/arsc/header/InfoHeader;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/reandroid/arsc/chunk/xml/ElementChunkReader;->getNext(Lcom/reandroid/arsc/header/HeaderBlock;)Lcom/reandroid/arsc/base/Block;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {v0, p1}, Lcom/reandroid/arsc/base/Block;->readBytes(Lcom/reandroid/arsc/io/BlockReader;)V

    goto :goto_0

    :cond_0
    return-void
.end method
