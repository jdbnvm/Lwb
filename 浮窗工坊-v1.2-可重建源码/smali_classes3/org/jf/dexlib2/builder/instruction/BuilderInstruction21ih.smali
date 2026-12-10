.class public Lorg/jf/dexlib2/builder/instruction/BuilderInstruction21ih;
.super Lorg/jf/dexlib2/builder/BuilderInstruction;
.source "BuilderInstruction21ih.java"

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

    .line 43
    sget-object v0, Lorg/jf/dexlib2/Format;->Format21ih:Lorg/jf/dexlib2/Format;

    sput-object v0, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction21ih;->FORMAT:Lorg/jf/dexlib2/Format;

    return-void
.end method

.method public constructor <init>(Lorg/jf/dexlib2/Opcode;II)V
    .locals 0

    .line 51
    invoke-direct {p0, p1}, Lorg/jf/dexlib2/builder/BuilderInstruction;-><init>(Lorg/jf/dexlib2/Opcode;)V

    .line 52
    invoke-static {p2}, Lorg/jf/dexlib2/util/Preconditions;->checkByteRegister(I)I

    move-result p1

    iput p1, p0, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction21ih;->registerA:I

    .line 53
    invoke-static {p3}, Lorg/jf/dexlib2/util/Preconditions;->checkIntegerHatLiteral(I)I

    move-result p1

    iput p1, p0, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction21ih;->literal:I

    return-void
.end method


# virtual methods
.method public getFormat()Lorg/jf/dexlib2/Format;
    .locals 0

    .line 66
    sget-object p0, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction21ih;->FORMAT:Lorg/jf/dexlib2/Format;

    return-object p0
.end method

.method public getHatLiteral()S
    .locals 0

    .line 63
    iget p0, p0, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction21ih;->literal:I

    ushr-int/lit8 p0, p0, 0x10

    int-to-short p0, p0

    return p0
.end method

.method public getNarrowLiteral()I
    .locals 0

    .line 59
    iget p0, p0, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction21ih;->literal:I

    return p0
.end method

.method public getRegisterA()I
    .locals 0

    .line 57
    iget p0, p0, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction21ih;->registerA:I

    return p0
.end method

.method public getWideLiteral()J
    .locals 2

    .line 61
    iget p0, p0, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction21ih;->literal:I

    int-to-long v0, p0

    return-wide v0
.end method
