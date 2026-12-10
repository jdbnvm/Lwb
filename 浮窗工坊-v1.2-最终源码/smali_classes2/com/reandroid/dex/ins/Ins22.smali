.class public abstract Lcom/reandroid/dex/ins/Ins22;
.super Lcom/reandroid/dex/ins/Size4Ins;
.source "Ins22.java"

# interfaces
.implements Lcom/reandroid/dex/ins/RegistersSet;


# direct methods
.method public constructor <init>(Lcom/reandroid/dex/ins/Opcode;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/ins/Opcode<",
            "*>;)V"
        }
    .end annotation

    .line 21
    invoke-direct {p0, p1}, Lcom/reandroid/dex/ins/Size4Ins;-><init>(Lcom/reandroid/dex/ins/Opcode;)V

    return-void
.end method


# virtual methods
.method public abstract getRegister(I)I
.end method

.method public final getRegistersCount()I
    .locals 0

    const/4 p0, 0x2

    return p0
.end method

.method public abstract setRegister(II)V
.end method

.method public final setRegistersCount(I)V
    .locals 0

    return-void
.end method
