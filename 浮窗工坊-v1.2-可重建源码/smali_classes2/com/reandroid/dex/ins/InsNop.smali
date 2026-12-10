.class public Lcom/reandroid/dex/ins/InsNop;
.super Lcom/reandroid/dex/ins/Ins10x;
.source "InsNop.java"


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 5
    sget-object v0, Lcom/reandroid/dex/ins/Opcode;->NOP:Lcom/reandroid/dex/ins/Opcode;

    invoke-direct {p0, v0}, Lcom/reandroid/dex/ins/Ins10x;-><init>(Lcom/reandroid/dex/ins/Opcode;)V

    return-void
.end method
