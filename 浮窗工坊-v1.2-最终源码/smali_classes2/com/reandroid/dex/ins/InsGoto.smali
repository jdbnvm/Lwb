.class public Lcom/reandroid/dex/ins/InsGoto;
.super Lcom/reandroid/dex/ins/SizeXIns;
.source "InsGoto.java"

# interfaces
.implements Lcom/reandroid/dex/program/InstructionLabel;


# instance fields
.field private opcode:Lcom/reandroid/dex/ins/Opcode;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/ins/Opcode<",
            "*>;"
        }
    .end annotation
.end field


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

    .line 31
    invoke-direct {p0, p1}, Lcom/reandroid/dex/ins/SizeXIns;-><init>(Lcom/reandroid/dex/ins/Opcode;)V

    .line 32
    iput-object p1, p0, Lcom/reandroid/dex/ins/InsGoto;->opcode:Lcom/reandroid/dex/ins/Opcode;

    return-void
.end method

.method private canFitOpcode(I)Z
    .locals 3

    .line 102
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/InsGoto;->getOpcode()Lcom/reandroid/dex/ins/Opcode;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/ins/Opcode;->size()I

    move-result p0

    const/4 v0, 0x2

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-ne p0, v0, :cond_1

    int-to-byte p0, p1

    if-ne p1, p0, :cond_0

    return v2

    :cond_0
    return v1

    :cond_1
    const/4 v0, 0x4

    if-ne p0, v0, :cond_3

    int-to-short p0, p1

    if-ne p1, p0, :cond_2

    return v2

    :cond_2
    return v1

    :cond_3
    return v2
.end method

.method private ensureFittingOpcode(I)V
    .locals 2

    .line 112
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/InsGoto;->getOpcode()Lcom/reandroid/dex/ins/Opcode;

    move-result-object v0

    invoke-virtual {v0}, Lcom/reandroid/dex/ins/Opcode;->size()I

    move-result v0

    const/4 v1, 0x2

    if-ne v0, v1, :cond_1

    int-to-byte v1, p1

    if-eq p1, v1, :cond_1

    int-to-short v0, p1

    if-ne p1, v0, :cond_0

    .line 115
    sget-object p1, Lcom/reandroid/dex/ins/Opcode;->GOTO_16:Lcom/reandroid/dex/ins/Opcode;

    goto :goto_0

    .line 117
    :cond_0
    sget-object p1, Lcom/reandroid/dex/ins/Opcode;->GOTO_32:Lcom/reandroid/dex/ins/Opcode;

    goto :goto_0

    :cond_1
    const/4 v1, 0x4

    if-ne v0, v1, :cond_2

    int-to-short v0, p1

    if-eq p1, v0, :cond_2

    .line 120
    sget-object p1, Lcom/reandroid/dex/ins/Opcode;->GOTO_32:Lcom/reandroid/dex/ins/Opcode;

    goto :goto_0

    :cond_2
    const/4 p1, 0x0

    :goto_0
    if-eqz p1, :cond_3

    .line 123
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/ins/InsGoto;->setOpcode(Lcom/reandroid/dex/ins/Opcode;)V

    :cond_3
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

    .line 87
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/InsGoto;->getOpcode()Lcom/reandroid/dex/ins/Opcode;

    move-result-object v0

    invoke-virtual {v0}, Lcom/reandroid/dex/ins/Opcode;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/reandroid/dex/smali/SmaliWriter;->append(Ljava/lang/CharSequence;)Lcom/reandroid/dex/smali/SmaliWriter;

    const/16 v0, 0x20

    .line 88
    invoke-virtual {p1, v0}, Lcom/reandroid/dex/smali/SmaliWriter;->append(C)Lcom/reandroid/dex/smali/SmaliWriter;

    .line 89
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/InsGoto;->getLabelName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Lcom/reandroid/dex/smali/SmaliWriter;->appendLabelName(Ljava/lang/String;)V

    return-void
.end method

.method public getCodeUnits()I
    .locals 0

    .line 94
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/InsGoto;->getOpcode()Lcom/reandroid/dex/ins/Opcode;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/ins/Opcode;->size()I

    move-result p0

    div-int/lit8 p0, p0, 0x2

    return p0
.end method

.method public getData()I
    .locals 2

    .line 36
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/InsGoto;->getOpcode()Lcom/reandroid/dex/ins/Opcode;

    move-result-object v0

    invoke-virtual {v0}, Lcom/reandroid/dex/ins/Opcode;->size()I

    move-result v0

    const/4 v1, 0x2

    if-ne v0, v1, :cond_0

    .line 38
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/InsGoto;->getByteSigned()I

    move-result p0

    return p0

    :cond_0
    const/4 v1, 0x4

    if-ne v0, v1, :cond_1

    .line 41
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/InsGoto;->getShortSigned()I

    move-result p0

    return p0

    .line 43
    :cond_1
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/InsGoto;->getInteger()I

    move-result p0

    return p0
.end method

.method public getLabelName()Ljava/lang/String;
    .locals 2

    .line 83
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/InsGoto;->getTargetAddress()I

    move-result p0

    const/4 v0, 0x1

    const-string v1, ":goto_"

    invoke-static {v1, p0, v0}, Lcom/reandroid/utils/HexUtil;->toHex(Ljava/lang/String;II)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getLabelType()Lcom/reandroid/dex/program/InstructionLabelType;
    .locals 0

    .line 79
    sget-object p0, Lcom/reandroid/dex/program/InstructionLabelType;->GOTO:Lcom/reandroid/dex/program/InstructionLabelType;

    return-object p0
