.class public abstract Lcom/reandroid/arsc/chunk/xml/ResXmlNodeTree;
.super Lcom/reandroid/arsc/chunk/xml/ResXmlNode;
.source "ResXmlNodeTree.java"

# interfaces
.implements Lcom/reandroid/xml/base/NodeTree;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/reandroid/arsc/chunk/xml/ResXmlNode;",
        "Lcom/reandroid/xml/base/NodeTree<",
        "Lcom/reandroid/arsc/chunk/xml/ResXmlNode;",
        ">;"
    }
.end annotation


# instance fields
.field private CHILD_NODES:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/reandroid/arsc/chunk/xml/ResXmlNode;",
            ">;"
        }
    .end annotation
.end field

.field private PARENT_NODE:Lcom/reandroid/arsc/chunk/xml/ResXmlNode;


# direct methods
.method constructor <init>(Lcom/reandroid/arsc/base/Block;)V
    .locals 0

    .line 41
    invoke-direct {p0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlNode;-><init>(Lcom/reandroid/arsc/base/Block;)V

    return-void
.end method


# virtual methods
.method public add(ILcom/reandroid/arsc/chunk/xml/ResXmlNode;)V
    .locals 0

    .line 102
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlNodeTree;->getNodeList()Lcom/reandroid/arsc/chunk/xml/ResXmlNodeList;

    move-result-object p0

    invoke-virtual {p0, p1, p2}, Lcom/reandroid/arsc/chunk/xml/ResXmlNodeList;->add(ILcom/reandroid/arsc/base/Block;)V

    return-void
.end method

.method public bridge synthetic add(ILcom/reandroid/xml/base/Node;)V
    .locals 0

    .line 35
    check-cast p2, Lcom/reandroid/arsc/chunk/xml/ResXmlNode;

    invoke-virtual {p0, p1, p2}, Lcom/reandroid/arsc/chunk/xml/ResXmlNodeTree;->add(ILcom/reandroid/arsc/chunk/xml/ResXmlNode;)V

    return-void
.end method

.method public add(Lcom/reandroid/arsc/chunk/xml/ResXmlNode;)Z
    .locals 0

    .line 99
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlNodeTree;->getNodeList()Lcom/reandroid/arsc/chunk/xml/ResXmlNodeList;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlNodeList;->add(Lcom/reandroid/arsc/base/Block;)Z

    move-result p0

    return p0
.end method

.method public bridge synthetic add(Lcom/reandroid/xml/base/Node;)Z
    .locals 0

    .line 35
    check-cast p1, Lcom/reandroid/arsc/chunk/xml/ResXmlNode;

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlNodeTree;->add(Lcom/reandroid/arsc/chunk/xml/ResXmlNode;)Z

    move-result p0

    return p0
.end method

.method public clear()V
    .locals 0

    .line 132
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlNodeTree;->getNodeList()Lcom/reandroid/arsc/chunk/xml/ResXmlNodeList;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlNodeList;->clearChildes()V

    return-void
.end method

.method public countIf(Ljava/util/function/Predicate;)I
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/function/Predicate<",
            "-",
            "Lcom/reandroid/arsc/chunk/xml/ResXmlNode;",
            ">;)I"
        }
    .end annotation

    .line 124
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlNodeTree;->getNodeList()Lcom/reandroid/arsc/chunk/xml/ResXmlNodeList;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlNodeList;->countIf(Ljava/util/function/Predicate;)I

    move-result p0

    return p0
.end method

.method public get(I)Lcom/reandroid/arsc/chunk/xml/ResXmlNode;
    .locals 0

    .line 46
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlNodeTree;->getNodeList()Lcom/reandroid/arsc/chunk/xml/ResXmlNodeList;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlNodeList;->get(I)Lcom/reandroid/arsc/base/Block;

    move-result-object p0

    check-cast p0, Lcom/reandroid/arsc/chunk/xml/ResXmlNode;

    return-object p0
.end method

