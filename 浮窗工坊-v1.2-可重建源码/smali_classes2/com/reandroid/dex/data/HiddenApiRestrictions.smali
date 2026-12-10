.class public Lcom/reandroid/dex/data/HiddenApiRestrictions;
.super Lcom/reandroid/dex/data/DataItem;
.source "HiddenApiRestrictions.java"


# instance fields
.field private final hiddenApiDataList:Lcom/reandroid/dex/data/HiddenApiDataList;

.field private final hiddenApiIndexList:Lcom/reandroid/dex/data/HiddenApiIndexList;

.field private final sizeReference:Lcom/reandroid/arsc/item/IntegerItem;


# direct methods
.method public constructor <init>()V
    .locals 4

    const/4 v0, 0x3

    .line 35
    invoke-direct {p0, v0}, Lcom/reandroid/dex/data/DataItem;-><init>(I)V

    .line 36
    new-instance v0, Lcom/reandroid/arsc/item/IntegerItem;

    invoke-direct {v0}, Lcom/reandroid/arsc/item/IntegerItem;-><init>()V

    iput-object v0, p0, Lcom/reandroid/dex/data/HiddenApiRestrictions;->sizeReference:Lcom/reandroid/arsc/item/IntegerItem;

    .line 37
    new-instance v1, Lcom/reandroid/dex/data/HiddenApiIndexList;

    invoke-direct {v1}, Lcom/reandroid/dex/data/HiddenApiIndexList;-><init>()V

    iput-object v1, p0, Lcom/reandroid/dex/data/HiddenApiRestrictions;->hiddenApiIndexList:Lcom/reandroid/dex/data/HiddenApiIndexList;

    .line 38
    new-instance v2, Lcom/reandroid/dex/data/HiddenApiDataList;

    invoke-direct {v2}, Lcom/reandroid/dex/data/HiddenApiDataList;-><init>()V

    iput-object v2, p0, Lcom/reandroid/dex/data/HiddenApiRestrictions;->hiddenApiDataList:Lcom/reandroid/dex/data/HiddenApiDataList;

    const/4 v3, 0x0

    .line 39
    invoke-virtual {p0, v3, v0}, Lcom/reandroid/dex/data/HiddenApiRestrictions;->addChildBlock(ILcom/reandroid/arsc/base/Block;)V

    const/4 v0, 0x1

    .line 40
    invoke-virtual {p0, v0, v1}, Lcom/reandroid/dex/data/HiddenApiRestrictions;->addChildBlock(ILcom/reandroid/arsc/base/Block;)V

    const/4 v0, 0x2

    .line 41
    invoke-virtual {p0, v0, v2}, Lcom/reandroid/dex/data/HiddenApiRestrictions;->addChildBlock(ILcom/reandroid/arsc/base/Block;)V

    return-void
.end method

.method private updateSizeFast()V
    .locals 2

    .line 98
    iget-object v0, p0, Lcom/reandroid/dex/data/HiddenApiRestrictions;->hiddenApiDataList:Lcom/reandroid/dex/data/HiddenApiDataList;

    invoke-virtual {v0}, Lcom/reandroid/dex/data/HiddenApiDataList;->getLast()Lcom/reandroid/dex/data/HiddenApiData;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 100
    invoke-virtual {v0}, Lcom/reandroid/dex/data/HiddenApiData;->getOffset()I

    move-result v1

    if-eqz v1, :cond_1

    .line 102
    invoke-virtual {v0}, Lcom/reandroid/dex/data/HiddenApiData;->countBytes()I

    move-result v0

    add-int/2addr v1, v0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :cond_1
    :goto_0
    if-eqz v1, :cond_2

    .line 105
    iget-object v0, p0, Lcom/reandroid/dex/data/HiddenApiRestrictions;->sizeReference:Lcom/reandroid/arsc/item/IntegerItem;

    invoke-virtual {v0}, Lcom/reandroid/arsc/item/IntegerItem;->get()I

    move-result v0

    if-eq v1, v0, :cond_3

    .line 106
    :cond_2
    invoke-virtual {p0}, Lcom/reandroid/dex/data/HiddenApiRestrictions;->countBytes()I

    move-result v1

    .line 108
    :cond_3
    iget-object p0, p0, Lcom/reandroid/dex/data/HiddenApiRestrictions;->sizeReference:Lcom/reandroid/arsc/item/IntegerItem;

    invoke-virtual {p0, v1}, Lcom/reandroid/arsc/item/IntegerItem;->set(I)V

    return-void
.end method

