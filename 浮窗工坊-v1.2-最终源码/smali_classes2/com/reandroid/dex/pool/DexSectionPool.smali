.class public Lcom/reandroid/dex/pool/DexSectionPool;
.super Lcom/reandroid/utils/collection/MultiMap;
.source "DexSectionPool.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Lcom/reandroid/dex/common/SectionItem;",
        ">",
        "Lcom/reandroid/utils/collection/MultiMap<",
        "Lcom/reandroid/dex/key/Key;",
        "TT;>;"
    }
.end annotation


# instance fields
.field private keyItems:Z

.field private keyItemsChecked:Z

.field private keyItemsCreate:Z

.field private final section:Lcom/reandroid/dex/sections/Section;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/sections/Section<",
            "TT;>;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lcom/reandroid/dex/sections/Section;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/sections/Section<",
            "TT;>;)V"
        }
    .end annotation

    .line 38
    invoke-direct {p0}, Lcom/reandroid/utils/collection/MultiMap;-><init>()V

    .line 39
    iput-object p1, p0, Lcom/reandroid/dex/pool/DexSectionPool;->section:Lcom/reandroid/dex/sections/Section;

    return-void
.end method

.method private isKeyItems()Z
    .locals 2

    .line 110
    iget-boolean v0, p0, Lcom/reandroid/dex/pool/DexSectionPool;->keyItemsChecked:Z

    if-eqz v0, :cond_0

    .line 111
    iget-boolean p0, p0, Lcom/reandroid/dex/pool/DexSectionPool;->keyItems:Z

    return p0

    .line 113
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/dex/pool/DexSectionPool;->getSectionType()Lcom/reandroid/dex/sections/SectionType;

    move-result-object v0

    invoke-virtual {v0}, Lcom/reandroid/dex/sections/SectionType;->isIdSection()Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_1

    .line 114
    iput-boolean v1, p0, Lcom/reandroid/dex/pool/DexSectionPool;->keyItemsChecked:Z

    .line 115
    iput-boolean v1, p0, Lcom/reandroid/dex/pool/DexSectionPool;->keyItems:Z

    .line 116
    iput-boolean v1, p0, Lcom/reandroid/dex/pool/DexSectionPool;->keyItemsCreate:Z

    return v1

    .line 119
    :cond_1
    invoke-virtual {p0}, Lcom/reandroid/dex/pool/DexSectionPool;->getSectionType()Lcom/reandroid/dex/sections/SectionType;

    move-result-object v0

    invoke-virtual {v0}, Lcom/reandroid/dex/sections/SectionType;->getCreator()Lcom/reandroid/arsc/base/Creator;

    move-result-object v0

    invoke-interface {v0}, Lcom/reandroid/arsc/base/Creator;->newInstance()Lcom/reandroid/arsc/base/Block;

    move-result-object v0

    check-cast v0, Lcom/reandroid/dex/common/SectionItem;

    .line 120
    iput-boolean v1, p0, Lcom/reandroid/dex/pool/DexSectionPool;->keyItemsChecked:Z

    .line 121
    instance-of v1, v0, Lcom/reandroid/dex/key/KeyItem;

    iput-boolean v1, p0, Lcom/reandroid/dex/pool/DexSectionPool;->keyItems:Z

    .line 122
    instance-of v0, v0, Lcom/reandroid/dex/key/KeyReference;

    iput-boolean v0, p0, Lcom/reandroid/dex/pool/DexSectionPool;->keyItemsCreate:Z

    return v1
.end method

