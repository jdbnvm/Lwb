.class public interface abstract Lcom/reandroid/dex/program/Instruction;
.super Ljava/lang/Object;
.source "Instruction.java"

# interfaces
.implements Lcom/reandroid/dex/program/InstructionStatement;


# virtual methods
.method public abstract addReferencingLabel(Ljava/lang/Object;)V
.end method

.method public abstract getAddress()I
.end method

.method public abstract getCodeUnits()I
.end method

.method public abstract getOpcode()Lcom/reandroid/dex/program/InstructionOpcode;
.end method

.method public getReferenceLabelSet()Lcom/reandroid/dex/program/ReferenceLabelSet;
    .locals 0

    const/4 p0, 0x0

    return-object p0
.end method

.method public abstract isRemoved()Z
.end method