.method private updateUsageType()V
    .locals 2

    .line 84
    invoke-virtual {p0}, Lcom/reandroid/dex/data/HiddenApiRestrictions;->getIndex()I

    move-result v0

    if-nez v0, :cond_0

    .line 87
    invoke-virtual {p0}, Lcom/reandroid/dex/data/HiddenApiRestrictions;->getUsageType()I

    move-result v0

    sget v1, Lcom/reandroid/dex/base/UsageMarker;->USAGE_NONE:I

    if-ne v0, v1, :cond_0

    .line 90
    sget-object v0, Lcom/reandroid/dex/sections/SectionType;->CLASS_ID:Lcom/reandroid/dex/sections/SectionType;

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/data/HiddenApiRestrictions;->getSection(Lcom/reandroid/dex/sections/SectionType;)Lcom/reandroid/dex/sections/Section;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 91
    invoke-virtual {v0}, Lcom/reandroid/dex/sections/Section;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    .line 92
    sget v0, Lcom/reandroid/dex/base/UsageMarker;->USAGE_DEFINITION:I

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/data/HiddenApiRestrictions;->addUsageType(I)V

    :cond_0
    return-void
.end method


# virtual methods
.method createNew(Lcom/reandroid/dex/id/ClassId;)Lcom/reandroid/dex/data/HiddenApiIndex;
    .locals 1

    .line 54
    invoke-virtual {p0}, Lcom/reandroid/dex/data/HiddenApiRestrictions;->getHiddenApiIndexList()Lcom/reandroid/dex/data/HiddenApiIndexList;

    move-result-object v0

    .line 55
    invoke-virtual {p0}, Lcom/reandroid/dex/data/HiddenApiRestrictions;->getHiddenApiDataList()Lcom/reandroid/dex/data/HiddenApiDataList;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/data/HiddenApiDataList;->createNext()Lcom/reandroid/dex/data/HiddenApiData;

    move-result-object p0

    .line 54
    invoke-virtual {v0, p1, p0}, Lcom/reandroid/dex/data/HiddenApiIndexList;->createNext(Lcom/reandroid/dex/id/ClassId;Lcom/reandroid/dex/data/HiddenApiData;)Lcom/reandroid/dex/data/HiddenApiIndex;

    move-result-object p0

    return-object p0
.end method

