.class public Lorg/jf/dexlib2/builder/instruction/BuilderInstruction35mi;
.super Lorg/jf/dexlib2/builder/BuilderInstruction;
.source "BuilderInstruction35mi.java"

# interfaces
.implements Lorg/jf/dexlib2/iface/instruction/formats/Instruction35mi;


# static fields
.field public static final FORMAT:Lorg/jf/dexlib2/Format;


# instance fields
.field protected final inlineIndex:I

.field protected final registerC:I

.field protected final registerCount:I

.field protected final registerD:I

.field protected final registerE:I

.field protected final registerF:I

.field protected final registerG:I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 43
    sget-object v0, Lorg/jf/dexlib2/Format;->Format35mi:Lorg/jf/dexlib2/Format;

    sput-object v0, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction35mi;->FORMAT:Lorg/jf/dexlib2/Format;

    return-void
.end method

.method public constructor <init>(Lorg/jf/dexlib2/Opcode;IIIIIII)V
    .locals 0

    .line 61
    invoke-direct {p0, p1}, Lorg/jf/dexlib2/builder/BuilderInstruction;-><init>(Lorg/jf/dexlib2/Opcode;)V

    .line 62
    invoke-static {p2}, Lorg/jf/dexlib2/util/Preconditions;->check35cAnd45ccRegisterCount(I)I

    move-result p1

    iput p1, p0, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction35mi;->registerCount:I

    const/4 p1, 0x0

    if-lez p2, :cond_0

    .line 63
    invoke-static {p3}, Lorg/jf/dexlib2/util/Preconditions;->checkNibbleRegister(I)I

    move-result p3

    goto :goto_0

    :cond_0
    move p3, p1

    :goto_0
    iput p3, p0, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction35mi;->registerC:I

    const/4 p3, 0x1

    if-le p2, p3, :cond_1

    .line 64
    invoke-static {p4}, Lorg/jf/dexlib2/util/Preconditions;->checkNibbleRegister(I)I

    move-result p3

    goto :goto_1

    :cond_1
    move p3, p1

    :goto_1
    iput p3, p0, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction35mi;->registerD:I

    const/4 p3, 0x2

    if-le p2, p3, :cond_2

    .line 65
    invoke-static {p5}, Lorg/jf/dexlib2/util/Preconditions;->checkNibbleRegister(I)I

    move-result p3

    goto :goto_2

    :cond_2
    move p3, p1

    :goto_2
    iput p3, p0, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction35mi;->registerE:I

    const/4 p3, 0x3

    if-le p2, p3, :cond_3

    .line 66
    invoke-static {p6}, Lorg/jf/dexlib2/util/Preconditions;->checkNibbleRegister(I)I

    move-result p3

    goto :goto_3

    :cond_3
    move p3, p1

    :goto_3
    iput p3, p0, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction35mi;->registerF:I

    const/4 p3, 0x4

    if-le p2, p3, :cond_4

    .line 67
    invoke-static {p7}, Lorg/jf/dexlib2/util/Preconditions;->checkNibbleRegister(I)I

    move-result p1

    :cond_4
    iput p1, p0, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction35mi;->registerG:I

    .line 68
    iput p8, p0, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction35mi;->inlineIndex:I

    return-void
.end method


# virtual methods
.method public getFormat()Lorg/jf/dexlib2/Format;
    .locals 0

    .line 86
    sget-object p0, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction35mi;->FORMAT:Lorg/jf/dexlib2/Format;

    return-object p0
.end method

.method public getInlineIndex()I
    .locals 0

    .line 84
    iget p0, p0, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction35mi;->inlineIndex:I

    return p0
.end method

.method public getRegisterC()I
    .locals 0

    .line 74
    iget p0, p0, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction35mi;->registerC:I

    return p0
.end method

.method public getRegisterCount()I
    .locals 0

    .line 72
    iget p0, p0, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction35mi;->registerCount:I

    return p0
.end method

.method public getRegisterD()I
    .locals 0

    .line 76
    iget p0, p0, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction35mi;->registerD:I

    return p0
.end method

.method public getRegisterE()I
    .locals 0

    .line 78
    iget p0, p0, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction35mi;->registerE:I

    return p0
.end method

.method public getRegisterF()I
    .locals 0

    .line 80
    iget p0, p0, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction35mi;->registerF:I

    return p0
.end method

.method public getRegisterG()I
    .locals 0

    .line 82
    iget p0, p0, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction35mi;->registerG:I

    return p0
.end method
