.class public Lcom/reandroid/dex/pool/StringDataPool;
.super Lcom/reandroid/dex/pool/DexSectionPool;
.source "StringDataPool.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/reandroid/dex/pool/DexSectionPool<",
        "Lcom/reandroid/dex/data/StringData;",
        ">;"
    }
.end annotation


# direct methods
.method public constructor <init>(Lcom/reandroid/dex/sections/StringDataSection;)V
    .locals 0

    .line 33
    invoke-direct {p0, p1}, Lcom/reandroid/dex/pool/DexSectionPool;-><init>(Lcom/reandroid/dex/sections/Section;)V

    return-void
.end method

.method private getIdPool()Lcom/reandroid/dex/pool/DexSectionPool;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/reandroid/dex/pool/DexSectionPool<",
            "Lcom/reandroid/dex/id/StringId;",
            ">;"
        }
    .end annotation

    .line 108
    invoke-direct {p0}, Lcom/reandroid/dex/pool/StringDataPool;->getStringIdSection()Lcom/reandroid/dex/sections/Section;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 110
    invoke-virtual {p0}, Lcom/reandroid/dex/sections/Section;->getPool()Lcom/reandroid/dex/pool/DexSectionPool;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method private getLoadedIdPool()Lcom/reandroid/dex/pool/DexSectionPool;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/reandroid/dex/pool/DexSectionPool<",
            "Lcom/reandroid/dex/id/StringId;",
            ">;"
        }
    .end annotation

    .line 115
    invoke-direct {p0}, Lcom/reandroid/dex/pool/StringDataPool;->getStringIdSection()Lcom/reandroid/dex/sections/Section;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 117
    invoke-virtual {p0}, Lcom/reandroid/dex/sections/Section;->getLoadedPool()Lcom/reandroid/dex/pool/DexSectionPool;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method private getStringData(Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/data/StringData;
    .locals 1

    .line 97
    invoke-direct {p0}, Lcom/reandroid/dex/pool/StringDataPool;->getIdPool()Lcom/reandroid/dex/pool/DexSectionPool;

    move-result-object p0

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return-object v0

    .line 101
    :cond_0
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/pool/DexSectionPool;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/id/StringId;

    if-eqz p0, :cond_1

    .line 103
    invoke-virtual {p0}, Lcom/reandroid/dex/id/StringId;->getStringData()Lcom/reandroid/dex/data/StringData;

    move-result-object p0

    return-object p0

    :cond_1
    return-object v0
.end method

.method private getStringIdSection()Lcom/reandroid/dex/sections/Section;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/reandroid/dex/sections/Section<",
            "Lcom/reandroid/dex/id/StringId;",
            ">;"
        }
    .end annotation

    .line 122
    invoke-virtual {p0}, Lcom/reandroid/dex/pool/StringDataPool;->getSection()Lcom/reandroid/dex/sections/StringDataSection;

    move-result-object p0

    .line 123
    invoke-virtual {p0}, Lcom/reandroid/dex/sections/StringDataSection;->getSectionList()Lcom/reandroid/dex/sections/SectionList;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 125
    sget-object v0, Lcom/reandroid/dex/sections/SectionType;->STRING_ID:Lcom/reandroid/dex/sections/SectionType;

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/sections/SectionList;->getSection(Lcom/reandroid/dex/sections/SectionType;)Lcom/reandroid/dex/sections/Section;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method