.end method

.method public getOpcode()Lcom/reandroid/dex/ins/Opcode;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/reandroid/dex/ins/Opcode<",
            "*>;"
        }
    .end annotation

    .line 99
    iget-object p0, p0, Lcom/reandroid/dex/ins/InsGoto;->opcode:Lcom/reandroid/dex/ins/Opcode;

    return-object p0
.end method

.method public bridge synthetic getOpcode()Lcom/reandroid/dex/program/InstructionOpcode;
    .locals 0

    .line 26
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/InsGoto;->getOpcode()Lcom/reandroid/dex/ins/Opcode;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic getOwnerInstruction()Lcom/reandroid/dex/program/Instruction;
    .locals 0

    .line 26
    invoke-super {p0}, Lcom/reandroid/dex/ins/SizeXIns;->getOwnerInstruction()Lcom/reandroid/dex/ins/Ins;

    move-result-object p0

    return-object p0
.end method

.method public getTargetAddress()I
    .locals 1

    .line 58
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/InsGoto;->getAddress()I

    move-result v0

    invoke-virtual {p0}, Lcom/reandroid/dex/ins/InsGoto;->getData()I

    move-result p0

    add-int/2addr v0, p0

    return v0
.end method

.method public setData(I)V
    .locals 3

    .line 47
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/InsGoto;->getOpcode()Lcom/reandroid/dex/ins/Opcode;

    move-result-object v0

    invoke-virtual {v0}, Lcom/reandroid/dex/ins/Opcode;->size()I

    move-result v0

    const/4 v1, 0x2

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    .line 49
    invoke-virtual {p0, v0, p1}, Lcom/reandroid/dex/ins/InsGoto;->setByte(II)V

    return-void

    :cond_0
    const/4 v2, 0x4

    if-ne v0, v2, :cond_1

    .line 51
    invoke-virtual {p0, v1, p1}, Lcom/reandroid/dex/ins/InsGoto;->setShort(II)V

    return-void

    .line 53
    :cond_1
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/ins/InsGoto;->setInteger(I)V

    return-void
.end method

.method public setOpcode(Lcom/reandroid/dex/ins/Opcode;)V
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/ins/Opcode<",
            "Lcom/reandroid/dex/ins/InsGoto;",
            ">;)V"
        }
    .end annotation

    .line 127
    iget-object v0, p0, Lcom/reandroid/dex/ins/InsGoto;->opcode:Lcom/reandroid/dex/ins/Opcode;

    if-eq p1, v0, :cond_1

    .line 130
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/InsGoto;->getData()I

    move-result v0

    .line 131
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/InsGoto;->getInsBlockList()Lcom/reandroid/dex/ins/InsBlockList;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 133
    invoke-virtual {v1}, Lcom/reandroid/dex/ins/InsBlockList;->link()V

    .line 135
    :cond_0
    iput-object p1, p0, Lcom/reandroid/dex/ins/InsGoto;->opcode:Lcom/reandroid/dex/ins/Opcode;

    .line 136
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/InsGoto;->getValueBytes()Lcom/reandroid/arsc/item/ByteArray;

    move-result-object v2

    const/4 v3, 0x0

    .line 137
    invoke-virtual {v2, v3}, Lcom/reandroid/arsc/item/ByteArray;->setSize(I)V

    .line 138
    invoke-virtual {p1}, Lcom/reandroid/dex/ins/Opcode;->size()I

    move-result v4

    invoke-virtual {v2, v4}, Lcom/reandroid/arsc/item/ByteArray;->setSize(I)V

    .line 139
    invoke-virtual {p1}, Lcom/reandroid/dex/ins/Opcode;->getValue()I

    move-result p1

    invoke-virtual {v2, v3, p1}, Lcom/reandroid/arsc/item/ByteArray;->putShort(II)V

    .line 140
    invoke-virtual {p0, v0}, Lcom/reandroid/dex/ins/InsGoto;->setData(I)V

    if-eqz v1, :cond_1

    .line 142
    invoke-virtual {v1}, Lcom/reandroid/dex/ins/InsBlockList;->unlink()V

    :cond_1
    return-void
.end method

.method public setTargetAddress(I)V
    .locals 2

    .line 62
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/InsGoto;->getAddress()I

    move-result v0

    sub-int v0, p1, v0

    .line 63
    invoke-direct {p0, v0}, Lcom/reandroid/dex/ins/InsGoto;->canFitOpcode(I)Z

    move-result v1

    if-nez v1, :cond_2

    .line 65
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/InsGoto;->getInsBlockList()Lcom/reandroid/dex/ins/InsBlockList;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 67
    invoke-virtual {v1, p1}, Lcom/reandroid/dex/ins/InsBlockList;->getAtAddress(I)Lcom/reandroid/dex/ins/Ins;

    move-result-object v1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    .line 69
    :goto_0
    invoke-direct {p0, v0}, Lcom/reandroid/dex/ins/InsGoto;->ensureFittingOpcode(I)V

    if-eqz v1, :cond_1

    .line 71
    invoke-virtual {v1}, Lcom/reandroid/dex/ins/Ins;->getAddress()I

    move-result p1

    .line 73
    :cond_1
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/InsGoto;->getAddress()I

    move-result v0

    sub-int v0, p1, v0

    .line 75
    :cond_2
    invoke-virtual {p0, v0}, Lcom/reandroid/dex/ins/InsGoto;->setData(I)V

    return-void
.end method
