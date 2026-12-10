.class public Lcom/reandroid/dex/sections/SpecialSectionArray;
.super Lcom/reandroid/dex/sections/SectionArray;
.source "SpecialSectionArray.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Lcom/reandroid/dex/sections/SpecialItem;",
        ">",
        "Lcom/reandroid/dex/sections/SectionArray<",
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

    .line 28
    new-instance v0, Lcom/reandroid/arsc/item/NumberIntegerReference;

    invoke-direct {v0}, Lcom/reandroid/arsc/item/NumberIntegerReference;-><init>()V

    new-instance v1, Lcom/reandroid/dex/base/ParallelReference;

    invoke-direct {v1, p1}, Lcom/reandroid/dex/base/ParallelReference;-><init>(Lcom/reandroid/arsc/item/IntegerReference;)V

    invoke-static {v0, v1}, Lcom/reandroid/dex/base/IntegerPair;->of(Lcom/reandroid/arsc/item/IntegerReference;Lcom/reandroid/arsc/item/IntegerReference;)Lcom/reandroid/dex/base/IntegerPair;

    move-result-object p1

    invoke-direct {p0, p1, p2}, Lcom/reandroid/dex/sections/SpecialSectionArray;-><init>(Lcom/reandroid/dex/base/IntegerPair;Lcom/reandroid/dex/sections/SectionType;)V

    return-void
.end method

.method public constructor <init>(Lcom/reandroid/dex/base/IntegerPair;Lcom/reandroid/dex/sections/SectionType;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/base/IntegerPair;",
            "Lcom/reandroid/dex/sections/SectionType<",
            "TT;>;)V"
        }
    .end annotation

    .line 34
    new-instance v0, Lcom/reandroid/dex/base/ParallelIntegerPair;

    invoke-direct {v0, p1}, Lcom/reandroid/dex/base/ParallelIntegerPair;-><init>(Lcom/reandroid/dex/base/IntegerPair;)V

    .line 35
    invoke-virtual {p2}, Lcom/reandroid/dex/sections/SectionType;->getCreator()Lcom/reandroid/arsc/base/Creator;

    move-result-object p1

    .line 34
    invoke-direct {p0, v0, p1}, Lcom/reandroid/dex/sections/SectionArray;-><init>(Lcom/reandroid/dex/base/IntegerPair;Lcom/reandroid/arsc/base/Creator;)V

    return-void
.end method


# virtual methods
.method public bridge synthetic add(ILcom/reandroid/arsc/base/Block;)V
    .locals 0

    .line 24
    check-cast p2, Lcom/reandroid/dex/sections/SpecialItem;

    invoke-virtual {p0, p1, p2}, Lcom/reandroid/dex/sections/SpecialSectionArray;->add(ILcom/reandroid/dex/sections/SpecialItem;)V

    return-void
.end method

.method public add(ILcom/reandroid/dex/sections/SpecialItem;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(ITT;)V"
        }
    .end annotation

    .line 46
    invoke-super {p0, p1, p2}, Lcom/reandroid/dex/sections/SectionArray;->add(ILcom/reandroid/arsc/base/Block;)V

    .line 47
    invoke-virtual {p0}, Lcom/reandroid/dex/sections/SpecialSectionArray;->updateCount()V

    return-void
.end method

.method public bridge synthetic add(Lcom/reandroid/arsc/base/Block;)Z
    .locals 0

    .line 24
    check-cast p1, Lcom/reandroid/dex/sections/SpecialItem;

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/sections/SpecialSectionArray;->add(Lcom/reandroid/dex/sections/SpecialItem;)Z

    move-result p0

    return p0
.end method

.method public add(Lcom/reandroid/dex/sections/SpecialItem;)Z
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)Z"
        }
    .end annotation

    .line 40
    invoke-super {p0, p1}, Lcom/reandroid/dex/sections/SectionArray;->add(Lcom/reandroid/arsc/base/Block;)Z

    move-result p1

    .line 41
    invoke-virtual {p0}, Lcom/reandroid/dex/sections/SpecialSectionArray;->updateCount()V

    return p1
.end method

.method public bridge synthetic getCountAndOffset()Lcom/reandroid/dex/base/IntegerPair;
    .locals 0

    .line 24
    invoke-virtual {p0}, Lcom/reandroid/dex/sections/SpecialSectionArray;->getCountAndOffset()Lcom/reandroid/dex/base/ParallelIntegerPair;

    move-result-object p0

    return-object p0
.end method

.method public getCountAndOffset()Lcom/reandroid/dex/base/ParallelIntegerPair;
    .locals 0

    .line 52
    invoke-super {p0}, Lcom/reandroid/dex/sections/SectionArray;->getCountAndOffset()Lcom/reandroid/dex/base/IntegerPair;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/base/ParallelIntegerPair;

    return-object p0
.end method
