.class public Lcom/reandroid/arsc/chunk/OverlayablePolicy;
.super Lcom/reandroid/arsc/chunk/Chunk;
.source "OverlayablePolicy.java"

# interfaces
.implements Ljava/lang/Iterable;
.implements Lcom/reandroid/json/JSONConvert;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/reandroid/arsc/chunk/Chunk<",
        "Lcom/reandroid/arsc/header/OverlayablePolicyHeader;",
        ">;",
        "Ljava/lang/Iterable<",
        "Lcom/reandroid/arsc/chunk/PolicyItem;",
        ">;",
        "Lcom/reandroid/json/JSONConvert<",
        "Lcom/reandroid/json/JSONObject;",
        ">;"
    }
.end annotation


# static fields
.field private static final CREATOR:Lcom/reandroid/arsc/base/Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/arsc/base/Creator<",
            "Lcom/reandroid/arsc/chunk/PolicyItem;",
            ">;"
        }
    .end annotation
.end field

.field public static final NAME_flags:Ljava/lang/String; = "flags"

.field public static final NAME_references:Ljava/lang/String; = "references"

.field public static final TAG_policy:Ljava/lang/String;


# instance fields
.field private final itemList:Lcom/reandroid/arsc/container/CountedBlockList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/arsc/container/CountedBlockList<",
            "Lcom/reandroid/arsc/chunk/PolicyItem;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 175
    new-instance v0, Lcom/reandroid/arsc/chunk/OverlayablePolicy$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lcom/reandroid/arsc/chunk/OverlayablePolicy$$ExternalSyntheticLambda0;-><init>()V

    sput-object v0, Lcom/reandroid/arsc/chunk/OverlayablePolicy;->CREATOR:Lcom/reandroid/arsc/base/Creator;

    .line 180
    const-string v0, "policy"

    invoke-static {v0}, Lcom/reandroid/utils/ObjectsUtil;->of(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/reandroid/arsc/chunk/OverlayablePolicy;->TAG_policy:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 3

    .line 40
    new-instance v0, Lcom/reandroid/arsc/header/OverlayablePolicyHeader;

    invoke-direct {v0}, Lcom/reandroid/arsc/header/OverlayablePolicyHeader;-><init>()V

    const/4 v1, 0x1

    invoke-direct {p0, v0, v1}, Lcom/reandroid/arsc/chunk/Chunk;-><init>(Lcom/reandroid/arsc/header/HeaderBlock;I)V

    .line 41
    new-instance v0, Lcom/reandroid/arsc/container/CountedBlockList;

    sget-object v1, Lcom/reandroid/arsc/chunk/OverlayablePolicy;->CREATOR:Lcom/reandroid/arsc/base/Creator;

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/OverlayablePolicy;->getHeaderBlock()Lcom/reandroid/arsc/header/HeaderBlock;

    move-result-object v2

    check-cast v2, Lcom/reandroid/arsc/header/OverlayablePolicyHeader;

    invoke-virtual {v2}, Lcom/reandroid/arsc/header/OverlayablePolicyHeader;->getEntryCount()Lcom/reandroid/arsc/item/IntegerItem;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Lcom/reandroid/arsc/container/CountedBlockList;-><init>(Lcom/reandroid/arsc/base/Creator;Lcom/reandroid/arsc/item/IntegerReference;)V

    iput-object v0, p0, Lcom/reandroid/arsc/chunk/OverlayablePolicy;->itemList:Lcom/reandroid/arsc/container/CountedBlockList;

    .line 43
    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/chunk/OverlayablePolicy;->addChild(Lcom/reandroid/arsc/base/Block;)V

    return-void
.end method


# virtual methods
.method public add(Lcom/reandroid/arsc/chunk/PolicyItem;)V
    .locals 0

    .line 50
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/OverlayablePolicy;->getItemList()Lcom/reandroid/arsc/container/CountedBlockList;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/container/CountedBlockList;->add(Lcom/reandroid/arsc/base/Block;)Z

    return-void
.end method

.method public addFlag(Lcom/reandroid/arsc/chunk/PolicyFlag;)V
    .locals 1

    if-nez p1, :cond_0

    const/4 p1, 0x0

    goto :goto_0

    .line 77
    :cond_0
    invoke-virtual {p1}, Lcom/reandroid/arsc/chunk/PolicyFlag;->flag()I

    move-result p1

    .line 78
    :goto_0
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/OverlayablePolicy;->getFlags()I

    move-result v0

    or-int/2addr v0, p1

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/chunk/OverlayablePolicy;->setFlags(I)V

    return-void
.end method

.method public createNext()Lcom/reandroid/arsc/chunk/PolicyItem;
    .locals 0

    .line 53
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/OverlayablePolicy;->getItemList()Lcom/reandroid/arsc/container/CountedBlockList;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/arsc/container/CountedBlockList;->createNext()Lcom/reandroid/arsc/base/Block;

    move-result-object p0

    check-cast p0, Lcom/reandroid/arsc/chunk/PolicyItem;

    return-object p0
.end method

.method public bridge synthetic fromJson(Lcom/reandroid/json/JSONItem;)V
    .locals 0

    .line 34
    check-cast p1, Lcom/reandroid/json/JSONObject;

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/chunk/OverlayablePolicy;->fromJson(Lcom/reandroid/json/JSONObject;)V

    return-void
.end method

.method public fromJson(Lcom/reandroid/json/JSONObject;)V
    .locals 4

    .line 137
    const-string v0, "flags"

    invoke-virtual {p1, v0}, Lcom/reandroid/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/chunk/OverlayablePolicy;->setFlags(I)V

    .line 138
    const-string v0, "references"

    invoke-virtual {p1, v0}, Lcom/reandroid/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lcom/reandroid/json/JSONArray;

    move-result-object p1

    .line 139
    invoke-virtual {p1}, Lcom/reandroid/json/JSONArray;->length()I

    move-result v0

    .line 140
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/OverlayablePolicy;->getItemList()Lcom/reandroid/arsc/container/CountedBlockList;

    move-result-object p0

    .line 141
    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/container/CountedBlockList;->setSize(I)V

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_0

    .line 144
    invoke-virtual {p0, v1}, Lcom/reandroid/arsc/container/CountedBlockList;->get(I)Lcom/reandroid/arsc/base/Block;

    move-result-object v2

    check-cast v2, Lcom/reandroid/arsc/chunk/PolicyItem;

    .line 145
    invoke-virtual {p1, v1}, Lcom/reandroid/json/JSONArray;->getInt(I)I

    move-result v3

    invoke-virtual {v2, v3}, Lcom/reandroid/arsc/chunk/PolicyItem;->set(I)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public get(I)Lcom/reandroid/arsc/chunk/PolicyItem;
    .locals 0

    .line 47
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/OverlayablePolicy;->getItemList()Lcom/reandroid/arsc/container/CountedBlockList;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/container/CountedBlockList;->get(I)Lcom/reandroid/arsc/base/Block;

    move-result-object p0

    check-cast p0, Lcom/reandroid/arsc/chunk/PolicyItem;

    return-object p0
.end method

.method public getFlags()I
    .locals 0

    .line 68
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/OverlayablePolicy;->getHeaderBlock()Lcom/reandroid/arsc/header/HeaderBlock;

    move-result-object p0

    check-cast p0, Lcom/reandroid/arsc/header/OverlayablePolicyHeader;

    invoke-virtual {p0}, Lcom/reandroid/arsc/header/OverlayablePolicyHeader;->getFlags()Lcom/reandroid/arsc/item/IntegerItem;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/arsc/item/IntegerItem;->get()I

    move-result p0

    return p0
.end method

.method public getItemList()Lcom/reandroid/arsc/container/CountedBlockList;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/reandroid/arsc/container/CountedBlockList<",
            "Lcom/reandroid/arsc/chunk/PolicyItem;",
            ">;"
        }
    .end annotation

    .line 85
    iget-object p0, p0, Lcom/reandroid/arsc/chunk/OverlayablePolicy;->itemList:Lcom/reandroid/arsc/container/CountedBlockList;

    return-object p0
