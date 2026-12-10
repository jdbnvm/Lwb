.class Lorg/jf/dexlib2/writer/builder/BuilderTypeListPool;
.super Lorg/jf/dexlib2/writer/builder/BaseBuilderPool;
.source "BuilderTypeListPool.java"

# interfaces
.implements Lorg/jf/dexlib2/writer/TypeListSection;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lorg/jf/dexlib2/writer/builder/BaseBuilderPool;",
        "Lorg/jf/dexlib2/writer/TypeListSection<",
        "Lorg/jf/dexlib2/writer/builder/BuilderTypeReference;",
        "Lorg/jf/dexlib2/writer/builder/BuilderTypeList;",
        ">;"
    }
.end annotation


# instance fields
.field private final internedItems:Ljava/util/concurrent/ConcurrentMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ConcurrentMap<",
            "Ljava/util/List<",
            "+",
            "Ljava/lang/CharSequence;",
            ">;",
            "Lorg/jf/dexlib2/writer/builder/BuilderTypeList;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lorg/jf/dexlib2/writer/builder/DexBuilder;)V
    .locals 0

    .line 54
    invoke-direct {p0, p1}, Lorg/jf/dexlib2/writer/builder/BaseBuilderPool;-><init>(Lorg/jf/dexlib2/writer/builder/DexBuilder;)V

    .line 49
    new-instance p1, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {p1}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object p1, p0, Lorg/jf/dexlib2/writer/builder/BuilderTypeListPool;->internedItems:Ljava/util/concurrent/ConcurrentMap;

    return-void
.end method


# virtual methods
.method public bridge synthetic getItemOffset(Ljava/lang/Object;)I
    .locals 0

    .line 48
    check-cast p1, Lorg/jf/dexlib2/writer/builder/BuilderTypeList;

    invoke-virtual {p0, p1}, Lorg/jf/dexlib2/writer/builder/BuilderTypeListPool;->getItemOffset(Lorg/jf/dexlib2/writer/builder/BuilderTypeList;)I

    move-result p0

    return p0
.end method

.method public getItemOffset(Lorg/jf/dexlib2/writer/builder/BuilderTypeList;)I
    .locals 0

    .line 94
    iget p0, p1, Lorg/jf/dexlib2/writer/builder/BuilderTypeList;->offset:I

    return p0
.end method

.method public getItems()Ljava/util/Collection;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Collection<",
            "+",
            "Ljava/util/Map$Entry<",
            "+",
            "Lorg/jf/dexlib2/writer/builder/BuilderTypeList;",
            "Ljava/lang/Integer;",
            ">;>;"
        }
    .end annotation

    .line 100
    new-instance v0, Lorg/jf/dexlib2/writer/builder/BuilderTypeListPool$2;

    iget-object v1, p0, Lorg/jf/dexlib2/writer/builder/BuilderTypeListPool;->internedItems:Ljava/util/concurrent/ConcurrentMap;

    invoke-interface {v1}, Ljava/util/concurrent/ConcurrentMap;->values()Ljava/util/Collection;

    move-result-object v1

    invoke-direct {v0, p0, v1}, Lorg/jf/dexlib2/writer/builder/BuilderTypeListPool$2;-><init>(Lorg/jf/dexlib2/writer/builder/BuilderTypeListPool;Ljava/util/Collection;)V

    return-object v0
.end method

.method public bridge synthetic getNullableItemOffset(Ljava/lang/Object;)I
    .locals 0

    .line 48
    check-cast p1, Lorg/jf/dexlib2/writer/builder/BuilderTypeList;

    invoke-virtual {p0, p1}, Lorg/jf/dexlib2/writer/builder/BuilderTypeListPool;->getNullableItemOffset(Lorg/jf/dexlib2/writer/builder/BuilderTypeList;)I

    move-result p0

    return p0
.end method

