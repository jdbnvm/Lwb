.class public Lcom/reandroid/dex/reference/DataItemUle128Reference;
.super Lcom/reandroid/dex/base/Ule128Item;
.source "DataItemUle128Reference.java"

# interfaces
.implements Lcom/reandroid/dex/reference/DataReference;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Lcom/reandroid/dex/data/DataItem;",
        ">",
        "Lcom/reandroid/dex/base/Ule128Item;",
        "Lcom/reandroid/dex/reference/DataReference<",
        "TT;>;"
    }
.end annotation


# instance fields
.field private item:Lcom/reandroid/dex/data/DataItem;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "TT;"
        }
    .end annotation
.end field

.field private final sectionType:Lcom/reandroid/dex/sections/SectionType;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/sections/SectionType<",
            "TT;>;"
        }
    .end annotation
.end field

.field private final usageType:I


# direct methods
.method public constructor <init>(Lcom/reandroid/dex/sections/SectionType;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/sections/SectionType<",
            "TT;>;I)V"
        }
    .end annotation

    .line 35
    invoke-direct {p0}, Lcom/reandroid/dex/base/Ule128Item;-><init>()V

    .line 36
    iput-object p1, p0, Lcom/reandroid/dex/reference/DataItemUle128Reference;->sectionType:Lcom/reandroid/dex/sections/SectionType;

    .line 37
    iput p2, p0, Lcom/reandroid/dex/reference/DataItemUle128Reference;->usageType:I

    return-void
.end method

.method private copyToIfPresent(Lcom/reandroid/dex/data/DataItem;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)V"
        }
    .end annotation

    .line 160
    invoke-virtual {p0}, Lcom/reandroid/dex/reference/DataItemUle128Reference;->getItem()Lcom/reandroid/dex/data/DataItem;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 162
    invoke-virtual {p1, p0}, Lcom/reandroid/dex/data/DataItem;->copyFrom(Lcom/reandroid/dex/data/DataItem;)V

    :cond_0
    return-void
.end method

.method private createNewCopy()Lcom/reandroid/dex/data/DataItem;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TT;"
        }
    .end annotation

    .line 154
    invoke-virtual {p0}, Lcom/reandroid/dex/reference/DataItemUle128Reference;->getSectionType()Lcom/reandroid/dex/sections/SectionType;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/reference/DataItemUle128Reference;->createSectionItem(Lcom/reandroid/dex/sections/SectionType;)Lcom/reandroid/dex/common/SectionItem;

    move-result-object v0

    check-cast v0, Lcom/reandroid/dex/data/DataItem;

    .line 155
    invoke-direct {p0, v0}, Lcom/reandroid/dex/reference/DataItemUle128Reference;->copyToIfPresent(Lcom/reandroid/dex/data/DataItem;)V

    .line 156
    invoke-virtual {p0, v0}, Lcom/reandroid/dex/reference/DataItemUle128Reference;->setItem(Lcom/reandroid/dex/data/DataItem;)V

    return-object v0
.end method

.method private updateItemUsage()V
    .locals 2

    .line 117
    iget v0, p0, Lcom/reandroid/dex/reference/DataItemUle128Reference;->usageType:I

    .line 118
    sget v1, Lcom/reandroid/dex/base/UsageMarker;->USAGE_NONE:I

    if-eq v0, v1, :cond_0

    .line 121
    iget-object p0, p0, Lcom/reandroid/dex/reference/DataItemUle128Reference;->item:Lcom/reandroid/dex/data/DataItem;

    if-eqz p0, :cond_0

    .line 123
    invoke-virtual {p0, v0}, Lcom/reandroid/dex/data/DataItem;->addUsageType(I)V

    :cond_0
    return-void
.end method


# virtual methods
.method public addUniqueUser(Lcom/reandroid/arsc/base/Block;)V
    .locals 0

    .line 148
    invoke-virtual {p0}, Lcom/reandroid/dex/reference/DataItemUle128Reference;->getItem()Lcom/reandroid/dex/data/DataItem;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 150
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/data/DataItem;->addUniqueUser(Lcom/reandroid/arsc/base/Block;)V

    :cond_0
    return-void
.end method

.method public editInternal(Lcom/reandroid/arsc/base/Block;)V
    .locals 0

    .line 106
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/reference/DataItemUle128Reference;->getUniqueItem(Lcom/reandroid/arsc/base/Block;)Lcom/reandroid/dex/data/DataItem;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 108
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/data/DataItem;->editInternal(Lcom/reandroid/arsc/base/Block;)V

    :cond_0
    return-void
.end method

.method public bridge synthetic getItem()Lcom/reandroid/dex/common/SectionItem;
    .locals 0

    .line 28
    invoke-virtual {p0}, Lcom/reandroid/dex/reference/DataItemUle128Reference;->getItem()Lcom/reandroid/dex/data/DataItem;

    move-result-object p0

    return-object p0
.end method

