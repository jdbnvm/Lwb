.class public Lcom/reandroid/dex/ins/Size8Ins;
.super Lcom/reandroid/dex/ins/SizeXIns;
.source "Size8Ins.java"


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

    .line 20
    invoke-direct {p0, p1}, Lcom/reandroid/dex/ins/SizeXIns;-><init>(Lcom/reandroid/dex/ins/Opcode;)V

    return-void
.end method


# virtual methods
.method public getCodeUnits()I
    .locals 0

    const/4 p0, 0x4

    return p0
.end method
