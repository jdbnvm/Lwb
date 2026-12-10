.class public Lorg/jf/dexlib2/builder/instruction/BuilderInstruction4rcc;
.super Lorg/jf/dexlib2/builder/BuilderInstruction;
.source "BuilderInstruction4rcc.java"

# interfaces
.implements Lorg/jf/dexlib2/iface/instruction/formats/Instruction4rcc;


# static fields
.field public static final FORMAT:Lorg/jf/dexlib2/Format;


# instance fields
.field protected final reference:Lorg/jf/dexlib2/iface/reference/Reference;

.field protected final reference2:Lorg/jf/dexlib2/iface/reference/Reference;

.field protected final registerCount:I

.field protected final startRegister:I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 44
    sget-object v0, Lorg/jf/dexlib2/Format;->Format4rcc:Lorg/jf/dexlib2/Format;

    sput-object v0, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction4rcc;->FORMAT:Lorg/jf/dexlib2/Format;

    return-void
.end method

.method public constructor <init>(Lorg/jf/dexlib2/Opcode;IILorg/jf/dexlib2/iface/reference/Reference;Lorg/jf/dexlib2/iface/reference/Reference;)V
    .locals 0

    .line 59
    invoke-direct {p0, p1}, Lorg/jf/dexlib2/builder/BuilderInstruction;-><init>(Lorg/jf/dexlib2/Opcode;)V

    .line 60
    invoke-static {p2}, Lorg/jf/dexlib2/util/Preconditions;->checkShortRegister(I)I

    move-result p1

    iput p1, p0, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction4rcc;->startRegister:I

    .line 61
    invoke-static {p3}, Lorg/jf/dexlib2/util/Preconditions;->checkRegisterRangeCount(I)I

    move-result p1

    iput p1, p0, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction4rcc;->registerCount:I

    .line 62
    iput-object p4, p0, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction4rcc;->reference:Lorg/jf/dexlib2/iface/reference/Reference;

    .line 63
    iput-object p5, p0, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction4rcc;->reference2:Lorg/jf/dexlib2/iface/reference/Reference;

    return-void
.end method


# virtual methods
.method public getFormat()Lorg/jf/dexlib2/Format;
    .locals 0

    .line 82
    sget-object p0, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction4rcc;->FORMAT:Lorg/jf/dexlib2/Format;

    return-object p0
.end method

.method public getReference()Lorg/jf/dexlib2/iface/reference/Reference;
    .locals 0

    .line 72
    iget-object p0, p0, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction4rcc;->reference:Lorg/jf/dexlib2/iface/reference/Reference;

    return-object p0
.end method

.method public getReference2()Lorg/jf/dexlib2/iface/reference/Reference;
    .locals 0

    .line 77
    iget-object p0, p0, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction4rcc;->reference2:Lorg/jf/dexlib2/iface/reference/Reference;

    return-object p0
.end method

.method public getReferenceType()I
    .locals 0

    .line 74
    iget-object p0, p0, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction4rcc;->opcode:Lorg/jf/dexlib2/Opcode;

    iget p0, p0, Lorg/jf/dexlib2/Opcode;->referenceType:I

    return p0
.end method

.method public getReferenceType2()I
    .locals 0

    .line 79
    iget-object p0, p0, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction4rcc;->opcode:Lorg/jf/dexlib2/Opcode;

    iget p0, p0, Lorg/jf/dexlib2/Opcode;->referenceType2:I

    return p0
.end method

.method public getRegisterCount()I
    .locals 0

    .line 69
    iget p0, p0, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction4rcc;->registerCount:I

    return p0
.end method

.method public getStartRegister()I
    .locals 0

    .line 67
    iget p0, p0, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction4rcc;->startRegister:I

    return p0
.end method
