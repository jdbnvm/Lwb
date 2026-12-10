.class public Lcom/reandroid/dex/ins/PackedSwitchEntry;
.super Lcom/reandroid/arsc/item/IntegerItem;
.source "PackedSwitchEntry.java"

# interfaces
.implements Lcom/reandroid/dex/ins/SwitchEntry;


# instance fields
.field private targetIns:Lcom/reandroid/dex/program/Instruction;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 32
    invoke-direct {p0}, Lcom/reandroid/arsc/item/IntegerItem;-><init>()V

    return-void
.end method

.method private getParentDataList()Lcom/reandroid/dex/ins/PackedSwitchDataList;
    .locals 0

    .line 132
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/PackedSwitchEntry;->getParent()Lcom/reandroid/arsc/base/Block;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/ins/PackedSwitchDataList;

    return-object p0
.end method


# virtual methods
.method public append(Lcom/reandroid/dex/smali/SmaliWriter;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 74
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliWriter;->newLine()V

    .line 75
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/PackedSwitchEntry;->getLabelName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/reandroid/dex/smali/SmaliWriter;->appendLabelName(Ljava/lang/String;)V

    .line 76
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/PackedSwitchEntry;->get()I

    move-result p0

    .line 77
    invoke-static {p0}, Lcom/reandroid/utils/HexUtil;->toSignedHex(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/reandroid/dex/smali/SmaliWriter;->appendComment(Ljava/lang/String;)V

    .line 78
    invoke-virtual {p1, p0}, Lcom/reandroid/dex/smali/SmaliWriter;->appendResourceIdComment(I)V

    return-void
.end method

.method public appendLabelComment(Lcom/reandroid/dex/smali/SmaliWriter;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 87
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/PackedSwitchEntry;->get()I

    move-result p0

    invoke-static {p0}, Lcom/reandroid/utils/HexUtil;->toSignedHex(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Lcom/reandroid/dex/smali/SmaliWriter;->appendComment(Ljava/lang/String;)V

    return-void
.end method

.method public appendLabelName(Lcom/reandroid/dex/smali/SmaliWriter;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 83
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/PackedSwitchEntry;->getLabelName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Lcom/reandroid/dex/smali/SmaliWriter;->appendLabelName(Ljava/lang/String;)V

    return-void
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    const/4 v1, 0x0

    if-eqz p1, :cond_1

    .line 159
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    if-ne v2, v3, :cond_1

    .line 162
    check-cast p1, Lcom/reandroid/dex/ins/PackedSwitchEntry;

    .line 163
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/PackedSwitchEntry;->getIndex()I

    move-result v2

    invoke-virtual {p1}, Lcom/reandroid/dex/ins/PackedSwitchEntry;->getIndex()I

    move-result v3

    if-ne v2, v3, :cond_1

    invoke-virtual {p0}, Lcom/reandroid/dex/ins/PackedSwitchEntry;->getParent()Lcom/reandroid/arsc/base/Block;

    move-result-object p0

    invoke-virtual {p1}, Lcom/reandroid/dex/ins/PackedSwitchEntry;->getParent()Lcom/reandroid/arsc/base/Block;

    move-result-object p1

    if-ne p0, p1, :cond_1

    return v0

    :cond_1
    return v1
.end method

.method public equalsLabel(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p1, p0, :cond_0

    return v0

    :cond_0
    const/4 v1, 0x0

    if-eqz p1, :cond_1

    .line 124
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    if-ne v2, v3, :cond_1

    .line 127
    check-cast p1, Lcom/reandroid/dex/ins/SwitchEntry;

    .line 128
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/PackedSwitchEntry;->getTargetAddress()I

    move-result p0

    invoke-interface {p1}, Lcom/reandroid/dex/ins/SwitchEntry;->getTargetAddress()I

    move-result p1

    if-ne p0, p1, :cond_1

    return v0

    :cond_1
    return v1
.end method

.method public fromSmali(Lcom/reandroid/dex/smali/model/SmaliPackedSwitchEntry;)V
    .locals 0

    .line 140
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/model/SmaliPackedSwitchEntry;->getRelativeOffset()Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/ins/PackedSwitchEntry;->setAddress(I)V

    return-void
.end method

.method public get()I
    .locals 1

    .line 62
    invoke-direct {p0}, Lcom/reandroid/dex/ins/PackedSwitchEntry;->getParentDataList()Lcom/reandroid/dex/ins/PackedSwitchDataList;

    move-result-object v0

    invoke-virtual {v0}, Lcom/reandroid/dex/ins/PackedSwitchDataList;->getFirstKey()I

    move-result v0

    invoke-virtual {p0}, Lcom/reandroid/dex/ins/PackedSwitchEntry;->getIndex()I

    move-result p0

    add-int/2addr v0, p0

    return v0
.end method

.method public getLabelName()Ljava/lang/String;
    .locals 2

    .line 116
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/PackedSwitchEntry;->getTargetAddress()I

    move-result p0

    const/4 v0, 0x1

    const-string v1, ":pswitch_"

    invoke-static {v1, p0, v0}, Lcom/reandroid/utils/HexUtil;->toHex(Ljava/lang/String;II)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getLabelType()Lcom/reandroid/dex/program/InstructionLabelType;
    .locals 0

    .line 111
    sget-object p0, Lcom/reandroid/dex/program/InstructionLabelType;->P_SWITCH:Lcom/reandroid/dex/program/InstructionLabelType;

    return-object p0
.end method

.method public getOwnerAddress()I
    .locals 0

    .line 92
    invoke-super {p0}, Lcom/reandroid/arsc/item/IntegerItem;->get()I

    move-result p0

    return p0
.end method

.method public getOwnerInstruction()Lcom/reandroid/dex/ins/InsPackedSwitchData;
    .locals 0

    .line 57
    invoke-direct {p0}, Lcom/reandroid/dex/ins/PackedSwitchEntry;->getParentDataList()Lcom/reandroid/dex/ins/PackedSwitchDataList;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/ins/PackedSwitchDataList;->getSwitchData()Lcom/reandroid/dex/ins/InsPackedSwitchData;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic getOwnerInstruction()Lcom/reandroid/dex/ins/InsSwitchPayload;
    .locals 0

    .line 27
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/PackedSwitchEntry;->getOwnerInstruction()Lcom/reandroid/dex/ins/InsPackedSwitchData;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic getOwnerInstruction()Lcom/reandroid/dex/ins/PayloadData;
    .locals 0

    .line 27
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/PackedSwitchEntry;->getOwnerInstruction()Lcom/reandroid/dex/ins/InsPackedSwitchData;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic getOwnerInstruction()Lcom/reandroid/dex/program/Instruction;
    .locals 0

    .line 27
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/PackedSwitchEntry;->getOwnerInstruction()Lcom/reandroid/dex/ins/InsPackedSwitchData;

    move-result-object p0

    return-object p0
.end method

.method public getTargetAddress()I
    .locals 1

    .line 101
    invoke-direct {p0}, Lcom/reandroid/dex/ins/PackedSwitchEntry;->getParentDataList()Lcom/reandroid/dex/ins/PackedSwitchDataList;

    move-result-object v0

    invoke-virtual {v0}, Lcom/reandroid/dex/ins/PackedSwitchDataList;->getBaseAddress()I

    move-result v0

    invoke-virtual {p0}, Lcom/reandroid/dex/ins/PackedSwitchEntry;->getOwnerAddress()I

    move-result p0

    add-int/2addr v0, p0

    return v0
.end method

.method public getTargetInstruction()Lcom/reandroid/dex/program/Instruction;
    .locals 1

    .line 37
    iget-object v0, p0, Lcom/reandroid/dex/ins/PackedSwitchEntry;->targetIns:Lcom/reandroid/dex/program/Instruction;

    if-nez v0, :cond_0

    .line 39
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/PackedSwitchEntry;->findTargetIns()Lcom/reandroid/dex/ins/Ins;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/ins/PackedSwitchEntry;->setTargetInstruction(Lcom/reandroid/dex/program/Instruction;)V

    .line 40
    iget-object p0, p0, Lcom/reandroid/dex/ins/PackedSwitchEntry;->targetIns:Lcom/reandroid/dex/program/Instruction;

    return-object p0

    :cond_0
    return-object v0
.end method

.method public hashCode()I
    .locals 0

    .line 151
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/PackedSwitchEntry;->getIndex()I

    move-result p0

    return p0
.end method

.method public merge(Lcom/reandroid/dex/ins/PackedSwitchEntry;)V
    .locals 0

    .line 136
    invoke-virtual {p1}, Lcom/reandroid/dex/ins/PackedSwitchEntry;->getOwnerAddress()I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/ins/PackedSwitchEntry;->setAddress(I)V

    return-void
.end method

.method public set(I)V
    .locals 1

    .line 67
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/PackedSwitchEntry;->get()I

    move-result v0

    if-eq p1, v0, :cond_0

    .line 68
    invoke-direct {p0}, Lcom/reandroid/dex/ins/PackedSwitchEntry;->getParentDataList()Lcom/reandroid/dex/ins/PackedSwitchDataList;

    move-result-object v0

    invoke-virtual {p0}, Lcom/reandroid/dex/ins/PackedSwitchEntry;->getIndex()I

    move-result p0

    invoke-virtual {v0, p0, p1}, Lcom/reandroid/dex/ins/PackedSwitchDataList;->onDataChange(II)V

    :cond_0
    return-void
.end method

.method public setAddress(I)V
    .locals 0

    .line 96
    invoke-super {p0, p1}, Lcom/reandroid/arsc/item/IntegerItem;->set(I)V

    return-void
.end method

.method public setTargetAddress(I)V
    .locals 1

    .line 106
    invoke-direct {p0}, Lcom/reandroid/dex/ins/PackedSwitchEntry;->getParentDataList()Lcom/reandroid/dex/ins/PackedSwitchDataList;

    move-result-object v0

    invoke-virtual {v0}, Lcom/reandroid/dex/ins/PackedSwitchDataList;->getBaseAddress()I

    move-result v0

    sub-int/2addr p1, v0

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/ins/PackedSwitchEntry;->setAddress(I)V

    return-void
.end method

.method public setTargetInstruction(Lcom/reandroid/dex/program/Instruction;)V
    .locals 1

    .line 47
    iget-object v0, p0, Lcom/reandroid/dex/ins/PackedSwitchEntry;->targetIns:Lcom/reandroid/dex/program/Instruction;

    if-eq p1, v0, :cond_0

    .line 48
    iput-object p1, p0, Lcom/reandroid/dex/ins/PackedSwitchEntry;->targetIns:Lcom/reandroid/dex/program/Instruction;

    if-eqz p1, :cond_0

    .line 50
    invoke-interface {p1, p0}, Lcom/reandroid/dex/program/Instruction;->addReferencingLabel(Ljava/lang/Object;)V

    :cond_0
    return-void
.end method

.method public toSmali()Lcom/reandroid/dex/smali/model/SmaliPackedSwitchEntry;
    .locals 2

    .line 144
    new-instance v0, Lcom/reandroid/dex/smali/model/SmaliPackedSwitchEntry;

    invoke-direct {v0}, Lcom/reandroid/dex/smali/model/SmaliPackedSwitchEntry;-><init>()V

    .line 145
    invoke-virtual {v0}, Lcom/reandroid/dex/smali/model/SmaliPackedSwitchEntry;->getLabel()Lcom/reandroid/dex/smali/model/SmaliLabel;

    move-result-object v1

    invoke-virtual {p0}, Lcom/reandroid/dex/ins/PackedSwitchEntry;->getLabelName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Lcom/reandroid/dex/smali/model/SmaliLabel;->setLabelName(Ljava/lang/String;)V

    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .locals 0

    .line 168
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/PackedSwitchEntry;->getLabelName()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
