.class public Lorg/jf/dexlib2/immutable/debug/ImmutableRestartLocal;
.super Lorg/jf/dexlib2/immutable/debug/ImmutableDebugItem;

# interfaces
.implements Lorg/jf/dexlib2/iface/debug/RestartLocal;


# instance fields
.field protected final name:Ljava/lang/String;

.field protected final register:I

.field protected final signature:Ljava/lang/String;

.field protected final type:Ljava/lang/String;


# direct methods
.method public constructor <init>(II)V
    .locals 0

    invoke-direct {p0, p1}, Lorg/jf/dexlib2/immutable/debug/ImmutableDebugItem;-><init>(I)V

    iput p2, p0, Lorg/jf/dexlib2/immutable/debug/ImmutableRestartLocal;->register:I

    const/4 p1, 0x0

    iput-object p1, p0, Lorg/jf/dexlib2/immutable/debug/ImmutableRestartLocal;->name:Ljava/lang/String;

    iput-object p1, p0, Lorg/jf/dexlib2/immutable/debug/ImmutableRestartLocal;->type:Ljava/lang/String;

    iput-object p1, p0, Lorg/jf/dexlib2/immutable/debug/ImmutableRestartLocal;->signature:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(IILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1}, Lorg/jf/dexlib2/immutable/debug/ImmutableDebugItem;-><init>(I)V

    iput p2, p0, Lorg/jf/dexlib2/immutable/debug/ImmutableRestartLocal;->register:I

    iput-object p3, p0, Lorg/jf/dexlib2/immutable/debug/ImmutableRestartLocal;->name:Ljava/lang/String;

    iput-object p4, p0, Lorg/jf/dexlib2/immutable/debug/ImmutableRestartLocal;->type:Ljava/lang/String;

    iput-object p5, p0, Lorg/jf/dexlib2/immutable/debug/ImmutableRestartLocal;->signature:Ljava/lang/String;

    return-void
.end method

.method public static of(Lorg/jf/dexlib2/iface/debug/RestartLocal;)Lorg/jf/dexlib2/immutable/debug/ImmutableRestartLocal;
    .locals 6

    instance-of v0, p0, Lorg/jf/dexlib2/immutable/debug/ImmutableRestartLocal;

    if-eqz v0, :cond_0

    check-cast p0, Lorg/jf/dexlib2/immutable/debug/ImmutableRestartLocal;

    return-object p0

    :cond_0
    new-instance v0, Lorg/jf/dexlib2/immutable/debug/ImmutableRestartLocal;

    invoke-interface {p0}, Lorg/jf/dexlib2/iface/debug/RestartLocal;->getCodeAddress()I

    move-result v1

    invoke-interface {p0}, Lorg/jf/dexlib2/iface/debug/RestartLocal;->getRegister()I

    move-result v2

    invoke-interface {p0}, Lorg/jf/dexlib2/iface/debug/RestartLocal;->getType()Ljava/lang/String;

    move-result-object v3

    invoke-interface {p0}, Lorg/jf/dexlib2/iface/debug/RestartLocal;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-interface {p0}, Lorg/jf/dexlib2/iface/debug/RestartLocal;->getSignature()Ljava/lang/String;

    move-result-object v5

    invoke-direct/range {v0 .. v5}, Lorg/jf/dexlib2/immutable/debug/ImmutableRestartLocal;-><init>(IILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-object v0
.end method


# virtual methods
.method public getDebugItemType()I
    .locals 0

    const/4 p0, 0x6

    return p0
.end method

.method public getName()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lorg/jf/dexlib2/immutable/debug/ImmutableRestartLocal;->name:Ljava/lang/String;

    return-object p0
.end method

.method public getRegister()I
    .locals 0

    iget p0, p0, Lorg/jf/dexlib2/immutable/debug/ImmutableRestartLocal;->register:I

    return p0
.end method

.method public getSignature()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lorg/jf/dexlib2/immutable/debug/ImmutableRestartLocal;->signature:Ljava/lang/String;

    return-object p0
.end method

.method public getType()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lorg/jf/dexlib2/immutable/debug/ImmutableRestartLocal;->type:Ljava/lang/String;

    return-object p0
.end method
