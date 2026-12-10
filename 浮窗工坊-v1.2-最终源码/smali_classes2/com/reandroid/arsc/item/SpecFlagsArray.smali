.class public Lcom/reandroid/arsc/item/SpecFlagsArray;
.super Lcom/reandroid/arsc/item/IntegerArrayBlock;
.source "SpecFlagsArray.java"

# interfaces
.implements Lcom/reandroid/arsc/io/BlockLoad;
.implements Lcom/reandroid/json/JSONConvert;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/reandroid/arsc/item/IntegerArrayBlock;",
        "Lcom/reandroid/arsc/io/BlockLoad;",
        "Lcom/reandroid/json/JSONConvert<",
        "Lcom/reandroid/json/JSONArray;",
        ">;"
    }
.end annotation


# instance fields
.field private final entryCount:Lcom/reandroid/arsc/item/IntegerItem;

.field private specFlagList:Ljava/util/AbstractList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/AbstractList<",
            "Lcom/reandroid/arsc/item/SpecFlag;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lcom/reandroid/arsc/item/IntegerItem;)V
    .locals 0

    .line 34
    invoke-direct {p0}, Lcom/reandroid/arsc/item/IntegerArrayBlock;-><init>()V

    .line 35
    iput-object p1, p0, Lcom/reandroid/arsc/item/SpecFlagsArray;->entryCount:Lcom/reandroid/arsc/item/IntegerItem;

    .line 36
    invoke-virtual {p1, p0}, Lcom/reandroid/arsc/item/IntegerItem;->setBlockLoad(Lcom/reandroid/arsc/io/BlockLoad;)V

    .line 37
    invoke-virtual {p0, p0}, Lcom/reandroid/arsc/item/SpecFlagsArray;->setBlockLoad(Lcom/reandroid/arsc/io/BlockLoad;)V

    return-void
.end method

.method private flagFromJson(Lcom/reandroid/json/JSONObject;)V
    .locals 2

    .line 142
    const-string v0, "id"

    invoke-virtual {p1, v0}, Lcom/reandroid/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v0

    .line 143
    const-string v1, "flag"

    invoke-virtual {p1, v1}, Lcom/reandroid/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result p1

    .line 144
    invoke-direct {p0, v0, p1}, Lcom/reandroid/arsc/item/SpecFlagsArray;->setFlag(II)V

    return-void
.end method

.method private setFlag(II)V
    .locals 1

    const v0, 0xffff

    and-int/2addr p1, v0

    add-int/lit8 v0, p1, 0x1

    .line 68
    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/item/SpecFlagsArray;->ensureArraySize(I)V

    .line 69
    invoke-super {p0, p1, p2}, Lcom/reandroid/arsc/item/IntegerArrayBlock;->put(II)V

    return-void
.end method


