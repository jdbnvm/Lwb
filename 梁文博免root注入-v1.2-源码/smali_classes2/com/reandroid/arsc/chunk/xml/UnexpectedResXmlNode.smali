.class public Lcom/reandroid/arsc/chunk/xml/UnexpectedResXmlNode;
.super Lcom/reandroid/arsc/chunk/xml/UnknownResXmlNode;


# direct methods
.method public constructor <init>(Lcom/reandroid/arsc/chunk/ChunkType;)V
    .locals 0

    invoke-static {p1}, Lcom/reandroid/arsc/chunk/xml/UnexpectedResXmlNode;->of(Lcom/reandroid/arsc/chunk/ChunkType;)Lcom/reandroid/arsc/chunk/Chunk;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/reandroid/arsc/chunk/xml/UnknownResXmlNode;-><init>(Lcom/reandroid/arsc/chunk/Chunk;)V

    return-void
.end method

.method private getBaseXmlChunk()Lcom/reandroid/arsc/chunk/xml/BaseXmlChunk;
    .locals 0

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/UnexpectedResXmlNode;->getChunk()Lcom/reandroid/arsc/chunk/Chunk;

    move-result-object p0

    check-cast p0, Lcom/reandroid/arsc/chunk/xml/BaseXmlChunk;

    return-object p0
.end method

.method public static isSet(I)Z
    .locals 0

    int-to-short p0, p0

    invoke-static {p0}, Lcom/reandroid/arsc/chunk/ChunkType;->get(S)Lcom/reandroid/arsc/chunk/ChunkType;

    move-result-object p0

    invoke-static {p0}, Lcom/reandroid/arsc/chunk/xml/UnexpectedResXmlNode;->isSet(Lcom/reandroid/arsc/chunk/ChunkType;)Z

    move-result p0

    return p0
.end method

.method public static isSet(Lcom/reandroid/arsc/chunk/ChunkType;)Z
    .locals 1

    sget-object v0, Lcom/reandroid/arsc/chunk/ChunkType;->XML_END_ELEMENT:Lcom/reandroid/arsc/chunk/ChunkType;

    if-eq p0, v0, :cond_0

    sget-object v0, Lcom/reandroid/arsc/chunk/ChunkType;->XML_END_NAMESPACE:Lcom/reandroid/arsc/chunk/ChunkType;

    if-eq p0, v0, :cond_0

    sget-object v0, Lcom/reandroid/arsc/chunk/ChunkType;->XML_CDATA:Lcom/reandroid/arsc/chunk/ChunkType;

    if-eq p0, v0, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    const/4 p0, 0x1

    return p0
.end method

