.class public Lorg/jf/dexlib2/rewriter/InstructionRewriter$RewrittenInstruction35c;
.super Lorg/jf/dexlib2/rewriter/InstructionRewriter$BaseRewrittenReferenceInstruction;
.source "InstructionRewriter.java"

# interfaces
.implements Lorg/jf/dexlib2/iface/instruction/formats/Instruction35c;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/jf/dexlib2/rewriter/InstructionRewriter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4
    name = "RewrittenInstruction35c"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lorg/jf/dexlib2/rewriter/InstructionRewriter$BaseRewrittenReferenceInstruction<",
        "Lorg/jf/dexlib2/iface/instruction/formats/Instruction35c;",
        ">;",
        "Lorg/jf/dexlib2/iface/instruction/formats/Instruction35c;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lorg/jf/dexlib2/rewriter/InstructionRewriter;


# direct methods
.method public constructor <init>(Lorg/jf/dexlib2/rewriter/InstructionRewriter;Lorg/jf/dexlib2/iface/instruction/formats/Instruction35c;)V
    .locals 0

    .line 167
    iput-object p1, p0, Lorg/jf/dexlib2/rewriter/InstructionRewriter$RewrittenInstruction35c;->this$0:Lorg/jf/dexlib2/rewriter/InstructionRewriter;

    .line 168
    invoke-direct {p0, p1, p2}, Lorg/jf/dexlib2/rewriter/InstructionRewriter$BaseRewrittenReferenceInstruction;-><init>(Lorg/jf/dexlib2/rewriter/InstructionRewriter;Lorg/jf/dexlib2/iface/instruction/ReferenceInstruction;)V

    return-void
.end method


# virtual methods
.method public getRegisterC()I
    .locals 0

    .line 172
    iget-object p0, p0, Lorg/jf/dexlib2/rewriter/InstructionRewriter$RewrittenInstruction35c;->instruction:Lorg/jf/dexlib2/iface/instruction/ReferenceInstruction;

    check-cast p0, Lorg/jf/dexlib2/iface/instruction/formats/Instruction35c;

    invoke-interface {p0}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction35c;->getRegisterC()I

    move-result p0

    return p0
.end method

.method public getRegisterCount()I
    .locals 0

    .line 184
    iget-object p0, p0, Lorg/jf/dexlib2/rewriter/InstructionRewriter$RewrittenInstruction35c;->instruction:Lorg/jf/dexlib2/iface/instruction/ReferenceInstruction;

    check-cast p0, Lorg/jf/dexlib2/iface/instruction/formats/Instruction35c;

    invoke-interface {p0}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction35c;->getRegisterCount()I

    move-result p0

    return p0
.end method

.method public getRegisterD()I
    .locals 0

    .line 188
    iget-object p0, p0, Lorg/jf/dexlib2/rewriter/InstructionRewriter$RewrittenInstruction35c;->instruction:Lorg/jf/dexlib2/iface/instruction/ReferenceInstruction;

    check-cast p0, Lorg/jf/dexlib2/iface/instruction/formats/Instruction35c;

    invoke-interface {p0}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction35c;->getRegisterD()I

    move-result p0

    return p0
.end method

.method public getRegisterE()I
    .locals 0

    .line 176
    iget-object p0, p0, Lorg/jf/dexlib2/rewriter/InstructionRewriter$RewrittenInstruction35c;->instruction:Lorg/jf/dexlib2/iface/instruction/ReferenceInstruction;

    check-cast p0, Lorg/jf/dexlib2/iface/instruction/formats/Instruction35c;

    invoke-interface {p0}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction35c;->getRegisterE()I

    move-result p0

    return p0
.end method

.method public getRegisterF()I
    .locals 0

    .line 192
    iget-object p0, p0, Lorg/jf/dexlib2/rewriter/InstructionRewriter$RewrittenInstruction35c;->instruction:Lorg/jf/dexlib2/iface/instruction/ReferenceInstruction;

    check-cast p0, Lorg/jf/dexlib2/iface/instruction/formats/Instruction35c;

    invoke-interface {p0}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction35c;->getRegisterF()I

    move-result p0

    return p0
.end method

.method public getRegisterG()I
    .locals 0

    .line 180
    iget-object p0, p0, Lorg/jf/dexlib2/rewriter/InstructionRewriter$RewrittenInstruction35c;->instruction:Lorg/jf/dexlib2/iface/instruction/ReferenceInstruction;

    check-cast p0, Lorg/jf/dexlib2/iface/instruction/formats/Instruction35c;

    invoke-interface {p0}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction35c;->getRegisterG()I

    move-result p0

    return p0
.end method
