.class public Lorg/jf/dexlib2/writer/builder/BuilderMethodHandlePool;
.super Lorg/jf/dexlib2/writer/builder/BaseBuilderPool;
.source "BuilderMethodHandlePool.java"

# interfaces
.implements Lorg/jf/dexlib2/writer/MethodHandleSection;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lorg/jf/dexlib2/writer/builder/BaseBuilderPool;",
        "Lorg/jf/dexlib2/writer/MethodHandleSection<",
        "Lorg/jf/dexlib2/writer/builder/BuilderMethodHandleReference;",
        "Lorg/jf/dexlib2/writer/builder/BuilderFieldReference;",
        "Lorg/jf/dexlib2/writer/builder/BuilderMethodReference;",
        ">;"
    }
.end annotation


# instance fields
.field private final internedItems:Ljava/util/concurrent/ConcurrentMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ConcurrentMap<",
            "Lorg/jf/dexlib2/iface/reference/MethodHandleReference;",
            "Lorg/jf/dexlib2/writer/builder/BuilderMethodHandleReference;",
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

    iput-object p1, p0, Lorg/jf/dexlib2/writer/builder/BuilderMethodHandlePool;->internedItems:Ljava/util/concurrent/ConcurrentMap;

    return-void
.end method


# virtual methods
.method public bridge synthetic getFieldReference(Lorg/jf/dexlib2/iface/reference/MethodHandleReference;)Lorg/jf/dexlib2/iface/reference/FieldReference;
    .locals 0

    .line 47
    check-cast p1, Lorg/jf/dexlib2/writer/builder/BuilderMethodHandleReference;

    invoke-virtual {p0, p1}, Lorg/jf/dexlib2/writer/builder/BuilderMethodHandlePool;->getFieldReference(Lorg/jf/dexlib2/writer/builder/BuilderMethodHandleReference;)Lorg/jf/dexlib2/writer/builder/BuilderFieldReference;

    move-result-object p0

    return-object p0
.end method

.method public getFieldReference(Lorg/jf/dexlib2/writer/builder/BuilderMethodHandleReference;)Lorg/jf/dexlib2/writer/builder/BuilderFieldReference;
    .locals 0

    .line 93
    invoke-virtual {p1}, Lorg/jf/dexlib2/writer/builder/BuilderMethodHandleReference;->getMemberReference()Lorg/jf/dexlib2/writer/builder/BuilderReference;

    move-result-object p0

    check-cast p0, Lorg/jf/dexlib2/writer/builder/BuilderFieldReference;

    return-object p0
.end method

.method public getItemCount()I
    .locals 0

    .line 126
    iget-object p0, p0, Lorg/jf/dexlib2/writer/builder/BuilderMethodHandlePool;->internedItems:Ljava/util/concurrent/ConcurrentMap;

    invoke-interface {p0}, Ljava/util/concurrent/ConcurrentMap;->size()I

    move-result p0

    return p0
.end method

.method public bridge synthetic getItemIndex(Ljava/lang/Object;)I
    .locals 0

    .line 47
    check-cast p1, Lorg/jf/dexlib2/writer/builder/BuilderMethodHandleReference;

    invoke-virtual {p0, p1}, Lorg/jf/dexlib2/writer/builder/BuilderMethodHandlePool;->getItemIndex(Lorg/jf/dexlib2/writer/builder/BuilderMethodHandleReference;)I

    move-result p0

    return p0
.end method

.method public getItemIndex(Lorg/jf/dexlib2/writer/builder/BuilderMethodHandleReference;)I
    .locals 0

    .line 103
    iget p0, p1, Lorg/jf/dexlib2/writer/builder/BuilderMethodHandleReference;->index:I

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
            "Lorg/jf/dexlib2/writer/builder/BuilderMethodHandleReference;",
            "Ljava/lang/Integer;",
            ">;>;"
        }
    .end annotation

    .line 109
    new-instance v0, Lorg/jf/dexlib2/writer/builder/BuilderMethodHandlePool$1;

    iget-object v1, p0, Lorg/jf/dexlib2/writer/builder/BuilderMethodHandlePool;->internedItems:Ljava/util/concurrent/ConcurrentMap;

    invoke-interface {v1}, Ljava/util/concurrent/ConcurrentMap;->values()Ljava/util/Collection;

    move-result-object v1

    invoke-direct {v0, p0, v1}, Lorg/jf/dexlib2/writer/builder/BuilderMethodHandlePool$1;-><init>(Lorg/jf/dexlib2/writer/builder/BuilderMethodHandlePool;Ljava/util/Collection;)V

    return-object v0
.end method

.method public bridge synthetic getMethodReference(Lorg/jf/dexlib2/iface/reference/MethodHandleReference;)Lorg/jf/dexlib2/iface/reference/MethodReference;
    .locals 0

    .line 47
    check-cast p1, Lorg/jf/dexlib2/writer/builder/BuilderMethodHandleReference;

    invoke-virtual {p0, p1}, Lorg/jf/dexlib2/writer/builder/BuilderMethodHandlePool;->getMethodReference(Lorg/jf/dexlib2/writer/builder/BuilderMethodHandleReference;)Lorg/jf/dexlib2/writer/builder/BuilderMethodReference;

    move-result-object p0

    return-object p0
