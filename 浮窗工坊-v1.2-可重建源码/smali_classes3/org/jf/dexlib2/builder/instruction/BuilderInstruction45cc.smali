.class public Lorg/jf/dexlib2/builder/instruction/BuilderInstruction45cc;
.super Lorg/jf/dexlib2/builder/BuilderInstruction;
.source "BuilderInstruction45cc.java"

# interfaces
.implements Lorg/jf/dexlib2/iface/instruction/formats/Instruction45cc;


# static fields
.field public static final FORMAT:Lorg/jf/dexlib2/Format;


# instance fields
.field protected final reference:Lorg/jf/dexlib2/iface/reference/Reference;

.field protected final reference2:Lorg/jf/dexlib2/iface/reference/Reference;

.field protected final registerC:I

.field protected final registerCount:I

.field protected final registerD:I

.field protected final registerE:I

.field protected final registerF:I

.field protected final registerG:I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 44
    sget-object v0, Lorg/jf/dexlib2/Format;->Format45cc:Lorg/jf/dexlib2/Format;

    sput-object v0, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction45cc;->FORMAT:Lorg/jf/dexlib2/Format;

    return-void
.end method

.method public constructor <init>(Lorg/jf/dexlib2/Opcode;IIIIIILorg/jf/dexlib2/iface/reference/Reference;Lorg/jf/dexlib2/iface/reference/Reference;)V
    .locals 0

    .line 66
    invoke-direct {p0, p1}, Lorg/jf/dexlib2/builder/BuilderInstruction;-><init>(Lorg/jf/dexlib2/Opcode;)V

    .line 67
    invoke-static {p2}, Lorg/jf/dexlib2/util/Preconditions;->check35cAnd45ccRegisterCount(I)I

    move-result p1

    iput p1, p0, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction45cc;->registerCount:I

    const/4 p1, 0x0

    if-lez p2, :cond_0

    .line 68
    invoke-static {p3}, Lorg/jf/dexlib2/util/Preconditions;->checkNibbleRegister(I)I

    move-result p3

    goto :goto_0

    :cond_0
    move p3, p1

    :goto_0
    iput p3, p0, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction45cc;->registerC:I

    const/4 p3, 0x1

    if-le p2, p3, :cond_1

    .line 69
    invoke-static {p4}, Lorg/jf/dexlib2/util/Preconditions;->checkNibbleRegister(I)I

    move-result p3

    goto :goto_1

    :cond_1
    move p3, p1

    :goto_1
    iput p3, p0, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction45cc;->registerD:I

    const/4 p3, 0x2

    if-le p2, p3, :cond_2

    .line 70
    invoke-static {p5}, Lorg/jf/dexlib2/util/Preconditions;->checkNibbleRegister(I)I

    move-result p3

    goto :goto_2

    :cond_2
    move p3, p1

    :goto_2
    iput p3, p0, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction45cc;->registerE:I

    const/4 p3, 0x3

    if-le p2, p3, :cond_3

    .line 71
    invoke-static {p6}, Lorg/jf/dexlib2/util/Preconditions;->checkNibbleRegister(I)I

    move-result p3

    goto :goto_3

    :cond_3
    move p3, p1

    :goto_3
    iput p3, p0, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction45cc;->registerF:I

    const/4 p3, 0x4

    if-le p2, p3, :cond_4

    .line 72
    invoke-static {p7}, Lorg/jf/dexlib2/util/Preconditions;->checkNibbleRegister(I)I

    move-result p1

    :cond_4
    iput p1, p0, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction45cc;->registerG:I

    .line 73
    iput-object p8, p0, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction45cc;->reference:Lorg/jf/dexlib2/iface/reference/Reference;

    .line 74
    iput-object p9, p0, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction45cc;->reference2:Lorg/jf/dexlib2/iface/reference/Reference;

    return-void
.end method


# virtual methods
.method public getFormat()Lorg/jf/dexlib2/Format;
    .locals 0

    .line 101
    sget-object p0, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction45cc;->FORMAT:Lorg/jf/dexlib2/Format;

    return-object p0
.end method

.method public getReference()Lorg/jf/dexlib2/iface/reference/Reference;
    .locals 0

    .line 91
    iget-object p0, p0, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction45cc;->reference:Lorg/jf/dexlib2/iface/reference/Reference;

    return-object p0
.end method

.method public getReference2()Lorg/jf/dexlib2/iface/reference/Reference;
    .locals 0

    .line 96
    iget-object p0, p0, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction45cc;->reference2:Lorg/jf/dexlib2/iface/reference/Reference;

    return-object p0
.end method

.method public getReferenceType()I
    .locals 0

    .line 93
    iget-object p0, p0, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction45cc;->opcode:Lorg/jf/dexlib2/Opcode;

    iget p0, p0, Lorg/jf/dexlib2/Opcode;->referenceType:I

    return p0
.end method

.method public getReferenceType2()I
    .locals 0

    .line 98
    iget-object p0, p0, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction45cc;->opcode:Lorg/jf/dexlib2/Opcode;

    iget p0, p0, Lorg/jf/dexlib2/Opcode;->referenceType2:I

    return p0
.end method

.method public getRegisterC()I
    .locals 0

    .line 80
    iget p0, p0, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction45cc;->registerC:I

    return p0
.end method

.method public getRegisterCount()I
    .locals 0

    .line 78
    iget p0, p0, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction45cc;->registerCount:I

    return p0
.end method

.method public getRegisterD()I
    .locals 0

    .line 82
    iget p0, p0, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction45cc;->registerD:I

    return p0
.end method

.method public getRegisterE()I
    .locals 0

    .line 84
    iget p0, p0, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction45cc;->registerE:I

    return p0
.end method

.method public getRegisterF()I
    .locals 0

    .line 86
    iget p0, p0, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction45cc;->registerF:I

    return p0
.end method

.method public getRegisterG()I
    .locals 0

    .line 88
    iget p0, p0, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction45cc;->registerG:I

    return p0
.end method
