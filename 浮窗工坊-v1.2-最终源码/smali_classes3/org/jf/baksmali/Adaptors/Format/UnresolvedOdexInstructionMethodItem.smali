.class public Lorg/jf/baksmali/Adaptors/Format/UnresolvedOdexInstructionMethodItem;
.super Lorg/jf/baksmali/Adaptors/Format/InstructionMethodItem;
.source "UnresolvedOdexInstructionMethodItem.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lorg/jf/baksmali/Adaptors/Format/InstructionMethodItem<",
        "Lorg/jf/dexlib2/analysis/UnresolvedOdexInstruction;",
        ">;"
    }
.end annotation


# direct methods
.method public constructor <init>(Lorg/jf/baksmali/Adaptors/MethodDefinition;ILorg/jf/dexlib2/analysis/UnresolvedOdexInstruction;)V
    .locals 0

    .line 41
    invoke-direct {p0, p1, p2, p3}, Lorg/jf/baksmali/Adaptors/Format/InstructionMethodItem;-><init>(Lorg/jf/baksmali/Adaptors/MethodDefinition;ILorg/jf/dexlib2/iface/instruction/Instruction;)V

    return-void
.end method

.method private writeThrowTo(Lorg/jf/baksmali/formatter/BaksmaliWriter;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 50
    const-string v0, "#Replaced unresolvable odex instruction with a throw\n"

    invoke-virtual {p1, v0}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->write(Ljava/lang/String;)V

    .line 51
    const-string v0, "throw "

    invoke-virtual {p1, v0}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->write(Ljava/lang/String;)V

    .line 52
    iget-object v0, p0, Lorg/jf/baksmali/Adaptors/Format/UnresolvedOdexInstructionMethodItem;->instruction:Lorg/jf/dexlib2/iface/instruction/Instruction;

    check-cast v0, Lorg/jf/dexlib2/analysis/UnresolvedOdexInstruction;

    iget v0, v0, Lorg/jf/dexlib2/analysis/UnresolvedOdexInstruction;->objectRegisterNum:I

    invoke-virtual {p0, p1, v0}, Lorg/jf/baksmali/Adaptors/Format/UnresolvedOdexInstructionMethodItem;->writeRegister(Lorg/jf/baksmali/formatter/BaksmaliWriter;I)V

    return-void
.end method


# virtual methods
.method public writeTo(Lorg/jf/baksmali/formatter/BaksmaliWriter;)Z
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 45
    invoke-direct {p0, p1}, Lorg/jf/baksmali/Adaptors/Format/UnresolvedOdexInstructionMethodItem;->writeThrowTo(Lorg/jf/baksmali/formatter/BaksmaliWriter;)V

    const/4 p0, 0x1

    return p0
.end method
