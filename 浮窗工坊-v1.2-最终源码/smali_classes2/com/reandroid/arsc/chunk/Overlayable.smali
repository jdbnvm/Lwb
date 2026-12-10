.class public Lcom/reandroid/arsc/chunk/Overlayable;
.super Lcom/reandroid/arsc/chunk/Chunk;
.source "Overlayable.java"

# interfaces
.implements Ljava/lang/Iterable;
.implements Lcom/reandroid/json/JSONConvert;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/reandroid/arsc/chunk/Chunk<",
        "Lcom/reandroid/arsc/header/OverlayableHeader;",
        ">;",
        "Ljava/lang/Iterable<",
        "Lcom/reandroid/arsc/chunk/OverlayablePolicy;",
        ">;",
        "Lcom/reandroid/json/JSONConvert<",
        "Lcom/reandroid/json/JSONObject;",
        ">;"
    }
.end annotation


# static fields
.field public static final FILE_NAME_XML:Ljava/lang/String;

.field public static final NAME_actor:Ljava/lang/String;

.field public static final NAME_name:Ljava/lang/String;

.field public static final NAME_policies:Ljava/lang/String;

.field public static final TAG_overlayable:Ljava/lang/String;


# instance fields
.field private final policyList:Lcom/reandroid/arsc/container/BlockList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/arsc/container/BlockList<",
            "Lcom/reandroid/arsc/chunk/OverlayablePolicy;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 193
    const-string v0, "name"

    invoke-static {v0}, Lcom/reandroid/utils/ObjectsUtil;->of(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/reandroid/arsc/chunk/Overlayable;->NAME_name:Ljava/lang/String;

    .line 194
    const-string v0, "actor"

    invoke-static {v0}, Lcom/reandroid/utils/ObjectsUtil;->of(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/reandroid/arsc/chunk/Overlayable;->NAME_actor:Ljava/lang/String;

    .line 195
    const-string v0, "policies"

    invoke-static {v0}, Lcom/reandroid/utils/ObjectsUtil;->of(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/reandroid/arsc/chunk/Overlayable;->NAME_policies:Ljava/lang/String;

    .line 196
    const-string v0, "overlayable"

    invoke-static {v0}, Lcom/reandroid/utils/ObjectsUtil;->of(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/reandroid/arsc/chunk/Overlayable;->TAG_overlayable:Ljava/lang/String;

    .line 197
    const-string v0, "overlayable.xml"

    invoke-static {v0}, Lcom/reandroid/utils/ObjectsUtil;->of(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/reandroid/arsc/chunk/Overlayable;->FILE_NAME_XML:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    .line 41
    new-instance v0, Lcom/reandroid/arsc/header/OverlayableHeader;

    invoke-direct {v0}, Lcom/reandroid/arsc/header/OverlayableHeader;-><init>()V

    const/4 v1, 0x2

    invoke-direct {p0, v0, v1}, Lcom/reandroid/arsc/chunk/Chunk;-><init>(Lcom/reandroid/arsc/header/HeaderBlock;I)V

    .line 42
    new-instance v0, Lcom/reandroid/arsc/container/BlockList;

    invoke-direct {v0}, Lcom/reandroid/arsc/container/BlockList;-><init>()V

    iput-object v0, p0, Lcom/reandroid/arsc/chunk/Overlayable;->policyList:Lcom/reandroid/arsc/container/BlockList;

    .line 43
    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/chunk/Overlayable;->addChild(Lcom/reandroid/arsc/base/Block;)V

    return-void
.end method

.method private readOverlayablePolicies(Lcom/reandroid/arsc/io/BlockReader;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 103
    invoke-virtual {p1}, Lcom/reandroid/arsc/io/BlockReader;->readHeaderBlock()Lcom/reandroid/arsc/header/InfoHeader;

    move-result-object v0

    .line 104
    iget-object p0, p0, Lcom/reandroid/arsc/chunk/Overlayable;->policyList:Lcom/reandroid/arsc/container/BlockList;

    :goto_0
    if-eqz v0, :cond_0

    .line 105
    invoke-virtual {v0}, Lcom/reandroid/arsc/header/HeaderBlock;->getChunkType()Lcom/reandroid/arsc/chunk/ChunkType;

    move-result-object v0

    sget-object v1, Lcom/reandroid/arsc/chunk/ChunkType;->OVERLAYABLE_POLICY:Lcom/reandroid/arsc/chunk/ChunkType;

    if-ne v0, v1, :cond_0

    .line 106
    new-instance v0, Lcom/reandroid/arsc/chunk/OverlayablePolicy;

    invoke-direct {v0}, Lcom/reandroid/arsc/chunk/OverlayablePolicy;-><init>()V

    .line 107
    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/container/BlockList;->add(Lcom/reandroid/arsc/base/Block;)Z

    .line 108
    invoke-virtual {v0, p1}, Lcom/reandroid/arsc/chunk/OverlayablePolicy;->readBytes(Lcom/reandroid/arsc/io/BlockReader;)V

    .line 109
    invoke-virtual {p1}, Lcom/reandroid/arsc/io/BlockReader;->readHeaderBlock()Lcom/reandroid/arsc/header/InfoHeader;

    move-result-object v0

    goto :goto_0

    :cond_0
    return-void
.end method


# virtual methods
.method public addPolicy(Lcom/reandroid/arsc/chunk/OverlayablePolicy;)V
    .locals 0

    .line 66
    iget-object p0, p0, Lcom/reandroid/arsc/chunk/Overlayable;->policyList:Lcom/reandroid/arsc/container/BlockList;

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/container/BlockList;->add(Lcom/reandroid/arsc/base/Block;)Z

    return-void
.end method

.method public createNext()Lcom/reandroid/arsc/chunk/OverlayablePolicy;
    .locals 1

    .line 52
    new-instance v0, Lcom/reandroid/arsc/chunk/OverlayablePolicy;

    invoke-direct {v0}, Lcom/reandroid/arsc/chunk/OverlayablePolicy;-><init>()V

    .line 53
    iget-object p0, p0, Lcom/reandroid/arsc/chunk/Overlayable;->policyList:Lcom/reandroid/arsc/container/BlockList;

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/container/BlockList;->add(Lcom/reandroid/arsc/base/Block;)Z

    return-object v0
.end method

.method public bridge synthetic fromJson(Lcom/reandroid/json/JSONItem;)V
    .locals 0

    .line 35
    check-cast p1, Lcom/reandroid/json/JSONObject;

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/chunk/Overlayable;->fromJson(Lcom/reandroid/json/JSONObject;)V

    return-void
.end method

.method public fromJson(Lcom/reandroid/json/JSONObject;)V
    .locals 4

    .line 163
    sget-object v0, Lcom/reandroid/arsc/chunk/Overlayable;->NAME_name:Ljava/lang/String;

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Lcom/reandroid/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/chunk/Overlayable;->setName(Ljava/lang/String;)V

    .line 164
    sget-object v0, Lcom/reandroid/arsc/chunk/Overlayable;->NAME_actor:Ljava/lang/String;

    invoke-virtual {p1, v0, v1}, Lcom/reandroid/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/chunk/Overlayable;->setActor(Ljava/lang/String;)V

    .line 165
    sget-object v0, Lcom/reandroid/arsc/chunk/Overlayable;->NAME_policies:Ljava/lang/String;

    invoke-virtual {p1, v0}, Lcom/reandroid/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lcom/reandroid/json/JSONArray;

    move-result-object p1

    .line 166
    invoke-virtual {p1}, Lcom/reandroid/json/JSONArray;->length()I

    move-result v0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_0

    .line 168
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/Overlayable;->createNext()Lcom/reandroid/arsc/chunk/OverlayablePolicy;

    move-result-object v2

    invoke-virtual {p1, v1}, Lcom/reandroid/json/JSONArray;->getJSONObject(I)Lcom/reandroid/json/JSONObject;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/reandroid/arsc/chunk/OverlayablePolicy;->fromJson(Lcom/reandroid/json/JSONObject;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public getActor()Ljava/lang/String;
    .locals 0

    .line 76
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/Overlayable;->getHeaderBlock()Lcom/reandroid/arsc/header/HeaderBlock;

    move-result-object p0

    check-cast p0, Lcom/reandroid/arsc/header/OverlayableHeader;

    invoke-virtual {p0}, Lcom/reandroid/arsc/header/OverlayableHeader;->getActor()Lcom/reandroid/arsc/item/FixedLengthString;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/arsc/item/FixedLengthString;->get()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getByFlag(I)Lcom/reandroid/arsc/chunk/OverlayablePolicy;
    .locals 2

    .line 58
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/Overlayable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/arsc/chunk/OverlayablePolicy;

    .line 59
    invoke-virtual {v0}, Lcom/reandroid/arsc/chunk/OverlayablePolicy;->getFlags()I

    move-result v1

    if-ne p1, v1, :cond_0

    return-object v0

    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method public getName()Ljava/lang/String;
    .locals 0

    .line 70
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/Overlayable;->getHeaderBlock()Lcom/reandroid/arsc/header/HeaderBlock;

    move-result-object p0

    check-cast p0, Lcom/reandroid/arsc/header/OverlayableHeader;

    invoke-virtual {p0}, Lcom/reandroid/arsc/header/OverlayableHeader;->getName()Lcom/reandroid/arsc/item/FixedLengthString;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/arsc/item/FixedLengthString;->get()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public iterator()Ljava/util/Iterator;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/arsc/chunk/OverlayablePolicy;",
            ">;"
        }
    .end annotation

    .line 48
    iget-object p0, p0, Lcom/reandroid/arsc/chunk/Overlayable;->policyList:Lcom/reandroid/arsc/container/BlockList;

    invoke-virtual {p0}, Lcom/reandroid/arsc/container/BlockList;->iterator()Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public merge(Lcom/reandroid/arsc/chunk/Overlayable;)V
    .locals 2

    if-eqz p1, :cond_1

    if-eq p1, p0, :cond_1

    .line 175
    invoke-virtual {p1}, Lcom/reandroid/arsc/chunk/Overlayable;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/chunk/Overlayable;->setName(Ljava/lang/String;)V

    .line 176
    invoke-virtual {p1}, Lcom/reandroid/arsc/chunk/Overlayable;->getActor()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/chunk/Overlayable;->setActor(Ljava/lang/String;)V

    .line 177
    invoke-virtual {p1}, Lcom/reandroid/arsc/chunk/Overlayable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/arsc/chunk/OverlayablePolicy;

    .line 178
    invoke-virtual {v0}, Lcom/reandroid/arsc/chunk/OverlayablePolicy;->getFlags()I

    move-result v1

    invoke-virtual {p0, v1}, Lcom/reandroid/arsc/chunk/Overlayable;->getByFlag(I)Lcom/reandroid/arsc/chunk/OverlayablePolicy;

    move-result-object v1

    if-nez v1, :cond_0

    .line 180
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/Overlayable;->createNext()Lcom/reandroid/arsc/chunk/OverlayablePolicy;

    move-result-object v1

    .line 182
    :cond_0
    invoke-virtual {v1, v0}, Lcom/reandroid/arsc/chunk/OverlayablePolicy;->merge(Lcom/reandroid/arsc/chunk/OverlayablePolicy;)V

    goto :goto_0

    :cond_1
    return-void
.end method

.method protected onChunkRefreshed()V
    .locals 0

    return-void
.end method

.method public onReadBytes(Lcom/reandroid/arsc/io/BlockReader;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 88
    invoke-virtual {p1}, Lcom/reandroid/arsc/io/BlockReader;->readHeaderBlock()Lcom/reandroid/arsc/header/InfoHeader;

    move-result-object v0

    .line 89
    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/chunk/Overlayable;->checkInvalidChunk(Lcom/reandroid/arsc/header/HeaderBlock;)V

    .line 91
    invoke-virtual {v0}, Lcom/reandroid/arsc/header/HeaderBlock;->getChunkSize()I

    move-result v0

    .line 92
    invoke-virtual {p1, v0}, Lcom/reandroid/arsc/io/BlockReader;->create(I)Lcom/reandroid/arsc/io/BlockReader;

    move-result-object v1

    .line 93
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/Overlayable;->getHeaderBlock()Lcom/reandroid/arsc/header/HeaderBlock;

    move-result-object v2

    .line 94
    invoke-virtual {v2, v1}, Lcom/reandroid/arsc/header/HeaderBlock;->readBytes(Lcom/reandroid/arsc/io/BlockReader;)V

    .line 96
    invoke-direct {p0, v1}, Lcom/reandroid/arsc/chunk/Overlayable;->readOverlayablePolicies(Lcom/reandroid/arsc/io/BlockReader;)V

    .line 98
    invoke-virtual {p1, v0}, Lcom/reandroid/arsc/io/BlockReader;->offset(I)V

    .line 99
    invoke-virtual {v1}, Lcom/reandroid/arsc/io/BlockReader;->close()V

    .line 100
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/Overlayable;->onChunkLoaded()V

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

    .line 114
    invoke-static {p1}, Lcom/reandroid/xml/XMLUtil;->ensureStartTag(Lorg/xmlpull/v1/XmlPullParser;)I

    .line 115
    sget-object v0, Lcom/reandroid/arsc/chunk/Overlayable;->TAG_overlayable:Ljava/lang/String;

    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 119
    sget-object v0, Lcom/reandroid/arsc/chunk/Overlayable;->NAME_name:Ljava/lang/String;

    const/4 v1, 0x0

    invoke-interface {p1, v1, v0}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/chunk/Overlayable;->setName(Ljava/lang/String;)V

    .line 120
    sget-object v0, Lcom/reandroid/arsc/chunk/Overlayable;->NAME_actor:Ljava/lang/String;

    invoke-interface {p1, v1, v0}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/chunk/Overlayable;->setActor(Ljava/lang/String;)V

    .line 121
    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    .line 122
    invoke-static {p1}, Lcom/reandroid/xml/XMLUtil;->ensureTag(Lorg/xmlpull/v1/XmlPullParser;)I

    .line 123
    :goto_0
    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->getEventType()I

    move-result v0

    const/4 v1, 0x3

    if-eq v0, v1, :cond_0

    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->getEventType()I

    move-result v0

    const/4 v2, 0x1

    if-eq v0, v2, :cond_0

    .line 124
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/Overlayable;->createNext()Lcom/reandroid/arsc/chunk/OverlayablePolicy;

    move-result-object v0

    .line 125
    invoke-virtual {v0, p1}, Lcom/reandroid/arsc/chunk/OverlayablePolicy;->parse(Lorg/xmlpull/v1/XmlPullParser;)V

    .line 126
    invoke-static {p1}, Lcom/reandroid/xml/XMLUtil;->ensureTag(Lorg/xmlpull/v1/XmlPullParser;)I

    goto :goto_0

    .line 128
    :cond_0
    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->getEventType()I

    move-result p0

    if-ne p0, v1, :cond_1

    .line 129
    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    .line 130
    invoke-static {p1}, Lcom/reandroid/xml/XMLUtil;->ensureTag(Lorg/xmlpull/v1/XmlPullParser;)I

    :cond_1
    return-void

    .line 116
    :cond_2
    new-instance p0, Lorg/xmlpull/v1/XmlPullParserException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Expecting tag \'"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\', but found \'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 117
    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "\'"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lorg/xmlpull/v1/XmlPullParserException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public serialize(Lorg/xmlpull/v1/XmlSerializer;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 134
    sget-object v0, Lcom/reandroid/arsc/chunk/Overlayable;->TAG_overlayable:Ljava/lang/String;

    const/4 v1, 0x0

    invoke-interface {p1, v1, v0}, Lorg/xmlpull/v1/XmlSerializer;->startTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 135
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/Overlayable;->getName()Ljava/lang/String;

    move-result-object v0

    .line 136
    invoke-static {v0}, Lcom/reandroid/utils/StringsUtil;->isEmpty(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_0

    .line 137
    sget-object v2, Lcom/reandroid/arsc/chunk/Overlayable;->NAME_name:Ljava/lang/String;

    invoke-interface {p1, v1, v2, v0}, Lorg/xmlpull/v1/XmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 139
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/Overlayable;->getActor()Ljava/lang/String;

    move-result-object v0

    .line 140
    invoke-static {v0}, Lcom/reandroid/utils/StringsUtil;->isEmpty(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_1

    .line 141
    sget-object v2, Lcom/reandroid/arsc/chunk/Overlayable;->NAME_actor:Ljava/lang/String;

    invoke-interface {p1, v1, v2, v0}, Lorg/xmlpull/v1/XmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 143
    :cond_1
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/Overlayable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/arsc/chunk/OverlayablePolicy;

    .line 144
    invoke-virtual {v0, p1}, Lcom/reandroid/arsc/chunk/OverlayablePolicy;->serialize(Lorg/xmlpull/v1/XmlSerializer;)V

    goto :goto_0

    .line 146
    :cond_2
    sget-object p0, Lcom/reandroid/arsc/chunk/Overlayable;->TAG_overlayable:Ljava/lang/String;

    invoke-interface {p1, v1, p0}, Lorg/xmlpull/v1/XmlSerializer;->endTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    return-void
.end method

.method public setActor(Ljava/lang/String;)V
    .locals 0

    .line 79
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/Overlayable;->getHeaderBlock()Lcom/reandroid/arsc/header/HeaderBlock;

    move-result-object p0

    check-cast p0, Lcom/reandroid/arsc/header/OverlayableHeader;

    invoke-virtual {p0}, Lcom/reandroid/arsc/header/OverlayableHeader;->getActor()Lcom/reandroid/arsc/item/FixedLengthString;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/item/FixedLengthString;->set(Ljava/lang/String;)V

    return-void
.end method

.method public setName(Ljava/lang/String;)V
    .locals 0

    .line 73
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/Overlayable;->getHeaderBlock()Lcom/reandroid/arsc/header/HeaderBlock;

    move-result-object p0

    check-cast p0, Lcom/reandroid/arsc/header/OverlayableHeader;

    invoke-virtual {p0}, Lcom/reandroid/arsc/header/OverlayableHeader;->getName()Lcom/reandroid/arsc/item/FixedLengthString;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/item/FixedLengthString;->set(Ljava/lang/String;)V

    return-void
.end method

.method public bridge synthetic toJson()Lcom/reandroid/json/JSONItem;
    .locals 0

    .line 35
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/Overlayable;->toJson()Lcom/reandroid/json/JSONObject;

    move-result-object p0

    return-object p0
.end method

.method public toJson()Lcom/reandroid/json/JSONObject;
    .locals 3

    .line 151
    new-instance v0, Lcom/reandroid/json/JSONObject;

    invoke-direct {v0}, Lcom/reandroid/json/JSONObject;-><init>()V

    .line 152
    sget-object v1, Lcom/reandroid/arsc/chunk/Overlayable;->NAME_name:Ljava/lang/String;

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/Overlayable;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/reandroid/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lcom/reandroid/json/JSONObject;

    .line 153
    sget-object v1, Lcom/reandroid/arsc/chunk/Overlayable;->NAME_actor:Ljava/lang/String;

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/Overlayable;->getActor()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/reandroid/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lcom/reandroid/json/JSONObject;

    .line 154
    new-instance v1, Lcom/reandroid/json/JSONArray;

    invoke-direct {v1}, Lcom/reandroid/json/JSONArray;-><init>()V

    .line 155
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/Overlayable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/reandroid/arsc/chunk/OverlayablePolicy;

    .line 156
    invoke-virtual {v2}, Lcom/reandroid/arsc/chunk/OverlayablePolicy;->toJson()Lcom/reandroid/json/JSONObject;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/reandroid/json/JSONArray;->put(Ljava/lang/Object;)Lcom/reandroid/json/JSONArray;

    goto :goto_0

    .line 158
    :cond_0
    sget-object p0, Lcom/reandroid/arsc/chunk/Overlayable;->NAME_policies:Ljava/lang/String;

    invoke-virtual {v0, p0, v1}, Lcom/reandroid/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lcom/reandroid/json/JSONObject;

    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 188
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "name=\'"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/Overlayable;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\', actor=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 189
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/Overlayable;->getActor()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\', policies="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object p0, p0, Lcom/reandroid/arsc/chunk/Overlayable;->policyList:Lcom/reandroid/arsc/container/BlockList;

    .line 190
    invoke-virtual {p0}, Lcom/reandroid/arsc/container/BlockList;->size()I

    move-result p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
