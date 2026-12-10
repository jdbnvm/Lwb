.class Lorg/jf/dexlib2/writer/builder/BuilderStringPool;
.super Ljava/lang/Object;
.source "BuilderStringPool.java"

# interfaces
.implements Lorg/jf/dexlib2/writer/StringSection;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lorg/jf/dexlib2/writer/StringSection<",
        "Lorg/jf/dexlib2/writer/builder/BuilderStringReference;",
        "Lorg/jf/dexlib2/writer/builder/BuilderStringReference;",
        ">;"
    }
.end annotation


# instance fields
.field private final internedItems:Ljava/util/concurrent/ConcurrentMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ConcurrentMap<",
            "Ljava/lang/String;",
            "Lorg/jf/dexlib2/writer/builder/BuilderStringReference;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>()V
    .locals 1

    .line 44
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 45
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object v0, p0, Lorg/jf/dexlib2/writer/builder/BuilderStringPool;->internedItems:Ljava/util/concurrent/ConcurrentMap;

    return-void
.end method


# virtual methods
.method public getItemCount()I
    .locals 0

    .line 98
    iget-object p0, p0, Lorg/jf/dexlib2/writer/builder/BuilderStringPool;->internedItems:Ljava/util/concurrent/ConcurrentMap;

    invoke-interface {p0}, Ljava/util/concurrent/ConcurrentMap;->size()I

    move-result p0

    return p0
.end method

.method public bridge synthetic getItemIndex(Ljava/lang/Object;)I
    .locals 0

    .line 44
    check-cast p1, Lorg/jf/dexlib2/writer/builder/BuilderStringReference;

    invoke-virtual {p0, p1}, Lorg/jf/dexlib2/writer/builder/BuilderStringPool;->getItemIndex(Lorg/jf/dexlib2/writer/builder/BuilderStringReference;)I

    move-result p0

    return p0
.end method

.method public bridge synthetic getItemIndex(Lorg/jf/dexlib2/iface/reference/StringReference;)I
    .locals 0

    .line 44
    check-cast p1, Lorg/jf/dexlib2/writer/builder/BuilderStringReference;

    invoke-virtual {p0, p1}, Lorg/jf/dexlib2/writer/builder/BuilderStringPool;->getItemIndex(Lorg/jf/dexlib2/writer/builder/BuilderStringReference;)I

    move-result p0

    return p0
.end method

.method public getItemIndex(Lorg/jf/dexlib2/writer/builder/BuilderStringReference;)I
    .locals 0

    .line 72
    iget p0, p1, Lorg/jf/dexlib2/writer/builder/BuilderStringReference;->index:I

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
            "Lorg/jf/dexlib2/writer/builder/BuilderStringReference;",
            "Ljava/lang/Integer;",
            ">;>;"
        }
    .end annotation

    .line 83
    new-instance v0, Lorg/jf/dexlib2/writer/builder/BuilderStringPool$1;

    iget-object v1, p0, Lorg/jf/dexlib2/writer/builder/BuilderStringPool;->internedItems:Ljava/util/concurrent/ConcurrentMap;

    invoke-interface {v1}, Ljava/util/concurrent/ConcurrentMap;->values()Ljava/util/Collection;

    move-result-object v1

    invoke-direct {v0, p0, v1}, Lorg/jf/dexlib2/writer/builder/BuilderStringPool$1;-><init>(Lorg/jf/dexlib2/writer/builder/BuilderStringPool;Ljava/util/Collection;)V

    return-object v0
.end method

.method public bridge synthetic getNullableItemIndex(Ljava/lang/Object;)I
    .locals 0

    .line 44
    check-cast p1, Lorg/jf/dexlib2/writer/builder/BuilderStringReference;

    invoke-virtual {p0, p1}, Lorg/jf/dexlib2/writer/builder/BuilderStringPool;->getNullableItemIndex(Lorg/jf/dexlib2/writer/builder/BuilderStringReference;)I

    move-result p0

    return p0
.end method

.method public getNullableItemIndex(Lorg/jf/dexlib2/writer/builder/BuilderStringReference;)I
    .locals 0

    if-nez p1, :cond_0

    const/4 p0, -0x1

    return p0

    .line 67
    :cond_0
    iget p0, p1, Lorg/jf/dexlib2/writer/builder/BuilderStringReference;->index:I

    return p0
.end method

.method public hasJumboIndexes()Z
    .locals 1

    .line 77
    iget-object p0, p0, Lorg/jf/dexlib2/writer/builder/BuilderStringPool;->internedItems:Ljava/util/concurrent/ConcurrentMap;

    invoke-interface {p0}, Ljava/util/concurrent/ConcurrentMap;->size()I

    move-result p0

    const/high16 v0, 0x10000

    if-le p0, v0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method internNullableString(Ljava/lang/String;)Lorg/jf/dexlib2/writer/builder/BuilderStringReference;
    .locals 0

    if-nez p1, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 62
    :cond_0
    invoke-virtual {p0, p1}, Lorg/jf/dexlib2/writer/builder/BuilderStringPool;->internString(Ljava/lang/String;)Lorg/jf/dexlib2/writer/builder/BuilderStringReference;

    move-result-object p0

    return-object p0
.end method

.method internString(Ljava/lang/String;)Lorg/jf/dexlib2/writer/builder/BuilderStringReference;
    .locals 1

    .line 49
    iget-object v0, p0, Lorg/jf/dexlib2/writer/builder/BuilderStringPool;->internedItems:Ljava/util/concurrent/ConcurrentMap;

    invoke-interface {v0, p1}, Ljava/util/concurrent/ConcurrentMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/jf/dexlib2/writer/builder/BuilderStringReference;

    if-eqz v0, :cond_0

    return-object v0

    .line 53
    :cond_0
    new-instance v0, Lorg/jf/dexlib2/writer/builder/BuilderStringReference;

    invoke-direct {v0, p1}, Lorg/jf/dexlib2/writer/builder/BuilderStringReference;-><init>(Ljava/lang/String;)V

    .line 54
    iget-object p0, p0, Lorg/jf/dexlib2/writer/builder/BuilderStringPool;->internedItems:Ljava/util/concurrent/ConcurrentMap;

    invoke-interface {p0, p1, v0}, Ljava/util/concurrent/ConcurrentMap;->putIfAbsent(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lorg/jf/dexlib2/writer/builder/BuilderStringReference;

    if-nez p0, :cond_1

    return-object v0

    :cond_1
    return-object p0
.end method
