.class public Lcom/reandroid/dex/program/InstructionLabel$LabelWrapper;
.super Ljava/lang/Object;
.source "InstructionLabel.java"

# interfaces
.implements Lcom/reandroid/dex/program/InstructionLabel;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/reandroid/dex/program/InstructionLabel;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "LabelWrapper"
.end annotation


# instance fields
.field private final baseLabel:Lcom/reandroid/dex/program/InstructionLabel;


# direct methods
.method public constructor <init>(Lcom/reandroid/dex/program/InstructionLabel;)V
    .locals 0

    .line 100
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 101
    iput-object p1, p0, Lcom/reandroid/dex/program/InstructionLabel$LabelWrapper;->baseLabel:Lcom/reandroid/dex/program/InstructionLabel;

    return-void
.end method


# virtual methods
.method public appendLabelComment(Lcom/reandroid/dex/smali/SmaliWriter;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 169
    invoke-virtual {p0}, Lcom/reandroid/dex/program/InstructionLabel$LabelWrapper;->getBaseLabel()Lcom/reandroid/dex/program/InstructionLabel;

    move-result-object p0

    invoke-interface {p0, p1}, Lcom/reandroid/dex/program/InstructionLabel;->appendLabelComment(Lcom/reandroid/dex/smali/SmaliWriter;)V

    return-void
.end method

.method public appendLabelName(Lcom/reandroid/dex/smali/SmaliWriter;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 165
    invoke-virtual {p0}, Lcom/reandroid/dex/program/InstructionLabel$LabelWrapper;->getBaseLabel()Lcom/reandroid/dex/program/InstructionLabel;

    move-result-object p0

    invoke-interface {p0, p1}, Lcom/reandroid/dex/program/InstructionLabel;->appendLabelName(Lcom/reandroid/dex/smali/SmaliWriter;)V

    return-void
.end method

.method public compareLabel(Lcom/reandroid/dex/program/InstructionLabel;)I
    .locals 1

    if-ne p1, p0, :cond_0

    const/4 p0, 0x0

    return p0

    .line 152
    :cond_0
    instance-of v0, p1, Lcom/reandroid/dex/program/InstructionLabel$LabelWrapper;

    if-eqz v0, :cond_1

    .line 153
    check-cast p1, Lcom/reandroid/dex/program/InstructionLabel$LabelWrapper;

    invoke-virtual {p1}, Lcom/reandroid/dex/program/InstructionLabel$LabelWrapper;->getBaseLabel()Lcom/reandroid/dex/program/InstructionLabel;

    move-result-object p1

    .line 155
    :cond_1
    invoke-virtual {p0}, Lcom/reandroid/dex/program/InstructionLabel$LabelWrapper;->getBaseLabel()Lcom/reandroid/dex/program/InstructionLabel;

    move-result-object p0

    invoke-interface {p0, p1}, Lcom/reandroid/dex/program/InstructionLabel;->compareLabel(Lcom/reandroid/dex/program/InstructionLabel;)I

    move-result p0

    return p0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    .line 177
    :cond_0
    instance-of v1, p1, Lcom/reandroid/dex/program/InstructionLabel;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    .line 180
    :cond_1
    instance-of v1, p1, Lcom/reandroid/dex/program/InstructionLabel$LabelWrapper;

    if-eqz v1, :cond_2

    .line 181
    invoke-virtual {p0}, Lcom/reandroid/dex/program/InstructionLabel$LabelWrapper;->getBaseLabel()Lcom/reandroid/dex/program/InstructionLabel;

    move-result-object v1

    move-object v3, p1

    check-cast v3, Lcom/reandroid/dex/program/InstructionLabel$LabelWrapper;

    invoke-virtual {v3}, Lcom/reandroid/dex/program/InstructionLabel$LabelWrapper;->getBaseLabel()Lcom/reandroid/dex/program/InstructionLabel;

    move-result-object v3

    if-ne v1, v3, :cond_2

    return v0

    .line 185
    :cond_2
    check-cast p1, Lcom/reandroid/dex/program/InstructionLabel;

    .line 186
    invoke-virtual {p0}, Lcom/reandroid/dex/program/InstructionLabel$LabelWrapper;->getTargetAddress()I

    move-result v1

    invoke-interface {p1}, Lcom/reandroid/dex/program/InstructionLabel;->getTargetAddress()I

    move-result v3

    if-ne v1, v3, :cond_3

    .line 187
    invoke-virtual {p0}, Lcom/reandroid/dex/program/InstructionLabel$LabelWrapper;->getLabelType()Lcom/reandroid/dex/program/InstructionLabelType;

    move-result-object v1

    invoke-interface {p1}, Lcom/reandroid/dex/program/InstructionLabel;->getLabelType()Lcom/reandroid/dex/program/InstructionLabelType;

    move-result-object v3

    invoke-static {v1, v3}, Lcom/reandroid/utils/ObjectsUtil;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3

    .line 188
    invoke-virtual {p0}, Lcom/reandroid/dex/program/InstructionLabel$LabelWrapper;->getLabelName()Ljava/lang/String;

    move-result-object p0

    invoke-interface {p1}, Lcom/reandroid/dex/program/InstructionLabel;->getLabelName()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/reandroid/utils/ObjectsUtil;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_3

    return v0

    :cond_3
    return v2
.end method

.method public equalsLabel(Ljava/lang/Object;)Z
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method public getBaseLabel()Lcom/reandroid/dex/program/InstructionLabel;
    .locals 0

    .line 144
    iget-object p0, p0, Lcom/reandroid/dex/program/InstructionLabel$LabelWrapper;->baseLabel:Lcom/reandroid/dex/program/InstructionLabel;

    return-object p0
.end method

.method public getLabelName()Ljava/lang/String;
    .locals 0

    .line 133
    invoke-virtual {p0}, Lcom/reandroid/dex/program/InstructionLabel$LabelWrapper;->getBaseLabel()Lcom/reandroid/dex/program/InstructionLabel;

    move-result-object p0

    invoke-interface {p0}, Lcom/reandroid/dex/program/InstructionLabel;->getLabelName()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getLabelType()Lcom/reandroid/dex/program/InstructionLabelType;
    .locals 0

    .line 137
    invoke-virtual {p0}, Lcom/reandroid/dex/program/InstructionLabel$LabelWrapper;->getBaseLabel()Lcom/reandroid/dex/program/InstructionLabel;

    move-result-object p0

    invoke-interface {p0}, Lcom/reandroid/dex/program/InstructionLabel;->getLabelType()Lcom/reandroid/dex/program/InstructionLabelType;

    move-result-object p0

    return-object p0
.end method

.method public getOwnerAddress()I
    .locals 0

    .line 123
    iget-object p0, p0, Lcom/reandroid/dex/program/InstructionLabel$LabelWrapper;->baseLabel:Lcom/reandroid/dex/program/InstructionLabel;

    invoke-interface {p0}, Lcom/reandroid/dex/program/InstructionLabel;->getOwnerAddress()I

    move-result p0

    return p0
.end method

.method public getOwnerInstruction()Lcom/reandroid/dex/program/Instruction;
    .locals 0

    .line 128
    iget-object p0, p0, Lcom/reandroid/dex/program/InstructionLabel$LabelWrapper;->baseLabel:Lcom/reandroid/dex/program/InstructionLabel;

    invoke-interface {p0}, Lcom/reandroid/dex/program/InstructionLabel;->getOwnerInstruction()Lcom/reandroid/dex/program/Instruction;

    move-result-object p0

    return-object p0
.end method

.method public getTargetAddress()I
    .locals 0

    .line 106
    invoke-virtual {p0}, Lcom/reandroid/dex/program/InstructionLabel$LabelWrapper;->getBaseLabel()Lcom/reandroid/dex/program/InstructionLabel;

    move-result-object p0

    invoke-interface {p0}, Lcom/reandroid/dex/program/InstructionLabel;->getTargetAddress()I

    move-result p0

    return p0
.end method

.method public getTargetInstruction()Lcom/reandroid/dex/program/Instruction;
    .locals 0

    .line 115
    iget-object p0, p0, Lcom/reandroid/dex/program/InstructionLabel$LabelWrapper;->baseLabel:Lcom/reandroid/dex/program/InstructionLabel;

    invoke-interface {p0}, Lcom/reandroid/dex/program/InstructionLabel;->getTargetInstruction()Lcom/reandroid/dex/program/Instruction;

    move-result-object p0

    return-object p0
.end method

.method public hashCode()I
    .locals 1

    .line 192
    invoke-virtual {p0}, Lcom/reandroid/dex/program/InstructionLabel$LabelWrapper;->getTargetAddress()I

    move-result v0

    add-int/lit8 v0, v0, 0x1f

    invoke-virtual {p0}, Lcom/reandroid/dex/program/InstructionLabel$LabelWrapper;->getLabelType()Lcom/reandroid/dex/program/InstructionLabelType;

    move-result-object p0

    invoke-static {p0}, Lcom/reandroid/utils/ObjectsUtil;->hash(Ljava/lang/Object;)I

    move-result p0

    mul-int/lit8 p0, p0, 0x1f

    add-int/2addr v0, p0

    return v0
.end method

.method public programType()Lcom/reandroid/dex/program/ProgramType;
    .locals 0

    .line 141
    invoke-virtual {p0}, Lcom/reandroid/dex/program/InstructionLabel$LabelWrapper;->getBaseLabel()Lcom/reandroid/dex/program/InstructionLabel;

    move-result-object p0

    invoke-interface {p0}, Lcom/reandroid/dex/program/InstructionLabel;->programType()Lcom/reandroid/dex/program/ProgramType;

    move-result-object p0

    return-object p0
.end method

.method public setTargetAddress(I)V
    .locals 0

    .line 110
    invoke-virtual {p0}, Lcom/reandroid/dex/program/InstructionLabel$LabelWrapper;->getBaseLabel()Lcom/reandroid/dex/program/InstructionLabel;

    move-result-object p0

    invoke-interface {p0, p1}, Lcom/reandroid/dex/program/InstructionLabel;->setTargetAddress(I)V

    return-void
.end method

.method public setTargetInstruction(Lcom/reandroid/dex/program/Instruction;)V
    .locals 0

    .line 119
    iget-object p0, p0, Lcom/reandroid/dex/program/InstructionLabel$LabelWrapper;->baseLabel:Lcom/reandroid/dex/program/InstructionLabel;

    invoke-interface {p0, p1}, Lcom/reandroid/dex/program/InstructionLabel;->setTargetInstruction(Lcom/reandroid/dex/program/Instruction;)V

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 0

    .line 197
    invoke-virtual {p0}, Lcom/reandroid/dex/program/InstructionLabel$LabelWrapper;->getLabelName()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
