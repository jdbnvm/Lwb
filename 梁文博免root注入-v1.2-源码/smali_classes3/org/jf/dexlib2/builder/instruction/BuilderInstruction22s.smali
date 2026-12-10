.class public Lorg/jf/dexlib2/builder/instruction/BuilderInstruction22s;
.super Lorg/jf/dexlib2/builder/BuilderInstruction;

# interfaces
.implements Lorg/jf/dexlib2/iface/instruction/formats/Instruction22s;


# static fields
.field public static final FORMAT:Lorg/jf/dexlib2/Format;


# instance fields
.field protected final literal:I

.field protected final registerA:I

.field protected final registerB:I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    sget-object v0, Lorg/jf/dexlib2/Format;->Format22s:Lorg/jf/dexlib2/Format;

    sput-object v0, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction22s;->FORMAT:Lorg/jf/dexlib2/Format;

    return-void
.end method

.method public constructor <init>(Lorg/jf/dexlib2/Opcode;III)V
    .locals 0

    invoke-direct {p0, p1}, Lorg/jf/dexlib2/builder/BuilderInstruction;-><init>(Lorg/jf/dexlib2/Opcode;)V

    invoke-static {p2}, Lorg/jf/dexlib2/util/Preconditions;->checkNibbleRegister(I)I

    move-result p1

    iput p1, p0, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction22s;->registerA:I

    invoke-static {p3}, Lorg/jf/dexlib2/util/Preconditions;->checkNibbleRegister(I)I

    move-result p1

    iput p1, p0, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction22s;->registerB:I

    invoke-static {p4}, Lorg/jf/dexlib2/util/Preconditions;->checkShortLiteral(I)I

    move-result p1

    iput p1, p0, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction22s;->literal:I

    return-void
.end method


# virtual methods
.method public getFormat()Lorg/jf/dexlib2/Format;
    .locals 0

    sget-object p0, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction22s;->FORMAT:Lorg/jf/dexlib2/Format;

    return-object p0
.end method

.method public getNarrowLiteral()I
    .locals 0

    iget p0, p0, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction22s;->literal:I

    return p0
.end method

.method public getRegisterA()I
    .locals 0

    iget p0, p0, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction22s;->registerA:I

    return p0
.end method

.method public getRegisterB()I
    .locals 0

    iget p0, p0, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction22s;->registerB:I

    return p0
.end method

.method public getWideLiteral()J
    .locals 2

    iget p0, p0, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction22s;->literal:I

    int-to-long v0, p0

    return-wide v0
.end method
