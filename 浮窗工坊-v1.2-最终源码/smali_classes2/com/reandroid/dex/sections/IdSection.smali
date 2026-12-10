.class public Lcom/reandroid/dex/sections/IdSection;
.super Lcom/reandroid/dex/sections/Section;
.source "IdSection.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Lcom/reandroid/dex/id/IdItem;",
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

    .line 30
    new-instance v0, Lcom/reandroid/dex/sections/IdSectionArray;

    invoke-virtual {p2}, Lcom/reandroid/dex/sections/SectionType;->getCreator()Lcom/reandroid/arsc/base/Creator;

    move-result-object v1

    invoke-direct {v0, p1, v1}, Lcom/reandroid/dex/sections/IdSectionArray;-><init>(Lcom/reandroid/dex/base/IntegerPair;Lcom/reandroid/arsc/base/Creator;)V

    invoke-direct {p0, p2, v0}, Lcom/reandroid/dex/sections/Section;-><init>(Lcom/reandroid/dex/sections/SectionType;Lcom/reandroid/dex/sections/SectionArray;)V

    return-void
.end method

.method constructor <init>(Lcom/reandroid/dex/sections/SectionType;Lcom/reandroid/dex/sections/IdSectionArray;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/sections/SectionType<",
            "TT;>;",
            "Lcom/reandroid/dex/sections/IdSectionArray<",
            "TT;>;)V"
        }
    .end annotation

    .line 33
    invoke-direct {p0, p1, p2}, Lcom/reandroid/dex/sections/Section;-><init>(Lcom/reandroid/dex/sections/SectionType;Lcom/reandroid/dex/sections/SectionArray;)V

    return-void
.end method

.method static synthetic lambda$removeWithKeys$0(Ljava/util/function/Predicate;Lcom/reandroid/dex/id/IdItem;)Z
    .locals 0

    .line 56
    invoke-virtual {p1}, Lcom/reandroid/dex/id/IdItem;->getKey()Lcom/reandroid/dex/key/Key;

    move-result-object p1

    invoke-interface {p0, p1}, Ljava/util/function/Predicate;->test(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method


# virtual methods
.method canAddAll(Ljava/util/Collection;I)Z
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "Lcom/reandroid/dex/id/IdItem;",
            ">;I)Z"
        }
    .end annotation

    if-gez p2, :cond_0

    const/16 p2, 0xc8

    .line 80
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/dex/sections/IdSection;->getFreeSpace()I

    move-result v0

    const/4 v1, 0x0

    if-gt v0, p2, :cond_1

    return v1

    .line 84
    :cond_1
    invoke-interface {p1}, Ljava/util/Collection;->size()I

    move-result v2

    const/4 v3, 0x1

    if-ge v2, v0, :cond_2

    return v3

    .line 87
    :cond_2
    new-instance v2, Ljava/util/HashSet;

    invoke-direct {v2}, Ljava/util/HashSet;-><init>()V

    .line 88
    invoke-virtual {p0}, Lcom/reandroid/dex/sections/IdSection;->getSectionType()Lcom/reandroid/dex/sections/SectionType;

    move-result-object v4

    .line 89
    invoke-interface {p1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_3
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_4

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/reandroid/dex/id/IdItem;

    .line 90
    invoke-virtual {v5}, Lcom/reandroid/dex/id/IdItem;->getSectionType()Lcom/reandroid/dex/sections/SectionType;

    move-result-object v6

    if-ne v6, v4, :cond_3

    .line 93
    invoke-virtual {v5}, Lcom/reandroid/dex/id/IdItem;->getKey()Lcom/reandroid/dex/key/Key;

    move-result-object v5

    .line 94
    invoke-interface {v2, v5}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_3

    .line 97
    invoke-interface {v2, v5}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 98
    invoke-virtual {p0, v5}, Lcom/reandroid/dex/sections/IdSection;->contains(Lcom/reandroid/dex/key/Key;)Z

    move-result v5

    if-nez v5, :cond_3

    add-int/lit8 v0, v0, -0x1

    if-gt v0, p2, :cond_3

    return v1

    :cond_4
    return v3
.end method

.method public bridge synthetic createItem()Lcom/reandroid/dex/common/SectionItem;
    .locals 0

    .line 27
    invoke-virtual {p0}, Lcom/reandroid/dex/sections/IdSection;->createItem()Lcom/reandroid/dex/id/IdItem;

    move-result-object p0

    return-object p0
.end method

.method public createItem()Lcom/reandroid/dex/id/IdItem;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TT;"
        }
    .end annotation

    .line 68
    invoke-virtual {p0}, Lcom/reandroid/dex/sections/IdSection;->getItemArray()Lcom/reandroid/dex/sections/SectionArray;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/sections/SectionArray;->createNext()Lcom/reandroid/arsc/base/Block;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/id/IdItem;

    return-object p0
