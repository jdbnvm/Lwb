.class public interface abstract Lcom/reandroid/dex/model/DexClassRepository;
.super Ljava/lang/Object;
.source "DexClassRepository.java"

# interfaces
.implements Lcom/reandroid/dex/common/FullRefresh;
.implements Lcom/reandroid/arsc/base/BlockRefresh;


# direct methods
.method public static synthetic lambda$findEquivalentFields$5(Lcom/reandroid/dex/key/FieldKey;Lcom/reandroid/dex/model/DexClass;)Lcom/reandroid/dex/key/FieldKey;
    .locals 1

    .line 454
    invoke-virtual {p1}, Lcom/reandroid/dex/model/DexClass;->getKey()Lcom/reandroid/dex/key/TypeKey;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/key/FieldKey;->changeDeclaring(Lcom/reandroid/dex/key/TypeKey;)Lcom/reandroid/dex/key/FieldKey;

    move-result-object v0

    .line 455
    invoke-virtual {p1, v0}, Lcom/reandroid/dex/model/DexClass;->getField(Lcom/reandroid/dex/key/FieldKey;)Lcom/reandroid/dex/model/DexField;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 456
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

    .line 328
    invoke-virtual {p1, p0}, Lcom/reandroid/dex/model/DexClass;->uses(Lcom/reandroid/dex/key/Key;)Z

    move-result p0

    return p0
.end method

