.class public Lorg/jf/dexlib2/rewriter/InstructionRewriter$RewrittenInstruction45cc;
.super Lorg/jf/dexlib2/rewriter/InstructionRewriter$BaseRewrittenReferenceInstruction;
.source "InstructionRewriter.java"

# interfaces
.implements Lorg/jf/dexlib2/iface/instruction/formats/Instruction45cc;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/jf/dexlib2/rewriter/InstructionRewriter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4
    name = "RewrittenInstruction45cc"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lorg/jf/dexlib2/rewriter/InstructionRewriter$BaseRewrittenReferenceInstruction<",
        "Lorg/jf/dexlib2/iface/instruction/formats/Instruction45cc;",
        ">;",
        "Lorg/jf/dexlib2/iface/instruction/formats/Instruction45cc;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lorg/jf/dexlib2/rewriter/InstructionRewriter;


# direct methods
.method public constructor <init>(Lorg/jf/dexlib2/rewriter/InstructionRewriter;Lorg/jf/dexlib2/iface/instruction/formats/Instruction45cc;)V
    .locals 0

    .line 213
    iput-object p1, p0, Lorg/jf/dexlib2/rewriter/InstructionRewriter$RewrittenInstruction45cc;->this$0:Lorg/jf/dexlib2/rewriter/InstructionRewriter;

    .line 214
    invoke-direct {p0, p1, p2}, Lorg/jf/dexlib2/rewriter/InstructionRewriter$BaseRewrittenReferenceInstruction;-><init>(Lorg/jf/dexlib2/rewriter/InstructionRewriter;Lorg/jf/dexlib2/iface/instruction/ReferenceInstruction;)V

    return-void
.end method