# virtual methods
.method public clearDuplicates()I
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method public contains(Lcom/reandroid/dex/key/Key;)Z
    .locals 0

    .line 80
    invoke-direct {p0}, Lcom/reandroid/dex/pool/StringDataPool;->getIdPool()Lcom/reandroid/dex/pool/DexSectionPool;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 82
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/pool/DexSectionPool;->contains(Lcom/reandroid/dex/key/Key;)Z

    move-result p0

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public get(Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/data/StringData;
    .locals 0

    .line 57
    invoke-direct {p0, p1}, Lcom/reandroid/dex/pool/StringDataPool;->getStringData(Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/data/StringData;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic get(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 30
    check-cast p1, Lcom/reandroid/dex/key/Key;

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/pool/StringDataPool;->get(Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/data/StringData;

    move-result-object p0

    return-object p0
.end method

.method public getAll(Lcom/reandroid/dex/key/Key;)Ljava/util/Iterator;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/key/Key;",
            ")",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/data/StringData;",
            ">;"
        }
    .end annotation

    .line 61
    invoke-direct {p0}, Lcom/reandroid/dex/pool/StringDataPool;->getLoadedIdPool()Lcom/reandroid/dex/pool/DexSectionPool;

    move-result-object p0

    if-nez p0, :cond_0

    .line 63
    invoke-static {}, Lcom/reandroid/utils/collection/EmptyIterator;->of()Lcom/reandroid/utils/collection/EmptyIterator;

    move-result-object p0

    return-object p0

    .line 65
    :cond_0
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/pool/DexSectionPool;->getAll(Ljava/lang/Object;)Ljava/util/Iterator;

    move-result-object p0

    new-instance p1, Lcom/reandroid/dex/pool/StringDataPool$$ExternalSyntheticLambda0;

    invoke-direct {p1}, Lcom/reandroid/dex/pool/StringDataPool$$ExternalSyntheticLambda0;-><init>()V

    invoke-static {p0, p1}, Lcom/reandroid/utils/collection/ComputeIterator;->of(Ljava/util/Iterator;Ljava/util/function/Function;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic getAll(Ljava/lang/Object;)Ljava/util/Iterator;
    .locals 0

    .line 30
    check-cast p1, Lcom/reandroid/dex/key/Key;

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/pool/StringDataPool;->getAll(Lcom/reandroid/dex/key/Key;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method bridge synthetic getSection()Lcom/reandroid/dex/sections/Section;
    .locals 0

    .line 30
    invoke-virtual {p0}, Lcom/reandroid/dex/pool/StringDataPool;->getSection()Lcom/reandroid/dex/sections/StringDataSection;

    move-result-object p0

    return-object p0
.end method

.method getSection()Lcom/reandroid/dex/sections/StringDataSection;
    .locals 0

    .line 89
    invoke-super {p0}, Lcom/reandroid/dex/pool/DexSectionPool;->getSection()Lcom/reandroid/dex/sections/Section;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/sections/StringDataSection;

    return-object p0
.end method

.method isKeyItemsCreate()Z
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method public load()V
    .locals 0

    return-void
.end method

.method public size()I
    .locals 0

    .line 48
    invoke-direct {p0}, Lcom/reandroid/dex/pool/StringDataPool;->getLoadedIdPool()Lcom/reandroid/dex/pool/DexSectionPool;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 50
    invoke-virtual {p0}, Lcom/reandroid/dex/pool/DexSectionPool;->size()I

    move-result p0

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public updateKey(Lcom/reandroid/dex/key/Key;Lcom/reandroid/dex/key/Key;Lcom/reandroid/dex/data/StringData;)Z
    .locals 0

    .line 71
    invoke-direct {p0}, Lcom/reandroid/dex/pool/StringDataPool;->getLoadedIdPool()Lcom/reandroid/dex/pool/DexSectionPool;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 73
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/pool/DexSectionPool;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p3

    invoke-virtual {p0, p1, p2, p3}, Lcom/reandroid/dex/pool/DexSectionPool;->updateKey(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public bridge synthetic updateKey(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Z
    .locals 0

    .line 30
    check-cast p1, Lcom/reandroid/dex/key/Key;

    check-cast p2, Lcom/reandroid/dex/key/Key;

    check-cast p3, Lcom/reandroid/dex/data/StringData;

    invoke-virtual {p0, p1, p2, p3}, Lcom/reandroid/dex/pool/StringDataPool;->updateKey(Lcom/reandroid/dex/key/Key;Lcom/reandroid/dex/key/Key;Lcom/reandroid/dex/data/StringData;)Z

    move-result p0

    return p0
.end method
