.class public interface abstract Lcom/reandroid/dex/model/DexClassRepository;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/reandroid/dex/common/FullRefresh;
.implements Lcom/reandroid/arsc/base/BlockRefresh;


# direct methods
.method public static synthetic lambda$findEquivalentFields$5(Lcom/reandroid/dex/key/FieldKey;Lcom/reandroid/dex/model/DexClass;)Lcom/reandroid/dex/key/FieldKey;
    .locals 1

    invoke-virtual {p1}, Lcom/reandroid/dex/model/DexClass;->getKey()Lcom/reandroid/dex/key/TypeKey;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/key/FieldKey;->changeDeclaring(Lcom/reandroid/dex/key/TypeKey;)Lcom/reandroid/dex/key/FieldKey;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/reandroid/dex/model/DexClass;->getField(Lcom/reandroid/dex/key/FieldKey;)Lcom/reandroid/dex/model/DexField;

    move-result-object p1

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Lcom/reandroid/dex/model/DexField;->getKey()Lcom/reandroid/dex/key/FieldKey;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/key/FieldKey;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    return-object v0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public static synthetic lambda$findUserClasses$2(Lcom/reandroid/dex/key/Key;Lcom/reandroid/dex/model/DexClass;)Z
    .locals 0

    invoke-virtual {p1, p0}, Lcom/reandroid/dex/model/DexClass;->uses(Lcom/reandroid/dex/key/Key;)Z

    move-result p0

    return p0
.end method

