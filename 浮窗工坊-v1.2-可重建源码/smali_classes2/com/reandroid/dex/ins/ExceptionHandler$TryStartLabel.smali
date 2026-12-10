.class public Lcom/reandroid/dex/ins/ExceptionHandler$TryStartLabel;
.super Lcom/reandroid/dex/ins/ExceptionHandler$AbstractExceptionLabel;
.source "ExceptionHandler.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/reandroid/dex/ins/ExceptionHandler;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "TryStartLabel"
.end annotation


# direct methods
.method constructor <init>(Lcom/reandroid/dex/ins/ExceptionHandler;)V
    .locals 0

    .line 425
    invoke-direct {p0, p1}, Lcom/reandroid/dex/ins/ExceptionHandler$AbstractExceptionLabel;-><init>(Lcom/reandroid/dex/ins/ExceptionHandler;)V

    return-void
.end method


# virtual methods
.method public equalsLabel(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p1, p0, :cond_0

    return v0

    :cond_0
    const/4 v1, 0x0

    if-eqz p1, :cond_2

    .line 455
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    if-ne v2, v3, :cond_2

    .line 458
    check-cast p1, Lcom/reandroid/dex/ins/ExceptionHandler$TryStartLabel;

    .line 459
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/ExceptionHandler$TryStartLabel;->getHandler()Lcom/reandroid/dex/ins/ExceptionHandler;

    move-result-object v2

    invoke-virtual {p1}, Lcom/reandroid/dex/ins/ExceptionHandler$TryStartLabel;->getHandler()Lcom/reandroid/dex/ins/ExceptionHandler;

    move-result-object v3

    if-ne v2, v3, :cond_1

    return v0

    .line 462
    :cond_1
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/ExceptionHandler$TryStartLabel;->getTargetAddress()I

    move-result p0

    invoke-virtual {p1}, Lcom/reandroid/dex/ins/ExceptionHandler$TryStartLabel;->getTargetAddress()I

    move-result p1

    if-ne p0, p1, :cond_2

    return v0

    :cond_2
    return v1
.end method

.method public bridge synthetic getHandler()Lcom/reandroid/dex/ins/ExceptionHandler;
    .locals 0

    .line 422
    invoke-super {p0}, Lcom/reandroid/dex/ins/ExceptionHandler$AbstractExceptionLabel;->getHandler()Lcom/reandroid/dex/ins/ExceptionHandler;

    move-result-object p0

    return-object p0
.end method

.method public getLabelName()Ljava/lang/String;
    .locals 2

    .line 447
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/ExceptionHandler$TryStartLabel;->getTargetAddress()I

    move-result p0

    const/4 v0, 0x1

    const-string v1, ":try_start_"

    invoke-static {v1, p0, v0}, Lcom/reandroid/utils/HexUtil;->toHex(Ljava/lang/String;II)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getLabelType()Lcom/reandroid/dex/program/InstructionLabelType;
    .locals 0

    .line 442
    sget-object p0, Lcom/reandroid/dex/program/InstructionLabelType;->TRY_START:Lcom/reandroid/dex/program/InstructionLabelType;

    return-object p0
.end method

.method public getOwnerAddress()I
    .locals 0

    .line 430
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/ExceptionHandler$TryStartLabel;->getHandler()Lcom/reandroid/dex/ins/ExceptionHandler;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/ins/ExceptionHandler;->getAddress()I

    move-result p0

    return p0
.end method

.method public bridge synthetic getOwnerInstruction()Lcom/reandroid/dex/program/Instruction;
    .locals 0

    .line 422
    invoke-super {p0}, Lcom/reandroid/dex/ins/ExceptionHandler$AbstractExceptionLabel;->getOwnerInstruction()Lcom/reandroid/dex/program/Instruction;

    move-result-object p0

    return-object p0
.end method

.method public getTargetAddress()I
    .locals 0

    .line 434
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/ExceptionHandler$TryStartLabel;->getHandler()Lcom/reandroid/dex/ins/ExceptionHandler;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/ins/ExceptionHandler;->getStartAddress()I

    move-result p0

    return p0
.end method

.method public bridge synthetic getTargetInstruction()Lcom/reandroid/dex/program/Instruction;
    .locals 0

    .line 422
    invoke-super {p0}, Lcom/reandroid/dex/ins/ExceptionHandler$AbstractExceptionLabel;->getTargetInstruction()Lcom/reandroid/dex/program/Instruction;

    move-result-object p0

    return-object p0
.end method

.method public setTargetAddress(I)V
    .locals 0

    .line 438
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/ExceptionHandler$TryStartLabel;->getHandler()Lcom/reandroid/dex/ins/ExceptionHandler;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/ins/ExceptionHandler;->setStartAddress(I)V

    return-void
.end method

.method public bridge synthetic setTargetInstruction(Lcom/reandroid/dex/program/Instruction;)V
    .locals 0

    .line 422
    invoke-super {p0, p1}, Lcom/reandroid/dex/ins/ExceptionHandler$AbstractExceptionLabel;->setTargetInstruction(Lcom/reandroid/dex/program/Instruction;)V

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 0

    .line 466
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/ExceptionHandler$TryStartLabel;->getLabelName()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic updateTarget()V
    .locals 0

    .line 422
    invoke-super {p0}, Lcom/reandroid/dex/ins/ExceptionHandler$AbstractExceptionLabel;->updateTarget()V

    return-void
.end method
