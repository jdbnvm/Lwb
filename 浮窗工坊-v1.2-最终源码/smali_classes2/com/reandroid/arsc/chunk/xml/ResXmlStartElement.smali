.class public Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement;
.super Lcom/reandroid/arsc/chunk/xml/BaseXmlChunk;
.source "ResXmlStartElement.java"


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

    .line 50
    sget-object v0, Lcom/reandroid/arsc/chunk/ChunkType;->XML_START_ELEMENT:Lcom/reandroid/arsc/chunk/ChunkType;

    const/4 v1, 0x0

    const/16 v2, 0x9

    invoke-direct {p0, v0, v1, v2}, Lcom/reandroid/arsc/chunk/xml/BaseXmlChunk;-><init>(Lcom/reandroid/arsc/chunk/ChunkType;Lcom/reandroid/arsc/container/SingleBlockContainer;I)V

    .line 52
    iput-object p1, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement;->mResXmlEndElement:Lcom/reandroid/arsc/chunk/xml/ResXmlEndElement;

    .line 54
    new-instance p1, Lcom/reandroid/arsc/item/ShortItem;

    const/16 v0, 0x14

    invoke-direct {p1, v0}, Lcom/reandroid/arsc/item/ShortItem;-><init>(S)V

    iput-object p1, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement;->mAttributeStart:Lcom/reandroid/arsc/item/ShortItem;

    .line 55
    new-instance v1, Lcom/reandroid/arsc/item/ShortItem;

    invoke-direct {v1, v0}, Lcom/reandroid/arsc/item/ShortItem;-><init>(S)V

    .line 56
    new-instance v0, Lcom/reandroid/arsc/item/ShortItem;

    invoke-direct {v0}, Lcom/reandroid/arsc/item/ShortItem;-><init>()V

    .line 57
    iput-object v0, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement;->mAttributeCount:Lcom/reandroid/arsc/item/ShortItem;

    .line 59
    new-instance v2, Lcom/reandroid/arsc/chunk/xml/ResXmlAttributePosition;

    sget v3, Lcom/reandroid/arsc/chunk/xml/ResXmlAttributePosition;->TYPE_ID:I

    invoke-direct {v2, v3}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttributePosition;-><init>(I)V

    iput-object v2, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement;->mIdAttributePosition:Lcom/reandroid/arsc/chunk/xml/ResXmlAttributePosition;

    .line 60
    new-instance v3, Lcom/reandroid/arsc/chunk/xml/ResXmlAttributePosition;

    sget v4, Lcom/reandroid/arsc/chunk/xml/ResXmlAttributePosition;->TYPE_CLASS:I

    invoke-direct {v3, v4}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttributePosition;-><init>(I)V

    iput-object v3, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement;->mClassAttributePosition:Lcom/reandroid/arsc/chunk/xml/ResXmlAttributePosition;

    .line 61
    new-instance v4, Lcom/reandroid/arsc/chunk/xml/ResXmlAttributePosition;

    sget v5, Lcom/reandroid/arsc/chunk/xml/ResXmlAttributePosition;->TYPE_STYLE:I

    invoke-direct {v4, v5}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttributePosition;-><init>(I)V

    iput-object v4, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement;->mStyleAttributePosition:Lcom/reandroid/arsc/chunk/xml/ResXmlAttributePosition;

    .line 63
    new-instance v5, Lcom/reandroid/arsc/container/SingleBlockContainer;

    invoke-direct {v5}, Lcom/reandroid/arsc/container/SingleBlockContainer;-><init>()V

    iput-object v5, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement;->firstPlaceHolder2:Lcom/reandroid/arsc/container/SingleBlockContainer;

    .line 65
    new-instance v6, Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement$1;

    invoke-direct {v6, p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement$1;-><init>(Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement;)V

    iput-object v6, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement;->attributesOffset:Lcom/reandroid/arsc/item/IntegerReference;

    .line 85
    new-instance v6, Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement$UnknownBytes;

    invoke-direct {v6, p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement$UnknownBytes;-><init>(Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement;)V

    iput-object v6, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement;->unknownBytes:Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement$UnknownBytes;

    .line 88
    new-instance v7, Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement$2;

    invoke-direct {v7, p0, v1}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement$2;-><init>(Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement;Lcom/reandroid/arsc/item/ShortItem;)V

    .line 114
    iput-object v7, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement;->mAttributeUnitSize:Lcom/reandroid/arsc/item/IntegerReference;

    .line 116
    new-instance v8, Lcom/reandroid/arsc/chunk/xml/ResXmlAttributeArray;

    invoke-direct {v8, v7, v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttributeArray;-><init>(Lcom/reandroid/arsc/item/IntegerReference;Lcom/reandroid/arsc/item/IntegerReference;)V

    iput-object v8, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement;->mAttributeArray:Lcom/reandroid/arsc/chunk/xml/ResXmlAttributeArray;

    .line 118
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement;->addChild(Lcom/reandroid/arsc/base/Block;)V

    .line 119
    invoke-virtual {p0, v1}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement;->addChild(Lcom/reandroid/arsc/base/Block;)V

    .line 120
    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement;->addChild(Lcom/reandroid/arsc/base/Block;)V

    .line 121
    invoke-virtual {p0, v2}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement;->addChild(Lcom/reandroid/arsc/base/Block;)V

    .line 122
    invoke-virtual {p0, v3}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement;->addChild(Lcom/reandroid/arsc/base/Block;)V

    .line 123
    invoke-virtual {p0, v4}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement;->addChild(Lcom/reandroid/arsc/base/Block;)V

    .line 124
    invoke-virtual {p0, v5}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement;->addChild(Lcom/reandroid/arsc/base/Block;)V

    .line 125
    invoke-virtual {p0, v6}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement;->addChild(Lcom/reandroid/arsc/base/Block;)V

    .line 126
    invoke-virtual {p0, v8}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement;->addChild(Lcom/reandroid/arsc/base/Block;)V

    return-void
.end method


# virtual methods
.method fixClassStyleAttributeNames()V
    .locals 1

    .line 302
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement;->getClassAttributePosition()Lcom/reandroid/arsc/chunk/xml/ResXmlAttributePosition;

    move-result-object v0

    invoke-virtual {v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttributePosition;->fixName()V

    .line 303
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement;->getStyleAttributePosition()Lcom/reandroid/arsc/chunk/xml/ResXmlAttributePosition;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttributePosition;->fixName()V

    return-void
.end method

.method getAttributeCount()Lcom/reandroid/arsc/item/IntegerReference;
    .locals 0

    .line 133
    iget-object p0, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement;->mAttributeCount:Lcom/reandroid/arsc/item/ShortItem;

    return-object p0
.end method

.method getAttributeStart()Lcom/reandroid/arsc/item/IntegerReference;
    .locals 0

    .line 130
    iget-object p0, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement;->mAttributeStart:Lcom/reandroid/arsc/item/ShortItem;

    return-object p0
.end method

.method getAttributeUnitSize()Lcom/reandroid/arsc/item/IntegerReference;
    .locals 0

    .line 136
    iget-object p0, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement;->mAttributeUnitSize:Lcom/reandroid/arsc/item/IntegerReference;

    return-object p0
.end method

.method public getAttributesOffset()Lcom/reandroid/arsc/item/IntegerReference;
    .locals 0

    .line 151
    iget-object p0, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement;->attributesOffset:Lcom/reandroid/arsc/item/IntegerReference;

    return-object p0
.end method

.method getClassAttributePosition()Lcom/reandroid/arsc/chunk/xml/ResXmlAttributePosition;
    .locals 0

    .line 143
    iget-object p0, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement;->mClassAttributePosition:Lcom/reandroid/arsc/chunk/xml/ResXmlAttributePosition;

    return-object p0
.end method

.method public bridge synthetic getComment()Ljava/lang/String;
    .locals 0

    .line 29
    invoke-super {p0}, Lcom/reandroid/arsc/chunk/xml/BaseXmlChunk;->getComment()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic getCommentReference()I
    .locals 0

    .line 29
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

    .line 282
    iget-object p0, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement;->firstPlaceHolder2:Lcom/reandroid/arsc/container/SingleBlockContainer;

    return-object p0
.end method

.method getIdAttributePosition()Lcom/reandroid/arsc/chunk/xml/ResXmlAttributePosition;
    .locals 0

    .line 140
    iget-object p0, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement;->mIdAttributePosition:Lcom/reandroid/arsc/chunk/xml/ResXmlAttributePosition;

    return-object p0
.end method

.method public bridge synthetic getLineNumber()I
    .locals 0

    .line 29
    invoke-super {p0}, Lcom/reandroid/arsc/chunk/xml/BaseXmlChunk;->getLineNumber()I

    move-result p0

    return p0
.end method

.method public bridge synthetic getName()Ljava/lang/String;
    .locals 0

    .line 29
    invoke-super {p0}, Lcom/reandroid/arsc/chunk/xml/BaseXmlChunk;->getName()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getName(Z)Ljava/lang/String;
    .locals 1

    .line 193
    invoke-super {p0}, Lcom/reandroid/arsc/chunk/xml/BaseXmlChunk;->getName()Ljava/lang/String;

    move-result-object v0

    if-eqz p1, :cond_0

    .line 195
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement;->getPrefix()Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 197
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

    .line 29
    invoke-super {p0}, Lcom/reandroid/arsc/chunk/xml/BaseXmlChunk;->getNodeElement()Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    move-result-object p0

    return-object p0
.end method

.method public getPrefix()Ljava/lang/String;
    .locals 0

    .line 221
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement;->getResXmlStartNamespace()Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespace;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 223
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespace;->getPrefix()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public getResXmlAttributeArray()Lcom/reandroid/arsc/chunk/xml/ResXmlAttributeArray;
    .locals 0

    .line 210
    iget-object p0, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement;->mAttributeArray:Lcom/reandroid/arsc/chunk/xml/ResXmlAttributeArray;

    return-object p0
.end method

.method public getResXmlEndElement()Lcom/reandroid/arsc/chunk/xml/ResXmlEndElement;
    .locals 0

    .line 266
    iget-object p0, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement;->mResXmlEndElement:Lcom/reandroid/arsc/chunk/xml/ResXmlEndElement;

    return-object p0
.end method

.method getResXmlStartNamespace()Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespace;
    .locals 2

    .line 255
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement;->getNamespaceReference()I

    move-result v0

    .line 256
    sget v1, Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement;->NULL_REFERENCE:I

    if-eq v0, v1, :cond_0

    .line 257
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement;->getNodeElement()Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 260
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

    .line 146
    iget-object p0, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement;->mStyleAttributePosition:Lcom/reandroid/arsc/chunk/xml/ResXmlAttributePosition;

    return-object p0
.end method

.method public getUnknownBytes()Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement$UnknownBytes;
    .locals 0

    .line 154
    iget-object p0, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement;->unknownBytes:Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement$UnknownBytes;

    return-object p0
.end method

.method public getUri()Ljava/lang/String;
    .locals 0

    .line 214
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement;->getResXmlStartNamespace()Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespace;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 216
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespace;->getUri()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method linkNamespace()V
    .locals 1

    .line 187
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement;->getResXmlStartNamespace()Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespace;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 189
    invoke-virtual {v0, p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespace;->addElementReference(Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement;)V

    :cond_0
    return-void
.end method

.method linkStringReferences()V
    .locals 1

    .line 159
    invoke-super {p0}, Lcom/reandroid/arsc/chunk/xml/BaseXmlChunk;->linkStringReferences()V

    .line 161
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement;->getResXmlEndElement()Lcom/reandroid/arsc/chunk/xml/ResXmlEndElement;

    move-result-object v0

    invoke-virtual {v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlEndElement;->linkStringReferences()V

    .line 163
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement;->linkNamespace()V

    .line 165
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement;->getIdAttributePosition()Lcom/reandroid/arsc/chunk/xml/ResXmlAttributePosition;

    move-result-object v0

    invoke-virtual {v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttributePosition;->linkAttribute()V

    .line 166
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement;->getClassAttributePosition()Lcom/reandroid/arsc/chunk/xml/ResXmlAttributePosition;

    move-result-object v0

    invoke-virtual {v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttributePosition;->linkAttribute()V

    .line 167
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement;->getStyleAttributePosition()Lcom/reandroid/arsc/chunk/xml/ResXmlAttributePosition;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttributePosition;->linkAttribute()V

    return-void
.end method

.method protected onChunkRefreshed()V
    .locals 0

    .line 287
    invoke-super {p0}, Lcom/reandroid/arsc/chunk/xml/BaseXmlChunk;->onChunkRefreshed()V

    .line 288
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement;->updateAttributesOffset()V

    .line 289
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement;->refreshAttributePositions()V

    return-void
.end method

.method protected onPreRefresh()V
    .locals 0

    .line 271
    invoke-super {p0}, Lcom/reandroid/arsc/chunk/xml/BaseXmlChunk;->onPreRefresh()V

    .line 272
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement;->getResXmlAttributeArray()Lcom/reandroid/arsc/chunk/xml/ResXmlAttributeArray;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttributeArray;->sort()V

    return-void
.end method

.method onPreRemove()V
    .locals 1

    .line 171
    invoke-super {p0}, Lcom/reandroid/arsc/chunk/xml/BaseXmlChunk;->onPreRemove()V

    .line 172
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement;->unlinkNamespace()V

    .line 173
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement;->getResXmlAttributeArray()Lcom/reandroid/arsc/chunk/xml/ResXmlAttributeArray;

    move-result-object v0

    invoke-virtual {v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttributeArray;->clear()V

    .line 174
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement;->getResXmlEndElement()Lcom/reandroid/arsc/chunk/xml/ResXmlEndElement;

    move-result-object v0

    invoke-virtual {v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlEndElement;->onPreRemove()V

    .line 176
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement;->getIdAttributePosition()Lcom/reandroid/arsc/chunk/xml/ResXmlAttributePosition;

    move-result-object v0

    invoke-virtual {v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttributePosition;->clear()V

    .line 177
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement;->getClassAttributePosition()Lcom/reandroid/arsc/chunk/xml/ResXmlAttributePosition;

    move-result-object v0

    invoke-virtual {v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttributePosition;->clear()V

    .line 178
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement;->getStyleAttributePosition()Lcom/reandroid/arsc/chunk/xml/ResXmlAttributePosition;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttributePosition;->clear()V

    return-void
.end method

.method refreshAttributePositions()V
    .locals 1

    .line 297
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement;->getIdAttributePosition()Lcom/reandroid/arsc/chunk/xml/ResXmlAttributePosition;

    move-result-object v0

    invoke-virtual {v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttributePosition;->refresh()V

    .line 298
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement;->getClassAttributePosition()Lcom/reandroid/arsc/chunk/xml/ResXmlAttributePosition;

    move-result-object v0

    invoke-virtual {v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttributePosition;->refresh()V

    .line 299
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement;->getStyleAttributePosition()Lcom/reandroid/arsc/chunk/xml/ResXmlAttributePosition;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttributePosition;->refresh()V

    return-void
.end method

.method public bridge synthetic setComment(Ljava/lang/String;)V
    .locals 0

    .line 29
    invoke-super {p0, p1}, Lcom/reandroid/arsc/chunk/xml/BaseXmlChunk;->setComment(Ljava/lang/String;)V

    return-void
.end method

.method public bridge synthetic setCommentReference(I)V
    .locals 0

    .line 29
    invoke-super {p0, p1}, Lcom/reandroid/arsc/chunk/xml/BaseXmlChunk;->setCommentReference(I)V

    return-void
.end method

.method public setLineNumber(I)V
    .locals 0

    .line 276
    invoke-super {p0, p1}, Lcom/reandroid/arsc/chunk/xml/BaseXmlChunk;->setLineNumber(I)V

    .line 277
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement;->getResXmlEndElement()Lcom/reandroid/arsc/chunk/xml/ResXmlEndElement;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlEndElement;->setLineNumber(I)V

    return-void
.end method

.method public setName(Ljava/lang/String;)V
    .locals 0

    if-nez p1, :cond_0

    const/4 p1, -0x1

    .line 204
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement;->setStringReference(I)V

    return-void

    .line 206
    :cond_0
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement;->setString(Ljava/lang/String;)V

    return-void
.end method

.method setNamespaceReference(I)V
    .locals 0

    .line 244
    invoke-super {p0, p1}, Lcom/reandroid/arsc/chunk/xml/BaseXmlChunk;->setNamespaceReference(I)V

    .line 245
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement;->getResXmlEndElement()Lcom/reandroid/arsc/chunk/xml/ResXmlEndElement;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlEndElement;->setNamespaceReference(I)V

    return-void
.end method

.method setStringReference(I)V
    .locals 0

    .line 250
    invoke-super {p0, p1}, Lcom/reandroid/arsc/chunk/xml/BaseXmlChunk;->setStringReference(I)V

    .line 251
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement;->getResXmlEndElement()Lcom/reandroid/arsc/chunk/xml/ResXmlEndElement;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlEndElement;->setStringReference(I)V

    return-void
.end method

.method public setTagNamespace(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 228
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement;->unlinkNamespace()V

    if-eqz p1, :cond_1

    if-eqz p2, :cond_1

    .line 233
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement;->getNodeElement()Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    .line 237
    :cond_0
    invoke-virtual {v0, p1, p2}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->getOrCreateNamespace(Ljava/lang/String;Ljava/lang/String;)Lcom/reandroid/arsc/chunk/xml/ResXmlNamespace;

    move-result-object p1

    .line 238
    invoke-interface {p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlNamespace;->getUriReference()I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement;->setNamespaceReference(I)V

    .line 239
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement;->linkNamespace()V

    return-void

    :cond_1
    const/4 p1, -0x1

    .line 230
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement;->setNamespaceReference(I)V

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    const/4 v0, 0x1

    .line 308
    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement;->getName(Z)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_0

    .line 310
    invoke-super {p0}, Lcom/reandroid/arsc/chunk/xml/BaseXmlChunk;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 312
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

    .line 181
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement;->getResXmlStartNamespace()Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespace;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 183
    invoke-virtual {v0, p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespace;->removeElementReference(Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement;)V

    :cond_0
    return-void
.end method

.method updateAttributesOffset()V
    .locals 2

    .line 292
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement;->getAttributeCount()Lcom/reandroid/arsc/item/IntegerReference;

    move-result-object v0

    invoke-interface {v0}, Lcom/reandroid/arsc/item/IntegerReference;->get()I

    move-result v0

    if-eqz v0, :cond_0

    .line 293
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
