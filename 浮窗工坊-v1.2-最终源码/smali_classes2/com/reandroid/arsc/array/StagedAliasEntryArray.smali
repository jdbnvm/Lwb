.class public Lcom/reandroid/arsc/array/StagedAliasEntryArray;
.super Lcom/reandroid/arsc/base/BlockArray;
.source "StagedAliasEntryArray.java"

# interfaces
.implements Lcom/reandroid/arsc/io/BlockLoad;
.implements Lcom/reandroid/json/JSONConvert;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/reandroid/arsc/base/BlockArray<",
        "Lcom/reandroid/arsc/value/StagedAliasEntry;",
        ">;",
        "Lcom/reandroid/arsc/io/BlockLoad;",
        "Lcom/reandroid/json/JSONConvert<",
        "Lcom/reandroid/json/JSONArray;",
        ">;"
    }
.end annotation


# instance fields
.field private final count:Lcom/reandroid/arsc/item/IntegerItem;


# direct methods
.method public constructor <init>(Lcom/reandroid/arsc/item/IntegerItem;)V
    .locals 0

    .line 34
    invoke-direct {p0}, Lcom/reandroid/arsc/base/BlockArray;-><init>()V

    .line 35
    iput-object p1, p0, Lcom/reandroid/arsc/array/StagedAliasEntryArray;->count:Lcom/reandroid/arsc/item/IntegerItem;

    .line 36
    invoke-virtual {p1, p0}, Lcom/reandroid/arsc/item/IntegerItem;->setBlockLoad(Lcom/reandroid/arsc/io/BlockLoad;)V

    return-void
.end method

.method private updateCount()V
    .locals 1

    .line 74
    iget-object v0, p0, Lcom/reandroid/arsc/array/StagedAliasEntryArray;->count:Lcom/reandroid/arsc/item/IntegerItem;

    invoke-virtual {p0}, Lcom/reandroid/arsc/array/StagedAliasEntryArray;->size()I

    move-result p0

    invoke-virtual {v0, p0}, Lcom/reandroid/arsc/item/IntegerItem;->set(I)V

    return-void
.end method


