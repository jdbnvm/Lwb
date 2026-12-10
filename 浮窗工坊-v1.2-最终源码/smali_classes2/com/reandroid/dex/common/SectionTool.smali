.class public interface abstract Lcom/reandroid/dex/common/SectionTool;
.super Ljava/lang/Object;
.source "SectionTool.java"


# direct methods
.method public static compareIdx(Lcom/reandroid/dex/common/SectionItem;Lcom/reandroid/dex/common/SectionItem;)I
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Lcom/reandroid/dex/common/SectionItem;",
            ">(TT;TT;)I"
        }
    .end annotation

    const/4 v0, 0x0

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    const/4 v1, 0x1

    if-nez p0, :cond_1

    return v1

    :cond_1
    const/4 v2, -0x1

    if-nez p1, :cond_2

    return v2

    .line 117
    :cond_2
    invoke-virtual {p0}, Lcom/reandroid/dex/common/SectionItem;->getIdx()I

    move-result p0

    .line 118
    invoke-virtual {p1}, Lcom/reandroid/dex/common/SectionItem;->getIdx()I

    move-result p1

    if-ne p0, p1, :cond_3

    return v0

    :cond_3
    if-le p0, p1, :cond_4

    return v1

    :cond_4
    return v2
.end method

.method public static compareIdx(Ljava/util/Iterator;Ljava/util/Iterator;)I
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Lcom/reandroid/dex/common/SectionItem;",
            ">(",
            "Ljava/util/Iterator<",
            "TT;>;",
            "Ljava/util/Iterator<",
            "TT;>;)I"
        }
    .end annotation

    .line 93
    :cond_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 94
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/dex/common/SectionItem;

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/reandroid/dex/common/SectionItem;

    invoke-static {v0, v1}, Lcom/reandroid/dex/common/SectionTool;->compareIdx(Lcom/reandroid/dex/common/SectionItem;Lcom/reandroid/dex/common/SectionItem;)I

    move-result v0

    if-eqz v0, :cond_0

    return v0

    .line 99
    :cond_1
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p0

    if-eqz p0, :cond_2

    const/4 p0, 0x1

    return p0

    .line 102
    :cond_2
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p0

    if-eqz p0, :cond_3

    const/4 p0, -0x1

    return p0

    :cond_3
    const/4 p0, 0x0

    return p0
.end method

.method public static compareIndex(Lcom/reandroid/arsc/base/Block;Lcom/reandroid/arsc/base/Block;)I
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Lcom/reandroid/arsc/base/Block;",
            ">(TT;TT;)I"
        }
    .end annotation

    const/4 v0, 0x0

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    const/4 v1, 0x1

    if-nez p0, :cond_1

    return v1

    :cond_1
    const/4 v2, -0x1

    if-nez p1, :cond_2

    return v2

    .line 137
    :cond_2
    invoke-virtual {p0}, Lcom/reandroid/arsc/base/Block;->getIndex()I

    move-result p0

    .line 138
    invoke-virtual {p1}, Lcom/reandroid/arsc/base/Block;->getIndex()I

    move-result p1

    if-ne p0, p1, :cond_3

    return v0

    :cond_3
    if-le p0, p1, :cond_4

    return v1

    :cond_4
    return v2
.end method


