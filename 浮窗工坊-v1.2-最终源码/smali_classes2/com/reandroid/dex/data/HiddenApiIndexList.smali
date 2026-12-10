.class Lcom/reandroid/dex/data/HiddenApiIndexList;
.super Lcom/reandroid/arsc/container/BlockList;
.source "HiddenApiIndexList.java"

# interfaces
.implements Ljava/lang/Iterable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/reandroid/dex/data/HiddenApiIndexList$HiddenApiIndexCreator;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/reandroid/arsc/container/BlockList<",
        "Lcom/reandroid/dex/data/HiddenApiIndex;",
        ">;",
        "Ljava/lang/Iterable<",
        "Lcom/reandroid/dex/data/HiddenApiIndex;",
        ">;"
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 38
    invoke-direct {p0}, Lcom/reandroid/arsc/container/BlockList;-><init>()V

    .line 39
    new-instance v0, Lcom/reandroid/dex/data/HiddenApiIndexList$HiddenApiIndexCreator;

    invoke-direct {v0, p0}, Lcom/reandroid/dex/data/HiddenApiIndexList$HiddenApiIndexCreator;-><init>(Lcom/reandroid/dex/data/HiddenApiIndexList;)V

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/data/HiddenApiIndexList;->setCreator(Lcom/reandroid/arsc/base/Creator;)V

    return-void
.end method

.method private ensureClassesLinked()V
    .locals 7

    .line 102
    new-instance v0, Lcom/reandroid/dex/data/HiddenApiIndexList$$ExternalSyntheticLambda1;

    invoke-direct {v0}, Lcom/reandroid/dex/data/HiddenApiIndexList$$ExternalSyntheticLambda1;-><init>()V

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/data/HiddenApiIndexList;->removeIf(Ljava/util/function/Predicate;)Z

    .line 103
    invoke-virtual {p0}, Lcom/reandroid/dex/data/HiddenApiIndexList;->getClassIdSection()Lcom/reandroid/dex/sections/Section;

    move-result-object v0

    if-eqz v0, :cond_3

    .line 108
    invoke-virtual {v0}, Lcom/reandroid/dex/sections/Section;->getCount()I

    move-result v1

    const/4 v2, 0x0

    move v3, v2

    move v4, v3

    :goto_0
    if-ge v3, v1, :cond_2

    .line 110
    invoke-virtual {v0, v3}, Lcom/reandroid/dex/sections/Section;->get(I)Lcom/reandroid/dex/common/SectionItem;

    move-result-object v5

    check-cast v5, Lcom/reandroid/dex/id/ClassId;

    .line 111
    invoke-virtual {p0, v5}, Lcom/reandroid/dex/data/HiddenApiIndexList;->get(Lcom/reandroid/dex/id/ClassId;)Lcom/reandroid/dex/data/HiddenApiIndex;

    move-result-object v6

    if-nez v4, :cond_1

    .line 113
    invoke-virtual {v5}, Lcom/reandroid/dex/id/ClassId;->getIndex()I

    move-result v4

    invoke-virtual {v6}, Lcom/reandroid/dex/data/HiddenApiIndex;->getIndex()I

    move-result v5

    if-eq v4, v5, :cond_0

    const/4 v4, 0x1

    goto :goto_1

    :cond_0
    move v4, v2

    :cond_1
    :goto_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_2
    if-eqz v4, :cond_3

    .line 117
    invoke-static {}, Lcom/reandroid/utils/CompareUtil;->getComparableComparator()Ljava/util/Comparator;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/data/HiddenApiIndexList;->sort(Ljava/util/Comparator;)Z

    :cond_3
    return-void
.end method

