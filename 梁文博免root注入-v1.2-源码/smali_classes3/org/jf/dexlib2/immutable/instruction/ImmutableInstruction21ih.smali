.class public Lorg/jf/dexlib2/immutable/instruction/ImmutableInstruction21ih;
.super Lorg/jf/dexlib2/immutable/instruction/ImmutableInstruction;

# interfaces
.implements Lorg/jf/dexlib2/iface/instruction/formats/Instruction21ih;


# static fields
.field public static final FORMAT:Lorg/jf/dexlib2/Format;


# instance fields
.field protected final literal:I

.field protected final registerA:I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    sget-object v0, Lorg/jf/dexlib2/Format;->Format21ih:Lorg/jf/dexlib2/Format;

    sput-object v0, Lorg/jf/dexlib2/immutable/instruction/ImmutableInstruction21ih;->FORMAT:Lorg/jf/dexlib2/Format;

    return-void
.end method

.method public constructor <init>(Lorg/jf/dexlib2/Opcode;II)V
    .locals 0

    invoke-direct {p0, p1}, Lorg/jf/dexlib2/immutable/instruction/ImmutableInstruction;-><init>(Lorg/jf/dexlib2/Opcode;)V

    invoke-static {p2}, Lorg/jf/dexlib2/util/Preconditions;->checkByteRegister(I)I

    move-result p1

    iput p1, p0, Lorg/jf/dexlib2/immutable/instruction/ImmutableInstruction21ih;->registerA:I

    invoke-static {p3}, Lorg/jf/dexlib2/util/Preconditions;->checkIntegerHatLiteral(I)I

    move-result p1

    iput p1, p0, Lorg/jf/dexlib2/immutable/instruction/ImmutableInstruction21ih;->literal:I

    return-void
.end method

.method public static of(Lorg/jf/dexlib2/iface/instruction/formats/Instruction21ih;)Lorg/jf/dexlib2/immutable/instruction/ImmutableInstruction21ih;
    .locals 3

    instance-of v0, p0, Lorg/jf/dexlib2/immutable/instruction/ImmutableInstruction21ih;

    if-eqz v0, :cond_0

    check-cast p0, Lorg/jf/dexlib2/immutable/instruction/ImmutableInstruction21ih;

    return-object p0

    :cond_0
    new-instance v0, Lorg/jf/dexlib2/immutable/instruction/ImmutableInstruction21ih;

    invoke-interface {p0}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction21ih;->getOpcode()Lorg/jf/dexlib2/Opcode;

    move-result-object v1

    invoke-interface {p0}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction21ih;->getRegisterA()I

    move-result v2

    invoke-interface {p0}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction21ih;->getNarrowLiteral()I

    move-result p0

    invoke-direct {v0, v1, v2, p0}, Lorg/jf/dexlib2/immutable/instruction/ImmutableInstruction21ih;-><init>(Lorg/jf/dexlib2/Opcode;II)V

    return-object v0
.end method


# virtual methods
.method public getFormat()Lorg/jf/dexlib2/Format;
    .locals 0

    sget-object p0, Lorg/jf/dexlib2/immutable/instruction/ImmutableInstruction21ih;->FORMAT:Lorg/jf/dexlib2/Format;

    return-object p0
.end method

.method public getHatLiteral()S
    .locals 0

    iget p0, p0, Lorg/jf/dexlib2/immutable/instruction/ImmutableInstruction21ih;->literal:I

    ushr-int/lit8 p0, p0, 0x10

    int-to-short p0, p0

    return p0
.end method

.method public getNarrowLiteral()I
    .locals 0

    iget p0, p0, Lorg/jf/dexlib2/immutable/instruction/ImmutableInstruction21ih;->literal:I

    return p0
.end method

.method public getRegisterA()I
    .locals 0

    iget p0, p0, Lorg/jf/dexlib2/immutable/instruction/ImmutableInstruction21ih;->registerA:I

    return p0
.end method

.method public getWideLiteral()J
    .locals 2

    iget p0, p0, Lorg/jf/dexlib2/immutable/instruction/ImmutableInstruction21ih;->literal:I

    int-to-long v0, p0

    return-wide v0
.end method