# virtual methods
.method public createSectionItem(Lcom/reandroid/dex/sections/SectionType;)Lcom/reandroid/dex/common/SectionItem;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T1:",
            "Lcom/reandroid/dex/common/SectionItem;",
            ">(",
            "Lcom/reandroid/dex/sections/SectionType<",
            "TT1;>;)TT1;"
        }
    .end annotation

    .line 30
    invoke-interface {p0, p1}, Lcom/reandroid/dex/common/SectionTool;->getOrCreateSection(Lcom/reandroid/dex/sections/SectionType;)Lcom/reandroid/dex/sections/Section;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 32
    invoke-virtual {p0}, Lcom/reandroid/dex/sections/Section;->createItem()Lcom/reandroid/dex/common/SectionItem;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public getOrCreateSection(Lcom/reandroid/dex/sections/SectionType;)Lcom/reandroid/dex/sections/Section;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T1:",
            "Lcom/reandroid/dex/common/SectionItem;",
            ">(",
            "Lcom/reandroid/dex/sections/SectionType<",
            "TT1;>;)",
            "Lcom/reandroid/dex/sections/Section<",
            "TT1;>;"
        }
    .end annotation

    .line 65
    invoke-interface {p0}, Lcom/reandroid/dex/common/SectionTool;->getSectionList()Lcom/reandroid/dex/sections/SectionList;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 67
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/sections/SectionList;->getOrCreateSection(Lcom/reandroid/dex/sections/SectionType;)Lcom/reandroid/dex/sections/Section;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public getOrCreateSectionItem(Lcom/reandroid/dex/sections/SectionType;Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/common/SectionItem;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T1:",
            "Lcom/reandroid/dex/common/SectionItem;",
            ">(",
            "Lcom/reandroid/dex/sections/SectionType<",
            "TT1;>;",
            "Lcom/reandroid/dex/key/Key;",
            ")TT1;"
        }
    .end annotation

    const/4 v0, 0x0

    if-nez p2, :cond_0

    return-object v0

    .line 75
    :cond_0
    invoke-interface {p0, p1}, Lcom/reandroid/dex/common/SectionTool;->getOrCreateSection(Lcom/reandroid/dex/sections/SectionType;)Lcom/reandroid/dex/sections/Section;

    move-result-object p0

    if-nez p0, :cond_1

    return-object v0

    .line 79
    :cond_1
    invoke-virtual {p0}, Lcom/reandroid/dex/sections/Section;->getPool()Lcom/reandroid/dex/pool/DexSectionPool;

    move-result-object p0

    if-eqz p0, :cond_2

    .line 81
    invoke-virtual {p0, p2}, Lcom/reandroid/dex/pool/DexSectionPool;->getOrCreate(Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/common/SectionItem;

    move-result-object p0

    return-object p0

    :cond_2
    return-object v0
.end method

.method public getPool(Lcom/reandroid/dex/sections/SectionType;)Lcom/reandroid/dex/pool/DexSectionPool;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T1:",
            "Lcom/reandroid/dex/common/SectionItem;",
            ">(",
            "Lcom/reandroid/dex/sections/SectionType<",
            "TT1;>;)",
            "Lcom/reandroid/dex/pool/DexSectionPool<",
            "TT1;>;"
        }
    .end annotation

    .line 86
    invoke-interface {p0, p1}, Lcom/reandroid/dex/common/SectionTool;->getSection(Lcom/reandroid/dex/sections/SectionType;)Lcom/reandroid/dex/sections/Section;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 88
    invoke-virtual {p0}, Lcom/reandroid/dex/sections/Section;->getPool()Lcom/reandroid/dex/pool/DexSectionPool;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public getSection(Lcom/reandroid/dex/sections/SectionType;)Lcom/reandroid/dex/sections/Section;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T1:",
            "Lcom/reandroid/dex/common/SectionItem;",
            ">(",
            "Lcom/reandroid/dex/sections/SectionType<",
            "TT1;>;)",
            "Lcom/reandroid/dex/sections/Section<",
            "TT1;>;"
        }
    .end annotation

    .line 51
    invoke-interface {p0}, Lcom/reandroid/dex/common/SectionTool;->getSectionList()Lcom/reandroid/dex/sections/SectionList;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 53
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/sections/SectionList;->getSection(Lcom/reandroid/dex/sections/SectionType;)Lcom/reandroid/dex/sections/Section;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public getSectionItem(Lcom/reandroid/dex/sections/SectionType;I)Lcom/reandroid/dex/common/SectionItem;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T1:",
            "Lcom/reandroid/dex/common/SectionItem;",
            ">(",
            "Lcom/reandroid/dex/sections/SectionType<",
            "TT1;>;I)TT1;"
        }
    .end annotation

    .line 44
    invoke-interface {p0, p1}, Lcom/reandroid/dex/common/SectionTool;->getSection(Lcom/reandroid/dex/sections/SectionType;)Lcom/reandroid/dex/sections/Section;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 46
    invoke-virtual {p0, p2}, Lcom/reandroid/dex/sections/Section;->getSectionItem(I)Lcom/reandroid/dex/common/SectionItem;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public getSectionItem(Lcom/reandroid/dex/sections/SectionType;Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/common/SectionItem;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T1:",
            "Lcom/reandroid/dex/common/SectionItem;",
            ">(",
            "Lcom/reandroid/dex/sections/SectionType<",
            "TT1;>;",
            "Lcom/reandroid/dex/key/Key;",
            ")TT1;"
        }
    .end annotation

    .line 37
    invoke-interface {p0, p1}, Lcom/reandroid/dex/common/SectionTool;->getSection(Lcom/reandroid/dex/sections/SectionType;)Lcom/reandroid/dex/sections/Section;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 39
    invoke-virtual {p0, p2}, Lcom/reandroid/dex/sections/Section;->getSectionItem(Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/common/SectionItem;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public getSectionList()Lcom/reandroid/dex/sections/SectionList;
    .locals 1

    .line 62
    check-cast p0, Lcom/reandroid/arsc/base/Block;

    const-class v0, Lcom/reandroid/dex/sections/SectionList;

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/base/Block;->getParent(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/sections/SectionList;

    return-object p0
.end method

.method public isReading()Z
    .locals 0

    .line 58
    invoke-interface {p0}, Lcom/reandroid/dex/common/SectionTool;->getSectionList()Lcom/reandroid/dex/sections/SectionList;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 59
    invoke-virtual {p0}, Lcom/reandroid/dex/sections/SectionList;->isReading()Z

    move-result p0

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    const/4 p0, 0x1

    return p0
.end method
