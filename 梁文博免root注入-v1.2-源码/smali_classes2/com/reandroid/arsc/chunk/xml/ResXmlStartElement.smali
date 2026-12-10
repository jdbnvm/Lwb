.class public Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement;
.super Lcom/reandroid/arsc/chunk/xml/BaseXmlChunk;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement$UnknownBytes;
    }
.end annotation


# static fields
.field private static final ATTRIBUTES_DEFAULT_START:S = 0x14s

.field private static final ATTRIBUTES_UNIT_SIZE:S = 0x14s


# instance fields
.field private final attributesOffset:Lcom/reandroid/arsc/item/IntegerReference;

.field private final firstPlaceHolder2:Lcom/reandroid/arsc/container/SingleBlockContainer;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/arsc/container/SingleBlockContainer<",
            "Lcom/reandroid/arsc/base/Block;",
            ">;"
        }
    .end annotation
.end field

.field private final mAttributeArray:Lcom/reandroid/arsc/chunk/xml/ResXmlAttributeArray;

.field private final mAttributeCount:Lcom/reandroid/arsc/item/ShortItem;

.field private final mAttributeStart:Lcom/reandroid/arsc/item/ShortItem;

.field private final mAttributeUnitSize:Lcom/reandroid/arsc/item/IntegerReference;

.field private final mClassAttributePosition:Lcom/reandroid/arsc/chunk/xml/ResXmlAttributePosition;

.field private final mIdAttributePosition:Lcom/reandroid/arsc/chunk/xml/ResXmlAttributePosition;

.field private final mResXmlEndElement:Lcom/reandroid/arsc/chunk/xml/ResXmlEndElement;

.field private final mStyleAttributePosition:Lcom/reandroid/arsc/chunk/xml/ResXmlAttributePosition;

.field private final unknownBytes:Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement$UnknownBytes;


