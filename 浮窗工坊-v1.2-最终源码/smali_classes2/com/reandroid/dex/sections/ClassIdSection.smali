.class public Lcom/reandroid/dex/sections/ClassIdSection;
.super Lcom/reandroid/dex/sections/IdSection;
.source "ClassIdSection.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/reandroid/dex/sections/IdSection<",
        "Lcom/reandroid/dex/id/ClassId;",
        ">;"
    }
.end annotation


# direct methods
.method public constructor <init>(Lcom/reandroid/dex/base/IntegerPair;)V
    .locals 2

    .line 25
    sget-object v0, Lcom/reandroid/dex/sections/SectionType;->CLASS_ID:Lcom/reandroid/dex/sections/SectionType;

    new-instance v1, Lcom/reandroid/dex/sections/ClassIdSectionArray;

    invoke-direct {v1, p1}, Lcom/reandroid/dex/sections/ClassIdSectionArray;-><init>(Lcom/reandroid/dex/base/IntegerPair;)V

    invoke-direct {p0, v0, v1}, Lcom/reandroid/dex/sections/IdSection;-><init>(Lcom/reandroid/dex/sections/SectionType;Lcom/reandroid/dex/sections/IdSectionArray;)V

    return-void
.end method


# virtual methods
.method public getItemArray()Lcom/reandroid/dex/sections/ClassIdSectionArray;
    .locals 0

    .line 30
    invoke-super {p0}, Lcom/reandroid/dex/sections/IdSection;->getItemArray()Lcom/reandroid/dex/sections/SectionArray;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/sections/ClassIdSectionArray;

    return-object p0
.end method

.method public bridge synthetic getItemArray()Lcom/reandroid/dex/sections/SectionArray;
    .locals 0

    .line 22
    invoke-virtual {p0}, Lcom/reandroid/dex/sections/ClassIdSection;->getItemArray()Lcom/reandroid/dex/sections/ClassIdSectionArray;

    move-result-object p0

    return-object p0
.end method

.method protected onRefreshed()V
    .locals 1

    .line 35
    invoke-super {p0}, Lcom/reandroid/dex/sections/IdSection;->onRefreshed()V

    .line 36
    invoke-virtual {p0}, Lcom/reandroid/dex/sections/ClassIdSection;->getSectionList()Lcom/reandroid/dex/sections/SectionList;

    move-result-object p0

    sget-object v0, Lcom/reandroid/dex/sections/SectionType;->HIDDEN_API:Lcom/reandroid/dex/sections/SectionType;

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/sections/SectionList;->getSection(Lcom/reandroid/dex/sections/SectionType;)Lcom/reandroid/dex/sections/Section;

    move-result-object p0

    if-eqz p0, :cond_0

    const/4 v0, 0x0

    .line 38
    invoke-virtual {p0, v0}, Lcom/reandroid/dex/sections/Section;->get(I)Lcom/reandroid/dex/common/SectionItem;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/data/HiddenApiRestrictions;

    if-eqz p0, :cond_0

    .line 40
    invoke-virtual {p0}, Lcom/reandroid/dex/data/HiddenApiRestrictions;->removeIfAllNoRestrictions()V

    :cond_0
    return-void
.end method
