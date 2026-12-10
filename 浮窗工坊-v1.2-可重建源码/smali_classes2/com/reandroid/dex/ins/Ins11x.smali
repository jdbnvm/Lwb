.class public Lcom/reandroid/dex/ins/Ins11x;
.super Lcom/reandroid/dex/ins/Size2Ins;
.source "Ins11x.java"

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

    .line 24
    invoke-direct {p0, p1}, Lcom/reandroid/dex/ins/Size2Ins;-><init>(Lcom/reandroid/dex/ins/Opcode;)V

    return-void
.end method


# virtual methods
.method public appendCode(Lcom/reandroid/dex/smali/SmaliWriter;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 51
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/Ins11x;->getOpcode()Lcom/reandroid/dex/ins/Opcode;

    move-result-object v0

    invoke-virtual {v0}, Lcom/reandroid/dex/ins/Opcode;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/reandroid/dex/smali/SmaliWriter;->append(Ljava/lang/CharSequence;)Lcom/reandroid/dex/smali/SmaliWriter;

    const/16 v0, 0x20

    .line 52
    invoke-virtual {p1, v0}, Lcom/reandroid/dex/smali/SmaliWriter;->append(C)Lcom/reandroid/dex/smali/SmaliWriter;

    .line 53
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/Ins11x;->getRegistersIterator()Lcom/reandroid/dex/ins/RegistersIterator;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/ins/RegistersIterator;->append(Lcom/reandroid/dex/smali/SmaliWriter;)V

    return-void
.end method

.method public getData()I
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method public getRegister(I)I
    .locals 0

    const/4 p1, 0x1

    .line 42
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/ins/Ins11x;->getByteUnsigned(I)I

    move-result p0

    return p0
.end method

.method public getRegistersCount()I
    .locals 0

    const/4 p0, 0x1

    return p0
.end method

.method public setData(I)V
    .locals 0

    return-void
.end method

.method public setRegister(II)V
    .locals 0

    const/4 p1, 0x1

    .line 46
    invoke-virtual {p0, p1, p2}, Lcom/reandroid/dex/ins/Ins11x;->setByte(II)V

    return-void
.end method

.method public setRegistersCount(I)V
    .locals 0

    return-void
.end method