.method public getFlagValue(Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/data/HiddenApiFlagValue;
    .locals 0

    .line 45
    invoke-virtual {p0}, Lcom/reandroid/dex/data/HiddenApiRestrictions;->getHiddenApiIndexList()Lcom/reandroid/dex/data/HiddenApiIndexList;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/data/HiddenApiIndexList;->getFlagValue(Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/data/HiddenApiFlagValue;

    move-result-object p0

    return-object p0
.end method

.method public getHiddenApiDataList()Lcom/reandroid/dex/data/HiddenApiDataList;
    .locals 0

    .line 51
    iget-object p0, p0, Lcom/reandroid/dex/data/HiddenApiRestrictions;->hiddenApiDataList:Lcom/reandroid/dex/data/HiddenApiDataList;

    return-object p0
.end method

.method getHiddenApiDataListOffset()I
    .locals 1

    .line 111
    iget-object v0, p0, Lcom/reandroid/dex/data/HiddenApiRestrictions;->sizeReference:Lcom/reandroid/arsc/item/IntegerItem;

    invoke-virtual {v0}, Lcom/reandroid/arsc/item/IntegerItem;->countBytes()I

    move-result v0

    iget-object p0, p0, Lcom/reandroid/dex/data/HiddenApiRestrictions;->hiddenApiIndexList:Lcom/reandroid/dex/data/HiddenApiIndexList;

    invoke-virtual {p0}, Lcom/reandroid/dex/data/HiddenApiIndexList;->countBytes()I

    move-result p0

    add-int/2addr v0, p0

    return v0
.end method

.method public getHiddenApiIndexList()Lcom/reandroid/dex/data/HiddenApiIndexList;
    .locals 0

    .line 48
    iget-object p0, p0, Lcom/reandroid/dex/data/HiddenApiRestrictions;->hiddenApiIndexList:Lcom/reandroid/dex/data/HiddenApiIndexList;

    return-object p0
.end method

.method public getSectionType()Lcom/reandroid/dex/sections/SectionType;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/reandroid/dex/sections/SectionType<",
            "Lcom/reandroid/dex/data/HiddenApiRestrictions;",
            ">;"
        }
    .end annotation

    .line 128
    sget-object p0, Lcom/reandroid/dex/sections/SectionType;->HIDDEN_API:Lcom/reandroid/dex/sections/SectionType;

    return-object p0
.end method

.method public isAllNoRestrictions()Z
    .locals 0

    .line 58
    invoke-virtual {p0}, Lcom/reandroid/dex/data/HiddenApiRestrictions;->getHiddenApiIndexList()Lcom/reandroid/dex/data/HiddenApiIndexList;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/data/HiddenApiIndexList;->isAllNoRestrictions()Z

    move-result p0

    return p0
.end method

.method public onReadBytes(Lcom/reandroid/arsc/io/BlockReader;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 116
    iget-object v0, p0, Lcom/reandroid/dex/data/HiddenApiRestrictions;->sizeReference:Lcom/reandroid/arsc/item/IntegerItem;

    invoke-virtual {v0, p1}, Lcom/reandroid/arsc/item/IntegerItem;->readBytes(Lcom/reandroid/arsc/io/BlockReader;)V

    .line 117
    iget-object v0, p0, Lcom/reandroid/dex/data/HiddenApiRestrictions;->sizeReference:Lcom/reandroid/arsc/item/IntegerItem;

    invoke-virtual {v0}, Lcom/reandroid/arsc/item/IntegerItem;->countBytes()I

    move-result v0

    neg-int v0, v0

    invoke-virtual {p1, v0}, Lcom/reandroid/arsc/io/BlockReader;->offset(I)V

    .line 118
    iget-object v0, p0, Lcom/reandroid/dex/data/HiddenApiRestrictions;->sizeReference:Lcom/reandroid/arsc/item/IntegerItem;

    invoke-virtual {v0}, Lcom/reandroid/arsc/item/IntegerItem;->get()I

    move-result v0

    .line 119
    invoke-virtual {p1, v0}, Lcom/reandroid/arsc/io/BlockReader;->create(I)Lcom/reandroid/arsc/io/BlockReader;

    move-result-object v1

    .line 120
    iget-object v2, p0, Lcom/reandroid/dex/data/HiddenApiRestrictions;->sizeReference:Lcom/reandroid/arsc/item/IntegerItem;

    invoke-virtual {v2}, Lcom/reandroid/arsc/item/IntegerItem;->countBytes()I

    move-result v2

    invoke-virtual {v1, v2}, Lcom/reandroid/arsc/io/BlockReader;->offset(I)V

    .line 121
    iget-object v2, p0, Lcom/reandroid/dex/data/HiddenApiRestrictions;->hiddenApiIndexList:Lcom/reandroid/dex/data/HiddenApiIndexList;

    invoke-virtual {v2, v1}, Lcom/reandroid/dex/data/HiddenApiIndexList;->onReadBytes(Lcom/reandroid/arsc/io/BlockReader;)V

    .line 122
    iget-object p0, p0, Lcom/reandroid/dex/data/HiddenApiRestrictions;->hiddenApiDataList:Lcom/reandroid/dex/data/HiddenApiDataList;

    invoke-virtual {p0, v1}, Lcom/reandroid/dex/data/HiddenApiDataList;->onReadBytes(Lcom/reandroid/arsc/io/BlockReader;)V

    .line 123
    invoke-virtual {v1}, Lcom/reandroid/arsc/io/BlockReader;->close()V

    .line 124
    invoke-virtual {p1, v0}, Lcom/reandroid/arsc/io/BlockReader;->seek(I)V

    return-void
.end method

.method protected onRefreshed()V
    .locals 0

    .line 78
    invoke-super {p0}, Lcom/reandroid/dex/data/DataItem;->onRefreshed()V

    .line 79
    invoke-direct {p0}, Lcom/reandroid/dex/data/HiddenApiRestrictions;->updateSizeFast()V

    .line 80
    invoke-direct {p0}, Lcom/reandroid/dex/data/HiddenApiRestrictions;->updateUsageType()V

    return-void
.end method

.method public removeIfAllNoRestrictions()V
    .locals 3

    .line 61
    sget-object v0, Lcom/reandroid/dex/sections/SectionType;->HIDDEN_API:Lcom/reandroid/dex/sections/SectionType;

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/data/HiddenApiRestrictions;->getSection(Lcom/reandroid/dex/sections/SectionType;)Lcom/reandroid/dex/sections/Section;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 65
    invoke-virtual {p0}, Lcom/reandroid/dex/data/HiddenApiRestrictions;->isAllNoRestrictions()Z

    move-result v1

    if-nez v1, :cond_1

    :cond_0
    return-void

    .line 68
    :cond_1
    invoke-virtual {p0}, Lcom/reandroid/dex/data/HiddenApiRestrictions;->getHiddenApiIndexList()Lcom/reandroid/dex/data/HiddenApiIndexList;

    move-result-object v1

    invoke-virtual {v1}, Lcom/reandroid/dex/data/HiddenApiIndexList;->clearChildes()V

    .line 69
    invoke-virtual {p0}, Lcom/reandroid/dex/data/HiddenApiRestrictions;->getHiddenApiDataList()Lcom/reandroid/dex/data/HiddenApiDataList;

    move-result-object v1

    const/4 v2, 0x0

    .line 70
    invoke-virtual {v1, v2}, Lcom/reandroid/dex/data/HiddenApiDataList;->setItem(Lcom/reandroid/arsc/base/Block;)V

    .line 71
    invoke-virtual {v1, v2}, Lcom/reandroid/dex/data/HiddenApiDataList;->setParent(Lcom/reandroid/arsc/base/Block;)V

    .line 72
    invoke-virtual {p0}, Lcom/reandroid/dex/data/HiddenApiRestrictions;->removeSelf()V

    .line 73
    invoke-virtual {v0}, Lcom/reandroid/dex/sections/Section;->removeSelf()V

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 133
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "index = "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/reandroid/dex/data/HiddenApiRestrictions;->hiddenApiIndexList:Lcom/reandroid/dex/data/HiddenApiIndexList;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", data = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object p0, p0, Lcom/reandroid/dex/data/HiddenApiRestrictions;->hiddenApiDataList:Lcom/reandroid/dex/data/HiddenApiDataList;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
