.class public Lorg/jf/dexlib2/builder/instruction/BuilderInstruction51l;
.super Lorg/jf/dexlib2/builder/BuilderInstruction;

# interfaces
.implements Lorg/jf/dexlib2/iface/instruction/formats/Instruction51l;


# static fields
.field public static final FORMAT:Lorg/jf/dexlib2/Format;


# instance fields
.field protected final literal:J

.field protected final registerA:I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    sget-object v0, Lorg/jf/dexlib2/Format;->Format51l:Lorg/jf/dexlib2/Format;

    sput-object v0, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction51l;->FORMAT:Lorg/jf/dexlib2/Format;

    return-void
.end method

.method public constructor <init>(Lorg/jf/dexlib2/Opcode;IJ)V
    .locals 0

    invoke-direct {p0, p1}, Lorg/jf/dexlib2/builder/BuilderInstruction;-><init>(Lorg/jf/dexlib2/Opcode;)V

    invoke-static {p2}, Lorg/jf/dexlib2/util/Preconditions;->checkByteRegister(I)I

    move-result p1

    iput p1, p0, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction51l;->registerA:I

    iput-wide p3, p0, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction51l;->literal:J

    return-void
.end method


# virtual methods
.method public getFormat()Lorg/jf/dexlib2/Format;
    .locals 0

    sget-object p0, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction51l;->FORMAT:Lorg/jf/dexlib2/Format;

    return-object p0
.end method

.method public getRegisterA()I
    .locals 0

    iget p0, p0, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction51l;->registerA:I

    return p0
.end method

.method public getWideLiteral()J
    .locals 2

    iget-wide v0, p0, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction51l;->literal:J

    return-wide v0
.end method
