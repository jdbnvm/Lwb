.class public Lorg/jf/dexlib2/rewriter/InstructionRewriter$RewrittenInstruction20bc;
.super Lorg/jf/dexlib2/rewriter/InstructionRewriter$BaseRewrittenReferenceInstruction;
.source "InstructionRewriter.java"

# interfaces
.implements Lorg/jf/dexlib2/iface/instruction/formats/Instruction20bc;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/jf/dexlib2/rewriter/InstructionRewriter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4
    name = "RewrittenInstruction20bc"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lorg/jf/dexlib2/rewriter/InstructionRewriter$BaseRewrittenReferenceInstruction<",
        "Lorg/jf/dexlib2/iface/instruction/formats/Instruction20bc;",
        ">;",
        "Lorg/jf/dexlib2/iface/instruction/formats/Instruction20bc;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lorg/jf/dexlib2/rewriter/InstructionRewriter;


# direct methods
.method public constructor <init>(Lorg/jf/dexlib2/rewriter/InstructionRewriter;Lorg/jf/dexlib2/iface/instruction/formats/Instruction20bc;)V
    .locals 0

    .line 119
    iput-object p1, p0, Lorg/jf/dexlib2/rewriter/InstructionRewriter$RewrittenInstruction20bc;->this$0:Lorg/jf/dexlib2/rewriter/InstructionRewriter;

    .line 120
    invoke-direct {p0, p1, p2}, Lorg/jf/dexlib2/rewriter/InstructionRewriter$BaseRewrittenReferenceInstruction;-><init>(Lorg/jf/dexlib2/rewriter/InstructionRewriter;Lorg/jf/dexlib2/iface/instruction/ReferenceInstruction;)V

    return-void
.end method


# virtual methods
.method public getVerificationError()I
    .locals 0

    .line 124
    iget-object p0, p0, Lorg/jf/dexlib2/rewriter/InstructionRewriter$RewrittenInstruction20bc;->instruction:Lorg/jf/dexlib2/iface/instruction/ReferenceInstruction;

    check-cast p0, Lorg/jf/dexlib2/iface/instruction/formats/Instruction20bc;

    invoke-interface {p0}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction20bc;->getVerificationError()I

    move-result p0

    return p0
.end method
