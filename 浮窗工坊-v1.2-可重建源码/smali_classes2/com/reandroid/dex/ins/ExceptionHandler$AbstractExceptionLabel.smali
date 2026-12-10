.class abstract Lcom/reandroid/dex/ins/ExceptionHandler$AbstractExceptionLabel;
.super Ljava/lang/Object;
.source "ExceptionHandler.java"

# interfaces
.implements Lcom/reandroid/dex/ins/ExceptionLabel;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/reandroid/dex/ins/ExceptionHandler;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x408
    name = "AbstractExceptionLabel"
.end annotation


# instance fields
.field private final handler:Lcom/reandroid/dex/ins/ExceptionHandler;

.field private targetInstruction:Lcom/reandroid/dex/program/Instruction;


# direct methods
.method constructor <init>(Lcom/reandroid/dex/ins/ExceptionHandler;)V
    .locals 0

    .line 286
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 287
    iput-object p1, p0, Lcom/reandroid/dex/ins/ExceptionHandler$AbstractExceptionLabel;->handler:Lcom/reandroid/dex/ins/ExceptionHandler;

    return-void
.end method


# virtual methods
.method public getHandler()Lcom/reandroid/dex/ins/ExceptionHandler;
    .locals 0

    .line 292
    iget-object p0, p0, Lcom/reandroid/dex/ins/ExceptionHandler$AbstractExceptionLabel;->handler:Lcom/reandroid/dex/ins/ExceptionHandler;

    return-object p0
.end method

.method public getOwnerInstruction()Lcom/reandroid/dex/program/Instruction;
    .locals 0

    const/4 p0, 0x0

    return-object p0
.end method

.method public getTargetInstruction()Lcom/reandroid/dex/program/Instruction;
    .locals 2

    .line 296
    iget-object v0, p0, Lcom/reandroid/dex/ins/ExceptionHandler$AbstractExceptionLabel;->targetInstruction:Lcom/reandroid/dex/program/Instruction;

    if-eqz v0, :cond_0

    .line 297
    invoke-interface {v0}, Lcom/reandroid/dex/program/Instruction;->isRemoved()Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v0, 0x0

    .line 299
    iput-object v0, p0, Lcom/reandroid/dex/ins/ExceptionHandler$AbstractExceptionLabel;->targetInstruction:Lcom/reandroid/dex/program/Instruction;

    :cond_0
    return-object v0
.end method

.method public setTargetInstruction(Lcom/reandroid/dex/program/Instruction;)V
    .locals 1

    .line 305
    iget-object v0, p0, Lcom/reandroid/dex/ins/ExceptionHandler$AbstractExceptionLabel;->targetInstruction:Lcom/reandroid/dex/program/Instruction;

    if-eq p1, v0, :cond_0

    .line 306
    iput-object p1, p0, Lcom/reandroid/dex/ins/ExceptionHandler$AbstractExceptionLabel;->targetInstruction:Lcom/reandroid/dex/program/Instruction;

    if-eqz p1, :cond_0

    .line 308
    invoke-interface {p1, p0}, Lcom/reandroid/dex/program/Instruction;->addReferencingLabel(Ljava/lang/Object;)V

    :cond_0
    return-void
.end method

.method public updateTarget()V
    .locals 0

    return-void
.end method