.end method

.method public getPolicyFlags()[Lcom/reandroid/arsc/chunk/PolicyFlag;
    .locals 0

    .line 81
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/OverlayablePolicy;->getFlags()I

    move-result p0

    invoke-static {p0}, Lcom/reandroid/arsc/chunk/PolicyFlag;->valuesOf(I)[Lcom/reandroid/arsc/chunk/PolicyFlag;

    move-result-object p0

    return-object p0
.end method

.method public getReferenceCount()I
    .locals 0

    .line 65
    iget-object p0, p0, Lcom/reandroid/arsc/chunk/OverlayablePolicy;->itemList:Lcom/reandroid/arsc/container/CountedBlockList;

    invoke-virtual {p0}, Lcom/reandroid/arsc/container/CountedBlockList;->size()I

    move-result p0

    return p0
.end method

.method public isNull()Z
    .locals 0

    .line 62
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/OverlayablePolicy;->getReferenceCount()I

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
            "Lcom/reandroid/arsc/chunk/PolicyItem;",
            ">;"
        }
    .end annotation

    .line 57
    iget-object p0, p0, Lcom/reandroid/arsc/chunk/OverlayablePolicy;->itemList:Lcom/reandroid/arsc/container/CountedBlockList;

    invoke-virtual {p0}, Lcom/reandroid/arsc/container/CountedBlockList;->iterator()Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public merge(Lcom/reandroid/arsc/chunk/OverlayablePolicy;)V
    .locals 2

    if-eqz p1, :cond_1

    if-eq p1, p0, :cond_1

    .line 152
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/OverlayablePolicy;->getFlags()I

    move-result v0

    invoke-virtual {p1}, Lcom/reandroid/arsc/chunk/OverlayablePolicy;->getFlags()I

    move-result v1

    or-int/2addr v0, v1

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/chunk/OverlayablePolicy;->setFlags(I)V

    .line 154
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/OverlayablePolicy;->getItemList()Lcom/reandroid/arsc/container/CountedBlockList;

    move-result-object p0

    .line 155
    invoke-virtual {p1}, Lcom/reandroid/arsc/chunk/OverlayablePolicy;->getItemList()Lcom/reandroid/arsc/container/CountedBlockList;

    move-result-object p1

    .line 156
    invoke-virtual {p1}, Lcom/reandroid/arsc/container/CountedBlockList;->iterator()Ljava/util/Iterator;

    move-result-object p1

    .line 158
    :cond_0
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 159
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/arsc/chunk/PolicyItem;

    .line 160
    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/container/CountedBlockList;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 161
    new-instance v1, Lcom/reandroid/arsc/chunk/PolicyItem;

    invoke-direct {v1}, Lcom/reandroid/arsc/chunk/PolicyItem;-><init>()V

    .line 162
    invoke-virtual {v0}, Lcom/reandroid/arsc/chunk/PolicyItem;->get()I

    move-result v0

    invoke-virtual {v1, v0}, Lcom/reandroid/arsc/chunk/PolicyItem;->set(I)V

    .line 163
    invoke-virtual {p0, v1}, Lcom/reandroid/arsc/container/CountedBlockList;->add(Lcom/reandroid/arsc/base/Block;)Z

    goto :goto_0

    :cond_1
    return-void
.end method

.method protected onChunkRefreshed()V
    .locals 0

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

    .line 93
    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->getEventType()I

    move-result v0

    const/4 v1, 0x2

    if-ne v0, v1, :cond_3

    .line 96
    sget-object v0, Lcom/reandroid/arsc/chunk/OverlayablePolicy;->TAG_policy:Ljava/lang/String;

    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 100
    invoke-static {p1}, Lcom/reandroid/arsc/chunk/PolicyFlag;->parse(Lorg/xmlpull/v1/XmlPullParser;)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/chunk/OverlayablePolicy;->setFlags(I)V

    .line 101
    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    .line 102
    invoke-static {p1}, Lcom/reandroid/xml/XMLUtil;->ensureTag(Lorg/xmlpull/v1/XmlPullParser;)I

    .line 103
    :goto_0
    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->getEventType()I

    move-result v0

    const/4 v1, 0x3

    if-eq v0, v1, :cond_0

    .line 104
    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->getEventType()I

    move-result v0

    const/4 v2, 0x1

    if-eq v0, v2, :cond_0

    .line 105
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/OverlayablePolicy;->createNext()Lcom/reandroid/arsc/chunk/PolicyItem;

    move-result-object v0

    .line 106
    invoke-virtual {v0, p1}, Lcom/reandroid/arsc/chunk/PolicyItem;->parse(Lorg/xmlpull/v1/XmlPullParser;)V

    .line 107
    invoke-static {p1}, Lcom/reandroid/xml/XMLUtil;->ensureTag(Lorg/xmlpull/v1/XmlPullParser;)I

    goto :goto_0

    .line 109
    :cond_0
    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->getEventType()I

    move-result p0

    if-ne p0, v1, :cond_1

    .line 110
    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    :cond_1
    return-void

    .line 97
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

    .line 98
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

    .line 94
    :cond_3
    new-instance p0, Lorg/xmlpull/v1/XmlPullParserException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Parser not in START_TAG event: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->getEventType()I

    move-result p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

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

    .line 114
    sget-object v0, Lcom/reandroid/arsc/chunk/OverlayablePolicy;->TAG_policy:Ljava/lang/String;

    const/4 v1, 0x0

    invoke-interface {p1, v1, v0}, Lorg/xmlpull/v1/XmlSerializer;->startTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 115
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/OverlayablePolicy;->getPolicyFlags()[Lcom/reandroid/arsc/chunk/PolicyFlag;

    move-result-object v0

    invoke-static {v0}, Lcom/reandroid/arsc/chunk/PolicyFlag;->toString([Lcom/reandroid/arsc/chunk/PolicyFlag;)Ljava/lang/String;

    move-result-object v0

    .line 116
    invoke-static {v0}, Lcom/reandroid/utils/StringsUtil;->isEmpty(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_0

    .line 117
    const-string v2, "type"

    invoke-interface {p1, v1, v2, v0}, Lorg/xmlpull/v1/XmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 119
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/OverlayablePolicy;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/arsc/chunk/PolicyItem;

    .line 120
    invoke-virtual {v0, p1}, Lcom/reandroid/arsc/chunk/PolicyItem;->serialize(Lorg/xmlpull/v1/XmlSerializer;)V

    goto :goto_0

    .line 122
    :cond_1
    sget-object p0, Lcom/reandroid/arsc/chunk/OverlayablePolicy;->TAG_policy:Ljava/lang/String;

    invoke-interface {p1, v1, p0}, Lorg/xmlpull/v1/XmlSerializer;->endTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    return-void
.end method

.method public setFlags(I)V
    .locals 0

    .line 71
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/OverlayablePolicy;->getHeaderBlock()Lcom/reandroid/arsc/header/HeaderBlock;

    move-result-object p0

    check-cast p0, Lcom/reandroid/arsc/header/OverlayablePolicyHeader;

    invoke-virtual {p0}, Lcom/reandroid/arsc/header/OverlayablePolicyHeader;->getFlags()Lcom/reandroid/arsc/item/IntegerItem;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/item/IntegerItem;->set(I)V

    return-void
.end method

.method public setFlags([Lcom/reandroid/arsc/chunk/PolicyFlag;)V
    .locals 0

    .line 74
    invoke-static {p1}, Lcom/reandroid/arsc/chunk/PolicyFlag;->sum([Lcom/reandroid/arsc/chunk/PolicyFlag;)I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/chunk/OverlayablePolicy;->setFlags(I)V

    return-void
.end method

.method public bridge synthetic toJson()Lcom/reandroid/json/JSONItem;
    .locals 0

    .line 34
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/OverlayablePolicy;->toJson()Lcom/reandroid/json/JSONObject;

    move-result-object p0

    return-object p0
.end method

.method public toJson()Lcom/reandroid/json/JSONObject;
    .locals 3

    .line 126
    new-instance v0, Lcom/reandroid/json/JSONObject;

    invoke-direct {v0}, Lcom/reandroid/json/JSONObject;-><init>()V

    .line 127
    const-string v1, "flags"

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/OverlayablePolicy;->getFlags()I

    move-result v2

    invoke-virtual {v0, v1, v2}, Lcom/reandroid/json/JSONObject;->put(Ljava/lang/String;I)Lcom/reandroid/json/JSONObject;

    .line 128
    new-instance v1, Lcom/reandroid/json/JSONArray;

    invoke-direct {v1}, Lcom/reandroid/json/JSONArray;-><init>()V

    .line 129
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/OverlayablePolicy;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/reandroid/arsc/chunk/PolicyItem;

    .line 130
    invoke-virtual {v2}, Lcom/reandroid/arsc/chunk/PolicyItem;->get()I

    move-result v2

    invoke-virtual {v1, v2}, Lcom/reandroid/json/JSONArray;->put(I)Lcom/reandroid/json/JSONArray;

    goto :goto_0

    .line 132
    :cond_0
    const-string p0, "references"

    invoke-virtual {v0, p0, v1}, Lcom/reandroid/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lcom/reandroid/json/JSONObject;

    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 170
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ": flags="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 171
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/OverlayablePolicy;->getPolicyFlags()[Lcom/reandroid/arsc/chunk/PolicyFlag;

    move-result-object v1

    invoke-static {v1}, Lcom/reandroid/arsc/chunk/PolicyFlag;->toString([Lcom/reandroid/arsc/chunk/PolicyFlag;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\', count="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 172
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/OverlayablePolicy;->getReferenceCount()I

    move-result p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
