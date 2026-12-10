.class public Lcom/reandroid/dex/ins/Ins21t;
.super Lcom/reandroid/dex/ins/Size4Ins;
.source "Ins21t.java"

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

    .line 28
    invoke-direct {p0, p1}, Lcom/reandroid/dex/ins/Size4Ins;-><init>(Lcom/reandroid/dex/ins/Opcode;)V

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

    .line 74
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/Ins21t;->getOpcode()Lcom/reandroid/dex/ins/Opcode;

    move-result-object v0

    .line 75
    invoke-virtual {v0}, Lcom/reandroid/dex/ins/Opcode;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/reandroid/dex/smali/SmaliWriter;->append(Ljava/lang/CharSequence;)Lcom/reandroid/dex/smali/SmaliWriter;

    const/16 v0, 0x20

    .line 76
    invoke-virtual {p1, v0}, Lcom/reandroid/dex/smali/SmaliWriter;->append(C)Lcom/reandroid/dex/smali/SmaliWriter;

    .line 77
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/Ins21t;->getRegistersIterator()Lcom/reandroid/dex/ins/RegistersIterator;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/reandroid/dex/ins/RegistersIterator;->append(Lcom/reandroid/dex/smali/SmaliWriter;)V

    .line 78
    const-string v0, ", "

    invoke-virtual {p1, v0}, Lcom/reandroid/dex/smali/SmaliWriter;->append(Ljava/lang/CharSequence;)Lcom/reandroid/dex/smali/SmaliWriter;

    .line 79
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/Ins21t;->getLabelName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Lcom/reandroid/dex/smali/SmaliWriter;->appendLabelName(Ljava/lang/String;)V

    return-void
.end method

.method public getData()I
    .locals 0

    .line 49
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/Ins21t;->getShortSigned()I

    move-result p0

    return p0
.end method

.method public getLabelName()Ljava/lang/String;
    .locals 2

    .line 69
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/Ins21t;->getTargetAddress()I

    move-result p0

    const/4 v0, 0x1

    const-string v1, ":cond_"

    invoke-static {v1, p0, v0}, Lcom/reandroid/utils/HexUtil;->toHex(Ljava/lang/String;II)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getLabelType()Lcom/reandroid/dex/program/InstructionLabelType;
    .locals 0

    .line 65
    sget-object p0, Lcom/reandroid/dex/program/InstructionLabelType;->COND:Lcom/reandroid/dex/program/InstructionLabelType;

    return-object p0
.end method

.method public bridge synthetic getOwnerInstruction()Lcom/reandroid/dex/program/Instruction;
    .locals 0

    .line 25
    invoke-super {p0}, Lcom/reandroid/dex/ins/Size4Ins;->getOwnerInstruction()Lcom/reandroid/dex/ins/Ins;

    move-result-object p0

    return-object p0
.end method

.method public getRegister(I)I
    .locals 0

    const/4 p1, 0x1

    .line 40
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/ins/Ins21t;->getByteUnsigned(I)I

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

    .line 57
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/Ins21t;->getAddress()I

    move-result v0

    invoke-virtual {p0}, Lcom/reandroid/dex/ins/Ins21t;->getData()I

    move-result p0

    add-int/2addr v0, p0

    return v0
.end method

.method public setData(I)V
    .locals 1

    const/4 v0, 0x2

    .line 53
    invoke-virtual {p0, v0, p1}, Lcom/reandroid/dex/ins/Ins21t;->setShort(II)V

    return-void
.end method

.method public setRegister(II)V
    .locals 0

    const/4 p1, 0x1

    .line 44
    invoke-virtual {p0, p1, p2}, Lcom/reandroid/dex/ins/Ins21t;->setByte(II)V

    return-void
.end method

.method public setRegistersCount(I)V
    .locals 0

    return-void
.end method

.method public setTargetAddress(I)V
    .locals 1

    .line 61
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/Ins21t;->getAddress()I

    move-result v0

    sub-int/2addr p1, v0

    const/4 v0, 0x2

    invoke-virtual {p0, v0, p1}, Lcom/reandroid/dex/ins/Ins21t;->setShort(II)V

    return-void
.end method
