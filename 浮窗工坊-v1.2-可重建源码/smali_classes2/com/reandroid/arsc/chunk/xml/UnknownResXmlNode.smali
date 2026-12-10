.class public Lcom/reandroid/arsc/chunk/xml/UnknownResXmlNode;
.super Lcom/reandroid/arsc/chunk/xml/ResXmlNode;
.source "UnknownResXmlNode.java"


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 40
    new-instance v0, Lcom/reandroid/arsc/chunk/UnknownChunk;

    invoke-direct {v0}, Lcom/reandroid/arsc/chunk/UnknownChunk;-><init>()V

    invoke-direct {p0, v0}, Lcom/reandroid/arsc/chunk/xml/UnknownResXmlNode;-><init>(Lcom/reandroid/arsc/chunk/Chunk;)V

    return-void
.end method

.method public constructor <init>(Lcom/reandroid/arsc/chunk/Chunk;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/arsc/chunk/Chunk<",
            "*>;)V"
        }
    .end annotation

    .line 37
    invoke-direct {p0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlNode;-><init>(Lcom/reandroid/arsc/base/Block;)V

    return-void
.end method


# virtual methods
.method autoSetLineNumber(I)I
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method public bridge synthetic fromJson(Lcom/reandroid/json/JSONItem;)V
    .locals 0

    .line 34
    check-cast p1, Lcom/reandroid/json/JSONObject;

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/chunk/xml/UnknownResXmlNode;->fromJson(Lcom/reandroid/json/JSONObject;)V

    return-void
.end method

.method public fromJson(Lcom/reandroid/json/JSONObject;)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/NumberFormatException;
        }
    .end annotation

    .line 105
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/UnknownResXmlNode;->nodeTypeName()Ljava/lang/String;

    move-result-object v0

    sget-object v1, Lcom/reandroid/arsc/chunk/xml/UnknownResXmlNode;->JSON_node_type:Ljava/lang/String;

    const/4 v2, 0x0

    invoke-virtual {p1, v1, v2}, Lcom/reandroid/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 109
    sget-object v0, Lcom/reandroid/arsc/chunk/xml/UnknownResXmlNode;->JSON_value:Ljava/lang/String;

    invoke-virtual {p1, v0}, Lcom/reandroid/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 110
    sget-object v0, Lcom/reandroid/arsc/chunk/xml/UnknownResXmlNode;->JSON_value:Ljava/lang/String;

    invoke-virtual {p1, v0}, Lcom/reandroid/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/chunk/xml/UnknownResXmlNode;->setHexBytes(Ljava/lang/String;)V

    :cond_0
    return-void

    .line 106
    :cond_1
    new-instance v0, Lcom/reandroid/json/JSONException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "Expecting: "

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/UnknownResXmlNode;->nodeTypeName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v1, ", but found: "

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    sget-object v1, Lcom/reandroid/arsc/chunk/xml/UnknownResXmlNode;->JSON_node_type:Ljava/lang/String;

    .line 107
    invoke-virtual {p1, v1, v2}, Lcom/reandroid/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Lcom/reandroid/json/JSONException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public bridge synthetic getChunk()Lcom/reandroid/arsc/base/Block;
    .locals 0

    .line 34
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/UnknownResXmlNode;->getChunk()Lcom/reandroid/arsc/chunk/Chunk;

    move-result-object p0

    return-object p0
.end method

.method public getChunk()Lcom/reandroid/arsc/chunk/Chunk;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/reandroid/arsc/chunk/Chunk<",
            "*>;"
        }
    .end annotation

    .line 45
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/UnknownResXmlNode;->getBaseBlock()Lcom/reandroid/arsc/base/Block;

    move-result-object p0

    check-cast p0, Lcom/reandroid/arsc/chunk/Chunk;

    return-object p0
.end method

.method public getChunkType()I
    .locals 1

    .line 91
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/UnknownResXmlNode;->getChunk()Lcom/reandroid/arsc/chunk/Chunk;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/Chunk;->getHeaderBlock()Lcom/reandroid/arsc/header/HeaderBlock;

    move-result-object p0

    .line 92
    invoke-virtual {p0}, Lcom/reandroid/arsc/header/HeaderBlock;->getType()S

    move-result p0

    const v0, 0xffff

    and-int/2addr p0, v0

    return p0
.end method

