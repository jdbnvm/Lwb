.class public Lcom/reandroid/arsc/chunk/xml/ResXmlElementChunk;
.super Lcom/reandroid/arsc/container/FixedBlockContainer;


# instance fields
.field private final mEndElement:Lcom/reandroid/arsc/chunk/xml/ResXmlEndElement;

.field private final mEndNamespaceList:Lcom/reandroid/arsc/chunk/xml/ResXmlChunkList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/arsc/chunk/xml/ResXmlChunkList<",
            "Lcom/reandroid/arsc/chunk/xml/ResXmlEndNamespace;",
            ">;"
        }
    .end annotation
.end field

.field private final mNodeList:Lcom/reandroid/arsc/chunk/xml/ResXmlNodeList;

.field private final mStartElement:Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement;

.field private final mStartNamespaceList:Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespaceList;


# direct methods
.method public constructor <init>()V
    .locals 6

    const/4 v0, 0x5

    invoke-direct {p0, v0}, Lcom/reandroid/arsc/container/FixedBlockContainer;-><init>(I)V

    new-instance v0, Lcom/reandroid/arsc/chunk/xml/ResXmlChunkList;

    invoke-direct {v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlChunkList;-><init>()V

    new-instance v1, Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespaceList;

    invoke-direct {v1, v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespaceList;-><init>(Lcom/reandroid/arsc/container/BlockList;)V

    iput-object v1, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlElementChunk;->mStartNamespaceList:Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespaceList;

    new-instance v2, Lcom/reandroid/arsc/chunk/xml/ResXmlEndElement;

    invoke-direct {v2}, Lcom/reandroid/arsc/chunk/xml/ResXmlEndElement;-><init>()V

    new-instance v3, Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement;

    invoke-direct {v3, v2}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement;-><init>(Lcom/reandroid/arsc/chunk/xml/ResXmlEndElement;)V

    iput-object v3, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlElementChunk;->mStartElement:Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement;

    new-instance v4, Lcom/reandroid/arsc/chunk/xml/ResXmlNodeList;

    invoke-direct {v4}, Lcom/reandroid/arsc/chunk/xml/ResXmlNodeList;-><init>()V

    iput-object v4, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlElementChunk;->mNodeList:Lcom/reandroid/arsc/chunk/xml/ResXmlNodeList;

    iput-object v2, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlElementChunk;->mEndElement:Lcom/reandroid/arsc/chunk/xml/ResXmlEndElement;

    iput-object v0, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlElementChunk;->mEndNamespaceList:Lcom/reandroid/arsc/chunk/xml/ResXmlChunkList;

    const/4 v5, 0x0

    invoke-virtual {p0, v5, v1}, Lcom/reandroid/arsc/chunk/xml/ResXmlElementChunk;->addChild(ILcom/reandroid/arsc/base/Block;)V

    const/4 v1, 0x1

    invoke-virtual {p0, v1, v3}, Lcom/reandroid/arsc/chunk/xml/ResXmlElementChunk;->addChild(ILcom/reandroid/arsc/base/Block;)V

    const/4 v1, 0x2

    invoke-virtual {p0, v1, v4}, Lcom/reandroid/arsc/chunk/xml/ResXmlElementChunk;->addChild(ILcom/reandroid/arsc/base/Block;)V

    const/4 v1, 0x3

    invoke-virtual {p0, v1, v2}, Lcom/reandroid/arsc/chunk/xml/ResXmlElementChunk;->addChild(ILcom/reandroid/arsc/base/Block;)V

    const/4 v1, 0x4

    invoke-virtual {p0, v1, v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlElementChunk;->addChild(ILcom/reandroid/arsc/base/Block;)V

    return-void
.end method


# virtual methods
.method element()Lcom/reandroid/arsc/chunk/xml/ResXmlElement;
    .locals 1

    const-class v0, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlElementChunk;->getParentInstance(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    return-object p0
.end method

.method getEndElement()Lcom/reandroid/arsc/chunk/xml/ResXmlEndElement;
    .locals 0

    iget-object p0, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlElementChunk;->mEndElement:Lcom/reandroid/arsc/chunk/xml/ResXmlEndElement;

    return-object p0
.end method

.method public getNodeList()Lcom/reandroid/arsc/chunk/xml/ResXmlNodeList;
    .locals 0

    iget-object p0, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlElementChunk;->mNodeList:Lcom/reandroid/arsc/chunk/xml/ResXmlNodeList;

    return-object p0
.end method

.method getStartElement()Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement;
    .locals 0

    iget-object p0, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlElementChunk;->mStartElement:Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement;

    return-object p0
.end method

.method getStartNamespaceList()Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespaceList;
    .locals 0

    iget-object p0, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlElementChunk;->mStartNamespaceList:Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespaceList;

    return-object p0
.end method

.method linkStringReferences()V
    .locals 0

    iget-object p0, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlElementChunk;->mStartElement:Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement;

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement;->linkStringReferences()V

    return-void
.end method

.method onPreRemove()V
    .locals 1

    iget-object v0, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlElementChunk;->mStartNamespaceList:Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespaceList;

    invoke-virtual {v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespaceList;->clear()V

    iget-object v0, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlElementChunk;->mEndNamespaceList:Lcom/reandroid/arsc/chunk/xml/ResXmlChunkList;

    invoke-virtual {v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlChunkList;->clearChildes()V

    iget-object p0, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlElementChunk;->mStartElement:Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement;

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement;->onPreRemove()V

    return-void
.end method

.method public onReadBytes(Lcom/reandroid/arsc/io/BlockReader;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    new-instance v0, Lcom/reandroid/arsc/chunk/xml/ElementChunkReader;

    invoke-direct {v0, p0}, Lcom/reandroid/arsc/chunk/xml/ElementChunkReader;-><init>(Lcom/reandroid/arsc/chunk/xml/ResXmlElementChunk;)V

    invoke-virtual {v0, p1}, Lcom/reandroid/arsc/chunk/xml/ElementChunkReader;->read(Lcom/reandroid/arsc/io/BlockReader;)V

    return-void
.end method

.method public setName(Ljava/lang/String;)V
    .locals 2

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlElementChunk;->getStartElement()Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement;

    move-result-object v0

    if-nez p1, :cond_0

    const/4 p0, 0x0

    invoke-virtual {v0, p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement;->setName(Ljava/lang/String;)V

    return-void

    :cond_0
    invoke-static {p1}, Lcom/reandroid/xml/XMLUtil;->splitPrefix(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {p1}, Lcom/reandroid/xml/XMLUtil;->splitName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement;->setName(Ljava/lang/String;)V

    if-eqz v1, :cond_1

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlElementChunk;->element()Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    move-result-object p0

    invoke-virtual {p0, v1}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->getOrCreateNamespaceForPrefix(Ljava/lang/String;)Lcom/reandroid/arsc/chunk/xml/ResXmlNamespace;

    move-result-object p0

    if-eqz p0, :cond_1

    invoke-interface {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlNamespace;->getUriReference()I

    move-result p0

    invoke-virtual {v0, p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement;->setNamespaceReference(I)V

    :cond_1
    return-void
.end method