.method public static synthetic lambda$getClonedItemsIfKey$0(Ljava/util/function/Predicate;Lcom/reandroid/dex/common/SectionItem;)Z
    .locals 0

    invoke-virtual {p1}, Lcom/reandroid/dex/common/SectionItem;->getKey()Lcom/reandroid/dex/key/Key;

    move-result-object p1

    invoke-interface {p0, p1}, Ljava/util/function/Predicate;->test(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public static synthetic lambda$getItemsIfKey$1(Ljava/util/function/Predicate;Lcom/reandroid/dex/common/SectionItem;)Z
    .locals 0

    invoke-virtual {p1}, Lcom/reandroid/dex/common/SectionItem;->getKey()Lcom/reandroid/dex/key/Key;

    move-result-object p1

    invoke-interface {p0, p1}, Ljava/util/function/Predicate;->test(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public static synthetic lambda$getPackageClasses$3(Ljava/lang/String;ZLcom/reandroid/dex/key/TypeKey;)Z
    .locals 0

    invoke-virtual {p2, p0, p1}, Lcom/reandroid/dex/key/TypeKey;->isPackage(Ljava/lang/String;Z)Z

    move-result p0

    return p0
.end method

.method public static synthetic lambda$removeAnnotations$4(Lcom/reandroid/dex/key/TypeKey;Lcom/reandroid/dex/data/AnnotationItem;)Z
    .locals 0

    invoke-virtual {p1}, Lcom/reandroid/dex/data/AnnotationItem;->getType()Lcom/reandroid/dex/key/TypeKey;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/key/TypeKey;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method


# virtual methods
.method public clearDebug()V
    .locals 1

    sget-object v0, Lcom/reandroid/dex/sections/SectionType;->DEBUG_INFO:Lcom/reandroid/dex/sections/SectionType;

    invoke-interface {p0, v0}, Lcom/reandroid/dex/model/DexClassRepository;->getSections(Lcom/reandroid/dex/sections/SectionType;)Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/dex/sections/Section;

    invoke-virtual {v0}, Lcom/reandroid/dex/sections/Section;->removeSelf()V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public clearMarkers()V
    .locals 1

    invoke-interface {p0}, Lcom/reandroid/dex/model/DexClassRepository;->getMarkers()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/dex/sections/Marker;

    invoke-virtual {v0}, Lcom/reandroid/dex/sections/Marker;->removeSelf()V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public clearPoolMap()V
    .locals 1

    invoke-interface {p0}, Lcom/reandroid/dex/model/DexClassRepository;->modules()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/dex/model/DexClassModule;

    invoke-interface {v0}, Lcom/reandroid/dex/model/DexClassModule;->clearPoolMap()V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public contains(Lcom/reandroid/dex/key/Key;)Z
    .locals 2

    if-nez p1, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    instance-of v0, p1, Lcom/reandroid/dex/key/StringKey;

    if-eqz v0, :cond_1

    sget-object v0, Lcom/reandroid/dex/sections/SectionType;->STRING_ID:Lcom/reandroid/dex/sections/SectionType;

    invoke-interface {p0, v0, p1}, Lcom/reandroid/dex/model/DexClassRepository;->contains(Lcom/reandroid/dex/sections/SectionType;Lcom/reandroid/dex/key/Key;)Z

    move-result p0

    return p0

    :cond_1
    instance-of v0, p1, Lcom/reandroid/dex/key/TypeKey;

    if-eqz v0, :cond_2

    sget-object v0, Lcom/reandroid/dex/sections/SectionType;->TYPE_ID:Lcom/reandroid/dex/sections/SectionType;

    invoke-interface {p0, v0, p1}, Lcom/reandroid/dex/model/DexClassRepository;->contains(Lcom/reandroid/dex/sections/SectionType;Lcom/reandroid/dex/key/Key;)Z

    move-result p0

    return p0

    :cond_2
    instance-of v0, p1, Lcom/reandroid/dex/key/FieldKey;

    if-eqz v0, :cond_3

    sget-object v0, Lcom/reandroid/dex/sections/SectionType;->FIELD_ID:Lcom/reandroid/dex/sections/SectionType;

    invoke-interface {p0, v0, p1}, Lcom/reandroid/dex/model/DexClassRepository;->contains(Lcom/reandroid/dex/sections/SectionType;Lcom/reandroid/dex/key/Key;)Z

    move-result p0

    return p0

    :cond_3
    instance-of v0, p1, Lcom/reandroid/dex/key/ProtoKey;

    if-eqz v0, :cond_4

    sget-object v0, Lcom/reandroid/dex/sections/SectionType;->PROTO_ID:Lcom/reandroid/dex/sections/SectionType;

    invoke-interface {p0, v0, p1}, Lcom/reandroid/dex/model/DexClassRepository;->contains(Lcom/reandroid/dex/sections/SectionType;Lcom/reandroid/dex/key/Key;)Z

    move-result p0

    return p0

    :cond_4
    instance-of v0, p1, Lcom/reandroid/dex/key/MethodKey;

    if-eqz v0, :cond_5

    sget-object v0, Lcom/reandroid/dex/sections/SectionType;->METHOD_ID:Lcom/reandroid/dex/sections/SectionType;

    invoke-interface {p0, v0, p1}, Lcom/reandroid/dex/model/DexClassRepository;->contains(Lcom/reandroid/dex/sections/SectionType;Lcom/reandroid/dex/key/Key;)Z

    move-result p0

    return p0

    :cond_5
    instance-of v0, p1, Lcom/reandroid/dex/key/TypeListKey;

    if-eqz v0, :cond_6

    sget-object v0, Lcom/reandroid/dex/sections/SectionType;->TYPE_LIST:Lcom/reandroid/dex/sections/SectionType;

    invoke-interface {p0, v0, p1}, Lcom/reandroid/dex/model/DexClassRepository;->contains(Lcom/reandroid/dex/sections/SectionType;Lcom/reandroid/dex/key/Key;)Z

    move-result p0

    return p0

    :cond_6
    instance-of v0, p1, Lcom/reandroid/dex/key/MethodHandleKey;

    if-eqz v0, :cond_7

    sget-object v0, Lcom/reandroid/dex/sections/SectionType;->METHOD_HANDLE:Lcom/reandroid/dex/sections/SectionType;

    invoke-interface {p0, v0, p1}, Lcom/reandroid/dex/model/DexClassRepository;->contains(Lcom/reandroid/dex/sections/SectionType;Lcom/reandroid/dex/key/Key;)Z

    move-result p0

    return p0

    :cond_7
    instance-of v0, p1, Lcom/reandroid/dex/key/CallSiteKey;

    if-eqz v0, :cond_8

    sget-object v0, Lcom/reandroid/dex/sections/SectionType;->CALL_SITE_ID:Lcom/reandroid/dex/sections/SectionType;

    invoke-interface {p0, v0, p1}, Lcom/reandroid/dex/model/DexClassRepository;->contains(Lcom/reandroid/dex/sections/SectionType;Lcom/reandroid/dex/key/Key;)Z

    move-result p0

    return p0

    :cond_8
    instance-of v0, p1, Lcom/reandroid/dex/key/AnnotationGroupKey;

    if-eqz v0, :cond_9

    sget-object v0, Lcom/reandroid/dex/sections/SectionType;->ANNOTATION_GROUP:Lcom/reandroid/dex/sections/SectionType;

    invoke-interface {p0, v0, p1}, Lcom/reandroid/dex/model/DexClassRepository;->contains(Lcom/reandroid/dex/sections/SectionType;Lcom/reandroid/dex/key/Key;)Z

    move-result p0

    return p0

    :cond_9
    new-instance p0, Ljava/lang/IllegalArgumentException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Unknown key type: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", \'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "\'"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public contains(Lcom/reandroid/dex/sections/SectionType;Lcom/reandroid/dex/key/Key;)Z
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/sections/SectionType<",
            "*>;",
            "Lcom/reandroid/dex/key/Key;",
            ")Z"
        }
    .end annotation

    invoke-interface {p0, p1, p2}, Lcom/reandroid/dex/model/DexClassRepository;->getItems(Lcom/reandroid/dex/sections/SectionType;Lcom/reandroid/dex/key/Key;)Ljava/util/Iterator;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p0

    return p0
.end method

.method public containsClass(Lcom/reandroid/dex/key/TypeKey;)Z
    .locals 1

    sget-object v0, Lcom/reandroid/dex/sections/SectionType;->CLASS_ID:Lcom/reandroid/dex/sections/SectionType;

    invoke-interface {p0, v0, p1}, Lcom/reandroid/dex/model/DexClassRepository;->contains(Lcom/reandroid/dex/sections/SectionType;Lcom/reandroid/dex/key/Key;)Z

    move-result p0

    return p0
.end method

.method public edit()V
    .locals 2

    sget-object v0, Lcom/reandroid/dex/sections/SectionType;->CODE:Lcom/reandroid/dex/sections/SectionType;

    invoke-interface {p0, v0}, Lcom/reandroid/dex/model/DexClassRepository;->getItems(Lcom/reandroid/dex/sections/SectionType;)Ljava/util/Iterator;

    move-result-object v0

    new-instance v1, Lcom/reandroid/dex/model/DexClassRepository$$ExternalSyntheticLambda0;

    invoke-direct {v1}, Lcom/reandroid/dex/model/DexClassRepository$$ExternalSyntheticLambda0;-><init>()V

    invoke-static {v0, v1}, Lcom/reandroid/utils/collection/FilterIterator;->of(Ljava/util/Iterator;Ljava/util/function/Predicate;)Ljava/util/Iterator;

    move-result-object v0

    invoke-static {v0}, Lcom/reandroid/utils/collection/CollectionUtil;->walk(Ljava/util/Iterator;)V

    invoke-interface {p0}, Lcom/reandroid/dex/model/DexClassRepository;->getDexClasses()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/dex/model/DexClass;

    invoke-virtual {v0}, Lcom/reandroid/dex/model/DexClass;->edit()V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public findEquivalentFields(Lcom/reandroid/dex/key/FieldKey;)Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/key/FieldKey;",
            ")",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/key/FieldKey;",
            ">;"
        }
    .end annotation

    invoke-virtual {p1}, Lcom/reandroid/dex/key/FieldKey;->getDeclaring()Lcom/reandroid/dex/key/TypeKey;

    move-result-object v0

    invoke-interface {p0, v0}, Lcom/reandroid/dex/model/DexClassRepository;->getDexClass(Lcom/reandroid/dex/key/TypeKey;)Lcom/reandroid/dex/model/DexClass;

    move-result-object v0

    if-nez v0, :cond_0

    invoke-static {}, Lcom/reandroid/utils/collection/EmptyIterator;->of()Lcom/reandroid/utils/collection/EmptyIterator;

    move-result-object p0

    return-object p0

    :cond_0
    invoke-virtual {v0, p1}, Lcom/reandroid/dex/model/DexClass;->getField(Lcom/reandroid/dex/key/FieldKey;)Lcom/reandroid/dex/model/DexField;

    move-result-object p1

    if-nez p1, :cond_1

    invoke-static {}, Lcom/reandroid/utils/collection/EmptyIterator;->of()Lcom/reandroid/utils/collection/EmptyIterator;

    move-result-object p0

    return-object p0

    :cond_1
    invoke-virtual {p1}, Lcom/reandroid/dex/model/DexField;->getDexClass()Lcom/reandroid/dex/model/DexClass;

    move-result-object v0

    invoke-virtual {p1}, Lcom/reandroid/dex/model/DexField;->getKey()Lcom/reandroid/dex/key/FieldKey;

    move-result-object p1

    invoke-virtual {v0}, Lcom/reandroid/dex/model/DexClass;->getKey()Lcom/reandroid/dex/key/TypeKey;

    move-result-object v0

    invoke-interface {p0, v0}, Lcom/reandroid/dex/model/DexClassRepository;->getSuccessorClasses(Lcom/reandroid/dex/key/TypeKey;)Ljava/util/Iterator;

    move-result-object p0

    new-instance v0, Lcom/reandroid/dex/model/DexClassRepository$$ExternalSyntheticLambda6;

    invoke-direct {v0, p1}, Lcom/reandroid/dex/model/DexClassRepository$$ExternalSyntheticLambda6;-><init>(Lcom/reandroid/dex/key/FieldKey;)V

    invoke-static {p0, v0}, Lcom/reandroid/utils/collection/ComputeIterator;->of(Ljava/util/Iterator;Ljava/util/function/Function;)Ljava/util/Iterator;

    move-result-object p0

    invoke-static {p1}, Lcom/reandroid/utils/collection/SingleIterator;->of(Ljava/lang/Object;)Ljava/util/Iterator;

    move-result-object p1

    invoke-static {p1, p0}, Lcom/reandroid/utils/collection/CombiningIterator;->two(Ljava/util/Iterator;Ljava/util/Iterator;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public findEquivalentMethods(Lcom/reandroid/dex/key/MethodKey;)Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/key/MethodKey;",
            ")",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/key/MethodKey;",
            ">;"
        }
    .end annotation

    const/4 v0, 0x1

    invoke-interface {p0, p1, v0}, Lcom/reandroid/dex/model/DexClassRepository;->findEquivalentMethods(Lcom/reandroid/dex/key/MethodKey;Z)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public findEquivalentMethods(Lcom/reandroid/dex/key/MethodKey;Z)Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/key/MethodKey;",
            "Z)",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/key/MethodKey;",
            ">;"
        }
    .end annotation

    if-nez p1, :cond_0

    invoke-static {}, Lcom/reandroid/utils/collection/EmptyIterator;->of()Lcom/reandroid/utils/collection/EmptyIterator;

    move-result-object p0

    return-object p0

    :cond_0
    invoke-virtual {p1}, Lcom/reandroid/dex/key/MethodKey;->getDeclaring()Lcom/reandroid/dex/key/TypeKey;

    move-result-object v0

    invoke-interface {p0, v0}, Lcom/reandroid/dex/model/DexClassRepository;->getDexClass(Lcom/reandroid/dex/key/TypeKey;)Lcom/reandroid/dex/model/DexClass;

    move-result-object v0

    if-nez v0, :cond_1

    invoke-static {}, Lcom/reandroid/utils/collection/EmptyIterator;->of()Lcom/reandroid/utils/collection/EmptyIterator;

    move-result-object p0

    return-object p0

    :cond_1
    invoke-virtual {v0, p1}, Lcom/reandroid/dex/model/DexClass;->getMethods(Lcom/reandroid/dex/key/MethodKey;)Ljava/util/Iterator;

    move-result-object p1

    new-instance v0, Lcom/reandroid/dex/model/DexClassRepository$13;

    invoke-direct {v0, p0, p1}, Lcom/reandroid/dex/model/DexClassRepository$13;-><init>(Lcom/reandroid/dex/model/DexClassRepository;Ljava/util/Iterator;)V

    if-eqz p2, :cond_2

    new-instance p1, Lcom/reandroid/dex/model/DexClassRepository$14;

    invoke-direct {p1, p0, v0}, Lcom/reandroid/dex/model/DexClassRepository$14;-><init>(Lcom/reandroid/dex/model/DexClassRepository;Ljava/util/Iterator;)V

    invoke-static {p1}, Lcom/reandroid/utils/collection/UniqueIterator;->of(Ljava/util/Iterator;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0

    :cond_2
    return-object v0
.end method

.method public findUserClasses(Lcom/reandroid/dex/key/Key;)Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/key/Key;",
            ")",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/model/DexClass;",
            ">;"
        }
    .end annotation

    invoke-interface {p0}, Lcom/reandroid/dex/model/DexClassRepository;->getDexClasses()Ljava/util/Iterator;

    move-result-object p0

    new-instance v0, Lcom/reandroid/dex/model/DexClassRepository$$ExternalSyntheticLambda2;

    invoke-direct {v0, p1}, Lcom/reandroid/dex/model/DexClassRepository$$ExternalSyntheticLambda2;-><init>(Lcom/reandroid/dex/key/Key;)V

    invoke-static {p0, v0}, Lcom/reandroid/utils/collection/UniqueIterator;->of(Ljava/util/Iterator;Ljava/util/function/Predicate;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public getClonedItems(Lcom/reandroid/dex/sections/SectionType;)Ljava/util/Iterator;
    .locals 1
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

    new-instance v0, Lcom/reandroid/dex/model/DexClassRepository$7;

    invoke-interface {p0, p1}, Lcom/reandroid/dex/model/DexClassRepository;->getSections(Lcom/reandroid/dex/sections/SectionType;)Ljava/util/Iterator;

    move-result-object p1

    invoke-direct {v0, p0, p1}, Lcom/reandroid/dex/model/DexClassRepository$7;-><init>(Lcom/reandroid/dex/model/DexClassRepository;Ljava/util/Iterator;)V

    return-object v0
.end method

.method public getClonedItemsIf(Lcom/reandroid/dex/sections/SectionType;Ljava/util/function/Predicate;)Ljava/util/Iterator;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Lcom/reandroid/dex/common/SectionItem;",
            ">(",
            "Lcom/reandroid/dex/sections/SectionType<",
            "TT;>;",
            "Ljava/util/function/Predicate<",
            "-TT;>;)",
            "Ljava/util/Iterator<",
            "TT;>;"
        }
    .end annotation

    invoke-interface {p0, p1}, Lcom/reandroid/dex/model/DexClassRepository;->getClonedItems(Lcom/reandroid/dex/sections/SectionType;)Ljava/util/Iterator;

    move-result-object p0

    invoke-static {p0, p2}, Lcom/reandroid/utils/collection/FilterIterator;->of(Ljava/util/Iterator;Ljava/util/function/Predicate;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public getClonedItemsIfKey(Lcom/reandroid/dex/sections/SectionType;Ljava/util/function/Predicate;)Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Lcom/reandroid/dex/common/SectionItem;",
            ">(",
            "Lcom/reandroid/dex/sections/SectionType<",
            "TT;>;",
            "Ljava/util/function/Predicate<",
            "-",
            "Lcom/reandroid/dex/key/Key;",
            ">;)",
            "Ljava/util/Iterator<",
            "TT;>;"
        }
    .end annotation

    if-nez p2, :cond_0

    invoke-interface {p0, p1}, Lcom/reandroid/dex/model/DexClassRepository;->getClonedItems(Lcom/reandroid/dex/sections/SectionType;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0

    :cond_0
    new-instance v0, Lcom/reandroid/dex/model/DexClassRepository$$ExternalSyntheticLambda3;

    invoke-direct {v0, p2}, Lcom/reandroid/dex/model/DexClassRepository$$ExternalSyntheticLambda3;-><init>(Ljava/util/function/Predicate;)V

    invoke-interface {p0, p1, v0}, Lcom/reandroid/dex/model/DexClassRepository;->getClonedItemsIf(Lcom/reandroid/dex/sections/SectionType;Ljava/util/function/Predicate;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public getCount(Lcom/reandroid/dex/sections/SectionType;)I
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/sections/SectionType<",
            "*>;)I"
        }
    .end annotation

    invoke-interface {p0}, Lcom/reandroid/dex/model/DexClassRepository;->modules()Ljava/util/Iterator;

    move-result-object p0

    const/4 v0, 0x0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/reandroid/dex/model/DexClassModule;

    invoke-interface {v1, p1}, Lcom/reandroid/dex/model/DexClassModule;->getCount(Lcom/reandroid/dex/sections/SectionType;)I

    move-result v1

    add-int/2addr v0, v1

    goto :goto_0

    :cond_0
    return v0
.end method

.method public getDeclaredField(Lcom/reandroid/dex/key/FieldKey;)Lcom/reandroid/dex/model/DexField;
    .locals 1

    invoke-virtual {p1}, Lcom/reandroid/dex/key/FieldKey;->getDeclaring()Lcom/reandroid/dex/key/TypeKey;

    move-result-object v0

    invoke-interface {p0, v0}, Lcom/reandroid/dex/model/DexClassRepository;->getDexClass(Lcom/reandroid/dex/key/TypeKey;)Lcom/reandroid/dex/model/DexClass;

    move-result-object p0

    if-eqz p0, :cond_0

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/model/DexClass;->getDeclaredField(Lcom/reandroid/dex/key/FieldKey;)Lcom/reandroid/dex/model/DexField;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public getDeclaredField(Lcom/reandroid/dex/key/FieldKey;Z)Lcom/reandroid/dex/model/DexField;
    .locals 1

    invoke-virtual {p1}, Lcom/reandroid/dex/key/FieldKey;->getDeclaring()Lcom/reandroid/dex/key/TypeKey;

    move-result-object v0

    invoke-interface {p0, v0}, Lcom/reandroid/dex/model/DexClassRepository;->getDexClass(Lcom/reandroid/dex/key/TypeKey;)Lcom/reandroid/dex/model/DexClass;

    move-result-object p0

    if-eqz p0, :cond_0

    invoke-virtual {p0, p1, p2}, Lcom/reandroid/dex/model/DexClass;->getDeclaredField(Lcom/reandroid/dex/key/FieldKey;Z)Lcom/reandroid/dex/model/DexField;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public getDeclaredFields()Ljava/util/Iterator;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/model/DexField;",
            ">;"
        }
    .end annotation

    new-instance v0, Lcom/reandroid/dex/model/DexClassRepository$11;

    invoke-interface {p0}, Lcom/reandroid/dex/model/DexClassRepository;->getDexClasses()Ljava/util/Iterator;

    move-result-object v1

    invoke-direct {v0, p0, v1}, Lcom/reandroid/dex/model/DexClassRepository$11;-><init>(Lcom/reandroid/dex/model/DexClassRepository;Ljava/util/Iterator;)V

    return-object v0