.method public bridge synthetic get(I)Lcom/reandroid/xml/base/Node;
    .locals 0

    .line 35
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlNodeTree;->get(I)Lcom/reandroid/arsc/chunk/xml/ResXmlNode;

    move-result-object p0

    return-object p0
.end method

.method abstract getNodeList()Lcom/reandroid/arsc/chunk/xml/ResXmlNodeList;
.end method

.method public bridge synthetic getParentNode()Lcom/reandroid/arsc/chunk/xml/ResXmlNode;
    .locals 0

    .line 35
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlNodeTree;->getParentNode()Lcom/reandroid/arsc/chunk/xml/ResXmlNodeTree;

    move-result-object p0

    return-object p0
.end method

.method public getParentNode()Lcom/reandroid/arsc/chunk/xml/ResXmlNodeTree;
    .locals 0

    .line 145
    invoke-super {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlNode;->getParentNode()Lcom/reandroid/arsc/chunk/xml/ResXmlNode;

    move-result-object p0

    check-cast p0, Lcom/reandroid/arsc/chunk/xml/ResXmlNodeTree;

    return-object p0
.end method

.method public bridge synthetic getParentNode()Lcom/reandroid/xml/base/Node;
    .locals 0

    .line 35
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlNodeTree;->getParentNode()Lcom/reandroid/arsc/chunk/xml/ResXmlNodeTree;

    move-result-object p0

    return-object p0
.end method

.method public indexOf(Lcom/reandroid/arsc/chunk/xml/ResXmlNode;)I
    .locals 0

    .line 106
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlNodeTree;->getNodeList()Lcom/reandroid/arsc/chunk/xml/ResXmlNodeList;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlNodeList;->indexOf(Lcom/reandroid/arsc/base/Block;)I

    move-result p0

    return p0
.end method

.method public isEmpty()Z
    .locals 0

    .line 53
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlNodeTree;->size()I

    move-result p0

    if-nez p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public iterator()Ljava/util/Iterator;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/arsc/chunk/xml/ResXmlNode;",
            ">;"
        }
    .end annotation

    .line 58
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlNodeTree;->getNodeList()Lcom/reandroid/arsc/chunk/xml/ResXmlNodeList;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlNodeList;->iterator()Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public merge(Lcom/reandroid/arsc/chunk/xml/ResXmlNode;)V
    .locals 2

    if-eq p1, p0, :cond_0

    .line 208
    check-cast p1, Lcom/reandroid/arsc/chunk/xml/ResXmlNodeTree;

    .line 209
    invoke-virtual {p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlNodeTree;->iterator()Ljava/util/Iterator;

    move-result-object p1

    .line 210
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 211
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/arsc/chunk/xml/ResXmlNode;

    .line 212
    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlNodeTree;->newSimilarTo(Lcom/reandroid/arsc/chunk/xml/ResXmlNode;)Lcom/reandroid/arsc/chunk/xml/ResXmlNode;

    move-result-object v1

    .line 213
    invoke-virtual {v1, v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlNode;->merge(Lcom/reandroid/arsc/chunk/xml/ResXmlNode;)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public mergeWithName(Lcom/reandroid/arsc/refactor/ResourceMergeOption;Lcom/reandroid/arsc/chunk/xml/ResXmlNode;)V
    .locals 2

    .line 218
    check-cast p2, Lcom/reandroid/arsc/chunk/xml/ResXmlNodeTree;

    .line 219
    invoke-virtual {p2}, Lcom/reandroid/arsc/chunk/xml/ResXmlNodeTree;->iterator()Ljava/util/Iterator;

    move-result-object p2

    .line 220
    :goto_0
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 221
    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/arsc/chunk/xml/ResXmlNode;

    .line 222
    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlNodeTree;->newSimilarTo(Lcom/reandroid/arsc/chunk/xml/ResXmlNode;)Lcom/reandroid/arsc/chunk/xml/ResXmlNode;

    move-result-object v1

    .line 223
    invoke-virtual {v1, p1, v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlNode;->mergeWithName(Lcom/reandroid/arsc/refactor/ResourceMergeOption;Lcom/reandroid/arsc/chunk/xml/ResXmlNode;)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public moveTo(Lcom/reandroid/arsc/chunk/xml/ResXmlNode;I)V
    .locals 0

    .line 109
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlNodeTree;->getNodeList()Lcom/reandroid/arsc/chunk/xml/ResXmlNodeList;

    move-result-object p0

    invoke-virtual {p0, p1, p2}, Lcom/reandroid/arsc/chunk/xml/ResXmlNodeList;->moveTo(Lcom/reandroid/arsc/base/Block;I)V

    return-void
.end method

.method public abstract newDocument()Lcom/reandroid/arsc/chunk/xml/ResXmlNode;
.end method

.method public abstract newElement()Lcom/reandroid/arsc/chunk/xml/ResXmlNode;
.end method

.method newForNodeJson(Lcom/reandroid/json/JSONObject;)Lcom/reandroid/arsc/chunk/xml/ResXmlNode;
    .locals 2

    .line 183
    sget-object v0, Lcom/reandroid/arsc/chunk/xml/ResXmlNodeTree;->JSON_node_type:Ljava/lang/String;

    invoke-virtual {p1, v0}, Lcom/reandroid/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 184
    sget-object v1, Lcom/reandroid/arsc/chunk/xml/ResXmlNodeTree;->JSON_node_type_unknown:Ljava/lang/String;

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 185
    sget-object v0, Lcom/reandroid/arsc/chunk/xml/ResXmlNodeTree;->JSON_type:Ljava/lang/String;

    const/4 v1, 0x0

    .line 186
    invoke-virtual {p1, v0, v1}, Lcom/reandroid/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result p1

    int-to-short p1, p1

    .line 185
    invoke-static {p1}, Lcom/reandroid/arsc/chunk/ChunkType;->get(S)Lcom/reandroid/arsc/chunk/ChunkType;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlNodeTree;->newUnknown(Lcom/reandroid/arsc/chunk/ChunkType;)Lcom/reandroid/arsc/chunk/xml/ResXmlNode;

    move-result-object p0

    return-object p0

    .line 188
    :cond_0
    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlNodeTree;->newForNodeTypeName(Ljava/lang/String;)Lcom/reandroid/arsc/chunk/xml/ResXmlNode;

    move-result-object p0

    return-object p0
.end method

.method newForNodeTypeName(Ljava/lang/String;)Lcom/reandroid/arsc/chunk/xml/ResXmlNode;
    .locals 2

    .line 191
    sget-object v0, Lcom/reandroid/arsc/chunk/xml/ResXmlNodeTree;->JSON_node_type_element:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 192
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlNodeTree;->newElement()Lcom/reandroid/arsc/chunk/xml/ResXmlNode;

    move-result-object p0

    return-object p0

    .line 194
    :cond_0
    sget-object v0, Lcom/reandroid/arsc/chunk/xml/ResXmlNodeTree;->JSON_node_type_document:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 195
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlNodeTree;->newDocument()Lcom/reandroid/arsc/chunk/xml/ResXmlNode;

    move-result-object p0

    return-object p0

    .line 197
    :cond_1
    sget-object v0, Lcom/reandroid/arsc/chunk/xml/ResXmlNodeTree;->JSON_node_type_text:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2

    sget-object v0, Lcom/reandroid/arsc/chunk/xml/ResXmlNodeTree;->JSON_node_type_comment:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2

    .line 200
    new-instance p0, Lcom/reandroid/json/JSONException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Unknown node type name: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/reandroid/json/JSONException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 198
    :cond_2
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlNodeTree;->newText()Lcom/reandroid/arsc/chunk/xml/ResXmlNode;

    move-result-object p0

    return-object p0
.end method

.method newSimilarTo(Lcom/reandroid/arsc/chunk/xml/ResXmlNode;)Lcom/reandroid/arsc/chunk/xml/ResXmlNode;
    .locals 2

    .line 167
    invoke-virtual {p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlNode;->isElement()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 168
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlNodeTree;->newElement()Lcom/reandroid/arsc/chunk/xml/ResXmlNode;

    move-result-object p0

    return-object p0

    .line 170
    :cond_0
    invoke-virtual {p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlNode;->isText()Z

    move-result v0

    if-nez v0, :cond_3

    invoke-virtual {p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlNode;->isComment()Z

    move-result v0

    if-nez v0, :cond_3

    .line 173
    invoke-virtual {p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlNode;->isDocument()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 174
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlNodeTree;->newDocument()Lcom/reandroid/arsc/chunk/xml/ResXmlNode;

    move-result-object p0

    return-object p0

    .line 176
    :cond_1
    invoke-virtual {p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlNode;->isUnknown()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 177
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlNodeTree;->newUnknown()Lcom/reandroid/arsc/chunk/xml/ResXmlNode;

    move-result-object p0

    return-object p0

    .line 179
    :cond_2
    new-instance p0, Ljava/lang/RuntimeException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Unknown node class: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 171
    :cond_3
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlNodeTree;->newText()Lcom/reandroid/arsc/chunk/xml/ResXmlNode;

    move-result-object p0

    return-object p0
.end method

.method public abstract newText()Lcom/reandroid/arsc/chunk/xml/ResXmlNode;
.end method

.method newUnknown()Lcom/reandroid/arsc/chunk/xml/ResXmlNode;
    .locals 0

    const/4 p0, 0x0

    return-object p0
.end method

.method newUnknown(Lcom/reandroid/arsc/chunk/ChunkType;)Lcom/reandroid/arsc/chunk/xml/ResXmlNode;
    .locals 0

    const/4 p0, 0x0

    return-object p0
.end method

.method nodesFromJson(Lcom/reandroid/json/JSONObject;)V
    .locals 4

    .line 250
    sget-object v0, Lcom/reandroid/arsc/chunk/xml/ResXmlNodeTree;->JSON_nodes:Ljava/lang/String;

    invoke-virtual {p1, v0}, Lcom/reandroid/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lcom/reandroid/json/JSONArray;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 254
    invoke-virtual {p1}, Lcom/reandroid/json/JSONArray;->length()I

    move-result v0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_1

    .line 256
    invoke-virtual {p1, v1}, Lcom/reandroid/json/JSONArray;->getJSONObject(I)Lcom/reandroid/json/JSONObject;

    move-result-object v2

    .line 257
    sget-object v3, Lcom/reandroid/arsc/chunk/xml/ResXmlNodeTree;->JSON_node_type:Ljava/lang/String;

    invoke-virtual {v2, v3}, Lcom/reandroid/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 260
    invoke-virtual {p0, v2}, Lcom/reandroid/arsc/chunk/xml/ResXmlNodeTree;->newForNodeJson(Lcom/reandroid/json/JSONObject;)Lcom/reandroid/arsc/chunk/xml/ResXmlNode;

    move-result-object v3

    invoke-virtual {v3, v2}, Lcom/reandroid/arsc/chunk/xml/ResXmlNode;->fromJson(Lcom/reandroid/json/JSONObject;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 258
    :cond_0
    new-instance p0, Lcom/reandroid/json/JSONException;

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "Missing: "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v0, Lcom/reandroid/arsc/chunk/xml/ResXmlNodeTree;->JSON_node_type:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/reandroid/json/JSONException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_1
    return-void
.end method

.method nodesToJson()Lcom/reandroid/json/JSONArray;
    .locals 2

    .line 236
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlNodeTree;->iterator()Ljava/util/Iterator;

    move-result-object p0

    const/4 v0, 0x0

    .line 237
    :cond_0
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    .line 238
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/reandroid/arsc/chunk/xml/ResXmlNode;

    invoke-virtual {v1}, Lcom/reandroid/arsc/chunk/xml/ResXmlNode;->toJson()Lcom/reandroid/json/JSONObject;

    move-result-object v1

    if-eqz v1, :cond_0

    if-nez v0, :cond_1

    .line 243
    new-instance v0, Lcom/reandroid/json/JSONArray;

    invoke-direct {v0}, Lcom/reandroid/json/JSONArray;-><init>()V

    .line 245
    :cond_1
    invoke-virtual {v0, v1}, Lcom/reandroid/json/JSONArray;->put(Ljava/lang/Object;)Lcom/reandroid/json/JSONArray;

    goto :goto_0

    :cond_2
    return-object v0
.end method

.method onPreRemove()V
    .locals 0

    .line 149
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlNodeTree;->clear()V

    return-void
.end method

.method public recursive()Ljava/util/Iterator;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/arsc/chunk/xml/ResXmlNode;",
            ">;"
        }
    .end annotation

    .line 68
    new-instance v0, Lcom/reandroid/arsc/chunk/xml/ResXmlNodeTree$1;

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlNodeTree;->iterator()Ljava/util/Iterator;

    move-result-object v1

    invoke-direct {v0, p0, v1}, Lcom/reandroid/arsc/chunk/xml/ResXmlNodeTree$1;-><init>(Lcom/reandroid/arsc/chunk/xml/ResXmlNodeTree;Ljava/util/Iterator;)V

    return-object v0
.end method

.method public recursive(Ljava/lang/Class;)Ljava/util/Iterator;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Lcom/reandroid/arsc/chunk/xml/ResXmlNode;",
            ">(",
            "Ljava/lang/Class<",
            "TT;>;)",
            "Ljava/util/Iterator<",
            "TT;>;"
        }
    .end annotation

    .line 62
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlNodeTree;->recursive()Ljava/util/Iterator;

    move-result-object p0

    invoke-static {p0, p1}, Lcom/reandroid/utils/collection/InstanceIterator;->of(Ljava/util/Iterator;Ljava/lang/Class;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public recursive(Ljava/lang/Class;Ljava/util/function/Predicate;)Ljava/util/Iterator;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Lcom/reandroid/arsc/chunk/xml/ResXmlNode;",
            ">(",
            "Ljava/lang/Class<",
            "TT;>;",
            "Ljava/util/function/Predicate<",
            "-TT;>;)",
            "Ljava/util/Iterator<",
            "TT;>;"
        }
    .end annotation

    .line 65
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlNodeTree;->recursive()Ljava/util/Iterator;

    move-result-object p0

    invoke-static {p0, p1, p2}, Lcom/reandroid/utils/collection/InstanceIterator;->of(Ljava/util/Iterator;Ljava/lang/Class;Ljava/util/function/Predicate;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public remove(I)Lcom/reandroid/arsc/chunk/xml/ResXmlNode;
    .locals 0

    .line 117
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlNodeTree;->getNodeList()Lcom/reandroid/arsc/chunk/xml/ResXmlNodeList;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlNodeList;->remove(I)Lcom/reandroid/arsc/base/Block;

    move-result-object p0

    check-cast p0, Lcom/reandroid/arsc/chunk/xml/ResXmlNode;

    return-object p0
.end method

.method public bridge synthetic remove(I)Lcom/reandroid/xml/base/Node;
    .locals 0

    .line 35
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlNodeTree;->remove(I)Lcom/reandroid/arsc/chunk/xml/ResXmlNode;

    move-result-object p0

    return-object p0
.end method

.method public remove(Lcom/reandroid/arsc/chunk/xml/ResXmlNode;)Z
    .locals 0

    .line 113
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlNodeTree;->getNodeList()Lcom/reandroid/arsc/chunk/xml/ResXmlNodeList;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlNodeList;->remove(Lcom/reandroid/arsc/base/Block;)Z

    move-result p0

    return p0
.end method

.method public bridge synthetic remove(Lcom/reandroid/xml/base/Node;)Z
    .locals 0

    .line 35
    check-cast p1, Lcom/reandroid/arsc/chunk/xml/ResXmlNode;

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlNodeTree;->remove(Lcom/reandroid/arsc/chunk/xml/ResXmlNode;)Z

    move-result p0

    return p0
.end method

.method public removeIf(Ljava/util/function/Predicate;)Z
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/function/Predicate<",
            "-",
            "Lcom/reandroid/arsc/chunk/xml/ResXmlNode;",
            ">;)Z"
        }
    .end annotation

    .line 121
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlNodeTree;->getNodeList()Lcom/reandroid/arsc/chunk/xml/ResXmlNodeList;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlNodeList;->removeIf(Ljava/util/function/Predicate;)Z

    move-result p0

    return p0
.end method

.method public removeSelf()Z
    .locals 1

    .line 137
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlNodeTree;->getParentNode()Lcom/reandroid/arsc/chunk/xml/ResXmlNodeTree;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 139
    invoke-virtual {v0, p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlNodeTree;->remove(Lcom/reandroid/arsc/chunk/xml/ResXmlNode;)Z

    move-result p0

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public reversedIterator()Ljava/util/Iterator;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/arsc/chunk/xml/ResXmlNode;",
            ">;"
        }
    .end annotation

    .line 81
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlNodeTree;->getNodeList()Lcom/reandroid/arsc/chunk/xml/ResXmlNodeList;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlNodeList;->reversedIterator()Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public reversedRecursive()Ljava/util/Iterator;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/arsc/chunk/xml/ResXmlNode;",
            ">;"
        }
    .end annotation

    .line 84
    new-instance v0, Lcom/reandroid/arsc/chunk/xml/ResXmlNodeTree$2;

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlNodeTree;->reversedIterator()Ljava/util/Iterator;

    move-result-object v1

    invoke-direct {v0, p0, v1}, Lcom/reandroid/arsc/chunk/xml/ResXmlNodeTree$2;-><init>(Lcom/reandroid/arsc/chunk/xml/ResXmlNodeTree;Ljava/util/Iterator;)V

    return-object v0
.end method

.method serializeNodes(Lorg/xmlpull/v1/XmlSerializer;Z)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 228
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlNodeTree;->iterator()Ljava/util/Iterator;

    move-result-object p0

    .line 229
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 230
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/arsc/chunk/xml/ResXmlNode;

    invoke-virtual {v0, p1, p2}, Lcom/reandroid/arsc/chunk/xml/ResXmlNode;->serialize(Lorg/xmlpull/v1/XmlSerializer;Z)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public size()I
    .locals 0

    .line 50
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlNodeTree;->getNodeList()Lcom/reandroid/arsc/chunk/xml/ResXmlNodeList;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlNodeList;->size()I

    move-result p0

    return p0
.end method

.method public sort(Ljava/util/Comparator;)Z
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Comparator<",
            "-",
            "Lcom/reandroid/arsc/chunk/xml/ResXmlNode;",
            ">;)Z"
        }
    .end annotation

    .line 128
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlNodeTree;->getNodeList()Lcom/reandroid/arsc/chunk/xml/ResXmlNodeList;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlNodeList;->sort(Ljava/util/Comparator;)Z

    move-result p0

    return p0
.end method

.method public toString()Ljava/lang/String;
    .locals 0

    .line 281
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlNodeTree;->touchChildNodesForDebug()V

    .line 282
    invoke-super {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlNode;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method touchChildNodesForDebug()V
    .locals 1

    .line 264
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlNodeTree;->getParentNode()Lcom/reandroid/arsc/chunk/xml/ResXmlNodeTree;

    move-result-object v0

    iput-object v0, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlNodeTree;->PARENT_NODE:Lcom/reandroid/arsc/chunk/xml/ResXmlNode;

    .line 265
    iget-object v0, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlNodeTree;->CHILD_NODES:Ljava/util/List;

    if-nez v0, :cond_0

    .line 266
    new-instance v0, Lcom/reandroid/arsc/chunk/xml/ResXmlNodeTree$3;

    invoke-direct {v0, p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlNodeTree$3;-><init>(Lcom/reandroid/arsc/chunk/xml/ResXmlNodeTree;)V

    iput-object v0, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlNodeTree;->CHILD_NODES:Ljava/util/List;

    :cond_0
    return-void
.end method
