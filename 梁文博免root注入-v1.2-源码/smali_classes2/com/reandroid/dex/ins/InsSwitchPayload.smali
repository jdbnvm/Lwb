.class public abstract Lcom/reandroid/dex/ins/InsSwitchPayload;
.super Lcom/reandroid/dex/ins/PayloadData;

# interfaces
.implements Lcom/reandroid/dex/program/InstructionLabelSet;
.implements Lcom/reandroid/dex/smali/SmaliRegion;
.implements Lcom/reandroid/dex/smali/SmaliFormat;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T::",
        "Lcom/reandroid/dex/ins/SwitchEntry;",
        ">",
        "Lcom/reandroid/dex/ins/PayloadData<",
        "TT;>;",
        "Lcom/reandroid/dex/program/InstructionLabelSet;",
        "Lcom/reandroid/dex/smali/SmaliRegion;",
        "Lcom/reandroid/dex/smali/SmaliFormat;"
    }
.end annotation


# instance fields
.field private insSwitch:Lcom/reandroid/dex/ins/InsSwitch;


# direct methods
.method public constructor <init>(ILcom/reandroid/dex/ins/Opcode;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Lcom/reandroid/dex/ins/Opcode<",
            "*>;)V"
        }
    .end annotation

    invoke-direct {p0, p1, p2}, Lcom/reandroid/dex/ins/PayloadData;-><init>(ILcom/reandroid/dex/ins/Opcode;)V

    return-void
.end method

.method private findByAddress()Lcom/reandroid/dex/ins/InsSwitch;
    .locals 3

    invoke-virtual {p0}, Lcom/reandroid/dex/ins/InsSwitchPayload;->getInstructionList()Lcom/reandroid/dex/data/InstructionList;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Lcom/reandroid/dex/ins/InsSwitchPayload;->getSwitchOpcode()Lcom/reandroid/dex/ins/Opcode;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/reandroid/dex/data/InstructionList;->iterator(Lcom/reandroid/dex/ins/Opcode;)Ljava/util/Iterator;

    move-result-object v0

    invoke-virtual {p0}, Lcom/reandroid/dex/ins/InsSwitchPayload;->getAddress()I

    move-result p0

    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/reandroid/dex/ins/InsSwitch;

    invoke-virtual {v1}, Lcom/reandroid/dex/ins/InsSwitch;->getTargetAddress()I

    move-result v2

    if-ne v2, p0, :cond_0

    return-object v1

    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method private findOnReferencingLabels()Lcom/reandroid/dex/ins/InsSwitch;
    .locals 4

    invoke-virtual {p0}, Lcom/reandroid/dex/ins/InsSwitchPayload;->getReferencingLabels()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/reandroid/dex/program/InstructionLabel;

    invoke-interface {v1}, Lcom/reandroid/dex/program/InstructionLabel;->getOwnerInstruction()Lcom/reandroid/dex/program/Instruction;

    move-result-object v1

    instance-of v2, v1, Lcom/reandroid/dex/ins/InsSwitch;

    if-eqz v2, :cond_0

    check-cast v1, Lcom/reandroid/dex/ins/InsSwitch;

    invoke-virtual {v1}, Lcom/reandroid/dex/ins/InsSwitch;->getOpcode()Lcom/reandroid/dex/ins/Opcode;

    move-result-object v2

    invoke-virtual {p0}, Lcom/reandroid/dex/ins/InsSwitchPayload;->getSwitchOpcode()Lcom/reandroid/dex/ins/Opcode;

    move-result-object v3

    if-ne v2, v3, :cond_0

    return-object v1

    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method


