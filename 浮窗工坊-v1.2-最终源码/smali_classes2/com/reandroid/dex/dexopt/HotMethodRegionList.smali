.class public Lcom/reandroid/dex/dexopt/HotMethodRegionList;
.super Lcom/reandroid/dex/dexopt/SizedBlockList;
.source "HotMethodRegionList.java"

# interfaces
.implements Lcom/reandroid/dex/dexopt/LinkableProfileItem;
.implements Lcom/reandroid/json/JSONConvert;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/reandroid/dex/dexopt/SizedBlockList<",
        "Lcom/reandroid/dex/dexopt/HotMethodRegion;",
        ">;",
        "Lcom/reandroid/dex/dexopt/LinkableProfileItem;",
        "Lcom/reandroid/json/JSONConvert<",
        "Lcom/reandroid/json/JSONArray;",
        ">;"
    }
.end annotation


# direct methods
.method public constructor <init>(Lcom/reandroid/arsc/item/IntegerReference;)V
    .locals 1

    .line 32
    sget-object v0, Lcom/reandroid/dex/dexopt/HotMethodRegion;->CREATOR:Lcom/reandroid/arsc/base/Creator;

    invoke-direct {p0, p1, v0}, Lcom/reandroid/dex/dexopt/SizedBlockList;-><init>(Lcom/reandroid/arsc/item/IntegerReference;Lcom/reandroid/arsc/base/Creator;)V

    return-void
.end method

.method private initIdx()V
    .locals 5

    .line 67
    invoke-virtual {p0}, Lcom/reandroid/dex/dexopt/HotMethodRegionList;->size()I

    move-result v0

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    if-ge v1, v0, :cond_0

    .line 69
    invoke-virtual {p0, v1}, Lcom/reandroid/dex/dexopt/HotMethodRegionList;->get(I)Lcom/reandroid/arsc/base/Block;

    move-result-object v3

    check-cast v3, Lcom/reandroid/dex/dexopt/HotMethodRegion;

    .line 70
    invoke-virtual {v3}, Lcom/reandroid/dex/dexopt/HotMethodRegion;->diffWithLastMethodDexIndex()Lcom/reandroid/arsc/item/IntegerReference;

    move-result-object v4

    invoke-interface {v4}, Lcom/reandroid/arsc/item/IntegerReference;->get()I

    move-result v4

    add-int/2addr v2, v4

    .line 71
    invoke-virtual {v3, v2}, Lcom/reandroid/dex/dexopt/HotMethodRegion;->setIdx(I)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method private updateIdx()V
    .locals 5

    .line 77
    invoke-virtual {p0}, Lcom/reandroid/dex/dexopt/HotMethodRegionList;->size()I

    move-result v0

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    if-ge v1, v0, :cond_0

    .line 79
    invoke-virtual {p0, v1}, Lcom/reandroid/dex/dexopt/HotMethodRegionList;->get(I)Lcom/reandroid/arsc/base/Block;

    move-result-object v3

    check-cast v3, Lcom/reandroid/dex/dexopt/HotMethodRegion;

    .line 80
    invoke-virtual {v3}, Lcom/reandroid/dex/dexopt/HotMethodRegion;->getIdx()I

    move-result v4

    .line 81
    invoke-virtual {v3}, Lcom/reandroid/dex/dexopt/HotMethodRegion;->diffWithLastMethodDexIndex()Lcom/reandroid/arsc/item/IntegerReference;

    move-result-object v3

    sub-int v2, v4, v2

    invoke-interface {v3, v2}, Lcom/reandroid/arsc/item/IntegerReference;->set(I)V

    add-int/lit8 v1, v1, 0x1

    move v2, v4

    goto :goto_0

    :cond_0
    return-void
.end method


# virtual methods
.method public fromJson(Lcom/reandroid/json/JSONArray;)V
    .locals 0

    .line 93
    invoke-static {p0, p1}, Lcom/reandroid/arsc/container/BlockList;->fromJsonArray(Lcom/reandroid/arsc/container/BlockList;Lcom/reandroid/json/JSONArray;)V

    .line 94
    invoke-virtual {p0}, Lcom/reandroid/dex/dexopt/HotMethodRegionList;->sort()Z

    return-void
