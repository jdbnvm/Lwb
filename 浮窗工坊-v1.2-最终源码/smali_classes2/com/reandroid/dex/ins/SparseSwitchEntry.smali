.class public Lcom/reandroid/dex/ins/SparseSwitchEntry;
.super Ljava/lang/Object;
.source "SparseSwitchEntry.java"

# interfaces
.implements Lcom/reandroid/dex/ins/SwitchEntry;


# instance fields
.field private final element:Lcom/reandroid/arsc/item/IntegerReference;

.field private final entryKey:Lcom/reandroid/dex/ins/SparseSwitchEntryKey;

.field private final payload:Lcom/reandroid/dex/ins/InsSparseSwitchData;


# direct methods
.method public constructor <init>(Lcom/reandroid/dex/ins/InsSparseSwitchData;Lcom/reandroid/arsc/item/IntegerReference;Lcom/reandroid/dex/ins/SparseSwitchEntryKey;)V
    .locals 0

    .line 36
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 37
    iput-object p1, p0, Lcom/reandroid/dex/ins/SparseSwitchEntry;->payload:Lcom/reandroid/dex/ins/InsSparseSwitchData;

    .line 38
    iput-object p2, p0, Lcom/reandroid/dex/ins/SparseSwitchEntry;->element:Lcom/reandroid/arsc/item/IntegerReference;

    .line 39
    iput-object p3, p0, Lcom/reandroid/dex/ins/SparseSwitchEntry;->entryKey:Lcom/reandroid/dex/ins/SparseSwitchEntryKey;

    return-void
.end method


