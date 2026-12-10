.class public abstract Lorg/jf/dexlib2/builder/BuilderOffsetInstruction;
.super Lorg/jf/dexlib2/builder/BuilderInstruction;
.source "BuilderOffsetInstruction.java"

# interfaces
.implements Lorg/jf/dexlib2/iface/instruction/OffsetInstruction;


# instance fields
.field protected final target:Lorg/jf/dexlib2/builder/Label;


# direct methods
.method public constructor <init>(Lorg/jf/dexlib2/Opcode;Lorg/jf/dexlib2/builder/Label;)V
    .locals 0

    .line 46
    invoke-direct {p0, p1}, Lorg/jf/dexlib2/builder/BuilderInstruction;-><init>(Lorg/jf/dexlib2/Opcode;)V

    .line 47
    iput-object p2, p0, Lorg/jf/dexlib2/builder/BuilderOffsetInstruction;->target:Lorg/jf/dexlib2/builder/Label;

    return-void
.end method


# virtual methods
.method public getCodeOffset()I
    .locals 3

    .line 52
    invoke-virtual {p0}, Lorg/jf/dexlib2/builder/BuilderOffsetInstruction;->internalGetCodeOffset()I

    move-result v0

    .line 53
    invoke-virtual {p0}, Lorg/jf/dexlib2/builder/BuilderOffsetInstruction;->getCodeUnits()I

    move-result v1

    const/4 v2, 0x1

    if-ne v1, v2, :cond_1

    const/16 p0, -0x80

    if-lt v0, p0, :cond_0

    const/16 p0, 0x7f

    if-le v0, p0, :cond_3

    .line 55
    :cond_0
    new-instance p0, Lorg/jf/util/ExceptionWithContext;

    .line 56
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "Invalid instruction offset: %d. Offset must be in [-128, 127]"

    invoke-direct {p0, v1, v0}, Lorg/jf/util/ExceptionWithContext;-><init>(Ljava/lang/String;[Ljava/lang/Object;)V

    throw p0

    .line 58
    :cond_1
    invoke-virtual {p0}, Lorg/jf/dexlib2/builder/BuilderOffsetInstruction;->getCodeUnits()I

    move-result p0

    const/4 v1, 0x2

    if-ne p0, v1, :cond_3

    const/16 p0, -0x8000

    if-lt v0, p0, :cond_2

    const/16 p0, 0x7fff

    if-le v0, p0, :cond_3

    .line 60
    :cond_2
    new-instance p0, Lorg/jf/util/ExceptionWithContext;

    .line 61
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "Invalid instruction offset: %d. Offset must be in [-32768, 32767]"

    invoke-direct {p0, v1, v0}, Lorg/jf/util/ExceptionWithContext;-><init>(Ljava/lang/String;[Ljava/lang/Object;)V

    throw p0

    :cond_3
    return v0
.end method

.method public getTarget()Lorg/jf/dexlib2/builder/Label;
    .locals 0

    .line 74
    iget-object p0, p0, Lorg/jf/dexlib2/builder/BuilderOffsetInstruction;->target:Lorg/jf/dexlib2/builder/Label;

    return-object p0
.end method

.method internalGetCodeOffset()I
    .locals 1

    .line 69
    iget-object v0, p0, Lorg/jf/dexlib2/builder/BuilderOffsetInstruction;->target:Lorg/jf/dexlib2/builder/Label;

    invoke-virtual {v0}, Lorg/jf/dexlib2/builder/Label;->getCodeAddress()I

    move-result v0

    invoke-virtual {p0}, Lorg/jf/dexlib2/builder/BuilderOffsetInstruction;->getLocation()Lorg/jf/dexlib2/builder/MethodLocation;

    move-result-object p0

    invoke-virtual {p0}, Lorg/jf/dexlib2/builder/MethodLocation;->getCodeAddress()I

    move-result p0

    sub-int/2addr v0, p0

    return v0
.end method