# virtual methods
.method public fromJson(Lcom/reandroid/json/JSONArray;)V
    .locals 3

    const/4 v0, 0x0

    if-eqz p1, :cond_1

    .line 125
    invoke-virtual {p1}, Lcom/reandroid/json/JSONArray;->length()I

    move-result v1

    if-eqz v1, :cond_1

    .line 130
    invoke-virtual {p1}, Lcom/reandroid/json/JSONArray;->length()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    .line 134
    invoke-virtual {p1, v1}, Lcom/reandroid/json/JSONArray;->getJSONObject(I)Lcom/reandroid/json/JSONObject;

    move-result-object v2

    invoke-direct {p0, v2}, Lcom/reandroid/arsc/item/SpecFlagsArray;->flagFromJson(Lcom/reandroid/json/JSONObject;)V

    :goto_0
    if-ge v0, v1, :cond_0

    .line 137
    invoke-virtual {p1, v0}, Lcom/reandroid/json/JSONArray;->getJSONObject(I)Lcom/reandroid/json/JSONObject;

    move-result-object v2

    invoke-direct {p0, v2}, Lcom/reandroid/arsc/item/SpecFlagsArray;->flagFromJson(Lcom/reandroid/json/JSONObject;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 139
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/arsc/item/SpecFlagsArray;->refresh()V

    return-void

    .line 126
    :cond_1
    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/item/SpecFlagsArray;->setSize(I)V

    .line 127
    invoke-virtual {p0}, Lcom/reandroid/arsc/item/SpecFlagsArray;->refresh()V

    return-void
.end method

.method public bridge synthetic fromJson(Lcom/reandroid/json/JSONItem;)V
    .locals 0

    .line 30
    check-cast p1, Lcom/reandroid/json/JSONArray;

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/item/SpecFlagsArray;->fromJson(Lcom/reandroid/json/JSONArray;)V

    return-void
.end method

.method public get(I)I
    .locals 1

    const v0, 0xffff

    and-int/2addr p1, v0

    .line 74
    invoke-super {p0, p1}, Lcom/reandroid/arsc/item/IntegerArrayBlock;->get(I)I

    move-result p0

    return p0
.end method

.method public getFlag(I)Lcom/reandroid/arsc/item/SpecFlag;
    .locals 1

    const v0, 0xffff

    and-int/2addr p1, v0

    .line 56
    invoke-virtual {p0}, Lcom/reandroid/arsc/item/SpecFlagsArray;->size()I

    move-result v0

    if-lt p1, v0, :cond_0

    const/4 p0, 0x0

    return-object p0

    :cond_0
    shl-int/lit8 p1, p1, 0x2

    .line 60
    new-instance v0, Lcom/reandroid/arsc/item/SpecFlag;

    invoke-direct {v0, p0, p1}, Lcom/reandroid/arsc/item/SpecFlag;-><init>(Lcom/reandroid/arsc/item/SpecFlagsArray;I)V

    return-object v0
.end method

.method public listSpecFlags()Ljava/util/AbstractList;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/AbstractList<",
            "Lcom/reandroid/arsc/item/SpecFlag;",
            ">;"
        }
    .end annotation

    .line 40
    iget-object v0, p0, Lcom/reandroid/arsc/item/SpecFlagsArray;->specFlagList:Ljava/util/AbstractList;

    if-nez v0, :cond_0

    .line 41
    new-instance v0, Lcom/reandroid/arsc/item/SpecFlagsArray$1;

    invoke-direct {v0, p0}, Lcom/reandroid/arsc/item/SpecFlagsArray$1;-><init>(Lcom/reandroid/arsc/item/SpecFlagsArray;)V

    iput-object v0, p0, Lcom/reandroid/arsc/item/SpecFlagsArray;->specFlagList:Ljava/util/AbstractList;

    .line 52
    :cond_0
    iget-object p0, p0, Lcom/reandroid/arsc/item/SpecFlagsArray;->specFlagList:Ljava/util/AbstractList;

    return-object p0
.end method