# virtual methods
.method public contains(Lcom/reandroid/arsc/value/StagedAliasEntry;)Z
    .locals 1

    .line 39
    invoke-virtual {p0}, Lcom/reandroid/arsc/array/StagedAliasEntryArray;->iterator()Ljava/util/Iterator;

    move-result-object p0

    .line 40
    :cond_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 41
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/arsc/value/StagedAliasEntry;

    .line 42
    invoke-virtual {v0, p1}, Lcom/reandroid/arsc/value/StagedAliasEntry;->isEqual(Lcom/reandroid/arsc/value/StagedAliasEntry;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_1
    const/4 p0, 0x0

    return p0
.end method

.method public fromJson(Lcom/reandroid/json/JSONArray;)V
    .locals 4

    .line 93
    invoke-virtual {p0}, Lcom/reandroid/arsc/array/StagedAliasEntryArray;->clear()V

    if-eqz p1, :cond_0

    .line 97
    invoke-virtual {p1}, Lcom/reandroid/json/JSONArray;->length()I

    move-result v0

    .line 98
    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/array/StagedAliasEntryArray;->setSize(I)V

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_0

    .line 100
    invoke-virtual {p0, v1}, Lcom/reandroid/arsc/array/StagedAliasEntryArray;->get(I)Lcom/reandroid/arsc/base/Block;

    move-result-object v2

    check-cast v2, Lcom/reandroid/arsc/value/StagedAliasEntry;

    invoke-virtual {p1, v1}, Lcom/reandroid/json/JSONArray;->getJSONObject(I)Lcom/reandroid/json/JSONObject;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/reandroid/arsc/value/StagedAliasEntry;->fromJson(Lcom/reandroid/json/JSONObject;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public bridge synthetic fromJson(Lcom/reandroid/json/JSONItem;)V
    .locals 0

    .line 30
    check-cast p1, Lcom/reandroid/json/JSONArray;

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/array/StagedAliasEntryArray;->fromJson(Lcom/reandroid/json/JSONArray;)V

    return-void
.end method

.method public bridge synthetic newInstance()Lcom/reandroid/arsc/base/Block;
    .locals 0

    .line 30
    invoke-virtual {p0}, Lcom/reandroid/arsc/array/StagedAliasEntryArray;->newInstance()Lcom/reandroid/arsc/value/StagedAliasEntry;

    move-result-object p0

    return-object p0
.end method

.method public newInstance()Lcom/reandroid/arsc/value/StagedAliasEntry;
    .locals 0

    .line 65
    new-instance p0, Lcom/reandroid/arsc/value/StagedAliasEntry;

    invoke-direct {p0}, Lcom/reandroid/arsc/value/StagedAliasEntry;-><init>()V

    return-object p0
.end method

.method public onBlockLoaded(Lcom/reandroid/arsc/io/BlockReader;Lcom/reandroid/arsc/base/Block;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 69
    iget-object p1, p0, Lcom/reandroid/arsc/array/StagedAliasEntryArray;->count:Lcom/reandroid/arsc/item/IntegerItem;

    if-ne p2, p1, :cond_0

    .line 70
    invoke-virtual {p1}, Lcom/reandroid/arsc/item/IntegerItem;->get()I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/array/StagedAliasEntryArray;->setSize(I)V

    :cond_0
    return-void
.end method

.method protected onRefreshed()V
    .locals 0

    .line 61
    invoke-direct {p0}, Lcom/reandroid/arsc/array/StagedAliasEntryArray;->updateCount()V

    return-void
.end method

.method public searchByStagedResId(I)Lcom/reandroid/arsc/value/StagedAliasEntry;
    .locals 2

    .line 49
    invoke-virtual {p0}, Lcom/reandroid/arsc/array/StagedAliasEntryArray;->iterator()Ljava/util/Iterator;

    move-result-object p0

    .line 50
    :cond_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 51
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/arsc/value/StagedAliasEntry;

    .line 52
    invoke-virtual {v0}, Lcom/reandroid/arsc/value/StagedAliasEntry;->getStagedResId()I

    move-result v1

    if-ne p1, v1, :cond_0

    return-object v0

    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method public toJson()Lcom/reandroid/json/JSONArray;
    .locals 3

    .line 79
    invoke-virtual {p0}, Lcom/reandroid/arsc/array/StagedAliasEntryArray;->size()I

    move-result v0

    if-nez v0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 82
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/arsc/array/StagedAliasEntryArray;->iterator()Ljava/util/Iterator;

    move-result-object v0

    .line 83
    new-instance v1, Lcom/reandroid/json/JSONArray;

    invoke-virtual {p0}, Lcom/reandroid/arsc/array/StagedAliasEntryArray;->size()I

    move-result p0

    invoke-direct {v1, p0}, Lcom/reandroid/json/JSONArray;-><init>(I)V

    .line 85
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result p0

    if-eqz p0, :cond_1

    .line 86
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/reandroid/arsc/value/StagedAliasEntry;

    .line 87
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/StagedAliasEntry;->toJson()Lcom/reandroid/json/JSONObject;

    move-result-object p0

    const/4 v2, 0x0

    invoke-virtual {v1, v2, p0}, Lcom/reandroid/json/JSONArray;->put(ILjava/lang/Object;)Lcom/reandroid/json/JSONArray;

    goto :goto_0

    :cond_1
    return-object v1
.end method

.method public bridge synthetic toJson()Lcom/reandroid/json/JSONItem;
    .locals 0

    .line 30
    invoke-virtual {p0}, Lcom/reandroid/arsc/array/StagedAliasEntryArray;->toJson()Lcom/reandroid/json/JSONArray;

    move-result-object p0

    return-object p0
.end method
