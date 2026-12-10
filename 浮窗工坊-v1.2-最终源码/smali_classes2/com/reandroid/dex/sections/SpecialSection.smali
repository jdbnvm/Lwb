.class public Lcom/reandroid/dex/sections/SpecialSection;
.super Lcom/reandroid/dex/sections/Section;
.source "SpecialSection.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Lcom/reandroid/dex/sections/SpecialItem;",
        ">",
        "Lcom/reandroid/dex/sections/Section<",
        "TT;>;"
    }
.end annotation


# direct methods
.method public constructor <init>(Lcom/reandroid/arsc/item/IntegerReference;Lcom/reandroid/dex/sections/SectionType;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/arsc/item/IntegerReference;",
            "Lcom/reandroid/dex/sections/SectionType<",
            "TT;>;)V"
        }
    .end annotation

    .line 27
    new-instance v0, Lcom/reandroid/arsc/item/NumberIntegerReference;

    invoke-direct {v0}, Lcom/reandroid/arsc/item/NumberIntegerReference;-><init>()V

    new-instance v1, Lcom/reandroid/dex/base/ParallelReference;

    invoke-direct {v1, p1}, Lcom/reandroid/dex/base/ParallelReference;-><init>(Lcom/reandroid/arsc/item/IntegerReference;)V

    invoke-static {v0, v1}, Lcom/reandroid/dex/base/IntegerPair;->of(Lcom/reandroid/arsc/item/IntegerReference;Lcom/reandroid/arsc/item/IntegerReference;)Lcom/reandroid/dex/base/IntegerPair;

    move-result-object p1

    invoke-direct {p0, p1, p2}, Lcom/reandroid/dex/sections/SpecialSection;-><init>(Lcom/reandroid/dex/base/IntegerPair;Lcom/reandroid/dex/sections/SectionType;)V

    return-void
.end method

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

    .line 33
    new-instance v0, Lcom/reandroid/dex/sections/SpecialSectionArray;

    new-instance v1, Lcom/reandroid/dex/base/ParallelIntegerPair;

    invoke-direct {v1, p1}, Lcom/reandroid/dex/base/ParallelIntegerPair;-><init>(Lcom/reandroid/dex/base/IntegerPair;)V

    invoke-direct {v0, v1, p2}, Lcom/reandroid/dex/sections/SpecialSectionArray;-><init>(Lcom/reandroid/dex/base/IntegerPair;Lcom/reandroid/dex/sections/SectionType;)V

    invoke-direct {p0, p2, v0}, Lcom/reandroid/dex/sections/Section;-><init>(Lcom/reandroid/dex/sections/SectionType;Lcom/reandroid/dex/sections/SectionArray;)V

    return-void
.end method

.method private updateItemOffsets(I)V
    .locals 1

    .line 51
    invoke-virtual {p0}, Lcom/reandroid/dex/sections/SpecialSection;->getItemArray()Lcom/reandroid/dex/sections/SpecialSectionArray;

    move-result-object v0

    .line 52
    invoke-virtual {v0, p1}, Lcom/reandroid/dex/sections/SpecialSectionArray;->updatePositionedItemOffsets(I)I

    move-result p1

    .line 53
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/sections/SpecialSection;->updateNextSection(I)V

    return-void
.end method


# virtual methods
.method clearUnused()I
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method clearUsageTypes()V
    .locals 0

    return-void
.end method

.method public bridge synthetic getCountAndOffset()Lcom/reandroid/dex/base/IntegerPair;
    .locals 0

    .line 24
    invoke-virtual {p0}, Lcom/reandroid/dex/sections/SpecialSection;->getCountAndOffset()Lcom/reandroid/dex/base/ParallelIntegerPair;

    move-result-object p0

    return-object p0
.end method

.method public getCountAndOffset()Lcom/reandroid/dex/base/ParallelIntegerPair;
    .locals 0

    .line 56
    invoke-virtual {p0}, Lcom/reandroid/dex/sections/SpecialSection;->getItemArray()Lcom/reandroid/dex/sections/SpecialSectionArray;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/sections/SpecialSectionArray;->getCountAndOffset()Lcom/reandroid/dex/base/ParallelIntegerPair;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic getItemArray()Lcom/reandroid/dex/sections/SectionArray;
    .locals 0

    .line 24
    invoke-virtual {p0}, Lcom/reandroid/dex/sections/SpecialSection;->getItemArray()Lcom/reandroid/dex/sections/SpecialSectionArray;

    move-result-object p0

    return-object p0
.end method

.method public getItemArray()Lcom/reandroid/dex/sections/SpecialSectionArray;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/reandroid/dex/sections/SpecialSectionArray<",
            "TT;>;"
        }
    .end annotation

    .line 61
    invoke-super {p0}, Lcom/reandroid/dex/sections/Section;->getItemArray()Lcom/reandroid/dex/sections/SectionArray;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/sections/SpecialSectionArray;

    return-object p0
.end method

.method onRefreshed(I)V
    .locals 0

    .line 48
    invoke-direct {p0, p1}, Lcom/reandroid/dex/sections/SpecialSection;->updateItemOffsets(I)V

    return-void
.end method