.method public merge(Lcom/reandroid/arsc/item/SpecFlagsArray;)V
    .locals 4

    if-eqz p1, :cond_2

    if-eq p1, p0, :cond_2

    .line 90
    invoke-virtual {p1}, Lcom/reandroid/arsc/item/SpecFlagsArray;->size()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/item/SpecFlagsArray;->ensureArraySize(I)V

    .line 91
    invoke-virtual {p1}, Lcom/reandroid/arsc/item/SpecFlagsArray;->toArray()[I

    move-result-object p1

    .line 92
    invoke-virtual {p0}, Lcom/reandroid/arsc/item/SpecFlagsArray;->toArray()[I

    move-result-object v0

    const/4 v1, 0x0

    .line 93
    :goto_0
    array-length v2, p1

    if-ge v1, v2, :cond_1

    .line 94
    aget v2, p1, v1

    if-eqz v2, :cond_0

    .line 98
    aget v3, v0, v1

    or-int/2addr v3, v2

    .line 99
    invoke-virtual {p0, v1, v3}, Lcom/reandroid/arsc/item/SpecFlagsArray;->put(II)V

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 101
    :cond_1
    invoke-virtual {p0}, Lcom/reandroid/arsc/item/SpecFlagsArray;->refresh()V

    :cond_2
    return-void
.end method

.method public onBlockLoaded(Lcom/reandroid/arsc/io/BlockReader;Lcom/reandroid/arsc/base/Block;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 78
    iget-object p1, p0, Lcom/reandroid/arsc/item/SpecFlagsArray;->entryCount:Lcom/reandroid/arsc/item/IntegerItem;

    if-ne p2, p1, :cond_0

    .line 79
    invoke-virtual {p1}, Lcom/reandroid/arsc/item/IntegerItem;->get()I

    move-result p1

    invoke-super {p0, p1}, Lcom/reandroid/arsc/item/IntegerArrayBlock;->setSize(I)V

    :cond_0
    return-void
.end method

.method public refresh()V
    .locals 1

    .line 83
    iget-object v0, p0, Lcom/reandroid/arsc/item/SpecFlagsArray;->entryCount:Lcom/reandroid/arsc/item/IntegerItem;

    invoke-virtual {p0}, Lcom/reandroid/arsc/item/SpecFlagsArray;->size()I

    move-result p0

    invoke-virtual {v0, p0}, Lcom/reandroid/arsc/item/IntegerItem;->set(I)V

    return-void
.end method

.method public set(II)V
    .locals 0

    .line 63
    invoke-direct {p0, p1, p2}, Lcom/reandroid/arsc/item/SpecFlagsArray;->setFlag(II)V

    .line 64
    invoke-virtual {p0}, Lcom/reandroid/arsc/item/SpecFlagsArray;->refresh()V

    return-void
.end method

.method public toJson()Lcom/reandroid/json/JSONArray;
    .locals 5

    .line 106
    new-instance v0, Lcom/reandroid/json/JSONArray;

    invoke-direct {v0}, Lcom/reandroid/json/JSONArray;-><init>()V

    .line 107
    invoke-virtual {p0}, Lcom/reandroid/arsc/item/SpecFlagsArray;->toArray()[I

    move-result-object p0

    const/4 v1, 0x0

    .line 108
    :goto_0
    array-length v2, p0

    if-ge v1, v2, :cond_1

    .line 109
    aget v2, p0, v1

    if-eqz v2, :cond_0

    .line 113
    new-instance v3, Lcom/reandroid/json/JSONObject;

    invoke-direct {v3}, Lcom/reandroid/json/JSONObject;-><init>()V

    .line 114
    const-string v4, "id"

    invoke-virtual {v3, v4, v1}, Lcom/reandroid/json/JSONObject;->put(Ljava/lang/String;I)Lcom/reandroid/json/JSONObject;

    .line 115
    const-string v4, "flag"

    invoke-virtual {v3, v4, v2}, Lcom/reandroid/json/JSONObject;->put(Ljava/lang/String;I)Lcom/reandroid/json/JSONObject;

    .line 116
    invoke-virtual {v0, v3}, Lcom/reandroid/json/JSONArray;->put(Ljava/lang/Object;)Lcom/reandroid/json/JSONArray;

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 118
    :cond_1
    invoke-virtual {v0}, Lcom/reandroid/json/JSONArray;->length()I

    move-result p0

    if-nez p0, :cond_2

    const/4 p0, 0x0

    return-object p0

    :cond_2
    return-object v0
.end method

.method public bridge synthetic toJson()Lcom/reandroid/json/JSONItem;
    .locals 0

    .line 30
    invoke-virtual {p0}, Lcom/reandroid/arsc/item/SpecFlagsArray;->toJson()Lcom/reandroid/json/JSONArray;

    move-result-object p0

    return-object p0
.end method