.end method

.method public getMethodReference(Lorg/jf/dexlib2/writer/builder/BuilderMethodHandleReference;)Lorg/jf/dexlib2/writer/builder/BuilderMethodReference;
    .locals 0

    .line 98
    invoke-virtual {p1}, Lorg/jf/dexlib2/writer/builder/BuilderMethodHandleReference;->getMemberReference()Lorg/jf/dexlib2/writer/builder/BuilderReference;

    move-result-object p0

    check-cast p0, Lorg/jf/dexlib2/writer/builder/BuilderMethodReference;

    return-object p0
.end method

.method public internMethodHandle(Lorg/jf/dexlib2/iface/reference/MethodHandleReference;)Lorg/jf/dexlib2/writer/builder/BuilderMethodHandleReference;
    .locals 2

    .line 58
    iget-object v0, p0, Lorg/jf/dexlib2/writer/builder/BuilderMethodHandlePool;->internedItems:Ljava/util/concurrent/ConcurrentMap;

    invoke-interface {v0, p1}, Ljava/util/concurrent/ConcurrentMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/jf/dexlib2/writer/builder/BuilderMethodHandleReference;

    if-eqz v0, :cond_0

    return-object v0

    .line 64
    :cond_0
    invoke-interface {p1}, Lorg/jf/dexlib2/iface/reference/MethodHandleReference;->getMethodHandleType()I

    move-result v0

    packed-switch v0, :pswitch_data_0

    .line 81
    new-instance p0, Lorg/jf/util/ExceptionWithContext;

    .line 82
    invoke-interface {p1}, Lorg/jf/dexlib2/iface/reference/MethodHandleReference;->getMethodHandleType()I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    const-string v0, "Invalid method handle type: %d"

    invoke-direct {p0, v0, p1}, Lorg/jf/util/ExceptionWithContext;-><init>(Ljava/lang/String;[Ljava/lang/Object;)V

    throw p0

    .line 77
    :pswitch_0
    iget-object v0, p0, Lorg/jf/dexlib2/writer/builder/BuilderMethodHandlePool;->dexBuilder:Lorg/jf/dexlib2/writer/builder/DexBuilder;

    .line 78
    invoke-interface {p1}, Lorg/jf/dexlib2/iface/reference/MethodHandleReference;->getMemberReference()Lorg/jf/dexlib2/iface/reference/Reference;

    move-result-object v1

    check-cast v1, Lorg/jf/dexlib2/iface/reference/MethodReference;

    .line 77
    invoke-virtual {v0, v1}, Lorg/jf/dexlib2/writer/builder/DexBuilder;->internMethodReference(Lorg/jf/dexlib2/iface/reference/MethodReference;)Lorg/jf/dexlib2/writer/builder/BuilderMethodReference;

    move-result-object v0

    goto :goto_0

    .line 69
    :pswitch_1
    iget-object v0, p0, Lorg/jf/dexlib2/writer/builder/BuilderMethodHandlePool;->dexBuilder:Lorg/jf/dexlib2/writer/builder/DexBuilder;

    .line 70
    invoke-interface {p1}, Lorg/jf/dexlib2/iface/reference/MethodHandleReference;->getMemberReference()Lorg/jf/dexlib2/iface/reference/Reference;

    move-result-object v1

    check-cast v1, Lorg/jf/dexlib2/iface/reference/FieldReference;

    .line 69
    invoke-virtual {v0, v1}, Lorg/jf/dexlib2/writer/builder/DexBuilder;->internFieldReference(Lorg/jf/dexlib2/iface/reference/FieldReference;)Lorg/jf/dexlib2/writer/builder/BuilderFieldReference;

    move-result-object v0

    .line 85
    :goto_0
    new-instance v1, Lorg/jf/dexlib2/writer/builder/BuilderMethodHandleReference;

    invoke-interface {p1}, Lorg/jf/dexlib2/iface/reference/MethodHandleReference;->getMethodHandleType()I

    move-result p1

    invoke-direct {v1, p1, v0}, Lorg/jf/dexlib2/writer/builder/BuilderMethodHandleReference;-><init>(ILorg/jf/dexlib2/writer/builder/BuilderReference;)V

    .line 87
    iget-object p0, p0, Lorg/jf/dexlib2/writer/builder/BuilderMethodHandlePool;->internedItems:Ljava/util/concurrent/ConcurrentMap;

    invoke-interface {p0, v1, v1}, Ljava/util/concurrent/ConcurrentMap;->putIfAbsent(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lorg/jf/dexlib2/writer/builder/BuilderMethodHandleReference;

    if-nez p0, :cond_1

    return-object v1

    :cond_1
    return-object p0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
    .end packed-switch
.end method