.method public static synthetic lambda$getClonedItemsIfKey$0(Ljava/util/function/Predicate;Lcom/reandroid/dex/common/SectionItem;)Z
    .locals 0

    .line 186
    invoke-virtual {p1}, Lcom/reandroid/dex/common/SectionItem;->getKey()Lcom/reandroid/dex/key/Key;

    move-result-object p1

    invoke-interface {p0, p1}, Ljava/util/function/Predicate;->test(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public static synthetic lambda$getItemsIfKey$1(Ljava/util/function/Predicate;Lcom/reandroid/dex/common/SectionItem;)Z
    .locals 0

    .line 210
    invoke-virtual {p1}, Lcom/reandroid/dex/common/SectionItem;->getKey()Lcom/reandroid/dex/key/Key;

    move-result-object p1

    invoke-interface {p0, p1}, Ljava/util/function/Predicate;->test(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public static synthetic lambda$getPackageClasses$3(Ljava/lang/String;ZLcom/reandroid/dex/key/TypeKey;)Z
    .locals 0

    .line 340
    invoke-virtual {p2, p0, p1}, Lcom/reandroid/dex/key/TypeKey;->isPackage(Ljava/lang/String;Z)Z

    move-result p0

    return p0
.end method

.method public static synthetic lambda$removeAnnotations$4(Lcom/reandroid/dex/key/TypeKey;Lcom/reandroid/dex/data/AnnotationItem;)Z
    .locals 0

    .line 426
    invoke-virtual {p1}, Lcom/reandroid/dex/data/AnnotationItem;->getType()Lcom/reandroid/dex/key/TypeKey;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/key/TypeKey;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method


# virtual methods
.method public clearDebug()V
    .locals 1

    .line 429
    sget-object v0, Lcom/reandroid/dex/sections/SectionType;->DEBUG_INFO:Lcom/reandroid/dex/sections/SectionType;

    invoke-interface {p0, v0}, Lcom/reandroid/dex/model/DexClassRepository;->getSections(Lcom/reandroid/dex/sections/SectionType;)Ljava/util/Iterator;

    move-result-object p0

    .line 430
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 431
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

    .line 523
    invoke-interface {p0}, Lcom/reandroid/dex/model/DexClassRepository;->getMarkers()Ljava/util/Iterator;

    move-result-object p0

    .line 524
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 525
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

    .line 309
    invoke-interface {p0}, Lcom/reandroid/dex/model/DexClassRepository;->modules()Ljava/util/Iterator;

    move-result-object p0

    .line 310
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 311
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

    .line 239
    :cond_0
    instance-of v0, p1, Lcom/reandroid/dex/key/StringKey;

    if-eqz v0, :cond_1

    .line 240
    sget-object v0, Lcom/reandroid/dex/sections/SectionType;->STRING_ID:Lcom/reandroid/dex/sections/SectionType;

    invoke-interface {p0, v0, p1}, Lcom/reandroid/dex/model/DexClassRepository;->contains(Lcom/reandroid/dex/sections/SectionType;Lcom/reandroid/dex/key/Key;)Z

    move-result p0

    return p0

    .line 242
    :cond_1
    instance-of v0, p1, Lcom/reandroid/dex/key/TypeKey;

    if-eqz v0, :cond_2

    .line 243
    sget-object v0, Lcom/reandroid/dex/sections/SectionType;->TYPE_ID:Lcom/reandroid/dex/sections/SectionType;

    invoke-interface {p0, v0, p1}, Lcom/reandroid/dex/model/DexClassRepository;->contains(Lcom/reandroid/dex/sections/SectionType;Lcom/reandroid/dex/key/Key;)Z

    move-result p0

    return p0

    .line 245
    :cond_2
    instance-of v0, p1, Lcom/reandroid/dex/key/FieldKey;

    if-eqz v0, :cond_3

    .line 246
    sget-object v0, Lcom/reandroid/dex/sections/SectionType;->FIELD_ID:Lcom/reandroid/dex/sections/SectionType;

    invoke-interface {p0, v0, p1}, Lcom/reandroid/dex/model/DexClassRepository;->contains(Lcom/reandroid/dex/sections/SectionType;Lcom/reandroid/dex/key/Key;)Z

    move-result p0

    return p0

    .line 248
    :cond_3
    instance-of v0, p1, Lcom/reandroid/dex/key/ProtoKey;

    if-eqz v0, :cond_4

    .line 249
    sget-object v0, Lcom/reandroid/dex/sections/SectionType;->PROTO_ID:Lcom/reandroid/dex/sections/SectionType;

    invoke-interface {p0, v0, p1}, Lcom/reandroid/dex/model/DexClassRepository;->contains(Lcom/reandroid/dex/sections/SectionType;Lcom/reandroid/dex/key/Key;)Z

    move-result p0

    return p0

    .line 251
    :cond_4
    instance-of v0, p1, Lcom/reandroid/dex/key/MethodKey;

    if-eqz v0, :cond_5

    .line 252
    sget-object v0, Lcom/reandroid/dex/sections/SectionType;->METHOD_ID:Lcom/reandroid/dex/sections/SectionType;

    invoke-interface {p0, v0, p1}, Lcom/reandroid/dex/model/DexClassRepository;->contains(Lcom/reandroid/dex/sections/SectionType;Lcom/reandroid/dex/key/Key;)Z

    move-result p0

    return p0

    .line 254
    :cond_5
    instance-of v0, p1, Lcom/reandroid/dex/key/TypeListKey;

    if-eqz v0, :cond_6

    .line 255
    sget-object v0, Lcom/reandroid/dex/sections/SectionType;->TYPE_LIST:Lcom/reandroid/dex/sections/SectionType;

    invoke-interface {p0, v0, p1}, Lcom/reandroid/dex/model/DexClassRepository;->contains(Lcom/reandroid/dex/sections/SectionType;Lcom/reandroid/dex/key/Key;)Z

    move-result p0

    return p0

    .line 257
    :cond_6
    instance-of v0, p1, Lcom/reandroid/dex/key/MethodHandleKey;

    if-eqz v0, :cond_7

    .line 258
    sget-object v0, Lcom/reandroid/dex/sections/SectionType;->METHOD_HANDLE:Lcom/reandroid/dex/sections/SectionType;

    invoke-interface {p0, v0, p1}, Lcom/reandroid/dex/model/DexClassRepository;->contains(Lcom/reandroid/dex/sections/SectionType;Lcom/reandroid/dex/key/Key;)Z

    move-result p0

    return p0

    .line 260
    :cond_7
    instance-of v0, p1, Lcom/reandroid/dex/key/CallSiteKey;

    if-eqz v0, :cond_8

    .line 261
    sget-object v0, Lcom/reandroid/dex/sections/SectionType;->CALL_SITE_ID:Lcom/reandroid/dex/sections/SectionType;

    invoke-interface {p0, v0, p1}, Lcom/reandroid/dex/model/DexClassRepository;->contains(Lcom/reandroid/dex/sections/SectionType;Lcom/reandroid/dex/key/Key;)Z

    move-result p0

    return p0

    .line 263
    :cond_8
    instance-of v0, p1, Lcom/reandroid/dex/key/AnnotationGroupKey;

    if-eqz v0, :cond_9

    .line 264
    sget-object v0, Lcom/reandroid/dex/sections/SectionType;->ANNOTATION_GROUP:Lcom/reandroid/dex/sections/SectionType;

    invoke-interface {p0, v0, p1}, Lcom/reandroid/dex/model/DexClassRepository;->contains(Lcom/reandroid/dex/sections/SectionType;Lcom/reandroid/dex/key/Key;)Z

    move-result p0

    return p0

    .line 266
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

    .line 233
    invoke-interface {p0, p1, p2}, Lcom/reandroid/dex/model/DexClassRepository;->getItems(Lcom/reandroid/dex/sections/SectionType;Lcom/reandroid/dex/key/Key;)Ljava/util/Iterator;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p0

    return p0
.end method

.method public containsClass(Lcom/reandroid/dex/key/TypeKey;)Z
    .locals 1

    .line 269
    sget-object v0, Lcom/reandroid/dex/sections/SectionType;->CLASS_ID:Lcom/reandroid/dex/sections/SectionType;

    invoke-interface {p0, v0, p1}, Lcom/reandroid/dex/model/DexClassRepository;->contains(Lcom/reandroid/dex/sections/SectionType;Lcom/reandroid/dex/key/Key;)Z

    move-result p0

    return p0
.end method

.method public edit()V
    .locals 2

    .line 539
    sget-object v0, Lcom/reandroid/dex/sections/SectionType;->CODE:Lcom/reandroid/dex/sections/SectionType;

    invoke-interface {p0, v0}, Lcom/reandroid/dex/model/DexClassRepository;->getItems(Lcom/reandroid/dex/sections/SectionType;)Ljava/util/Iterator;

    move-result-object v0

    new-instance v1, Lcom/reandroid/dex/model/DexClassRepository$$ExternalSyntheticLambda0;

    invoke-direct {v1}, Lcom/reandroid/dex/model/DexClassRepository$$ExternalSyntheticLambda0;-><init>()V

    invoke-static {v0, v1}, Lcom/reandroid/utils/collection/FilterIterator;->of(Ljava/util/Iterator;Ljava/util/function/Predicate;)Ljava/util/Iterator;

    move-result-object v0

    invoke-static {v0}, Lcom/reandroid/utils/collection/CollectionUtil;->walk(Ljava/util/Iterator;)V

    .line 541
    invoke-interface {p0}, Lcom/reandroid/dex/model/DexClassRepository;->getDexClasses()Ljava/util/Iterator;

    move-result-object p0

    .line 542
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 543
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

    .line 440
    invoke-virtual {p1}, Lcom/reandroid/dex/key/FieldKey;->getDeclaring()Lcom/reandroid/dex/key/TypeKey;

    move-result-object v0

    invoke-interface {p0, v0}, Lcom/reandroid/dex/model/DexClassRepository;->getDexClass(Lcom/reandroid/dex/key/TypeKey;)Lcom/reandroid/dex/model/DexClass;

    move-result-object v0

    if-nez v0, :cond_0

    .line 442
    invoke-static {}, Lcom/reandroid/utils/collection/EmptyIterator;->of()Lcom/reandroid/utils/collection/EmptyIterator;

    move-result-object p0

    return-object p0

    .line 444
    :cond_0
    invoke-virtual {v0, p1}, Lcom/reandroid/dex/model/DexClass;->getField(Lcom/reandroid/dex/key/FieldKey;)Lcom/reandroid/dex/model/DexField;

    move-result-object p1

    if-nez p1, :cond_1

    .line 446
    invoke-static {}, Lcom/reandroid/utils/collection/EmptyIterator;->of()Lcom/reandroid/utils/collection/EmptyIterator;

    move-result-object p0

    return-object p0

    .line 448
    :cond_1
    invoke-virtual {p1}, Lcom/reandroid/dex/model/DexField;->getDexClass()Lcom/reandroid/dex/model/DexClass;

    move-result-object v0

    .line 450
    invoke-virtual {p1}, Lcom/reandroid/dex/model/DexField;->getKey()Lcom/reandroid/dex/key/FieldKey;

    move-result-object p1

    .line 452
    invoke-virtual {v0}, Lcom/reandroid/dex/model/DexClass;->getKey()Lcom/reandroid/dex/key/TypeKey;

    move-result-object v0

    invoke-interface {p0, v0}, Lcom/reandroid/dex/model/DexClassRepository;->getSuccessorClasses(Lcom/reandroid/dex/key/TypeKey;)Ljava/util/Iterator;

    move-result-object p0

    new-instance v0, Lcom/reandroid/dex/model/DexClassRepository$$ExternalSyntheticLambda6;

    invoke-direct {v0, p1}, Lcom/reandroid/dex/model/DexClassRepository$$ExternalSyntheticLambda6;-><init>(Lcom/reandroid/dex/key/FieldKey;)V

    invoke-static {p0, v0}, Lcom/reandroid/utils/collection/ComputeIterator;->of(Ljava/util/Iterator;Ljava/util/function/Function;)Ljava/util/Iterator;

    move-result-object p0

    .line 462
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

    .line 473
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

    .line 477
    invoke-static {}, Lcom/reandroid/utils/collection/EmptyIterator;->of()Lcom/reandroid/utils/collection/EmptyIterator;

    move-result-object p0

    return-object p0

    .line 479
    :cond_0
    invoke-virtual {p1}, Lcom/reandroid/dex/key/MethodKey;->getDeclaring()Lcom/reandroid/dex/key/TypeKey;

    move-result-object v0

    invoke-interface {p0, v0}, Lcom/reandroid/dex/model/DexClassRepository;->getDexClass(Lcom/reandroid/dex/key/TypeKey;)Lcom/reandroid/dex/model/DexClass;

    move-result-object v0

    if-nez v0, :cond_1

    .line 481
    invoke-static {}, Lcom/reandroid/utils/collection/EmptyIterator;->of()Lcom/reandroid/utils/collection/EmptyIterator;

    move-result-object p0

    return-object p0

    .line 483
    :cond_1
    invoke-virtual {v0, p1}, Lcom/reandroid/dex/model/DexClass;->getMethods(Lcom/reandroid/dex/key/MethodKey;)Ljava/util/Iterator;

    move-result-object p1

    .line 484
    new-instance v0, Lcom/reandroid/dex/model/DexClassRepository$13;

    invoke-direct {v0, p0, p1}, Lcom/reandroid/dex/model/DexClassRepository$13;-><init>(Lcom/reandroid/dex/model/DexClassRepository;Ljava/util/Iterator;)V

    if-eqz p2, :cond_2

    .line 493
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

    .line 327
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

    .line 170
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

    .line 179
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

    .line 184
    invoke-interface {p0, p1}, Lcom/reandroid/dex/model/DexClassRepository;->getClonedItems(Lcom/reandroid/dex/sections/SectionType;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0

    .line 186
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

    .line 79
    invoke-interface {p0}, Lcom/reandroid/dex/model/DexClassRepository;->modules()Ljava/util/Iterator;

    move-result-object p0

    const/4 v0, 0x0

    .line 80
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 81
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

    .line 368
    invoke-virtual {p1}, Lcom/reandroid/dex/key/FieldKey;->getDeclaring()Lcom/reandroid/dex/key/TypeKey;

    move-result-object v0

    invoke-interface {p0, v0}, Lcom/reandroid/dex/model/DexClassRepository;->getDexClass(Lcom/reandroid/dex/key/TypeKey;)Lcom/reandroid/dex/model/DexClass;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 370
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/model/DexClass;->getDeclaredField(Lcom/reandroid/dex/key/FieldKey;)Lcom/reandroid/dex/model/DexField;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public getDeclaredField(Lcom/reandroid/dex/key/FieldKey;Z)Lcom/reandroid/dex/model/DexField;
    .locals 1

    .line 361
    invoke-virtual {p1}, Lcom/reandroid/dex/key/FieldKey;->getDeclaring()Lcom/reandroid/dex/key/TypeKey;

    move-result-object v0

    invoke-interface {p0, v0}, Lcom/reandroid/dex/model/DexClassRepository;->getDexClass(Lcom/reandroid/dex/key/TypeKey;)Lcom/reandroid/dex/model/DexClass;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 363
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

    .line 395
    new-instance v0, Lcom/reandroid/dex/model/DexClassRepository$11;

    invoke-interface {p0}, Lcom/reandroid/dex/model/DexClassRepository;->getDexClasses()Ljava/util/Iterator;

    move-result-object v1

    invoke-direct {v0, p0, v1}, Lcom/reandroid/dex/model/DexClassRepository$11;-><init>(Lcom/reandroid/dex/model/DexClassRepository;Ljava/util/Iterator;)V

    return-object v0
.end method

.method public getDeclaredMethod(Lcom/reandroid/dex/key/MethodKey;)Lcom/reandroid/dex/model/DexMethod;
    .locals 1

    .line 343
    invoke-virtual {p1}, Lcom/reandroid/dex/key/MethodKey;->getDeclaring()Lcom/reandroid/dex/key/TypeKey;

    move-result-object v0

    invoke-interface {p0, v0}, Lcom/reandroid/dex/model/DexClassRepository;->getDexClass(Lcom/reandroid/dex/key/TypeKey;)Lcom/reandroid/dex/model/DexClass;

    move-result-object p0

    if-eqz p0, :cond_1

    const/4 v0, 0x0

    .line 345
    invoke-virtual {p0, p1, v0}, Lcom/reandroid/dex/model/DexClass;->getDeclaredMethod(Lcom/reandroid/dex/key/MethodKey;Z)Lcom/reandroid/dex/model/DexMethod;

    move-result-object v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    .line 347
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

    .line 354
    invoke-virtual {p1}, Lcom/reandroid/dex/key/MethodKey;->getDeclaring()Lcom/reandroid/dex/key/TypeKey;

    move-result-object v0

    invoke-interface {p0, v0}, Lcom/reandroid/dex/model/DexClassRepository;->getDexClass(Lcom/reandroid/dex/key/TypeKey;)Lcom/reandroid/dex/model/DexClass;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 356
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

    .line 387
    new-instance v0, Lcom/reandroid/dex/model/DexClassRepository$10;

    invoke-interface {p0}, Lcom/reandroid/dex/model/DexClassRepository;->getDexClasses()Ljava/util/Iterator;

    move-result-object v1

    invoke-direct {v0, p0, v1}, Lcom/reandroid/dex/model/DexClassRepository$10;-><init>(Lcom/reandroid/dex/model/DexClassRepository;Ljava/util/Iterator;)V

    return-object v0
.end method

.method public getDexClass(Lcom/reandroid/dex/key/TypeKey;)Lcom/reandroid/dex/model/DexClass;
    .locals 1

    .line 98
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

    .line 331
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

    .line 115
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

    .line 334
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

    .line 123
    new-instance v0, Lcom/reandroid/dex/model/DexClassRepository$2;

    invoke-interface {p0}, Lcom/reandroid/dex/model/DexClassRepository;->modules()Ljava/util/Iterator;

    move-result-object v1

    invoke-direct {v0, p0, v1, p1}, Lcom/reandroid/dex/model/DexClassRepository$2;-><init>(Lcom/reandroid/dex/model/DexClassRepository;Ljava/util/Iterator;Ljava/util/function/Predicate;)V

    return-object v0
.end method

.method public getDexClassesCount()I
    .locals 1

    .line 86
    sget-object v0, Lcom/reandroid/dex/sections/SectionType;->CLASS_ID:Lcom/reandroid/dex/sections/SectionType;

    invoke-interface {p0, v0}, Lcom/reandroid/dex/model/DexClassRepository;->getCount(Lcom/reandroid/dex/sections/SectionType;)I

    move-result p0

    return p0
.end method

.method public getDexDeclaration(Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/model/DexDeclaration;
    .locals 1

    .line 375
    instance-of v0, p1, Lcom/reandroid/dex/key/TypeKey;

    if-eqz v0, :cond_0

    .line 376
    check-cast p1, Lcom/reandroid/dex/key/TypeKey;

    invoke-interface {p0, p1}, Lcom/reandroid/dex/model/DexClassRepository;->getDexClass(Lcom/reandroid/dex/key/TypeKey;)Lcom/reandroid/dex/model/DexClass;

    move-result-object p0

    return-object p0

    .line 378
    :cond_0
    instance-of v0, p1, Lcom/reandroid/dex/key/MethodKey;

    if-eqz v0, :cond_1

    .line 379
    check-cast p1, Lcom/reandroid/dex/key/MethodKey;

    invoke-interface {p0, p1}, Lcom/reandroid/dex/model/DexClassRepository;->getDeclaredMethod(Lcom/reandroid/dex/key/MethodKey;)Lcom/reandroid/dex/model/DexMethod;

    move-result-object p0

    return-object p0

    .line 381
    :cond_1
    instance-of v0, p1, Lcom/reandroid/dex/key/FieldKey;

    if-eqz v0, :cond_2

    .line 382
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

    .line 436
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

    .line 213
    invoke-interface {p0}, Lcom/reandroid/dex/model/DexClassRepository;->modules()Ljava/util/Iterator;

    move-result-object p0

    .line 214
    :cond_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 215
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

    .line 223
    invoke-interface {p0}, Lcom/reandroid/dex/model/DexClassRepository;->modules()Ljava/util/Iterator;

    move-result-object p0

    .line 224
    :cond_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 225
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

    .line 162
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

    .line 189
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

    .line 198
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

    .line 208
    invoke-interface {p0, p1}, Lcom/reandroid/dex/model/DexClassRepository;->getItems(Lcom/reandroid/dex/sections/SectionType;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0

    .line 210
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

    .line 515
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

    .line 506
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

    .line 503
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

    .line 337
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

    .line 340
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

    .line 154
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

    .line 465
    new-instance v0, Lcom/reandroid/dex/model/DexClassRepository$12;

    invoke-interface {p0}, Lcom/reandroid/dex/model/DexClassRepository;->modules()Ljava/util/Iterator;

    move-result-object v1

    invoke-direct {v0, p0, v1, p1}, Lcom/reandroid/dex/model/DexClassRepository$12;-><init>(Lcom/reandroid/dex/model/DexClassRepository;Ljava/util/Iterator;Lcom/reandroid/dex/key/TypeKey;)V

    return-object v0
.end method

.method public getVersion()I
    .locals 2

    .line 61
    invoke-interface {p0}, Lcom/reandroid/dex/model/DexClassRepository;->modules()Ljava/util/Iterator;

    move-result-object p0

    const/4 v0, 0x0

    .line 62
    :cond_0
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 63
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

    .line 425
    sget-object v0, Lcom/reandroid/dex/sections/SectionType;->ANNOTATION_ITEM:Lcom/reandroid/dex/sections/SectionType;

    new-instance v1, Lcom/reandroid/dex/model/DexClassRepository$$ExternalSyntheticLambda7;

    invoke-direct {v1, p1}, Lcom/reandroid/dex/model/DexClassRepository$$ExternalSyntheticLambda7;-><init>(Lcom/reandroid/dex/key/TypeKey;)V

    invoke-interface {p0, v0, v1}, Lcom/reandroid/dex/model/DexClassRepository;->removeEntries(Lcom/reandroid/dex/sections/SectionType;Ljava/util/function/Predicate;)Z

    move-result p0

    return p0
.end method

.method public removeClass(Lcom/reandroid/dex/key/TypeKey;)Z
    .locals 1

    .line 407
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

    .line 411
    invoke-interface {p0}, Lcom/reandroid/dex/model/DexClassRepository;->modules()Ljava/util/Iterator;

    move-result-object p0

    const/4 v0, 0x0

    .line 413
    :cond_0
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 414
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/reandroid/dex/model/DexClassModule;

    .line 415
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

    .line 422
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

    .line 273
    invoke-interface {p0}, Lcom/reandroid/dex/model/DexClassRepository;->modules()Ljava/util/Iterator;

    move-result-object p0

    const/4 v0, 0x0

    .line 275
    :cond_0
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 276
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/reandroid/dex/model/DexClassModule;

    .line 277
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

    .line 285
    invoke-interface {p0}, Lcom/reandroid/dex/model/DexClassRepository;->modules()Ljava/util/Iterator;

    move-result-object p0

    const/4 v0, 0x0

    .line 287
    :cond_0
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 288
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/reandroid/dex/model/DexClassModule;

    .line 289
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

    .line 297
    invoke-interface {p0}, Lcom/reandroid/dex/model/DexClassRepository;->modules()Ljava/util/Iterator;

    move-result-object p0

    const/4 v0, 0x0

    .line 299
    :cond_0
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 300
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/reandroid/dex/model/DexClassModule;

    .line 301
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

    .line 102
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

    .line 105
    :cond_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p0

    if-eqz p0, :cond_1

    .line 106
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

    .line 132
    new-instance v0, Lcom/reandroid/utils/collection/UniqueIterator;

    new-instance v1, Lcom/reandroid/dex/model/DexClassRepository$3;

    .line 133
    invoke-interface {p0}, Lcom/reandroid/dex/model/DexClassRepository;->getRootRepository()Lcom/reandroid/dex/model/DexClassRepository;

    move-result-object v2

    invoke-interface {v2}, Lcom/reandroid/dex/model/DexClassRepository;->modules()Ljava/util/Iterator;

    move-result-object v2

    invoke-direct {v1, p0, v2, p1}, Lcom/reandroid/dex/model/DexClassRepository$3;-><init>(Lcom/reandroid/dex/model/DexClassRepository;Ljava/util/Iterator;Lcom/reandroid/dex/key/TypeKey;)V

    invoke-direct {v0, v1}, Lcom/reandroid/utils/collection/UniqueIterator;-><init>(Ljava/util/Iterator;)V

    .line 139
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

    .line 143
    new-instance v0, Lcom/reandroid/utils/collection/UniqueIterator;

    new-instance v1, Lcom/reandroid/dex/model/DexClassRepository$4;

    .line 144
    invoke-interface {p0}, Lcom/reandroid/dex/model/DexClassRepository;->getRootRepository()Lcom/reandroid/dex/model/DexClassRepository;

    move-result-object v2

    invoke-interface {v2}, Lcom/reandroid/dex/model/DexClassRepository;->modules()Ljava/util/Iterator;

    move-result-object v2

    invoke-direct {v1, p0, v2, p1}, Lcom/reandroid/dex/model/DexClassRepository$4;-><init>(Lcom/reandroid/dex/model/DexClassRepository;Ljava/util/Iterator;Lcom/reandroid/dex/key/TypeKey;)V

    invoke-direct {v0, v1}, Lcom/reandroid/utils/collection/UniqueIterator;-><init>(Ljava/util/Iterator;)V

    .line 150
    invoke-interface {p0, p1}, Lcom/reandroid/dex/model/DexClassRepository;->getDexClass(Lcom/reandroid/dex/key/TypeKey;)Lcom/reandroid/dex/model/DexClass;

    move-result-object p0

    invoke-virtual {v0, p0}, Lcom/reandroid/utils/collection/UniqueIterator;->exclude(Ljava/lang/Object;)Lcom/reandroid/utils/collection/UniqueIterator;

    return-object v0
.end method

.method public setClassSourceFileAll()V
    .locals 1

    .line 529
    sget-object v0, Lcom/reandroid/dex/id/SourceFile;->SourceFile:Ljava/lang/String;

    invoke-interface {p0, v0}, Lcom/reandroid/dex/model/DexClassRepository;->setClassSourceFileAll(Ljava/lang/String;)V

    return-void
.end method

.method public setClassSourceFileAll(Ljava/lang/String;)V
    .locals 1

    .line 532
    sget-object v0, Lcom/reandroid/dex/sections/SectionType;->CLASS_ID:Lcom/reandroid/dex/sections/SectionType;

    invoke-interface {p0, v0}, Lcom/reandroid/dex/model/DexClassRepository;->getItems(Lcom/reandroid/dex/sections/SectionType;)Ljava/util/Iterator;

    move-result-object p0

    .line 533
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 534
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/dex/id/ClassId;

    .line 535
    invoke-virtual {v0, p1}, Lcom/reandroid/dex/id/ClassId;->setSourceFile(Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public setVersion(I)V
    .locals 1

    .line 71
    invoke-interface {p0}, Lcom/reandroid/dex/model/DexClassRepository;->modules()Ljava/util/Iterator;

    move-result-object p0

    .line 72
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 73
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

    .line 90
    invoke-interface {p0}, Lcom/reandroid/dex/model/DexClassRepository;->modules()Ljava/util/Iterator;

    move-result-object p0

    const/4 v0, 0x0

    .line 91
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 92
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

    .line 317
    invoke-interface {p0}, Lcom/reandroid/dex/model/DexClassRepository;->modules()Ljava/util/Iterator;

    move-result-object p0

    const/4 v0, 0x0

    .line 318
    :cond_0
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 319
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

    .line 403
    new-instance v0, Lcom/reandroid/dex/model/DexIntegerVisitor;

    invoke-direct {v0, p0}, Lcom/reandroid/dex/model/DexIntegerVisitor;-><init>(Lcom/reandroid/dex/model/DexClassRepository;)V

    return-object v0
.end method
