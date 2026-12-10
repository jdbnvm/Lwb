.class public Lorg/jf/dexlib2/immutable/debug/ImmutableStartLocal;
.super Lorg/jf/dexlib2/immutable/debug/ImmutableDebugItem;

# interfaces
.implements Lorg/jf/dexlib2/iface/debug/StartLocal;


# instance fields
.field protected final name:Ljava/lang/String;

.field protected final register:I

.field protected final signature:Ljava/lang/String;

.field protected final type:Ljava/lang/String;


# direct methods
.method public constructor <init>(IILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1}, Lorg/jf/dexlib2/immutable/debug/ImmutableDebugItem;-><init>(I)V

    iput p2, p0, Lorg/jf/dexlib2/immutable/debug/ImmutableStartLocal;->register:I

    iput-object p3, p0, Lorg/jf/dexlib2/immutable/debug/ImmutableStartLocal;->name:Ljava/lang/String;

    iput-object p4, p0, Lorg/jf/dexlib2/immutable/debug/ImmutableStartLocal;->type:Ljava/lang/String;

    iput-object p5, p0, Lorg/jf/dexlib2/immutable/debug/ImmutableStartLocal;->signature:Ljava/lang/String;

    return-void
.end method

.method public static of(Lorg/jf/dexlib2/iface/debug/StartLocal;)Lorg/jf/dexlib2/immutable/debug/ImmutableStartLocal;
    .locals 6

    instance-of v0, p0, Lorg/jf/dexlib2/immutable/debug/ImmutableStartLocal;

    if-eqz v0, :cond_0

    check-cast p0, Lorg/jf/dexlib2/immutable/debug/ImmutableStartLocal;

    return-object p0

    :cond_0
    new-instance v0, Lorg/jf/dexlib2/immutable/debug/ImmutableStartLocal;

    invoke-interface {p0}, Lorg/jf/dexlib2/iface/debug/StartLocal;->getCodeAddress()I

    move-result v1

    invoke-interface {p0}, Lorg/jf/dexlib2/iface/debug/StartLocal;->getRegister()I

    move-result v2

    invoke-interface {p0}, Lorg/jf/dexlib2/iface/debug/StartLocal;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-interface {p0}, Lorg/jf/dexlib2/iface/debug/StartLocal;->getType()Ljava/lang/String;

    move-result-object v4

    invoke-interface {p0}, Lorg/jf/dexlib2/iface/debug/StartLocal;->getSignature()Ljava/lang/String;

    move-result-object v5

    invoke-direct/range {v0 .. v5}, Lorg/jf/dexlib2/immutable/debug/ImmutableStartLocal;-><init>(IILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-object v0
.end method


# virtual methods
.method public getDebugItemType()I
    .locals 0

    const/4 p0, 0x3

    return p0
.end method

.method public getName()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lorg/jf/dexlib2/immutable/debug/ImmutableStartLocal;->name:Ljava/lang/String;

    return-object p0
.end method

.method public getNameReference()Lorg/jf/dexlib2/iface/reference/StringReference;
    .locals 1

    iget-object v0, p0, Lorg/jf/dexlib2/immutable/debug/ImmutableStartLocal;->name:Ljava/lang/String;

    if-nez v0, :cond_0

    const/4 p0, 0x0

    return-object p0

    :cond_0
    new-instance v0, Lorg/jf/dexlib2/immutable/debug/ImmutableStartLocal$1;

    invoke-direct {v0, p0}, Lorg/jf/dexlib2/immutable/debug/ImmutableStartLocal$1;-><init>(Lorg/jf/dexlib2/immutable/debug/ImmutableStartLocal;)V

    return-object v0
.end method

.method public getRegister()I
    .locals 0

    iget p0, p0, Lorg/jf/dexlib2/immutable/debug/ImmutableStartLocal;->register:I

    return p0
.end method

.method public getSignature()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lorg/jf/dexlib2/immutable/debug/ImmutableStartLocal;->signature:Ljava/lang/String;

    return-object p0
.end method

.method public getSignatureReference()Lorg/jf/dexlib2/iface/reference/StringReference;
    .locals 1

    iget-object v0, p0, Lorg/jf/dexlib2/immutable/debug/ImmutableStartLocal;->signature:Ljava/lang/String;

    if-nez v0, :cond_0

    const/4 p0, 0x0

    return-object p0

    :cond_0
    new-instance v0, Lorg/jf/dexlib2/immutable/debug/ImmutableStartLocal$3;

    invoke-direct {v0, p0}, Lorg/jf/dexlib2/immutable/debug/ImmutableStartLocal$3;-><init>(Lorg/jf/dexlib2/immutable/debug/ImmutableStartLocal;)V

    return-object v0
.end method

.method public getType()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lorg/jf/dexlib2/immutable/debug/ImmutableStartLocal;->type:Ljava/lang/String;

    return-object p0
.end method

.method public getTypeReference()Lorg/jf/dexlib2/iface/reference/TypeReference;
    .locals 1

    iget-object v0, p0, Lorg/jf/dexlib2/immutable/debug/ImmutableStartLocal;->type:Ljava/lang/String;

    if-nez v0, :cond_0

    const/4 p0, 0x0

    return-object p0

    :cond_0
    new-instance v0, Lorg/jf/dexlib2/immutable/debug/ImmutableStartLocal$2;

    invoke-direct {v0, p0}, Lorg/jf/dexlib2/immutable/debug/ImmutableStartLocal$2;-><init>(Lorg/jf/dexlib2/immutable/debug/ImmutableStartLocal;)V

    return-object v0
.end method
