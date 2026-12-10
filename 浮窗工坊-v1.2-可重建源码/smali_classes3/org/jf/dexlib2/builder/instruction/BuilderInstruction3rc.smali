.class public Lorg/jf/dexlib2/builder/instruction/BuilderInstruction3rc;
.super Lorg/jf/dexlib2/builder/BuilderInstruction;
.source "BuilderInstruction3rc.java"

# interfaces
.implements Lorg/jf/dexlib2/iface/instruction/formats/Instruction3rc;


# static fields
.field public static final FORMAT:Lorg/jf/dexlib2/Format;


# instance fields
.field protected final reference:Lorg/jf/dexlib2/iface/reference/Reference;

.field protected final registerCount:I

.field protected final startRegister:I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 44
    sget-object v0, Lorg/jf/dexlib2/Format;->Format3rc:Lorg/jf/dexlib2/Format;

    sput-object v0, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction3rc;->FORMAT:Lorg/jf/dexlib2/Format;

    return-void
.end method

.method public constructor <init>(Lorg/jf/dexlib2/Opcode;IILorg/jf/dexlib2/iface/reference/Reference;)V
    .locals 0

    .line 56
    invoke-direct {p0, p1}, Lorg/jf/dexlib2/builder/BuilderInstruction;-><init>(Lorg/jf/dexlib2/Opcode;)V

    .line 57
    invoke-static {p2}, Lorg/jf/dexlib2/util/Preconditions;->checkShortRegister(I)I

    move-result p1

    iput p1, p0, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction3rc;->startRegister:I

    .line 58
    invoke-static {p3}, Lorg/jf/dexlib2/util/Preconditions;->checkRegisterRangeCount(I)I

    move-result p1

    iput p1, p0, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction3rc;->registerCount:I

    .line 59
    iput-object p4, p0, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction3rc;->reference:Lorg/jf/dexlib2/iface/reference/Reference;

    return-void
.end method


# virtual methods
.method public getFormat()Lorg/jf/dexlib2/Format;
    .locals 0

    .line 73
    sget-object p0, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction3rc;->FORMAT:Lorg/jf/dexlib2/Format;

    return-object p0
.end method

.method public getReference()Lorg/jf/dexlib2/iface/reference/Reference;
    .locals 0

    .line 68
    iget-object p0, p0, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction3rc;->reference:Lorg/jf/dexlib2/iface/reference/Reference;

    return-object p0
.end method

.method public getReferenceType()I
    .locals 0

    .line 70
    iget-object p0, p0, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction3rc;->opcode:Lorg/jf/dexlib2/Opcode;

    iget p0, p0, Lorg/jf/dexlib2/Opcode;->referenceType:I

    return p0
.end method

.method public getRegisterCount()I
    .locals 0

    .line 65
    iget p0, p0, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction3rc;->registerCount:I

    return p0
.end method

.method public getStartRegister()I
    .locals 0

    .line 63
    iget p0, p0, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction3rc;->startRegister:I

    return p0
.end method