# virtual methods
.method public getReference2()Lorg/jf/dexlib2/iface/reference/Reference;
    .locals 2

    .line 218
    iget-object v0, p0, Lorg/jf/dexlib2/rewriter/InstructionRewriter$RewrittenInstruction45cc;->instruction:Lorg/jf/dexlib2/iface/instruction/ReferenceInstruction;

    check-cast v0, Lorg/jf/dexlib2/iface/instruction/formats/Instruction45cc;

    invoke-interface {v0}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction45cc;->getReferenceType2()I

    move-result v0

    if-eqz v0, :cond_4

    const/4 v1, 0x1

    if-eq v0, v1, :cond_3

    const/4 v1, 0x2

    if-eq v0, v1, :cond_2

    const/4 v1, 0x3

    if-eq v0, v1, :cond_1

    const/4 v1, 0x4

    if-ne v0, v1, :cond_0

    .line 229
    iget-object p0, p0, Lorg/jf/dexlib2/rewriter/InstructionRewriter$RewrittenInstruction45cc;->instruction:Lorg/jf/dexlib2/iface/instruction/ReferenceInstruction;

    check-cast p0, Lorg/jf/dexlib2/iface/instruction/formats/Instruction45cc;

    invoke-interface {p0}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction45cc;->getReference2()Lorg/jf/dexlib2/iface/reference/Reference;

    move-result-object p0

    return-object p0

    .line 231
    :cond_0
    new-instance p0, Ljava/lang/IllegalArgumentException;

    invoke-direct {p0}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw p0

    .line 225
    :cond_1
    iget-object v0, p0, Lorg/jf/dexlib2/rewriter/InstructionRewriter$RewrittenInstruction45cc;->this$0:Lorg/jf/dexlib2/rewriter/InstructionRewriter;

    iget-object v0, v0, Lorg/jf/dexlib2/rewriter/InstructionRewriter;->rewriters:Lorg/jf/dexlib2/rewriter/Rewriters;

    invoke-interface {v0}, Lorg/jf/dexlib2/rewriter/Rewriters;->getMethodReferenceRewriter()Lorg/jf/dexlib2/rewriter/Rewriter;

    move-result-object v0

    iget-object p0, p0, Lorg/jf/dexlib2/rewriter/InstructionRewriter$RewrittenInstruction45cc;->instruction:Lorg/jf/dexlib2/iface/instruction/ReferenceInstruction;

    check-cast p0, Lorg/jf/dexlib2/iface/instruction/formats/Instruction45cc;

    invoke-interface {p0}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction45cc;->getReference2()Lorg/jf/dexlib2/iface/reference/Reference;

    move-result-object p0

    check-cast p0, Lorg/jf/dexlib2/iface/reference/MethodReference;

    invoke-interface {v0, p0}, Lorg/jf/dexlib2/rewriter/Rewriter;->rewrite(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lorg/jf/dexlib2/iface/reference/Reference;

    return-object p0

    .line 223
    :cond_2
    iget-object v0, p0, Lorg/jf/dexlib2/rewriter/InstructionRewriter$RewrittenInstruction45cc;->this$0:Lorg/jf/dexlib2/rewriter/InstructionRewriter;

    iget-object v0, v0, Lorg/jf/dexlib2/rewriter/InstructionRewriter;->rewriters:Lorg/jf/dexlib2/rewriter/Rewriters;

    invoke-interface {v0}, Lorg/jf/dexlib2/rewriter/Rewriters;->getFieldReferenceRewriter()Lorg/jf/dexlib2/rewriter/Rewriter;

    move-result-object v0

    iget-object p0, p0, Lorg/jf/dexlib2/rewriter/InstructionRewriter$RewrittenInstruction45cc;->instruction:Lorg/jf/dexlib2/iface/instruction/ReferenceInstruction;

    check-cast p0, Lorg/jf/dexlib2/iface/instruction/formats/Instruction45cc;

    invoke-interface {p0}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction45cc;->getReference2()Lorg/jf/dexlib2/iface/reference/Reference;

    move-result-object p0

    check-cast p0, Lorg/jf/dexlib2/iface/reference/FieldReference;

    invoke-interface {v0, p0}, Lorg/jf/dexlib2/rewriter/Rewriter;->rewrite(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lorg/jf/dexlib2/iface/reference/Reference;

    return-object p0

    .line 220
    :cond_3
    iget-object v0, p0, Lorg/jf/dexlib2/rewriter/InstructionRewriter$RewrittenInstruction45cc;->this$0:Lorg/jf/dexlib2/rewriter/InstructionRewriter;

    iget-object v0, v0, Lorg/jf/dexlib2/rewriter/InstructionRewriter;->rewriters:Lorg/jf/dexlib2/rewriter/Rewriters;

    invoke-interface {v0}, Lorg/jf/dexlib2/rewriter/Rewriters;->getTypeRewriter()Lorg/jf/dexlib2/rewriter/Rewriter;

    move-result-object v0

    iget-object p0, p0, Lorg/jf/dexlib2/rewriter/InstructionRewriter$RewrittenInstruction45cc;->instruction:Lorg/jf/dexlib2/iface/instruction/ReferenceInstruction;

    check-cast p0, Lorg/jf/dexlib2/iface/instruction/formats/Instruction45cc;

    .line 221
    invoke-interface {p0}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction45cc;->getReference2()Lorg/jf/dexlib2/iface/reference/Reference;

    move-result-object p0

    check-cast p0, Lorg/jf/dexlib2/iface/reference/TypeReference;

    .line 220
    invoke-static {v0, p0}, Lorg/jf/dexlib2/rewriter/RewriterUtils;->rewriteTypeReference(Lorg/jf/dexlib2/rewriter/Rewriter;Lorg/jf/dexlib2/iface/reference/TypeReference;)Lorg/jf/dexlib2/iface/reference/TypeReference;

    move-result-object p0

    return-object p0

    .line 227
    :cond_4
    iget-object p0, p0, Lorg/jf/dexlib2/rewriter/InstructionRewriter$RewrittenInstruction45cc;->instruction:Lorg/jf/dexlib2/iface/instruction/ReferenceInstruction;

    check-cast p0, Lorg/jf/dexlib2/iface/instruction/formats/Instruction45cc;

    invoke-interface {p0}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction45cc;->getReference2()Lorg/jf/dexlib2/iface/reference/Reference;

    move-result-object p0

    return-object p0
.end method

.method public getReferenceType2()I
    .locals 0

    .line 236
    iget-object p0, p0, Lorg/jf/dexlib2/rewriter/InstructionRewriter$RewrittenInstruction45cc;->instruction:Lorg/jf/dexlib2/iface/instruction/ReferenceInstruction;

    check-cast p0, Lorg/jf/dexlib2/iface/instruction/formats/Instruction45cc;

    invoke-interface {p0}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction45cc;->getReferenceType2()I

    move-result p0

    return p0
.end method

.method public getRegisterC()I
    .locals 0

    .line 240
    iget-object p0, p0, Lorg/jf/dexlib2/rewriter/InstructionRewriter$RewrittenInstruction45cc;->instruction:Lorg/jf/dexlib2/iface/instruction/ReferenceInstruction;

    check-cast p0, Lorg/jf/dexlib2/iface/instruction/formats/Instruction45cc;

    invoke-interface {p0}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction45cc;->getRegisterC()I

    move-result p0

    return p0
.end method

.method public getRegisterCount()I
    .locals 0

    .line 252
    iget-object p0, p0, Lorg/jf/dexlib2/rewriter/InstructionRewriter$RewrittenInstruction45cc;->instruction:Lorg/jf/dexlib2/iface/instruction/ReferenceInstruction;

    check-cast p0, Lorg/jf/dexlib2/iface/instruction/formats/Instruction45cc;

    invoke-interface {p0}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction45cc;->getRegisterCount()I

    move-result p0

    return p0
.end method

.method public getRegisterD()I
    .locals 0

    .line 256
    iget-object p0, p0, Lorg/jf/dexlib2/rewriter/InstructionRewriter$RewrittenInstruction45cc;->instruction:Lorg/jf/dexlib2/iface/instruction/ReferenceInstruction;

    check-cast p0, Lorg/jf/dexlib2/iface/instruction/formats/Instruction45cc;

    invoke-interface {p0}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction45cc;->getRegisterD()I

    move-result p0

    return p0
.end method

.method public getRegisterE()I
    .locals 0

    .line 244
    iget-object p0, p0, Lorg/jf/dexlib2/rewriter/InstructionRewriter$RewrittenInstruction45cc;->instruction:Lorg/jf/dexlib2/iface/instruction/ReferenceInstruction;

    check-cast p0, Lorg/jf/dexlib2/iface/instruction/formats/Instruction45cc;

    invoke-interface {p0}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction45cc;->getRegisterE()I

    move-result p0

    return p0
.end method

.method public getRegisterF()I
    .locals 0

    .line 260
    iget-object p0, p0, Lorg/jf/dexlib2/rewriter/InstructionRewriter$RewrittenInstruction45cc;->instruction:Lorg/jf/dexlib2/iface/instruction/ReferenceInstruction;

    check-cast p0, Lorg/jf/dexlib2/iface/instruction/formats/Instruction45cc;

    invoke-interface {p0}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction45cc;->getRegisterF()I

    move-result p0

    return p0
.end method

.method public getRegisterG()I
    .locals 0

    .line 248
    iget-object p0, p0, Lorg/jf/dexlib2/rewriter/InstructionRewriter$RewrittenInstruction45cc;->instruction:Lorg/jf/dexlib2/iface/instruction/ReferenceInstruction;

    check-cast p0, Lorg/jf/dexlib2/iface/instruction/formats/Instruction45cc;

    invoke-interface {p0}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction45cc;->getRegisterG()I

    move-result p0

    return p0
.end method
