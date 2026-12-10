.class public Lcom/reandroid/dex/ins/ExceptionHandler$HandlerLabel;
.super Lcom/reandroid/dex/ins/ExceptionHandler$AbstractExceptionLabel;
.source "ExceptionHandler.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/reandroid/dex/ins/ExceptionHandler;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "HandlerLabel"
.end annotation


# direct methods
.method constructor <init>(Lcom/reandroid/dex/ins/ExceptionHandler;)V
    .locals 0

    .line 324
    invoke-direct {p0, p1}, Lcom/reandroid/dex/ins/ExceptionHandler$AbstractExceptionLabel;-><init>(Lcom/reandroid/dex/ins/ExceptionHandler;)V

    return-void
.end method


# virtual methods
.method public appendLabelName(Lcom/reandroid/dex/smali/SmaliWriter;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 402
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/ExceptionHandler$HandlerLabel;->getHandler()Lcom/reandroid/dex/ins/ExceptionHandler;

    move-result-object p0

    .line 403
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/ExceptionHandler;->getSmaliDirective()Lcom/reandroid/dex/smali/SmaliDirective;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/reandroid/dex/smali/SmaliDirective;->append(Lcom/reandroid/dex/smali/SmaliWriter;)V

    .line 404
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/ExceptionHandler;->getTypeId()Lcom/reandroid/dex/id/TypeId;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 406
    invoke-virtual {v0, p1}, Lcom/reandroid/dex/id/TypeId;->append(Lcom/reandroid/dex/smali/SmaliWriter;)V

    const/16 v0, 0x20

    .line 407
    invoke-virtual {p1, v0}, Lcom/reandroid/dex/smali/SmaliWriter;->append(C)Lcom/reandroid/dex/smali/SmaliWriter;

    .line 409
    :cond_0
    const-string v0, "{"

    invoke-virtual {p1, v0}, Lcom/reandroid/dex/smali/SmaliWriter;->append(Ljava/lang/CharSequence;)Lcom/reandroid/dex/smali/SmaliWriter;

    .line 410
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/ExceptionHandler;->getStartLabel()Lcom/reandroid/dex/ins/ExceptionLabel;

    move-result-object v0

    invoke-interface {v0}, Lcom/reandroid/dex/ins/ExceptionLabel;->getLabelName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/reandroid/dex/smali/SmaliWriter;->appendLabelName(Ljava/lang/String;)V

    .line 411
    const-string v0, " .. "

    invoke-virtual {p1, v0}, Lcom/reandroid/dex/smali/SmaliWriter;->append(Ljava/lang/CharSequence;)Lcom/reandroid/dex/smali/SmaliWriter;

    .line 412
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/ExceptionHandler;->getEndLabel()Lcom/reandroid/dex/ins/ExceptionLabel;

    move-result-object v0

    invoke-interface {v0}, Lcom/reandroid/dex/ins/ExceptionLabel;->getLabelName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/reandroid/dex/smali/SmaliWriter;->appendLabelName(Ljava/lang/String;)V

    .line 413
    const-string v0, "} "

    invoke-virtual {p1, v0}, Lcom/reandroid/dex/smali/SmaliWriter;->append(Ljava/lang/CharSequence;)Lcom/reandroid/dex/smali/SmaliWriter;

    .line 414
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/ExceptionHandler;->getCatchLabel()Lcom/reandroid/dex/ins/ExceptionLabel;

    move-result-object p0

    invoke-interface {p0}, Lcom/reandroid/dex/ins/ExceptionLabel;->getLabelName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Lcom/reandroid/dex/smali/SmaliWriter;->appendLabelName(Ljava/lang/String;)V

    return-void
.end method

.method public compareLabel(Lcom/reandroid/dex/program/InstructionLabel;)I
    .locals 1

    if-ne p1, p0, :cond_0

    const/4 p0, 0x0

    return p0

    .line 392
    :cond_0
    invoke-static {p0, p1}, Lcom/reandroid/dex/program/InstructionLabel;->compareLabels(Lcom/reandroid/dex/program/InstructionLabel;Lcom/reandroid/dex/program/InstructionLabel;)I

    move-result v0

    if-nez v0, :cond_1

    .line 394
    check-cast p1, Lcom/reandroid/dex/ins/ExceptionHandler$HandlerLabel;

    .line 395
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/ExceptionHandler$HandlerLabel;->getHandler()Lcom/reandroid/dex/ins/ExceptionHandler;

    move-result-object p0

    invoke-virtual {p1}, Lcom/reandroid/dex/ins/ExceptionHandler$HandlerLabel;->getHandler()Lcom/reandroid/dex/ins/ExceptionHandler;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/ins/ExceptionHandler;->compareHandler(Lcom/reandroid/dex/ins/ExceptionHandler;)I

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

    if-eqz p1, :cond_1

    .line 380
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    if-ne v2, v3, :cond_1

    .line 383
    check-cast p1, Lcom/reandroid/dex/ins/ExceptionHandler$HandlerLabel;

    .line 384
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/ExceptionHandler$HandlerLabel;->getHandler()Lcom/reandroid/dex/ins/ExceptionHandler;

    move-result-object p0

    invoke-virtual {p1}, Lcom/reandroid/dex/ins/ExceptionHandler$HandlerLabel;->getHandler()Lcom/reandroid/dex/ins/ExceptionHandler;

    move-result-object p1

    if-ne p0, p1, :cond_1

    return v0

    :cond_1
    return v1
.end method

.method public bridge synthetic getHandler()Lcom/reandroid/dex/ins/ExceptionHandler;
    .locals 0

    .line 321
    invoke-super {p0}, Lcom/reandroid/dex/ins/ExceptionHandler$AbstractExceptionLabel;->getHandler()Lcom/reandroid/dex/ins/ExceptionHandler;

    move-result-object p0

    return-object p0
.end method

.method public getLabelName()Ljava/lang/String;
    .locals 3

    .line 356
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/ExceptionHandler$HandlerLabel;->getHandler()Lcom/reandroid/dex/ins/ExceptionHandler;

    move-result-object p0

    .line 357
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "."

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 359
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/ExceptionHandler;->getSmaliDirective()Lcom/reandroid/dex/smali/SmaliDirective;

    move-result-object v1

    invoke-virtual {v1}, Lcom/reandroid/dex/smali/SmaliDirective;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v1, 0x20

    .line 360
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 361
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/ExceptionHandler;->getTypeId()Lcom/reandroid/dex/id/TypeId;

    move-result-object v2

    if-eqz v2, :cond_0

    .line 363
    invoke-virtual {v2}, Lcom/reandroid/dex/id/TypeId;->getKey()Lcom/reandroid/dex/key/TypeKey;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 364
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 366
    :cond_0
    const-string v1, "{"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 367
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/ExceptionHandler;->getStartLabel()Lcom/reandroid/dex/ins/ExceptionLabel;

    move-result-object v1

    invoke-interface {v1}, Lcom/reandroid/dex/ins/ExceptionLabel;->getLabelName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 368
    const-string v1, " .. "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 369
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/ExceptionHandler;->getEndLabel()Lcom/reandroid/dex/ins/ExceptionLabel;

    move-result-object v1

    invoke-interface {v1}, Lcom/reandroid/dex/ins/ExceptionLabel;->getLabelName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 370
    const-string v1, "} "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 371
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/ExceptionHandler;->getCatchLabel()Lcom/reandroid/dex/ins/ExceptionLabel;

    move-result-object p0

    invoke-interface {p0}, Lcom/reandroid/dex/ins/ExceptionLabel;->getLabelName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 372
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getLabelType()Lcom/reandroid/dex/program/InstructionLabelType;
    .locals 0

    .line 343
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/ExceptionHandler$HandlerLabel;->getHandler()Lcom/reandroid/dex/ins/ExceptionHandler;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/ins/ExceptionHandler;->isCatchAll()Z

    move-result p0

    if-eqz p0, :cond_0

    .line 344
    sget-object p0, Lcom/reandroid/dex/program/InstructionLabelType;->CATCH_ALL_HANDLER:Lcom/reandroid/dex/program/InstructionLabelType;

    return-object p0

    .line 346
    :cond_0
    sget-object p0, Lcom/reandroid/dex/program/InstructionLabelType;->CATCH_HANDLER:Lcom/reandroid/dex/program/InstructionLabelType;

    return-object p0
.end method

.method public getOwnerAddress()I
    .locals 0

    .line 329
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/ExceptionHandler$HandlerLabel;->getHandler()Lcom/reandroid/dex/ins/ExceptionHandler;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/ins/ExceptionHandler;->getAddress()I

    move-result p0

    return p0
.end method

.method public bridge synthetic getOwnerInstruction()Lcom/reandroid/dex/program/Instruction;
    .locals 0

    .line 321
    invoke-super {p0}, Lcom/reandroid/dex/ins/ExceptionHandler$AbstractExceptionLabel;->getOwnerInstruction()Lcom/reandroid/dex/program/Instruction;

    move-result-object p0

    return-object p0
.end method

.method public getTargetAddress()I
    .locals 0

    .line 334
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/ExceptionHandler$HandlerLabel;->getHandler()Lcom/reandroid/dex/ins/ExceptionHandler;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/ins/ExceptionHandler;->getAddress()I

    move-result p0

    return p0
.end method

.method public bridge synthetic getTargetInstruction()Lcom/reandroid/dex/program/Instruction;
    .locals 0

    .line 321
    invoke-super {p0}, Lcom/reandroid/dex/ins/ExceptionHandler$AbstractExceptionLabel;->getTargetInstruction()Lcom/reandroid/dex/program/Instruction;

    move-result-object p0

    return-object p0
.end method

.method public setTargetAddress(I)V
    .locals 0

    .line 338
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/ExceptionHandler$HandlerLabel;->getHandler()Lcom/reandroid/dex/ins/ExceptionHandler;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/ins/ExceptionHandler;->setAddress(I)V

    return-void
.end method

.method public bridge synthetic setTargetInstruction(Lcom/reandroid/dex/program/Instruction;)V
    .locals 0

    .line 321
    invoke-super {p0, p1}, Lcom/reandroid/dex/ins/ExceptionHandler$AbstractExceptionLabel;->setTargetInstruction(Lcom/reandroid/dex/program/Instruction;)V

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 0

    .line 418
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/ExceptionHandler$HandlerLabel;->getLabelName()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public updateTarget()V
    .locals 0

    .line 351
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/ExceptionHandler$HandlerLabel;->getHandler()Lcom/reandroid/dex/ins/ExceptionHandler;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/ins/ExceptionHandler;->refreshAddresses()V

    return-void
.end method