# virtual methods
.method public append(Lcom/reandroid/dex/smali/SmaliWriter;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 138
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliWriter;->newLine()V

    .line 139
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/SparseSwitchEntry;->get()I

    move-result v0

    .line 140
    invoke-virtual {p1, v0}, Lcom/reandroid/dex/smali/SmaliWriter;->appendHex(I)V

    .line 141
    const-string v1, " -> "

    invoke-virtual {p1, v1}, Lcom/reandroid/dex/smali/SmaliWriter;->append(Ljava/lang/CharSequence;)Lcom/reandroid/dex/smali/SmaliWriter;

    .line 142
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/SparseSwitchEntry;->getLabelName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Lcom/reandroid/dex/smali/SmaliWriter;->appendLabelName(Ljava/lang/String;)V

    .line 143
    invoke-virtual {p1, v0}, Lcom/reandroid/dex/smali/SmaliWriter;->appendResourceIdComment(I)V

    return-void
.end method

.method public appendLabelComment(Lcom/reandroid/dex/smali/SmaliWriter;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 152
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/SparseSwitchEntry;->get()I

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

    .line 148
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/SparseSwitchEntry;->getLabelName()Ljava/lang/String;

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

    .line 194
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    if-ne v2, v3, :cond_1

    .line 197
    check-cast p1, Lcom/reandroid/dex/ins/SparseSwitchEntry;

    .line 198
    iget-object v2, p0, Lcom/reandroid/dex/ins/SparseSwitchEntry;->element:Lcom/reandroid/arsc/item/IntegerReference;

    iget-object v3, p1, Lcom/reandroid/dex/ins/SparseSwitchEntry;->element:Lcom/reandroid/arsc/item/IntegerReference;

    if-ne v2, v3, :cond_1

    iget-object p0, p0, Lcom/reandroid/dex/ins/SparseSwitchEntry;->payload:Lcom/reandroid/dex/ins/InsSparseSwitchData;

    iget-object p1, p1, Lcom/reandroid/dex/ins/SparseSwitchEntry;->payload:Lcom/reandroid/dex/ins/InsSparseSwitchData;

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

    .line 129
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    if-ne v2, v3, :cond_1

    .line 132
    check-cast p1, Lcom/reandroid/dex/ins/SwitchEntry;

    .line 133
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/SparseSwitchEntry;->getTargetAddress()I

    move-result p0

    invoke-interface {p1}, Lcom/reandroid/dex/ins/SwitchEntry;->getTargetAddress()I

    move-result p1

    if-ne p0, p1, :cond_1

    return v0

    :cond_1
    return v1
.end method

.method public fromPackedSwitch(Lcom/reandroid/dex/ins/PackedSwitchEntry;)V
    .locals 1

    .line 160
    invoke-virtual {p1}, Lcom/reandroid/dex/ins/PackedSwitchEntry;->get()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/ins/SparseSwitchEntry;->set(I)V

    .line 161
    invoke-virtual {p1}, Lcom/reandroid/dex/ins/PackedSwitchEntry;->getTargetInstruction()Lcom/reandroid/dex/program/Instruction;

    move-result-object p1

    .line 162
    invoke-interface {p1}, Lcom/reandroid/dex/program/Instruction;->getAddress()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/ins/SparseSwitchEntry;->setTargetAddress(I)V

    .line 163
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/ins/SparseSwitchEntry;->setTargetInstruction(Lcom/reandroid/dex/program/Instruction;)V

    .line 164
    invoke-interface {p1, p0}, Lcom/reandroid/dex/program/Instruction;->addReferencingLabel(Ljava/lang/Object;)V

    return-void
.end method

.method public fromSmali(Lcom/reandroid/dex/smali/model/SmaliSparseSwitchEntry;)V
    .locals 1

    .line 173
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/model/SmaliSparseSwitchEntry;->getValue()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/ins/SparseSwitchEntry;->set(I)V

    .line 174
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/model/SmaliSparseSwitchEntry;->getRelativeOffset()Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/ins/SparseSwitchEntry;->setKey(I)V

    return-void
.end method

.method public get()I
    .locals 0

    .line 49
    iget-object p0, p0, Lcom/reandroid/dex/ins/SparseSwitchEntry;->element:Lcom/reandroid/arsc/item/IntegerReference;

    invoke-interface {p0}, Lcom/reandroid/arsc/item/IntegerReference;->get()I

    move-result p0

    return p0
.end method

.method getElement()Lcom/reandroid/arsc/item/IntegerReference;
    .locals 0

    .line 88
    iget-object p0, p0, Lcom/reandroid/dex/ins/SparseSwitchEntry;->element:Lcom/reandroid/arsc/item/IntegerReference;

    return-object p0
.end method

.method getEntryKey()Lcom/reandroid/dex/ins/SparseSwitchEntryKey;
    .locals 0

    .line 85
    iget-object p0, p0, Lcom/reandroid/dex/ins/SparseSwitchEntry;->entryKey:Lcom/reandroid/dex/ins/SparseSwitchEntryKey;

    return-object p0
.end method

.method public getIndex()I
    .locals 0

    .line 60
    iget-object p0, p0, Lcom/reandroid/dex/ins/SparseSwitchEntry;->entryKey:Lcom/reandroid/dex/ins/SparseSwitchEntryKey;

    invoke-virtual {p0}, Lcom/reandroid/dex/ins/SparseSwitchEntryKey;->getIndex()I

    move-result p0

    return p0
.end method

.method public getKey()I
    .locals 0

    .line 92
    iget-object p0, p0, Lcom/reandroid/dex/ins/SparseSwitchEntry;->entryKey:Lcom/reandroid/dex/ins/SparseSwitchEntryKey;

    invoke-virtual {p0}, Lcom/reandroid/dex/ins/SparseSwitchEntryKey;->get()I

    move-result p0

    return p0
.end method

.method public getLabelName()Ljava/lang/String;
    .locals 2

    .line 121
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/SparseSwitchEntry;->getTargetAddress()I

    move-result p0

    const/4 v0, 0x1

    const-string v1, ":sswitch_"

    invoke-static {v1, p0, v0}, Lcom/reandroid/utils/HexUtil;->toHex(Ljava/lang/String;II)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getLabelType()Lcom/reandroid/dex/program/InstructionLabelType;
    .locals 0

    .line 116
    sget-object p0, Lcom/reandroid/dex/program/InstructionLabelType;->S_SWITCH:Lcom/reandroid/dex/program/InstructionLabelType;

    return-object p0
.end method

.method public getOwnerAddress()I
    .locals 0

    .line 101
    iget-object p0, p0, Lcom/reandroid/dex/ins/SparseSwitchEntry;->payload:Lcom/reandroid/dex/ins/InsSparseSwitchData;

    invoke-virtual {p0}, Lcom/reandroid/dex/ins/InsSparseSwitchData;->getAddress()I

    move-result p0

    return p0
.end method

.method public getOwnerInstruction()Lcom/reandroid/dex/ins/InsSparseSwitchData;
    .locals 0

    .line 44
    iget-object p0, p0, Lcom/reandroid/dex/ins/SparseSwitchEntry;->payload:Lcom/reandroid/dex/ins/InsSparseSwitchData;

    return-object p0
.end method

.method public bridge synthetic getOwnerInstruction()Lcom/reandroid/dex/ins/InsSwitchPayload;
    .locals 0

    .line 28
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/SparseSwitchEntry;->getOwnerInstruction()Lcom/reandroid/dex/ins/InsSparseSwitchData;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic getOwnerInstruction()Lcom/reandroid/dex/ins/PayloadData;
    .locals 0

    .line 28
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/SparseSwitchEntry;->getOwnerInstruction()Lcom/reandroid/dex/ins/InsSparseSwitchData;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic getOwnerInstruction()Lcom/reandroid/dex/program/Instruction;
    .locals 0

    .line 28
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/SparseSwitchEntry;->getOwnerInstruction()Lcom/reandroid/dex/ins/InsSparseSwitchData;

    move-result-object p0

    return-object p0
.end method

.method public getTargetAddress()I
    .locals 1

    .line 106
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/SparseSwitchEntry;->getKey()I

    move-result v0

    iget-object p0, p0, Lcom/reandroid/dex/ins/SparseSwitchEntry;->payload:Lcom/reandroid/dex/ins/InsSparseSwitchData;

    invoke-virtual {p0}, Lcom/reandroid/dex/ins/InsSparseSwitchData;->getBaseAddress()I

    move-result p0

    add-int/2addr v0, p0

    return v0
.end method

.method public getTargetInstruction()Lcom/reandroid/dex/program/Instruction;
    .locals 1

    .line 65
    iget-object v0, p0, Lcom/reandroid/dex/ins/SparseSwitchEntry;->entryKey:Lcom/reandroid/dex/ins/SparseSwitchEntryKey;

    invoke-virtual {v0}, Lcom/reandroid/dex/ins/SparseSwitchEntryKey;->getTargetInstruction()Lcom/reandroid/dex/program/Instruction;

    move-result-object v0

    if-nez v0, :cond_0

    .line 67
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/SparseSwitchEntry;->findTargetIns()Lcom/reandroid/dex/ins/Ins;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/ins/SparseSwitchEntry;->setTargetInstruction(Lcom/reandroid/dex/program/Instruction;)V

    .line 68
    iget-object p0, p0, Lcom/reandroid/dex/ins/SparseSwitchEntry;->entryKey:Lcom/reandroid/dex/ins/SparseSwitchEntryKey;

    invoke-virtual {p0}, Lcom/reandroid/dex/ins/SparseSwitchEntryKey;->getTargetInstruction()Lcom/reandroid/dex/program/Instruction;

    move-result-object p0

    return-object p0

    :cond_0
    return-object v0
.end method

.method public hashCode()I
    .locals 1

    .line 186
    iget-object v0, p0, Lcom/reandroid/dex/ins/SparseSwitchEntry;->payload:Lcom/reandroid/dex/ins/InsSparseSwitchData;

    iget-object p0, p0, Lcom/reandroid/dex/ins/SparseSwitchEntry;->element:Lcom/reandroid/arsc/item/IntegerReference;

    invoke-static {v0, p0}, Lcom/reandroid/utils/ObjectsUtil;->hash(Ljava/lang/Object;Ljava/lang/Object;)I

    move-result p0

    return p0
.end method

.method public merge(Lcom/reandroid/dex/ins/SparseSwitchEntry;)V
    .locals 1

    .line 168
    invoke-virtual {p1}, Lcom/reandroid/dex/ins/SparseSwitchEntry;->get()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/ins/SparseSwitchEntry;->set(I)V

    .line 169
    invoke-virtual {p1}, Lcom/reandroid/dex/ins/SparseSwitchEntry;->getKey()I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/ins/SparseSwitchEntry;->setKey(I)V

    return-void
.end method

.method public removeSelf()V
    .locals 1

    .line 156
    iget-object v0, p0, Lcom/reandroid/dex/ins/SparseSwitchEntry;->payload:Lcom/reandroid/dex/ins/InsSparseSwitchData;

    invoke-virtual {v0, p0}, Lcom/reandroid/dex/ins/InsSparseSwitchData;->remove(Lcom/reandroid/dex/ins/SwitchEntry;)Z

    return-void
.end method

.method public set(I)V
    .locals 1

    .line 53
    iget-object v0, p0, Lcom/reandroid/dex/ins/SparseSwitchEntry;->element:Lcom/reandroid/arsc/item/IntegerReference;

    invoke-interface {v0}, Lcom/reandroid/arsc/item/IntegerReference;->get()I

    move-result v0

    if-eq p1, v0, :cond_0

    .line 54
    iget-object v0, p0, Lcom/reandroid/dex/ins/SparseSwitchEntry;->element:Lcom/reandroid/arsc/item/IntegerReference;

    invoke-interface {v0, p1}, Lcom/reandroid/arsc/item/IntegerReference;->set(I)V

    .line 55
    iget-object p0, p0, Lcom/reandroid/dex/ins/SparseSwitchEntry;->payload:Lcom/reandroid/dex/ins/InsSparseSwitchData;

    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/reandroid/dex/ins/InsSparseSwitchData;->mSortRequired:Z

    :cond_0
    return-void
.end method

.method public setKey(I)V
    .locals 0

    .line 96
    iget-object p0, p0, Lcom/reandroid/dex/ins/SparseSwitchEntry;->entryKey:Lcom/reandroid/dex/ins/SparseSwitchEntryKey;

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/ins/SparseSwitchEntryKey;->set(I)V

    return-void
.end method

.method public setTargetAddress(I)V
    .locals 1

    .line 111
    iget-object v0, p0, Lcom/reandroid/dex/ins/SparseSwitchEntry;->payload:Lcom/reandroid/dex/ins/InsSparseSwitchData;

    invoke-virtual {v0}, Lcom/reandroid/dex/ins/InsSparseSwitchData;->getBaseAddress()I

    move-result v0

    sub-int/2addr p1, v0

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/ins/SparseSwitchEntry;->setKey(I)V

    return-void
.end method

.method public setTargetInstruction(Lcom/reandroid/dex/program/Instruction;)V
    .locals 1

    .line 75
    iget-object v0, p0, Lcom/reandroid/dex/ins/SparseSwitchEntry;->entryKey:Lcom/reandroid/dex/ins/SparseSwitchEntryKey;

    invoke-virtual {v0}, Lcom/reandroid/dex/ins/SparseSwitchEntryKey;->getTargetInstruction()Lcom/reandroid/dex/program/Instruction;

    move-result-object v0

    if-eq p1, v0, :cond_0

    .line 77
    iget-object v0, p0, Lcom/reandroid/dex/ins/SparseSwitchEntry;->entryKey:Lcom/reandroid/dex/ins/SparseSwitchEntryKey;

    invoke-virtual {v0, p1}, Lcom/reandroid/dex/ins/SparseSwitchEntryKey;->setTargetInstruction(Lcom/reandroid/dex/program/Instruction;)V

    if-eqz p1, :cond_0

    .line 79
    invoke-interface {p1, p0}, Lcom/reandroid/dex/program/Instruction;->addReferencingLabel(Ljava/lang/Object;)V

    :cond_0
    return-void
.end method

.method public toSmali()Lcom/reandroid/dex/smali/model/SmaliSparseSwitchEntry;
    .locals 3

    .line 178
    new-instance v0, Lcom/reandroid/dex/smali/model/SmaliSparseSwitchEntry;

    invoke-direct {v0}, Lcom/reandroid/dex/smali/model/SmaliSparseSwitchEntry;-><init>()V

    .line 179
    invoke-virtual {v0}, Lcom/reandroid/dex/smali/model/SmaliSparseSwitchEntry;->getLabel()Lcom/reandroid/dex/smali/model/SmaliLabel;

    move-result-object v1

    invoke-virtual {p0}, Lcom/reandroid/dex/ins/SparseSwitchEntry;->getLabelName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/reandroid/dex/smali/model/SmaliLabel;->setLabelName(Ljava/lang/String;)V

    .line 180
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/SparseSwitchEntry;->get()I

    move-result p0

    invoke-virtual {v0, p0}, Lcom/reandroid/dex/smali/model/SmaliSparseSwitchEntry;->setValue(I)V

    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 203
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lcom/reandroid/dex/ins/SparseSwitchEntry;->get()I

    move-result v1

    invoke-static {v1}, Lcom/reandroid/utils/HexUtil;->toHex8(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " -> "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Lcom/reandroid/dex/ins/SparseSwitchEntry;->getKey()I

    move-result p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
