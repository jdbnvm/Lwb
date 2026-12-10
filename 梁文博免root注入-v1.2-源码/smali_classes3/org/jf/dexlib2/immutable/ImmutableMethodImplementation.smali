.class public Lorg/jf/dexlib2/immutable/ImmutableMethodImplementation;
.super Ljava/lang/Object;

# interfaces
.implements Lorg/jf/dexlib2/iface/MethodImplementation;


# instance fields
.field protected final debugItems:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "+",
            "Lorg/jf/dexlib2/immutable/debug/ImmutableDebugItem;",
            ">;"
        }
    .end annotation
.end field

.field protected final instructions:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "+",
            "Lorg/jf/dexlib2/immutable/instruction/ImmutableInstruction;",
            ">;"
        }
    .end annotation
.end field

.field protected final registerCount:I

.field protected final tryBlocks:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "+",
            "Lorg/jf/dexlib2/immutable/ImmutableTryBlock;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(ILjava/lang/Iterable;Ljava/util/List;Ljava/lang/Iterable;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/lang/Iterable<",
            "+",
            "Lorg/jf/dexlib2/iface/instruction/Instruction;",
            ">;",
            "Ljava/util/List<",
            "+",
            "Lorg/jf/dexlib2/iface/TryBlock<",
            "+",
            "Lorg/jf/dexlib2/iface/ExceptionHandler;",
            ">;>;",
            "Ljava/lang/Iterable<",
            "+",
            "Lorg/jf/dexlib2/iface/debug/DebugItem;",
            ">;)V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lorg/jf/dexlib2/immutable/ImmutableMethodImplementation;->registerCount:I

    invoke-static {p2}, Lorg/jf/dexlib2/immutable/instruction/ImmutableInstruction;->immutableListOf(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object p1

    iput-object p1, p0, Lorg/jf/dexlib2/immutable/ImmutableMethodImplementation;->instructions:Ljava/util/List;

    invoke-static {p3}, Lorg/jf/dexlib2/immutable/ImmutableTryBlock;->immutableListOf(Ljava/util/List;)Ljava/util/List;

    move-result-object p1

    iput-object p1, p0, Lorg/jf/dexlib2/immutable/ImmutableMethodImplementation;->tryBlocks:Ljava/util/List;

    invoke-static {p4}, Lorg/jf/dexlib2/immutable/debug/ImmutableDebugItem;->immutableListOf(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object p1

    iput-object p1, p0, Lorg/jf/dexlib2/immutable/ImmutableMethodImplementation;->debugItems:Ljava/util/List;

    return-void
.end method

.method public constructor <init>(ILjava/util/List;Ljava/util/List;Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/List<",
            "+",
            "Lorg/jf/dexlib2/immutable/instruction/ImmutableInstruction;",
            ">;",
            "Ljava/util/List<",
            "+",
            "Lorg/jf/dexlib2/immutable/ImmutableTryBlock;",
            ">;",
            "Ljava/util/List<",
            "+",
            "Lorg/jf/dexlib2/immutable/debug/ImmutableDebugItem;",
            ">;)V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lorg/jf/dexlib2/immutable/ImmutableMethodImplementation;->registerCount:I

    invoke-static {p2}, Lorg/jf/util/ImmutableUtils;->nullToEmptyList(Ljava/util/List;)Ljava/util/List;

    move-result-object p1

    iput-object p1, p0, Lorg/jf/dexlib2/immutable/ImmutableMethodImplementation;->instructions:Ljava/util/List;

    invoke-static {p3}, Lorg/jf/util/ImmutableUtils;->nullToEmptyList(Ljava/util/List;)Ljava/util/List;

    move-result-object p1

    iput-object p1, p0, Lorg/jf/dexlib2/immutable/ImmutableMethodImplementation;->tryBlocks:Ljava/util/List;

    invoke-static {p4}, Lorg/jf/util/ImmutableUtils;->nullToEmptyList(Ljava/util/List;)Ljava/util/List;

    move-result-object p1

    iput-object p1, p0, Lorg/jf/dexlib2/immutable/ImmutableMethodImplementation;->debugItems:Ljava/util/List;

    return-void
.end method

.method public static of(Lorg/jf/dexlib2/iface/MethodImplementation;)Lorg/jf/dexlib2/immutable/ImmutableMethodImplementation;
    .locals 4

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    :cond_0
    instance-of v0, p0, Lorg/jf/dexlib2/immutable/ImmutableMethodImplementation;

    if-eqz v0, :cond_1

    check-cast p0, Lorg/jf/dexlib2/immutable/ImmutableMethodImplementation;

    return-object p0

    :cond_1
    new-instance v0, Lorg/jf/dexlib2/immutable/ImmutableMethodImplementation;

    invoke-interface {p0}, Lorg/jf/dexlib2/iface/MethodImplementation;->getRegisterCount()I

    move-result v1

    invoke-interface {p0}, Lorg/jf/dexlib2/iface/MethodImplementation;->getInstructions()Ljava/lang/Iterable;

    move-result-object v2

    invoke-interface {p0}, Lorg/jf/dexlib2/iface/MethodImplementation;->getTryBlocks()Ljava/util/List;

    move-result-object v3

    invoke-interface {p0}, Lorg/jf/dexlib2/iface/MethodImplementation;->getDebugItems()Ljava/lang/Iterable;

    move-result-object p0

    invoke-direct {v0, v1, v2, v3, p0}, Lorg/jf/dexlib2/immutable/ImmutableMethodImplementation;-><init>(ILjava/lang/Iterable;Ljava/util/List;Ljava/lang/Iterable;)V

    return-object v0
.end method


# virtual methods
.method public bridge synthetic getDebugItems()Ljava/lang/Iterable;
    .locals 0

    invoke-virtual {p0}, Lorg/jf/dexlib2/immutable/ImmutableMethodImplementation;->getDebugItems()Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public getDebugItems()Ljava/util/List;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "+",
            "Lorg/jf/dexlib2/immutable/debug/ImmutableDebugItem;",
            ">;"
        }
    .end annotation

    iget-object p0, p0, Lorg/jf/dexlib2/immutable/ImmutableMethodImplementation;->debugItems:Ljava/util/List;

    return-object p0
.end method

.method public bridge synthetic getInstructions()Ljava/lang/Iterable;
    .locals 0

    invoke-virtual {p0}, Lorg/jf/dexlib2/immutable/ImmutableMethodImplementation;->getInstructions()Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public getInstructions()Ljava/util/List;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "+",
            "Lorg/jf/dexlib2/immutable/instruction/ImmutableInstruction;",
            ">;"
        }
    .end annotation

    iget-object p0, p0, Lorg/jf/dexlib2/immutable/ImmutableMethodImplementation;->instructions:Ljava/util/List;

    return-object p0
.end method

.method public getRegisterCount()I
    .locals 0

    iget p0, p0, Lorg/jf/dexlib2/immutable/ImmutableMethodImplementation;->registerCount:I

    return p0
.end method

.method public getTryBlocks()Ljava/util/List;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "+",
            "Lorg/jf/dexlib2/immutable/ImmutableTryBlock;",
            ">;"
        }
    .end annotation

    iget-object p0, p0, Lorg/jf/dexlib2/immutable/ImmutableMethodImplementation;->tryBlocks:Ljava/util/List;

    return-object p0
.end method
