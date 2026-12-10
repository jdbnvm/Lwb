.class public Lcom/reandroid/dex/refactor/RenameMethods;
.super Lcom/reandroid/dex/refactor/Rename;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/reandroid/dex/refactor/Rename<",
        "Lcom/reandroid/dex/key/MethodKey;",
        ">;"
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Lcom/reandroid/dex/refactor/Rename;-><init>()V

    return-void
.end method

.method private applyToAnnotations(Lcom/reandroid/dex/model/DexClassRepository;Ljava/util/List;)I
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/model/DexClassRepository;",
            "Ljava/util/List<",
            "Lcom/reandroid/dex/key/KeyPair<",
            "Lcom/reandroid/dex/key/MethodKey;",
            "Lcom/reandroid/dex/key/MethodKey;",
            ">;>;)I"
        }
    .end annotation

    invoke-direct {p0, p2}, Lcom/reandroid/dex/refactor/RenameMethods;->mapDeclaring(Ljava/util/List;)Ljava/util/Map;

    move-result-object p2

    sget-object v0, Lcom/reandroid/dex/sections/SectionType;->ANNOTATION_ITEM:Lcom/reandroid/dex/sections/SectionType;

    invoke-interface {p1, v0}, Lcom/reandroid/dex/model/DexClassRepository;->getItems(Lcom/reandroid/dex/sections/SectionType;)Ljava/util/Iterator;

    move-result-object p1

    const/4 v0, 0x0

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/reandroid/dex/data/AnnotationItem;

    invoke-direct {p0, p2, v1}, Lcom/reandroid/dex/refactor/RenameMethods;->renameAnnotation(Ljava/util/Map;Lcom/reandroid/dex/data/AnnotationItem;)I

    move-result v1

    add-int/2addr v0, v1

    goto :goto_0

    :cond_0
    return v0
.end method

.method private applyToMethodIds(Lcom/reandroid/dex/model/DexClassRepository;Ljava/util/List;)I
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/model/DexClassRepository;",
            "Ljava/util/List<",
            "Lcom/reandroid/dex/key/KeyPair<",
            "Lcom/reandroid/dex/key/MethodKey;",
            "Lcom/reandroid/dex/key/MethodKey;",
            ">;>;)I"
        }
    .end annotation

    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    const/4 p2, 0x0

    :cond_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/dex/key/KeyPair;

    invoke-virtual {v0}, Lcom/reandroid/dex/key/KeyPair;->getFirst()Lcom/reandroid/dex/key/Key;

    move-result-object v1

    check-cast v1, Lcom/reandroid/dex/key/MethodKey;

    invoke-virtual {v0}, Lcom/reandroid/dex/key/KeyPair;->getSecond()Lcom/reandroid/dex/key/Key;

    move-result-object v0

    check-cast v0, Lcom/reandroid/dex/key/MethodKey;

    sget-object v2, Lcom/reandroid/dex/sections/SectionType;->METHOD_ID:Lcom/reandroid/dex/sections/SectionType;

    invoke-interface {p1, v2, v1}, Lcom/reandroid/dex/model/DexClassRepository;->getItems(Lcom/reandroid/dex/sections/SectionType;Lcom/reandroid/dex/key/Key;)Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/reandroid/dex/id/MethodId;

    invoke-virtual {v2, v0}, Lcom/reandroid/dex/id/MethodId;->setKey(Lcom/reandroid/dex/key/MethodKey;)V

    add-int/lit8 p2, p2, 0x1

    goto :goto_0

    :cond_1
    return p2
.end method

