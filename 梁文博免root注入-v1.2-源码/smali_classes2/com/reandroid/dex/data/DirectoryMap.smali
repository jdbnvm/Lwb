.class public Lcom/reandroid/dex/data/DirectoryMap;
.super Lcom/reandroid/arsc/container/CountedBlockList;

# interfaces
.implements Ljava/lang/Iterable;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<DEFINITION::",
        "Lcom/reandroid/dex/common/DefIndex;",
        "VA",
        "LUE:Lcom/reandroid/dex/data/AnnotationsList<",
        "*>;>",
        "Lcom/reandroid/arsc/container/CountedBlockList<",
        "Lcom/reandroid/dex/data/DirectoryEntry<",
        "TDEFINITION;TVA",
        "LUE;",
        ">;>;",
        "Ljava/lang/Iterable<",
        "Lcom/reandroid/dex/data/DirectoryEntry<",
        "TDEFINITION;TVA",
        "LUE;",
        ">;>;"
    }
.end annotation


# direct methods
.method public constructor <init>(Lcom/reandroid/arsc/item/IntegerReference;Lcom/reandroid/arsc/base/Creator;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/arsc/item/IntegerReference;",
            "Lcom/reandroid/arsc/base/Creator<",
            "Lcom/reandroid/dex/data/DirectoryEntry<",
            "TDEFINITION;TVA",
            "LUE;",
            ">;>;)V"
        }
    .end annotation

    invoke-direct {p0, p2, p1}, Lcom/reandroid/arsc/container/CountedBlockList;-><init>(Lcom/reandroid/arsc/base/Creator;Lcom/reandroid/arsc/item/IntegerReference;)V

    return-void
.end method

.method private getOrCreateSingleEntry(Lcom/reandroid/dex/common/DefIndex;)Lcom/reandroid/dex/data/DirectoryEntry;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TDEFINITION;)",
            "Lcom/reandroid/dex/data/DirectoryEntry<",
            "TDEFINITION;TVA",
            "LUE;",
            ">;"
        }
    .end annotation

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/data/DirectoryMap;->getEntries(Lcom/reandroid/dex/common/DefIndex;)Ljava/util/Iterator;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-nez v1, :cond_0

    invoke-virtual {p0}, Lcom/reandroid/dex/data/DirectoryMap;->createNext()Lcom/reandroid/arsc/base/Block;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/data/DirectoryEntry;

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/data/DirectoryEntry;->setDefinition(Lcom/reandroid/dex/common/DefIndex;)V

    return-object p0

    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/reandroid/dex/data/DirectoryEntry;

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/reandroid/arsc/base/Block;

    invoke-virtual {p0, v1}, Lcom/reandroid/dex/data/DirectoryMap;->remove(Lcom/reandroid/arsc/base/Block;)Z

    goto :goto_0

    :cond_1
    return-object p1
.end method

.method private getOrCreateSingleEntry(Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/data/DirectoryEntry;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/key/Key;",
            ")",
            "Lcom/reandroid/dex/data/DirectoryEntry<",
            "TDEFINITION;TVA",
            "LUE;",
            ">;"
        }
    .end annotation

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/data/DirectoryMap;->getEntries(Lcom/reandroid/dex/key/Key;)Ljava/util/Iterator;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-nez v1, :cond_0

    invoke-virtual {p0}, Lcom/reandroid/dex/data/DirectoryMap;->createNext()Lcom/reandroid/arsc/base/Block;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/data/DirectoryEntry;

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/data/DirectoryEntry;->setDefinitionKey(Lcom/reandroid/dex/key/Key;)V

    return-object p0

    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/reandroid/dex/data/DirectoryEntry;

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/reandroid/arsc/base/Block;

    invoke-virtual {p0, v1}, Lcom/reandroid/dex/data/DirectoryMap;->remove(Lcom/reandroid/arsc/base/Block;)Z

    goto :goto_0

    :cond_1
    return-object p1
.end method

.method static synthetic lambda$getEntries$3(ILcom/reandroid/dex/data/DirectoryEntry;)Z
    .locals 0

    invoke-virtual {p1, p0}, Lcom/reandroid/dex/data/DirectoryEntry;->equalsDefIndex(I)Z

    move-result p0

    return p0
.end method

.method static synthetic lambda$getEntries$4(Lcom/reandroid/dex/common/DefIndex;Lcom/reandroid/dex/data/DirectoryEntry;)Z
    .locals 0

    invoke-virtual {p1, p0}, Lcom/reandroid/dex/data/DirectoryEntry;->equalsDefIndex(Lcom/reandroid/dex/common/DefIndex;)Z

    move-result p0

    return p0