.method public getItem()Lcom/reandroid/dex/data/DataItem;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TT;"
        }
    .end annotation

    .line 42
    iget-object p0, p0, Lcom/reandroid/dex/reference/DataItemUle128Reference;->item:Lcom/reandroid/dex/data/DataItem;

    return-object p0
.end method

.method public getKey()Lcom/reandroid/dex/key/Key;
    .locals 0

    .line 70
    invoke-virtual {p0}, Lcom/reandroid/dex/reference/DataItemUle128Reference;->getItem()Lcom/reandroid/dex/data/DataItem;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 72
    invoke-virtual {p0}, Lcom/reandroid/dex/data/DataItem;->getKey()Lcom/reandroid/dex/key/Key;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public getOrCreate()Lcom/reandroid/dex/data/DataItem;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TT;"
        }
    .end annotation

    .line 46
    invoke-virtual {p0}, Lcom/reandroid/dex/reference/DataItemUle128Reference;->getItem()Lcom/reandroid/dex/data/DataItem;

    move-result-object v0

    if-eqz v0, :cond_0

    return-object v0

    .line 50
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/dex/reference/DataItemUle128Reference;->getSectionType()Lcom/reandroid/dex/sections/SectionType;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/reference/DataItemUle128Reference;->createSectionItem(Lcom/reandroid/dex/sections/SectionType;)Lcom/reandroid/dex/common/SectionItem;

    move-result-object v0

    check-cast v0, Lcom/reandroid/dex/data/DataItem;

    .line 51
    invoke-virtual {p0, v0}, Lcom/reandroid/dex/reference/DataItemUle128Reference;->setItem(Lcom/reandroid/dex/data/DataItem;)V

    return-object v0
.end method

.method public getOrCreateUniqueItem(Lcom/reandroid/arsc/base/Block;)Lcom/reandroid/dex/data/DataItem;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/arsc/base/Block;",
            ")TT;"
        }
    .end annotation

    .line 138
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/reference/DataItemUle128Reference;->getUniqueItem(Lcom/reandroid/arsc/base/Block;)Lcom/reandroid/dex/data/DataItem;

    move-result-object v0

    if-eqz v0, :cond_0

    return-object v0

    .line 142
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/dex/reference/DataItemUle128Reference;->getSectionType()Lcom/reandroid/dex/sections/SectionType;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/reference/DataItemUle128Reference;->createSectionItem(Lcom/reandroid/dex/sections/SectionType;)Lcom/reandroid/dex/common/SectionItem;

    move-result-object v0

    check-cast v0, Lcom/reandroid/dex/data/DataItem;

    .line 143
    invoke-virtual {p0, v0}, Lcom/reandroid/dex/reference/DataItemUle128Reference;->setItem(Lcom/reandroid/dex/data/DataItem;)V

    .line 144
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/reference/DataItemUle128Reference;->addUniqueUser(Lcom/reandroid/arsc/base/Block;)V

    return-object v0
.end method

.method public getSectionType()Lcom/reandroid/dex/sections/SectionType;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/reandroid/dex/sections/SectionType<",
            "TT;>;"
        }
    .end annotation

    .line 83
    iget-object p0, p0, Lcom/reandroid/dex/reference/DataItemUle128Reference;->sectionType:Lcom/reandroid/dex/sections/SectionType;

    return-object p0
.end method

