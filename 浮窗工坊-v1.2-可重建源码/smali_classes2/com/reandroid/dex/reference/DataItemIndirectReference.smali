.class public Lcom/reandroid/dex/reference/DataItemIndirectReference;
.super Lcom/reandroid/arsc/item/IndirectItem;
.source "DataItemIndirectReference.java"

# interfaces
.implements Lcom/reandroid/dex/reference/DataReference;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Lcom/reandroid/dex/data/DataItem;",
        ">",
        "Lcom/reandroid/arsc/item/IndirectItem<",
        "Lcom/reandroid/dex/common/SectionItem;",
        ">;",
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
.method public constructor <init>(Lcom/reandroid/dex/sections/SectionType;Lcom/reandroid/dex/common/SectionItem;II)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/sections/SectionType<",
            "TT;>;",
            "Lcom/reandroid/dex/common/SectionItem;",
            "II)V"
        }
    .end annotation

    .line 35
    invoke-direct {p0, p2, p3}, Lcom/reandroid/arsc/item/IndirectItem;-><init>(Lcom/reandroid/arsc/item/BlockItem;I)V

    .line 36
    iput-object p1, p0, Lcom/reandroid/dex/reference/DataItemIndirectReference;->sectionType:Lcom/reandroid/dex/sections/SectionType;

    .line 37
    iput p4, p0, Lcom/reandroid/dex/reference/DataItemIndirectReference;->usageType:I

    return-void
.end method

.method private copyToIfPresent(Lcom/reandroid/dex/data/DataItem;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)V"
        }
    .end annotation

    .line 167
    invoke-virtual {p0}, Lcom/reandroid/dex/reference/DataItemIndirectReference;->getItem()Lcom/reandroid/dex/data/DataItem;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 169
    invoke-virtual {p1, p0}, Lcom/reandroid/dex/data/DataItem;->copyFrom(Lcom/reandroid/dex/data/DataItem;)V

    :cond_0
    return-void
.end method

.method private createNewCopy()Lcom/reandroid/dex/data/DataItem;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TT;"
        }
    .end annotation

    .line 161
    invoke-virtual {p0}, Lcom/reandroid/dex/reference/DataItemIndirectReference;->getBlockItem()Lcom/reandroid/arsc/item/BlockItem;

    move-result-object v0

    check-cast v0, Lcom/reandroid/dex/common/SectionItem;

    invoke-virtual {p0}, Lcom/reandroid/dex/reference/DataItemIndirectReference;->getSectionType()Lcom/reandroid/dex/sections/SectionType;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/reandroid/dex/common/SectionItem;->createSectionItem(Lcom/reandroid/dex/sections/SectionType;)Lcom/reandroid/dex/common/SectionItem;

    move-result-object v0

    check-cast v0, Lcom/reandroid/dex/data/DataItem;

    .line 162
    invoke-direct {p0, v0}, Lcom/reandroid/dex/reference/DataItemIndirectReference;->copyToIfPresent(Lcom/reandroid/dex/data/DataItem;)V

    .line 163
    invoke-virtual {p0, v0}, Lcom/reandroid/dex/reference/DataItemIndirectReference;->setItem(Lcom/reandroid/dex/data/DataItem;)V

    return-object v0
.end method

.method private updateItemUsage()V
    .locals 2

    .line 124
    iget v0, p0, Lcom/reandroid/dex/reference/DataItemIndirectReference;->usageType:I

    .line 125
    sget v1, Lcom/reandroid/dex/base/UsageMarker;->USAGE_NONE:I

    if-eq v0, v1, :cond_0

    .line 128
    iget-object p0, p0, Lcom/reandroid/dex/reference/DataItemIndirectReference;->item:Lcom/reandroid/dex/data/DataItem;

    if-eqz p0, :cond_0

    .line 130
    invoke-virtual {p0, v0}, Lcom/reandroid/dex/data/DataItem;->addUsageType(I)V

    :cond_0
    return-void
.end method


# virtual methods
.method public addUniqueUser(Lcom/reandroid/arsc/base/Block;)V
    .locals 0

    .line 155
    invoke-virtual {p0}, Lcom/reandroid/dex/reference/DataItemIndirectReference;->getItem()Lcom/reandroid/dex/data/DataItem;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 157
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/data/DataItem;->addUniqueUser(Lcom/reandroid/arsc/base/Block;)V

    :cond_0
    return-void
.end method