.method public getHexBytes()Ljava/lang/String;
    .locals 0

    .line 79
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/UnknownResXmlNode;->getBytes()[B

    move-result-object p0

    invoke-static {p0}, Lcom/reandroid/utils/HexUtil;->toHexString([B)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getLineNumber()I
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method getParserEvents()Ljava/util/Iterator;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/arsc/chunk/xml/ResXmlEvent;",
            ">;"
        }
    .end annotation

    .line 60
    invoke-static {}, Lcom/reandroid/utils/collection/EmptyIterator;->of()Lcom/reandroid/utils/collection/EmptyIterator;

    move-result-object p0

    return-object p0
.end method

.method public isUnknown()Z
    .locals 0

    const/4 p0, 0x1

    return p0
.end method

.method linkStringReferences()V
    .locals 0

    return-void
.end method

.method public merge(Lcom/reandroid/arsc/chunk/xml/ResXmlNode;)V
    .locals 0

    return-void
.end method

.method public mergeWithName(Lcom/reandroid/arsc/refactor/ResourceMergeOption;Lcom/reandroid/arsc/chunk/xml/ResXmlNode;)V
    .locals 0

    return-void
.end method

.method nodeTypeName()Ljava/lang/String;
    .locals 0

    .line 70
    sget-object p0, Lcom/reandroid/arsc/chunk/xml/UnknownResXmlNode;->JSON_node_type_unknown:Ljava/lang/String;

    return-object p0
.end method

.method onPreRemove()V
    .locals 0

    return-void
.end method

.method public parse(Lorg/xmlpull/v1/XmlPullParser;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/xmlpull/v1/XmlPullParserException;
        }
    .end annotation

    return-void
.end method

.method public serialize(Lorg/xmlpull/v1/XmlSerializer;Z)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    return-void
.end method

.method public setHexBytes(Ljava/lang/String;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/NumberFormatException;
        }
    .end annotation

    .line 82
    invoke-static {p1}, Lcom/reandroid/utils/HexUtil;->fromHexSting(Ljava/lang/String;)[B

    move-result-object p1

    .line 84
    :try_start_0
    new-instance v0, Lcom/reandroid/arsc/io/BlockReader;

    invoke-direct {v0, p1}, Lcom/reandroid/arsc/io/BlockReader;-><init>([B)V

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/chunk/xml/UnknownResXmlNode;->readBytes(Lcom/reandroid/arsc/io/BlockReader;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p0

    .line 86
    new-instance p1, Ljava/lang/NumberFormatException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Invalid chunk hex bytes:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 87
    invoke-virtual {p0}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/lang/NumberFormatException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public setLineNumber(I)V
    .locals 0

    return-void
.end method

.method public bridge synthetic toJson()Lcom/reandroid/json/JSONItem;
    .locals 0

    .line 34
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/UnknownResXmlNode;->toJson()Lcom/reandroid/json/JSONObject;

    move-result-object p0

    return-object p0
.end method

.method public toJson()Lcom/reandroid/json/JSONObject;
    .locals 3

    .line 96
    new-instance v0, Lcom/reandroid/json/JSONObject;

    invoke-direct {v0}, Lcom/reandroid/json/JSONObject;-><init>()V

    .line 97
    sget-object v1, Lcom/reandroid/arsc/chunk/xml/UnknownResXmlNode;->JSON_node_type:Ljava/lang/String;

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/UnknownResXmlNode;->nodeTypeName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/reandroid/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lcom/reandroid/json/JSONObject;

    .line 98
    sget-object v1, Lcom/reandroid/arsc/chunk/xml/UnknownResXmlNode;->JSON_type:Ljava/lang/String;

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/UnknownResXmlNode;->getChunkType()I

    move-result v2

    invoke-virtual {v0, v1, v2}, Lcom/reandroid/json/JSONObject;->put(Ljava/lang/String;I)Lcom/reandroid/json/JSONObject;

    .line 99
    sget-object v1, Lcom/reandroid/arsc/chunk/xml/UnknownResXmlNode;->JSON_value:Ljava/lang/String;

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/UnknownResXmlNode;->getHexBytes()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, v1, p0}, Lcom/reandroid/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lcom/reandroid/json/JSONObject;

    return-object v0
.end method

.method public toXml(Z)Lcom/reandroid/xml/XMLNode;
    .locals 0

    const/4 p0, 0x0

    return-object p0
.end method