.method public getUniqueItem(Lcom/reandroid/arsc/base/Block;)Lcom/reandroid/dex/data/DataItem;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/arsc/base/Block;",
            ")TT;"
        }
    .end annotation

    .line 127
    invoke-virtual {p0}, Lcom/reandroid/dex/reference/DataItemUle128Reference;->getItem()Lcom/reandroid/dex/data/DataItem;

    move-result-object v0

    if-nez v0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 131
    :cond_0
    invoke-virtual {v0, p1}, Lcom/reandroid/dex/data/DataItem;->isSharedItem(Lcom/reandroid/arsc/base/Block;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 132
    invoke-direct {p0}, Lcom/reandroid/dex/reference/DataItemUle128Reference;->createNewCopy()Lcom/reandroid/dex/data/DataItem;

    move-result-object v0

    .line 134
    :cond_1
    invoke-virtual {v0, p1}, Lcom/reandroid/dex/data/DataItem;->addUniqueUser(Lcom/reandroid/arsc/base/Block;)V

    return-object v0
.end method

.method public onReadBytes(Lcom/reandroid/arsc/io/BlockReader;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 113
    invoke-super {p0, p1}, Lcom/reandroid/dex/base/Ule128Item;->onReadBytes(Lcom/reandroid/arsc/io/BlockReader;)V

    .line 114
    invoke-virtual {p0}, Lcom/reandroid/dex/reference/DataItemUle128Reference;->pullItem()V

    return-void
.end method

.method public pullItem()V
    .locals 2

    .line 78
    invoke-virtual {p0}, Lcom/reandroid/dex/reference/DataItemUle128Reference;->getSectionType()Lcom/reandroid/dex/sections/SectionType;

    move-result-object v0

    invoke-virtual {p0}, Lcom/reandroid/dex/reference/DataItemUle128Reference;->get()I

    move-result v1

    invoke-virtual {p0, v0, v1}, Lcom/reandroid/dex/reference/DataItemUle128Reference;->getSectionItem(Lcom/reandroid/dex/sections/SectionType;I)Lcom/reandroid/dex/common/SectionItem;

    move-result-object v0

    check-cast v0, Lcom/reandroid/dex/data/DataItem;

    iput-object v0, p0, Lcom/reandroid/dex/reference/DataItemUle128Reference;->item:Lcom/reandroid/dex/data/DataItem;

    .line 79
    invoke-direct {p0}, Lcom/reandroid/dex/reference/DataItemUle128Reference;->updateItemUsage()V

    return-void
.end method

.method public refresh()V
    .locals 2

    .line 87
    invoke-virtual {p0}, Lcom/reandroid/dex/reference/DataItemUle128Reference;->getItem()Lcom/reandroid/dex/data/DataItem;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 90
    invoke-virtual {v0}, Lcom/reandroid/dex/data/DataItem;->getReplace()Lcom/reandroid/dex/common/SectionItem;

    move-result-object v0

    check-cast v0, Lcom/reandroid/dex/data/DataItem;

    :cond_0
    if-eqz v0, :cond_1

    .line 93
    invoke-virtual {v0}, Lcom/reandroid/dex/data/DataItem;->getIdx()I

    move-result v1

    goto :goto_0

    :cond_1
    const/4 v1, 0x0

    .line 95
    :goto_0
    iput-object v0, p0, Lcom/reandroid/dex/reference/DataItemUle128Reference;->item:Lcom/reandroid/dex/data/DataItem;

    .line 96
    invoke-virtual {p0, v1}, Lcom/reandroid/dex/reference/DataItemUle128Reference;->set(I)V

    .line 97
    invoke-direct {p0}, Lcom/reandroid/dex/reference/DataItemUle128Reference;->updateItemUsage()V

    return-void
.end method

.method public bridge synthetic setItem(Lcom/reandroid/dex/common/SectionItem;)V
    .locals 0

    .line 28
    check-cast p1, Lcom/reandroid/dex/data/DataItem;

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/reference/DataItemUle128Reference;->setItem(Lcom/reandroid/dex/data/DataItem;)V

    return-void
.end method

.method public setItem(Lcom/reandroid/dex/data/DataItem;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)V"
        }
    .end annotation

    if-eqz p1, :cond_0

    .line 58
    invoke-virtual {p1}, Lcom/reandroid/dex/data/DataItem;->getOffset()I

    move-result v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 60
    :goto_0
    iput-object p1, p0, Lcom/reandroid/dex/reference/DataItemUle128Reference;->item:Lcom/reandroid/dex/data/DataItem;

    .line 61
    invoke-virtual {p0, v0}, Lcom/reandroid/dex/reference/DataItemUle128Reference;->set(I)V

    .line 62
    invoke-direct {p0}, Lcom/reandroid/dex/reference/DataItemUle128Reference;->updateItemUsage()V

    return-void
.end method

.method public setKey(Lcom/reandroid/dex/key/Key;)V
    .locals 1

    .line 66
    invoke-virtual {p0}, Lcom/reandroid/dex/reference/DataItemUle128Reference;->getSectionType()Lcom/reandroid/dex/sections/SectionType;

    move-result-object v0

    invoke-virtual {p0, v0, p1}, Lcom/reandroid/dex/reference/DataItemUle128Reference;->getOrCreateSectionItem(Lcom/reandroid/dex/sections/SectionType;Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/common/SectionItem;

    move-result-object p1

    check-cast p1, Lcom/reandroid/dex/data/DataItem;

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/reference/DataItemUle128Reference;->setItem(Lcom/reandroid/dex/data/DataItem;)V

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 167
    iget-object v0, p0, Lcom/reandroid/dex/reference/DataItemUle128Reference;->item:Lcom/reandroid/dex/data/DataItem;

    if-eqz v0, :cond_0

    .line 169
    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 171
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/reandroid/dex/reference/DataItemUle128Reference;->sectionType:Lcom/reandroid/dex/sections/SectionType;

    invoke-virtual {v1}, Lcom/reandroid/dex/sections/SectionType;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ": "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Lcom/reandroid/dex/reference/DataItemUle128Reference;->get()I

    move-result p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public unlink()V
    .locals 1

    const/4 v0, 0x0

    .line 101
    iput-object v0, p0, Lcom/reandroid/dex/reference/DataItemUle128Reference;->item:Lcom/reandroid/dex/data/DataItem;

    const/4 v0, 0x0

    .line 102
    invoke-virtual {p0, v0}, Lcom/reandroid/dex/reference/DataItemUle128Reference;->set(I)V

    return-void
.end method