# direct methods
.method public constructor <init>(Lcom/reandroid/arsc/chunk/xml/ResXmlEndElement;)V
    .locals 9

    sget-object v0, Lcom/reandroid/arsc/chunk/ChunkType;->XML_START_ELEMENT:Lcom/reandroid/arsc/chunk/ChunkType;

    const/4 v1, 0x0

    const/16 v2, 0x9

    invoke-direct {p0, v0, v1, v2}, Lcom/reandroid/arsc/chunk/xml/BaseXmlChunk;-><init>(Lcom/reandroid/arsc/chunk/ChunkType;Lcom/reandroid/arsc/container/SingleBlockContainer;I)V

    iput-object p1, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement;->mResXmlEndElement:Lcom/reandroid/arsc/chunk/xml/ResXmlEndElement;

    new-instance p1, Lcom/reandroid/arsc/item/ShortItem;

    const/16 v0, 0x14

    invoke-direct {p1, v0}, Lcom/reandroid/arsc/item/ShortItem;-><init>(S)V

    iput-object p1, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement;->mAttributeStart:Lcom/reandroid/arsc/item/ShortItem;

    new-instance v1, Lcom/reandroid/arsc/item/ShortItem;

    invoke-direct {v1, v0}, Lcom/reandroid/arsc/item/ShortItem;-><init>(S)V

    new-instance v0, Lcom/reandroid/arsc/item/ShortItem;

    invoke-direct {v0}, Lcom/reandroid/arsc/item/ShortItem;-><init>()V

    iput-object v0, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement;->mAttributeCount:Lcom/reandroid/arsc/item/ShortItem;

    new-instance v2, Lcom/reandroid/arsc/chunk/xml/ResXmlAttributePosition;

    sget v3, Lcom/reandroid/arsc/chunk/xml/ResXmlAttributePosition;->TYPE_ID:I

    invoke-direct {v2, v3}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttributePosition;-><init>(I)V

    iput-object v2, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement;->mIdAttributePosition:Lcom/reandroid/arsc/chunk/xml/ResXmlAttributePosition;

    new-instance v3, Lcom/reandroid/arsc/chunk/xml/ResXmlAttributePosition;

    sget v4, Lcom/reandroid/arsc/chunk/xml/ResXmlAttributePosition;->TYPE_CLASS:I

    invoke-direct {v3, v4}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttributePosition;-><init>(I)V

    iput-object v3, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement;->mClassAttributePosition:Lcom/reandroid/arsc/chunk/xml/ResXmlAttributePosition;

    new-instance v4, Lcom/reandroid/arsc/chunk/xml/ResXmlAttributePosition;

    sget v5, Lcom/reandroid/arsc/chunk/xml/ResXmlAttributePosition;->TYPE_STYLE:I

    invoke-direct {v4, v5}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttributePosition;-><init>(I)V

    iput-object v4, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement;->mStyleAttributePosition:Lcom/reandroid/arsc/chunk/xml/ResXmlAttributePosition;

    new-instance v5, Lcom/reandroid/arsc/container/SingleBlockContainer;

    invoke-direct {v5}, Lcom/reandroid/arsc/container/SingleBlockContainer;-><init>()V

    iput-object v5, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement;->firstPlaceHolder2:Lcom/reandroid/arsc/container/SingleBlockContainer;

    new-instance v6, Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement$1;

    invoke-direct {v6, p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement$1;-><init>(Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement;)V

    iput-object v6, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement;->attributesOffset:Lcom/reandroid/arsc/item/IntegerReference;

    new-instance v6, Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement$UnknownBytes;

    invoke-direct {v6, p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement$UnknownBytes;-><init>(Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement;)V

    iput-object v6, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement;->unknownBytes:Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement$UnknownBytes;

    new-instance v7, Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement$2;

    invoke-direct {v7, p0, v1}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement$2;-><init>(Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement;Lcom/reandroid/arsc/item/ShortItem;)V

    iput-object v7, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement;->mAttributeUnitSize:Lcom/reandroid/arsc/item/IntegerReference;

    new-instance v8, Lcom/reandroid/arsc/chunk/xml/ResXmlAttributeArray;

    invoke-direct {v8, v7, v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttributeArray;-><init>(Lcom/reandroid/arsc/item/IntegerReference;Lcom/reandroid/arsc/item/IntegerReference;)V

    iput-object v8, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement;->mAttributeArray:Lcom/reandroid/arsc/chunk/xml/ResXmlAttributeArray;

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement;->addChild(Lcom/reandroid/arsc/base/Block;)V

    invoke-virtual {p0, v1}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement;->addChild(Lcom/reandroid/arsc/base/Block;)V

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement;->addChild(Lcom/reandroid/arsc/base/Block;)V

    invoke-virtual {p0, v2}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement;->addChild(Lcom/reandroid/arsc/base/Block;)V

    invoke-virtual {p0, v3}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement;->addChild(Lcom/reandroid/arsc/base/Block;)V

    invoke-virtual {p0, v4}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement;->addChild(Lcom/reandroid/arsc/base/Block;)V

    invoke-virtual {p0, v5}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement;->addChild(Lcom/reandroid/arsc/base/Block;)V

    invoke-virtual {p0, v6}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement;->addChild(Lcom/reandroid/arsc/base/Block;)V

    invoke-virtual {p0, v8}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement;->addChild(Lcom/reandroid/arsc/base/Block;)V

    return-void
.end method


# virtual methods
.method fixClassStyleAttributeNames()V
    .locals 1

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement;->getClassAttributePosition()Lcom/reandroid/arsc/chunk/xml/ResXmlAttributePosition;

    move-result-object v0

    invoke-virtual {v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttributePosition;->fixName()V

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement;->getStyleAttributePosition()Lcom/reandroid/arsc/chunk/xml/ResXmlAttributePosition;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttributePosition;->fixName()V

    return-void
.end method

.method getAttributeCount()Lcom/reandroid/arsc/item/IntegerReference;
    .locals 0

    iget-object p0, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement;->mAttributeCount:Lcom/reandroid/arsc/item/ShortItem;

    return-object p0
.end method

.method getAttributeStart()Lcom/reandroid/arsc/item/IntegerReference;
    .locals 0

    iget-object p0, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement;->mAttributeStart:Lcom/reandroid/arsc/item/ShortItem;

    return-object p0
.end method

.method getAttributeUnitSize()Lcom/reandroid/arsc/item/IntegerReference;
    .locals 0

    iget-object p0, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement;->mAttributeUnitSize:Lcom/reandroid/arsc/item/IntegerReference;

    return-object p0
.end method

.method public getAttributesOffset()Lcom/reandroid/arsc/item/IntegerReference;
    .locals 0

    iget-object p0, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement;->attributesOffset:Lcom/reandroid/arsc/item/IntegerReference;

    return-object p0
.end method

.method getClassAttributePosition()Lcom/reandroid/arsc/chunk/xml/ResXmlAttributePosition;
    .locals 0

    iget-object p0, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement;->mClassAttributePosition:Lcom/reandroid/arsc/chunk/xml/ResXmlAttributePosition;

    return-object p0
.end method

.method public bridge synthetic getComment()Ljava/lang/String;
    .locals 0

    invoke-super {p0}, Lcom/reandroid/arsc/chunk/xml/BaseXmlChunk;->getComment()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic getCommentReference()I
    .locals 0

    invoke-super {p0}, Lcom/reandroid/arsc/chunk/xml/BaseXmlChunk;->getCommentReference()I

    move-result p0

    return p0
.end method

.method public getFirstPlaceHolder()Lcom/reandroid/arsc/container/SingleBlockContainer;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/reandroid/arsc/container/SingleBlockContainer<",
            "Lcom/reandroid/arsc/base/Block;",
            ">;"
        }
    .end annotation

    iget-object p0, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement;->firstPlaceHolder2:Lcom/reandroid/arsc/container/SingleBlockContainer;

    return-object p0
.end method

.method getIdAttributePosition()Lcom/reandroid/arsc/chunk/xml/ResXmlAttributePosition;
    .locals 0

    iget-object p0, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement;->mIdAttributePosition:Lcom/reandroid/arsc/chunk/xml/ResXmlAttributePosition;

    return-object p0
.end method

.method public bridge synthetic getLineNumber()I
    .locals 0

    invoke-super {p0}, Lcom/reandroid/arsc/chunk/xml/BaseXmlChunk;->getLineNumber()I

    move-result p0

    return p0
.end method

.method public bridge synthetic getName()Ljava/lang/String;
    .locals 0

    invoke-super {p0}, Lcom/reandroid/arsc/chunk/xml/BaseXmlChunk;->getName()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getName(Z)Ljava/lang/String;
    .locals 1

    invoke-super {p0}, Lcom/reandroid/arsc/chunk/xml/BaseXmlChunk;->getName()Ljava/lang/String;

    move-result-object v0

    if-eqz p1, :cond_0

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement;->getPrefix()Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_0

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, ":"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_0
    return-object v0
.end method

.method public bridge synthetic getNodeElement()Lcom/reandroid/arsc/chunk/xml/ResXmlElement;
    .locals 0

    invoke-super {p0}, Lcom/reandroid/arsc/chunk/xml/BaseXmlChunk;->getNodeElement()Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    move-result-object p0

    return-object p0
.end method

.method public getPrefix()Ljava/lang/String;
    .locals 0

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement;->getResXmlStartNamespace()Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespace;

    move-result-object p0

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespace;->getPrefix()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public getResXmlAttributeArray()Lcom/reandroid/arsc/chunk/xml/ResXmlAttributeArray;
    .locals 0

    iget-object p0, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement;->mAttributeArray:Lcom/reandroid/arsc/chunk/xml/ResXmlAttributeArray;

    return-object p0
.end method

.method public getResXmlEndElement()Lcom/reandroid/arsc/chunk/xml/ResXmlEndElement;
    .locals 0

    iget-object p0, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement;->mResXmlEndElement:Lcom/reandroid/arsc/chunk/xml/ResXmlEndElement;

    return-object p0
.end method

.method getResXmlStartNamespace()Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespace;
    .locals 2

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement;->getNamespaceReference()I

    move-result v0

    sget v1, Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement;->NULL_REFERENCE:I

    if-eq v0, v1, :cond_0

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement;->getNodeElement()Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    move-result-object p0

    if-eqz p0, :cond_0

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->getNamespaceForUriReference(I)Lcom/reandroid/arsc/chunk/xml/ResXmlNamespace;

    move-result-object p0

    check-cast p0, Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespace;

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method getStyleAttributePosition()Lcom/reandroid/arsc/chunk/xml/ResXmlAttributePosition;
    .locals 0

    iget-object p0, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement;->mStyleAttributePosition:Lcom/reandroid/arsc/chunk/xml/ResXmlAttributePosition;

    return-object p0
.end method

.method public getUnknownBytes()Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement$UnknownBytes;
    .locals 0

    iget-object p0, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement;->unknownBytes:Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement$UnknownBytes;

    return-object p0
.end method

.method public getUri()Ljava/lang/String;
    .locals 0

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement;->getResXmlStartNamespace()Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespace;

    move-result-object p0

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespace;->getUri()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method linkNamespace()V
    .locals 1

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement;->getResXmlStartNamespace()Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespace;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {v0, p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespace;->addElementReference(Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement;)V

    :cond_0
    return-void
.end method

.method linkStringReferences()V
    .locals 1

    invoke-super {p0}, Lcom/reandroid/arsc/chunk/xml/BaseXmlChunk;->linkStringReferences()V

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement;->getResXmlEndElement()Lcom/reandroid/arsc/chunk/xml/ResXmlEndElement;

    move-result-object v0

    invoke-virtual {v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlEndElement;->linkStringReferences()V

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement;->linkNamespace()V

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement;->getIdAttributePosition()Lcom/reandroid/arsc/chunk/xml/ResXmlAttributePosition;

    move-result-object v0

    invoke-virtual {v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttributePosition;->linkAttribute()V

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement;->getClassAttributePosition()Lcom/reandroid/arsc/chunk/xml/ResXmlAttributePosition;

    move-result-object v0

    invoke-virtual {v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttributePosition;->linkAttribute()V

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement;->getStyleAttributePosition()Lcom/reandroid/arsc/chunk/xml/ResXmlAttributePosition;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttributePosition;->linkAttribute()V

    return-void
.end method

.method protected onChunkRefreshed()V
    .locals 0

    invoke-super {p0}, Lcom/reandroid/arsc/chunk/xml/BaseXmlChunk;->onChunkRefreshed()V

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement;->updateAttributesOffset()V

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement;->refreshAttributePositions()V

    return-void
.end method

.method protected onPreRefresh()V
    .locals 0

    invoke-super {p0}, Lcom/reandroid/arsc/chunk/xml/BaseXmlChunk;->onPreRefresh()V

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement;->getResXmlAttributeArray()Lcom/reandroid/arsc/chunk/xml/ResXmlAttributeArray;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttributeArray;->sort()V

    return-void
.end method

.method onPreRemove()V
    .locals 1

    invoke-super {p0}, Lcom/reandroid/arsc/chunk/xml/BaseXmlChunk;->onPreRemove()V

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement;->unlinkNamespace()V

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement;->getResXmlAttributeArray()Lcom/reandroid/arsc/chunk/xml/ResXmlAttributeArray;

    move-result-object v0

    invoke-virtual {v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttributeArray;->clear()V

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement;->getResXmlEndElement()Lcom/reandroid/arsc/chunk/xml/ResXmlEndElement;

    move-result-object v0

    invoke-virtual {v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlEndElement;->onPreRemove()V

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement;->getIdAttributePosition()Lcom/reandroid/arsc/chunk/xml/ResXmlAttributePosition;

    move-result-object v0

    invoke-virtual {v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttributePosition;->clear()V

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement;->getClassAttributePosition()Lcom/reandroid/arsc/chunk/xml/ResXmlAttributePosition;

    move-result-object v0

    invoke-virtual {v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttributePosition;->clear()V

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement;->getStyleAttributePosition()Lcom/reandroid/arsc/chunk/xml/ResXmlAttributePosition;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttributePosition;->clear()V

    return-void
.end method

.method refreshAttributePositions()V
    .locals 1

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement;->getIdAttributePosition()Lcom/reandroid/arsc/chunk/xml/ResXmlAttributePosition;

    move-result-object v0

    invoke-virtual {v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttributePosition;->refresh()V

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement;->getClassAttributePosition()Lcom/reandroid/arsc/chunk/xml/ResXmlAttributePosition;

    move-result-object v0

    invoke-virtual {v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttributePosition;->refresh()V

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement;->getStyleAttributePosition()Lcom/reandroid/arsc/chunk/xml/ResXmlAttributePosition;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttributePosition;->refresh()V

    return-void
.end method

.method public bridge synthetic setComment(Ljava/lang/String;)V
    .locals 0

    invoke-super {p0, p1}, Lcom/reandroid/arsc/chunk/xml/BaseXmlChunk;->setComment(Ljava/lang/String;)V

    return-void
.end method

.method public bridge synthetic setCommentReference(I)V
    .locals 0

    invoke-super {p0, p1}, Lcom/reandroid/arsc/chunk/xml/BaseXmlChunk;->setCommentReference(I)V

    return-void
.end method

.method public setLineNumber(I)V
    .locals 0

    invoke-super {p0, p1}, Lcom/reandroid/arsc/chunk/xml/BaseXmlChunk;->setLineNumber(I)V

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement;->getResXmlEndElement()Lcom/reandroid/arsc/chunk/xml/ResXmlEndElement;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlEndElement;->setLineNumber(I)V

    return-void
.end method

.method public setName(Ljava/lang/String;)V
    .locals 0

    if-nez p1, :cond_0

    const/4 p1, -0x1

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement;->setStringReference(I)V

    return-void

    :cond_0
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement;->setString(Ljava/lang/String;)V

    return-void
.end method

.method setNamespaceReference(I)V
    .locals 0

    invoke-super {p0, p1}, Lcom/reandroid/arsc/chunk/xml/BaseXmlChunk;->setNamespaceReference(I)V

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement;->getResXmlEndElement()Lcom/reandroid/arsc/chunk/xml/ResXmlEndElement;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlEndElement;->setNamespaceReference(I)V

    return-void
.end method

.method setStringReference(I)V
    .locals 0

    invoke-super {p0, p1}, Lcom/reandroid/arsc/chunk/xml/BaseXmlChunk;->setStringReference(I)V

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement;->getResXmlEndElement()Lcom/reandroid/arsc/chunk/xml/ResXmlEndElement;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlEndElement;->setStringReference(I)V

    return-void
.end method

.method public setTagNamespace(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement;->unlinkNamespace()V

    if-eqz p1, :cond_1

    if-eqz p2, :cond_1

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement;->getNodeElement()Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    invoke-virtual {v0, p1, p2}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->getOrCreateNamespace(Ljava/lang/String;Ljava/lang/String;)Lcom/reandroid/arsc/chunk/xml/ResXmlNamespace;

    move-result-object p1

    invoke-interface {p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlNamespace;->getUriReference()I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement;->setNamespaceReference(I)V

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement;->linkNamespace()V

    return-void

    :cond_1
    const/4 p1, -0x1

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement;->setNamespaceReference(I)V

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement;->getName(Z)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_0

    invoke-super {p0}, Lcom/reandroid/arsc/chunk/xml/BaseXmlChunk;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement;->getResXmlAttributeArray()Lcom/reandroid/arsc/chunk/xml/ResXmlAttributeArray;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttributeArray;->iterator()Ljava/util/Iterator;

    move-result-object p0

    const/16 v1, 0x20

    invoke-static {v1}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    move-result-object v1

    invoke-static {p0, v1}, Lcom/reandroid/utils/StringsUtil;->join(Ljava/util/Iterator;Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method unlinkNamespace()V
    .locals 1

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement;->getResXmlStartNamespace()Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespace;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {v0, p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespace;->removeElementReference(Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement;)V

    :cond_0
    return-void
.end method

.method updateAttributesOffset()V
    .locals 2

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement;->getAttributeCount()Lcom/reandroid/arsc/item/IntegerReference;

    move-result-object v0

    invoke-interface {v0}, Lcom/reandroid/arsc/item/IntegerReference;->get()I

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement;->getAttributesOffset()Lcom/reandroid/arsc/item/IntegerReference;

    move-result-object v0

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement;->getResXmlAttributeArray()Lcom/reandroid/arsc/chunk/xml/ResXmlAttributeArray;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement;->countUpTo(Lcom/reandroid/arsc/base/Block;)I

    move-result p0

    invoke-interface {v0, p0}, Lcom/reandroid/arsc/item/IntegerReference;->set(I)V

    :cond_0
    return-void
.end method