.end method

.method static synthetic lambda$getEntries$5(Lcom/reandroid/dex/key/Key;Lcom/reandroid/dex/data/DirectoryEntry;)Z
    .locals 0

    invoke-virtual {p1, p0}, Lcom/reandroid/dex/data/DirectoryEntry;->matchesDefinition(Lcom/reandroid/dex/key/Key;)Z

    move-result p0

    return p0
.end method

.method static synthetic lambda$remove$1(Lcom/reandroid/dex/common/DefIndex;Lcom/reandroid/dex/data/DirectoryEntry;)Z
    .locals 0

    invoke-virtual {p1, p0}, Lcom/reandroid/dex/data/DirectoryEntry;->equalsDefIndex(Lcom/reandroid/dex/common/DefIndex;)Z

    move-result p0

    return p0
.end method

.method static synthetic lambda$remove$2(Lcom/reandroid/dex/common/DefIndex;Ljava/util/function/Predicate;Lcom/reandroid/dex/data/DirectoryEntry;)Z
    .locals 0

    invoke-virtual {p2, p0}, Lcom/reandroid/dex/data/DirectoryEntry;->equalsDefIndex(Lcom/reandroid/dex/common/DefIndex;)Z

    move-result p0

    if-eqz p0, :cond_0

    invoke-virtual {p2}, Lcom/reandroid/dex/data/DirectoryEntry;->getValue()Lcom/reandroid/dex/data/AnnotationsList;

    move-result-object p0

    invoke-interface {p1, p0}, Ljava/util/function/Predicate;->test(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method static synthetic lambda$removeWithDefinitionKey$0(Lcom/reandroid/dex/key/Key;Lcom/reandroid/dex/data/DirectoryEntry;)Z
    .locals 0

    invoke-virtual {p1, p0}, Lcom/reandroid/dex/data/DirectoryEntry;->matchesDefinition(Lcom/reandroid/dex/key/Key;)Z

    move-result p0

    return p0
.end method


# virtual methods
.method public add(Lcom/reandroid/dex/common/DefIndex;Lcom/reandroid/dex/data/AnnotationsList;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TDEFINITION;TVA",
            "LUE;",
            ")V"
        }
    .end annotation

    invoke-virtual {p0, p1, p2}, Lcom/reandroid/dex/data/DirectoryMap;->contains(Lcom/reandroid/dex/common/DefIndex;Lcom/reandroid/dex/data/AnnotationsList;)Z

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {p0}, Lcom/reandroid/dex/data/DirectoryMap;->createNext()Lcom/reandroid/arsc/base/Block;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/data/DirectoryEntry;

    invoke-virtual {p0, p1, p2}, Lcom/reandroid/dex/data/DirectoryEntry;->set(Lcom/reandroid/dex/common/DefIndex;Lcom/reandroid/dex/data/AnnotationsList;)V

    :cond_0
    return-void
.end method

.method public add(Lcom/reandroid/dex/common/DefIndex;Lcom/reandroid/dex/key/Key;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TDEFINITION;",
            "Lcom/reandroid/dex/key/Key;",
            ")V"
        }
    .end annotation

    invoke-virtual {p0, p1, p2}, Lcom/reandroid/dex/data/DirectoryMap;->contains(Lcom/reandroid/dex/common/DefIndex;Lcom/reandroid/dex/key/Key;)Z

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {p0}, Lcom/reandroid/dex/data/DirectoryMap;->createNext()Lcom/reandroid/arsc/base/Block;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/data/DirectoryEntry;

    invoke-virtual {p0, p1, p2}, Lcom/reandroid/dex/data/DirectoryEntry;->set(Lcom/reandroid/dex/common/DefIndex;Lcom/reandroid/dex/key/Key;)V

    :cond_0
    return-void
.end method

.method public contains(Lcom/reandroid/dex/common/DefIndex;)Z
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TDEFINITION;)Z"
        }
    .end annotation

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/data/DirectoryMap;->getEntries(Lcom/reandroid/dex/common/DefIndex;)Ljava/util/Iterator;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p0

    return p0
.end method