.method static synthetic lambda$clearDuplicates$0(Lcom/reandroid/dex/common/SectionItem;Lcom/reandroid/dex/common/SectionItem;)I
    .locals 2

    .line 85
    invoke-virtual {p0}, Lcom/reandroid/dex/common/SectionItem;->isRemoved()Z

    move-result v0

    invoke-virtual {p1}, Lcom/reandroid/dex/common/SectionItem;->isRemoved()Z

    move-result v1

    invoke-static {v0, v1}, Lcom/reandroid/utils/CompareUtil;->compare(ZZ)I

    move-result v0

    if-nez v0, :cond_0

    .line 86
    invoke-virtual {p0}, Lcom/reandroid/dex/common/SectionItem;->isRemoved()Z

    move-result v1

    if-nez v1, :cond_0

    .line 89
    invoke-virtual {p0}, Lcom/reandroid/dex/common/SectionItem;->getKey()Lcom/reandroid/dex/key/Key;

    move-result-object p0

    invoke-virtual {p1}, Lcom/reandroid/dex/common/SectionItem;->getKey()Lcom/reandroid/dex/key/Key;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/reandroid/utils/CompareUtil;->compare(Ljava/lang/Comparable;Ljava/lang/Comparable;)I

    move-result p0

    return p0

    :cond_0
    return v0
.end method

