.class public Lcom/reandroid/arsc/chunk/xml/ResXmlElement;
.super Lcom/reandroid/arsc/chunk/xml/ResXmlDocumentOrElement;
.source "ResXmlElement.java"

# interfaces
.implements Lcom/reandroid/xml/base/Element;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/reandroid/arsc/chunk/xml/ResXmlDocumentOrElement;",
        "Lcom/reandroid/xml/base/Element<",
        "Lcom/reandroid/arsc/chunk/xml/ResXmlNode;",
        ">;"
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 43
    new-instance v0, Lcom/reandroid/arsc/chunk/xml/ResXmlElementChunk;

    invoke-direct {v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlElementChunk;-><init>()V

    invoke-direct {p0, v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocumentOrElement;-><init>(Lcom/reandroid/arsc/base/Block;)V

    return-void
.end method

.method private getAttributeArray()Lcom/reandroid/arsc/chunk/xml/ResXmlAttributeArray;
    .locals 0

    .line 381
    invoke-direct {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->getStartElement()Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement;->getResXmlAttributeArray()Lcom/reandroid/arsc/chunk/xml/ResXmlAttributeArray;

    move-result-object p0

    return-object p0
.end method

.method private getEndElement()Lcom/reandroid/arsc/chunk/xml/ResXmlEndElement;
    .locals 0

    .line 390
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->getChunk()Lcom/reandroid/arsc/chunk/xml/ResXmlElementChunk;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlElementChunk;->getEndElement()Lcom/reandroid/arsc/chunk/xml/ResXmlEndElement;

    move-result-object p0

    return-object p0
.end method

.method private getStartElement()Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement;
    .locals 0

    .line 384
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->getChunk()Lcom/reandroid/arsc/chunk/xml/ResXmlElementChunk;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlElementChunk;->getStartElement()Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement;

    move-result-object p0

    return-object p0
.end method

.method static synthetic lambda$removeAttributesWithId$0(ILcom/reandroid/arsc/chunk/xml/ResXmlAttribute;)Z
    .locals 0

    .line 127
    invoke-virtual {p1, p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->equalsNameId(I)Z

    move-result p0

    return p0
.end method

.method static synthetic lambda$removeAttributesWithName$1(Ljava/lang/String;Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;)Z
    .locals 0

    .line 130
    invoke-virtual {p1, p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->equalsNameWithNoId(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method private setNamespaceFromJson(Lcom/reandroid/json/JSONObject;)V
    .locals 4

    .line 445
    sget-object v0, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->JSON_uri:Ljava/lang/String;

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Lcom/reandroid/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 446
    sget-object v2, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->JSON_prefix:Ljava/lang/String;

    invoke-virtual {p1, v2, v1}, Lcom/reandroid/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 447
    const-string v1, ", but missing: "

    const-string v2, "="

    const-string v3, "Provided "

    if-nez v0, :cond_0

    if-eqz p1, :cond_0

    .line 448
    new-instance p0, Lcom/reandroid/json/JSONException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v3, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->JSON_prefix:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    sget-object v0, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->JSON_uri:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/reandroid/json/JSONException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_0
    if-nez p1, :cond_1

    if-eqz v0, :cond_1

    .line 452
    new-instance p0, Lcom/reandroid/json/JSONException;

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v3, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->JSON_uri:Ljava/lang/String;

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    sget-object v0, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->JSON_prefix:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/reandroid/json/JSONException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 455
    :cond_1
    invoke-virtual {p0, v0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->setNamespace(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public bridge synthetic autoSetAttributeNames()Z
    .locals 0

    .line 40
    invoke-super {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocumentOrElement;->autoSetAttributeNames()Z

    move-result p0

    return p0
.end method

.method autoSetLineNumber(I)I
    .locals 3

    add-int/lit8 p1, p1, 0x1

    .line 248
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->getNamespaces()Ljava/util/Iterator;

    move-result-object v0

    .line 249
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 250
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/reandroid/arsc/chunk/xml/ResXmlNamespace;

    invoke-interface {v1, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlNamespace;->setLineNumber(I)V

    goto :goto_0

    .line 252
    :cond_0
    invoke-direct {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->getStartElement()Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement;->setLineNumber(I)V

    .line 253
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->iterator()Ljava/util/Iterator;

    move-result-object v0

    move v1, p1

    .line 255
    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    .line 256
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/reandroid/arsc/chunk/xml/ResXmlNode;

    .line 257
    invoke-virtual {v2, v1}, Lcom/reandroid/arsc/chunk/xml/ResXmlNode;->autoSetLineNumber(I)I

    move-result v1

    goto :goto_1

    :cond_1
    if-eq p1, v1, :cond_2

    add-int/lit8 v1, v1, 0x1

    .line 262
    :cond_2
    invoke-direct {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->getEndElement()Lcom/reandroid/arsc/chunk/xml/ResXmlEndElement;

    move-result-object p0

    invoke-virtual {p0, v1}, Lcom/reandroid/arsc/chunk/xml/ResXmlEndElement;->setLineNumber(I)V

    return v1
.end method

.method public createAndroidAttribute(Ljava/lang/String;I)Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;
    .locals 0

    .line 346
    invoke-direct {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->getAttributeArray()Lcom/reandroid/arsc/chunk/xml/ResXmlAttributeArray;

    move-result-object p0

    invoke-virtual {p0, p1, p2}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttributeArray;->getOrCreateAndroidAttribute(Ljava/lang/String;I)Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;

    move-result-object p0

    return-object p0
.end method

.method public createAttribute(Ljava/lang/String;I)Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;
    .locals 0

    .line 349
    invoke-virtual {p0, p1, p2}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->newAttribute(Ljava/lang/String;I)Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;

    move-result-object p0

    return-object p0
.end method

.method public equalsName(Ljava/lang/String;)Z
    .locals 1

    const/4 v0, 0x0

    if-nez p1, :cond_1

    .line 59
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->getName()Ljava/lang/String;

    move-result-object p0

    if-nez p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    return v0

    .line 61
    :cond_1
    invoke-static {p1}, Lcom/reandroid/xml/XMLUtil;->splitName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 62
    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->getName(Z)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public bridge synthetic fixAttributeNames()V
    .locals 0

    .line 40
    invoke-super {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocumentOrElement;->fixAttributeNames()V

    return-void
.end method

.method public fixNamespaces()V
    .locals 2

    .line 553
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->getNamespaces()Ljava/util/Iterator;

    move-result-object v0

    .line 554
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 555
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespace;

    .line 556
    invoke-virtual {v1}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespace;->fixEmpty()V

    goto :goto_0

    .line 558
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->getAttributes()Ljava/util/Iterator;

    move-result-object v0

    .line 559
    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 560
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;

    invoke-virtual {v1}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->autoSetNamespace()Z

    goto :goto_1

    .line 562
    :cond_1
    invoke-super {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocumentOrElement;->fixNamespaces()V

    return-void
.end method

.method public bridge synthetic fromJson(Lcom/reandroid/json/JSONItem;)V
    .locals 0

    .line 40
    check-cast p1, Lcom/reandroid/json/JSONObject;

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->fromJson(Lcom/reandroid/json/JSONObject;)V

    return-void
.end method

.method public fromJson(Lcom/reandroid/json/JSONObject;)V
    .locals 2

    .line 488
    sget-object v0, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->JSON_name:Ljava/lang/String;

    invoke-virtual {p1, v0}, Lcom/reandroid/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->setName(Ljava/lang/String;)V

    .line 489
    sget-object v0, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->JSON_line:Ljava/lang/String;

    invoke-virtual {p1, v0}, Lcom/reandroid/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->setStartLineNumber(I)V

    .line 490
    sget-object v0, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->JSON_line:Ljava/lang/String;

    invoke-virtual {p1, v0}, Lcom/reandroid/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->setEndLineNumber(I)V

    .line 492
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->getNamespaceList()Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespaceList;

    move-result-object v0

    sget-object v1, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->JSON_namespaces:Ljava/lang/String;

    invoke-virtual {p1, v1}, Lcom/reandroid/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lcom/reandroid/json/JSONArray;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespaceList;->fromJson(Lcom/reandroid/json/JSONArray;)V

    .line 494
    invoke-direct {p0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->setNamespaceFromJson(Lcom/reandroid/json/JSONObject;)V

    .line 496
    sget-object v0, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->JSON_comment:Ljava/lang/String;

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Lcom/reandroid/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->setComment(Ljava/lang/String;)V

    .line 498
    invoke-direct {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->getAttributeArray()Lcom/reandroid/arsc/chunk/xml/ResXmlAttributeArray;

    move-result-object v0

    sget-object v1, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->JSON_attributes:Ljava/lang/String;

    invoke-virtual {p1, v1}, Lcom/reandroid/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lcom/reandroid/json/JSONArray;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttributeArray;->fromJson(Lcom/reandroid/json/JSONArray;)V

    .line 500
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->nodesFromJson(Lcom/reandroid/json/JSONObject;)V

    return-void
.end method

.method public getAttributeAt(I)Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;
    .locals 0

    .line 108
    invoke-direct {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->getAttributeArray()Lcom/reandroid/arsc/chunk/xml/ResXmlAttributeArray;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttributeArray;->get(I)Lcom/reandroid/arsc/base/Block;

    move-result-object p0

    check-cast p0, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;

    return-object p0
.end method

.method public bridge synthetic getAttributeAt(I)Lcom/reandroid/xml/base/Attribute;
    .locals 0

    .line 40
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->getAttributeAt(I)Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;

    move-result-object p0

    return-object p0
.end method

.method public getAttributeCount()I
    .locals 0

    .line 103
    invoke-direct {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->getAttributeArray()Lcom/reandroid/arsc/chunk/xml/ResXmlAttributeArray;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttributeArray;->size()I

    move-result p0

    return p0
.end method

.method public getAttributes()Ljava/util/Iterator;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;",
            ">;"
        }
    .end annotation

    .line 112
    invoke-direct {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->getAttributeArray()Lcom/reandroid/arsc/chunk/xml/ResXmlAttributeArray;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttributeArray;->clonedIterator()Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public getAttributes(Ljava/util/function/Predicate;)Ljava/util/Iterator;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/function/Predicate<",
            "-",
            "Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;",
            ">;)",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;",
            ">;"
        }
    .end annotation

    .line 115
    invoke-direct {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->getAttributeArray()Lcom/reandroid/arsc/chunk/xml/ResXmlAttributeArray;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttributeArray;->iterator(Ljava/util/function/Predicate;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method bridge synthetic getChunk()Lcom/reandroid/arsc/base/Block;
    .locals 0

    .line 40
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->getChunk()Lcom/reandroid/arsc/chunk/xml/ResXmlElementChunk;

    move-result-object p0

    return-object p0
.end method

.method getChunk()Lcom/reandroid/arsc/chunk/xml/ResXmlElementChunk;
    .locals 0

    .line 93
    invoke-super {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocumentOrElement;->getChunk()Lcom/reandroid/arsc/base/Block;

    move-result-object p0

    check-cast p0, Lcom/reandroid/arsc/chunk/xml/ResXmlElementChunk;

    return-object p0
.end method

.method public getClassAttribute()Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;
    .locals 0

    .line 374
    invoke-direct {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->getStartElement()Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement;->getClassAttributePosition()Lcom/reandroid/arsc/chunk/xml/ResXmlAttributePosition;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttributePosition;->getAttribute()Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;

    move-result-object p0

    return-object p0
.end method

.method public getComment()Ljava/lang/String;
    .locals 2

    .line 172
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->getStartComment()Ljava/lang/String;

    move-result-object v0

    .line 173
    invoke-static {v0}, Lcom/reandroid/utils/StringsUtil;->isEmpty(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 174
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->getEndComment()Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    return-object v0
.end method

.method public getDescendingParentsWithSelf()Ljava/util/Iterator;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/arsc/chunk/xml/ResXmlElement;",
            ">;"
        }
    .end annotation

    .line 315
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->getParentElementsWithSelf()Ljava/util/Iterator;

    move-result-object p0

    invoke-static {p0}, Lcom/reandroid/utils/collection/CollectionUtil;->reversedOf(Ljava/util/Iterator;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic getElement(Ljava/lang/String;)Lcom/reandroid/arsc/chunk/xml/ResXmlElement;
    .locals 0

    .line 40
    invoke-super {p0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocumentOrElement;->getElement(Ljava/lang/String;)Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic getElements()Ljava/util/Iterator;
    .locals 0

    .line 40
    invoke-super {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocumentOrElement;->getElements()Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic getElements(Ljava/lang/String;)Ljava/util/Iterator;
    .locals 0

    .line 40
    invoke-super {p0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocumentOrElement;->getElements(Ljava/lang/String;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic getElements(Ljava/util/function/Predicate;)Ljava/util/Iterator;
    .locals 0

    .line 40
    invoke-super {p0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocumentOrElement;->getElements(Ljava/util/function/Predicate;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic getElementsCount()I
    .locals 0

    .line 40
    invoke-super {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocumentOrElement;->getElementsCount()I

    move-result p0

    return p0
.end method

.method public bridge synthetic getElementsCount(Ljava/lang/String;)I
    .locals 0

    .line 40
    invoke-super {p0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocumentOrElement;->getElementsCount(Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method public bridge synthetic getElementsWithChild([Ljava/lang/String;)Ljava/util/Iterator;
    .locals 0

    .line 40
    invoke-super {p0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocumentOrElement;->getElementsWithChild([Ljava/lang/String;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public getEndComment()Ljava/lang/String;
    .locals 0

    .line 191
    invoke-direct {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->getEndElement()Lcom/reandroid/arsc/chunk/xml/ResXmlEndElement;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlEndElement;->getComment()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getEndLineNumber()I
    .locals 0

    .line 295
    invoke-direct {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->getEndElement()Lcom/reandroid/arsc/chunk/xml/ResXmlEndElement;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlEndElement;->getLineNumber()I

    move-result p0

    return p0
.end method

.method public getIdAttribute()Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;
    .locals 0

    .line 371
    invoke-direct {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->getStartElement()Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement;->getIdAttributePosition()Lcom/reandroid/arsc/chunk/xml/ResXmlAttributePosition;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttributePosition;->getAttribute()Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;

    move-result-object p0

    return-object p0
.end method

.method public getName()Ljava/lang/String;
    .locals 0

    .line 47
    invoke-direct {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->getStartElement()Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement;->getName()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getName(Z)Ljava/lang/String;
    .locals 0

    .line 51
    invoke-direct {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->getStartElement()Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement;->getName(Z)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getNamespace()Lcom/reandroid/arsc/chunk/xml/ResXmlNamespace;
    .locals 0

    .line 67
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->getChunk()Lcom/reandroid/arsc/chunk/xml/ResXmlElementChunk;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlElementChunk;->getStartElement()Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement;

    move-result-object p0

    .line 68
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement;->getResXmlStartNamespace()Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespace;

    move-result-object p0

    return-object p0
.end method

.method public getNamespace(Ljava/lang/String;Ljava/lang/String;)Lcom/reandroid/arsc/chunk/xml/ResXmlNamespace;
    .locals 0

    .line 157
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->getNamespaceList()Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespaceList;

    move-result-object p0

    invoke-virtual {p0, p1, p2}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespaceList;->get(Ljava/lang/String;Ljava/lang/String;)Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespace;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic getNamespace()Lcom/reandroid/common/Namespace;
    .locals 0

    .line 40
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->getNamespace()Lcom/reandroid/arsc/chunk/xml/ResXmlNamespace;

    move-result-object p0

    return-object p0
.end method

.method public getNamespaceAt(I)Lcom/reandroid/arsc/chunk/xml/ResXmlNamespace;
    .locals 0

    .line 138
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->getNamespaceList()Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespaceList;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespaceList;->get(I)Lcom/reandroid/arsc/base/Block;

    move-result-object p0

    check-cast p0, Lcom/reandroid/arsc/chunk/xml/ResXmlNamespace;

    return-object p0
.end method

.method public bridge synthetic getNamespaceAt(I)Lcom/reandroid/common/Namespace;
    .locals 0

    .line 40
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->getNamespaceAt(I)Lcom/reandroid/arsc/chunk/xml/ResXmlNamespace;

    move-result-object p0

    return-object p0
.end method

.method public getNamespaceCount()I
    .locals 0

    .line 134
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->getNamespaceList()Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespaceList;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespaceList;->size()I

    move-result p0

    return p0
.end method

.method public getNamespaceForPrefix(Ljava/lang/String;)Lcom/reandroid/arsc/chunk/xml/ResXmlNamespace;
    .locals 0

    .line 166
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->getNamespaceList()Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespaceList;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespaceList;->getForPrefix(Ljava/lang/String;)Lcom/reandroid/arsc/chunk/xml/ResXmlNamespace;

    move-result-object p0

    return-object p0
.end method

.method public getNamespaceForUri(Ljava/lang/String;)Lcom/reandroid/arsc/chunk/xml/ResXmlNamespace;
    .locals 0

    .line 163
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->getNamespaceList()Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespaceList;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespaceList;->getForUri(Ljava/lang/String;)Lcom/reandroid/arsc/chunk/xml/ResXmlNamespace;

    move-result-object p0

    return-object p0
.end method

.method getNamespaceForUriReference(I)Lcom/reandroid/arsc/chunk/xml/ResXmlNamespace;
    .locals 0

    .line 154
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->getNamespaceList()Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespaceList;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespaceList;->getForUriReference(I)Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespace;

    move-result-object p0

    return-object p0
.end method

.method getNamespaceList()Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespaceList;
    .locals 0

    .line 387
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->getChunk()Lcom/reandroid/arsc/chunk/xml/ResXmlElementChunk;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlElementChunk;->getStartNamespaceList()Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespaceList;

    move-result-object p0

    return-object p0
.end method

.method public getNamespaces()Ljava/util/Iterator;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/arsc/chunk/xml/ResXmlNamespace;",
            ">;"
        }
    .end annotation

    .line 142
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->getNamespaceList()Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespaceList;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespaceList;->getNamespaces()Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method getNodeList()Lcom/reandroid/arsc/chunk/xml/ResXmlNodeList;
    .locals 0

    .line 98
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->getChunk()Lcom/reandroid/arsc/chunk/xml/ResXmlElementChunk;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlElementChunk;->getNodeList()Lcom/reandroid/arsc/chunk/xml/ResXmlNodeList;

    move-result-object p0

    return-object p0
.end method

.method public getOrCreateAndroidAttribute(Ljava/lang/String;I)Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;
    .locals 0

    .line 337
    invoke-direct {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->getAttributeArray()Lcom/reandroid/arsc/chunk/xml/ResXmlAttributeArray;

    move-result-object p0

    invoke-virtual {p0, p1, p2}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttributeArray;->getOrCreateAndroidAttribute(Ljava/lang/String;I)Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;

    move-result-object p0

    return-object p0
.end method

.method public getOrCreateAttribute(Ljava/lang/String;I)Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;
    .locals 0

    .line 343
    invoke-direct {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->getAttributeArray()Lcom/reandroid/arsc/chunk/xml/ResXmlAttributeArray;

    move-result-object p0

    invoke-virtual {p0, p1, p2}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttributeArray;->getOrCreateAttribute(Ljava/lang/String;I)Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;

    move-result-object p0

    return-object p0
.end method

.method public getOrCreateAttribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;
    .locals 0

    .line 340
    invoke-direct {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->getAttributeArray()Lcom/reandroid/arsc/chunk/xml/ResXmlAttributeArray;

    move-result-object p0

    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttributeArray;->getOrCreateAttribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic getOrCreateElement(Ljava/lang/String;)Lcom/reandroid/arsc/chunk/xml/ResXmlElement;
    .locals 0

    .line 40
    invoke-super {p0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocumentOrElement;->getOrCreateElement(Ljava/lang/String;)Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic getOrCreateLastText()Lcom/reandroid/arsc/chunk/xml/ResXmlTextNode;
    .locals 0

    .line 40
    invoke-super {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocumentOrElement;->getOrCreateLastText()Lcom/reandroid/arsc/chunk/xml/ResXmlTextNode;

    move-result-object p0

    return-object p0
.end method

.method public getOrCreateNamespace(Ljava/lang/String;Ljava/lang/String;)Lcom/reandroid/arsc/chunk/xml/ResXmlNamespace;
    .locals 0

    .line 160
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->getNamespaceList()Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespaceList;

    move-result-object p0

    invoke-virtual {p0, p1, p2}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespaceList;->getOrCreate(Ljava/lang/String;Ljava/lang/String;)Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespace;

    move-result-object p0

    return-object p0
.end method

.method public getOrCreateNamespaceForPrefix(Ljava/lang/String;)Lcom/reandroid/arsc/chunk/xml/ResXmlNamespace;
    .locals 0

    .line 169
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->getNamespaceList()Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespaceList;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespaceList;->getOrCreateForPrefix(Ljava/lang/String;)Lcom/reandroid/arsc/chunk/xml/ResXmlNamespace;

    move-result-object p0

    return-object p0
.end method

.method public getParentDocument()Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;
    .locals 1

    .line 319
    const-class v0, Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->getParentInstance(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;

    return-object p0
.end method

.method public getParentElement()Lcom/reandroid/arsc/chunk/xml/ResXmlElement;
    .locals 1

    .line 302
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->getParentNode()Lcom/reandroid/arsc/chunk/xml/ResXmlNodeTree;

    move-result-object p0

    .line 303
    instance-of v0, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    if-eqz v0, :cond_0

    .line 304
    check-cast p0, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public getParentElementsWithSelf()Ljava/util/Iterator;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/arsc/chunk/xml/ResXmlElement;",
            ">;"
        }
    .end annotation

    .line 312
    const-class v0, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    const-class v1, Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;

    invoke-virtual {p0, v0, v1}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->visitParentNodes(Ljava/lang/Class;Ljava/lang/Class;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method getParserEvents()Ljava/util/Iterator;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/arsc/chunk/xml/ResXmlEvent;",
            ">;"
        }
    .end annotation

    .line 229
    invoke-static {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlEvent;->startTag(Lcom/reandroid/arsc/chunk/xml/ResXmlElement;)Lcom/reandroid/arsc/chunk/xml/ResXmlEvent;

    move-result-object v0

    .line 231
    invoke-static {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlEvent;->startComment(Lcom/reandroid/arsc/chunk/xml/ResXmlElement;)Lcom/reandroid/arsc/chunk/xml/ResXmlEvent;

    move-result-object v1

    invoke-static {v1}, Lcom/reandroid/utils/collection/SingleIterator;->of(Ljava/lang/Object;)Ljava/util/Iterator;

    move-result-object v1

    new-instance v2, Lcom/reandroid/arsc/chunk/xml/ResXmlElement$1;

    .line 233
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->iterator()Ljava/util/Iterator;

    move-result-object v3

    invoke-direct {v2, p0, v3}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement$1;-><init>(Lcom/reandroid/arsc/chunk/xml/ResXmlElement;Ljava/util/Iterator;)V

    .line 240
    invoke-static {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlEvent;->endComment(Lcom/reandroid/arsc/chunk/xml/ResXmlElement;)Lcom/reandroid/arsc/chunk/xml/ResXmlEvent;

    move-result-object v3

    .line 241
    invoke-static {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlEvent;->endTag(Lcom/reandroid/arsc/chunk/xml/ResXmlElement;)Lcom/reandroid/arsc/chunk/xml/ResXmlEvent;

    move-result-object p0

    invoke-static {p0}, Lcom/reandroid/utils/collection/SingleIterator;->of(Ljava/lang/Object;)Ljava/util/Iterator;

    move-result-object p0

    .line 240
    invoke-static {v3, p0}, Lcom/reandroid/utils/collection/CombiningIterator;->singleOne(Ljava/lang/Object;Ljava/util/Iterator;)Ljava/util/Iterator;

    move-result-object p0

    .line 227
    invoke-static {v0, v1, v2, p0}, Lcom/reandroid/utils/collection/CombiningIterator;->singleThree(Ljava/lang/Object;Ljava/util/Iterator;Ljava/util/Iterator;Ljava/util/Iterator;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public getPrefix()Ljava/lang/String;
    .locals 0

    .line 84
    invoke-direct {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->getStartElement()Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement;->getPrefix()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getRootElement()Lcom/reandroid/arsc/chunk/xml/ResXmlElement;
    .locals 0

    .line 309
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->getParentElementsWithSelf()Ljava/util/Iterator;

    move-result-object p0

    invoke-static {p0}, Lcom/reandroid/utils/collection/CollectionUtil;->getLast(Ljava/util/Iterator;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    return-object p0
.end method

.method public getStartComment()Ljava/lang/String;
    .locals 0

    .line 185
    invoke-direct {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->getStartElement()Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement;->getComment()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getStartLineNumber()I
    .locals 0

    .line 289
    invoke-direct {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->getStartElement()Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement;->getLineNumber()I

    move-result p0

    return p0
.end method

.method public getStringPool()Lcom/reandroid/arsc/pool/ResXmlStringPool;
    .locals 0

    .line 322
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->getParentDocument()Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 324
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;->getStringPool()Lcom/reandroid/arsc/pool/ResXmlStringPool;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public getStyleAttribute()Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;
    .locals 0

    .line 377
    invoke-direct {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->getStartElement()Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement;->getStyleAttributePosition()Lcom/reandroid/arsc/chunk/xml/ResXmlAttributePosition;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttributePosition;->getAttribute()Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic getTexts()Ljava/util/Iterator;
    .locals 0

    .line 40
    invoke-super {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocumentOrElement;->getTexts()Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic getTextsCount()I
    .locals 0

    .line 40
    invoke-super {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocumentOrElement;->getTextsCount()I

    move-result p0

    return p0
.end method

.method public getUri()Ljava/lang/String;
    .locals 0

    .line 88
    invoke-direct {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->getStartElement()Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement;->getUri()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getVisibleNamespaces()Ljava/util/Iterator;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/arsc/chunk/xml/ResXmlNamespace;",
            ">;"
        }
    .end annotation

    .line 151
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->getNamespaceList()Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespaceList;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespaceList;->getVisibleNamespaces()Ljava/util/Iterator;

    move-result-object p0

    invoke-static {p0}, Lcom/reandroid/utils/ObjectsUtil;->cast(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/Iterator;

    return-object p0
.end method

.method public hasAttribute(I)Z
    .locals 0

    .line 361
    invoke-direct {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->getAttributeArray()Lcom/reandroid/arsc/chunk/xml/ResXmlAttributeArray;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttributeArray;->searchAttributeByResourceId(I)Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;

    move-result-object p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public hasAttribute(Ljava/lang/String;)Z
    .locals 0

    .line 364
    invoke-direct {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->getAttributeArray()Lcom/reandroid/arsc/chunk/xml/ResXmlAttributeArray;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttributeArray;->searchAttributeByName(Ljava/lang/String;)Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;

    move-result-object p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public hasAttribute(Ljava/lang/String;Ljava/lang/String;)Z
    .locals 0

    .line 367
    invoke-direct {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->getAttributeArray()Lcom/reandroid/arsc/chunk/xml/ResXmlAttributeArray;

    move-result-object p0

    invoke-virtual {p0, p1, p2}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttributeArray;->searchAttribute(Ljava/lang/String;Ljava/lang/String;)Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;

    move-result-object p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public bridge synthetic hasElement()Z
    .locals 0

    .line 40
    invoke-super {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocumentOrElement;->hasElement()Z

    move-result p0

    return p0
.end method

.method public bridge synthetic hasText()Z
    .locals 0

    .line 40
    invoke-super {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocumentOrElement;->hasText()Z

    move-result p0

    return p0
.end method

.method public isElement()Z
    .locals 0

    const/4 p0, 0x1

    return p0
.end method

.method public isUndefined()Z
    .locals 1

    .line 330
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->size()I

    move-result v0

    if-nez v0, :cond_0

    .line 331
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->getAttributeCount()I

    move-result v0

    if-nez v0, :cond_0

    .line 332
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->getNamespaceCount()I

    move-result v0

    if-nez v0, :cond_0

    .line 333
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/reandroid/utils/StringsUtil;->isEmpty(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public bridge synthetic lastIndexOf(Ljava/lang/String;)I
    .locals 0

    .line 40
    invoke-super {p0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocumentOrElement;->lastIndexOf(Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method linkStringReferences()V
    .locals 1

    .line 221
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->getChunk()Lcom/reandroid/arsc/chunk/xml/ResXmlElementChunk;

    move-result-object v0

    invoke-virtual {v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlElementChunk;->linkStringReferences()V

    .line 222
    invoke-super {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocumentOrElement;->linkStringReferences()V

    return-void
.end method

.method public bridge synthetic listElements(Ljava/lang/String;)Ljava/util/List;
    .locals 0
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 40
    invoke-super {p0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocumentOrElement;->listElements(Ljava/lang/String;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public merge(Lcom/reandroid/arsc/chunk/xml/ResXmlNode;)V
    .locals 3

    if-ne p1, p0, :cond_0

    return-void

    .line 399
    :cond_0
    move-object v0, p1

    check-cast v0, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    const/4 v1, 0x0

    .line 401
    invoke-virtual {v0, v1}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->getName(Z)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->setName(Ljava/lang/String;)V

    .line 403
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->getNamespaceList()Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespaceList;

    move-result-object v1

    invoke-virtual {v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->getNamespaceList()Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespaceList;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespaceList;->merge(Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespaceList;)V

    .line 405
    invoke-virtual {v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->getNamespace()Lcom/reandroid/arsc/chunk/xml/ResXmlNamespace;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->setNamespace(Lcom/reandroid/common/Namespace;)V

    .line 407
    invoke-direct {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->getAttributeArray()Lcom/reandroid/arsc/chunk/xml/ResXmlAttributeArray;

    move-result-object v1

    invoke-direct {v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->getAttributeArray()Lcom/reandroid/arsc/chunk/xml/ResXmlAttributeArray;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttributeArray;->merge(Lcom/reandroid/arsc/chunk/xml/ResXmlAttributeArray;)V

    .line 409
    invoke-virtual {v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->getStartComment()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->setStartComment(Ljava/lang/String;)V

    .line 410
    invoke-virtual {v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->getEndComment()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->setEndComment(Ljava/lang/String;)V

    .line 412
    invoke-virtual {v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->getStartLineNumber()I

    move-result v1

    invoke-virtual {p0, v1}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->setStartLineNumber(I)V

    .line 414
    invoke-super {p0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocumentOrElement;->merge(Lcom/reandroid/arsc/chunk/xml/ResXmlNode;)V

    .line 416
    invoke-virtual {v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->getEndLineNumber()I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->setEndLineNumber(I)V

    return-void
.end method

.method public mergeWithName(Lcom/reandroid/arsc/refactor/ResourceMergeOption;Lcom/reandroid/arsc/chunk/xml/ResXmlNode;)V
    .locals 3

    if-ne p2, p0, :cond_0

    return-void

    .line 424
    :cond_0
    move-object v0, p2

    check-cast v0, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    const/4 v1, 0x0

    .line 426
    invoke-virtual {v0, v1}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->getName(Z)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->setName(Ljava/lang/String;)V

    .line 428
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->getNamespaceList()Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespaceList;

    move-result-object v1

    invoke-virtual {v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->getNamespaceList()Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespaceList;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespaceList;->merge(Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespaceList;)V

    .line 430
    invoke-virtual {v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->getNamespace()Lcom/reandroid/arsc/chunk/xml/ResXmlNamespace;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->setNamespace(Lcom/reandroid/common/Namespace;)V

    .line 432
    invoke-direct {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->getAttributeArray()Lcom/reandroid/arsc/chunk/xml/ResXmlAttributeArray;

    move-result-object v1

    invoke-direct {v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->getAttributeArray()Lcom/reandroid/arsc/chunk/xml/ResXmlAttributeArray;

    move-result-object v2

    invoke-virtual {v1, p1, v2}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttributeArray;->mergeWithName(Lcom/reandroid/arsc/refactor/ResourceMergeOption;Lcom/reandroid/arsc/chunk/xml/ResXmlAttributeArray;)V

    .line 434
    invoke-virtual {v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->getStartComment()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->setStartComment(Ljava/lang/String;)V

    .line 435
    invoke-virtual {v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->getEndComment()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->setEndComment(Ljava/lang/String;)V

    .line 437
    invoke-virtual {v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->getStartLineNumber()I

    move-result v1

    invoke-virtual {p0, v1}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->setStartLineNumber(I)V

    .line 439
    invoke-super {p0, p1, p2}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocumentOrElement;->mergeWithName(Lcom/reandroid/arsc/refactor/ResourceMergeOption;Lcom/reandroid/arsc/chunk/xml/ResXmlNode;)V

    .line 441
    invoke-virtual {v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->getEndLineNumber()I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->setEndLineNumber(I)V

    return-void
.end method

.method public newAttribute()Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;
    .locals 0

    .line 211
    invoke-direct {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->getAttributeArray()Lcom/reandroid/arsc/chunk/xml/ResXmlAttributeArray;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttributeArray;->createNext()Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;

    move-result-object p0

    return-object p0
.end method

.method public newAttribute(Ljava/lang/String;I)Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;
    .locals 0

    .line 214
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->newAttribute()Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;

    move-result-object p0

    .line 215
    invoke-virtual {p0, p1, p2}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->setName(Ljava/lang/String;I)V

    return-object p0
.end method

.method public bridge synthetic newAttribute()Lcom/reandroid/xml/base/Attribute;
    .locals 0

    .line 40
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->newAttribute()Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic newDocument()Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;
    .locals 0

    .line 40
    invoke-super {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocumentOrElement;->newDocument()Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic newElement()Lcom/reandroid/arsc/chunk/xml/ResXmlElement;
    .locals 0

    .line 40
    invoke-super {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocumentOrElement;->newElement()Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic newElement(Ljava/lang/String;)Lcom/reandroid/arsc/chunk/xml/ResXmlElement;
    .locals 0

    .line 40
    invoke-super {p0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocumentOrElement;->newElement(Ljava/lang/String;)Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic newElement()Lcom/reandroid/xml/base/Element;
    .locals 0

    .line 40
    invoke-super {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocumentOrElement;->newElement()Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic newElementAt(I)Lcom/reandroid/arsc/chunk/xml/ResXmlElement;
    .locals 0

    .line 40
    invoke-super {p0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocumentOrElement;->newElementAt(I)Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic newElementAt(ILjava/lang/String;)Lcom/reandroid/arsc/chunk/xml/ResXmlElement;
    .locals 0

    .line 40
    invoke-super {p0, p1, p2}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocumentOrElement;->newElementAt(ILjava/lang/String;)Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    move-result-object p0

    return-object p0
.end method

.method public newNamespace(Ljava/lang/String;Ljava/lang/String;)Lcom/reandroid/arsc/chunk/xml/ResXmlNamespace;
    .locals 0

    .line 207
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->getNamespaceList()Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespaceList;

    move-result-object p0

    invoke-virtual {p0, p1, p2}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespaceList;->createNext(Ljava/lang/String;Ljava/lang/String;)Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespace;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic newNamespace(Ljava/lang/String;Ljava/lang/String;)Lcom/reandroid/common/Namespace;
    .locals 0

    .line 40
    invoke-virtual {p0, p1, p2}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->newNamespace(Ljava/lang/String;Ljava/lang/String;)Lcom/reandroid/arsc/chunk/xml/ResXmlNamespace;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic newText()Lcom/reandroid/arsc/chunk/xml/ResXmlTextNode;
    .locals 0

    .line 40
    invoke-super {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocumentOrElement;->newText()Lcom/reandroid/arsc/chunk/xml/ResXmlTextNode;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic newText()Lcom/reandroid/xml/base/Text;
    .locals 0

    .line 40
    invoke-super {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocumentOrElement;->newText()Lcom/reandroid/arsc/chunk/xml/ResXmlTextNode;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic newUnknown()Lcom/reandroid/arsc/chunk/xml/UnknownResXmlNode;
    .locals 0

    .line 40
    invoke-super {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocumentOrElement;->newUnknown()Lcom/reandroid/arsc/chunk/xml/UnknownResXmlNode;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic newUnknown(Lcom/reandroid/arsc/chunk/ChunkType;)Lcom/reandroid/arsc/chunk/xml/UnknownResXmlNode;
    .locals 0

    .line 40
    invoke-super {p0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocumentOrElement;->newUnknown(Lcom/reandroid/arsc/chunk/ChunkType;)Lcom/reandroid/arsc/chunk/xml/UnknownResXmlNode;

    move-result-object p0

    return-object p0
.end method

.method nodeTypeName()Ljava/lang/String;
    .locals 0

    .line 459
    sget-object p0, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->JSON_node_type_element:Ljava/lang/String;

    return-object p0
.end method

.method onPreRemove()V
    .locals 0

    .line 567
    invoke-super {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocumentOrElement;->onPreRemove()V

    .line 568
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->getChunk()Lcom/reandroid/arsc/chunk/xml/ResXmlElementChunk;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlElementChunk;->onPreRemove()V

    return-void
.end method

.method public parse(Lorg/xmlpull/v1/XmlPullParser;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/xmlpull/v1/XmlPullParserException;
        }
    .end annotation

    const/4 v0, 0x2

    .line 527
    invoke-static {p1, v0}, Lcom/reandroid/xml/XMLUtil;->expectEvent(Lorg/xmlpull/v1/XmlPullParser;I)V

    .line 529
    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->getLineNumber()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->setStartLineNumber(I)V

    .line 530
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->getNamespaceList()Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespaceList;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespaceList;->parse(Lorg/xmlpull/v1/XmlPullParser;)V

    .line 531
    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->setName(Ljava/lang/String;)V

    .line 532
    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->getNamespace()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->getPrefix()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->setNamespace(Ljava/lang/String;Ljava/lang/String;)V

    .line 533
    invoke-direct {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->getAttributeArray()Lcom/reandroid/arsc/chunk/xml/ResXmlAttributeArray;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttributeArray;->parse(Lorg/xmlpull/v1/XmlPullParser;)V

    .line 535
    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->nextToken()I

    .line 536
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->parseInnerNodes(Lorg/xmlpull/v1/XmlPullParser;)V

    .line 538
    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->nextToken()I

    return-void
.end method

.method public bridge synthetic recursiveAttributes()Ljava/util/Iterator;
    .locals 0

    .line 40
    invoke-super {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocumentOrElement;->recursiveAttributes()Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic recursiveAttributes(Ljava/util/function/Predicate;)Ljava/util/Iterator;
    .locals 0

    .line 40
    invoke-super {p0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocumentOrElement;->recursiveAttributes(Ljava/util/function/Predicate;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic recursiveElements()Ljava/util/Iterator;
    .locals 0

    .line 40
    invoke-super {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocumentOrElement;->recursiveElements()Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic recursiveElements(Ljava/util/function/Predicate;)Ljava/util/Iterator;
    .locals 0

    .line 40
    invoke-super {p0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocumentOrElement;->recursiveElements(Ljava/util/function/Predicate;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public removeAttribute(Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;)Z
    .locals 0

    .line 118
    invoke-direct {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->getAttributeArray()Lcom/reandroid/arsc/chunk/xml/ResXmlAttributeArray;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttributeArray;->remove(Lcom/reandroid/arsc/base/Block;)Z

    move-result p0

    return p0
.end method

.method public removeAttributeAt(I)Z
    .locals 0

    .line 121
    invoke-direct {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->getAttributeArray()Lcom/reandroid/arsc/chunk/xml/ResXmlAttributeArray;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttributeArray;->remove(I)Lcom/reandroid/arsc/base/Block;

    move-result-object p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public removeAttributeIf(Ljava/util/function/Predicate;)Z
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/function/Predicate<",
            "-",
            "Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;",
            ">;)Z"
        }
    .end annotation

    .line 124
    invoke-direct {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->getAttributeArray()Lcom/reandroid/arsc/chunk/xml/ResXmlAttributeArray;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttributeArray;->removeIf(Ljava/util/function/Predicate;)Z

    move-result p0

    return p0
.end method

.method public removeAttributesWithId(I)Z
    .locals 1

    .line 127
    new-instance v0, Lcom/reandroid/arsc/chunk/xml/ResXmlElement$$ExternalSyntheticLambda0;

    invoke-direct {v0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement$$ExternalSyntheticLambda0;-><init>(I)V

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->removeAttributeIf(Ljava/util/function/Predicate;)Z

    move-result p0

    return p0
.end method

.method public removeAttributesWithName(Ljava/lang/String;)Z
    .locals 1

    .line 130
    new-instance v0, Lcom/reandroid/arsc/chunk/xml/ResXmlElement$$ExternalSyntheticLambda3;

    invoke-direct {v0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement$$ExternalSyntheticLambda3;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->removeAttributeIf(Ljava/util/function/Predicate;)Z

    move-result p0

    return p0
.end method

.method public bridge synthetic removeElementsIf(Ljava/util/function/Predicate;)Z
    .locals 0

    .line 40
    invoke-super {p0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocumentOrElement;->removeElementsIf(Ljava/util/function/Predicate;)Z

    move-result p0

    return p0
.end method

.method public removeNamespace(Lcom/reandroid/arsc/chunk/xml/ResXmlNamespace;)Z
    .locals 0

    .line 145
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->getNamespaceList()Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespaceList;

    move-result-object p0

    check-cast p1, Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespace;

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespaceList;->remove(Lcom/reandroid/arsc/base/Block;)Z

    move-result p0

    return p0
.end method

.method public removeNamespaceIf(Ljava/util/function/Predicate;)Z
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/function/Predicate<",
            "-",
            "Lcom/reandroid/arsc/chunk/xml/ResXmlNamespace;",
            ">;)Z"
        }
    .end annotation

    .line 148
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->getNamespaceList()Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespaceList;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespaceList;->removeIf(Ljava/util/function/Predicate;)Z

    move-result p0

    return p0
.end method

.method public bridge synthetic removeNullElements()Z
    .locals 0

    .line 40
    invoke-super {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocumentOrElement;->removeNullElements()Z

    move-result p0

    return p0
.end method

.method public removeUndefinedAttributes()V
    .locals 1

    .line 548
    new-instance v0, Lcom/reandroid/arsc/chunk/xml/ResXmlElement$$ExternalSyntheticLambda2;

    invoke-direct {v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement$$ExternalSyntheticLambda2;-><init>()V

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->removeAttributeIf(Ljava/util/function/Predicate;)Z

    .line 549
    invoke-super {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocumentOrElement;->removeUndefinedAttributes()V

    return-void
.end method

.method public removeUnusedNamespaces()V
    .locals 1

    .line 543
    new-instance v0, Lcom/reandroid/arsc/chunk/xml/ResXmlElement$$ExternalSyntheticLambda1;

    invoke-direct {v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement$$ExternalSyntheticLambda1;-><init>()V

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->removeNamespaceIf(Ljava/util/function/Predicate;)Z

    .line 544
    invoke-super {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocumentOrElement;->removeUnusedNamespaces()V

    return-void
.end method

.method public searchAttribute(Ljava/lang/String;Ljava/lang/String;)Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;
    .locals 0

    .line 358
    invoke-direct {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->getAttributeArray()Lcom/reandroid/arsc/chunk/xml/ResXmlAttributeArray;

    move-result-object p0

    invoke-virtual {p0, p1, p2}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttributeArray;->searchAttribute(Ljava/lang/String;Ljava/lang/String;)Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;

    move-result-object p0

    return-object p0
.end method

.method public searchAttributeByName(Ljava/lang/String;)Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;
    .locals 0

    .line 352
    invoke-direct {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->getAttributeArray()Lcom/reandroid/arsc/chunk/xml/ResXmlAttributeArray;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttributeArray;->searchAttributeByName(Ljava/lang/String;)Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;

    move-result-object p0

    return-object p0
.end method

.method public searchAttributeByResourceId(I)Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;
    .locals 0

    .line 355
    invoke-direct {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->getAttributeArray()Lcom/reandroid/arsc/chunk/xml/ResXmlAttributeArray;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttributeArray;->searchAttributeByResourceId(I)Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;

    move-result-object p0

    return-object p0
.end method

.method public serialize(Lorg/xmlpull/v1/XmlSerializer;Z)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x1

    .line 505
    invoke-static {p1, v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->setIndent(Lorg/xmlpull/v1/XmlSerializer;Z)V

    .line 506
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->getNamespaces()Ljava/util/Iterator;

    move-result-object v0

    .line 507
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 508
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/reandroid/arsc/chunk/xml/ResXmlNamespace;

    .line 509
    invoke-interface {v1}, Lcom/reandroid/arsc/chunk/xml/ResXmlNamespace;->getPrefix()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1}, Lcom/reandroid/arsc/chunk/xml/ResXmlNamespace;->getUri()Ljava/lang/String;

    move-result-object v1

    invoke-interface {p1, v2, v1}, Lorg/xmlpull/v1/XmlSerializer;->setPrefix(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 511
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->getStartComment()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, p1, v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->serializeComment(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;)V

    .line 513
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->getUri()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {p0, v1}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->getName(Z)Ljava/lang/String;

    move-result-object v2

    invoke-interface {p1, v0, v2}, Lorg/xmlpull/v1/XmlSerializer;->startTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 515
    invoke-direct {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->getAttributeArray()Lcom/reandroid/arsc/chunk/xml/ResXmlAttributeArray;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttributeArray;->serialize(Lorg/xmlpull/v1/XmlSerializer;Z)V

    .line 517
    invoke-virtual {p0, p1, p2}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->serializeNodes(Lorg/xmlpull/v1/XmlSerializer;Z)V

    .line 519
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->getUri()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p0, v1}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->getName(Z)Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, p2, v0}, Lorg/xmlpull/v1/XmlSerializer;->endTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 521
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->getEndComment()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p0, p1, p2}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->serializeComment(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;)V

    return-void
.end method

.method public setAttributesUnitSize(IZ)V
    .locals 1

    .line 199
    invoke-direct {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->getStartElement()Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement;

    move-result-object v0

    invoke-virtual {v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement;->getAttributeUnitSize()Lcom/reandroid/arsc/item/IntegerReference;

    move-result-object v0

    invoke-interface {v0, p1}, Lcom/reandroid/arsc/item/IntegerReference;->set(I)V

    if-eqz p2, :cond_0

    const/4 p2, 0x1

    .line 201
    invoke-super {p0, p1, p2}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocumentOrElement;->setAttributesUnitSize(IZ)V

    :cond_0
    return-void
.end method

.method public setComment(Ljava/lang/String;)V
    .locals 0

    .line 182
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->setStartComment(Ljava/lang/String;)V

    return-void
.end method

.method public setEndComment(Ljava/lang/String;)V
    .locals 0

    .line 194
    invoke-direct {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->getEndElement()Lcom/reandroid/arsc/chunk/xml/ResXmlEndElement;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlEndElement;->setComment(Ljava/lang/String;)V

    return-void
.end method

.method public setEndLineNumber(I)V
    .locals 0

    .line 298
    invoke-direct {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->getEndElement()Lcom/reandroid/arsc/chunk/xml/ResXmlEndElement;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlEndElement;->setLineNumber(I)V

    return-void
.end method

.method public setLineNumber(I)V
    .locals 0

    .line 286
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->setStartLineNumber(I)V

    return-void
.end method

.method public setName(Ljava/lang/String;)V
    .locals 0

    .line 55
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->getChunk()Lcom/reandroid/arsc/chunk/xml/ResXmlElementChunk;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlElementChunk;->setName(Ljava/lang/String;)V

    return-void
.end method

.method public setNamespace(Lcom/reandroid/common/Namespace;)V
    .locals 1

    if-eqz p1, :cond_0

    .line 74
    invoke-interface {p1}, Lcom/reandroid/common/Namespace;->getUri()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1}, Lcom/reandroid/common/Namespace;->getPrefix()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, v0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->setNamespace(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_0
    const/4 p1, 0x0

    .line 76
    invoke-virtual {p0, p1, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->setNamespace(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public setNamespace(Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 80
    invoke-direct {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->getStartElement()Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement;

    move-result-object p0

    invoke-virtual {p0, p1, p2}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement;->setTagNamespace(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public setStartComment(Ljava/lang/String;)V
    .locals 0

    .line 188
    invoke-direct {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->getStartElement()Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement;->setComment(Ljava/lang/String;)V

    return-void
.end method

.method public setStartLineNumber(I)V
    .locals 0

    .line 292
    invoke-direct {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->getStartElement()Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement;->setLineNumber(I)V

    return-void
.end method

.method public bridge synthetic toJson()Lcom/reandroid/json/JSONItem;
    .locals 0

    .line 40
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->toJson()Lcom/reandroid/json/JSONObject;

    move-result-object p0

    return-object p0
.end method

.method public toJson()Lcom/reandroid/json/JSONObject;
    .locals 3

    .line 463
    new-instance v0, Lcom/reandroid/json/JSONObject;

    invoke-direct {v0}, Lcom/reandroid/json/JSONObject;-><init>()V

    .line 465
    sget-object v1, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->JSON_node_type:Ljava/lang/String;

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->nodeTypeName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/reandroid/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lcom/reandroid/json/JSONObject;

    .line 467
    sget-object v1, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->JSON_namespaces:Ljava/lang/String;

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->getNamespaceList()Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespaceList;

    move-result-object v2

    invoke-virtual {v2}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespaceList;->toJson()Lcom/reandroid/json/JSONArray;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/reandroid/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lcom/reandroid/json/JSONObject;

    .line 469
    sget-object v1, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->JSON_name:Ljava/lang/String;

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/reandroid/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lcom/reandroid/json/JSONObject;

    .line 471
    sget-object v1, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->JSON_uri:Ljava/lang/String;

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->getUri()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/reandroid/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lcom/reandroid/json/JSONObject;

    .line 472
    sget-object v1, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->JSON_prefix:Ljava/lang/String;

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->getPrefix()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/reandroid/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lcom/reandroid/json/JSONObject;

    .line 474
    sget-object v1, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->JSON_line:Ljava/lang/String;

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->getStartLineNumber()I

    move-result v2

    invoke-virtual {v0, v1, v2}, Lcom/reandroid/json/JSONObject;->put(Ljava/lang/String;I)Lcom/reandroid/json/JSONObject;

    .line 475
    sget-object v1, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->JSON_line_end:Ljava/lang/String;

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->getEndLineNumber()I

    move-result v2

    invoke-virtual {v0, v1, v2}, Lcom/reandroid/json/JSONObject;->put(Ljava/lang/String;I)Lcom/reandroid/json/JSONObject;

    .line 477
    sget-object v1, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->JSON_comment:Ljava/lang/String;

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->getComment()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/reandroid/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lcom/reandroid/json/JSONObject;

    .line 479
    sget-object v1, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->JSON_attributes:Ljava/lang/String;

    invoke-direct {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->getAttributeArray()Lcom/reandroid/arsc/chunk/xml/ResXmlAttributeArray;

    move-result-object v2

    invoke-virtual {v2}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttributeArray;->toJson()Lcom/reandroid/json/JSONArray;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/reandroid/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lcom/reandroid/json/JSONObject;

    .line 481
    sget-object v1, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->JSON_nodes:Ljava/lang/String;

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->nodesToJson()Lcom/reandroid/json/JSONArray;

    move-result-object p0

    invoke-virtual {v0, v1, p0}, Lcom/reandroid/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lcom/reandroid/json/JSONObject;

    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .locals 5

    .line 573
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->touchChildNodesForDebug()V

    .line 574
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "<"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const/4 v1, 0x1

    .line 576
    invoke-virtual {p0, v1}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->getName(Z)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 577
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->getNamespaces()Ljava/util/Iterator;

    move-result-object v1

    .line 578
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    const/16 v3, 0x20

    .line 580
    invoke-static {v3}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    move-result-object v4

    if-eqz v2, :cond_0

    .line 579
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 580
    invoke-static {v1, v4}, Lcom/reandroid/utils/StringsUtil;->join(Ljava/util/Iterator;Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 582
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->getAttributes()Ljava/util/Iterator;

    move-result-object p0

    .line 583
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 584
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 585
    invoke-static {p0, v4}, Lcom/reandroid/utils/StringsUtil;->join(Ljava/util/Iterator;Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_1
    const/16 p0, 0x3e

    .line 587
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 588
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public toXml(Z)Lcom/reandroid/xml/XMLElement;
    .locals 4

    .line 267
    new-instance v0, Lcom/reandroid/xml/XMLElement;

    invoke-direct {v0}, Lcom/reandroid/xml/XMLElement;-><init>()V

    const/4 v1, 0x0

    .line 268
    invoke-virtual {p0, v1}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->getName(Z)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/reandroid/xml/XMLElement;->setName(Ljava/lang/String;)V

    .line 269
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->getNamespaces()Ljava/util/Iterator;

    move-result-object v1

    .line 270
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 271
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/reandroid/arsc/chunk/xml/ResXmlNamespace;

    .line 272
    invoke-interface {v2}, Lcom/reandroid/arsc/chunk/xml/ResXmlNamespace;->getUri()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v2}, Lcom/reandroid/arsc/chunk/xml/ResXmlNamespace;->getPrefix()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v3, v2}, Lcom/reandroid/xml/XMLElement;->addNamespace(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 274
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->getNamespace()Lcom/reandroid/arsc/chunk/xml/ResXmlNamespace;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/reandroid/xml/XMLElement;->setNamespace(Lcom/reandroid/common/Namespace;)V

    .line 275
    invoke-direct {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->getAttributeArray()Lcom/reandroid/arsc/chunk/xml/ResXmlAttributeArray;

    move-result-object p0

    invoke-virtual {p0, v0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttributeArray;->toXml(Lcom/reandroid/xml/XMLElement;Z)V

    return-object v0
.end method

.method public bridge synthetic toXml(Z)Lcom/reandroid/xml/XMLNode;
    .locals 0

    .line 40
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->toXml(Z)Lcom/reandroid/xml/XMLElement;

    move-result-object p0

    return-object p0
.end method