.end method

.method public getDeclaredMethod(Lcom/reandroid/dex/key/MethodKey;)Lcom/reandroid/dex/model/DexMethod;
    .locals 1

    invoke-virtual {p1}, Lcom/reandroid/dex/key/MethodKey;->getDeclaring()Lcom/reandroid/dex/key/TypeKey;

    move-result-object v0

    invoke-interface {p0, v0}, Lcom/reandroid/dex/model/DexClassRepository;->getDexClass(Lcom/reandroid/dex/key/TypeKey;)Lcom/reandroid/dex/model/DexClass;

    move-result-object p0

    if-eqz p0, :cond_1

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Lcom/reandroid/dex/model/DexClass;->getDeclaredMethod(Lcom/reandroid/dex/key/MethodKey;Z)Lcom/reandroid/dex/model/DexMethod;

    move-result-object v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    invoke-virtual {p0, p1, v0}, Lcom/reandroid/dex/model/DexClass;->getDeclaredMethod(Lcom/reandroid/dex/key/MethodKey;Z)Lcom/reandroid/dex/model/DexMethod;

    move-result-object p0

    return-object p0

    :cond_0
    return-object v0

    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method public getDeclaredMethod(Lcom/reandroid/dex/key/MethodKey;Z)Lcom/reandroid/dex/model/DexMethod;
    .locals 1

    invoke-virtual {p1}, Lcom/reandroid/dex/key/MethodKey;->getDeclaring()Lcom/reandroid/dex/key/TypeKey;

    move-result-object v0

    invoke-interface {p0, v0}, Lcom/reandroid/dex/model/DexClassRepository;->getDexClass(Lcom/reandroid/dex/key/TypeKey;)Lcom/reandroid/dex/model/DexClass;

    move-result-object p0

    if-eqz p0, :cond_0

    invoke-virtual {p0, p1, p2}, Lcom/reandroid/dex/model/DexClass;->getDeclaredMethod(Lcom/reandroid/dex/key/MethodKey;Z)Lcom/reandroid/dex/model/DexMethod;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public getDeclaredMethods()Ljava/util/Iterator;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/model/DexMethod;",
            ">;"
        }
    .end annotation

    new-instance v0, Lcom/reandroid/dex/model/DexClassRepository$10;

    invoke-interface {p0}, Lcom/reandroid/dex/model/DexClassRepository;->getDexClasses()Ljava/util/Iterator;

    move-result-object v1

    invoke-direct {v0, p0, v1}, Lcom/reandroid/dex/model/DexClassRepository$10;-><init>(Lcom/reandroid/dex/model/DexClassRepository;Ljava/util/Iterator;)V

    return-object v0
