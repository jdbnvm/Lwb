.class public interface abstract Lcom/reandroid/dex/model/DexClassModule;
.super Ljava/lang/Object;
.source "DexClassModule.java"

# interfaces
.implements Lcom/reandroid/dex/model/DexClassRepository;


# virtual methods
.method public abstract addMarker(Lcom/reandroid/dex/sections/Marker;)V
.end method

.method public abstract clearPoolMap()V
.end method

.method public getCount(Lcom/reandroid/dex/sections/SectionType;)I
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/sections/SectionType<",
            "*>;)I"
        }
    .end annotation

    .line 82
    invoke-interface {p0, p1}, Lcom/reandroid/dex/model/DexClassModule;->getSection(Lcom/reandroid/dex/sections/SectionType;)Lcom/reandroid/dex/sections/Section;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 84
    invoke-virtual {p0}, Lcom/reandroid/dex/sections/Section;->getCount()I

    move-result p0

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public abstract getDexClass(Lcom/reandroid/dex/key/TypeKey;)Lcom/reandroid/dex/model/DexClass;
.end method

.method public abstract getDexClasses(Ljava/util/function/Predicate;)Ljava/util/Iterator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/function/Predicate<",
            "-",
            "Lcom/reandroid/dex/key/TypeKey;",
            ">;)",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/model/DexClass;",
            ">;"
        }
    .end annotation
.end method

.method public abstract getDexClassesCloned(Ljava/util/function/Predicate;)Ljava/util/Iterator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/function/Predicate<",
            "-",
            "Lcom/reandroid/dex/key/TypeKey;",
            ">;)",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/model/DexClass;",
            ">;"
        }
    .end annotation
.end method

.method public abstract getExtendingClasses(Lcom/reandroid/dex/key/TypeKey;)Ljava/util/Iterator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/key/TypeKey;",
            ")",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/model/DexClass;",
            ">;"
        }
    .end annotation
.end method

.method public abstract getImplementClasses(Lcom/reandroid/dex/key/TypeKey;)Ljava/util/Iterator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/key/TypeKey;",
            ")",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/model/DexClass;",
            ">;"
        }
    .end annotation
.end method

.method public getItem(Lcom/reandroid/dex/sections/SectionType;I)Lcom/reandroid/dex/common/SectionItem;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Lcom/reandroid/dex/common/SectionItem;",
            ">(",
            "Lcom/reandroid/dex/sections/SectionType<",
            "TT;>;I)TT;"
        }
    .end annotation

    .line 59
    invoke-interface {p0, p1}, Lcom/reandroid/dex/model/DexClassModule;->getSection(Lcom/reandroid/dex/sections/SectionType;)Lcom/reandroid/dex/sections/Section;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 61
    invoke-virtual {p0, p2}, Lcom/reandroid/dex/sections/Section;->get(I)Lcom/reandroid/dex/common/SectionItem;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public getItem(Lcom/reandroid/dex/sections/SectionType;Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/common/SectionItem;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Lcom/reandroid/dex/common/SectionItem;",
            ">(",
            "Lcom/reandroid/dex/sections/SectionType<",
            "TT;>;",
            "Lcom/reandroid/dex/key/Key;",
            ")TT;"
        }
    .end annotation

    .line 67
    invoke-interface {p0, p1}, Lcom/reandroid/dex/model/DexClassModule;->getSection(Lcom/reandroid/dex/sections/SectionType;)Lcom/reandroid/dex/sections/Section;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 69
    invoke-virtual {p0, p2}, Lcom/reandroid/dex/sections/Section;->get(Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/common/SectionItem;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public getItems(Lcom/reandroid/dex/sections/SectionType;)Ljava/util/Iterator;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Lcom/reandroid/dex/common/SectionItem;",
            ">(",
            "Lcom/reandroid/dex/sections/SectionType<",
            "TT;>;)",
            "Ljava/util/Iterator<",
            "TT;>;"
        }
    .end annotation

    .line 75
    invoke-interface {p0, p1}, Lcom/reandroid/dex/model/DexClassModule;->getSection(Lcom/reandroid/dex/sections/SectionType;)Lcom/reandroid/dex/sections/Section;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 77
    invoke-virtual {p0}, Lcom/reandroid/dex/sections/Section;->iterator()Ljava/util/Iterator;

    move-result-object p0

    return-object p0

    .line 79
    :cond_0
    invoke-static {}, Lcom/reandroid/utils/collection/EmptyIterator;->of()Lcom/reandroid/utils/collection/EmptyIterator;

    move-result-object p0

    return-object p0
.end method

.method public abstract getMarkers()Ljava/util/Iterator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/sections/Marker;",
            ">;"
        }
    .end annotation
.end method

.method public abstract getOffset()I
.end method

.method public abstract getOrCreateClass(Lcom/reandroid/dex/key/TypeKey;)Lcom/reandroid/dex/model/DexClass;
.end method