.method static synthetic lambda$clearDuplicates$1(Lcom/reandroid/utils/collection/ArrayCollection;Ljava/util/List;)V
    .locals 3

    const/4 v0, 0x0

    .line 94
    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/dex/common/SectionItem;

    const/4 v1, 0x1

    .line 95
    :goto_0
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_0

    .line 96
    invoke-interface {p1, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/reandroid/dex/common/SectionItem;

    .line 97
    invoke-virtual {v2, v0}, Lcom/reandroid/dex/common/SectionItem;->setReplace(Lcom/reandroid/dex/common/SectionItem;)V

    .line 98
    invoke-virtual {p0, v2}, Lcom/reandroid/utils/collection/ArrayCollection;->add(Ljava/lang/Object;)Z

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method


# virtual methods
.method public clearDuplicates()I
    .locals 3

    .line 80
    invoke-virtual {p0}, Lcom/reandroid/dex/pool/DexSectionPool;->size()I

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/reandroid/dex/pool/DexSectionPool;->size()I

    move-result v0

    invoke-virtual {p0}, Lcom/reandroid/dex/pool/DexSectionPool;->getSection()Lcom/reandroid/dex/sections/Section;

    move-result-object v1

    invoke-virtual {v1}, Lcom/reandroid/dex/sections/Section;->getCount()I

    move-result v1

    if-eq v0, v1, :cond_0

    .line 83
    new-instance v0, Lcom/reandroid/utils/collection/ArrayCollection;

    invoke-direct {v0}, Lcom/reandroid/utils/collection/ArrayCollection;-><init>()V

    .line 84
    new-instance v1, Lcom/reandroid/dex/pool/DexSectionPool$$ExternalSyntheticLambda0;

    invoke-direct {v1}, Lcom/reandroid/dex/pool/DexSectionPool$$ExternalSyntheticLambda0;-><init>()V

    .line 92
    new-instance v2, Lcom/reandroid/dex/pool/DexSectionPool$$ExternalSyntheticLambda1;

    invoke-direct {v2, v0}, Lcom/reandroid/dex/pool/DexSectionPool$$ExternalSyntheticLambda1;-><init>(Lcom/reandroid/utils/collection/ArrayCollection;)V

    invoke-virtual {p0, v1, v2}, Lcom/reandroid/dex/pool/DexSectionPool;->findDuplicates(Ljava/util/Comparator;Ljava/util/function/Consumer;)V

    .line 101
    invoke-virtual {p0}, Lcom/reandroid/dex/pool/DexSectionPool;->getSection()Lcom/reandroid/dex/sections/Section;

    move-result-object p0

    .line 102
    invoke-virtual {p0}, Lcom/reandroid/dex/sections/Section;->getItemArray()Lcom/reandroid/dex/sections/SectionArray;

    move-result-object p0

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/sections/SectionArray;->removeAll(Ljava/util/Collection;)Z

    .line 103
    invoke-virtual {v0}, Lcom/reandroid/utils/collection/ArrayCollection;->size()I

    move-result p0

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public contains(Lcom/reandroid/dex/key/Key;)Z
    .locals 0

    .line 62
    invoke-super {p0, p1}, Lcom/reandroid/utils/collection/MultiMap;->containsKey(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method createNext(Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/common/SectionItem;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/key/Key;",
            ")TT;"
        }
    .end annotation

    .line 72
    invoke-virtual {p0}, Lcom/reandroid/dex/pool/DexSectionPool;->getSection()Lcom/reandroid/dex/sections/Section;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/sections/Section;->createItem()Lcom/reandroid/dex/common/SectionItem;

    move-result-object p0

    .line 73
    move-object v0, p0

    check-cast v0, Lcom/reandroid/dex/key/KeyReference;

    invoke-interface {v0, p1}, Lcom/reandroid/dex/key/KeyReference;->setKey(Lcom/reandroid/dex/key/Key;)V

    return-object p0
.end method

.method public getOrCreate(Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/common/SectionItem;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/key/Key;",
            ")TT;"
        }
    .end annotation

    if-eqz p1, :cond_1

    .line 43
    invoke-virtual {p0}, Lcom/reandroid/dex/pool/DexSectionPool;->isKeyItemsCreate()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 46
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/pool/DexSectionPool;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/dex/common/SectionItem;

    if-nez v0, :cond_0

    .line 48
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/pool/DexSectionPool;->createNext(Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/common/SectionItem;

    move-result-object p1

    .line 49
    invoke-virtual {p1}, Lcom/reandroid/dex/common/SectionItem;->getKey()Lcom/reandroid/dex/key/Key;

    move-result-object v0

    invoke-virtual {p0, v0, p1}, Lcom/reandroid/dex/pool/DexSectionPool;->put(Ljava/lang/Object;Ljava/lang/Object;)V

    return-object p1

    :cond_0
    return-object v0

    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method getSection()Lcom/reandroid/dex/sections/Section;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/reandroid/dex/sections/Section<",
            "TT;>;"
        }
    .end annotation

    .line 77
    iget-object p0, p0, Lcom/reandroid/dex/pool/DexSectionPool;->section:Lcom/reandroid/dex/sections/Section;

    return-object p0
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

    .line 54
    invoke-virtual {p0}, Lcom/reandroid/dex/pool/DexSectionPool;->getSection()Lcom/reandroid/dex/sections/Section;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/sections/Section;->getSectionType()Lcom/reandroid/dex/sections/SectionType;

    move-result-object p0

    return-object p0
.end method

.method isKeyItemsCreate()Z
    .locals 0

    .line 106
    invoke-direct {p0}, Lcom/reandroid/dex/pool/DexSectionPool;->isKeyItems()Z

    .line 107
    iget-boolean p0, p0, Lcom/reandroid/dex/pool/DexSectionPool;->keyItemsCreate:Z

    return p0
.end method

.method public load()V
    .locals 2

    .line 65
    invoke-direct {p0}, Lcom/reandroid/dex/pool/DexSectionPool;->isKeyItems()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 68
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/dex/pool/DexSectionPool;->getSection()Lcom/reandroid/dex/sections/Section;

    move-result-object v0

    .line 69
    new-instance v1, Lcom/reandroid/dex/pool/DexSectionPool$$ExternalSyntheticLambda2;

    invoke-direct {v1}, Lcom/reandroid/dex/pool/DexSectionPool$$ExternalSyntheticLambda2;-><init>()V

    invoke-virtual {v0}, Lcom/reandroid/dex/sections/Section;->iterator()Ljava/util/Iterator;

    move-result-object v0

    invoke-virtual {p0, v1, v0}, Lcom/reandroid/dex/pool/DexSectionPool;->putAll(Ljava/util/function/Function;Ljava/util/Iterator;)V

    return-void
.end method

.method public remove(Lcom/reandroid/dex/common/SectionItem;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)V"
        }
    .end annotation

    if-eqz p1, :cond_0

    .line 58
    invoke-virtual {p1}, Lcom/reandroid/dex/common/SectionItem;->getKey()Lcom/reandroid/dex/key/Key;

    move-result-object v0

    invoke-super {p0, v0, p1}, Lcom/reandroid/utils/collection/MultiMap;->remove(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_0
    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 127
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lcom/reandroid/dex/pool/DexSectionPool;->getSectionType()Lcom/reandroid/dex/sections/SectionType;

    move-result-object v1

    invoke-virtual {v1}, Lcom/reandroid/dex/sections/SectionType;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "-Pool = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Lcom/reandroid/dex/pool/DexSectionPool;->size()I

    move-result p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
