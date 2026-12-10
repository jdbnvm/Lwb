.class public Lcom/reandroid/arsc/array/PackageArray;
.super Lcom/reandroid/arsc/base/BlockArray;
.source "PackageArray.java"

# interfaces
.implements Lcom/reandroid/arsc/io/BlockLoad;
.implements Lcom/reandroid/json/JSONConvert;
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/reandroid/arsc/base/BlockArray<",
        "Lcom/reandroid/arsc/chunk/PackageBlock;",
        ">;",
        "Lcom/reandroid/arsc/io/BlockLoad;",
        "Lcom/reandroid/json/JSONConvert<",
        "Lcom/reandroid/json/JSONArray;",
        ">;",
        "Ljava/util/Comparator<",
        "Lcom/reandroid/arsc/chunk/PackageBlock;",
        ">;"
    }
.end annotation


# instance fields
.field private final mPackageCount:Lcom/reandroid/arsc/item/IntegerItem;


# direct methods
.method public constructor <init>(Lcom/reandroid/arsc/item/IntegerItem;)V
    .locals 0

    .line 37
    invoke-direct {p0}, Lcom/reandroid/arsc/base/BlockArray;-><init>()V

    .line 38
    iput-object p1, p0, Lcom/reandroid/arsc/array/PackageArray;->mPackageCount:Lcom/reandroid/arsc/item/IntegerItem;

    .line 39
    invoke-virtual {p1, p0}, Lcom/reandroid/arsc/item/IntegerItem;->setBlockLoad(Lcom/reandroid/arsc/io/BlockLoad;)V

    return-void
.end method