.end method

.method public bridge synthetic fromJson(Lcom/reandroid/json/JSONItem;)V
    .locals 0

    .line 28
    check-cast p1, Lcom/reandroid/json/JSONArray;

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/dexopt/HotMethodRegionList;->fromJson(Lcom/reandroid/json/JSONArray;)V

    return-void
.end method

.method public link(Lcom/reandroid/dex/model/DexFile;)V
    .locals 0

    .line 45
    invoke-virtual {p0}, Lcom/reandroid/dex/dexopt/HotMethodRegionList;->iterator()Ljava/util/Iterator;

    move-result-object p0

    invoke-static {p1, p0}, Lcom/reandroid/dex/dexopt/LinkableProfileItem;->linkAll(Lcom/reandroid/dex/model/DexFile;Ljava/util/Iterator;)V

    return-void
.end method

.method protected onReadBytes(Lcom/reandroid/arsc/io/BlockReader;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 55
    invoke-super {p0, p1}, Lcom/reandroid/dex/dexopt/SizedBlockList;->onReadBytes(Lcom/reandroid/arsc/io/BlockReader;)V

    .line 56
    invoke-direct {p0}, Lcom/reandroid/dex/dexopt/HotMethodRegionList;->initIdx()V

    return-void
.end method

.method protected onRefreshed()V
    .locals 0

    .line 61
    invoke-super {p0}, Lcom/reandroid/dex/dexopt/SizedBlockList;->onRefreshed()V

    .line 62
    invoke-virtual {p0}, Lcom/reandroid/dex/dexopt/HotMethodRegionList;->sort()Z

    return-void
.end method

.method public removeInvalids()V
    .locals 1

    .line 41
    new-instance v0, Lcom/reandroid/dex/dexopt/HotMethodRegionList$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lcom/reandroid/dex/dexopt/HotMethodRegionList$$ExternalSyntheticLambda0;-><init>()V

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/dexopt/HotMethodRegionList;->removeIf(Ljava/util/function/Predicate;)Z

    return-void
.end method

.method public sort()Z
    .locals 1

    .line 36
    invoke-static {}, Lcom/reandroid/utils/CompareUtil;->getComparableComparator()Ljava/util/Comparator;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/dexopt/HotMethodRegionList;->sort(Ljava/util/Comparator;)Z

    move-result v0

    .line 37
    invoke-direct {p0}, Lcom/reandroid/dex/dexopt/HotMethodRegionList;->updateIdx()V

    return v0
.end method

.method public toJson()Lcom/reandroid/json/JSONArray;
    .locals 0

    .line 88
    invoke-static {p0}, Lcom/reandroid/arsc/container/BlockList;->toJsonArray(Lcom/reandroid/arsc/container/BlockList;)Lcom/reandroid/json/JSONArray;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic toJson()Lcom/reandroid/json/JSONItem;
    .locals 0

    .line 28
    invoke-virtual {p0}, Lcom/reandroid/dex/dexopt/HotMethodRegionList;->toJson()Lcom/reandroid/json/JSONArray;

    move-result-object p0

    return-object p0
.end method

.method public update(Lcom/reandroid/dex/model/DexFile;)V
    .locals 1

    .line 49
    invoke-virtual {p0}, Lcom/reandroid/dex/dexopt/HotMethodRegionList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/reandroid/dex/dexopt/LinkableProfileItem;->updateAll(Lcom/reandroid/dex/model/DexFile;Ljava/util/Iterator;)V

    .line 50
    invoke-virtual {p0}, Lcom/reandroid/dex/dexopt/HotMethodRegionList;->removeInvalids()V

    .line 51
    invoke-virtual {p0}, Lcom/reandroid/dex/dexopt/HotMethodRegionList;->sort()Z

    return-void
.end method
