.class public interface abstract Lcom/reandroid/dex/program/InstructionLabel;
.super Ljava/lang/Object;
.source "InstructionLabel.java"

# interfaces
.implements Lcom/reandroid/dex/program/InstructionStatement;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/reandroid/dex/program/InstructionLabel$LabelWrapper;
    }
.end annotation


# static fields
.field public static final LABEL_COMPARATOR:Ljava/util/Comparator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Comparator<",
            "Lcom/reandroid/dex/program/InstructionLabel;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 94
    new-instance v0, Lcom/reandroid/dex/program/InstructionLabel$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lcom/reandroid/dex/program/InstructionLabel$$ExternalSyntheticLambda0;-><init>()V

    sput-object v0, Lcom/reandroid/dex/program/InstructionLabel;->LABEL_COMPARATOR:Ljava/util/Comparator;

    return-void
.end method

.method public static compareLabels(Lcom/reandroid/dex/program/InstructionLabel;Lcom/reandroid/dex/program/InstructionLabel;)I
    .locals 2

    if-ne p0, p1, :cond_0

    const/4 p0, 0x0

    return p0

    .line 87
    :cond_0
    invoke-interface {p0}, Lcom/reandroid/dex/program/InstructionLabel;->getLabelType()Lcom/reandroid/dex/program/InstructionLabelType;

    move-result-object v0

    invoke-interface {p1}, Lcom/reandroid/dex/program/InstructionLabel;->getLabelType()Lcom/reandroid/dex/program/InstructionLabelType;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/reandroid/utils/CompareUtil;->compare(Ljava/lang/Comparable;Ljava/lang/Comparable;)I

    move-result v0

    if-nez v0, :cond_1

    .line 89
    invoke-interface {p0}, Lcom/reandroid/dex/program/InstructionLabel;->getTargetAddress()I

    move-result p0

    invoke-interface {p1}, Lcom/reandroid/dex/program/InstructionLabel;->getTargetAddress()I

    move-result p1

    invoke-static {p0, p1}, Lcom/reandroid/utils/CompareUtil;->compare(II)I

    move-result p0

    return p0

    :cond_1
    return v0
.end method


# virtual methods
.method public appendLabelComment(Lcom/reandroid/dex/smali/SmaliWriter;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    return-void
.end method

.method public appendLabelName(Lcom/reandroid/dex/smali/SmaliWriter;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 75
    invoke-interface {p0}, Lcom/reandroid/dex/program/InstructionLabel;->getLabelName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Lcom/reandroid/dex/smali/SmaliWriter;->appendLabelName(Ljava/lang/String;)V

    return-void
.end method

.method public compareLabel(Lcom/reandroid/dex/program/InstructionLabel;)I
    .locals 0

    .line 81
    invoke-static {p0, p1}, Lcom/reandroid/dex/program/InstructionLabel;->compareLabels(Lcom/reandroid/dex/program/InstructionLabel;Lcom/reandroid/dex/program/InstructionLabel;)I

    move-result p0

    return p0
.end method

.method public equalsLabel(Ljava/lang/Object;)Z
    .locals 0

    if-ne p1, p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    if-nez p1, :cond_1

    const/4 p0, 0x0

    return p0

    .line 52
    :cond_1
    check-cast p1, Lcom/reandroid/dex/program/InstructionLabel;

    .line 53
    invoke-interface {p0}, Lcom/reandroid/dex/program/InstructionLabel;->getLabelName()Ljava/lang/String;

    move-result-object p0

    invoke-interface {p1}, Lcom/reandroid/dex/program/InstructionLabel;->getLabelName()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/reandroid/utils/ObjectsUtil;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public getLabelName()Ljava/lang/String;
    .locals 0

    const/4 p0, 0x0

    return-object p0
.end method

.method public abstract getLabelType()Lcom/reandroid/dex/program/InstructionLabelType;
.end method

.method public getOwnerAddress()I
    .locals 0

    .line 39
    invoke-interface {p0}, Lcom/reandroid/dex/program/InstructionLabel;->getOwnerInstruction()Lcom/reandroid/dex/program/Instruction;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 41
    invoke-interface {p0}, Lcom/reandroid/dex/program/Instruction;->getAddress()I

    move-result p0

    return p0

    :cond_0
    const/4 p0, -0x1

    return p0
.end method

.method public getOwnerInstruction()Lcom/reandroid/dex/program/Instruction;
    .locals 1

    .line 33
    instance-of v0, p0, Lcom/reandroid/dex/program/Instruction;

    if-eqz v0, :cond_0

    .line 34
    check-cast p0, Lcom/reandroid/dex/program/Instruction;

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public abstract getTargetAddress()I
.end method

.method public abstract getTargetInstruction()Lcom/reandroid/dex/program/Instruction;
.end method

.method public isRemoved()Z
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method public programType()Lcom/reandroid/dex/program/ProgramType;
    .locals 0

    .line 72
    sget-object p0, Lcom/reandroid/dex/program/ProgramType;->UNKNOWN:Lcom/reandroid/dex/program/ProgramType;

    return-object p0
.end method

.method public abstract setTargetAddress(I)V
.end method

.method public setTargetInstruction(Lcom/reandroid/dex/program/Instruction;)V
    .locals 0

    return-void
.end method

.method public updateTarget()V
    .locals 2

    .line 59
    invoke-interface {p0}, Lcom/reandroid/dex/program/InstructionLabel;->getTargetInstruction()Lcom/reandroid/dex/program/Instruction;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 60
    invoke-interface {v0}, Lcom/reandroid/dex/program/Instruction;->isRemoved()Z

    move-result v1

    if-nez v1, :cond_0

    .line 61
    invoke-interface {v0}, Lcom/reandroid/dex/program/Instruction;->getAddress()I

    move-result v0

    invoke-interface {p0, v0}, Lcom/reandroid/dex/program/InstructionLabel;->setTargetAddress(I)V

    :cond_0
    return-void
.end method
