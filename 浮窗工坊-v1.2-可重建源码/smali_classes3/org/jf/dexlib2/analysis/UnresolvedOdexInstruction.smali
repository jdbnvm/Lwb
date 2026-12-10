.class public Lorg/jf/dexlib2/analysis/UnresolvedOdexInstruction;
.super Ljava/lang/Object;
.source "UnresolvedOdexInstruction.java"

# interfaces
.implements Lorg/jf/dexlib2/iface/instruction/Instruction;


# instance fields
.field public final objectRegisterNum:I

.field public final originalInstruction:Lorg/jf/dexlib2/iface/instruction/Instruction;


# direct methods
.method public constructor <init>(Lorg/jf/dexlib2/iface/instruction/Instruction;I)V
    .locals 0

    .line 47
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 48
    iput-object p1, p0, Lorg/jf/dexlib2/analysis/UnresolvedOdexInstruction;->originalInstruction:Lorg/jf/dexlib2/iface/instruction/Instruction;

    .line 49
    iput p2, p0, Lorg/jf/dexlib2/analysis/UnresolvedOdexInstruction;->objectRegisterNum:I

    return-void
.end method


# virtual methods
.method public getCodeUnits()I
    .locals 0

    .line 59
    iget-object p0, p0, Lorg/jf/dexlib2/analysis/UnresolvedOdexInstruction;->originalInstruction:Lorg/jf/dexlib2/iface/instruction/Instruction;

    invoke-interface {p0}, Lorg/jf/dexlib2/iface/instruction/Instruction;->getCodeUnits()I

    move-result p0

    return p0
.end method

.method public getOpcode()Lorg/jf/dexlib2/Opcode;
    .locals 0

    .line 54
    iget-object p0, p0, Lorg/jf/dexlib2/analysis/UnresolvedOdexInstruction;->originalInstruction:Lorg/jf/dexlib2/iface/instruction/Instruction;

    invoke-interface {p0}, Lorg/jf/dexlib2/iface/instruction/Instruction;->getOpcode()Lorg/jf/dexlib2/Opcode;

    move-result-object p0

    return-object p0
.end method