.end method

.method public getFreeSpace()I
    .locals 1

    const v0, 0xffff

    .line 37
    invoke-virtual {p0}, Lcom/reandroid/dex/sections/IdSection;->getCount()I

    move-result p0

    sub-int/2addr v0, p0

    return v0
.end method

.method public bridge synthetic getSectionItem(I)Lcom/reandroid/dex/common/SectionItem;
    .locals 0

    .line 27
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/sections/IdSection;->getSectionItem(I)Lcom/reandroid/dex/id/IdItem;

    move-result-object p0

    return-object p0
.end method

.method public getSectionItem(I)Lcom/reandroid/dex/id/IdItem;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)TT;"
        }
    .end annotation

    .line 60
    invoke-virtual {p0}, Lcom/reandroid/dex/sections/IdSection;->getItemArray()Lcom/reandroid/dex/sections/SectionArray;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/sections/SectionArray;->get(I)Lcom/reandroid/arsc/base/Block;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/id/IdItem;

    if-ltz p1, :cond_0

    if-nez p0, :cond_0

    .line 62
    new-instance p0, Ljava/lang/NullPointerException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Null id: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_0
    return-object p0
.end method

.method protected onPreRefresh()V
    .locals 0

    .line 42
    invoke-super {p0}, Lcom/reandroid/dex/sections/Section;->onPreRefresh()V

    .line 43
    invoke-virtual {p0}, Lcom/reandroid/dex/sections/IdSection;->sort()Z

    return-void
.end method

.method onRefreshed(I)V
    .locals 1

    .line 72
    invoke-virtual {p0}, Lcom/reandroid/dex/sections/IdSection;->getItemArray()Lcom/reandroid/dex/sections/SectionArray;

    move-result-object v0

    invoke-virtual {v0}, Lcom/reandroid/dex/sections/SectionArray;->countBytes()I

    move-result v0

    add-int/2addr p1, v0

    .line 73
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/sections/IdSection;->updateNextSection(I)V

    return-void
.end method

.method public remove(Lcom/reandroid/dex/key/Key;)Z
    .locals 0

    .line 47
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/sections/IdSection;->getSectionItem(Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/common/SectionItem;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/id/IdItem;

    if-eqz p0, :cond_0

    .line 48
    invoke-virtual {p0}, Lcom/reandroid/dex/id/IdItem;->getParent()Lcom/reandroid/arsc/base/Block;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 49
    invoke-virtual {p0}, Lcom/reandroid/dex/id/IdItem;->removeSelf()V

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public removeWithKeys(Ljava/util/function/Predicate;)Z
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/function/Predicate<",
            "-",
            "Lcom/reandroid/dex/key/Key;",
            ">;)Z"
        }
    .end annotation

    .line 56
    invoke-virtual {p0}, Lcom/reandroid/dex/sections/IdSection;->getItemArray()Lcom/reandroid/dex/sections/SectionArray;

    move-result-object p0

    new-instance v0, Lcom/reandroid/dex/sections/IdSection$$ExternalSyntheticLambda0;

    invoke-direct {v0, p1}, Lcom/reandroid/dex/sections/IdSection$$ExternalSyntheticLambda0;-><init>(Ljava/util/function/Predicate;)V

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/sections/SectionArray;->removeIf(Ljava/util/function/Predicate;)Z

    move-result p0

    return p0
.end method
