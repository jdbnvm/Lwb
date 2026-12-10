.class public Lorg/jf/dexlib2/immutable/ImmutableMethodImplementation;
.super Ljava/lang/Object;
.source "ImmutableMethodImplementation.java"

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

    .line 59
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 60
    iput p1, p0, Lorg/jf/dexlib2/immutable/ImmutableMethodImplementation;->registerCount:I

    .line 61
    invoke-static {p2}, Lorg/jf/dexlib2/immutable/instruction/ImmutableInstruction;->immutableListOf(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object p1

    iput-object p1, p0, Lorg/jf/dexlib2/immutable/ImmutableMethodImplementation;->instructions:Ljava/util/List;

    .line 62
    invoke-static {p3}, Lorg/jf/dexlib2/immutable/ImmutableTryBlock;->immutableListOf(Ljava/util/List;)Ljava/util/List;

    move-result-object p1

    iput-object p1, p0, Lorg/jf/dexlib2/immutable/ImmutableMethodImplementation;->tryBlocks:Ljava/util/List;

    .line 63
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

    .line 69
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 70
    iput p1, p0, Lorg/jf/dexlib2/immutable/ImmutableMethodImplementation;->registerCount:I

    .line 71
    invoke-static {p2}, Lorg/jf/util/ImmutableUtils;->nullToEmptyList(Ljava/util/List;)Ljava/util/List;

    move-result-object p1

    iput-object p1, p0, Lorg/jf/dexlib2/immutable/ImmutableMethodImplementation;->instructions:Ljava/util/List;

    .line 72
    invoke-static {p3}, Lorg/jf/util/ImmutableUtils;->nullToEmptyList(Ljava/util/List;)Ljava/util/List;

    move-result-object p1

    iput-object p1, p0, Lorg/jf/dexlib2/immutable/ImmutableMethodImplementation;->tryBlocks:Ljava/util/List;

    .line 73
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

    .line 81
    :cond_0
    instance-of v0, p0, Lorg/jf/dexlib2/immutable/ImmutableMethodImplementation;

    if-eqz v0, :cond_1

    .line 82
    check-cast p0, Lorg/jf/dexlib2/immutable/ImmutableMethodImplementation;

    return-object p0

    .line 84
    :cond_1
    new-instance v0, Lorg/jf/dexlib2/immutable/ImmutableMethodImplementation;

    .line 85
    invoke-interface {p0}, Lorg/jf/dexlib2/iface/MethodImplementation;->getRegisterCount()I

    move-result v1

    .line 86
    invoke-interface {p0}, Lorg/jf/dexlib2/iface/MethodImplementation;->getInstructions()Ljava/lang/Iterable;

    move-result-object v2

    .line 87
    invoke-interface {p0}, Lorg/jf/dexlib2/iface/MethodImplementation;->getTryBlocks()Ljava/util/List;

    move-result-object v3

    .line 88
    invoke-interface {p0}, Lorg/jf/dexlib2/iface/MethodImplementation;->getDebugItems()Ljava/lang/Iterable;

    move-result-object p0

    invoke-direct {v0, v1, v2, v3, p0}, Lorg/jf/dexlib2/immutable/ImmutableMethodImplementation;-><init>(ILjava/lang/Iterable;Ljava/util/List;Ljava/lang/Iterable;)V

    return-object v0
.end method


# virtual methods
.method public bridge synthetic getDebugItems()Ljava/lang/Iterable;
    .locals 0

    .line 47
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

    .line 101
    iget-object p0, p0, Lorg/jf/dexlib2/immutable/ImmutableMethodImplementation;->debugItems:Ljava/util/List;

    return-object p0
.end method

.method public bridge synthetic getInstructions()Ljava/lang/Iterable;
    .locals 0

    .line 47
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

    .line 95
    iget-object p0, p0, Lorg/jf/dexlib2/immutable/ImmutableMethodImplementation;->instructions:Ljava/util/List;

    return-object p0
.end method

.method public getRegisterCount()I
    .locals 0

    .line 92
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

    .line 98
    iget-object p0, p0, Lorg/jf/dexlib2/immutable/ImmutableMethodImplementation;->tryBlocks:Ljava/util/List;

    return-object p0
.end method