.method private static of(Lcom/reandroid/arsc/chunk/ChunkType;)Lcom/reandroid/arsc/chunk/Chunk;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/arsc/chunk/ChunkType;",
            ")",
            "Lcom/reandroid/arsc/chunk/Chunk<",
            "*>;"
        }
    .end annotation

    sget-object v0, Lcom/reandroid/arsc/chunk/ChunkType;->XML_END_ELEMENT:Lcom/reandroid/arsc/chunk/ChunkType;

    if-ne p0, v0, :cond_0

    new-instance p0, Lcom/reandroid/arsc/chunk/xml/ResXmlEndElement;

    invoke-direct {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlEndElement;-><init>()V

    return-object p0

    :cond_0
    sget-object v0, Lcom/reandroid/arsc/chunk/ChunkType;->XML_END_NAMESPACE:Lcom/reandroid/arsc/chunk/ChunkType;

    if-ne p0, v0, :cond_1

    new-instance p0, Lcom/reandroid/arsc/chunk/xml/ResXmlEndNamespace;

    invoke-direct {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlEndNamespace;-><init>()V

    return-object p0

    :cond_1
    sget-object v0, Lcom/reandroid/arsc/chunk/ChunkType;->XML_CDATA:Lcom/reandroid/arsc/chunk/ChunkType;

    if-ne p0, v0, :cond_2

    new-instance p0, Lcom/reandroid/arsc/chunk/xml/ResXmlTextChunk;

    invoke-direct {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlTextChunk;-><init>()V

    return-object p0

    :cond_2
    new-instance v0, Ljava/lang/RuntimeException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Invalid chunk type: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0
.end method


# virtual methods
.method public bridge synthetic fromJson(Lcom/reandroid/json/JSONItem;)V
    .locals 0

    check-cast p1, Lcom/reandroid/json/JSONObject;

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/chunk/xml/UnexpectedResXmlNode;->fromJson(Lcom/reandroid/json/JSONObject;)V

    return-void
.end method

.method public fromJson(Lcom/reandroid/json/JSONObject;)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/NumberFormatException;
        }
    .end annotation

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/UnexpectedResXmlNode;->nodeTypeName()Ljava/lang/String;

    move-result-object v0

    sget-object v1, Lcom/reandroid/arsc/chunk/xml/UnexpectedResXmlNode;->JSON_node_type:Ljava/lang/String;

    const/4 v2, 0x0

    invoke-virtual {p1, v1, v2}, Lcom/reandroid/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    sget-object v0, Lcom/reandroid/arsc/chunk/xml/UnexpectedResXmlNode;->JSON_comment:Ljava/lang/String;

    invoke-virtual {p1, v0, v2}, Lcom/reandroid/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/chunk/xml/UnexpectedResXmlNode;->setComment(Ljava/lang/String;)V

    sget-object v0, Lcom/reandroid/arsc/chunk/xml/UnexpectedResXmlNode;->JSON_uri:Ljava/lang/String;

    invoke-virtual {p1, v0, v2}, Lcom/reandroid/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/chunk/xml/UnexpectedResXmlNode;->setUri(Ljava/lang/String;)V

    sget-object v0, Lcom/reandroid/arsc/chunk/xml/UnexpectedResXmlNode;->JSON_value:Ljava/lang/String;

    invoke-virtual {p1, v0, v2}, Lcom/reandroid/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/chunk/xml/UnexpectedResXmlNode;->setString(Ljava/lang/String;)V

    return-void

    :cond_0
    new-instance v0, Lcom/reandroid/json/JSONException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "Expecting: "

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/UnexpectedResXmlNode;->nodeTypeName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v1, ", but found: "

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    sget-object v1, Lcom/reandroid/arsc/chunk/xml/UnexpectedResXmlNode;->JSON_node_type:Ljava/lang/String;

    invoke-virtual {p1, v1, v2}, Lcom/reandroid/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Lcom/reandroid/json/JSONException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public getComment()Ljava/lang/String;
    .locals 0

    invoke-direct {p0}, Lcom/reandroid/arsc/chunk/xml/UnexpectedResXmlNode;->getBaseXmlChunk()Lcom/reandroid/arsc/chunk/xml/BaseXmlChunk;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/BaseXmlChunk;->getComment()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getLineNumber()I
    .locals 0

    invoke-direct {p0}, Lcom/reandroid/arsc/chunk/xml/UnexpectedResXmlNode;->getBaseXmlChunk()Lcom/reandroid/arsc/chunk/xml/BaseXmlChunk;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/BaseXmlChunk;->getLineNumber()I

    move-result p0

    return p0
.end method

.method public getString()Ljava/lang/String;
    .locals 1

    invoke-direct {p0}, Lcom/reandroid/arsc/chunk/xml/UnexpectedResXmlNode;->getBaseXmlChunk()Lcom/reandroid/arsc/chunk/xml/BaseXmlChunk;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/BaseXmlChunk;->getStringReference()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/chunk/xml/BaseXmlChunk;->getString(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getUri()Ljava/lang/String;
    .locals 0

    invoke-direct {p0}, Lcom/reandroid/arsc/chunk/xml/UnexpectedResXmlNode;->getBaseXmlChunk()Lcom/reandroid/arsc/chunk/xml/BaseXmlChunk;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/BaseXmlChunk;->getUri()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method linkStringReferences()V
    .locals 0

    invoke-direct {p0}, Lcom/reandroid/arsc/chunk/xml/UnexpectedResXmlNode;->getBaseXmlChunk()Lcom/reandroid/arsc/chunk/xml/BaseXmlChunk;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/BaseXmlChunk;->linkStringReferences()V

    return-void
.end method

.method onPreRemove()V
    .locals 0

    invoke-direct {p0}, Lcom/reandroid/arsc/chunk/xml/UnexpectedResXmlNode;->getBaseXmlChunk()Lcom/reandroid/arsc/chunk/xml/BaseXmlChunk;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/BaseXmlChunk;->onPreRemove()V

    return-void
.end method

.method public setComment(Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0}, Lcom/reandroid/arsc/chunk/xml/UnexpectedResXmlNode;->getBaseXmlChunk()Lcom/reandroid/arsc/chunk/xml/BaseXmlChunk;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/chunk/xml/BaseXmlChunk;->setComment(Ljava/lang/String;)V

    return-void
.end method

.method public setString(Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0}, Lcom/reandroid/arsc/chunk/xml/UnexpectedResXmlNode;->getBaseXmlChunk()Lcom/reandroid/arsc/chunk/xml/BaseXmlChunk;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/chunk/xml/BaseXmlChunk;->setString(Ljava/lang/String;)V

    return-void
.end method

.method public setUri(Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0}, Lcom/reandroid/arsc/chunk/xml/UnexpectedResXmlNode;->getBaseXmlChunk()Lcom/reandroid/arsc/chunk/xml/BaseXmlChunk;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/chunk/xml/BaseXmlChunk;->getOrCreateString(Ljava/lang/String;)Lcom/reandroid/arsc/item/ResXmlString;

    move-result-object p1

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Lcom/reandroid/arsc/item/ResXmlString;->getIndex()I

    move-result p1

    goto :goto_0

    :cond_0
    const/4 p1, -0x1

    :goto_0
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/chunk/xml/BaseXmlChunk;->setNamespaceReference(I)V

    return-void
.end method

.method public bridge synthetic toJson()Lcom/reandroid/json/JSONItem;
    .locals 0

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/UnexpectedResXmlNode;->toJson()Lcom/reandroid/json/JSONObject;

    move-result-object p0

    return-object p0
.end method

.method public toJson()Lcom/reandroid/json/JSONObject;
    .locals 3

    new-instance v0, Lcom/reandroid/json/JSONObject;

    invoke-direct {v0}, Lcom/reandroid/json/JSONObject;-><init>()V

    sget-object v1, Lcom/reandroid/arsc/chunk/xml/UnexpectedResXmlNode;->JSON_node_type:Ljava/lang/String;

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/UnexpectedResXmlNode;->nodeTypeName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/reandroid/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lcom/reandroid/json/JSONObject;

    sget-object v1, Lcom/reandroid/arsc/chunk/xml/UnexpectedResXmlNode;->JSON_type:Ljava/lang/String;

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/UnexpectedResXmlNode;->getChunkType()I

    move-result v2

    invoke-virtual {v0, v1, v2}, Lcom/reandroid/json/JSONObject;->put(Ljava/lang/String;I)Lcom/reandroid/json/JSONObject;

    sget-object v1, Lcom/reandroid/arsc/chunk/xml/UnexpectedResXmlNode;->JSON_comment:Ljava/lang/String;

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/UnexpectedResXmlNode;->getComment()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/reandroid/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lcom/reandroid/json/JSONObject;

    sget-object v1, Lcom/reandroid/arsc/chunk/xml/UnexpectedResXmlNode;->JSON_uri:Ljava/lang/String;

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/UnexpectedResXmlNode;->getUri()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/reandroid/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lcom/reandroid/json/JSONObject;

    sget-object v1, Lcom/reandroid/arsc/chunk/xml/UnexpectedResXmlNode;->JSON_value:Ljava/lang/String;

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/UnexpectedResXmlNode;->getString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, v1, p0}, Lcom/reandroid/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lcom/reandroid/json/JSONObject;

    return-object v0
.end method
