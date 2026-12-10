.class public interface abstract Lcom/reandroid/dex/ins/SwitchEntry;
.super Ljava/lang/Object;
.source "SwitchEntry.java"

# interfaces
.implements Lcom/reandroid/dex/ins/PayloadEntry;
.implements Lcom/reandroid/dex/program/InstructionLabel;


# virtual methods
.method public addEquivalentIfEq(I)V
    .locals 6

    .line 43
    invoke-interface {p0}, Lcom/reandroid/dex/ins/SwitchEntry;->getInsSwitch()Lcom/reandroid/dex/ins/InsSwitch;

    move-result-object v0

    .line 44
    invoke-virtual {v0}, Lcom/reandroid/dex/ins/InsSwitch;->getInstructionList()Lcom/reandroid/dex/data/InstructionList;

    move-result-object v1

    .line 46
    invoke-interface {p0}, Lcom/reandroid/dex/ins/SwitchEntry;->getTargetInstruction()Lcom/reandroid/dex/program/Instruction;

    move-result-object v2

    check-cast v2, Lcom/reandroid/dex/ins/Ins;

    .line 49
    invoke-virtual {v0}, Lcom/reandroid/dex/ins/InsSwitch;->getIndex()I

    move-result v3

    const/4 v4, 0x1

    add-int/2addr v3, v4

    .line 51
    invoke-interface {p0}, Lcom/reandroid/dex/ins/SwitchEntry;->get()I

    move-result p0

    .line 48
    invoke-virtual {v1, v3, p1, p0}, Lcom/reandroid/dex/data/InstructionList;->createConstIntegerAt(III)Lcom/reandroid/dex/ins/ConstNumber;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/ins/Ins;

    .line 54
    sget-object v3, Lcom/reandroid/dex/ins/Opcode;->IF_EQ:Lcom/reandroid/dex/ins/Opcode;

    invoke-virtual {v3}, Lcom/reandroid/dex/ins/Opcode;->newInstance()Lcom/reandroid/dex/ins/Ins;

    move-result-object v3

    check-cast v3, Lcom/reandroid/dex/ins/Ins22t;

    const/4 v5, 0x0

    .line 55
    invoke-virtual {v0}, Lcom/reandroid/dex/ins/InsSwitch;->getRegister()I

    move-result v0

    invoke-virtual {v3, v5, v0}, Lcom/reandroid/dex/ins/Ins22t;->setRegister(II)V

    .line 56
    invoke-virtual {v3, v4, p1}, Lcom/reandroid/dex/ins/Ins22t;->setRegister(II)V

    .line 57
    invoke-virtual {v3, v2}, Lcom/reandroid/dex/ins/Ins22t;->setTargetInstruction(Lcom/reandroid/dex/program/Instruction;)V

    .line 58
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/Ins;->getIndex()I

    move-result p0

    add-int/2addr p0, v4

    invoke-virtual {v1, p0, v3}, Lcom/reandroid/dex/data/InstructionList;->add(ILcom/reandroid/dex/ins/Ins;)V

    .line 59
    invoke-virtual {v3, v2}, Lcom/reandroid/dex/ins/Ins22t;->setTargetInstruction(Lcom/reandroid/dex/program/Instruction;)V

    return-void
.end method

.method public findTargetIns()Lcom/reandroid/dex/ins/Ins;
    .locals 1

    .line 63
    invoke-interface {p0}, Lcom/reandroid/dex/ins/SwitchEntry;->getOwnerInstruction()Lcom/reandroid/dex/ins/InsSwitchPayload;

    move-result-object v0

    invoke-virtual {v0}, Lcom/reandroid/dex/ins/InsSwitchPayload;->getInsBlockList()Lcom/reandroid/dex/ins/InsBlockList;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 65
    invoke-interface {p0}, Lcom/reandroid/dex/ins/SwitchEntry;->getTargetAddress()I

    move-result p0

    invoke-virtual {v0, p0}, Lcom/reandroid/dex/ins/InsBlockList;->getAtAddress(I)Lcom/reandroid/dex/ins/Ins;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public getInsSwitch()Lcom/reandroid/dex/ins/InsSwitch;
    .locals 0

    .line 27
    invoke-interface {p0}, Lcom/reandroid/dex/ins/SwitchEntry;->getOwnerInstruction()Lcom/reandroid/dex/ins/InsSwitchPayload;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 29
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/InsSwitchPayload;->getSwitch()Lcom/reandroid/dex/ins/InsSwitch;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public abstract getOwnerInstruction()Lcom/reandroid/dex/ins/InsSwitchPayload;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/reandroid/dex/ins/InsSwitchPayload<",
            "*>;"
        }
    .end annotation
.end method

.method public bridge synthetic getOwnerInstruction()Lcom/reandroid/dex/ins/PayloadData;
    .locals 0

    .line 21
    invoke-interface {p0}, Lcom/reandroid/dex/ins/SwitchEntry;->getOwnerInstruction()Lcom/reandroid/dex/ins/InsSwitchPayload;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic getOwnerInstruction()Lcom/reandroid/dex/program/Instruction;
    .locals 0

    .line 21
    invoke-interface {p0}, Lcom/reandroid/dex/ins/SwitchEntry;->getOwnerInstruction()Lcom/reandroid/dex/ins/InsSwitchPayload;

    move-result-object p0

    return-object p0
.end method

.method public isRemoved()Z
    .locals 0

    .line 35
    invoke-interface {p0}, Lcom/reandroid/dex/ins/SwitchEntry;->getOwnerInstruction()Lcom/reandroid/dex/ins/InsSwitchPayload;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/ins/InsSwitchPayload;->isRemoved()Z

    move-result p0

    return p0
.end method

.method public updateTargetAddress()V
    .locals 1

    .line 39
    invoke-interface {p0}, Lcom/reandroid/dex/ins/SwitchEntry;->getTargetInstruction()Lcom/reandroid/dex/program/Instruction;

    move-result-object v0

    invoke-interface {v0}, Lcom/reandroid/dex/program/Instruction;->getAddress()I

    move-result v0

    invoke-interface {p0, v0}, Lcom/reandroid/dex/ins/SwitchEntry;->setTargetAddress(I)V

    return-void
.end method
