.class public Lcom/reandroid/dex/ins/ExceptionHandler$CatchLabel;
.super Lcom/reandroid/dex/ins/ExceptionHandler$AbstractExceptionLabel;
.source "ExceptionHandler.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/reandroid/dex/ins/ExceptionHandler;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "CatchLabel"
.end annotation


# direct methods
.method constructor <init>(Lcom/reandroid/dex/ins/ExceptionHandler;)V
    .locals 0

    .line 522
    invoke-direct {p0, p1}, Lcom/reandroid/dex/ins/ExceptionHandler$AbstractExceptionLabel;-><init>(Lcom/reandroid/dex/ins/ExceptionHandler;)V

    return-void
.end method


# virtual methods
.method public compareLabel(Lcom/reandroid/dex/program/InstructionLabel;)I
    .locals 1

    if-ne p1, p0, :cond_0

    const/4 p0, 0x0

    return p0

    .line 575
    :cond_0
    invoke-static {p0, p1}, Lcom/reandroid/dex/program/InstructionLabel;->compareLabels(Lcom/reandroid/dex/program/InstructionLabel;Lcom/reandroid/dex/program/InstructionLabel;)I

    move-result v0

    if-nez v0, :cond_1

    .line 577
    check-cast p1, Lcom/reandroid/dex/ins/ExceptionHandler$CatchLabel;

    .line 578
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/ExceptionHandler$CatchLabel;->isCatchAll()Z

    move-result p0

    invoke-virtual {p1}, Lcom/reandroid/dex/ins/ExceptionHandler$CatchLabel;->isCatchAll()Z

    move-result p1

    invoke-static {p0, p1}, Lcom/reandroid/utils/CompareUtil;->compare(ZZ)I

    move-result p0

    return p0

    :cond_1
    return v0
.end method

.method public equalsLabel(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p1, p0, :cond_0

    return v0

    :cond_0
    const/4 v1, 0x0

    if-eqz p1, :cond_2

    .line 559
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    if-ne v2, v3, :cond_2

    .line 562
    check-cast p1, Lcom/reandroid/dex/ins/ExceptionHandler$CatchLabel;

    .line 563
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/ExceptionHandler$CatchLabel;->getHandler()Lcom/reandroid/dex/ins/ExceptionHandler;

    move-result-object v2

    invoke-virtual {p1}, Lcom/reandroid/dex/ins/ExceptionHandler$CatchLabel;->getHandler()Lcom/reandroid/dex/ins/ExceptionHandler;

    move-result-object v3

    if-ne v2, v3, :cond_1

    return v0

    .line 566
    :cond_1
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/ExceptionHandler$CatchLabel;->getTargetAddress()I

    move-result v2

    invoke-virtual {p1}, Lcom/reandroid/dex/ins/ExceptionHandler$CatchLabel;->getTargetAddress()I

    move-result v3

    if-ne v2, v3, :cond_2

    .line 567
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/ExceptionHandler$CatchLabel;->isCatchAll()Z

    move-result p0

    invoke-virtual {p1}, Lcom/reandroid/dex/ins/ExceptionHandler$CatchLabel;->isCatchAll()Z

    move-result p1

    if-ne p0, p1, :cond_2

    return v0

    :cond_2
    return v1
.end method

.method public bridge synthetic getHandler()Lcom/reandroid/dex/ins/ExceptionHandler;
    .locals 0

    .line 519
    invoke-super {p0}, Lcom/reandroid/dex/ins/ExceptionHandler$AbstractExceptionLabel;->getHandler()Lcom/reandroid/dex/ins/ExceptionHandler;

    move-result-object p0

    return-object p0
.end method

.method public getLabelName()Ljava/lang/String;
    .locals 2

    .line 543
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, ":"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/reandroid/dex/ins/ExceptionHandler$CatchLabel;->getHandler()Lcom/reandroid/dex/ins/ExceptionHandler;

    move-result-object v1

    invoke-virtual {v1}, Lcom/reandroid/dex/ins/ExceptionHandler;->getSmaliDirective()Lcom/reandroid/dex/smali/SmaliDirective;

    move-result-object v1

    invoke-virtual {v1}, Lcom/reandroid/dex/smali/SmaliDirective;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "_"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0}, Lcom/reandroid/dex/ins/ExceptionHandler$CatchLabel;->getTargetAddress()I

    move-result p0

    const/4 v1, 0x1

    invoke-static {v0, p0, v1}, Lcom/reandroid/utils/HexUtil;->toHex(Ljava/lang/String;II)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getLabelType()Lcom/reandroid/dex/program/InstructionLabelType;
    .locals 0

    .line 548
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/ExceptionHandler$CatchLabel;->getHandler()Lcom/reandroid/dex/ins/ExceptionHandler;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/ins/ExceptionHandler;->isCatchAll()Z

    move-result p0

    if-eqz p0, :cond_0

    .line 549
    sget-object p0, Lcom/reandroid/dex/program/InstructionLabelType;->CATCH_ALL:Lcom/reandroid/dex/program/InstructionLabelType;

    return-object p0

    .line 551
    :cond_0
    sget-object p0, Lcom/reandroid/dex/program/InstructionLabelType;->CATCH:Lcom/reandroid/dex/program/InstructionLabelType;

    return-object p0
