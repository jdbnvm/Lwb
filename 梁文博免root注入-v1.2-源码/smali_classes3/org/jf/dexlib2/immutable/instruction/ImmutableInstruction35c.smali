.class public Lorg/jf/dexlib2/immutable/instruction/ImmutableInstruction35c;
.super Lorg/jf/dexlib2/immutable/instruction/ImmutableInstruction;

# interfaces
.implements Lorg/jf/dexlib2/iface/instruction/formats/Instruction35c;


# static fields
.field public static final FORMAT:Lorg/jf/dexlib2/Format;


# instance fields
.field protected final reference:Lorg/jf/dexlib2/immutable/reference/ImmutableReference;

.field protected final registerC:I

.field protected final registerCount:I

.field protected final registerD:I

.field protected final registerE:I

.field protected final registerF:I

.field protected final registerG:I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    sget-object v0, Lorg/jf/dexlib2/Format;->Format35c:Lorg/jf/dexlib2/Format;

    sput-object v0, Lorg/jf/dexlib2/immutable/instruction/ImmutableInstruction35c;->FORMAT:Lorg/jf/dexlib2/Format;

    return-void
.end method

.method public constructor <init>(Lorg/jf/dexlib2/Opcode;IIIIIILorg/jf/dexlib2/iface/reference/Reference;)V
    .locals 1

    invoke-direct {p0, p1}, Lorg/jf/dexlib2/immutable/instruction/ImmutableInstruction;-><init>(Lorg/jf/dexlib2/Opcode;)V

    invoke-static {p2}, Lorg/jf/dexlib2/util/Preconditions;->check35cAnd45ccRegisterCount(I)I

    move-result v0

    iput v0, p0, Lorg/jf/dexlib2/immutable/instruction/ImmutableInstruction35c;->registerCount:I

    const/4 v0, 0x0

    if-lez p2, :cond_0

    invoke-static {p3}, Lorg/jf/dexlib2/util/Preconditions;->checkNibbleRegister(I)I

    move-result p3

    goto :goto_0

    :cond_0
    move p3, v0

    :goto_0
    iput p3, p0, Lorg/jf/dexlib2/immutable/instruction/ImmutableInstruction35c;->registerC:I

    const/4 p3, 0x1

    if-le p2, p3, :cond_1

    invoke-static {p4}, Lorg/jf/dexlib2/util/Preconditions;->checkNibbleRegister(I)I

    move-result p3

    goto :goto_1

    :cond_1
    move p3, v0

    :goto_1
    iput p3, p0, Lorg/jf/dexlib2/immutable/instruction/ImmutableInstruction35c;->registerD:I

    const/4 p3, 0x2

    if-le p2, p3, :cond_2

    invoke-static {p5}, Lorg/jf/dexlib2/util/Preconditions;->checkNibbleRegister(I)I

    move-result p3

    goto :goto_2

    :cond_2
    move p3, v0

    :goto_2
    iput p3, p0, Lorg/jf/dexlib2/immutable/instruction/ImmutableInstruction35c;->registerE:I

    const/4 p3, 0x3

    if-le p2, p3, :cond_3

    invoke-static {p6}, Lorg/jf/dexlib2/util/Preconditions;->checkNibbleRegister(I)I

    move-result p3

    goto :goto_3

    :cond_3
    move p3, v0

    :goto_3
    iput p3, p0, Lorg/jf/dexlib2/immutable/instruction/ImmutableInstruction35c;->registerF:I

    const/4 p3, 0x4

    if-le p2, p3, :cond_4

    invoke-static {p7}, Lorg/jf/dexlib2/util/Preconditions;->checkNibbleRegister(I)I

    move-result v0

    :cond_4
    iput v0, p0, Lorg/jf/dexlib2/immutable/instruction/ImmutableInstruction35c;->registerG:I

    iget p1, p1, Lorg/jf/dexlib2/Opcode;->referenceType:I

    invoke-static {p1, p8}, Lorg/jf/dexlib2/immutable/reference/ImmutableReferenceFactory;->of(ILorg/jf/dexlib2/iface/reference/Reference;)Lorg/jf/dexlib2/immutable/reference/ImmutableReference;

    move-result-object p1

    iput-object p1, p0, Lorg/jf/dexlib2/immutable/instruction/ImmutableInstruction35c;->reference:Lorg/jf/dexlib2/immutable/reference/ImmutableReference;

    return-void