.method private mapDeclaring(Ljava/util/List;)Ljava/util/Map;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/reandroid/dex/key/KeyPair<",
            "Lcom/reandroid/dex/key/MethodKey;",
            "Lcom/reandroid/dex/key/MethodKey;",
            ">;>;)",
            "Ljava/util/Map<",
            "Lcom/reandroid/dex/key/TypeKey;",
            "Ljava/util/Set<",
            "Lcom/reandroid/dex/key/KeyPair<",
            "Lcom/reandroid/dex/key/MethodKey;",
            "Lcom/reandroid/dex/key/MethodKey;",
            ">;>;>;"
        }
    .end annotation

    new-instance p0, Ljava/util/HashMap;

    invoke-direct {p0}, Ljava/util/HashMap;-><init>()V

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/dex/key/KeyPair;

    invoke-virtual {v0}, Lcom/reandroid/dex/key/KeyPair;->getFirst()Lcom/reandroid/dex/key/Key;

    move-result-object v1

    check-cast v1, Lcom/reandroid/dex/key/MethodKey;

    invoke-virtual {v1}, Lcom/reandroid/dex/key/MethodKey;->getDeclaring()Lcom/reandroid/dex/key/TypeKey;

    move-result-object v1

    invoke-interface {p0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Set;

    if-nez v2, :cond_0

    new-instance v2, Ljava/util/HashSet;

    invoke-direct {v2}, Ljava/util/HashSet;-><init>()V

    invoke-interface {v2, v0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    invoke-interface {p0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_1

    :cond_0
    invoke-interface {v2, v0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    :goto_1
    invoke-interface {v2, v0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_1
    return-object p0
.end method

.method private renameAnnotation(Ljava/util/Map;Lcom/reandroid/dex/data/AnnotationItem;)I
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Lcom/reandroid/dex/key/TypeKey;",
            "Ljava/util/Set<",
            "Lcom/reandroid/dex/key/KeyPair<",
            "Lcom/reandroid/dex/key/MethodKey;",
            "Lcom/reandroid/dex/key/MethodKey;",
            ">;>;>;",
            "Lcom/reandroid/dex/data/AnnotationItem;",
            ")I"
        }
    .end annotation

    invoke-virtual {p2}, Lcom/reandroid/dex/data/AnnotationItem;->getType()Lcom/reandroid/dex/key/TypeKey;

    move-result-object p0

    invoke-interface {p1, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/Set;

    const/4 p1, 0x0

    if-nez p0, :cond_0

    return p1

    :cond_0
    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_1
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/dex/key/KeyPair;

    invoke-virtual {v0}, Lcom/reandroid/dex/key/KeyPair;->getFirst()Lcom/reandroid/dex/key/Key;

    move-result-object v1

    check-cast v1, Lcom/reandroid/dex/key/MethodKey;

    invoke-virtual {v0}, Lcom/reandroid/dex/key/KeyPair;->getSecond()Lcom/reandroid/dex/key/Key;

    move-result-object v0

    check-cast v0, Lcom/reandroid/dex/key/MethodKey;

    invoke-virtual {p2}, Lcom/reandroid/dex/data/AnnotationItem;->getKey()Lcom/reandroid/dex/key/AnnotationItemKey;

    move-result-object v2

    invoke-virtual {v2, v1, v0}, Lcom/reandroid/dex/key/AnnotationItemKey;->replaceKey(Lcom/reandroid/dex/key/Key;Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/AnnotationItemKey;

    move-result-object v0

    if-eq v2, v0, :cond_1

    invoke-virtual {p2, v0}, Lcom/reandroid/dex/data/AnnotationItem;->setKey(Lcom/reandroid/dex/key/Key;)V

    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    :cond_2
    return p1
.end method


# virtual methods
.method public add(Lcom/reandroid/dex/model/DexClassRepository;Lcom/reandroid/dex/key/KeyPair;)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/model/DexClassRepository;",
            "Lcom/reandroid/dex/key/KeyPair<",
            "Lcom/reandroid/dex/key/MethodKey;",
            "Lcom/reandroid/dex/key/MethodKey;",
            ">;)V"
        }
    .end annotation

    invoke-virtual {p2}, Lcom/reandroid/dex/key/KeyPair;->isValid()Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-virtual {p0, p2}, Lcom/reandroid/dex/refactor/RenameMethods;->isLocked(Lcom/reandroid/dex/key/KeyPair;)Z

    move-result v0

    if-nez v0, :cond_3

    invoke-virtual {p2}, Lcom/reandroid/dex/key/KeyPair;->getFirst()Lcom/reandroid/dex/key/Key;

    move-result-object v0

    check-cast v0, Lcom/reandroid/dex/key/MethodKey;

    invoke-virtual {v0}, Lcom/reandroid/dex/key/MethodKey;->isObjectMethod()Z

    move-result v1

    if-nez v1, :cond_3

    invoke-virtual {p2}, Lcom/reandroid/dex/key/KeyPair;->getSecond()Lcom/reandroid/dex/key/Key;

    move-result-object v1

    check-cast v1, Lcom/reandroid/dex/key/MethodKey;

    invoke-virtual {v1}, Lcom/reandroid/dex/key/MethodKey;->isObjectMethod()Z

    move-result v2

    if-nez v2, :cond_3

    invoke-virtual {p0, p1, v1}, Lcom/reandroid/dex/refactor/RenameMethods;->containsDeclaration(Lcom/reandroid/dex/model/DexClassRepository;Lcom/reandroid/dex/key/MethodKey;)Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-virtual {p0, p2}, Lcom/reandroid/dex/refactor/RenameMethods;->lock(Lcom/reandroid/dex/key/KeyPair;)V

    return-void

    :cond_0
    new-instance v2, Lcom/reandroid/utils/collection/ArrayCollection;

    invoke-direct {v2}, Lcom/reandroid/utils/collection/ArrayCollection;-><init>()V

    invoke-interface {v2, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    invoke-interface {p1, v0}, Lcom/reandroid/dex/model/DexClassRepository;->findEquivalentMethods(Lcom/reandroid/dex/key/MethodKey;)Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_2

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/reandroid/dex/key/MethodKey;

    new-instance v0, Lcom/reandroid/dex/key/KeyPair;

    invoke-virtual {v1}, Lcom/reandroid/dex/key/MethodKey;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p2, v3}, Lcom/reandroid/dex/key/MethodKey;->changeName(Ljava/lang/String;)Lcom/reandroid/dex/key/MethodKey;

    move-result-object v3

    invoke-direct {v0, p2, v3}, Lcom/reandroid/dex/key/KeyPair;-><init>(Lcom/reandroid/dex/key/Key;Lcom/reandroid/dex/key/Key;)V

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/refactor/RenameMethods;->isLocked(Lcom/reandroid/dex/key/KeyPair;)Z

    move-result p2

    if-eqz p2, :cond_1

    invoke-virtual {p0, v2}, Lcom/reandroid/dex/refactor/RenameMethods;->lockAll(Ljava/lang/Iterable;)V

    invoke-interface {v2}, Ljava/util/List;->clear()V

    goto :goto_1

    :cond_1
    invoke-interface {v2, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_2
    :goto_1
    invoke-virtual {p0, v2}, Lcom/reandroid/dex/refactor/RenameMethods;->addAll(Ljava/util/Collection;)V

    :cond_3
    return-void
.end method

.method public add(Lcom/reandroid/dex/model/DexClassRepository;Lcom/reandroid/dex/key/MethodKey;Ljava/lang/String;)V
    .locals 0

    invoke-virtual {p2, p3}, Lcom/reandroid/dex/key/MethodKey;->changeName(Ljava/lang/String;)Lcom/reandroid/dex/key/MethodKey;

    move-result-object p3

    invoke-virtual {p0, p1, p2, p3}, Lcom/reandroid/dex/refactor/RenameMethods;->add(Lcom/reandroid/dex/model/DexClassRepository;Lcom/reandroid/dex/key/Key;Lcom/reandroid/dex/key/Key;)V

    return-void
.end method

.method public apply(Lcom/reandroid/dex/model/DexClassRepository;)I
    .locals 2

    invoke-virtual {p0}, Lcom/reandroid/dex/refactor/RenameMethods;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/dex/refactor/RenameMethods;->toList()Ljava/util/List;

    move-result-object v0

    invoke-direct {p0, p1, v0}, Lcom/reandroid/dex/refactor/RenameMethods;->applyToMethodIds(Lcom/reandroid/dex/model/DexClassRepository;Ljava/util/List;)I

    move-result v1

    invoke-direct {p0, p1, v0}, Lcom/reandroid/dex/refactor/RenameMethods;->applyToAnnotations(Lcom/reandroid/dex/model/DexClassRepository;Ljava/util/List;)I

    move-result p0

    add-int/2addr v1, p0

    return v1
.end method

.method protected bridge synthetic containsDeclaration(Lcom/reandroid/dex/model/DexClassRepository;Lcom/reandroid/dex/key/Key;)Z
    .locals 0

    check-cast p2, Lcom/reandroid/dex/key/MethodKey;

    invoke-virtual {p0, p1, p2}, Lcom/reandroid/dex/refactor/RenameMethods;->containsDeclaration(Lcom/reandroid/dex/model/DexClassRepository;Lcom/reandroid/dex/key/MethodKey;)Z

    move-result p0

    return p0
.end method

.method protected containsDeclaration(Lcom/reandroid/dex/model/DexClassRepository;Lcom/reandroid/dex/key/MethodKey;)Z
    .locals 0

    const/4 p0, 0x0

    invoke-interface {p1, p2, p0}, Lcom/reandroid/dex/model/DexClassRepository;->getDeclaredMethod(Lcom/reandroid/dex/key/MethodKey;Z)Lcom/reandroid/dex/model/DexMethod;

    move-result-object p1

    if-eqz p1, :cond_0

    const/4 p0, 0x1

    :cond_0
    return p0
.end method

.method public getSmaliDirective()Lcom/reandroid/dex/smali/SmaliDirective;
    .locals 0

    sget-object p0, Lcom/reandroid/dex/smali/SmaliDirective;->METHOD:Lcom/reandroid/dex/smali/SmaliDirective;

    return-object p0
.end method
