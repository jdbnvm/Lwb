.class public Lcom/reandroid/dex/ins/Ins31t;
.super Lcom/reandroid/dex/ins/Size6Ins;
.source "Ins31t.java"

# interfaces
.implements Lcom/reandroid/dex/ins/RegistersSet;
.implements Lcom/reandroid/dex/program/InstructionLabel;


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

    .line 27
    invoke-direct {p0, p1}, Lcom/reandroid/dex/ins/Size6Ins;-><init>(Lcom/reandroid/dex/ins/Opcode;)V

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

    .line 71
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/Ins31t;->getOpcode()Lcom/reandroid/dex/ins/Opcode;

    move-result-object v0

    .line 72
    invoke-virtual {v0}, Lcom/reandroid/dex/ins/Opcode;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/reandroid/dex/smali/SmaliWriter;->append(Ljava/lang/CharSequence;)Lcom/reandroid/dex/smali/SmaliWriter;

    const/16 v0, 0x20

    .line 73
    invoke-virtual {p1, v0}, Lcom/reandroid/dex/smali/SmaliWriter;->append(C)Lcom/reandroid/dex/smali/SmaliWriter;

    .line 74
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/Ins31t;->getRegistersIterator()Lcom/reandroid/dex/ins/RegistersIterator;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/reandroid/dex/ins/RegistersIterator;->append(Lcom/reandroid/dex/smali/SmaliWriter;)V

    .line 75
    const-string v0, ", "

    invoke-virtual {p1, v0}, Lcom/reandroid/dex/smali/SmaliWriter;->append(Ljava/lang/CharSequence;)Lcom/reandroid/dex/smali/SmaliWriter;

    .line 76
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/Ins31t;->getLabelName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Lcom/reandroid/dex/smali/SmaliWriter;->appendLabelName(Ljava/lang/String;)V

    return-void
.end method

.method public getData()I
    .locals 0

    .line 48
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/Ins31t;->getInteger()I

    move-result p0

    return p0
.end method

.method public getLabelName()Ljava/lang/String;
    .locals 2

    .line 64
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/Ins31t;->getLabelPrefix()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0}, Lcom/reandroid/dex/ins/Ins31t;->getTargetAddress()I

    move-result p0

    const/4 v1, 0x1

    invoke-static {v0, p0, v1}, Lcom/reandroid/utils/HexUtil;->toHex(Ljava/lang/String;II)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method getLabelPrefix()Ljava/lang/String;
    .locals 0

    .line 67
    const-string p0, ":payload_"

    return-object p0
.end method

.method public bridge synthetic getOwnerInstruction()Lcom/reandroid/dex/program/Instruction;
    .locals 0

    .line 24
    invoke-super {p0}, Lcom/reandroid/dex/ins/Size6Ins;->getOwnerInstruction()Lcom/reandroid/dex/ins/Ins;

    move-result-object p0

    return-object p0
.end method

.method public getRegister(I)I
    .locals 0

    const/4 p1, 0x1

    .line 39
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/ins/Ins31t;->getByteUnsigned(I)I

    move-result p0

    return p0
.end method

.method public getRegistersCount()I
    .locals 0

    const/4 p0, 0x1

    return p0
.end method

.method public getTargetAddress()I
    .locals 1

    .line 56
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/Ins31t;->getAddress()I

    move-result v0

    invoke-virtual {p0}, Lcom/reandroid/dex/ins/Ins31t;->getData()I

    move-result p0

    add-int/2addr v0, p0

    return v0
.end method

.method public setData(I)V
    .locals 0

    .line 51
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/ins/Ins31t;->setInteger(I)V

    return-void
.end method

.method public setRegister(II)V
    .locals 0

    const/4 p1, 0x1

    .line 43
    invoke-virtual {p0, p1, p2}, Lcom/reandroid/dex/ins/Ins31t;->setByte(II)V

    return-void
.end method

.method public final setRegistersCount(I)V
    .locals 0

    return-void
.end method

.method public setTargetAddress(I)V
    .locals 1

    .line 60
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/Ins31t;->getAddress()I

    move-result v0

    sub-int/2addr p1, v0

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/ins/Ins31t;->setData(I)V

    return-void
.end method
