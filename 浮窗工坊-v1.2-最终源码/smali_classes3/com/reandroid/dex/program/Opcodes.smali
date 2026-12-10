.class public interface abstract Lcom/reandroid/dex/program/Opcodes;
.super Ljava/lang/Object;
.source "Opcodes.java"

# interfaces
.implements Ljava/lang/Iterable;
.implements Lcom/reandroid/dex/program/ProgramTypeDescriptor;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T::",
        "Lcom/reandroid/dex/program/InstructionOpcode;",
        ">",
        "Ljava/lang/Object;",
        "Ljava/lang/Iterable<",
        "TT;>;",
        "Lcom/reandroid/dex/program/ProgramTypeDescriptor;"
    }
.end annotation


# virtual methods
.method public abstract count()I
.end method

.method public abstract get(I)Lcom/reandroid/dex/program/InstructionOpcode;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)TT;"
        }
    .end annotation
.end method

.method public abstract get(Ljava/lang/String;)Lcom/reandroid/dex/program/InstructionOpcode;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")TT;"
        }
    .end annotation
.end method

.method public abstract iterator()Ljava/util/Iterator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "TT;>;"
        }
    .end annotation
.end method
