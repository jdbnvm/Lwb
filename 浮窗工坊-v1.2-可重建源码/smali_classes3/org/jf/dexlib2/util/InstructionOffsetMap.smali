.class public Lorg/jf/dexlib2/util/InstructionOffsetMap;
.super Ljava/lang/Object;
.source "InstructionOffsetMap.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/jf/dexlib2/util/InstructionOffsetMap$InvalidInstructionIndex;,
        Lorg/jf/dexlib2/util/InstructionOffsetMap$InvalidInstructionOffset;
    }
.end annotation


# instance fields
.field private final instructionCodeOffsets:[I


# direct methods
.method public constructor <init>(Ljava/util/List;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "+",
            "Lorg/jf/dexlib2/iface/instruction/Instruction;",
            ">;)V"
        }
    .end annotation

    .line 45
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 46
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    new-array v0, v0, [I

    iput-object v0, p0, Lorg/jf/dexlib2/util/InstructionOffsetMap;->instructionCodeOffsets:[I

    const/4 v0, 0x0

    move v1, v0

    .line 49
    :goto_0
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v2

    if-ge v0, v2, :cond_0

    .line 50
    iget-object v2, p0, Lorg/jf/dexlib2/util/InstructionOffsetMap;->instructionCodeOffsets:[I

    aput v1, v2, v0

    .line 51
    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/jf/dexlib2/iface/instruction/Instruction;

    invoke-interface {v2}, Lorg/jf/dexlib2/iface/instruction/Instruction;->getCodeUnits()I

    move-result v2

    add-int/2addr v1, v2

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method


# virtual methods
.method public getInstructionCodeOffset(I)I
    .locals 1

    if-ltz p1, :cond_0

    .line 75
    iget-object p0, p0, Lorg/jf/dexlib2/util/InstructionOffsetMap;->instructionCodeOffsets:[I

    array-length v0, p0

    if-ge p1, v0, :cond_0

    .line 78
    aget p0, p0, p1

    return p0

    .line 76
    :cond_0
    new-instance p0, Lorg/jf/dexlib2/util/InstructionOffsetMap$InvalidInstructionIndex;

    invoke-direct {p0, p1}, Lorg/jf/dexlib2/util/InstructionOffsetMap$InvalidInstructionIndex;-><init>(I)V

    throw p0
.end method

.method public getInstructionIndexAtCodeOffset(I)I
    .locals 1

    const/4 v0, 0x1

    .line 56
    invoke-virtual {p0, p1, v0}, Lorg/jf/dexlib2/util/InstructionOffsetMap;->getInstructionIndexAtCodeOffset(IZ)I

    move-result p0

    return p0
.end method

.method public getInstructionIndexAtCodeOffset(IZ)I
    .locals 0

    .line 60
    iget-object p0, p0, Lorg/jf/dexlib2/util/InstructionOffsetMap;->instructionCodeOffsets:[I

    invoke-static {p0, p1}, Ljava/util/Arrays;->binarySearch([II)I

    move-result p0

    if-gez p0, :cond_1

    if-nez p2, :cond_0

    not-int p0, p0

    add-int/lit8 p0, p0, -0x1

    return p0

    .line 63
    :cond_0
    new-instance p0, Lorg/jf/dexlib2/util/InstructionOffsetMap$InvalidInstructionOffset;

    invoke-direct {p0, p1}, Lorg/jf/dexlib2/util/InstructionOffsetMap$InvalidInstructionOffset;-><init>(I)V

    throw p0

    :cond_1
    return p0
.end method
