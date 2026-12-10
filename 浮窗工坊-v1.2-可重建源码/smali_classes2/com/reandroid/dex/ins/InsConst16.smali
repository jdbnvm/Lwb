.class public Lcom/reandroid/dex/ins/InsConst16;
.super Lcom/reandroid/dex/ins/Ins21s;
.source "InsConst16.java"

# interfaces
.implements Lcom/reandroid/dex/ins/RegistersSet;
.implements Lcom/reandroid/dex/ins/ConstNumber;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 21
    sget-object v0, Lcom/reandroid/dex/ins/Opcode;->CONST_16:Lcom/reandroid/dex/ins/Opcode;

    invoke-direct {p0, v0}, Lcom/reandroid/dex/ins/Ins21s;-><init>(Lcom/reandroid/dex/ins/Opcode;)V

    return-void
.end method


# virtual methods
.method public get()I
    .locals 0

    .line 26
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/InsConst16;->getData()I

    move-result p0

    return p0
.end method

.method public getRegister()I
    .locals 1

    const/4 v0, 0x0

    .line 34
    invoke-virtual {p0, v0}, Lcom/reandroid/dex/ins/InsConst16;->getRegister(I)I

    move-result p0

    return p0
.end method

.method public set(I)V
    .locals 0

    .line 30
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/ins/InsConst16;->setData(I)V

    return-void
.end method

.method public setRegister(I)V
    .locals 1

    const/4 v0, 0x0

    .line 38
    invoke-virtual {p0, v0, p1}, Lcom/reandroid/dex/ins/InsConst16;->setRegister(II)V

    return-void
.end method
