.class public Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespace;
.super Lcom/reandroid/arsc/chunk/xml/ResXmlNamespaceChunk;
.source "ResXmlStartNamespace.java"

# interfaces
.implements Lcom/reandroid/json/JSONConvert;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/reandroid/arsc/chunk/xml/ResXmlNamespaceChunk;",
        "Lcom/reandroid/json/JSONConvert<",
        "Lcom/reandroid/json/JSONObject;",
        ">;"
    }
.end annotation


# instance fields
.field private final mEndNamespace:Lcom/reandroid/arsc/chunk/xml/ResXmlEndNamespace;

.field private final mReferencedAttributes:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;",
            ">;"
        }
    .end annotation
.end field

.field private final mReferencedElements:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lcom/reandroid/arsc/chunk/xml/ResXmlEndNamespace;)V
    .locals 1

    .line 37
    sget-object v0, Lcom/reandroid/arsc/chunk/ChunkType;->XML_START_NAMESPACE:Lcom/reandroid/arsc/chunk/ChunkType;

    invoke-direct {p0, v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlNamespaceChunk;-><init>(Lcom/reandroid/arsc/chunk/ChunkType;)V

    .line 38
    iput-object p1, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespace;->mEndNamespace:Lcom/reandroid/arsc/chunk/xml/ResXmlEndNamespace;

    .line 39
    new-instance p1, Ljava/util/HashSet;

    invoke-direct {p1}, Ljava/util/HashSet;-><init>()V

    iput-object p1, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespace;->mReferencedAttributes:Ljava/util/Set;

    .line 40
    new-instance p1, Ljava/util/HashSet;

    invoke-direct {p1}, Ljava/util/HashSet;-><init>()V

    iput-object p1, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespace;->mReferencedElements:Ljava/util/Set;

    return-void
.end method


# virtual methods
.method addAttributeReference(Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;)V
    .locals 0

    if-eqz p1, :cond_0

    .line 153
    iget-object p0, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespace;->mReferencedAttributes:Ljava/util/Set;

    invoke-interface {p0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    :cond_0
    return-void
.end method

.method addElementReference(Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement;)V
    .locals 0

    if-eqz p1, :cond_0

    .line 163
    iget-object p0, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespace;->mReferencedElements:Ljava/util/Set;

    invoke-interface {p0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    :cond_0
    return-void
.end method

.method public element()Lcom/reandroid/arsc/chunk/xml/ResXmlElement;
    .locals 1

    .line 44
    const-class v0, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespace;->getParentInstance(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    return-object p0
.end method

.method ensureUniqueUri()V
    .locals 2

    .line 48
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespace;->getUriReference()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespace;->getResXmlString(I)Lcom/reandroid/arsc/item/ResXmlString;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 50
    invoke-virtual {v0}, Lcom/reandroid/arsc/item/ResXmlString;->getNamespacePrefix()Lcom/reandroid/arsc/item/ResXmlString;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 51
    invoke-virtual {v0}, Lcom/reandroid/arsc/item/ResXmlString;->getIndex()I

    move-result v0

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespace;->getPrefixReference()I

    move-result v1

    if-ne v0, v1, :cond_0

    return-void

    .line 55
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespace;->getUri()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespace;->getPrefix()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespace;->set(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method fixEmpty()V
    .locals 2

    .line 172
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespace;->getPrefix()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/reandroid/utils/StringsUtil;->isBlank(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 173
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "ns"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespace;->getIndex()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespace;->setPrefix(Ljava/lang/String;)V

    .line 175
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespace;->getUri()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/reandroid/utils/StringsUtil;->isBlank(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 176
    sget-object v0, Lcom/reandroid/arsc/model/ResourceLibrary;->URI_RES_AUTO:Ljava/lang/String;

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespace;->setUri(Ljava/lang/String;)V

    :cond_1
    return-void
.end method

.method public bridge synthetic fromJson(Lcom/reandroid/json/JSONItem;)V
    .locals 0

    .line 29
    check-cast p1, Lcom/reandroid/json/JSONObject;

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespace;->fromJson(Lcom/reandroid/json/JSONObject;)V

    return-void
.end method

.method public fromJson(Lcom/reandroid/json/JSONObject;)V
    .locals 2

    .line 190
    sget-object v0, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->JSON_uri:Ljava/lang/String;

    invoke-virtual {p1, v0}, Lcom/reandroid/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sget-object v1, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->JSON_prefix:Ljava/lang/String;

    .line 191
    invoke-virtual {p1, v1}, Lcom/reandroid/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 190
    invoke-virtual {p0, v0, v1}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespace;->set(Ljava/lang/String;Ljava/lang/String;)V

    .line 192
    sget-object v0, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->JSON_line:Ljava/lang/String;

    invoke-virtual {p1, v0}, Lcom/reandroid/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespace;->setLineNumber(I)V

    return-void
.end method

.method public bridge synthetic getComment()Ljava/lang/String;
    .locals 0

    .line 29
    invoke-super {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlNamespaceChunk;->getComment()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic getCommentReference()I
    .locals 0

    .line 29
    invoke-super {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlNamespaceChunk;->getCommentReference()I

    move-result p0

    return p0
.end method

.method public getEnd()Lcom/reandroid/arsc/chunk/xml/ResXmlEndNamespace;
    .locals 0

    .line 90
    iget-object p0, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespace;->mEndNamespace:Lcom/reandroid/arsc/chunk/xml/ResXmlEndNamespace;

    return-object p0
.end method

.method public bridge synthetic getLineNumber()I
    .locals 0

    .line 29
    invoke-super {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlNamespaceChunk;->getLineNumber()I

    move-result p0

    return p0
.end method

.method public bridge synthetic getName()Ljava/lang/String;
    .locals 0

    .line 29
    invoke-super {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlNamespaceChunk;->getName()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic getNodeElement()Lcom/reandroid/arsc/chunk/xml/ResXmlElement;
    .locals 0

    .line 29
    invoke-super {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlNamespaceChunk;->getNodeElement()Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic getPrefix()Ljava/lang/String;
    .locals 0

    .line 29
    invoke-super {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlNamespaceChunk;->getPrefix()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic getPrefixReference()I
    .locals 0

    .line 29
    invoke-super {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlNamespaceChunk;->getPrefixReference()I

    move-result p0

    return p0
.end method

.method public getReferencedCount()I
    .locals 1

    .line 139
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespace;->isRemoved()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p0, 0x0

    return p0

    .line 142
    :cond_0
    iget-object v0, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespace;->mReferencedAttributes:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->size()I

    move-result v0

    iget-object p0, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespace;->mReferencedElements:Ljava/util/Set;

    invoke-interface {p0}, Ljava/util/Set;->size()I

    move-result p0

    add-int/2addr v0, p0

    return v0
.end method

.method public bridge synthetic getUri()Ljava/lang/String;
    .locals 0

    .line 29
    invoke-super {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlNamespaceChunk;->getUri()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic getUriReference()I
    .locals 0

    .line 29
    invoke-super {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlNamespaceChunk;->getUriReference()I

    move-result p0

    return p0
.end method

.method public isBetterThan(Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespace;)Z
    .locals 1

    const/4 v0, 0x1

    if-nez p1, :cond_0

    return v0

    .line 148
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespace;->getReferencedCount()I

    move-result p0

    invoke-virtual {p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespace;->getReferencedCount()I

    move-result p1

    if-le p0, p1, :cond_1

    return v0

    :cond_1
    const/4 p0, 0x0

    return p0
.end method

.method public bridge synthetic isRemoved()Z
    .locals 0

    .line 29
    invoke-super {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlNamespaceChunk;->isRemoved()Z

    move-result p0

    return p0
.end method

.method public isUndefined()Z
    .locals 3

    .line 132
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespace;->isRemoved()Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    return v1

    .line 135
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespace;->getUriReference()I

    move-result v0

    const/4 v2, -0x1

    if-ne v0, v2, :cond_1

    .line 136
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespace;->getPrefixReference()I

    move-result p0

    if-ne p0, v2, :cond_1

    return v1

    :cond_1
    const/4 p0, 0x0

    return p0
.end method

.method public isUnused()Z
    .locals 0

    .line 129
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespace;->getReferencedCount()I

    move-result p0

    if-nez p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public merge(Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespace;)V
    .locals 2

    if-ne p1, p0, :cond_0

    return-void

    .line 199
    :cond_0
    invoke-virtual {p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespace;->getUri()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespace;->getPrefix()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespace;->set(Ljava/lang/String;Ljava/lang/String;)V

    .line 200
    invoke-virtual {p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespace;->getLineNumber()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespace;->setLineNumber(I)V

    .line 201
    invoke-virtual {p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespace;->getComment()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespace;->setComment(Ljava/lang/String;)V

    .line 202
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespace;->getEnd()Lcom/reandroid/arsc/chunk/xml/ResXmlEndNamespace;

    move-result-object p0

    .line 203
    invoke-virtual {p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespace;->getEnd()Lcom/reandroid/arsc/chunk/xml/ResXmlEndNamespace;

    move-result-object p1

    .line 204
    invoke-virtual {p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlEndNamespace;->getLineNumber()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlEndNamespace;->setLineNumber(I)V

    .line 205
    invoke-virtual {p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlEndNamespace;->getComment()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlEndNamespace;->setComment(Ljava/lang/String;)V

    return-void
.end method

.method public onChunkLoaded()V
    .locals 0

    .line 86
    invoke-super {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlNamespaceChunk;->onChunkLoaded()V

    .line 87
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespace;->linkStringReferences()V

    return-void
.end method

.method protected onPreRefresh()V
    .locals 2

    .line 121
    invoke-super {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlNamespaceChunk;->onPreRefresh()V

    .line 122
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespace;->getEnd()Lcom/reandroid/arsc/chunk/xml/ResXmlEndNamespace;

    move-result-object v0

    .line 123
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespace;->getNamespaceReference()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/reandroid/arsc/chunk/xml/ResXmlEndNamespace;->setNamespaceReference(I)V

    .line 124
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespace;->getStringReference()I

    move-result p0

    invoke-virtual {v0, p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlEndNamespace;->setStringReference(I)V

    return-void
.end method

.method onPreRemove()V
    .locals 1

    .line 114
    iget-object v0, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespace;->mReferencedAttributes:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->clear()V

    .line 115
    iget-object v0, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespace;->mReferencedElements:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->clear()V

    .line 116
    invoke-super {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlNamespaceChunk;->onPreRemove()V

    return-void
.end method

.method onUriReferenceChanged(I)V
    .locals 2

    .line 77
    iget-object v0, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespace;->mReferencedAttributes:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;

    .line 78
    invoke-virtual {v1, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->setUriReference(I)V

    goto :goto_0

    .line 80
    :cond_0
    iget-object p0, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespace;->mReferencedElements:Ljava/util/Set;

    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_1
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement;

    .line 81
    invoke-virtual {v0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement;->setNamespaceReference(I)V

    goto :goto_1

    :cond_1
    return-void
.end method

.method removeAttributeReference(Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;)V
    .locals 0

    if-eqz p1, :cond_0

    .line 158
    iget-object p0, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespace;->mReferencedAttributes:Ljava/util/Set;

    invoke-interface {p0, p1}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    :cond_0
    return-void
.end method

.method removeElementReference(Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement;)V
    .locals 0

    if-eqz p1, :cond_0

    .line 168
    iget-object p0, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespace;->mReferencedElements:Ljava/util/Set;

    invoke-interface {p0, p1}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    :cond_0
    return-void
.end method

.method public set(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 58
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespace;->getStringPool()Lcom/reandroid/arsc/pool/ResXmlStringPool;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 60
    invoke-virtual {v0, p1, p2}, Lcom/reandroid/arsc/pool/ResXmlStringPool;->getOrCreateNamespaceString(Ljava/lang/String;Ljava/lang/String;)Lcom/reandroid/arsc/item/ResXmlString;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 64
    invoke-virtual {p1}, Lcom/reandroid/arsc/item/ResXmlString;->getIndex()I

    move-result p2

    .line 65
    invoke-virtual {p1}, Lcom/reandroid/arsc/item/ResXmlString;->getNamespacePrefix()Lcom/reandroid/arsc/item/ResXmlString;

    move-result-object p1

    invoke-virtual {p1}, Lcom/reandroid/arsc/item/ResXmlString;->getIndex()I

    move-result p1

    goto :goto_0

    .line 67
    :cond_0
    sget p2, Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespace;->NULL_REFERENCE:I

    .line 68
    sget p1, Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespace;->NULL_REFERENCE:I

    .line 70
    :goto_0
    invoke-virtual {p0, p2}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespace;->setUriReference(I)V

    .line 71
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespace;->setPrefixReference(I)V

    :cond_1
    return-void
.end method

.method public bridge synthetic setComment(Ljava/lang/String;)V
    .locals 0

    .line 29
    invoke-super {p0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlNamespaceChunk;->setComment(Ljava/lang/String;)V

    return-void
.end method

.method public bridge synthetic setCommentReference(I)V
    .locals 0

    .line 29
    invoke-super {p0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlNamespaceChunk;->setCommentReference(I)V

    return-void
.end method

.method public setLineNumber(I)V
    .locals 1

    .line 106
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespace;->getLineNumber()I

    move-result v0

    if-eq p1, v0, :cond_0

    .line 107
    invoke-super {p0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlNamespaceChunk;->setLineNumber(I)V

    .line 108
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespace;->getEnd()Lcom/reandroid/arsc/chunk/xml/ResXmlEndNamespace;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlEndNamespace;->setLineNumber(I)V

    :cond_0
    return-void
.end method

.method setNamespaceReference(I)V
    .locals 0

    .line 100
    invoke-super {p0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlNamespaceChunk;->setNamespaceReference(I)V

    .line 101
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespace;->getEnd()Lcom/reandroid/arsc/chunk/xml/ResXmlEndNamespace;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlEndNamespace;->setNamespaceReference(I)V

    return-void
.end method

.method public bridge synthetic setPrefix(Ljava/lang/String;)V
    .locals 0

    .line 29
    invoke-super {p0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlNamespaceChunk;->setPrefix(Ljava/lang/String;)V

    return-void
.end method

.method public bridge synthetic setPrefixReference(I)V
    .locals 0

    .line 29
    invoke-super {p0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlNamespaceChunk;->setPrefixReference(I)V

    return-void
.end method

.method setStringReference(I)V
    .locals 0

    .line 95
    invoke-super {p0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlNamespaceChunk;->setStringReference(I)V

    .line 96
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespace;->getEnd()Lcom/reandroid/arsc/chunk/xml/ResXmlEndNamespace;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlEndNamespace;->setStringReference(I)V

    return-void
.end method

.method public bridge synthetic setUri(Ljava/lang/String;)V
    .locals 0

    .line 29
    invoke-super {p0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlNamespaceChunk;->setUri(Ljava/lang/String;)V

    return-void
.end method

.method public bridge synthetic toJson()Lcom/reandroid/json/JSONItem;
    .locals 0

    .line 29
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespace;->toJson()Lcom/reandroid/json/JSONObject;

    move-result-object p0

    return-object p0
.end method

.method public toJson()Lcom/reandroid/json/JSONObject;
    .locals 3

    .line 182
    new-instance v0, Lcom/reandroid/json/JSONObject;

    invoke-direct {v0}, Lcom/reandroid/json/JSONObject;-><init>()V

    .line 183
    sget-object v1, Lcom/reandroid/arsc/chunk/xml/ResXmlNode;->JSON_uri:Ljava/lang/String;

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespace;->getUri()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/reandroid/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lcom/reandroid/json/JSONObject;

    .line 184
    sget-object v1, Lcom/reandroid/arsc/chunk/xml/ResXmlNode;->JSON_prefix:Ljava/lang/String;

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespace;->getPrefix()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/reandroid/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lcom/reandroid/json/JSONObject;

    .line 185
    sget-object v1, Lcom/reandroid/arsc/chunk/xml/ResXmlNode;->JSON_line:Ljava/lang/String;

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespace;->getLineNumber()I

    move-result p0

    invoke-virtual {v0, v1, p0}, Lcom/reandroid/json/JSONObject;->put(Ljava/lang/String;I)Lcom/reandroid/json/JSONObject;

    return-object v0
.end method

.method public bridge synthetic toString()Ljava/lang/String;
    .locals 0

    .line 29
    invoke-super {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlNamespaceChunk;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
