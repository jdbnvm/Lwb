.class public Lcom/reandroid/arsc/list/OverlayableList;
.super Lcom/reandroid/arsc/container/BlockList;
.source "OverlayableList.java"

# interfaces
.implements Ljava/lang/Iterable;
.implements Lcom/reandroid/json/JSONConvert;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/reandroid/arsc/container/BlockList<",
        "Lcom/reandroid/arsc/chunk/Overlayable;",
        ">;",
        "Ljava/lang/Iterable<",
        "Lcom/reandroid/arsc/chunk/Overlayable;",
        ">;",
        "Lcom/reandroid/json/JSONConvert<",
        "Lcom/reandroid/json/JSONArray;",
        ">;"
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 35
    invoke-direct {p0}, Lcom/reandroid/arsc/container/BlockList;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic createNext()Lcom/reandroid/arsc/base/Block;
    .locals 0

    .line 31
    invoke-virtual {p0}, Lcom/reandroid/arsc/list/OverlayableList;->createNext()Lcom/reandroid/arsc/chunk/Overlayable;

    move-result-object p0

    return-object p0
.end method

.method public createNext()Lcom/reandroid/arsc/chunk/Overlayable;
    .locals 1

    .line 61
    new-instance v0, Lcom/reandroid/arsc/chunk/Overlayable;

    invoke-direct {v0}, Lcom/reandroid/arsc/chunk/Overlayable;-><init>()V

    .line 62
    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/list/OverlayableList;->add(Lcom/reandroid/arsc/base/Block;)Z

    return-object v0
.end method

.method public fromJson(Lcom/reandroid/json/JSONArray;)V
    .locals 4

    if-eqz p1, :cond_0

    .line 115
    invoke-virtual {p1}, Lcom/reandroid/json/JSONArray;->length()I

    move-result v0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_0

    .line 117
    invoke-virtual {p0}, Lcom/reandroid/arsc/list/OverlayableList;->createNext()Lcom/reandroid/arsc/chunk/Overlayable;

    move-result-object v2

    invoke-virtual {p1, v1}, Lcom/reandroid/json/JSONArray;->getJSONObject(I)Lcom/reandroid/json/JSONObject;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/reandroid/arsc/chunk/Overlayable;->fromJson(Lcom/reandroid/json/JSONObject;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public bridge synthetic fromJson(Lcom/reandroid/json/JSONItem;)V
    .locals 0

    .line 31
    check-cast p1, Lcom/reandroid/json/JSONArray;

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/list/OverlayableList;->fromJson(Lcom/reandroid/json/JSONArray;)V

    return-void
.end method

.method public get(Ljava/lang/String;)Lcom/reandroid/arsc/chunk/Overlayable;
    .locals 2

    .line 42
    invoke-virtual {p0}, Lcom/reandroid/arsc/list/OverlayableList;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/arsc/chunk/Overlayable;

    .line 43
    invoke-virtual {v0}, Lcom/reandroid/arsc/chunk/Overlayable;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-static {p1, v1}, Lcom/reandroid/utils/ObjectsUtil;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    return-object v0

    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method public get(Ljava/lang/String;Ljava/lang/String;)Lcom/reandroid/arsc/chunk/Overlayable;
    .locals 2

    .line 50
    invoke-virtual {p0}, Lcom/reandroid/arsc/list/OverlayableList;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/arsc/chunk/Overlayable;

    .line 51
    invoke-virtual {v0}, Lcom/reandroid/arsc/chunk/Overlayable;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-static {p1, v1}, Lcom/reandroid/utils/ObjectsUtil;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    .line 52
    invoke-virtual {v0}, Lcom/reandroid/arsc/chunk/Overlayable;->getActor()Ljava/lang/String;

    move-result-object v1

    invoke-static {p2, v1}, Lcom/reandroid/utils/ObjectsUtil;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    :cond_1
    return-object v0

    :cond_2
    const/4 p0, 0x0

    return-object p0
.end method

.method public isEmpty()Z
    .locals 0

    .line 39
    invoke-virtual {p0}, Lcom/reandroid/arsc/list/OverlayableList;->size()I

    move-result p0

    if-nez p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public merge(Lcom/reandroid/arsc/list/OverlayableList;)V
    .locals 3

    if-eqz p1, :cond_2

    if-eq p1, p0, :cond_2

    .line 124
    invoke-virtual {p1}, Lcom/reandroid/arsc/list/OverlayableList;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/arsc/chunk/Overlayable;

    .line 125
    invoke-virtual {v0}, Lcom/reandroid/arsc/chunk/Overlayable;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0}, Lcom/reandroid/arsc/chunk/Overlayable;->getActor()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v1, v2}, Lcom/reandroid/arsc/list/OverlayableList;->get(Ljava/lang/String;Ljava/lang/String;)Lcom/reandroid/arsc/chunk/Overlayable;

    move-result-object v1

    if-nez v1, :cond_0

    .line 127
    invoke-virtual {v0}, Lcom/reandroid/arsc/chunk/Overlayable;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/reandroid/arsc/list/OverlayableList;->get(Ljava/lang/String;)Lcom/reandroid/arsc/chunk/Overlayable;

    move-result-object v1

    :cond_0
    if-nez v1, :cond_1

    .line 130
    invoke-virtual {p0}, Lcom/reandroid/arsc/list/OverlayableList;->createNext()Lcom/reandroid/arsc/chunk/Overlayable;

    move-result-object v1

    .line 132
    :cond_1
    invoke-virtual {v1, v0}, Lcom/reandroid/arsc/chunk/Overlayable;->merge(Lcom/reandroid/arsc/chunk/Overlayable;)V

    goto :goto_0

    :cond_2
    return-void