.method public getNullableItemOffset(Lorg/jf/dexlib2/writer/builder/BuilderTypeList;)I
    .locals 0

    if-eqz p1, :cond_0

    .line 83
    invoke-virtual {p1}, Lorg/jf/dexlib2/writer/builder/BuilderTypeList;->size()I

    move-result p0

    if-eqz p0, :cond_0

    iget p0, p1, Lorg/jf/dexlib2/writer/builder/BuilderTypeList;->offset:I

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public bridge synthetic getTypes(Ljava/lang/Object;)Ljava/util/Collection;
    .locals 0

    .line 48
    check-cast p1, Lorg/jf/dexlib2/writer/builder/BuilderTypeList;

    invoke-virtual {p0, p1}, Lorg/jf/dexlib2/writer/builder/BuilderTypeListPool;->getTypes(Lorg/jf/dexlib2/writer/builder/BuilderTypeList;)Ljava/util/Collection;

    move-result-object p0

    return-object p0
.end method

.method public getTypes(Lorg/jf/dexlib2/writer/builder/BuilderTypeList;)Ljava/util/Collection;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/jf/dexlib2/writer/builder/BuilderTypeList;",
            ")",
            "Ljava/util/Collection<",
            "+",
            "Lorg/jf/dexlib2/writer/builder/BuilderTypeReference;",
            ">;"
        }
    .end annotation

    if-nez p1, :cond_0

    .line 89
    sget-object p0, Lorg/jf/dexlib2/writer/builder/BuilderTypeList;->EMPTY:Lorg/jf/dexlib2/writer/builder/BuilderTypeList;

    return-object p0

    :cond_0
    iget-object p0, p1, Lorg/jf/dexlib2/writer/builder/BuilderTypeList;->types:Ljava/util/List;

    return-object p0
.end method

.method public internTypeList(Ljava/util/List;)Lorg/jf/dexlib2/writer/builder/BuilderTypeList;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "+",
            "Ljava/lang/CharSequence;",
            ">;)",
            "Lorg/jf/dexlib2/writer/builder/BuilderTypeList;"
        }
    .end annotation

    if-eqz p1, :cond_2

    .line 59
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    if-eqz v0, :cond_2

    .line 63
    iget-object v0, p0, Lorg/jf/dexlib2/writer/builder/BuilderTypeListPool;->internedItems:Ljava/util/concurrent/ConcurrentMap;

    invoke-interface {v0, p1}, Ljava/util/concurrent/ConcurrentMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/jf/dexlib2/writer/builder/BuilderTypeList;

    if-eqz v0, :cond_0

    return-object v0

    .line 68
    :cond_0
    new-instance v0, Lorg/jf/dexlib2/writer/builder/BuilderTypeList;

    new-instance v1, Lorg/jf/dexlib2/writer/builder/BuilderTypeListPool$1;

    invoke-direct {v1, p0}, Lorg/jf/dexlib2/writer/builder/BuilderTypeListPool$1;-><init>(Lorg/jf/dexlib2/writer/builder/BuilderTypeListPool;)V

    .line 69
    invoke-static {p1, v1}, Lorg/jf/util/collection/Iterables;->transform(Ljava/lang/Iterable;Ljava/util/function/Function;)Ljava/lang/Iterable;

    move-result-object p1

    invoke-static {p1}, Lorg/jf/util/collection/ListUtil;->copyOf(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object p1

    invoke-direct {v0, p1}, Lorg/jf/dexlib2/writer/builder/BuilderTypeList;-><init>(Ljava/util/List;)V

    .line 77
    iget-object p0, p0, Lorg/jf/dexlib2/writer/builder/BuilderTypeListPool;->internedItems:Ljava/util/concurrent/ConcurrentMap;

    invoke-interface {p0, v0, v0}, Ljava/util/concurrent/ConcurrentMap;->putIfAbsent(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lorg/jf/dexlib2/writer/builder/BuilderTypeList;

    if-nez p0, :cond_1

    return-object v0

    :cond_1
    return-object p0

    .line 60
    :cond_2
    sget-object p0, Lorg/jf/dexlib2/writer/builder/BuilderTypeList;->EMPTY:Lorg/jf/dexlib2/writer/builder/BuilderTypeList;

    return-object p0
.end method
