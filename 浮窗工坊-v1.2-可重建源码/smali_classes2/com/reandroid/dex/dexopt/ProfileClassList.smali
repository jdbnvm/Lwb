.class public Lcom/reandroid/dex/dexopt/ProfileClassList;
.super Lcom/reandroid/arsc/container/CountedBlockList;
.source "ProfileClassList.java"

# interfaces
.implements Lcom/reandroid/dex/dexopt/LinkableProfileItem;
.implements Lcom/reandroid/json/JSONConvert;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/reandroid/arsc/container/CountedBlockList<",
        "Lcom/reandroid/dex/dexopt/ProfileClass;",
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

    .line 33
    sget-object v0, Lcom/reandroid/dex/dexopt/ProfileClass;->CREATOR:Lcom/reandroid/arsc/base/Creator;

    invoke-direct {p0, v0, p1}, Lcom/reandroid/arsc/container/CountedBlockList;-><init>(Lcom/reandroid/arsc/base/Creator;Lcom/reandroid/arsc/item/IntegerReference;)V

    return-void
.end method

.method private initIdx()V
    .locals 5

    .line 68
    invoke-virtual {p0}, Lcom/reandroid/dex/dexopt/ProfileClassList;->size()I

    move-result v0

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    if-ge v1, v0, :cond_0

    .line 70
    invoke-virtual {p0, v1}, Lcom/reandroid/dex/dexopt/ProfileClassList;->get(I)Lcom/reandroid/arsc/base/Block;

    move-result-object v3

    check-cast v3, Lcom/reandroid/dex/dexopt/ProfileClass;

    .line 71
    invoke-virtual {v3}, Lcom/reandroid/dex/dexopt/ProfileClass;->get()I

    move-result v4

    add-int/2addr v2, v4

    .line 72
    invoke-virtual {v3, v2}, Lcom/reandroid/dex/dexopt/ProfileClass;->setIdx(I)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method private updateIdx()V
    .locals 5

    .line 78
    invoke-virtual {p0}, Lcom/reandroid/dex/dexopt/ProfileClassList;->size()I

    move-result v0

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    if-ge v1, v0, :cond_0

    .line 80
    invoke-virtual {p0, v1}, Lcom/reandroid/dex/dexopt/ProfileClassList;->get(I)Lcom/reandroid/arsc/base/Block;

    move-result-object v3

    check-cast v3, Lcom/reandroid/dex/dexopt/ProfileClass;

    .line 81
    invoke-virtual {v3}, Lcom/reandroid/dex/dexopt/ProfileClass;->getIdx()I

    move-result v4

    sub-int v2, v4, v2

    .line 82
    invoke-virtual {v3, v2}, Lcom/reandroid/dex/dexopt/ProfileClass;->set(I)V

    add-int/lit8 v1, v1, 0x1

    move v2, v4

    goto :goto_0

    :cond_0
    return-void
.end method


# virtual methods
.method public fromJson(Lcom/reandroid/json/JSONArray;)V
    .locals 0

    .line 92
    invoke-static {p0, p1}, Lcom/reandroid/arsc/container/BlockList;->fromJsonArray(Lcom/reandroid/arsc/container/BlockList;Lcom/reandroid/json/JSONArray;)V

    .line 93
    invoke-virtual {p0}, Lcom/reandroid/dex/dexopt/ProfileClassList;->sort()Z

    return-void
.end method

.method public bridge synthetic fromJson(Lcom/reandroid/json/JSONItem;)V
    .locals 0

    .line 29
    check-cast p1, Lcom/reandroid/json/JSONArray;

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/dexopt/ProfileClassList;->fromJson(Lcom/reandroid/json/JSONArray;)V

    return-void
.end method

.method public link(Lcom/reandroid/dex/model/DexFile;)V
    .locals 0

    .line 42
    invoke-virtual {p0}, Lcom/reandroid/dex/dexopt/ProfileClassList;->iterator()Ljava/util/Iterator;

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

    .line 57
    invoke-super {p0, p1}, Lcom/reandroid/arsc/container/CountedBlockList;->onReadBytes(Lcom/reandroid/arsc/io/BlockReader;)V

    .line 58
    invoke-direct {p0}, Lcom/reandroid/dex/dexopt/ProfileClassList;->initIdx()V

    return-void
.end method

.method protected onRefreshed()V
    .locals 0

    .line 63
    invoke-super {p0}, Lcom/reandroid/arsc/container/CountedBlockList;->onRefreshed()V

    .line 64
    invoke-virtual {p0}, Lcom/reandroid/dex/dexopt/ProfileClassList;->sort()Z

    return-void
.end method

.method public removeInvalids()V
    .locals 1

    .line 37
    new-instance v0, Lcom/reandroid/dex/dexopt/ProfileClassList$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lcom/reandroid/dex/dexopt/ProfileClassList$$ExternalSyntheticLambda0;-><init>()V

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/dexopt/ProfileClassList;->removeIf(Ljava/util/function/Predicate;)Z

    return-void
.end method

.method public sort()Z
    .locals 1

    .line 51
    invoke-static {}, Lcom/reandroid/utils/CompareUtil;->getComparableComparator()Ljava/util/Comparator;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/dexopt/ProfileClassList;->sort(Ljava/util/Comparator;)Z

    move-result v0

    .line 52
    invoke-direct {p0}, Lcom/reandroid/dex/dexopt/ProfileClassList;->updateIdx()V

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

    .line 29
    invoke-virtual {p0}, Lcom/reandroid/dex/dexopt/ProfileClassList;->toJson()Lcom/reandroid/json/JSONArray;

    move-result-object p0

    return-object p0
.end method

.method public update(Lcom/reandroid/dex/model/DexFile;)V
    .locals 1

    .line 46
    invoke-virtual {p0}, Lcom/reandroid/dex/dexopt/ProfileClassList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/reandroid/dex/dexopt/LinkableProfileItem;->updateAll(Lcom/reandroid/dex/model/DexFile;Ljava/util/Iterator;)V

    .line 47
    invoke-virtual {p0}, Lcom/reandroid/dex/dexopt/ProfileClassList;->removeInvalids()V

    return-void
.end method
