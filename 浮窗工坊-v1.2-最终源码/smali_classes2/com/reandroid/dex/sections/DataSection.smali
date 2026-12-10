.class public Lcom/reandroid/dex/sections/DataSection;
.super Lcom/reandroid/dex/sections/Section;
.source "DataSection.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Lcom/reandroid/dex/data/DataItem;",
        ">",
        "Lcom/reandroid/dex/sections/Section<",
        "TT;>;"
    }
.end annotation


# direct methods
.method public constructor <init>(Lcom/reandroid/dex/base/IntegerPair;Lcom/reandroid/dex/sections/SectionType;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/base/IntegerPair;",
            "Lcom/reandroid/dex/sections/SectionType<",
            "TT;>;)V"
        }
    .end annotation

    .line 25
    new-instance v0, Lcom/reandroid/dex/sections/DataSectionArray;

    invoke-virtual {p2}, Lcom/reandroid/dex/sections/SectionType;->getCreator()Lcom/reandroid/arsc/base/Creator;

    move-result-object v1

    invoke-direct {v0, p1, v1}, Lcom/reandroid/dex/sections/DataSectionArray;-><init>(Lcom/reandroid/dex/base/IntegerPair;Lcom/reandroid/arsc/base/Creator;)V

    invoke-direct {p0, p2, v0}, Lcom/reandroid/dex/sections/Section;-><init>(Lcom/reandroid/dex/sections/SectionType;Lcom/reandroid/dex/sections/SectionArray;)V

    return-void
.end method

.method constructor <init>(Lcom/reandroid/dex/sections/SectionType;Lcom/reandroid/dex/sections/DataSectionArray;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/sections/SectionType<",
            "TT;>;",
            "Lcom/reandroid/dex/sections/DataSectionArray<",
            "TT;>;)V"
        }
    .end annotation

    .line 28
    invoke-direct {p0, p1, p2}, Lcom/reandroid/dex/sections/Section;-><init>(Lcom/reandroid/dex/sections/SectionType;Lcom/reandroid/dex/sections/SectionArray;)V

    return-void
.end method

.method private estimateLastOffset()I
    .locals 2

    .line 62
    invoke-virtual {p0}, Lcom/reandroid/dex/sections/DataSection;->getItemArray()Lcom/reandroid/dex/sections/DataSectionArray;

    move-result-object v0

    invoke-virtual {v0}, Lcom/reandroid/dex/sections/DataSectionArray;->getLast()Lcom/reandroid/arsc/base/Block;

    move-result-object v0

    check-cast v0, Lcom/reandroid/dex/data/DataItem;

    if-eqz v0, :cond_0

    .line 64
    invoke-virtual {v0}, Lcom/reandroid/dex/data/DataItem;->getOffset()I

    move-result p0

    invoke-virtual {v0}, Lcom/reandroid/dex/data/DataItem;->countBytes()I

    move-result v0

    add-int/2addr p0, v0

    return p0

    .line 66
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/dex/sections/DataSection;->getOffset()I

    move-result v0

    invoke-virtual {p0}, Lcom/reandroid/dex/sections/DataSection;->countBytes()I

    move-result v1

    add-int/2addr v0, v1

    if-nez v0, :cond_1

    .line 68
    invoke-direct {p0}, Lcom/reandroid/dex/sections/DataSection;->estimateMainOffset()I

    move-result p0

    return p0

    :cond_1
    return v0
.end method

.method private estimateMainOffset()I
    .locals 2

    .line 74
    invoke-virtual {p0}, Lcom/reandroid/dex/sections/DataSection;->getOffset()I

    move-result v0

    if-eqz v0, :cond_0

    return v0

    .line 78
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/dex/sections/DataSection;->getNextSection()Lcom/reandroid/dex/sections/Section;

    move-result-object v1

    if-nez v1, :cond_1

    .line 80
    invoke-virtual {p0}, Lcom/reandroid/dex/sections/DataSection;->getPreviousSection()Lcom/reandroid/dex/sections/Section;

    move-result-object v1

    if-eqz v1, :cond_1

    .line 82
    invoke-virtual {v1}, Lcom/reandroid/dex/sections/Section;->countBytes()I

    move-result v0

    :cond_1
    if-eqz v1, :cond_2

    .line 86
    invoke-virtual {v1}, Lcom/reandroid/dex/sections/Section;->getOffset()I

    move-result v1

    add-int/2addr v0, v1

    :cond_2
    if-nez v0, :cond_3

    const/4 v0, 0x1

    .line 93
    :cond_3
    invoke-virtual {p0}, Lcom/reandroid/dex/sections/DataSection;->getOffsetReference()Lcom/reandroid/arsc/item/IntegerReference;

    move-result-object p0

    invoke-interface {p0, v0}, Lcom/reandroid/arsc/item/IntegerReference;->set(I)V

    return v0
