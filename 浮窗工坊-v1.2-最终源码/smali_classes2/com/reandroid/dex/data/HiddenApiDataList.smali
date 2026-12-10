.class Lcom/reandroid/dex/data/HiddenApiDataList;
.super Lcom/reandroid/arsc/container/SingleBlockContainer;
.source "HiddenApiDataList.java"

# interfaces
.implements Ljava/lang/Iterable;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/reandroid/arsc/container/SingleBlockContainer<",
        "Lcom/reandroid/arsc/container/BlockList<",
        "Lcom/reandroid/dex/data/HiddenApiData;",
        ">;>;",
        "Ljava/lang/Iterable<",
        "Lcom/reandroid/dex/data/HiddenApiData;",
        ">;"
    }
.end annotation


# instance fields
.field private final dataList:Lcom/reandroid/arsc/container/BlockList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/arsc/container/BlockList<",
            "Lcom/reandroid/dex/data/HiddenApiData;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 33
    invoke-direct {p0}, Lcom/reandroid/arsc/container/SingleBlockContainer;-><init>()V

    .line 34
    new-instance v0, Lcom/reandroid/arsc/container/BlockList;

    invoke-direct {v0}, Lcom/reandroid/arsc/container/BlockList;-><init>()V

    iput-object v0, p0, Lcom/reandroid/dex/data/HiddenApiDataList;->dataList:Lcom/reandroid/arsc/container/BlockList;

    .line 35
    invoke-virtual {p0, v0}, Lcom/reandroid/dex/data/HiddenApiDataList;->setItem(Lcom/reandroid/arsc/base/Block;)V

    return-void
.end method

.method private add(Lcom/reandroid/dex/data/HiddenApiData;)V
    .locals 0

    .line 56
    iget-object p0, p0, Lcom/reandroid/dex/data/HiddenApiDataList;->dataList:Lcom/reandroid/arsc/container/BlockList;

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/container/BlockList;->add(Lcom/reandroid/arsc/base/Block;)Z

    return-void
.end method