.method public contains(Lcom/reandroid/dex/common/DefIndex;Lcom/reandroid/dex/data/AnnotationsList;)Z
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TDEFINITION;TVA",
            "LUE;",
            ")Z"
        }
    .end annotation

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/data/DirectoryMap;->getEntries(Lcom/reandroid/dex/common/DefIndex;)Ljava/util/Iterator;

    move-result-object p0

    :cond_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/reandroid/dex/data/DirectoryEntry;

    invoke-virtual {p1, p2}, Lcom/reandroid/dex/data/DirectoryEntry;->equalsValue(Lcom/reandroid/dex/data/AnnotationsList;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_1
    const/4 p0, 0x0

    return p0
.end method

.method public contains(Lcom/reandroid/dex/common/DefIndex;Lcom/reandroid/dex/key/Key;)Z
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TDEFINITION;",
            "Lcom/reandroid/dex/key/Key;",
            ")Z"
        }
    .end annotation

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/data/DirectoryMap;->getEntries(Lcom/reandroid/dex/common/DefIndex;)Ljava/util/Iterator;

    move-result-object p0

    :cond_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/reandroid/dex/data/DirectoryEntry;

    invoke-virtual {p1, p2}, Lcom/reandroid/dex/data/DirectoryEntry;->matchesValue(Lcom/reandroid/dex/key/Key;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_1
    const/4 p0, 0x0

    return p0
.end method

.method public contains(Lcom/reandroid/dex/key/Key;Lcom/reandroid/dex/key/Key;)Z
    .locals 0

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/data/DirectoryMap;->getEntries(Lcom/reandroid/dex/key/Key;)Ljava/util/Iterator;

    move-result-object p0

    :cond_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/reandroid/dex/data/DirectoryEntry;

    invoke-virtual {p1, p2}, Lcom/reandroid/dex/data/DirectoryEntry;->matchesValue(Lcom/reandroid/dex/key/Key;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_1
    const/4 p0, 0x0

    return p0
.end method

.method public countBytes()I
    .locals 0

    invoke-virtual {p0}, Lcom/reandroid/dex/data/DirectoryMap;->getCount()I

    move-result p0

    shl-int/lit8 p0, p0, 0x3

    return p0
.end method

.method public editInternal()V
    .locals 3

    invoke-virtual {p0}, Lcom/reandroid/dex/data/DirectoryMap;->size()I

    move-result v0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_0

    invoke-virtual {p0, v1}, Lcom/reandroid/dex/data/DirectoryMap;->get(I)Lcom/reandroid/arsc/base/Block;

    move-result-object v2

    check-cast v2, Lcom/reandroid/dex/data/DirectoryEntry;

    invoke-virtual {v2}, Lcom/reandroid/dex/data/DirectoryEntry;->editInternal()V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public getEntries(I)Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/data/DirectoryEntry<",
            "TDEFINITION;TVA",
            "LUE;",
            ">;>;"
        }
    .end annotation

    invoke-virtual {p0}, Lcom/reandroid/dex/data/DirectoryMap;->iterator()Ljava/util/Iterator;

    move-result-object p0

    new-instance v0, Lcom/reandroid/dex/data/DirectoryMap$$ExternalSyntheticLambda7;

    invoke-direct {v0, p1}, Lcom/reandroid/dex/data/DirectoryMap$$ExternalSyntheticLambda7;-><init>(I)V

    invoke-static {p0, v0}, Lcom/reandroid/utils/collection/FilterIterator;->of(Ljava/util/Iterator;Ljava/util/function/Predicate;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public getEntries(Lcom/reandroid/dex/common/DefIndex;)Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TDEFINITION;)",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/data/DirectoryEntry<",
            "TDEFINITION;TVA",
            "LUE;",
            ">;>;"
        }
    .end annotation

    invoke-virtual {p0}, Lcom/reandroid/dex/data/DirectoryMap;->iterator()Ljava/util/Iterator;

    move-result-object p0

    new-instance v0, Lcom/reandroid/dex/data/DirectoryMap$$ExternalSyntheticLambda0;

    invoke-direct {v0, p1}, Lcom/reandroid/dex/data/DirectoryMap$$ExternalSyntheticLambda0;-><init>(Lcom/reandroid/dex/common/DefIndex;)V

    invoke-static {p0, v0}, Lcom/reandroid/utils/collection/FilterIterator;->of(Ljava/util/Iterator;Ljava/util/function/Predicate;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public getEntries(Lcom/reandroid/dex/key/Key;)Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/key/Key;",
            ")",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/data/DirectoryEntry<",
            "TDEFINITION;TVA",
            "LUE;",
            ">;>;"
        }
    .end annotation

    invoke-virtual {p0}, Lcom/reandroid/dex/data/DirectoryMap;->iterator()Ljava/util/Iterator;

    move-result-object p0

    new-instance v0, Lcom/reandroid/dex/data/DirectoryMap$$ExternalSyntheticLambda6;

    invoke-direct {v0, p1}, Lcom/reandroid/dex/data/DirectoryMap$$ExternalSyntheticLambda6;-><init>(Lcom/reandroid/dex/key/Key;)V

    invoke-static {p0, v0}, Lcom/reandroid/utils/collection/FilterIterator;->of(Ljava/util/Iterator;Ljava/util/function/Predicate;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public getValueKeys(Lcom/reandroid/dex/common/DefIndex;)Ljava/util/Iterator;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TDEFINITION;)",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/key/AnnotationsKey<",
            "*>;>;"
        }
    .end annotation

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/data/DirectoryMap;->getEntries(Lcom/reandroid/dex/common/DefIndex;)Ljava/util/Iterator;

    move-result-object p0

    new-instance p1, Lcom/reandroid/dex/data/DirectoryMap$$ExternalSyntheticLambda5;

    invoke-direct {p1}, Lcom/reandroid/dex/data/DirectoryMap$$ExternalSyntheticLambda5;-><init>()V

    invoke-static {p0, p1}, Lcom/reandroid/utils/collection/ComputeIterator;->of(Ljava/util/Iterator;Ljava/util/function/Function;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public getValues()Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "TVA",
            "LUE;",
            ">;"
        }
    .end annotation

    invoke-virtual {p0}, Lcom/reandroid/dex/data/DirectoryMap;->iterator()Ljava/util/Iterator;

    move-result-object p0

    new-instance v0, Lcom/reandroid/dex/data/DirectoryMap$$ExternalSyntheticLambda1;

    invoke-direct {v0}, Lcom/reandroid/dex/data/DirectoryMap$$ExternalSyntheticLambda1;-><init>()V

    invoke-static {p0, v0}, Lcom/reandroid/utils/collection/ComputeIterator;->of(Ljava/util/Iterator;Ljava/util/function/Function;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public getValues(I)Ljava/util/Iterator;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Ljava/util/Iterator<",
            "TVA",
            "LUE;",
            ">;"
        }
    .end annotation

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/data/DirectoryMap;->getEntries(I)Ljava/util/Iterator;

    move-result-object p0

    new-instance p1, Lcom/reandroid/dex/data/DirectoryMap$$ExternalSyntheticLambda1;

    invoke-direct {p1}, Lcom/reandroid/dex/data/DirectoryMap$$ExternalSyntheticLambda1;-><init>()V

    invoke-static {p0, p1}, Lcom/reandroid/utils/collection/ComputeIterator;->of(Ljava/util/Iterator;Ljava/util/function/Function;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public getValues(Lcom/reandroid/dex/common/DefIndex;)Ljava/util/Iterator;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TDEFINITION;)",
            "Ljava/util/Iterator<",
            "TVA",
            "LUE;",
            ">;"
        }
    .end annotation

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/data/DirectoryMap;->getEntries(Lcom/reandroid/dex/common/DefIndex;)Ljava/util/Iterator;

    move-result-object p0

    new-instance p1, Lcom/reandroid/dex/data/DirectoryMap$$ExternalSyntheticLambda1;

    invoke-direct {p1}, Lcom/reandroid/dex/data/DirectoryMap$$ExternalSyntheticLambda1;-><init>()V

    invoke-static {p0, p1}, Lcom/reandroid/utils/collection/ComputeIterator;->of(Ljava/util/Iterator;Ljava/util/function/Function;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public isEmpty()Z
    .locals 0

    invoke-virtual {p0}, Lcom/reandroid/dex/data/DirectoryMap;->size()I

    move-result p0

    if-nez p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public link(Lcom/reandroid/dex/common/DefIndex;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TDEFINITION;)V"
        }
    .end annotation

    invoke-virtual {p0}, Lcom/reandroid/dex/data/DirectoryMap;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/dex/data/DirectoryEntry;

    invoke-virtual {v0, p1}, Lcom/reandroid/dex/data/DirectoryEntry;->link(Lcom/reandroid/dex/common/DefIndex;)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public merge(Lcom/reandroid/dex/data/DirectoryMap;)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/data/DirectoryMap<",
            "TDEFINITION;TVA",
            "LUE;",
            ">;)V"
        }
    .end annotation

    if-eq p1, p0, :cond_0

    invoke-virtual {p1}, Lcom/reandroid/dex/data/DirectoryMap;->size()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/data/DirectoryMap;->ensureCapacity(I)V

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_0

    invoke-virtual {p1, v1}, Lcom/reandroid/dex/data/DirectoryMap;->get(I)Lcom/reandroid/arsc/base/Block;

    move-result-object v2

    check-cast v2, Lcom/reandroid/dex/data/DirectoryEntry;

    invoke-virtual {p0}, Lcom/reandroid/dex/data/DirectoryMap;->createNext()Lcom/reandroid/arsc/base/Block;

    move-result-object v3

    check-cast v3, Lcom/reandroid/dex/data/DirectoryEntry;

    invoke-virtual {v3, v2}, Lcom/reandroid/dex/data/DirectoryEntry;->merge(Lcom/reandroid/dex/data/DirectoryEntry;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public put(Lcom/reandroid/dex/common/DefIndex;Lcom/reandroid/dex/key/Key;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TDEFINITION;",
            "Lcom/reandroid/dex/key/Key;",
            ")V"
        }
    .end annotation

    if-nez p2, :cond_0

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/data/DirectoryMap;->remove(Lcom/reandroid/dex/common/DefIndex;)V

    return-void

    :cond_0
    invoke-direct {p0, p1}, Lcom/reandroid/dex/data/DirectoryMap;->getOrCreateSingleEntry(Lcom/reandroid/dex/common/DefIndex;)Lcom/reandroid/dex/data/DirectoryEntry;

    move-result-object p0

    invoke-virtual {p0, p2}, Lcom/reandroid/dex/data/DirectoryEntry;->setValue(Lcom/reandroid/dex/key/Key;)V

    return-void
.end method

.method public put(Lcom/reandroid/dex/key/Key;Lcom/reandroid/dex/key/Key;)V
    .locals 0

    if-nez p2, :cond_0

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/data/DirectoryMap;->removeWithDefinitionKey(Lcom/reandroid/dex/key/Key;)V

    return-void

    :cond_0
    invoke-direct {p0, p1}, Lcom/reandroid/dex/data/DirectoryMap;->getOrCreateSingleEntry(Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/data/DirectoryEntry;

    move-result-object p0

    invoke-virtual {p0, p2}, Lcom/reandroid/dex/data/DirectoryEntry;->setValue(Lcom/reandroid/dex/key/Key;)V

    return-void
.end method

.method public remove(Lcom/reandroid/dex/common/DefIndex;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TDEFINITION;)V"
        }
    .end annotation

    new-instance v0, Lcom/reandroid/dex/data/DirectoryMap$$ExternalSyntheticLambda4;

    invoke-direct {v0, p1}, Lcom/reandroid/dex/data/DirectoryMap$$ExternalSyntheticLambda4;-><init>(Lcom/reandroid/dex/common/DefIndex;)V

    invoke-super {p0, v0}, Lcom/reandroid/arsc/container/CountedBlockList;->removeIf(Ljava/util/function/Predicate;)Z

    return-void
.end method

.method public remove(Lcom/reandroid/dex/common/DefIndex;Ljava/util/function/Predicate;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TDEFINITION;",
            "Ljava/util/function/Predicate<",
            "TVA",
            "LUE;",
            ">;)V"
        }
    .end annotation

    new-instance v0, Lcom/reandroid/dex/data/DirectoryMap$$ExternalSyntheticLambda3;

    invoke-direct {v0, p1, p2}, Lcom/reandroid/dex/data/DirectoryMap$$ExternalSyntheticLambda3;-><init>(Lcom/reandroid/dex/common/DefIndex;Ljava/util/function/Predicate;)V

    invoke-super {p0, v0}, Lcom/reandroid/arsc/container/CountedBlockList;->removeIf(Ljava/util/function/Predicate;)Z

    return-void
.end method

.method public removeWithDefinitionKey(Lcom/reandroid/dex/key/Key;)V
    .locals 1

    new-instance v0, Lcom/reandroid/dex/data/DirectoryMap$$ExternalSyntheticLambda2;

    invoke-direct {v0, p1}, Lcom/reandroid/dex/data/DirectoryMap$$ExternalSyntheticLambda2;-><init>(Lcom/reandroid/dex/key/Key;)V

    invoke-super {p0, v0}, Lcom/reandroid/arsc/container/CountedBlockList;->removeIf(Ljava/util/function/Predicate;)Z

    return-void
.end method

.method public sort()Z
    .locals 1

    invoke-static {}, Lcom/reandroid/utils/CompareUtil;->getComparableComparator()Ljava/util/Comparator;

    move-result-object v0

    invoke-super {p0, v0}, Lcom/reandroid/arsc/container/CountedBlockList;->sort(Ljava/util/Comparator;)Z

    move-result p0

    return p0
.end method