.method public abstract getOrCreateSection(Lcom/reandroid/dex/sections/SectionType;)Lcom/reandroid/dex/sections/Section;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Lcom/reandroid/dex/common/SectionItem;",
            ">(",
            "Lcom/reandroid/dex/sections/SectionType<",
            "TT;>;)",
            "Lcom/reandroid/dex/sections/Section<",
            "TT;>;"
        }
    .end annotation
.end method

.method public abstract getSection(Lcom/reandroid/dex/sections/SectionType;)Lcom/reandroid/dex/sections/Section;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Lcom/reandroid/dex/common/SectionItem;",
            ">(",
            "Lcom/reandroid/dex/sections/SectionType<",
            "TT;>;)",
            "Lcom/reandroid/dex/sections/Section<",
            "TT;>;"
        }
    .end annotation
.end method

.method public getSectionInfo(Lcom/reandroid/dex/sections/SectionType;)Lcom/reandroid/dex/model/DexSectionInfo;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/sections/SectionType<",
            "*>;)",
            "Lcom/reandroid/dex/model/DexSectionInfo;"
        }
    .end annotation

    .line 95
    invoke-interface {p0}, Lcom/reandroid/dex/model/DexClassModule;->getSectionInfo()Ljava/util/Iterator;

    move-result-object p0

    .line 96
    :cond_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 97
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/dex/model/DexSectionInfo;

    .line 98
    invoke-virtual {v0}, Lcom/reandroid/dex/model/DexSectionInfo;->getSectionType()Lcom/reandroid/dex/sections/SectionType;

    move-result-object v1

    invoke-static {p1, v1}, Lcom/reandroid/utils/ObjectsUtil;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    return-object v0

    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method public abstract getSectionInfo()Ljava/util/Iterator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/model/DexSectionInfo;",
            ">;"
        }
    .end annotation
.end method

.method public getSections(Lcom/reandroid/dex/sections/SectionType;)Ljava/util/Iterator;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Lcom/reandroid/dex/common/SectionItem;",
            ">(",
            "Lcom/reandroid/dex/sections/SectionType<",
            "TT;>;)",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/sections/Section<",
            "TT;>;>;"
        }
    .end annotation

    .line 52
    invoke-interface {p0, p1}, Lcom/reandroid/dex/model/DexClassModule;->getSection(Lcom/reandroid/dex/sections/SectionType;)Lcom/reandroid/dex/sections/Section;

    move-result-object p0

    invoke-static {p0}, Lcom/reandroid/utils/collection/SingleIterator;->of(Ljava/lang/Object;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public getSuccessorClasses(Lcom/reandroid/dex/key/TypeKey;)Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/key/TypeKey;",
            ")",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/model/DexClass;",
            ">;"
        }
    .end annotation

    .line 46
    invoke-interface {p0, p1}, Lcom/reandroid/dex/model/DexClassModule;->getExtendingClasses(Lcom/reandroid/dex/key/TypeKey;)Ljava/util/Iterator;

    move-result-object v0

    .line 47
    invoke-interface {p0, p1}, Lcom/reandroid/dex/model/DexClassModule;->getImplementClasses(Lcom/reandroid/dex/key/TypeKey;)Ljava/util/Iterator;

    move-result-object p0

    .line 45
    invoke-static {v0, p0}, Lcom/reandroid/utils/collection/CombiningIterator;->two(Ljava/util/Iterator;Ljava/util/Iterator;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public abstract getVersion()I
.end method

.method public abstract isMultiLayoutEntry()Z
.end method

.method public abstract removeClasses(Ljava/util/function/Predicate;)Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/function/Predicate<",
            "-",
            "Lcom/reandroid/dex/model/DexClass;",
            ">;)Z"
        }
    .end annotation
.end method

.method public abstract removeEntries(Lcom/reandroid/dex/sections/SectionType;Ljava/util/function/Predicate;)Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T1:",
            "Lcom/reandroid/dex/common/SectionItem;",
            ">(",
            "Lcom/reandroid/dex/sections/SectionType<",
            "TT1;>;",
            "Ljava/util/function/Predicate<",
            "TT1;>;)Z"
        }
    .end annotation
.end method

.method public abstract removeEntriesWithKey(Lcom/reandroid/dex/sections/SectionType;Ljava/util/function/Predicate;)Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T1:",
            "Lcom/reandroid/dex/common/SectionItem;",
            ">(",
            "Lcom/reandroid/dex/sections/SectionType<",
            "TT1;>;",
            "Ljava/util/function/Predicate<",
            "-",
            "Lcom/reandroid/dex/key/Key;",
            ">;)Z"
        }
    .end annotation
.end method

.method public abstract removeEntry(Lcom/reandroid/dex/sections/SectionType;Lcom/reandroid/dex/key/Key;)Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T1:",
            "Lcom/reandroid/dex/common/SectionItem;",
            ">(",
            "Lcom/reandroid/dex/sections/SectionType<",
            "TT1;>;",
            "Lcom/reandroid/dex/key/Key;",
            ")Z"
        }
    .end annotation
.end method

.method public abstract setVersion(I)V
.end method

.method public abstract shrink()I
.end method

.method public abstract sort()Z
.end method