.end method

.method public getDexClass(Lcom/reandroid/dex/key/TypeKey;)Lcom/reandroid/dex/model/DexClass;
    .locals 1

    invoke-interface {p0}, Lcom/reandroid/dex/model/DexClassRepository;->modules()Ljava/util/Iterator;

    move-result-object v0

    invoke-interface {p0, v0, p1}, Lcom/reandroid/dex/model/DexClassRepository;->searchClass(Ljava/util/Iterator;Lcom/reandroid/dex/key/TypeKey;)Lcom/reandroid/dex/model/DexClass;

    move-result-object p0

    return-object p0
.end method

.method public getDexClasses()Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/model/DexClass;",
            ">;"
        }
    .end annotation

    const/4 v0, 0x0

    invoke-interface {p0, v0}, Lcom/reandroid/dex/model/DexClassRepository;->getDexClasses(Ljava/util/function/Predicate;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public getDexClasses(Ljava/util/function/Predicate;)Ljava/util/Iterator;
    .locals 2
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

    new-instance v0, Lcom/reandroid/dex/model/DexClassRepository$1;

    invoke-interface {p0}, Lcom/reandroid/dex/model/DexClassRepository;->modules()Ljava/util/Iterator;

    move-result-object v1

    invoke-direct {v0, p0, v1, p1}, Lcom/reandroid/dex/model/DexClassRepository$1;-><init>(Lcom/reandroid/dex/model/DexClassRepository;Ljava/util/Iterator;Ljava/util/function/Predicate;)V

    return-object v0
.end method

.method public getDexClassesCloned()Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/model/DexClass;",
            ">;"
        }
    .end annotation

    const/4 v0, 0x0

    invoke-interface {p0, v0}, Lcom/reandroid/dex/model/DexClassRepository;->getDexClassesCloned(Ljava/util/function/Predicate;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public getDexClassesCloned(Ljava/util/function/Predicate;)Ljava/util/Iterator;
    .locals 2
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

    new-instance v0, Lcom/reandroid/dex/model/DexClassRepository$2;

    invoke-interface {p0}, Lcom/reandroid/dex/model/DexClassRepository;->modules()Ljava/util/Iterator;

    move-result-object v1

    invoke-direct {v0, p0, v1, p1}, Lcom/reandroid/dex/model/DexClassRepository$2;-><init>(Lcom/reandroid/dex/model/DexClassRepository;Ljava/util/Iterator;Ljava/util/function/Predicate;)V

    return-object v0
.end method

.method public getDexClassesCount()I
    .locals 1

    sget-object v0, Lcom/reandroid/dex/sections/SectionType;->CLASS_ID:Lcom/reandroid/dex/sections/SectionType;

    invoke-interface {p0, v0}, Lcom/reandroid/dex/model/DexClassRepository;->getCount(Lcom/reandroid/dex/sections/SectionType;)I

    move-result p0

    return p0
.end method

.method public getDexDeclaration(Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/model/DexDeclaration;
    .locals 1

    instance-of v0, p1, Lcom/reandroid/dex/key/TypeKey;

    if-eqz v0, :cond_0

    check-cast p1, Lcom/reandroid/dex/key/TypeKey;

    invoke-interface {p0, p1}, Lcom/reandroid/dex/model/DexClassRepository;->getDexClass(Lcom/reandroid/dex/key/TypeKey;)Lcom/reandroid/dex/model/DexClass;

    move-result-object p0

    return-object p0

    :cond_0
    instance-of v0, p1, Lcom/reandroid/dex/key/MethodKey;

    if-eqz v0, :cond_1

    check-cast p1, Lcom/reandroid/dex/key/MethodKey;

    invoke-interface {p0, p1}, Lcom/reandroid/dex/model/DexClassRepository;->getDeclaredMethod(Lcom/reandroid/dex/key/MethodKey;)Lcom/reandroid/dex/model/DexMethod;

    move-result-object p0

    return-object p0

    :cond_1
    instance-of v0, p1, Lcom/reandroid/dex/key/FieldKey;

    if-eqz v0, :cond_2

    check-cast p1, Lcom/reandroid/dex/key/FieldKey;

    invoke-interface {p0, p1}, Lcom/reandroid/dex/model/DexClassRepository;->getDeclaredField(Lcom/reandroid/dex/key/FieldKey;)Lcom/reandroid/dex/model/DexField;

    move-result-object p0

    return-object p0

    :cond_2
    const/4 p0, 0x0

    return-object p0
.end method

.method public getExternalReferences()Ljava/util/Iterator;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "+",
            "Lcom/reandroid/dex/key/KeyReference;",
            ">;"
        }
    .end annotation

    invoke-static {}, Lcom/reandroid/utils/collection/EmptyIterator;->of()Lcom/reandroid/utils/collection/EmptyIterator;

    move-result-object p0

    return-object p0
.end method

.method public getItem(Lcom/reandroid/dex/sections/SectionType;I)Lcom/reandroid/dex/common/SectionItem;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Lcom/reandroid/dex/common/SectionItem;",
            ">(",
            "Lcom/reandroid/dex/sections/SectionType<",
            "TT;>;I)TT;"
        }
    .end annotation

    invoke-interface {p0}, Lcom/reandroid/dex/model/DexClassRepository;->modules()Ljava/util/Iterator;

    move-result-object p0

    :cond_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/dex/model/DexClassModule;

    invoke-interface {v0, p1, p2}, Lcom/reandroid/dex/model/DexClassModule;->getItem(Lcom/reandroid/dex/sections/SectionType;I)Lcom/reandroid/dex/common/SectionItem;

    move-result-object v0

    if-eqz v0, :cond_0

    return-object v0

    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method public getItem(Lcom/reandroid/dex/sections/SectionType;Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/common/SectionItem;
    .locals 1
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

    invoke-interface {p0}, Lcom/reandroid/dex/model/DexClassRepository;->modules()Ljava/util/Iterator;

    move-result-object p0

    :cond_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/dex/model/DexClassModule;

    invoke-interface {v0, p1, p2}, Lcom/reandroid/dex/model/DexClassModule;->getItem(Lcom/reandroid/dex/sections/SectionType;Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/common/SectionItem;

    move-result-object v0

    if-eqz v0, :cond_0

    return-object v0

    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method public getItems(Lcom/reandroid/dex/sections/SectionType;)Ljava/util/Iterator;
    .locals 1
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

    new-instance v0, Lcom/reandroid/dex/model/DexClassRepository$6;

    invoke-interface {p0, p1}, Lcom/reandroid/dex/model/DexClassRepository;->getSections(Lcom/reandroid/dex/sections/SectionType;)Ljava/util/Iterator;

    move-result-object p1

    invoke-direct {v0, p0, p1}, Lcom/reandroid/dex/model/DexClassRepository$6;-><init>(Lcom/reandroid/dex/model/DexClassRepository;Ljava/util/Iterator;)V

    return-object v0
.end method

.method public getItems(Lcom/reandroid/dex/sections/SectionType;Lcom/reandroid/dex/key/Key;)Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Lcom/reandroid/dex/common/SectionItem;",
            ">(",
            "Lcom/reandroid/dex/sections/SectionType<",
            "TT;>;",
            "Lcom/reandroid/dex/key/Key;",
            ")",
            "Ljava/util/Iterator<",
            "TT;>;"
        }
    .end annotation

    new-instance v0, Lcom/reandroid/dex/model/DexClassRepository$8;

    invoke-interface {p0, p1}, Lcom/reandroid/dex/model/DexClassRepository;->getSections(Lcom/reandroid/dex/sections/SectionType;)Ljava/util/Iterator;

    move-result-object p1

    invoke-direct {v0, p0, p1, p2}, Lcom/reandroid/dex/model/DexClassRepository$8;-><init>(Lcom/reandroid/dex/model/DexClassRepository;Ljava/util/Iterator;Lcom/reandroid/dex/key/Key;)V

    return-object v0
.end method

.method public getItemsIf(Lcom/reandroid/dex/sections/SectionType;Ljava/util/function/Predicate;)Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Lcom/reandroid/dex/common/SectionItem;",
            ">(",
            "Lcom/reandroid/dex/sections/SectionType<",
            "TT;>;",
            "Ljava/util/function/Predicate<",
            "-TT;>;)",
            "Ljava/util/Iterator<",
            "TT;>;"
        }
    .end annotation

    new-instance v0, Lcom/reandroid/dex/model/DexClassRepository$9;

    invoke-interface {p0, p1}, Lcom/reandroid/dex/model/DexClassRepository;->getSections(Lcom/reandroid/dex/sections/SectionType;)Ljava/util/Iterator;

    move-result-object p1

    invoke-direct {v0, p0, p1, p2}, Lcom/reandroid/dex/model/DexClassRepository$9;-><init>(Lcom/reandroid/dex/model/DexClassRepository;Ljava/util/Iterator;Ljava/util/function/Predicate;)V

    return-object v0