.end method

.method public parse(Lorg/xmlpull/v1/XmlPullParser;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/xmlpull/v1/XmlPullParserException;
        }
    .end annotation

    .line 67
    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->getEventType()I

    move-result v0

    if-nez v0, :cond_0

    .line 68
    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    .line 70
    :cond_0
    invoke-static {p1}, Lcom/reandroid/xml/XMLUtil;->ensureStartTag(Lorg/xmlpull/v1/XmlPullParser;)I

    .line 71
    sget-object v0, Lcom/reandroid/arsc/chunk/PackageBlock;->TAG_resources:Ljava/lang/String;

    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 72
    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    .line 73
    invoke-static {p1}, Lcom/reandroid/xml/XMLUtil;->ensureStartTag(Lorg/xmlpull/v1/XmlPullParser;)I

    .line 75
    :cond_1
    :goto_0
    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->getEventType()I

    move-result v0

    const/4 v1, 0x3

    if-eq v0, v1, :cond_2

    .line 76
    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->getEventType()I

    move-result v0

    const/4 v2, 0x1

    if-eq v0, v2, :cond_2

    .line 77
    invoke-virtual {p0}, Lcom/reandroid/arsc/list/OverlayableList;->createNext()Lcom/reandroid/arsc/chunk/Overlayable;

    move-result-object v0

    .line 78
    invoke-virtual {v0, p1}, Lcom/reandroid/arsc/chunk/Overlayable;->parse(Lorg/xmlpull/v1/XmlPullParser;)V

    .line 79
    invoke-static {p1}, Lcom/reandroid/xml/XMLUtil;->ensureTag(Lorg/xmlpull/v1/XmlPullParser;)I

    goto :goto_0

    .line 81
    :cond_2
    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->getEventType()I

    move-result p0

    if-ne p0, v1, :cond_3

    .line 82
    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    .line 83
    invoke-static {p1}, Lcom/reandroid/xml/XMLUtil;->ensureTag(Lorg/xmlpull/v1/XmlPullParser;)I

    .line 85
    :cond_3
    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->getEventType()I

    move-result p0

    if-ne p0, v1, :cond_4

    sget-object p0, Lcom/reandroid/arsc/chunk/PackageBlock;->TAG_resources:Ljava/lang/String;

    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_4

    .line 86
    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    .line 87
    invoke-static {p1}, Lcom/reandroid/xml/XMLUtil;->ensureTag(Lorg/xmlpull/v1/XmlPullParser;)I

    :cond_4
    return-void
.end method

.method public serialize(Lorg/xmlpull/v1/XmlSerializer;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 91
    const-string v0, "utf-8"

    const/4 v1, 0x0

    invoke-interface {p1, v0, v1}, Lorg/xmlpull/v1/XmlSerializer;->startDocument(Ljava/lang/String;Ljava/lang/Boolean;)V

    .line 92
    sget-object v0, Lcom/reandroid/arsc/chunk/PackageBlock;->TAG_resources:Ljava/lang/String;

    invoke-interface {p1, v1, v0}, Lorg/xmlpull/v1/XmlSerializer;->startTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 93
    invoke-virtual {p0}, Lcom/reandroid/arsc/list/OverlayableList;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/arsc/chunk/Overlayable;

    .line 94
    invoke-virtual {v0, p1}, Lcom/reandroid/arsc/chunk/Overlayable;->serialize(Lorg/xmlpull/v1/XmlSerializer;)V

    goto :goto_0

    .line 96
    :cond_0
    sget-object p0, Lcom/reandroid/arsc/chunk/PackageBlock;->TAG_resources:Ljava/lang/String;

    invoke-interface {p1, v1, p0}, Lorg/xmlpull/v1/XmlSerializer;->endTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 97
    invoke-interface {p1}, Lorg/xmlpull/v1/XmlSerializer;->endDocument()V

    return-void
.end method

.method public toJson()Lcom/reandroid/json/JSONArray;
    .locals 2

    .line 101
    invoke-virtual {p0}, Lcom/reandroid/arsc/list/OverlayableList;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 104
    :cond_0
    new-instance v0, Lcom/reandroid/json/JSONArray;

    invoke-direct {v0}, Lcom/reandroid/json/JSONArray;-><init>()V

    .line 105
    invoke-virtual {p0}, Lcom/reandroid/arsc/list/OverlayableList;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/reandroid/arsc/chunk/Overlayable;

    .line 106
    invoke-virtual {v1}, Lcom/reandroid/arsc/chunk/Overlayable;->toJson()Lcom/reandroid/json/JSONObject;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/reandroid/json/JSONArray;->put(Ljava/lang/Object;)Lcom/reandroid/json/JSONArray;

    goto :goto_0

    :cond_1
    return-object v0
.end method

.method public bridge synthetic toJson()Lcom/reandroid/json/JSONItem;
    .locals 0

    .line 31
    invoke-virtual {p0}, Lcom/reandroid/arsc/list/OverlayableList;->toJson()Lcom/reandroid/json/JSONArray;

    move-result-object p0

    return-object p0
.end method