# virtual methods
.method detachTargetInstructions()V
    .locals 2

    invoke-super {p0}, Lcom/reandroid/dex/ins/PayloadData;->detachTargetInstructions()V

    invoke-virtual {p0}, Lcom/reandroid/dex/ins/InsSwitchPayload;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/dex/ins/SwitchEntry;

    const/4 v1, 0x0

    invoke-interface {v0, v1}, Lcom/reandroid/dex/ins/SwitchEntry;->setTargetInstruction(Lcom/reandroid/dex/program/Instruction;)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public getReferences()Ljava/util/Iterator;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/arsc/item/IntegerReference;",
            ">;"
        }
    .end annotation

    invoke-virtual {p0}, Lcom/reandroid/dex/ins/InsSwitchPayload;->iterator()Ljava/util/Iterator;

    move-result-object p0

    invoke-static {p0}, Lcom/reandroid/utils/ObjectsUtil;->cast(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/Iterator;

    return-object p0
.end method

.method public getSwitch()Lcom/reandroid/dex/ins/InsSwitch;
    .locals 1

    iget-object v0, p0, Lcom/reandroid/dex/ins/InsSwitchPayload;->insSwitch:Lcom/reandroid/dex/ins/InsSwitch;

    if-nez v0, :cond_1

    invoke-direct {p0}, Lcom/reandroid/dex/ins/InsSwitchPayload;->findOnReferencingLabels()Lcom/reandroid/dex/ins/InsSwitch;

    move-result-object v0

    if-nez v0, :cond_0

    invoke-direct {p0}, Lcom/reandroid/dex/ins/InsSwitchPayload;->findByAddress()Lcom/reandroid/dex/ins/InsSwitch;

    move-result-object v0

    :cond_0
    iput-object v0, p0, Lcom/reandroid/dex/ins/InsSwitchPayload;->insSwitch:Lcom/reandroid/dex/ins/InsSwitch;

    if-eqz v0, :cond_1

    invoke-virtual {v0, p0}, Lcom/reandroid/dex/ins/InsSwitch;->setPayload(Lcom/reandroid/dex/ins/InsSwitchPayload;)V

    :cond_1
    return-object v0
.end method

.method public abstract getSwitchOpcode()Lcom/reandroid/dex/ins/Opcode;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/reandroid/dex/ins/Opcode<",
            "+",
            "Lcom/reandroid/dex/ins/InsSwitch;",
            ">;"
        }
    .end annotation
.end method

.method linkTargetInstruction()V
    .locals 1

    invoke-super {p0}, Lcom/reandroid/dex/ins/PayloadData;->linkTargetInstruction()V

    invoke-virtual {p0}, Lcom/reandroid/dex/ins/InsSwitchPayload;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/dex/ins/SwitchEntry;

    invoke-interface {v0}, Lcom/reandroid/dex/ins/SwitchEntry;->getTargetInstruction()Lcom/reandroid/dex/program/Instruction;

    goto :goto_0

    :cond_0
    return-void
.end method