.method private getHiddenApiList()Lcom/reandroid/dex/data/HiddenApiIndexList;
    .locals 1

    .line 96
    const-class v0, Lcom/reandroid/dex/data/HiddenApiRestrictions;

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/data/HiddenApiDataList;->getParentInstance(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/data/HiddenApiRestrictions;

    .line 97
    invoke-virtual {p0}, Lcom/reandroid/dex/data/HiddenApiRestrictions;->getHiddenApiIndexList()Lcom/reandroid/dex/data/HiddenApiIndexList;

    move-result-object p0

    return-object p0
.end method

.method private getOffsetStart()I
    .locals 1

    .line 92
    const-class v0, Lcom/reandroid/dex/data/HiddenApiRestrictions;

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/data/HiddenApiDataList;->getParentInstance(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/data/HiddenApiRestrictions;

    .line 93
    invoke-virtual {p0}, Lcom/reandroid/dex/data/HiddenApiRestrictions;->getHiddenApiDataListOffset()I

    move-result p0

    return p0
.end method

.method static synthetic lambda$onReadBytes$0(Lcom/reandroid/dex/data/HiddenApiData;Lcom/reandroid/dex/data/HiddenApiData;)I
    .locals 0

    .line 88
    invoke-virtual {p0}, Lcom/reandroid/dex/data/HiddenApiData;->getOffset()I

    move-result p0

    invoke-virtual {p1}, Lcom/reandroid/dex/data/HiddenApiData;->getOffset()I

    move-result p1

    invoke-static {p0, p1}, Lcom/reandroid/utils/CompareUtil;->compare(II)I

    move-result p0

    return p0
.end method

.method private updateOffsets()V
    .locals 2

    .line 69
    invoke-direct {p0}, Lcom/reandroid/dex/data/HiddenApiDataList;->getOffsetStart()I

    move-result v0

    .line 70
    invoke-virtual {p0}, Lcom/reandroid/dex/data/HiddenApiDataList;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/reandroid/dex/data/HiddenApiData;

    .line 71
    invoke-virtual {v1, v0}, Lcom/reandroid/dex/data/HiddenApiData;->setOffset(I)V

    .line 72
    invoke-virtual {v1}, Lcom/reandroid/dex/data/HiddenApiData;->countBytes()I

    move-result v1

    add-int/2addr v0, v1

    goto :goto_0

    :cond_0
    return-void
.end method


# virtual methods
.method createNext()Lcom/reandroid/dex/data/HiddenApiData;
    .locals 1

    .line 59
    new-instance v0, Lcom/reandroid/dex/data/HiddenApiData;

    invoke-direct {v0}, Lcom/reandroid/dex/data/HiddenApiData;-><init>()V

    .line 60
    invoke-direct {p0, v0}, Lcom/reandroid/dex/data/HiddenApiDataList;->add(Lcom/reandroid/dex/data/HiddenApiData;)V

    return-object v0
.end method

.method public getAtOffset(I)Lcom/reandroid/dex/data/HiddenApiData;
    .locals 4

    .line 38
    iget-object p0, p0, Lcom/reandroid/dex/data/HiddenApiDataList;->dataList:Lcom/reandroid/arsc/container/BlockList;

    .line 39
    invoke-virtual {p0}, Lcom/reandroid/arsc/container/BlockList;->size()I

    move-result v0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_1

    .line 41
    invoke-virtual {p0, v1}, Lcom/reandroid/arsc/container/BlockList;->get(I)Lcom/reandroid/arsc/base/Block;

    move-result-object v2

    check-cast v2, Lcom/reandroid/dex/data/HiddenApiData;

    .line 42
    invoke-virtual {v2}, Lcom/reandroid/dex/data/HiddenApiData;->getOffset()I

    move-result v3

    if-ne p1, v3, :cond_0

    return-object v2

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method getLast()Lcom/reandroid/dex/data/HiddenApiData;
    .locals 0

    .line 53
    iget-object p0, p0, Lcom/reandroid/dex/data/HiddenApiDataList;->dataList:Lcom/reandroid/arsc/container/BlockList;

    invoke-virtual {p0}, Lcom/reandroid/arsc/container/BlockList;->getLast()Lcom/reandroid/arsc/base/Block;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/data/HiddenApiData;

    return-object p0
.end method

.method public iterator()Ljava/util/Iterator;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/data/HiddenApiData;",
            ">;"
        }
    .end annotation

    .line 50
    iget-object p0, p0, Lcom/reandroid/dex/data/HiddenApiDataList;->dataList:Lcom/reandroid/arsc/container/BlockList;

    invoke-virtual {p0}, Lcom/reandroid/arsc/container/BlockList;->iterator()Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public onReadBytes(Lcom/reandroid/arsc/io/BlockReader;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 78
    invoke-direct {p0}, Lcom/reandroid/dex/data/HiddenApiDataList;->getHiddenApiList()Lcom/reandroid/dex/data/HiddenApiIndexList;

    move-result-object v0

    .line 79
    invoke-virtual {v0}, Lcom/reandroid/dex/data/HiddenApiIndexList;->getHiddenApis()Ljava/util/Iterator;

    move-result-object v0

    .line 80
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 81
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/reandroid/dex/data/HiddenApiIndex;

    .line 82
    new-instance v2, Lcom/reandroid/dex/data/HiddenApiData;

    invoke-direct {v2}, Lcom/reandroid/dex/data/HiddenApiData;-><init>()V

    .line 83
    invoke-direct {p0, v2}, Lcom/reandroid/dex/data/HiddenApiDataList;->add(Lcom/reandroid/dex/data/HiddenApiData;)V

    .line 84
    invoke-virtual {v1, v2}, Lcom/reandroid/dex/data/HiddenApiIndex;->linkData(Lcom/reandroid/dex/data/HiddenApiData;)V

    .line 85
    invoke-virtual {v2, p1}, Lcom/reandroid/dex/data/HiddenApiData;->onReadBytes(Lcom/reandroid/arsc/io/BlockReader;)V

    goto :goto_0

    .line 87
    :cond_0
    new-instance p1, Lcom/reandroid/dex/data/HiddenApiDataList$$ExternalSyntheticLambda0;

    invoke-direct {p1}, Lcom/reandroid/dex/data/HiddenApiDataList$$ExternalSyntheticLambda0;-><init>()V

    .line 89
    iget-object p0, p0, Lcom/reandroid/dex/data/HiddenApiDataList;->dataList:Lcom/reandroid/arsc/container/BlockList;

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/container/BlockList;->sort(Ljava/util/Comparator;)Z

    return-void
.end method

.method protected onRefreshed()V
    .locals 0

    .line 65
    invoke-super {p0}, Lcom/reandroid/arsc/container/SingleBlockContainer;->onRefreshed()V

    .line 66
    invoke-direct {p0}, Lcom/reandroid/dex/data/HiddenApiDataList;->updateOffsets()V

    return-void
.end method
