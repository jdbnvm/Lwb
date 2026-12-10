.class public Lcom/reandroid/arsc/chunk/xml/ResXmlAttributeArray;
.super Lcom/reandroid/arsc/container/CountedBlockList;
.source "ResXmlAttributeArray.java"

# interfaces
.implements Lcom/reandroid/json/JSONConvert;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/reandroid/arsc/chunk/xml/ResXmlAttributeArray$AttributesCreator;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/reandroid/arsc/container/CountedBlockList<",
        "Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;",
        ">;",
        "Lcom/reandroid/json/JSONConvert<",
        "Lcom/reandroid/json/JSONArray;",
        ">;"
    }
.end annotation


# direct methods
.method public constructor <init>(Lcom/reandroid/arsc/item/IntegerReference;Lcom/reandroid/arsc/item/IntegerReference;)V
    .locals 1

    .line 42
    new-instance v0, Lcom/reandroid/arsc/chunk/xml/ResXmlAttributeArray$AttributesCreator;

    invoke-direct {v0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttributeArray$AttributesCreator;-><init>(Lcom/reandroid/arsc/item/IntegerReference;)V

    invoke-direct {p0, v0, p2}, Lcom/reandroid/arsc/container/CountedBlockList;-><init>(Lcom/reandroid/arsc/base/Creator;Lcom/reandroid/arsc/item/IntegerReference;)V

    return-void
.end method

.method private computePositionalAttributes()V
    .locals 1

    .line 58
    invoke-direct {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttributeArray;->getStartElement()Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement;

    move-result-object p0

    .line 60
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement;->getIdAttributePosition()Lcom/reandroid/arsc/chunk/xml/ResXmlAttributePosition;

    move-result-object v0

    invoke-virtual {v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttributePosition;->computePosition()V

    .line 61
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement;->getClassAttributePosition()Lcom/reandroid/arsc/chunk/xml/ResXmlAttributePosition;

    move-result-object v0

    invoke-virtual {v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttributePosition;->computePosition()V

    .line 62
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement;->getStyleAttributePosition()Lcom/reandroid/arsc/chunk/xml/ResXmlAttributePosition;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttributePosition;->computePosition()V

    return-void
.end method

.method private element()Lcom/reandroid/arsc/chunk/xml/ResXmlElement;
    .locals 1

    .line 109
    const-class v0, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttributeArray;->getParentInstance(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    return-object p0
.end method

.method private getPosition(I)Lcom/reandroid/arsc/chunk/xml/ResXmlAttributePosition;
    .locals 1

    const/4 v0, -0x1

    if-eq p1, v0, :cond_2

    .line 66
    invoke-direct {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttributeArray;->getStartElement()Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement;

    move-result-object p0

    .line 67
    sget v0, Lcom/reandroid/arsc/chunk/xml/ResXmlAttributePosition;->TYPE_ID:I

    if-ne p1, v0, :cond_0

    .line 68
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement;->getIdAttributePosition()Lcom/reandroid/arsc/chunk/xml/ResXmlAttributePosition;

    move-result-object p0

    return-object p0

    .line 70
    :cond_0
    sget v0, Lcom/reandroid/arsc/chunk/xml/ResXmlAttributePosition;->TYPE_CLASS:I

    if-ne p1, v0, :cond_1

    .line 71
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement;->getClassAttributePosition()Lcom/reandroid/arsc/chunk/xml/ResXmlAttributePosition;

    move-result-object p0

    return-object p0

    .line 73
    :cond_1
    sget v0, Lcom/reandroid/arsc/chunk/xml/ResXmlAttributePosition;->TYPE_STYLE:I

    if-ne p1, v0, :cond_2

    .line 74
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement;->getStyleAttributePosition()Lcom/reandroid/arsc/chunk/xml/ResXmlAttributePosition;

    move-result-object p0

    return-object p0

    .line 77
    :cond_2
    invoke-static {}, Lcom/reandroid/utils/ObjectsUtil;->getNull()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/reandroid/arsc/chunk/xml/ResXmlAttributePosition;

    return-object p0
.end method

.method private getPosition(Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;)Lcom/reandroid/arsc/chunk/xml/ResXmlAttributePosition;
    .locals 2

    .line 80
    invoke-direct {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttributeArray;->getStartElement()Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement;

    move-result-object p0

    .line 81
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement;->getIdAttributePosition()Lcom/reandroid/arsc/chunk/xml/ResXmlAttributePosition;

    move-result-object v0

    .line 82
    invoke-virtual {v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttributePosition;->getAttribute()Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;

    move-result-object v1

    if-ne v1, p1, :cond_0

    return-object v0

    .line 85
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement;->getClassAttributePosition()Lcom/reandroid/arsc/chunk/xml/ResXmlAttributePosition;

    move-result-object v0

    .line 86
    invoke-virtual {v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttributePosition;->getAttribute()Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;

    move-result-object v1

    if-ne v1, p1, :cond_1

    return-object v0

    .line 89
    :cond_1
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement;->getStyleAttributePosition()Lcom/reandroid/arsc/chunk/xml/ResXmlAttributePosition;

    move-result-object p0

    .line 90
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttributePosition;->getAttribute()Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;

    move-result-object v0

    if-ne v0, p1, :cond_2

    return-object p0

    :cond_2
    const/4 p0, 0x0

    return-object p0
.end method

.method private getStartElement()Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement;
    .locals 1

    .line 106
    const-class v0, Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement;

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttributeArray;->getParentInstance(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement;

    return-object p0
.end method

.method private linkPositionalAttribute(Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;)V
    .locals 1

    .line 96
    invoke-static {p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttributePosition;->getPositionType(Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;)I

    move-result v0

    invoke-direct {p0, v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttributeArray;->getPosition(I)Lcom/reandroid/arsc/chunk/xml/ResXmlAttributePosition;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 98
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttributePosition;->setAttribute(Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;)V

    :cond_0
    return-void
.end method

.method private mergePositionalAttribute(Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;Lcom/reandroid/arsc/chunk/xml/ResXmlAttributeArray;Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;)V
    .locals 0

    .line 249
    invoke-direct {p2, p3}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttributeArray;->getPosition(Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;)Lcom/reandroid/arsc/chunk/xml/ResXmlAttributePosition;

    move-result-object p2

    if-eqz p2, :cond_0

    .line 251
    invoke-virtual {p2}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttributePosition;->type()I

    move-result p2

    invoke-direct {p0, p2}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttributeArray;->getPosition(I)Lcom/reandroid/arsc/chunk/xml/ResXmlAttributePosition;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttributePosition;->setAttribute(Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;)V

    :cond_0
    return-void
.end method

.method private searchAttribute(Ljava/lang/String;I)Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;
    .locals 0

    if-nez p2, :cond_0

    .line 175
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttributeArray;->searchAttributeByName(Ljava/lang/String;)Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;

    move-result-object p0

    return-object p0

    .line 177
    :cond_0
    invoke-virtual {p0, p2}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttributeArray;->searchAttributeByResourceId(I)Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public clear()V
    .locals 0

    .line 143
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttributeArray;->clearChildes()V

    .line 144
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttributeArray;->updateCountReference()V

    return-void
.end method

.method public bridge synthetic createNext()Lcom/reandroid/arsc/base/Block;
    .locals 0

    .line 38
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttributeArray;->createNext()Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;

    move-result-object p0

    return-object p0
.end method

.method public createNext()Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;
    .locals 1

    .line 114
    invoke-super {p0}, Lcom/reandroid/arsc/container/CountedBlockList;->createNext()Lcom/reandroid/arsc/base/Block;

    move-result-object v0

    check-cast v0, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;

    .line 115
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttributeArray;->updateCountReference()V

    return-object v0
.end method

.method public fromJson(Lcom/reandroid/json/JSONArray;)V
    .locals 5

    if-eqz p1, :cond_1

    .line 262
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttributeArray;->size()I

    move-result v0

    .line 263
    invoke-virtual {p1}, Lcom/reandroid/json/JSONArray;->length()I

    move-result v1

    add-int v2, v0, v1

    .line 264
    invoke-virtual {p0, v2}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttributeArray;->setSize(I)V

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_0

    add-int v3, v0, v2

    .line 266
    invoke-virtual {p0, v3}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttributeArray;->get(I)Lcom/reandroid/arsc/base/Block;

    move-result-object v3

    check-cast v3, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;

    invoke-virtual {p1, v2}, Lcom/reandroid/json/JSONArray;->getJSONObject(I)Lcom/reandroid/json/JSONObject;

    move-result-object v4

    invoke-virtual {v3, v4}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->fromJson(Lcom/reandroid/json/JSONObject;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 268
    :cond_0
    invoke-direct {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttributeArray;->computePositionalAttributes()V

    .line 269
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttributeArray;->sort()V

    :cond_1
    return-void
.end method

.method public bridge synthetic fromJson(Lcom/reandroid/json/JSONItem;)V
    .locals 0

    .line 38
    check-cast p1, Lcom/reandroid/json/JSONArray;

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttributeArray;->fromJson(Lcom/reandroid/json/JSONArray;)V

    return-void
.end method

.method public getOrCreateAndroidAttribute(Ljava/lang/String;I)Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;
    .locals 2

    .line 148
    sget-object v0, Lcom/reandroid/common/Namespace;->URI_ANDROID:Ljava/lang/String;

    sget-object v1, Lcom/reandroid/common/Namespace;->PREFIX_ANDROID:Ljava/lang/String;

    invoke-virtual {p0, v0, v1, p1, p2}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttributeArray;->getOrCreateAttribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;

    move-result-object p0

    return-object p0
.end method

.method public getOrCreateAttribute(Ljava/lang/String;I)Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;
    .locals 1

    .line 165
    invoke-direct {p0, p1, p2}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttributeArray;->searchAttribute(Ljava/lang/String;I)Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;

    move-result-object v0

    if-nez v0, :cond_0

    .line 167
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttributeArray;->createNext()Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;

    move-result-object v0

    .line 168
    invoke-virtual {v0, p1, p2}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->setName(Ljava/lang/String;I)V

    .line 169
    invoke-direct {p0, v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttributeArray;->linkPositionalAttribute(Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;)V

    :cond_0
    return-object v0
.end method

.method public getOrCreateAttribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;
    .locals 1

    .line 155
    invoke-direct {p0, p3, p4}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttributeArray;->searchAttribute(Ljava/lang/String;I)Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;

    move-result-object v0

    if-nez v0, :cond_0

    .line 157
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttributeArray;->createNext()Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;

    move-result-object v0

    .line 158
    invoke-virtual {v0, p3, p4}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->setName(Ljava/lang/String;I)V

    .line 159
    invoke-virtual {v0, p1, p2}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->setNamespace(Ljava/lang/String;Ljava/lang/String;)Z

    .line 160
    invoke-direct {p0, v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttributeArray;->linkPositionalAttribute(Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;)V

    :cond_0
    return-object v0
.end method

.method public isEmpty()Z
    .locals 0

    .line 46
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttributeArray;->size()I

    move-result p0

    if-nez p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public merge(Lcom/reandroid/arsc/chunk/xml/ResXmlAttributeArray;)V
    .locals 3

    .line 231
    invoke-virtual {p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttributeArray;->iterator()Ljava/util/Iterator;

    move-result-object v0

    .line 232
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 233
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;

    .line 234
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttributeArray;->createNext()Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;

    move-result-object v2

    .line 235
    invoke-virtual {v2, v1}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->merge(Lcom/reandroid/arsc/value/ValueItem;)V

    .line 236
    invoke-direct {p0, v2, p1, v1}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttributeArray;->mergePositionalAttribute(Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;Lcom/reandroid/arsc/chunk/xml/ResXmlAttributeArray;Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public mergeWithName(Lcom/reandroid/arsc/refactor/ResourceMergeOption;Lcom/reandroid/arsc/chunk/xml/ResXmlAttributeArray;)V
    .locals 3

    .line 240
    invoke-virtual {p2}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttributeArray;->iterator()Ljava/util/Iterator;

    move-result-object v0

    .line 241
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 242
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;

    .line 243
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttributeArray;->createNext()Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;

    move-result-object v2

    .line 244
    invoke-virtual {v2, p1, v1}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->mergeWithName(Lcom/reandroid/arsc/refactor/ResourceMergeOption;Lcom/reandroid/arsc/value/ValueItem;)V

    .line 245
    invoke-direct {p0, v2, p2, v1}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttributeArray;->mergePositionalAttribute(Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;Lcom/reandroid/arsc/chunk/xml/ResXmlAttributeArray;Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public bridge synthetic onPreRemove(Lcom/reandroid/arsc/base/Block;)V
    .locals 0

    .line 38
    check-cast p1, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttributeArray;->onPreRemove(Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;)V

    return-void
.end method

.method public onPreRemove(Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;)V
    .locals 1

    .line 222
    invoke-super {p0, p1}, Lcom/reandroid/arsc/container/CountedBlockList;->onPreRemove(Lcom/reandroid/arsc/base/Block;)V

    .line 223
    invoke-direct {p0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttributeArray;->getPosition(Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;)Lcom/reandroid/arsc/chunk/xml/ResXmlAttributePosition;

    move-result-object p0

    if-eqz p0, :cond_0

    const/4 v0, 0x0

    .line 225
    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttributePosition;->setAttribute(Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;)V

    .line 227
    :cond_0
    invoke-virtual {p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->onRemoved()V

    return-void
.end method

.method public onReadBytes(Lcom/reandroid/arsc/io/BlockReader;)V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 129
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttributeArray;->getCountReference()Lcom/reandroid/arsc/item/IntegerReference;

    move-result-object v0

    invoke-interface {v0}, Lcom/reandroid/arsc/item/IntegerReference;->get()I

    move-result v0

    .line 130
    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttributeArray;->setSize(I)V

    if-eqz v0, :cond_0

    .line 132
    invoke-direct {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttributeArray;->getStartElement()Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement;

    move-result-object v1

    invoke-virtual {v1}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement;->getAttributeUnitSize()Lcom/reandroid/arsc/item/IntegerReference;

    move-result-object v1

    invoke-interface {v1}, Lcom/reandroid/arsc/item/IntegerReference;->get()I

    move-result v1

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_0

    .line 134
    invoke-virtual {p0, v2}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttributeArray;->get(I)Lcom/reandroid/arsc/base/Block;

    move-result-object v3

    check-cast v3, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;

    .line 135
    invoke-virtual {v3, v1}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->setAttributesUnitSize(I)V

    .line 136
    invoke-virtual {p1}, Lcom/reandroid/arsc/io/BlockReader;->getPosition()I

    move-result v4

    .line 137
    invoke-virtual {v3, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->readBytes(Lcom/reandroid/arsc/io/BlockReader;)V

    add-int/2addr v4, v1

    .line 138
    invoke-virtual {p1, v4}, Lcom/reandroid/arsc/io/BlockReader;->seek(I)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public parse(Lorg/xmlpull/v1/XmlPullParser;)V
    .locals 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 284
    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeCount()I

    move-result v0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_4

    .line 286
    invoke-interface {p1, v1}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeName(I)Ljava/lang/String;

    move-result-object v2

    .line 287
    invoke-static {v2}, Lcom/reandroid/xml/XMLUtil;->splitPrefix(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 288
    invoke-static {v2}, Lcom/reandroid/xml/XMLUtil;->splitName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    .line 289
    invoke-interface {p1, v1}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(I)Ljava/lang/String;

    move-result-object v9

    .line 290
    invoke-static {v9, v3}, Lcom/reandroid/common/Namespace;->isValidNamespace(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_3

    if-nez v3, :cond_0

    .line 294
    invoke-interface {p1, v1}, Lorg/xmlpull/v1/XmlPullParser;->getAttributePrefix(I)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/reandroid/utils/StringsUtil;->emptyToNull(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    :cond_0
    move-object v7, v3

    if-eqz v7, :cond_1

    .line 298
    invoke-interface {p1, v1}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeNamespace(I)Ljava/lang/String;

    move-result-object v2

    .line 299
    invoke-static {v2}, Lcom/reandroid/utils/StringsUtil;->isEmpty(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_2

    .line 300
    invoke-direct {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttributeArray;->element()Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    move-result-object v3

    invoke-virtual {v3, v7}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->getNamespaceForPrefix(Ljava/lang/String;)Lcom/reandroid/arsc/chunk/xml/ResXmlNamespace;

    move-result-object v3

    if-eqz v3, :cond_2

    .line 302
    invoke-interface {v3}, Lcom/reandroid/arsc/chunk/xml/ResXmlNamespace;->getUri()Ljava/lang/String;

    move-result-object v2

    goto :goto_1

    :cond_1
    const/4 v2, 0x0

    :cond_2
    :goto_1
    move-object v6, v2

    .line 309
    :try_start_0
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttributeArray;->createNext()Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;

    move-result-object v4

    const/4 v5, 0x0

    invoke-virtual/range {v4 .. v9}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->encode(ZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    :cond_3
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :catch_0
    move-exception v0

    move-object p0, v0

    .line 311
    new-instance v0, Ljava/io/IOException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {p1}, Lcom/reandroid/xml/XMLUtil;->getSimplePositionDescription(Lorg/xmlpull/v1/XmlPullParser;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, "\n"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p0}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1, p0}, Ljava/io/IOException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v0

    :cond_4
    if-eqz v0, :cond_5

    .line 315
    invoke-direct {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttributeArray;->computePositionalAttributes()V

    .line 316
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttributeArray;->sort()V

    :cond_5
    return-void
.end method

.method public searchAttribute(Ljava/lang/String;Ljava/lang/String;)Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;
    .locals 4

    .line 211
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttributeArray;->size()I

    move-result v0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_1

    .line 213
    invoke-virtual {p0, v1}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttributeArray;->get(I)Lcom/reandroid/arsc/base/Block;

    move-result-object v2

    check-cast v2, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;

    .line 214
    invoke-virtual {v2, p1, p2}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->isEqual(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_0

    return-object v2

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method public searchAttributeByName(Ljava/lang/String;)Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;
    .locals 5

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return-object v0

    .line 184
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttributeArray;->size()I

    move-result v1

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_3

    .line 186
    invoke-virtual {p0, v2}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttributeArray;->get(I)Lcom/reandroid/arsc/base/Block;

    move-result-object v3

    check-cast v3, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;

    .line 187
    invoke-virtual {v3, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->equalsName(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_2

    .line 188
    invoke-virtual {v3}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getNameId()I

    move-result v0

    if-eqz v0, :cond_1

    move-object v0, v3

    goto :goto_1

    :cond_1
    return-object v3

    :cond_2
    :goto_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_3
    return-object v0
.end method

.method public searchAttributeByResourceId(I)Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;
    .locals 5

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return-object v0

    .line 201
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttributeArray;->size()I

    move-result v1

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_2

    .line 203
    invoke-virtual {p0, v2}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttributeArray;->get(I)Lcom/reandroid/arsc/base/Block;

    move-result-object v3

    check-cast v3, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;

    .line 204
    invoke-virtual {v3}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getNameId()I

    move-result v4

    if-ne p1, v4, :cond_1

    return-object v3

    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_2
    return-object v0
.end method

.method public serialize(Lorg/xmlpull/v1/XmlSerializer;Z)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    if-eqz p2, :cond_0

    .line 275
    invoke-direct {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttributeArray;->getStartElement()Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement;

    move-result-object v0

    invoke-virtual {v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement;->fixClassStyleAttributeNames()V

    .line 277
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttributeArray;->size()I

    move-result v0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_1

    .line 279
    invoke-virtual {p0, v1}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttributeArray;->get(I)Lcom/reandroid/arsc/base/Block;

    move-result-object v2

    check-cast v2, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;

    invoke-virtual {v2, p1, p2}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->serialize(Lorg/xmlpull/v1/XmlSerializer;Z)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method public setSize(I)V
    .locals 1

    .line 121
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttributeArray;->size()I

    move-result v0

    if-eq p1, v0, :cond_0

    .line 122
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttributeArray;->getCountReference()Lcom/reandroid/arsc/item/IntegerReference;

    move-result-object v0

    invoke-interface {v0, p1}, Lcom/reandroid/arsc/item/IntegerReference;->set(I)V

    .line 123
    invoke-super {p0, p1}, Lcom/reandroid/arsc/container/CountedBlockList;->setSize(I)V

    :cond_0
    return-void
.end method

.method public sort()V
    .locals 1

    .line 103
    invoke-static {}, Lcom/reandroid/utils/CompareUtil;->getComparableComparator()Ljava/util/Comparator;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttributeArray;->sort(Ljava/util/Comparator;)Z

    return-void
.end method

.method public sort(Ljava/util/Comparator;)Z
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Comparator<",
            "-",
            "Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;",
            ">;)Z"
        }
    .end annotation

    .line 50
    invoke-super {p0, p1}, Lcom/reandroid/arsc/container/CountedBlockList;->sort(Ljava/util/Comparator;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 51
    invoke-direct {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttributeArray;->getStartElement()Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement;->refreshAttributePositions()V

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public toJson()Lcom/reandroid/json/JSONArray;
    .locals 0

    .line 257
    invoke-static {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttributeArray;->toJsonArray(Lcom/reandroid/arsc/container/BlockList;)Lcom/reandroid/json/JSONArray;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic toJson()Lcom/reandroid/json/JSONItem;
    .locals 0

    .line 38
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttributeArray;->toJson()Lcom/reandroid/json/JSONArray;

    move-result-object p0

    return-object p0
.end method

.method public toXml(Lcom/reandroid/xml/XMLElement;Z)V
    .locals 3

    if-eqz p2, :cond_0

    .line 321
    invoke-direct {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttributeArray;->getStartElement()Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement;

    move-result-object v0

    invoke-virtual {v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement;->fixClassStyleAttributeNames()V

    .line 323
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttributeArray;->size()I

    move-result v0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_1

    .line 325
    invoke-virtual {p0, v1}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttributeArray;->get(I)Lcom/reandroid/arsc/base/Block;

    move-result-object v2

    check-cast v2, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;

    invoke-virtual {v2, p2}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->toXml(Z)Lcom/reandroid/xml/XMLAttribute;

    move-result-object v2

    invoke-virtual {p1, v2}, Lcom/reandroid/xml/XMLElement;->addAttribute(Lcom/reandroid/xml/base/Attribute;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method