.end method

.method private updateItemOffsets(I)V
    .locals 1

    .line 102
    invoke-virtual {p0}, Lcom/reandroid/dex/sections/DataSection;->getItemArray()Lcom/reandroid/dex/sections/DataSectionArray;

    move-result-object v0

    .line 103
    invoke-virtual {v0, p1}, Lcom/reandroid/dex/sections/DataSectionArray;->updatePositionedItemOffsets(I)I

    move-result p1

    .line 104
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/sections/DataSection;->updateNextSection(I)V

    return-void
.end method


# virtual methods
.method clearUnused()I
    .locals 0

    .line 33
    invoke-super {p0}, Lcom/reandroid/dex/sections/Section;->clearUnused()I

    move-result p0

    return p0
.end method

.method public bridge synthetic createItem()Lcom/reandroid/dex/common/SectionItem;
    .locals 0

    .line 22
    invoke-virtual {p0}, Lcom/reandroid/dex/sections/DataSection;->createItem()Lcom/reandroid/dex/data/DataItem;

    move-result-object p0

    return-object p0
.end method

.method public createItem()Lcom/reandroid/dex/data/DataItem;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TT;"
        }
    .end annotation

    .line 41
    invoke-direct {p0}, Lcom/reandroid/dex/sections/DataSection;->estimateLastOffset()I

    move-result v0

    .line 42
    invoke-virtual {p0}, Lcom/reandroid/dex/sections/DataSection;->getItemArray()Lcom/reandroid/dex/sections/DataSectionArray;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/sections/DataSectionArray;->createNext()Lcom/reandroid/arsc/base/Block;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/data/DataItem;

    .line 43
    invoke-virtual {p0, v0}, Lcom/reandroid/dex/data/DataItem;->setPosition(I)V

    return-object p0
.end method

.method createPool()Lcom/reandroid/dex/pool/DexSectionPool;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/reandroid/dex/pool/DexSectionPool<",
            "TT;>;"
        }
    .end annotation

    .line 53
    new-instance v0, Lcom/reandroid/dex/pool/DexSectionPool;

    invoke-direct {v0, p0}, Lcom/reandroid/dex/pool/DexSectionPool;-><init>(Lcom/reandroid/dex/sections/Section;)V

    return-object v0
.end method

.method public getItemArray()Lcom/reandroid/dex/sections/DataSectionArray;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/reandroid/dex/sections/DataSectionArray<",
            "TT;>;"
        }
    .end annotation

    .line 57
    invoke-super {p0}, Lcom/reandroid/dex/sections/Section;->getItemArray()Lcom/reandroid/dex/sections/SectionArray;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/sections/DataSectionArray;

    return-object p0
.end method

.method public bridge synthetic getItemArray()Lcom/reandroid/dex/sections/SectionArray;
    .locals 0

    .line 22
    invoke-virtual {p0}, Lcom/reandroid/dex/sections/DataSection;->getItemArray()Lcom/reandroid/dex/sections/DataSectionArray;

    move-result-object p0

    return-object p0
.end method

.method public getPool()Lcom/reandroid/dex/pool/DexSectionPool;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/reandroid/dex/pool/DexSectionPool<",
            "TT;>;"
        }
    .end annotation

    .line 49
    invoke-super {p0}, Lcom/reandroid/dex/sections/Section;->getPool()Lcom/reandroid/dex/pool/DexSectionPool;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic getSectionItem(I)Lcom/reandroid/dex/common/SectionItem;
    .locals 0

    .line 22
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/sections/DataSection;->getSectionItem(I)Lcom/reandroid/dex/data/DataItem;

    move-result-object p0

    return-object p0
.end method

.method public getSectionItem(I)Lcom/reandroid/dex/data/DataItem;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)TT;"
        }
    .end annotation

    .line 37
    invoke-virtual {p0}, Lcom/reandroid/dex/sections/DataSection;->getItemArray()Lcom/reandroid/dex/sections/DataSectionArray;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/sections/DataSectionArray;->getAt(I)Lcom/reandroid/dex/data/DataItem;

    move-result-object p0

    return-object p0
.end method

.method onRefreshed(I)V
    .locals 0

    .line 98
    invoke-direct {p0, p1}, Lcom/reandroid/dex/sections/DataSection;->updateItemOffsets(I)V

    return-void
.end method