.method public editInternal(Lcom/reandroid/arsc/base/Block;)V
    .locals 0

    .line 197
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/reference/DataItemIndirectReference;->getUniqueItem(Lcom/reandroid/arsc/base/Block;)Lcom/reandroid/dex/data/DataItem;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 199
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/data/DataItem;->editInternal(Lcom/reandroid/arsc/base/Block;)V

    :cond_0
    return-void
.end method

.method public get()I
    .locals 1

    .line 180
    invoke-virtual {p0}, Lcom/reandroid/dex/reference/DataItemIndirectReference;->getBytesInternal()[B

    move-result-object v0

    invoke-virtual {p0}, Lcom/reandroid/dex/reference/DataItemIndirectReference;->getOffset()I

    move-result p0

    invoke-static {v0, p0}, Lcom/reandroid/arsc/base/Block;->getInteger([BI)I

    move-result p0

    return p0
.end method

.method public bridge synthetic getItem()Lcom/reandroid/dex/common/SectionItem;
    .locals 0

    .line 26
    invoke-virtual {p0}, Lcom/reandroid/dex/reference/DataItemIndirectReference;->getItem()Lcom/reandroid/dex/data/DataItem;

    move-result-object p0

    return-object p0
.end method

.method public getItem()Lcom/reandroid/dex/data/DataItem;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TT;"
        }
    .end annotation

    .line 42
    iget-object v0, p0, Lcom/reandroid/dex/reference/DataItemIndirectReference;->item:Lcom/reandroid/dex/data/DataItem;

    if-eqz v0, :cond_0

    .line 44
    invoke-virtual {v0}, Lcom/reandroid/dex/data/DataItem;->getReplace()Lcom/reandroid/dex/common/SectionItem;

    move-result-object v1

    check-cast v1, Lcom/reandroid/dex/data/DataItem;

    if-eq v1, v0, :cond_0

    .line 46
    invoke-virtual {p0, v1}, Lcom/reandroid/dex/reference/DataItemIndirectReference;->setItem(Lcom/reandroid/dex/data/DataItem;)V

    .line 47
    iget-object p0, p0, Lcom/reandroid/dex/reference/DataItemIndirectReference;->item:Lcom/reandroid/dex/data/DataItem;

    return-object p0

    :cond_0
    return-object v0
.end method

.method public getKey()Lcom/reandroid/dex/key/Key;
    .locals 0

    .line 81
    invoke-virtual {p0}, Lcom/reandroid/dex/reference/DataItemIndirectReference;->getItem()Lcom/reandroid/dex/data/DataItem;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 83
    invoke-virtual {p0}, Lcom/reandroid/dex/data/DataItem;->getKey()Lcom/reandroid/dex/key/Key;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public getOrCreate()Lcom/reandroid/dex/data/DataItem;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TT;"
        }
    .end annotation

    .line 54
    invoke-virtual {p0}, Lcom/reandroid/dex/reference/DataItemIndirectReference;->getItem()Lcom/reandroid/dex/data/DataItem;

    move-result-object v0

    if-eqz v0, :cond_0

    return-object v0

    .line 58
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/dex/reference/DataItemIndirectReference;->getBlockItem()Lcom/reandroid/arsc/item/BlockItem;

    move-result-object v0

    check-cast v0, Lcom/reandroid/dex/common/SectionItem;

    invoke-virtual {p0}, Lcom/reandroid/dex/reference/DataItemIndirectReference;->getSectionType()Lcom/reandroid/dex/sections/SectionType;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/reandroid/dex/common/SectionItem;->createSectionItem(Lcom/reandroid/dex/sections/SectionType;)Lcom/reandroid/dex/common/SectionItem;

    move-result-object v0

    check-cast v0, Lcom/reandroid/dex/data/DataItem;

    .line 59
    invoke-virtual {p0, v0}, Lcom/reandroid/dex/reference/DataItemIndirectReference;->setItem(Lcom/reandroid/dex/data/DataItem;)V

    return-object v0
.end method

