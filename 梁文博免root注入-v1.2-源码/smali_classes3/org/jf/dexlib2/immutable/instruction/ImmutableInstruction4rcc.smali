.class public Lorg/jf/dexlib2/immutable/instruction/ImmutableInstruction4rcc;
.super Lorg/jf/dexlib2/immutable/instruction/ImmutableInstruction;

# interfaces
.implements Lorg/jf/dexlib2/iface/instruction/formats/Instruction4rcc;


# static fields
.field private static final FORMAT:Lorg/jf/dexlib2/Format;


# instance fields
.field protected final reference:Lorg/jf/dexlib2/immutable/reference/ImmutableReference;

.field protected final reference2:Lorg/jf/dexlib2/immutable/reference/ImmutableReference;

.field protected final registerCount:I

.field protected final startRegister:I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    sget-object v0, Lorg/jf/dexlib2/Format;->Format4rcc:Lorg/jf/dexlib2/Format;

    sput-object v0, Lorg/jf/dexlib2/immutable/instruction/ImmutableInstruction4rcc;->FORMAT:Lorg/jf/dexlib2/Format;

    return-void
.end method

.method public constructor <init>(Lorg/jf/dexlib2/Opcode;IILorg/jf/dexlib2/iface/reference/Reference;Lorg/jf/dexlib2/iface/reference/Reference;)V
    .locals 0

    invoke-direct {p0, p1}, Lorg/jf/dexlib2/immutable/instruction/ImmutableInstruction;-><init>(Lorg/jf/dexlib2/Opcode;)V

    invoke-static {p2}, Lorg/jf/dexlib2/util/Preconditions;->checkShortRegister(I)I

    move-result p1

    iput p1, p0, Lorg/jf/dexlib2/immutable/instruction/ImmutableInstruction4rcc;->startRegister:I

    invoke-static {p3}, Lorg/jf/dexlib2/util/Preconditions;->checkRegisterRangeCount(I)I

    move-result p1

    iput p1, p0, Lorg/jf/dexlib2/immutable/instruction/ImmutableInstruction4rcc;->registerCount:I

    invoke-static {p4}, Lorg/jf/dexlib2/immutable/reference/ImmutableReferenceFactory;->of(Lorg/jf/dexlib2/iface/reference/Reference;)Lorg/jf/dexlib2/immutable/reference/ImmutableReference;

    move-result-object p1

    iput-object p1, p0, Lorg/jf/dexlib2/immutable/instruction/ImmutableInstruction4rcc;->reference:Lorg/jf/dexlib2/immutable/reference/ImmutableReference;

    invoke-static {p5}, Lorg/jf/dexlib2/immutable/reference/ImmutableReferenceFactory;->of(Lorg/jf/dexlib2/iface/reference/Reference;)Lorg/jf/dexlib2/immutable/reference/ImmutableReference;

    move-result-object p1

    iput-object p1, p0, Lorg/jf/dexlib2/immutable/instruction/ImmutableInstruction4rcc;->reference2:Lorg/jf/dexlib2/immutable/reference/ImmutableReference;

    return-void
.end method

.method public static of(Lorg/jf/dexlib2/iface/instruction/formats/Instruction4rcc;)Lorg/jf/dexlib2/immutable/instruction/ImmutableInstruction4rcc;
    .locals 6

    instance-of v0, p0, Lorg/jf/dexlib2/immutable/instruction/ImmutableInstruction4rcc;

    if-eqz v0, :cond_0

    check-cast p0, Lorg/jf/dexlib2/immutable/instruction/ImmutableInstruction4rcc;

    return-object p0

    :cond_0
    new-instance v0, Lorg/jf/dexlib2/immutable/instruction/ImmutableInstruction4rcc;

    invoke-interface {p0}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction4rcc;->getOpcode()Lorg/jf/dexlib2/Opcode;

    move-result-object v1

    invoke-interface {p0}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction4rcc;->getStartRegister()I

    move-result v2

    invoke-interface {p0}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction4rcc;->getRegisterCount()I

    move-result v3

    invoke-interface {p0}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction4rcc;->getReference()Lorg/jf/dexlib2/iface/reference/Reference;

    move-result-object v4

    invoke-interface {p0}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction4rcc;->getReference2()Lorg/jf/dexlib2/iface/reference/Reference;

    move-result-object v5

    invoke-direct/range {v0 .. v5}, Lorg/jf/dexlib2/immutable/instruction/ImmutableInstruction4rcc;-><init>(Lorg/jf/dexlib2/Opcode;IILorg/jf/dexlib2/iface/reference/Reference;Lorg/jf/dexlib2/iface/reference/Reference;)V

    return-object v0
.end method


# virtual methods
.method public getFormat()Lorg/jf/dexlib2/Format;
    .locals 0

    sget-object p0, Lorg/jf/dexlib2/immutable/instruction/ImmutableInstruction4rcc;->FORMAT:Lorg/jf/dexlib2/Format;

    return-object p0
.end method

.method public getReference()Lorg/jf/dexlib2/iface/reference/Reference;
    .locals 0

    iget-object p0, p0, Lorg/jf/dexlib2/immutable/instruction/ImmutableInstruction4rcc;->reference:Lorg/jf/dexlib2/immutable/reference/ImmutableReference;

    return-object p0
.end method

.method public getReference2()Lorg/jf/dexlib2/iface/reference/Reference;
    .locals 0

    iget-object p0, p0, Lorg/jf/dexlib2/immutable/instruction/ImmutableInstruction4rcc;->reference2:Lorg/jf/dexlib2/immutable/reference/ImmutableReference;

    return-object p0
.end method

.method public getReferenceType()I
    .locals 0

    iget-object p0, p0, Lorg/jf/dexlib2/immutable/instruction/ImmutableInstruction4rcc;->opcode:Lorg/jf/dexlib2/Opcode;

    iget p0, p0, Lorg/jf/dexlib2/Opcode;->referenceType:I

    return p0
.end method

.method public getReferenceType2()I
    .locals 0

    iget-object p0, p0, Lorg/jf/dexlib2/immutable/instruction/ImmutableInstruction4rcc;->opcode:Lorg/jf/dexlib2/Opcode;

    iget p0, p0, Lorg/jf/dexlib2/Opcode;->referenceType2:I

    return p0
.end method

.method public getRegisterCount()I
    .locals 0

    iget p0, p0, Lorg/jf/dexlib2/immutable/instruction/ImmutableInstruction4rcc;->registerCount:I

    return p0
.end method

.method public getStartRegister()I
    .locals 0

    iget p0, p0, Lorg/jf/dexlib2/immutable/instruction/ImmutableInstruction4rcc;->startRegister:I

    return p0
.end method