.method private pickOne(Ljava/util/List;I)Lcom/reandroid/arsc/chunk/PackageBlock;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/reandroid/arsc/chunk/PackageBlock;",
            ">;I)",
            "Lcom/reandroid/arsc/chunk/PackageBlock;"
        }
    .end annotation

    const/4 p0, 0x0

    if-eqz p1, :cond_4

    .line 56
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    if-eqz v0, :cond_4

    .line 59
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    if-nez p2, :cond_0

    const/4 p0, 0x0

    .line 60
    invoke-interface {p1, p0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/reandroid/arsc/chunk/PackageBlock;

    return-object p0

    .line 63
    :cond_0
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_1
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_4

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/arsc/chunk/PackageBlock;

    if-eqz v0, :cond_1

    if-eqz p2, :cond_2

    .line 67
    invoke-virtual {v0}, Lcom/reandroid/arsc/chunk/PackageBlock;->getId()I

    move-result v1

    if-ne p2, v1, :cond_1

    :cond_2
    if-eqz p0, :cond_3

    .line 72
    invoke-virtual {v0}, Lcom/reandroid/arsc/chunk/PackageBlock;->getHeaderBlock()Lcom/reandroid/arsc/header/HeaderBlock;

    move-result-object v1

    check-cast v1, Lcom/reandroid/arsc/header/PackageHeader;

    invoke-virtual {v1}, Lcom/reandroid/arsc/header/PackageHeader;->getChunkSize()I

    move-result v1

    .line 73
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/PackageBlock;->getHeaderBlock()Lcom/reandroid/arsc/header/HeaderBlock;

    move-result-object v2

    check-cast v2, Lcom/reandroid/arsc/header/PackageHeader;

    invoke-virtual {v2}, Lcom/reandroid/arsc/header/PackageHeader;->getChunkSize()I

    move-result v2

    if-le v1, v2, :cond_1

    :cond_3
    move-object p0, v0

    goto :goto_0

    :cond_4
    return-object p0
.end method

.method private refreshPackageCount()V
    .locals 1

    .line 128
    iget-object v0, p0, Lcom/reandroid/arsc/array/PackageArray;->mPackageCount:Lcom/reandroid/arsc/item/IntegerItem;

    invoke-virtual {p0}, Lcom/reandroid/arsc/array/PackageArray;->size()I

    move-result p0

    invoke-virtual {v0, p0}, Lcom/reandroid/arsc/item/IntegerItem;->set(I)V

    return-void
.end method


# virtual methods
.method public compare(Lcom/reandroid/arsc/chunk/PackageBlock;Lcom/reandroid/arsc/chunk/PackageBlock;)I
    .locals 0

    .line 174
    invoke-virtual {p1, p2}, Lcom/reandroid/arsc/chunk/PackageBlock;->compareTo(Lcom/reandroid/arsc/chunk/PackageBlock;)I

    move-result p0

    return p0
.end method

.method public bridge synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 0

    .line 34
    check-cast p1, Lcom/reandroid/arsc/chunk/PackageBlock;

    check-cast p2, Lcom/reandroid/arsc/chunk/PackageBlock;

    invoke-virtual {p0, p1, p2}, Lcom/reandroid/arsc/array/PackageArray;->compare(Lcom/reandroid/arsc/chunk/PackageBlock;Lcom/reandroid/arsc/chunk/PackageBlock;)I

    move-result p0

    return p0
.end method

.method public destroy()V
    .locals 2

    const/4 v0, 0x1

    .line 42
    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/array/PackageArray;->iterator(Z)Ljava/util/Iterator;

    move-result-object v0

    .line 43
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 44
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/reandroid/arsc/chunk/PackageBlock;

    .line 45
    invoke-virtual {v1}, Lcom/reandroid/arsc/chunk/PackageBlock;->destroy()V

    goto :goto_0

    .line 47
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/arsc/array/PackageArray;->clear()V

    return-void
.end method

.method public fromJson(Lcom/reandroid/json/JSONArray;)V
    .locals 4

    .line 154
    invoke-virtual {p1}, Lcom/reandroid/json/JSONArray;->length()I

    move-result v0

    .line 155
    invoke-virtual {p0}, Lcom/reandroid/arsc/array/PackageArray;->clear()V

    .line 156
    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/array/PackageArray;->ensureSize(I)V

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_0

    .line 158
    invoke-virtual {p1, v1}, Lcom/reandroid/json/JSONArray;->getJSONObject(I)Lcom/reandroid/json/JSONObject;

    move-result-object v2

    .line 159
    invoke-virtual {p0, v1}, Lcom/reandroid/arsc/array/PackageArray;->get(I)Lcom/reandroid/arsc/base/Block;

    move-result-object v3

    check-cast v3, Lcom/reandroid/arsc/chunk/PackageBlock;

    .line 160
    invoke-virtual {v3, v2}, Lcom/reandroid/arsc/chunk/PackageBlock;->fromJson(Lcom/reandroid/json/JSONObject;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public bridge synthetic fromJson(Lcom/reandroid/json/JSONItem;)V
    .locals 0

    .line 34
    check-cast p1, Lcom/reandroid/json/JSONArray;

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/array/PackageArray;->fromJson(Lcom/reandroid/json/JSONArray;)V

    return-void
.end method

.method public getOrCreate(B)Lcom/reandroid/arsc/chunk/PackageBlock;
    .locals 0

    and-int/lit16 p1, p1, 0xff

    .line 86
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/array/PackageArray;->getOrCreate(I)Lcom/reandroid/arsc/chunk/PackageBlock;

    move-result-object p0

    return-object p0
.end method

.method public getOrCreate(I)Lcom/reandroid/arsc/chunk/PackageBlock;
    .locals 1

    .line 89
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/array/PackageArray;->getPackageBlockById(I)Lcom/reandroid/arsc/chunk/PackageBlock;

    move-result-object v0

    if-eqz v0, :cond_0

    return-object v0

    .line 93
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/arsc/array/PackageArray;->createNext()Lcom/reandroid/arsc/base/Block;

    move-result-object p0

    check-cast p0, Lcom/reandroid/arsc/chunk/PackageBlock;

    .line 94
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/chunk/PackageBlock;->setId(I)V

    .line 95
    const-string p1, "PACKAGE NAME"

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/chunk/PackageBlock;->setName(Ljava/lang/String;)V

    return-object p0
.end method

.method public getPackageBlockById(I)Lcom/reandroid/arsc/chunk/PackageBlock;
    .locals 2

    const/4 v0, 0x1

    .line 99
    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/array/PackageArray;->iterator(Z)Ljava/util/Iterator;

    move-result-object p0

    .line 100
    :cond_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 101
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/arsc/chunk/PackageBlock;

    .line 102
    invoke-virtual {v0}, Lcom/reandroid/arsc/chunk/PackageBlock;->getId()I

    move-result v1

    if-ne v1, p1, :cond_0

    return-object v0

    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method public getPackageBlockByName(Ljava/lang/String;)Lcom/reandroid/arsc/chunk/PackageBlock;
    .locals 2

    const/4 v0, 0x1

    .line 109
    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/array/PackageArray;->iterator(Z)Ljava/util/Iterator;

    move-result-object p0

    .line 110
    :cond_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 111
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/arsc/chunk/PackageBlock;

    .line 112
    invoke-virtual {v0}, Lcom/reandroid/arsc/chunk/PackageBlock;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-static {p1, v1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    return-object v0

    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method public merge(Lcom/reandroid/arsc/array/PackageArray;)V
    .locals 2

    if-eqz p1, :cond_0

    if-eq p1, p0, :cond_0

    .line 167
    invoke-virtual {p1}, Lcom/reandroid/arsc/array/PackageArray;->listItems()Ljava/lang/Iterable;

    move-result-object p1

    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/arsc/chunk/PackageBlock;

    .line 168
    invoke-virtual {v0}, Lcom/reandroid/arsc/chunk/PackageBlock;->getId()I

    move-result v1

    invoke-virtual {p0, v1}, Lcom/reandroid/arsc/array/PackageArray;->getOrCreate(I)Lcom/reandroid/arsc/chunk/PackageBlock;

    move-result-object v1

    .line 169
    invoke-virtual {v1, v0}, Lcom/reandroid/arsc/chunk/PackageBlock;->merge(Lcom/reandroid/arsc/chunk/PackageBlock;)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public bridge synthetic newInstance()Lcom/reandroid/arsc/base/Block;
    .locals 0

    .line 34
    invoke-virtual {p0}, Lcom/reandroid/arsc/array/PackageArray;->newInstance()Lcom/reandroid/arsc/chunk/PackageBlock;

    move-result-object p0

    return-object p0
.end method

.method public newInstance()Lcom/reandroid/arsc/chunk/PackageBlock;
    .locals 0

    .line 120
    new-instance p0, Lcom/reandroid/arsc/chunk/PackageBlock;

    invoke-direct {p0}, Lcom/reandroid/arsc/chunk/PackageBlock;-><init>()V

    return-object p0
.end method

.method public onBlockLoaded(Lcom/reandroid/arsc/io/BlockReader;Lcom/reandroid/arsc/base/Block;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 133
    iget-object p1, p0, Lcom/reandroid/arsc/array/PackageArray;->mPackageCount:Lcom/reandroid/arsc/item/IntegerItem;

    if-eq p2, p1, :cond_0

    return-void

    .line 136
    :cond_0
    invoke-virtual {p1}, Lcom/reandroid/arsc/item/IntegerItem;->get()I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/array/PackageArray;->setSize(I)V

    return-void
.end method

.method protected onRefreshed()V
    .locals 0

    .line 125
    invoke-direct {p0}, Lcom/reandroid/arsc/array/PackageArray;->refreshPackageCount()V

    return-void
.end method

.method public pickOne()Lcom/reandroid/arsc/chunk/PackageBlock;
    .locals 2

    .line 50
    invoke-virtual {p0}, Lcom/reandroid/arsc/array/PackageArray;->getChildes()Ljava/util/List;

    move-result-object v0

    const/4 v1, 0x0

    invoke-direct {p0, v0, v1}, Lcom/reandroid/arsc/array/PackageArray;->pickOne(Ljava/util/List;I)Lcom/reandroid/arsc/chunk/PackageBlock;

    move-result-object p0

    return-object p0
.end method

.method public pickOne(I)Lcom/reandroid/arsc/chunk/PackageBlock;
    .locals 1

    .line 53
    invoke-virtual {p0}, Lcom/reandroid/arsc/array/PackageArray;->getChildes()Ljava/util/List;

    move-result-object v0

    invoke-direct {p0, v0, p1}, Lcom/reandroid/arsc/array/PackageArray;->pickOne(Ljava/util/List;I)Lcom/reandroid/arsc/chunk/PackageBlock;

    move-result-object p0

    return-object p0
.end method

.method public sort()V
    .locals 2

    .line 80
    invoke-virtual {p0}, Lcom/reandroid/arsc/array/PackageArray;->listItems()Ljava/lang/Iterable;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/reandroid/arsc/chunk/PackageBlock;

    .line 81
    invoke-virtual {v1}, Lcom/reandroid/arsc/chunk/PackageBlock;->sortTypes()V

    goto :goto_0

    .line 83
    :cond_0
    invoke-virtual {p0, p0}, Lcom/reandroid/arsc/array/PackageArray;->sort(Ljava/util/Comparator;)Z

    return-void
.end method

.method public toJson()Lcom/reandroid/json/JSONArray;
    .locals 3

    .line 140
    new-instance v0, Lcom/reandroid/json/JSONArray;

    invoke-direct {v0}, Lcom/reandroid/json/JSONArray;-><init>()V

    .line 142
    invoke-virtual {p0}, Lcom/reandroid/arsc/array/PackageArray;->listItems()Ljava/lang/Iterable;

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

    check-cast v2, Lcom/reandroid/arsc/chunk/PackageBlock;

    .line 143
    invoke-virtual {v2}, Lcom/reandroid/arsc/chunk/PackageBlock;->toJson()Lcom/reandroid/json/JSONObject;

    move-result-object v2

    if-eqz v2, :cond_0

    .line 147
    invoke-virtual {v0, v1, v2}, Lcom/reandroid/json/JSONArray;->put(ILjava/lang/Object;)Lcom/reandroid/json/JSONArray;

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return-object v0
.end method

.method public bridge synthetic toJson()Lcom/reandroid/json/JSONItem;
    .locals 0

    .line 34
    invoke-virtual {p0}, Lcom/reandroid/arsc/array/PackageArray;->toJson()Lcom/reandroid/json/JSONArray;

    move-result-object p0

    return-object p0
.end method
