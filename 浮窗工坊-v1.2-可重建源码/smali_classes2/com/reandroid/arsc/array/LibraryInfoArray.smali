.class public Lcom/reandroid/arsc/array/LibraryInfoArray;
.super Lcom/reandroid/arsc/base/BlockArray;
.source "LibraryInfoArray.java"

# interfaces
.implements Lcom/reandroid/json/JSONConvert;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/reandroid/arsc/base/BlockArray<",
        "Lcom/reandroid/arsc/value/LibraryInfo;",
        ">;",
        "Lcom/reandroid/json/JSONConvert<",
        "Lcom/reandroid/json/JSONArray;",
        ">;"
    }
.end annotation


# instance fields
.field private final mInfoCount:Lcom/reandroid/arsc/item/IntegerItem;


# direct methods
.method public constructor <init>(Lcom/reandroid/arsc/item/IntegerItem;)V
    .locals 0

    .line 30
    invoke-direct {p0}, Lcom/reandroid/arsc/base/BlockArray;-><init>()V

    .line 31
    iput-object p1, p0, Lcom/reandroid/arsc/array/LibraryInfoArray;->mInfoCount:Lcom/reandroid/arsc/item/IntegerItem;

    return-void
.end method


# virtual methods
.method public containsLibraryInfo(Ljava/lang/String;)Z
    .locals 1

    .line 35
    invoke-virtual {p0}, Lcom/reandroid/arsc/array/LibraryInfoArray;->getChildes()Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/arsc/value/LibraryInfo;

    .line 36
    invoke-virtual {v0, p1}, Lcom/reandroid/arsc/value/LibraryInfo;->packageNameMatches(Ljava/lang/String;)Z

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
    invoke-virtual {p0}, Lcom/reandroid/arsc/array/LibraryInfoArray;->clear()V

    if-eqz p1, :cond_0

    .line 97
    invoke-virtual {p1}, Lcom/reandroid/json/JSONArray;->length()I

    move-result v0

    .line 98
    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/array/LibraryInfoArray;->ensureSize(I)V

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_0

    .line 100
    invoke-virtual {p1, v1}, Lcom/reandroid/json/JSONArray;->getJSONObject(I)Lcom/reandroid/json/JSONObject;

    move-result-object v2

    .line 101
    invoke-virtual {p0, v1}, Lcom/reandroid/arsc/array/LibraryInfoArray;->get(I)Lcom/reandroid/arsc/base/Block;

    move-result-object v3

    check-cast v3, Lcom/reandroid/arsc/value/LibraryInfo;

    .line 102
    invoke-virtual {v3, v2}, Lcom/reandroid/arsc/value/LibraryInfo;->fromJson(Lcom/reandroid/json/JSONObject;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public bridge synthetic fromJson(Lcom/reandroid/json/JSONItem;)V
    .locals 0

    .line 28
    check-cast p1, Lcom/reandroid/json/JSONArray;

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/array/LibraryInfoArray;->fromJson(Lcom/reandroid/json/JSONArray;)V

    return-void
.end method

.method public getById(I)Lcom/reandroid/arsc/value/LibraryInfo;
    .locals 2

    .line 55
    invoke-virtual {p0}, Lcom/reandroid/arsc/array/LibraryInfoArray;->listItems()Ljava/lang/Iterable;

    move-result-object p0

    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/arsc/value/LibraryInfo;

    if-eqz v0, :cond_0

    .line 56
    invoke-virtual {v0}, Lcom/reandroid/arsc/value/LibraryInfo;->getId()I

    move-result v1

    if-ne p1, v1, :cond_0

    return-object v0

    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method public getOrCreate(I)Lcom/reandroid/arsc/value/LibraryInfo;
    .locals 2

    .line 44
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/array/LibraryInfoArray;->getById(I)Lcom/reandroid/arsc/value/LibraryInfo;

    move-result-object v0

    if-eqz v0, :cond_0

    return-object v0

    .line 48
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/arsc/array/LibraryInfoArray;->size()I

    move-result v0

    add-int/lit8 v1, v0, 0x1

    .line 49
    invoke-virtual {p0, v1}, Lcom/reandroid/arsc/array/LibraryInfoArray;->ensureSize(I)V

    .line 50
    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/array/LibraryInfoArray;->get(I)Lcom/reandroid/arsc/base/Block;

    move-result-object p0

    check-cast p0, Lcom/reandroid/arsc/value/LibraryInfo;

    .line 51
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/value/LibraryInfo;->setId(I)V

    return-object p0
.end method

.method public merge(Lcom/reandroid/arsc/array/LibraryInfoArray;)V
    .locals 2

    if-eqz p1, :cond_0

    if-eq p1, p0, :cond_0

    .line 106
    invoke-virtual {p1}, Lcom/reandroid/arsc/array/LibraryInfoArray;->size()I

    move-result v0

    if-eqz v0, :cond_0

    .line 109
    invoke-virtual {p1}, Lcom/reandroid/arsc/array/LibraryInfoArray;->listItems()Ljava/lang/Iterable;

    move-result-object p1

    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/arsc/value/LibraryInfo;

    .line 110
    invoke-virtual {v0}, Lcom/reandroid/arsc/value/LibraryInfo;->getId()I

    move-result v1

    invoke-virtual {p0, v1}, Lcom/reandroid/arsc/array/LibraryInfoArray;->getOrCreate(I)Lcom/reandroid/arsc/value/LibraryInfo;

    move-result-object v1

    .line 111
    invoke-virtual {v1, v0}, Lcom/reandroid/arsc/value/LibraryInfo;->merge(Lcom/reandroid/arsc/value/LibraryInfo;)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public bridge synthetic newInstance()Lcom/reandroid/arsc/base/Block;
    .locals 0

    .line 28
    invoke-virtual {p0}, Lcom/reandroid/arsc/array/LibraryInfoArray;->newInstance()Lcom/reandroid/arsc/value/LibraryInfo;

    move-result-object p0

    return-object p0
.end method

.method public newInstance()Lcom/reandroid/arsc/value/LibraryInfo;
    .locals 0

    .line 64
    new-instance p0, Lcom/reandroid/arsc/value/LibraryInfo;

    invoke-direct {p0}, Lcom/reandroid/arsc/value/LibraryInfo;-><init>()V

    return-object p0
.end method

.method public onReadBytes(Lcom/reandroid/arsc/io/BlockReader;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 74
    iget-object v0, p0, Lcom/reandroid/arsc/array/LibraryInfoArray;->mInfoCount:Lcom/reandroid/arsc/item/IntegerItem;

    invoke-virtual {v0}, Lcom/reandroid/arsc/item/IntegerItem;->get()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/array/LibraryInfoArray;->setSize(I)V

    .line 75
    invoke-super {p0, p1}, Lcom/reandroid/arsc/base/BlockArray;->onReadBytes(Lcom/reandroid/arsc/io/BlockReader;)V

    return-void
.end method

.method protected onRefreshed()V
    .locals 1

    .line 69
    iget-object v0, p0, Lcom/reandroid/arsc/array/LibraryInfoArray;->mInfoCount:Lcom/reandroid/arsc/item/IntegerItem;

    invoke-virtual {p0}, Lcom/reandroid/arsc/array/LibraryInfoArray;->size()I

    move-result p0

    invoke-virtual {v0, p0}, Lcom/reandroid/arsc/item/IntegerItem;->set(I)V

    return-void
.end method

.method public toJson()Lcom/reandroid/json/JSONArray;
    .locals 3

    .line 79
    new-instance v0, Lcom/reandroid/json/JSONArray;

    invoke-direct {v0}, Lcom/reandroid/json/JSONArray;-><init>()V

    .line 81
    invoke-virtual {p0}, Lcom/reandroid/arsc/array/LibraryInfoArray;->listItems()Ljava/lang/Iterable;

    move-result-object p0

    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    const/4 v1, 0x0

    :cond_0
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/reandroid/arsc/value/LibraryInfo;

    .line 82
    invoke-virtual {v2}, Lcom/reandroid/arsc/value/LibraryInfo;->toJson()Lcom/reandroid/json/JSONObject;

    move-result-object v2

    if-eqz v2, :cond_0

    .line 86
    invoke-virtual {v0, v1, v2}, Lcom/reandroid/json/JSONArray;->put(ILjava/lang/Object;)Lcom/reandroid/json/JSONArray;

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return-object v0
.end method

.method public bridge synthetic toJson()Lcom/reandroid/json/JSONItem;
    .locals 0

    .line 28
    invoke-virtual {p0}, Lcom/reandroid/arsc/array/LibraryInfoArray;->toJson()Lcom/reandroid/json/JSONArray;

    move-result-object p0

    return-object p0
.end method