.end method

.method public getItemsIfKey(Lcom/reandroid/dex/sections/SectionType;Ljava/util/function/Predicate;)Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Lcom/reandroid/dex/common/SectionItem;",
            ">(",
            "Lcom/reandroid/dex/sections/SectionType<",
            "TT;>;",
            "Ljava/util/function/Predicate<",
            "-",
            "Lcom/reandroid/dex/key/Key;",
            ">;)",
            "Ljava/util/Iterator<",
            "TT;>;"
        }
    .end annotation

    if-nez p2, :cond_0

    invoke-interface {p0, p1}, Lcom/reandroid/dex/model/DexClassRepository;->getItems(Lcom/reandroid/dex/sections/SectionType;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0

    :cond_0
    new-instance v0, Lcom/reandroid/dex/model/DexClassRepository$$ExternalSyntheticLambda4;

    invoke-direct {v0, p2}, Lcom/reandroid/dex/model/DexClassRepository$$ExternalSyntheticLambda4;-><init>(Ljava/util/function/Predicate;)V

    invoke-interface {p0, p1, v0}, Lcom/reandroid/dex/model/DexClassRepository;->getItemsIf(Lcom/reandroid/dex/sections/SectionType;Ljava/util/function/Predicate;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public getMarkers()Ljava/util/Iterator;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/sections/Marker;",
            ">;"
        }
    .end annotation

    new-instance v0, Lcom/reandroid/dex/model/DexClassRepository$16;

    invoke-interface {p0}, Lcom/reandroid/dex/model/DexClassRepository;->modules()Ljava/util/Iterator;

    move-result-object v1

    invoke-direct {v0, p0, v1}, Lcom/reandroid/dex/model/DexClassRepository$16;-><init>(Lcom/reandroid/dex/model/DexClassRepository;Ljava/util/Iterator;)V

    return-object v0
.end method

.method public getMethodIds(Lcom/reandroid/dex/key/MethodKey;)Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/key/MethodKey;",
            ")",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/id/MethodId;",
            ">;"
        }
    .end annotation

    new-instance v0, Lcom/reandroid/dex/model/DexClassRepository$15;

    invoke-interface {p0, p1}, Lcom/reandroid/dex/model/DexClassRepository;->findEquivalentMethods(Lcom/reandroid/dex/key/MethodKey;)Ljava/util/Iterator;

    move-result-object p1

    invoke-direct {v0, p0, p1}, Lcom/reandroid/dex/model/DexClassRepository$15;-><init>(Lcom/reandroid/dex/model/DexClassRepository;Ljava/util/Iterator;)V

    return-object v0