.method public replaceByIfEq(I)V
    .locals 5

    invoke-virtual {p0}, Lcom/reandroid/dex/ins/InsSwitchPayload;->getSwitch()Lcom/reandroid/dex/ins/InsSwitch;

    move-result-object v0

    invoke-virtual {p0}, Lcom/reandroid/dex/ins/InsSwitchPayload;->getInsBlockList()Lcom/reandroid/dex/ins/InsBlockList;

    move-result-object v1

    new-instance v2, Ljava/lang/Object;

    invoke-direct {v2}, Ljava/lang/Object;-><init>()V

    invoke-virtual {v1, v2}, Lcom/reandroid/dex/ins/InsBlockList;->link(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {p0}, Lcom/reandroid/dex/ins/InsSwitchPayload;->linkTargetInstruction()V

    invoke-virtual {p0}, Lcom/reandroid/dex/ins/InsSwitchPayload;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_0

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/reandroid/dex/ins/SwitchEntry;

    invoke-interface {v4, p1}, Lcom/reandroid/dex/ins/SwitchEntry;->addEquivalentIfEq(I)V

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/InsSwitchPayload;->getInstructionList()Lcom/reandroid/dex/data/InstructionList;

    move-result-object p1

    invoke-virtual {p1, v0}, Lcom/reandroid/dex/data/InstructionList;->remove(Lcom/reandroid/dex/ins/Ins;)Z

    invoke-virtual {p1, p0}, Lcom/reandroid/dex/data/InstructionList;->remove(Lcom/reandroid/dex/ins/Ins;)Z

    invoke-virtual {v1, v2}, Lcom/reandroid/dex/ins/InsBlockList;->unlinkLocked(Ljava/lang/Object;)V

    return-void
.end method

.method public replaceByIfEq()Z
    .locals 5

    invoke-virtual {p0}, Lcom/reandroid/dex/ins/InsSwitchPayload;->getInstructionList()Lcom/reandroid/dex/data/InstructionList;

    move-result-object v0

    invoke-virtual {v0}, Lcom/reandroid/dex/data/InstructionList;->getRegistersTable()Lcom/reandroid/dex/common/RegistersTable;

    move-result-object v1

    invoke-interface {v1}, Lcom/reandroid/dex/common/RegistersTable;->getLocalRegistersCount()I

    move-result v2

    add-int/lit8 v3, v2, 0x1

    invoke-virtual {p0}, Lcom/reandroid/dex/ins/InsSwitchPayload;->getSwitch()Lcom/reandroid/dex/ins/InsSwitch;

    move-result-object v4

    invoke-interface {v1, v3}, Lcom/reandroid/dex/common/RegistersTable;->ensureLocalRegistersCount(I)Z

    move-result v1

    const/4 v3, 0x0

    if-nez v1, :cond_1

    invoke-virtual {v4}, Lcom/reandroid/dex/ins/InsSwitch;->getIndex()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/reandroid/dex/data/InstructionList;->getLocalFreeRegisters(I)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    return v3

    :cond_0
    invoke-interface {v0, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/dex/common/Register;

    invoke-virtual {v0}, Lcom/reandroid/dex/common/Register;->getValue()I

    move-result v2

    :cond_1
    const/16 v0, 0xf

    if-le v2, v0, :cond_2

    return v3

    :cond_2
    invoke-virtual {p0, v2}, Lcom/reandroid/dex/ins/InsSwitchPayload;->replaceByIfEq(I)V

    const/4 p0, 0x1

    return p0
.end method

.method public setSwitch(Lcom/reandroid/dex/ins/InsSwitch;)V
    .locals 3

    if-nez p1, :cond_0

    const/4 p1, 0x0

    iput-object p1, p0, Lcom/reandroid/dex/ins/InsSwitchPayload;->insSwitch:Lcom/reandroid/dex/ins/InsSwitch;

    return-void

    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/InsSwitchPayload;->getSwitchOpcode()Lcom/reandroid/dex/ins/Opcode;

    move-result-object v0

    invoke-virtual {p1}, Lcom/reandroid/dex/ins/InsSwitch;->getOpcode()Lcom/reandroid/dex/ins/Opcode;

    move-result-object v1

    if-ne v0, v1, :cond_1

    iput-object p1, p0, Lcom/reandroid/dex/ins/InsSwitchPayload;->insSwitch:Lcom/reandroid/dex/ins/InsSwitch;

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/ins/InsSwitchPayload;->addReferencingLabel(Ljava/lang/Object;)V

    invoke-virtual {p1, p0}, Lcom/reandroid/dex/ins/InsSwitch;->setPayload(Lcom/reandroid/dex/ins/InsSwitchPayload;)V

    return-void

    :cond_1
    new-instance v0, Ljava/lang/ClassCastException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Incompatible switch opcode: \'"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/reandroid/dex/ins/InsSwitchPayload;->getSwitchOpcode()Lcom/reandroid/dex/ins/Opcode;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v1, "\' vs \'"

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p1}, Lcom/reandroid/dex/ins/InsSwitch;->getOpcode()Lcom/reandroid/dex/ins/Opcode;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, "\'"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/ClassCastException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public updateTargetAddress()V
    .locals 1

    invoke-super {p0}, Lcom/reandroid/dex/ins/PayloadData;->updateTargetAddress()V

    invoke-virtual {p0}, Lcom/reandroid/dex/ins/InsSwitchPayload;->getSwitch()Lcom/reandroid/dex/ins/InsSwitch;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/reandroid/dex/ins/InsSwitch;->setTargetInstruction(Lcom/reandroid/dex/program/Instruction;)V

    invoke-virtual {p0}, Lcom/reandroid/dex/ins/InsSwitchPayload;->getSwitch()Lcom/reandroid/dex/ins/InsSwitch;

    move-result-object v0

    invoke-virtual {v0}, Lcom/reandroid/dex/ins/InsSwitch;->updateTargetAddress()V

    invoke-virtual {p0}, Lcom/reandroid/dex/ins/InsSwitchPayload;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/dex/ins/SwitchEntry;

    invoke-interface {v0}, Lcom/reandroid/dex/ins/SwitchEntry;->updateTargetAddress()V

    goto :goto_0

    :cond_0
    return-void
.end method
