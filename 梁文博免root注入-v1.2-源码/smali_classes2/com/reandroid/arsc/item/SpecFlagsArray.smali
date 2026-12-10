.class public Lcom/reandroid/arsc/item/SpecFlagsArray;
.super Lcom/reandroid/arsc/item/IntegerArrayBlock;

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

    invoke-direct {p0}, Lcom/reandroid/arsc/item/IntegerArrayBlock;-><init>()V

    iput-object p1, p0, Lcom/reandroid/arsc/item/SpecFlagsArray;->entryCount:Lcom/reandroid/arsc/item/IntegerItem;

    invoke-virtual {p1, p0}, Lcom/reandroid/arsc/item/IntegerItem;->setBlockLoad(Lcom/reandroid/arsc/io/BlockLoad;)V

    invoke-virtual {p0, p0}, Lcom/reandroid/arsc/item/SpecFlagsArray;->setBlockLoad(Lcom/reandroid/arsc/io/BlockLoad;)V

    return-void
.end method

.method private flagFromJson(Lcom/reandroid/json/JSONObject;)V
    .locals 2

    const-string v0, "id"

    invoke-virtual {p1, v0}, Lcom/reandroid/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v0

    const-string v1, "flag"

    invoke-virtual {p1, v1}, Lcom/reandroid/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result p1

    invoke-direct {p0, v0, p1}, Lcom/reandroid/arsc/item/SpecFlagsArray;->setFlag(II)V

    return-void
.end method

.method private setFlag(II)V
    .locals 1

    const v0, 0xffff

    and-int/2addr p1, v0

    add-int/lit8 v0, p1, 0x1

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/item/SpecFlagsArray;->ensureArraySize(I)V

    invoke-super {p0, p1, p2}, Lcom/reandroid/arsc/item/IntegerArrayBlock;->put(II)V

    return-void
.end method