.end method

.method public getMethods(Lcom/reandroid/dex/key/MethodKey;)Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/key/MethodKey;",
            ")",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/model/DexMethod;",
            ">;"
        }
    .end annotation

    invoke-interface {p0, p1}, Lcom/reandroid/dex/model/DexClassRepository;->findEquivalentMethods(Lcom/reandroid/dex/key/MethodKey;)Ljava/util/Iterator;

    move-result-object p1

    new-instance v0, Lcom/reandroid/dex/model/DexClassRepository$$ExternalSyntheticLambda1;

    invoke-direct {v0, p0}, Lcom/reandroid/dex/model/DexClassRepository$$ExternalSyntheticLambda1;-><init>(Lcom/reandroid/dex/model/DexClassRepository;)V

    invoke-static {p1, v0}, Lcom/reandroid/utils/collection/ComputeIterator;->of(Ljava/util/Iterator;Ljava/util/function/Function;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public getPackageClasses(Ljava/lang/String;)Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/model/DexClass;",
            ">;"
        }
    .end annotation

    const/4 v0, 0x1

    invoke-interface {p0, p1, v0}, Lcom/reandroid/dex/model/DexClassRepository;->getPackageClasses(Ljava/lang/String;Z)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public getPackageClasses(Ljava/lang/String;Z)Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Z)",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/model/DexClass;",
            ">;"
        }
    .end annotation

    new-instance v0, Lcom/reandroid/dex/model/DexClassRepository$$ExternalSyntheticLambda5;

    invoke-direct {v0, p1, p2}, Lcom/reandroid/dex/model/DexClassRepository$$ExternalSyntheticLambda5;-><init>(Ljava/lang/String;Z)V

    invoke-interface {p0, v0}, Lcom/reandroid/dex/model/DexClassRepository;->getDexClasses(Ljava/util/function/Predicate;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public abstract getRootRepository()Lcom/reandroid/dex/model/DexClassRepository;
.end method

.method public getSections(Lcom/reandroid/dex/sections/SectionType;)Ljava/util/Iterator;
    .locals 2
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

    new-instance v0, Lcom/reandroid/dex/model/DexClassRepository$5;

    invoke-interface {p0}, Lcom/reandroid/dex/model/DexClassRepository;->modules()Ljava/util/Iterator;

    move-result-object v1

    invoke-direct {v0, p0, v1, p1}, Lcom/reandroid/dex/model/DexClassRepository$5;-><init>(Lcom/reandroid/dex/model/DexClassRepository;Ljava/util/Iterator;Lcom/reandroid/dex/sections/SectionType;)V

    return-object v0
.end method

.method public getSuccessorClasses(Lcom/reandroid/dex/key/TypeKey;)Ljava/util/Iterator;
    .locals 2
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

    new-instance v0, Lcom/reandroid/dex/model/DexClassRepository$12;

    invoke-interface {p0}, Lcom/reandroid/dex/model/DexClassRepository;->modules()Ljava/util/Iterator;

    move-result-object v1

    invoke-direct {v0, p0, v1, p1}, Lcom/reandroid/dex/model/DexClassRepository$12;-><init>(Lcom/reandroid/dex/model/DexClassRepository;Ljava/util/Iterator;Lcom/reandroid/dex/key/TypeKey;)V

    return-object v0
.end method

.method public getVersion()I
    .locals 2

    invoke-interface {p0}, Lcom/reandroid/dex/model/DexClassRepository;->modules()Ljava/util/Iterator;

    move-result-object p0

    const/4 v0, 0x0

    :cond_0
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/reandroid/dex/model/DexClassModule;

    invoke-interface {v1}, Lcom/reandroid/dex/model/DexClassModule;->getVersion()I

    move-result v1

    if-le v1, v0, :cond_0

    move v0, v1

    goto :goto_0

    :cond_1
    return v0
.end method

.method public abstract modules()Ljava/util/Iterator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/model/DexClassModule;",
            ">;"
        }
    .end annotation