.end method

.method public static of(Lorg/jf/dexlib2/iface/instruction/formats/Instruction35c;)Lorg/jf/dexlib2/immutable/instruction/ImmutableInstruction35c;
    .locals 9

    instance-of v0, p0, Lorg/jf/dexlib2/immutable/instruction/ImmutableInstruction35c;

    if-eqz v0, :cond_0

    check-cast p0, Lorg/jf/dexlib2/immutable/instruction/ImmutableInstruction35c;

    return-object p0

    :cond_0
    new-instance v0, Lorg/jf/dexlib2/immutable/instruction/ImmutableInstruction35c;

    invoke-interface {p0}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction35c;->getOpcode()Lorg/jf/dexlib2/Opcode;

    move-result-object v1

    invoke-interface {p0}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction35c;->getRegisterCount()I

    move-result v2

    invoke-interface {p0}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction35c;->getRegisterC()I

    move-result v3

    invoke-interface {p0}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction35c;->getRegisterD()I

    move-result v4

    invoke-interface {p0}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction35c;->getRegisterE()I

    move-result v5

    invoke-interface {p0}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction35c;->getRegisterF()I

    move-result v6

    invoke-interface {p0}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction35c;->getRegisterG()I

    move-result v7

    invoke-interface {p0}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction35c;->getReference()Lorg/jf/dexlib2/iface/reference/Reference;

    move-result-object v8

    invoke-direct/range {v0 .. v8}, Lorg/jf/dexlib2/immutable/instruction/ImmutableInstruction35c;-><init>(Lorg/jf/dexlib2/Opcode;IIIIIILorg/jf/dexlib2/iface/reference/Reference;)V

    return-object v0
.end method


# virtual methods
.method public getFormat()Lorg/jf/dexlib2/Format;
    .locals 0

    sget-object p0, Lorg/jf/dexlib2/immutable/instruction/ImmutableInstruction35c;->FORMAT:Lorg/jf/dexlib2/Format;

    return-object p0
.end method

.method public bridge synthetic getReference()Lorg/jf/dexlib2/iface/reference/Reference;
    .locals 0

    invoke-virtual {p0}, Lorg/jf/dexlib2/immutable/instruction/ImmutableInstruction35c;->getReference()Lorg/jf/dexlib2/immutable/reference/ImmutableReference;

    move-result-object p0

    return-object p0
.end method

.method public getReference()Lorg/jf/dexlib2/immutable/reference/ImmutableReference;
    .locals 0

    iget-object p0, p0, Lorg/jf/dexlib2/immutable/instruction/ImmutableInstruction35c;->reference:Lorg/jf/dexlib2/immutable/reference/ImmutableReference;

    return-object p0
.end method

.method public getReferenceType()I
    .locals 0

    iget-object p0, p0, Lorg/jf/dexlib2/immutable/instruction/ImmutableInstruction35c;->opcode:Lorg/jf/dexlib2/Opcode;

    iget p0, p0, Lorg/jf/dexlib2/Opcode;->referenceType:I

    return p0
.end method

.method public getRegisterC()I
    .locals 0

    iget p0, p0, Lorg/jf/dexlib2/immutable/instruction/ImmutableInstruction35c;->registerC:I

    return p0
.end method

.method public getRegisterCount()I
    .locals 0

    iget p0, p0, Lorg/jf/dexlib2/immutable/instruction/ImmutableInstruction35c;->registerCount:I

    return p0
.end method

.method public getRegisterD()I
    .locals 0

    iget p0, p0, Lorg/jf/dexlib2/immutable/instruction/ImmutableInstruction35c;->registerD:I

    return p0
.end method

.method public getRegisterE()I
    .locals 0

    iget p0, p0, Lorg/jf/dexlib2/immutable/instruction/ImmutableInstruction35c;->registerE:I

    return p0
.end method

.method public getRegisterF()I
    .locals 0

    iget p0, p0, Lorg/jf/dexlib2/immutable/instruction/ImmutableInstruction35c;->registerF:I

    return p0
.end method

.method public getRegisterG()I
    .locals 0

    iget p0, p0, Lorg/jf/dexlib2/immutable/instruction/ImmutableInstruction35c;->registerG:I

    return p0
.end method