# virtual methods
.method public fromJson(Lcom/reandroid/json/JSONArray;)V
    .locals 3

    const/4 v0, 0x0

    if-eqz p1, :cond_1

    invoke-virtual {p1}, Lcom/reandroid/json/JSONArray;->length()I

    move-result v1

    if-eqz v1, :cond_1

    invoke-virtual {p1}, Lcom/reandroid/json/JSONArray;->length()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    invoke-virtual {p1, v1}, Lcom/reandroid/json/JSONArray;->getJSONObject(I)Lcom/reandroid/json/JSONObject;

    move-result-object v2

    invoke-direct {p0, v2}, Lcom/reandroid/arsc/item/SpecFlagsArray;->flagFromJson(Lcom/reandroid/json/JSONObject;)V

    :goto_0
    if-ge v0, v1, :cond_0

    invoke-virtual {p1, v0}, Lcom/reandroid/json/JSONArray;->getJSONObject(I)Lcom/reandroid/json/JSONObject;

    move-result-object v2

    invoke-direct {p0, v2}, Lcom/reandroid/arsc/item/SpecFlagsArray;->flagFromJson(Lcom/reandroid/json/JSONObject;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/arsc/item/SpecFlagsArray;->refresh()V

    return-void

    :cond_1
    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/item/SpecFlagsArray;->setSize(I)V

    invoke-virtual {p0}, Lcom/reandroid/arsc/item/SpecFlagsArray;->refresh()V

    return-void
.end method

.method public bridge synthetic fromJson(Lcom/reandroid/json/JSONItem;)V
    .locals 0

    check-cast p1, Lcom/reandroid/json/JSONArray;

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/item/SpecFlagsArray;->fromJson(Lcom/reandroid/json/JSONArray;)V

    return-void
.end method

.method public get(I)I
    .locals 1

    const v0, 0xffff

    and-int/2addr p1, v0

    invoke-super {p0, p1}, Lcom/reandroid/arsc/item/IntegerArrayBlock;->get(I)I

    move-result p0

    return p0
.end method

.method public getFlag(I)Lcom/reandroid/arsc/item/SpecFlag;
    .locals 1

    const v0, 0xffff

    and-int/2addr p1, v0

    invoke-virtual {p0}, Lcom/reandroid/arsc/item/SpecFlagsArray;->size()I

    move-result v0

    if-lt p1, v0, :cond_0

    const/4 p0, 0x0

    return-object p0

    :cond_0
    shl-int/lit8 p1, p1, 0x2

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

    iget-object v0, p0, Lcom/reandroid/arsc/item/SpecFlagsArray;->specFlagList:Ljava/util/AbstractList;

    if-nez v0, :cond_0

    new-instance v0, Lcom/reandroid/arsc/item/SpecFlagsArray$1;

    invoke-direct {v0, p0}, Lcom/reandroid/arsc/item/SpecFlagsArray$1;-><init>(Lcom/reandroid/arsc/item/SpecFlagsArray;)V

    iput-object v0, p0, Lcom/reandroid/arsc/item/SpecFlagsArray;->specFlagList:Ljava/util/AbstractList;

    :cond_0
    iget-object p0, p0, Lcom/reandroid/arsc/item/SpecFlagsArray;->specFlagList:Ljava/util/AbstractList;

    return-object p0
.end method

.method public merge(Lcom/reandroid/arsc/item/SpecFlagsArray;)V
    .locals 4

    if-eqz p1, :cond_2

    if-eq p1, p0, :cond_2

    invoke-virtual {p1}, Lcom/reandroid/arsc/item/SpecFlagsArray;->size()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/item/SpecFlagsArray;->ensureArraySize(I)V

    invoke-virtual {p1}, Lcom/reandroid/arsc/item/SpecFlagsArray;->toArray()[I

    move-result-object p1

    invoke-virtual {p0}, Lcom/reandroid/arsc/item/SpecFlagsArray;->toArray()[I

    move-result-object v0

    const/4 v1, 0x0

    :goto_0
    array-length v2, p1

    if-ge v1, v2, :cond_1

    aget v2, p1, v1

    if-eqz v2, :cond_0

    aget v3, v0, v1

    or-int/2addr v3, v2

    invoke-virtual {p0, v1, v3}, Lcom/reandroid/arsc/item/SpecFlagsArray;->put(II)V

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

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

    iget-object p1, p0, Lcom/reandroid/arsc/item/SpecFlagsArray;->entryCount:Lcom/reandroid/arsc/item/IntegerItem;

    if-ne p2, p1, :cond_0

    invoke-virtual {p1}, Lcom/reandroid/arsc/item/IntegerItem;->get()I

    move-result p1

    invoke-super {p0, p1}, Lcom/reandroid/arsc/item/IntegerArrayBlock;->setSize(I)V

    :cond_0
    return-void
.end method

.method public refresh()V
    .locals 1

    iget-object v0, p0, Lcom/reandroid/arsc/item/SpecFlagsArray;->entryCount:Lcom/reandroid/arsc/item/IntegerItem;

    invoke-virtual {p0}, Lcom/reandroid/arsc/item/SpecFlagsArray;->size()I

    move-result p0

    invoke-virtual {v0, p0}, Lcom/reandroid/arsc/item/IntegerItem;->set(I)V

    return-void
.end method

.method public set(II)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/reandroid/arsc/item/SpecFlagsArray;->setFlag(II)V

    invoke-virtual {p0}, Lcom/reandroid/arsc/item/SpecFlagsArray;->refresh()V

    return-void
.end method

.method public toJson()Lcom/reandroid/json/JSONArray;
    .locals 5

    new-instance v0, Lcom/reandroid/json/JSONArray;

    invoke-direct {v0}, Lcom/reandroid/json/JSONArray;-><init>()V

    invoke-virtual {p0}, Lcom/reandroid/arsc/item/SpecFlagsArray;->toArray()[I

    move-result-object p0

    const/4 v1, 0x0

    :goto_0
    array-length v2, p0

    if-ge v1, v2, :cond_1

    aget v2, p0, v1

    if-eqz v2, :cond_0

    new-instance v3, Lcom/reandroid/json/JSONObject;

    invoke-direct {v3}, Lcom/reandroid/json/JSONObject;-><init>()V

    const-string v4, "id"

    invoke-virtual {v3, v4, v1}, Lcom/reandroid/json/JSONObject;->put(Ljava/lang/String;I)Lcom/reandroid/json/JSONObject;

    const-string v4, "flag"

    invoke-virtual {v3, v4, v2}, Lcom/reandroid/json/JSONObject;->put(Ljava/lang/String;I)Lcom/reandroid/json/JSONObject;

    invoke-virtual {v0, v3}, Lcom/reandroid/json/JSONArray;->put(Ljava/lang/Object;)Lcom/reandroid/json/JSONArray;

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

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

    invoke-virtual {p0}, Lcom/reandroid/arsc/item/SpecFlagsArray;->toJson()Lcom/reandroid/json/JSONArray;

    move-result-object p0

    return-object p0
.end method