.end method

.method public getOwnerAddress()I
    .locals 0

    .line 527
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/ExceptionHandler$CatchLabel;->getHandler()Lcom/reandroid/dex/ins/ExceptionHandler;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/ins/ExceptionHandler;->getStartLabel()Lcom/reandroid/dex/ins/ExceptionLabel;

    move-result-object p0

    invoke-interface {p0}, Lcom/reandroid/dex/ins/ExceptionLabel;->getOwnerAddress()I

    move-result p0

    return p0
.end method

.method public bridge synthetic getOwnerInstruction()Lcom/reandroid/dex/program/Instruction;
    .locals 0

    .line 519
    invoke-super {p0}, Lcom/reandroid/dex/ins/ExceptionHandler$AbstractExceptionLabel;->getOwnerInstruction()Lcom/reandroid/dex/program/Instruction;

    move-result-object p0

    return-object p0
.end method

.method public getTargetAddress()I
    .locals 0

    .line 532
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/ExceptionHandler$CatchLabel;->getHandler()Lcom/reandroid/dex/ins/ExceptionHandler;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/ins/ExceptionHandler;->getCatchAddress()I

    move-result p0

    return p0
.end method

.method public bridge synthetic getTargetInstruction()Lcom/reandroid/dex/program/Instruction;
    .locals 0

    .line 519
    invoke-super {p0}, Lcom/reandroid/dex/ins/ExceptionHandler$AbstractExceptionLabel;->getTargetInstruction()Lcom/reandroid/dex/program/Instruction;

    move-result-object p0

    return-object p0
.end method

.method public isCatchAll()Z
    .locals 0

    .line 539
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/ExceptionHandler$CatchLabel;->getHandler()Lcom/reandroid/dex/ins/ExceptionHandler;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/ins/ExceptionHandler;->isCatchAll()Z

    move-result p0

    return p0
.end method

.method public setTargetAddress(I)V
    .locals 0

    .line 536
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/ExceptionHandler$CatchLabel;->getHandler()Lcom/reandroid/dex/ins/ExceptionHandler;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/ins/ExceptionHandler;->setCatchAddress(I)V

    return-void
.end method

.method public bridge synthetic setTargetInstruction(Lcom/reandroid/dex/program/Instruction;)V
    .locals 0

    .line 519
    invoke-super {p0, p1}, Lcom/reandroid/dex/ins/ExceptionHandler$AbstractExceptionLabel;->setTargetInstruction(Lcom/reandroid/dex/program/Instruction;)V

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 0

    .line 585
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/ExceptionHandler$CatchLabel;->getLabelName()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic updateTarget()V
    .locals 0

    .line 519
    invoke-super {p0}, Lcom/reandroid/dex/ins/ExceptionHandler$AbstractExceptionLabel;->updateTarget()V

    return-void
.end method