.method public getOrCreateUniqueItem(Lcom/reandroid/arsc/base/Block;)Lcom/reandroid/dex/data/DataItem;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/arsc/base/Block;",
            ")TT;"
        }
    .end annotation

    .line 145
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/reference/DataItemIndirectReference;->getUniqueItem(Lcom/reandroid/arsc/base/Block;)Lcom/reandroid/dex/data/DataItem;

    move-result-object v0

    if-eqz v0, :cond_0

    return-object v0

    .line 149
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/dex/reference/DataItemIndirectReference;->getBlockItem()Lcom/reandroid/arsc/item/BlockItem;

    move-result-object v0

    check-cast v0, Lcom/reandroid/dex/common/SectionItem;

    invoke-virtual {p0}, Lcom/reandroid/dex/reference/DataItemIndirectReference;->getSectionType()Lcom/reandroid/dex/sections/SectionType;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/reandroid/dex/common/SectionItem;->createSectionItem(Lcom/reandroid/dex/sections/SectionType;)Lcom/reandroid/dex/common/SectionItem;

    move-result-object v0

    check-cast v0, Lcom/reandroid/dex/data/DataItem;

    .line 150
    invoke-virtual {p0, v0}, Lcom/reandroid/dex/reference/DataItemIndirectReference;->setItem(Lcom/reandroid/dex/data/DataItem;)V

    .line 151
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/reference/DataItemIndirectReference;->addUniqueUser(Lcom/reandroid/arsc/base/Block;)V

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

    .line 89
    iget-object p0, p0, Lcom/reandroid/dex/reference/DataItemIndirectReference;->sectionType:Lcom/reandroid/dex/sections/SectionType;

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

    .line 134
    invoke-virtual {p0}, Lcom/reandroid/dex/reference/DataItemIndirectReference;->getItem()Lcom/reandroid/dex/data/DataItem;

    move-result-object v0

    if-nez v0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 138
    :cond_0
    invoke-virtual {v0, p1}, Lcom/reandroid/dex/data/DataItem;->isSharedItem(Lcom/reandroid/arsc/base/Block;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 139
    invoke-direct {p0}, Lcom/reandroid/dex/reference/DataItemIndirectReference;->createNewCopy()Lcom/reandroid/dex/data/DataItem;

    move-result-object v0

    .line 141
    :cond_1
    invoke-virtual {v0, p1}, Lcom/reandroid/dex/data/DataItem;->addUniqueUser(Lcom/reandroid/arsc/base/Block;)V

    return-object v0
.end method

.method public pullItem()V
    .locals 3

    .line 93
    invoke-virtual {p0}, Lcom/reandroid/dex/reference/DataItemIndirectReference;->get()I

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x0

    goto :goto_0

    .line 98
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/dex/reference/DataItemIndirectReference;->getBlockItem()Lcom/reandroid/arsc/item/BlockItem;

    move-result-object v1

    check-cast v1, Lcom/reandroid/dex/common/SectionItem;

    invoke-virtual {p0}, Lcom/reandroid/dex/reference/DataItemIndirectReference;->getSectionType()Lcom/reandroid/dex/sections/SectionType;

    move-result-object v2

    invoke-virtual {v1, v2, v0}, Lcom/reandroid/dex/common/SectionItem;->getSectionItem(Lcom/reandroid/dex/sections/SectionType;I)Lcom/reandroid/dex/common/SectionItem;

    move-result-object v0

    check-cast v0, Lcom/reandroid/dex/data/DataItem;

    .line 100
    :goto_0
    iput-object v0, p0, Lcom/reandroid/dex/reference/DataItemIndirectReference;->item:Lcom/reandroid/dex/data/DataItem;

    .line 101
    invoke-direct {p0}, Lcom/reandroid/dex/reference/DataItemIndirectReference;->updateItemUsage()V

    return-void
.end method

.method public refresh()V
    .locals 2

    .line 106
    invoke-virtual {p0}, Lcom/reandroid/dex/reference/DataItemIndirectReference;->getItem()Lcom/reandroid/dex/data/DataItem;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 108
    invoke-virtual {v0}, Lcom/reandroid/dex/data/DataItem;->getIdx()I

    move-result v1

    if-nez v1, :cond_1

    .line 110
    new-instance p0, Ljava/lang/RuntimeException;

    const-string v0, "Invalid reference"

    invoke-direct {p0, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_0
    const/4 v1, 0x0

    .line 113
    :cond_1
    iput-object v0, p0, Lcom/reandroid/dex/reference/DataItemIndirectReference;->item:Lcom/reandroid/dex/data/DataItem;

    .line 114
    invoke-virtual {p0, v1}, Lcom/reandroid/dex/reference/DataItemIndirectReference;->set(I)V

    .line 115
    invoke-direct {p0}, Lcom/reandroid/dex/reference/DataItemIndirectReference;->updateItemUsage()V

    return-void
.end method

.method public replaceKeys(Lcom/reandroid/dex/key/Key;Lcom/reandroid/dex/key/Key;)V
    .locals 1

    .line 185
    invoke-virtual {p0}, Lcom/reandroid/dex/reference/DataItemIndirectReference;->getKey()Lcom/reandroid/dex/key/Key;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 189
    invoke-interface {v0, p1, p2}, Lcom/reandroid/dex/key/Key;->replaceKey(Lcom/reandroid/dex/key/Key;Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/Key;

    move-result-object p1

    if-eq v0, p1, :cond_0

    .line 191
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/reference/DataItemIndirectReference;->setKey(Lcom/reandroid/dex/key/Key;)V

    :cond_0
    return-void
.end method

.method public set(I)V
    .locals 1

    .line 176
    invoke-virtual {p0}, Lcom/reandroid/dex/reference/DataItemIndirectReference;->getBytesInternal()[B

    move-result-object v0

    invoke-virtual {p0}, Lcom/reandroid/dex/reference/DataItemIndirectReference;->getOffset()I

    move-result p0

    invoke-static {v0, p0, p1}, Lcom/reandroid/arsc/base/Block;->putInteger([BII)V

    return-void
.end method

.method public bridge synthetic setItem(Lcom/reandroid/dex/common/SectionItem;)V
    .locals 0

    .line 26
    check-cast p1, Lcom/reandroid/dex/data/DataItem;

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/reference/DataItemIndirectReference;->setItem(Lcom/reandroid/dex/data/DataItem;)V

    return-void
.end method

.method public setItem(Lcom/reandroid/dex/data/DataItem;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)V"
        }
    .end annotation

    .line 64
    iget-object v0, p0, Lcom/reandroid/dex/reference/DataItemIndirectReference;->item:Lcom/reandroid/dex/data/DataItem;

    if-ne p1, v0, :cond_0

    return-void

    :cond_0
    if-eqz p1, :cond_1

    .line 69
    invoke-virtual {p1}, Lcom/reandroid/dex/data/DataItem;->getIdx()I

    move-result v0

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    .line 71
    :goto_0
    invoke-virtual {p0, v0}, Lcom/reandroid/dex/reference/DataItemIndirectReference;->set(I)V

    .line 72
    iput-object p1, p0, Lcom/reandroid/dex/reference/DataItemIndirectReference;->item:Lcom/reandroid/dex/data/DataItem;

    .line 73
    invoke-direct {p0}, Lcom/reandroid/dex/reference/DataItemIndirectReference;->updateItemUsage()V

    return-void
.end method

.method public setKey(Lcom/reandroid/dex/key/Key;)V
    .locals 2

    .line 77
    invoke-virtual {p0}, Lcom/reandroid/dex/reference/DataItemIndirectReference;->getBlockItem()Lcom/reandroid/arsc/item/BlockItem;

    move-result-object v0

    check-cast v0, Lcom/reandroid/dex/common/SectionItem;

    invoke-virtual {p0}, Lcom/reandroid/dex/reference/DataItemIndirectReference;->getSectionType()Lcom/reandroid/dex/sections/SectionType;

    move-result-object v1

    invoke-virtual {v0, v1, p1}, Lcom/reandroid/dex/common/SectionItem;->getOrCreateSectionItem(Lcom/reandroid/dex/sections/SectionType;Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/common/SectionItem;

    move-result-object p1

    check-cast p1, Lcom/reandroid/dex/data/DataItem;

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/reference/DataItemIndirectReference;->setItem(Lcom/reandroid/dex/data/DataItem;)V

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 205
    iget-object v0, p0, Lcom/reandroid/dex/reference/DataItemIndirectReference;->item:Lcom/reandroid/dex/data/DataItem;

    if-eqz v0, :cond_0

    .line 206
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lcom/reandroid/dex/reference/DataItemIndirectReference;->get()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ":"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object p0, p0, Lcom/reandroid/dex/reference/DataItemIndirectReference;->item:Lcom/reandroid/dex/data/DataItem;

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 208
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lcom/reandroid/dex/reference/DataItemIndirectReference;->getSectionType()Lcom/reandroid/dex/sections/SectionType;

    move-result-object v1

    invoke-virtual {v1}, Lcom/reandroid/dex/sections/SectionType;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ": "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Lcom/reandroid/dex/reference/DataItemIndirectReference;->get()I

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

    .line 119
    iput-object v0, p0, Lcom/reandroid/dex/reference/DataItemIndirectReference;->item:Lcom/reandroid/dex/data/DataItem;

    const/4 v0, 0x0

    .line 120
    invoke-virtual {p0, v0}, Lcom/reandroid/dex/reference/DataItemIndirectReference;->set(I)V

    return-void
.end method