.method private getClassId(Lcom/reandroid/dex/key/TypeKey;)Lcom/reandroid/dex/id/ClassId;
    .locals 0

    .line 134
    invoke-virtual {p0}, Lcom/reandroid/dex/data/HiddenApiIndexList;->getClassIdSection()Lcom/reandroid/dex/sections/Section;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 136
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/sections/Section;->get(Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/common/SectionItem;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/id/ClassId;

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method private getClassIdSectionCount()I
    .locals 0

    .line 127
    invoke-virtual {p0}, Lcom/reandroid/dex/data/HiddenApiIndexList;->getClassIdSection()Lcom/reandroid/dex/sections/Section;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 129
    invoke-virtual {p0}, Lcom/reandroid/dex/sections/Section;->getCount()I

    move-result p0

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method private getParentSectionList()Lcom/reandroid/dex/sections/SectionList;
    .locals 1

    .line 148
    const-class v0, Lcom/reandroid/dex/sections/SectionList;

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/data/HiddenApiIndexList;->getParentInstance(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/sections/SectionList;

    return-object p0
.end method


# virtual methods
.method public countBytes()I
    .locals 0

    .line 92
    invoke-virtual {p0}, Lcom/reandroid/dex/data/HiddenApiIndexList;->size()I

    move-result p0

    shl-int/lit8 p0, p0, 0x2

    return p0
.end method

.method createNext(Lcom/reandroid/dex/id/ClassId;Lcom/reandroid/dex/data/HiddenApiData;)Lcom/reandroid/dex/data/HiddenApiIndex;
    .locals 1

    .line 72
    new-instance v0, Lcom/reandroid/dex/data/HiddenApiIndex;

    invoke-direct {v0, p1}, Lcom/reandroid/dex/data/HiddenApiIndex;-><init>(Lcom/reandroid/dex/id/ClassId;)V

    .line 73
    invoke-virtual {p0, v0}, Lcom/reandroid/dex/data/HiddenApiIndexList;->add(Lcom/reandroid/arsc/base/Block;)Z

    .line 74
    invoke-virtual {v0, p2}, Lcom/reandroid/dex/data/HiddenApiIndex;->linkData(Lcom/reandroid/dex/data/HiddenApiData;)V

    return-object v0
.end method

.method public get(Lcom/reandroid/dex/id/ClassId;)Lcom/reandroid/dex/data/HiddenApiIndex;
    .locals 4

    if-eqz p1, :cond_3

    .line 53
    invoke-virtual {p1}, Lcom/reandroid/dex/id/ClassId;->isRemoved()Z

    move-result v0

    if-nez v0, :cond_3

    .line 56
    invoke-virtual {p1}, Lcom/reandroid/dex/id/ClassId;->getIndex()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/data/HiddenApiIndexList;->get(I)Lcom/reandroid/arsc/base/Block;

    move-result-object v0

    check-cast v0, Lcom/reandroid/dex/data/HiddenApiIndex;

    if-eqz v0, :cond_0

    .line 57
    invoke-virtual {v0}, Lcom/reandroid/dex/data/HiddenApiIndex;->getClassId()Lcom/reandroid/dex/id/ClassId;

    move-result-object v1

    if-ne v1, p1, :cond_0

    return-object v0

    .line 60
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/dex/data/HiddenApiIndexList;->size()I

    move-result v0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_2

    .line 62
    invoke-virtual {p0, v1}, Lcom/reandroid/dex/data/HiddenApiIndexList;->get(I)Lcom/reandroid/arsc/base/Block;

    move-result-object v2

    check-cast v2, Lcom/reandroid/dex/data/HiddenApiIndex;

    .line 63
    invoke-virtual {v2}, Lcom/reandroid/dex/data/HiddenApiIndex;->getClassId()Lcom/reandroid/dex/id/ClassId;

    move-result-object v3

    if-ne v3, p1, :cond_1

    return-object v2

    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 67
    :cond_2
    const-class v0, Lcom/reandroid/dex/data/HiddenApiRestrictions;

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/data/HiddenApiIndexList;->getParentInstance(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/data/HiddenApiRestrictions;

    .line 68
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/data/HiddenApiRestrictions;->createNew(Lcom/reandroid/dex/id/ClassId;)Lcom/reandroid/dex/data/HiddenApiIndex;

    move-result-object p0

    return-object p0

    :cond_3
    const/4 p0, 0x0

    return-object p0
.end method

.method public get(Lcom/reandroid/dex/key/TypeKey;)Lcom/reandroid/dex/data/HiddenApiIndex;
    .locals 0

    .line 50
    invoke-direct {p0, p1}, Lcom/reandroid/dex/data/HiddenApiIndexList;->getClassId(Lcom/reandroid/dex/key/TypeKey;)Lcom/reandroid/dex/id/ClassId;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/data/HiddenApiIndexList;->get(Lcom/reandroid/dex/id/ClassId;)Lcom/reandroid/dex/data/HiddenApiIndex;

    move-result-object p0

    return-object p0
.end method

.method getClassIdSection()Lcom/reandroid/dex/sections/Section;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/reandroid/dex/sections/Section<",
            "Lcom/reandroid/dex/id/ClassId;",
            ">;"
        }
    .end annotation

    .line 141
    invoke-direct {p0}, Lcom/reandroid/dex/data/HiddenApiIndexList;->getParentSectionList()Lcom/reandroid/dex/sections/SectionList;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 143
    sget-object v0, Lcom/reandroid/dex/sections/SectionType;->CLASS_ID:Lcom/reandroid/dex/sections/SectionType;

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/sections/SectionList;->getSection(Lcom/reandroid/dex/sections/SectionType;)Lcom/reandroid/dex/sections/Section;

    move-result-object p0

    return-object p0

    .line 145
    :cond_0
    invoke-static {}, Lcom/reandroid/utils/ObjectsUtil;->getNull()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/sections/Section;

    return-object p0
.end method

.method public getFlagValue(Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/data/HiddenApiFlagValue;
    .locals 1

    .line 43
    invoke-interface {p1}, Lcom/reandroid/dex/key/Key;->getDeclaring()Lcom/reandroid/dex/key/TypeKey;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/data/HiddenApiIndexList;->get(Lcom/reandroid/dex/key/TypeKey;)Lcom/reandroid/dex/data/HiddenApiIndex;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 45
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/data/HiddenApiIndex;->get(Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/data/HiddenApiFlagValue;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public getHiddenApis()Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/data/HiddenApiIndex;",
            ">;"
        }
    .end annotation

    .line 87
    invoke-virtual {p0}, Lcom/reandroid/dex/data/HiddenApiIndexList;->iterator()Ljava/util/Iterator;

    move-result-object p0

    new-instance v0, Lcom/reandroid/dex/data/HiddenApiIndexList$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lcom/reandroid/dex/data/HiddenApiIndexList$$ExternalSyntheticLambda0;-><init>()V

    invoke-static {p0, v0}, Lcom/reandroid/utils/collection/FilterIterator;->of(Ljava/util/Iterator;Ljava/util/function/Predicate;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method isAllNoRestrictions()Z
    .locals 1

    .line 79
    invoke-virtual {p0}, Lcom/reandroid/dex/data/HiddenApiIndexList;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/dex/data/HiddenApiIndex;

    .line 80
    invoke-virtual {v0}, Lcom/reandroid/dex/data/HiddenApiIndex;->isAllNoRestrictions()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_1
    const/4 p0, 0x1

    return p0
.end method

.method protected onPreRefresh()V
    .locals 0

    .line 97
    invoke-super {p0}, Lcom/reandroid/arsc/container/BlockList;->onPreRefresh()V

    .line 98
    invoke-direct {p0}, Lcom/reandroid/dex/data/HiddenApiIndexList;->ensureClassesLinked()V

    return-void
.end method

.method protected onReadBytes(Lcom/reandroid/arsc/io/BlockReader;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 122
    invoke-direct {p0}, Lcom/reandroid/dex/data/HiddenApiIndexList;->getClassIdSectionCount()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/data/HiddenApiIndexList;->setSize(I)V

    .line 123
    invoke-super {p0, p1}, Lcom/reandroid/arsc/container/BlockList;->readChildes(Lcom/reandroid/arsc/io/BlockReader;)V

    return-void
.end method