.end method

.method public removeAnnotations(Lcom/reandroid/dex/key/TypeKey;)Z
    .locals 2

    sget-object v0, Lcom/reandroid/dex/sections/SectionType;->ANNOTATION_ITEM:Lcom/reandroid/dex/sections/SectionType;

    new-instance v1, Lcom/reandroid/dex/model/DexClassRepository$$ExternalSyntheticLambda7;

    invoke-direct {v1, p1}, Lcom/reandroid/dex/model/DexClassRepository$$ExternalSyntheticLambda7;-><init>(Lcom/reandroid/dex/key/TypeKey;)V

    invoke-interface {p0, v0, v1}, Lcom/reandroid/dex/model/DexClassRepository;->removeEntries(Lcom/reandroid/dex/sections/SectionType;Ljava/util/function/Predicate;)Z

    move-result p0

    return p0
.end method

.method public removeClass(Lcom/reandroid/dex/key/TypeKey;)Z
    .locals 1

    sget-object v0, Lcom/reandroid/dex/sections/SectionType;->CLASS_ID:Lcom/reandroid/dex/sections/SectionType;

    invoke-interface {p0, v0, p1}, Lcom/reandroid/dex/model/DexClassRepository;->removeEntry(Lcom/reandroid/dex/sections/SectionType;Lcom/reandroid/dex/key/Key;)Z

    move-result p0

    return p0
.end method

