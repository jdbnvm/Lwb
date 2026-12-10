.class public interface abstract Lcom/reandroid/dex/program/InstructionSet;
.super Ljava/lang/Object;
.source "InstructionSet.java"

# interfaces
.implements Lcom/reandroid/dex/program/ProgramTypeDescriptor;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T::",
        "Lcom/reandroid/dex/program/Instruction;",
        ">",
        "Ljava/lang/Object;",
        "Lcom/reandroid/dex/program/ProgramTypeDescriptor;"
    }
.end annotation


# virtual methods
.method public abstract get(I)Lcom/reandroid/dex/program/Instruction;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)TT;"
        }
    .end annotation
.end method

.method public abstract getAtAddress(I)Lcom/reandroid/dex/program/Instruction;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)TT;"
        }
    .end annotation
.end method

.method public abstract iterator()Ljava/util/Iterator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "+TT;>;"
        }
    .end annotation
.end method

.method public abstract size()I
.end method