.method public removeClasses(Ljava/util/function/Predicate;)Z
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/function/Predicate<",
            "-",
            "Lcom/reandroid/dex/model/DexClass;",
            ">;)Z"
        }
    .end annotation

    invoke-interface {p0}, Lcom/reandroid/dex/model/DexClassRepository;->modules()Ljava/util/Iterator;

    move-result-object p0

    const/4 v0, 0x0

    :cond_0
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/reandroid/dex/model/DexClassModule;

    invoke-interface {v1, p1}, Lcom/reandroid/dex/model/DexClassModule;->removeClasses(Ljava/util/function/Predicate;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_1
    return v0
.end method

.method public removeClassesWithKeys(Ljava/util/function/Predicate;)Z
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/function/Predicate<",
            "-",
            "Lcom/reandroid/dex/key/TypeKey;",
            ">;)Z"
        }
    .end annotation

    sget-object v0, Lcom/reandroid/dex/sections/SectionType;->CLASS_ID:Lcom/reandroid/dex/sections/SectionType;

    invoke-static {p1}, Lcom/reandroid/utils/ObjectsUtil;->cast(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/function/Predicate;

    invoke-interface {p0, v0, p1}, Lcom/reandroid/dex/model/DexClassRepository;->removeEntriesWithKey(Lcom/reandroid/dex/sections/SectionType;Ljava/util/function/Predicate;)Z

    move-result p0

    return p0
.end method

.method public removeEntries(Lcom/reandroid/dex/sections/SectionType;Ljava/util/function/Predicate;)Z
    .locals 2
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

    invoke-interface {p0}, Lcom/reandroid/dex/model/DexClassRepository;->modules()Ljava/util/Iterator;

    move-result-object p0

    const/4 v0, 0x0

    :cond_0
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/reandroid/dex/model/DexClassModule;

    invoke-interface {v1, p1, p2}, Lcom/reandroid/dex/model/DexClassModule;->removeEntries(Lcom/reandroid/dex/sections/SectionType;Ljava/util/function/Predicate;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_1
    return v0
.end method

.method public removeEntriesWithKey(Lcom/reandroid/dex/sections/SectionType;Ljava/util/function/Predicate;)Z
    .locals 2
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

    invoke-interface {p0}, Lcom/reandroid/dex/model/DexClassRepository;->modules()Ljava/util/Iterator;

    move-result-object p0

    const/4 v0, 0x0

    :cond_0
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/reandroid/dex/model/DexClassModule;

    invoke-interface {v1, p1, p2}, Lcom/reandroid/dex/model/DexClassModule;->removeEntriesWithKey(Lcom/reandroid/dex/sections/SectionType;Ljava/util/function/Predicate;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_1
    return v0
.end method

.method public removeEntry(Lcom/reandroid/dex/sections/SectionType;Lcom/reandroid/dex/key/Key;)Z
    .locals 2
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

    invoke-interface {p0}, Lcom/reandroid/dex/model/DexClassRepository;->modules()Ljava/util/Iterator;

    move-result-object p0

    const/4 v0, 0x0

    :cond_0
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/reandroid/dex/model/DexClassModule;

    invoke-interface {v1, p1, p2}, Lcom/reandroid/dex/model/DexClassModule;->removeEntry(Lcom/reandroid/dex/sections/SectionType;Lcom/reandroid/dex/key/Key;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_1
    return v0
.end method

.method public searchClass(Lcom/reandroid/dex/key/TypeKey;)Lcom/reandroid/dex/model/DexClass;
    .locals 1

    invoke-interface {p0}, Lcom/reandroid/dex/model/DexClassRepository;->getRootRepository()Lcom/reandroid/dex/model/DexClassRepository;

    move-result-object v0

    invoke-interface {v0}, Lcom/reandroid/dex/model/DexClassRepository;->modules()Ljava/util/Iterator;

    move-result-object v0

    invoke-interface {p0, v0, p1}, Lcom/reandroid/dex/model/DexClassRepository;->searchClass(Ljava/util/Iterator;Lcom/reandroid/dex/key/TypeKey;)Lcom/reandroid/dex/model/DexClass;

    move-result-object p0

    return-object p0
.end method

.method public searchClass(Ljava/util/Iterator;Lcom/reandroid/dex/key/TypeKey;)Lcom/reandroid/dex/model/DexClass;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/model/DexClassModule;",
            ">;",
            "Lcom/reandroid/dex/key/TypeKey;",
            ")",
            "Lcom/reandroid/dex/model/DexClass;"
        }
    .end annotation

    :cond_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p0

    if-eqz p0, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/model/DexClassModule;

    invoke-interface {p0, p2}, Lcom/reandroid/dex/model/DexClassModule;->getDexClass(Lcom/reandroid/dex/key/TypeKey;)Lcom/reandroid/dex/model/DexClass;

    move-result-object p0

    if-eqz p0, :cond_0

    return-object p0

    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method public searchExtending(Lcom/reandroid/dex/key/TypeKey;)Ljava/util/Iterator;
    .locals 3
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

    new-instance v0, Lcom/reandroid/utils/collection/UniqueIterator;

    new-instance v1, Lcom/reandroid/dex/model/DexClassRepository$3;

    invoke-interface {p0}, Lcom/reandroid/dex/model/DexClassRepository;->getRootRepository()Lcom/reandroid/dex/model/DexClassRepository;

    move-result-object v2

    invoke-interface {v2}, Lcom/reandroid/dex/model/DexClassRepository;->modules()Ljava/util/Iterator;

    move-result-object v2

    invoke-direct {v1, p0, v2, p1}, Lcom/reandroid/dex/model/DexClassRepository$3;-><init>(Lcom/reandroid/dex/model/DexClassRepository;Ljava/util/Iterator;Lcom/reandroid/dex/key/TypeKey;)V

    invoke-direct {v0, v1}, Lcom/reandroid/utils/collection/UniqueIterator;-><init>(Ljava/util/Iterator;)V

    invoke-interface {p0, p1}, Lcom/reandroid/dex/model/DexClassRepository;->getDexClass(Lcom/reandroid/dex/key/TypeKey;)Lcom/reandroid/dex/model/DexClass;

    move-result-object p0

    invoke-virtual {v0, p0}, Lcom/reandroid/utils/collection/UniqueIterator;->exclude(Ljava/lang/Object;)Lcom/reandroid/utils/collection/UniqueIterator;

    return-object v0
.end method

.method public searchImplementations(Lcom/reandroid/dex/key/TypeKey;)Ljava/util/Iterator;
    .locals 3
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

    new-instance v0, Lcom/reandroid/utils/collection/UniqueIterator;

    new-instance v1, Lcom/reandroid/dex/model/DexClassRepository$4;

    invoke-interface {p0}, Lcom/reandroid/dex/model/DexClassRepository;->getRootRepository()Lcom/reandroid/dex/model/DexClassRepository;

    move-result-object v2

    invoke-interface {v2}, Lcom/reandroid/dex/model/DexClassRepository;->modules()Ljava/util/Iterator;

    move-result-object v2

    invoke-direct {v1, p0, v2, p1}, Lcom/reandroid/dex/model/DexClassRepository$4;-><init>(Lcom/reandroid/dex/model/DexClassRepository;Ljava/util/Iterator;Lcom/reandroid/dex/key/TypeKey;)V

    invoke-direct {v0, v1}, Lcom/reandroid/utils/collection/UniqueIterator;-><init>(Ljava/util/Iterator;)V

    invoke-interface {p0, p1}, Lcom/reandroid/dex/model/DexClassRepository;->getDexClass(Lcom/reandroid/dex/key/TypeKey;)Lcom/reandroid/dex/model/DexClass;

    move-result-object p0

    invoke-virtual {v0, p0}, Lcom/reandroid/utils/collection/UniqueIterator;->exclude(Ljava/lang/Object;)Lcom/reandroid/utils/collection/UniqueIterator;

    return-object v0
.end method

.method public setClassSourceFileAll()V
    .locals 1

    sget-object v0, Lcom/reandroid/dex/id/SourceFile;->SourceFile:Ljava/lang/String;

    invoke-interface {p0, v0}, Lcom/reandroid/dex/model/DexClassRepository;->setClassSourceFileAll(Ljava/lang/String;)V

    return-void
.end method

.method public setClassSourceFileAll(Ljava/lang/String;)V
    .locals 1

    sget-object v0, Lcom/reandroid/dex/sections/SectionType;->CLASS_ID:Lcom/reandroid/dex/sections/SectionType;

    invoke-interface {p0, v0}, Lcom/reandroid/dex/model/DexClassRepository;->getItems(Lcom/reandroid/dex/sections/SectionType;)Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/dex/id/ClassId;

    invoke-virtual {v0, p1}, Lcom/reandroid/dex/id/ClassId;->setSourceFile(Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public setVersion(I)V
    .locals 1

    invoke-interface {p0}, Lcom/reandroid/dex/model/DexClassRepository;->modules()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/dex/model/DexClassModule;

    invoke-interface {v0, p1}, Lcom/reandroid/dex/model/DexClassModule;->setVersion(I)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public shrink()I
    .locals 2

    invoke-interface {p0}, Lcom/reandroid/dex/model/DexClassRepository;->modules()Ljava/util/Iterator;

    move-result-object p0

    const/4 v0, 0x0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/reandroid/dex/model/DexClassModule;

    invoke-interface {v1}, Lcom/reandroid/dex/model/DexClassModule;->shrink()I

    move-result v1

    add-int/2addr v0, v1

    goto :goto_0

    :cond_0
    return v0
.end method

.method public sort()Z
    .locals 2

    invoke-interface {p0}, Lcom/reandroid/dex/model/DexClassRepository;->modules()Ljava/util/Iterator;

    move-result-object p0

    const/4 v0, 0x0

    :cond_0
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/reandroid/dex/model/DexClassModule;

    invoke-interface {v1}, Lcom/reandroid/dex/model/DexClassModule;->sort()Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_1
    return v0
.end method

.method public visitIntegers()Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/arsc/item/IntegerReference;",
            ">;"
        }
    .end annotation

    new-instance v0, Lcom/reandroid/dex/model/DexIntegerVisitor;

    invoke-direct {v0, p0}, Lcom/reandroid/dex/model/DexIntegerVisitor;-><init>(Lcom/reandroid/dex/model/DexClassRepository;)V

    return-object v0
.end method
