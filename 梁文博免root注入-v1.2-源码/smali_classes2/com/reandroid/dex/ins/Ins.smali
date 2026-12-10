.class public Lcom/reandroid/dex/ins/Ins;
.super Lcom/reandroid/dex/data/FixedDexContainerWithTool;

# interfaces
.implements Lcom/reandroid/dex/program/Instruction;
.implements Lcom/reandroid/dex/smali/SmaliFormat;


# instance fields
.field private final opcode:Lcom/reandroid/dex/ins/Opcode;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/ins/Opcode<",
            "*>;"
        }
    .end annotation
.end field

.field private referencingLabelList:Ljava/lang/Object;

.field private targetInstruction:Lcom/reandroid/dex/program/Instruction;


# direct methods
.method constructor <init>(ILcom/reandroid/dex/ins/Opcode;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Lcom/reandroid/dex/ins/Opcode<",
            "*>;)V"
        }
    .end annotation

    invoke-direct {p0, p1}, Lcom/reandroid/dex/data/FixedDexContainerWithTool;-><init>(I)V

    iput-object p2, p0, Lcom/reandroid/dex/ins/Ins;->opcode:Lcom/reandroid/dex/ins/Opcode;

    return-void
.end method

.method constructor <init>(Lcom/reandroid/dex/ins/Opcode;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/ins/Opcode<",
            "*>;)V"
        }
    .end annotation

    const/4 v0, 0x1

    invoke-direct {p0, v0, p1}, Lcom/reandroid/dex/ins/Ins;-><init>(ILcom/reandroid/dex/ins/Opcode;)V

    return-void
.end method

.method private appendReferenceLabels(Lcom/reandroid/dex/smali/SmaliWriter;)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p0}, Lcom/reandroid/dex/ins/Ins;->getReferencingLabels()Ljava/util/Iterator;

    move-result-object p0

    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/reandroid/dex/program/InstructionLabel;

    if-eqz v1, :cond_0

    invoke-interface {v2, v1}, Lcom/reandroid/dex/program/InstructionLabel;->equalsLabel(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-interface {v2, p1}, Lcom/reandroid/dex/program/InstructionLabel;->appendLabelComment(Lcom/reandroid/dex/smali/SmaliWriter;)V

    goto :goto_0

    :cond_0
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliWriter;->newLine()V

    invoke-interface {v2}, Lcom/reandroid/dex/program/InstructionLabel;->getLabelType()Lcom/reandroid/dex/program/InstructionLabelType;

    move-result-object v1

    invoke-virtual {v1}, Lcom/reandroid/dex/program/InstructionLabelType;->isHandler()Z

    move-result v1

    if-eqz v0, :cond_1

    if-nez v1, :cond_1

    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliWriter;->newLine()V

    :cond_1
    invoke-interface {v2, p1}, Lcom/reandroid/dex/program/InstructionLabel;->appendLabelName(Lcom/reandroid/dex/smali/SmaliWriter;)V

    invoke-interface {v2, p1}, Lcom/reandroid/dex/program/InstructionLabel;->appendLabelComment(Lcom/reandroid/dex/smali/SmaliWriter;)V

    move v0, v1

    move-object v1, v2

    goto :goto_0

    :cond_2
    if-eqz v0, :cond_3

    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliWriter;->newLine()V

    :cond_3
    return-void
.end method

.method private ensureTargetNotRemoved()Lcom/reandroid/dex/program/Instruction;
    .locals 2

    iget-object v0, p0, Lcom/reandroid/dex/ins/Ins;->targetInstruction:Lcom/reandroid/dex/program/Instruction;

    if-eqz v0, :cond_0

    invoke-interface {v0}, Lcom/reandroid/dex/program/Instruction;->isRemoved()Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/reandroid/dex/ins/Ins;->targetInstruction:Lcom/reandroid/dex/program/Instruction;

    :cond_0
    return-object v0
.end method

.method private findTargetIns()Lcom/reandroid/dex/ins/Ins;
    .locals 2

    instance-of v0, p0, Lcom/reandroid/dex/program/InstructionLabel;

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Lcom/reandroid/dex/ins/Ins;->getInsBlockList()Lcom/reandroid/dex/ins/InsBlockList;

    move-result-object v0

    if-eqz v0, :cond_1

    move-object v1, p0

    check-cast v1, Lcom/reandroid/dex/program/InstructionLabel;

    invoke-interface {v1}, Lcom/reandroid/dex/program/InstructionLabel;->getTargetAddress()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/reandroid/dex/ins/InsBlockList;->getAtAddress(I)Lcom/reandroid/dex/ins/Ins;

    move-result-object v0

    if-nez v1, :cond_0

    if-eq v0, p0, :cond_1

    :cond_0
    return-object v0

    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method static synthetic lambda$toSmaliReferenceLabels$0(Lcom/reandroid/dex/program/InstructionLabel;)Z
    .locals 0

    instance-of p0, p0, Lcom/reandroid/dex/ins/ExceptionLabel;

    xor-int/lit8 p0, p0, 0x1

    return p0
.end method

.method static toSigned(II)I
    .locals 1

    div-int/lit8 v0, p1, 0x2

    if-gt p0, v0, :cond_0

    return p0

    :cond_0
    sub-int/2addr p0, p1

    add-int/lit8 p0, p0, -0x1

    return p0
.end method

.method private toSmali(Lcom/reandroid/dex/smali/model/SmaliInstruction;)V
    .locals 2

    invoke-virtual {p1}, Lcom/reandroid/dex/smali/model/SmaliInstruction;->getOperandType()Lcom/reandroid/dex/common/OperandType;

    move-result-object v0

    sget-object v1, Lcom/reandroid/dex/common/OperandType;->NONE:Lcom/reandroid/dex/common/OperandType;

    if-eq v0, v1, :cond_0

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/ins/Ins;->toSmaliOperand(Lcom/reandroid/dex/smali/model/SmaliInstruction;)V

    :cond_0
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/model/SmaliInstruction;->getRegisterFormat()Lcom/reandroid/dex/common/RegisterFormat;

    move-result-object v0

    sget-object v1, Lcom/reandroid/dex/common/RegisterFormat;->NONE:Lcom/reandroid/dex/common/RegisterFormat;

    if-eq v0, v1, :cond_1

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/ins/Ins;->toSmaliRegisters(Lcom/reandroid/dex/smali/model/SmaliInstruction;)V

    :cond_1
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/Ins;->hasReferenceLabels()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-virtual {p1}, Lcom/reandroid/dex/smali/model/SmaliInstruction;->getCodeSet()Lcom/reandroid/dex/smali/model/SmaliCodeSet;

    move-result-object v0

    if-eqz v0, :cond_2

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/ins/Ins;->toSmaliReferenceLabels(Lcom/reandroid/dex/smali/model/SmaliInstruction;)V

    :cond_2
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/ins/Ins;->toSmaliOthers(Lcom/reandroid/dex/smali/model/SmaliInstruction;)V

    return-void
.end method


# virtual methods
.method public addReferencingLabel(Ljava/lang/Object;)V
    .locals 1

    if-eq p1, p0, :cond_0

    iget-object v0, p0, Lcom/reandroid/dex/ins/Ins;->referencingLabelList:Ljava/lang/Object;

    invoke-static {v0, p1}, Lcom/reandroid/utils/ObjectsStore;->add(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    iput-object p1, p0, Lcom/reandroid/dex/ins/Ins;->referencingLabelList:Ljava/lang/Object;

    :cond_0
    return-void
.end method

.method public final append(Lcom/reandroid/dex/smali/SmaliWriter;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-direct {p0, p1}, Lcom/reandroid/dex/ins/Ins;->appendReferenceLabels(Lcom/reandroid/dex/smali/SmaliWriter;)V

    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliWriter;->newLine()V

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/ins/Ins;->appendCode(Lcom/reandroid/dex/smali/SmaliWriter;)V

    return-void
.end method

.method public appendCode(Lcom/reandroid/dex/smali/SmaliWriter;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p0}, Lcom/reandroid/dex/ins/Ins;->getOpcode()Lcom/reandroid/dex/ins/Opcode;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/ins/Opcode;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Lcom/reandroid/dex/smali/SmaliWriter;->append(Ljava/lang/CharSequence;)Lcom/reandroid/dex/smali/SmaliWriter;

    const/16 p0, 0x20

    invoke-virtual {p1, p0}, Lcom/reandroid/dex/smali/SmaliWriter;->append(C)Lcom/reandroid/dex/smali/SmaliWriter;

    return-void
.end method

.method public clearReferenceLabels()V
    .locals 1

    iget-object v0, p0, Lcom/reandroid/dex/ins/Ins;->referencingLabelList:Ljava/lang/Object;

    invoke-static {v0}, Lcom/reandroid/utils/ObjectsStore;->clear(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    iput-object v0, p0, Lcom/reandroid/dex/ins/Ins;->referencingLabelList:Ljava/lang/Object;

    return-void
.end method

.method public createNext(Lcom/reandroid/dex/ins/Opcode;)Lcom/reandroid/dex/ins/Ins;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T1:",
            "Lcom/reandroid/dex/ins/Ins;",
            ">(",
            "Lcom/reandroid/dex/ins/Opcode<",
            "TT1;>;)TT1;"
        }
    .end annotation

    invoke-virtual {p0}, Lcom/reandroid/dex/ins/Ins;->getInstructionList()Lcom/reandroid/dex/data/InstructionList;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/reandroid/dex/ins/Ins;->getIndex()I

    move-result p0

    add-int/lit8 p0, p0, 0x1

    invoke-virtual {v0, p0, p1}, Lcom/reandroid/dex/data/InstructionList;->createAt(ILcom/reandroid/dex/ins/Opcode;)Lcom/reandroid/dex/ins/Ins;

    move-result-object p0

    return-object p0

    :cond_0
    new-instance p1, Lcom/reandroid/dex/base/DexException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Parent "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, " == null"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Lcom/reandroid/dex/base/DexException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public createNext(ZLcom/reandroid/dex/ins/Opcode;)Lcom/reandroid/dex/ins/Ins;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T1:",
            "Lcom/reandroid/dex/ins/Ins;",
            ">(Z",
            "Lcom/reandroid/dex/ins/Opcode<",
            "TT1;>;)TT1;"
        }
    .end annotation

    invoke-virtual {p0}, Lcom/reandroid/dex/ins/Ins;->getInstructionList()Lcom/reandroid/dex/data/InstructionList;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/reandroid/dex/ins/Ins;->getIndex()I

    move-result p0

    add-int/lit8 p0, p0, 0x1

    invoke-virtual {v0, p1, p0, p2}, Lcom/reandroid/dex/data/InstructionList;->createAt(ZILcom/reandroid/dex/ins/Opcode;)Lcom/reandroid/dex/ins/Ins;

    move-result-object p0

    return-object p0

    :cond_0
    new-instance p1, Lcom/reandroid/dex/base/DexException;

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "Parent "

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p2, " == null"

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Lcom/reandroid/dex/base/DexException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public createPrevious(ZLcom/reandroid/dex/ins/Opcode;)Lcom/reandroid/dex/ins/Ins;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T1:",
            "Lcom/reandroid/dex/ins/Ins;",
            ">(Z",
            "Lcom/reandroid/dex/ins/Opcode<",
            "TT1;>;)TT1;"
        }
    .end annotation

    invoke-virtual {p0}, Lcom/reandroid/dex/ins/Ins;->getInstructionList()Lcom/reandroid/dex/data/InstructionList;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/reandroid/dex/ins/Ins;->getIndex()I

    move-result p0

    invoke-virtual {v0, p1, p0, p2}, Lcom/reandroid/dex/data/InstructionList;->createAt(ZILcom/reandroid/dex/ins/Opcode;)Lcom/reandroid/dex/ins/Ins;

    move-result-object p0

    return-object p0

    :cond_0
    new-instance p1, Lcom/reandroid/dex/base/DexException;

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "Parent "

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p2, " == null"

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Lcom/reandroid/dex/base/DexException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method detachTargetInstructions()V
    .locals 1

    iget-object v0, p0, Lcom/reandroid/dex/ins/Ins;->targetInstruction:Lcom/reandroid/dex/program/Instruction;

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/ins/Ins;->setTargetInstruction(Lcom/reandroid/dex/program/Instruction;)V

    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/Ins;->clearReferenceLabels()V

    return-void
.end method

.method public edit()Lcom/reandroid/dex/ins/Ins;
    .locals 2

    invoke-virtual {p0}, Lcom/reandroid/dex/ins/Ins;->getMethodDef()Lcom/reandroid/dex/data/MethodDef;

    move-result-object v0

    invoke-virtual {v0}, Lcom/reandroid/dex/data/MethodDef;->getInstructionList()Lcom/reandroid/dex/data/InstructionList;

    move-result-object v1

    invoke-virtual {v0}, Lcom/reandroid/dex/data/MethodDef;->edit()V

    invoke-virtual {v0}, Lcom/reandroid/dex/data/MethodDef;->getInstructionList()Lcom/reandroid/dex/data/InstructionList;

    move-result-object v0

    if-eq v1, v0, :cond_0

    invoke-virtual {p0}, Lcom/reandroid/dex/ins/Ins;->getIndex()I

    move-result p0

    invoke-virtual {v0, p0}, Lcom/reandroid/dex/data/InstructionList;->get(I)Lcom/reandroid/dex/ins/Ins;

    move-result-object p0

    :cond_0
    return-object p0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 0

    if-ne p1, p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public fromSmali(Lcom/reandroid/dex/smali/model/SmaliInstruction;)V
    .locals 2

    new-instance p1, Ljava/lang/RuntimeException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "fromSmali method not implemented, opcode = "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/reandroid/dex/ins/Ins;->getOpcode()Lcom/reandroid/dex/ins/Opcode;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public getAddress()I
    .locals 1

    invoke-virtual {p0}, Lcom/reandroid/dex/ins/Ins;->getInsBlockList()Lcom/reandroid/dex/ins/InsBlockList;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {v0, p0}, Lcom/reandroid/dex/ins/InsBlockList;->addressOf(Lcom/reandroid/dex/ins/Ins;)I

    move-result p0

    return p0

    :cond_0
    const/4 p0, -0x1

    return p0
.end method

.method public getCodeUnits()I
    .locals 0

    invoke-virtual {p0}, Lcom/reandroid/dex/ins/Ins;->countBytes()I

    move-result p0

    div-int/lit8 p0, p0, 0x2

    return p0
.end method

.method public getForcedReferencingLabels()Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/program/InstructionLabel;",
            ">;"
        }
    .end annotation

    invoke-virtual {p0}, Lcom/reandroid/dex/ins/Ins;->getInstructionList()Lcom/reandroid/dex/data/InstructionList;

    move-result-object v0

    if-nez v0, :cond_0

    invoke-static {}, Lcom/reandroid/utils/collection/EmptyIterator;->of()Lcom/reandroid/utils/collection/EmptyIterator;

    move-result-object p0

    return-object p0

    :cond_0
    invoke-virtual {v0}, Lcom/reandroid/dex/data/InstructionList;->linkReferenceLabels()V

    invoke-virtual {p0}, Lcom/reandroid/dex/ins/Ins;->getReferencingLabels()Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public getForcedReferencingLabels(Ljava/lang/Class;)Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T1:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/lang/Class<",
            "TT1;>;)",
            "Ljava/util/Iterator<",
            "TT1;>;"
        }
    .end annotation

    invoke-virtual {p0}, Lcom/reandroid/dex/ins/Ins;->getInstructionList()Lcom/reandroid/dex/data/InstructionList;

    move-result-object v0

    if-nez v0, :cond_0

    invoke-static {}, Lcom/reandroid/utils/collection/EmptyIterator;->of()Lcom/reandroid/utils/collection/EmptyIterator;

    move-result-object p0

    return-object p0

    :cond_0
    invoke-virtual {v0}, Lcom/reandroid/dex/data/InstructionList;->linkReferenceLabels()V

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/ins/Ins;->getReferencingLabels(Ljava/lang/Class;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method getInsBlockList()Lcom/reandroid/dex/ins/InsBlockList;
    .locals 1

    const-class v0, Lcom/reandroid/dex/ins/InsBlockList;

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/ins/Ins;->getParentInstance(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/ins/InsBlockList;

    return-object p0
.end method

.method public getInstructionList()Lcom/reandroid/dex/data/InstructionList;
    .locals 1

    const-class v0, Lcom/reandroid/dex/data/InstructionList;

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/ins/Ins;->getParentInstance(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/data/InstructionList;

    return-object p0
.end method

.method public getLabelType()Lcom/reandroid/dex/program/InstructionLabelType;
    .locals 0

    sget-object p0, Lcom/reandroid/dex/program/InstructionLabelType;->INSTRUCTION:Lcom/reandroid/dex/program/InstructionLabelType;

    return-object p0
.end method

.method public getMethodDef()Lcom/reandroid/dex/data/MethodDef;
    .locals 0

    invoke-virtual {p0}, Lcom/reandroid/dex/ins/Ins;->getInstructionList()Lcom/reandroid/dex/data/InstructionList;

    move-result-object p0

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Lcom/reandroid/dex/data/InstructionList;->getMethodDef()Lcom/reandroid/dex/data/MethodDef;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public getMethodKey()Lcom/reandroid/dex/key/MethodKey;
    .locals 0

    invoke-virtual {p0}, Lcom/reandroid/dex/ins/Ins;->getMethodDef()Lcom/reandroid/dex/data/MethodDef;

    move-result-object p0

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Lcom/reandroid/dex/data/MethodDef;->getKey()Lcom/reandroid/dex/key/MethodKey;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public getOpcode()Lcom/reandroid/dex/ins/Opcode;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/reandroid/dex/ins/Opcode<",
            "*>;"
        }
    .end annotation

    iget-object p0, p0, Lcom/reandroid/dex/ins/Ins;->opcode:Lcom/reandroid/dex/ins/Opcode;

    return-object p0
.end method

.method public bridge synthetic getOpcode()Lcom/reandroid/dex/program/InstructionOpcode;
    .locals 0

    invoke-virtual {p0}, Lcom/reandroid/dex/ins/Ins;->getOpcode()Lcom/reandroid/dex/ins/Opcode;

    move-result-object p0

    return-object p0
.end method

.method public getOutSize()I
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method public getOwnerAddress()I
    .locals 0

    invoke-virtual {p0}, Lcom/reandroid/dex/ins/Ins;->getAddress()I

    move-result p0

    return p0
.end method

.method public getOwnerInstruction()Lcom/reandroid/dex/ins/Ins;
    .locals 0

    return-object p0
.end method

.method public getReferenceLabelSet()Lcom/reandroid/dex/program/ReferenceLabelSet;
    .locals 0

    const/4 p0, 0x0

    return-object p0
.end method

.method public getReferencingLabels()Ljava/util/Iterator;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/program/InstructionLabel;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/reandroid/dex/ins/Ins;->referencingLabelList:Ljava/lang/Object;

    sget-object v1, Lcom/reandroid/dex/program/InstructionLabel;->LABEL_COMPARATOR:Ljava/util/Comparator;

    invoke-static {v0, v1}, Lcom/reandroid/utils/ObjectsStore;->sort(Ljava/lang/Object;Ljava/util/Comparator;)V

    iget-object p0, p0, Lcom/reandroid/dex/ins/Ins;->referencingLabelList:Ljava/lang/Object;

    invoke-static {p0}, Lcom/reandroid/utils/ObjectsStore;->iterator(Ljava/lang/Object;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public getReferencingLabels(Ljava/lang/Class;)Ljava/util/Iterator;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T1:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/lang/Class<",
            "TT1;>;)",
            "Ljava/util/Iterator<",
            "TT1;>;"
        }
    .end annotation

    iget-object v0, p0, Lcom/reandroid/dex/ins/Ins;->referencingLabelList:Ljava/lang/Object;

    sget-object v1, Lcom/reandroid/dex/program/InstructionLabel;->LABEL_COMPARATOR:Ljava/util/Comparator;

    invoke-static {v0, v1}, Lcom/reandroid/utils/ObjectsStore;->sort(Ljava/lang/Object;Ljava/util/Comparator;)V

    iget-object p0, p0, Lcom/reandroid/dex/ins/Ins;->referencingLabelList:Ljava/lang/Object;

    invoke-static {p0, p1}, Lcom/reandroid/utils/ObjectsStore;->iterator(Ljava/lang/Object;Ljava/lang/Class;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public getRegisterFormat()Lcom/reandroid/dex/common/RegisterFormat;
    .locals 0

    invoke-virtual {p0}, Lcom/reandroid/dex/ins/Ins;->getOpcode()Lcom/reandroid/dex/ins/Opcode;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/ins/Opcode;->getRegisterFormat()Lcom/reandroid/dex/common/RegisterFormat;

    move-result-object p0

    return-object p0
.end method

.method public getTargetInstruction()Lcom/reandroid/dex/program/Instruction;
    .locals 1

    invoke-direct {p0}, Lcom/reandroid/dex/ins/Ins;->ensureTargetNotRemoved()Lcom/reandroid/dex/program/Instruction;

    move-result-object v0

    if-nez v0, :cond_0

    invoke-direct {p0}, Lcom/reandroid/dex/ins/Ins;->findTargetIns()Lcom/reandroid/dex/ins/Ins;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/ins/Ins;->setTargetInstruction(Lcom/reandroid/dex/program/Instruction;)V

    iget-object p0, p0, Lcom/reandroid/dex/ins/Ins;->targetInstruction:Lcom/reandroid/dex/program/Instruction;

    return-object p0

    :cond_0
    return-object v0
.end method

.method public hasReferenceLabels()Z
    .locals 0

    iget-object p0, p0, Lcom/reandroid/dex/ins/Ins;->referencingLabelList:Ljava/lang/Object;

    invoke-static {p0}, Lcom/reandroid/utils/ObjectsStore;->isEmpty(Ljava/lang/Object;)Z

    move-result p0

    xor-int/lit8 p0, p0, 0x1

    return p0
.end method

.method public is(Lcom/reandroid/dex/ins/Opcode;)Z
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/ins/Opcode<",
            "*>;)Z"
        }
    .end annotation

    invoke-virtual {p0}, Lcom/reandroid/dex/ins/Ins;->getOpcode()Lcom/reandroid/dex/ins/Opcode;

    move-result-object p0

    if-ne p1, p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public isRemoved()Z
    .locals 0

    invoke-virtual {p0}, Lcom/reandroid/dex/ins/Ins;->getParent()Lcom/reandroid/arsc/base/Block;

    move-result-object p0

    if-nez p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method linkTargetInstruction()V
    .locals 3

    iget-object v0, p0, Lcom/reandroid/dex/ins/Ins;->targetInstruction:Lcom/reandroid/dex/program/Instruction;

    if-nez v0, :cond_0

    invoke-direct {p0}, Lcom/reandroid/dex/ins/Ins;->findTargetIns()Lcom/reandroid/dex/ins/Ins;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/ins/Ins;->setTargetInstruction(Lcom/reandroid/dex/program/Instruction;)V

    :cond_0
    instance-of v0, p0, Lcom/reandroid/dex/program/InstructionLabel;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/reandroid/dex/ins/Ins;->targetInstruction:Lcom/reandroid/dex/program/Instruction;

    if-nez v0, :cond_1

    new-instance v0, Ljava/lang/NullPointerException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Missing target: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ", "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p0}, Lcom/reandroid/dex/ins/Ins;->getMethodKey()Lcom/reandroid/dex/key/MethodKey;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_1
    return-void
.end method

.method public merge(Lcom/reandroid/dex/ins/Ins;)V
    .locals 2

    new-instance p1, Ljava/lang/RuntimeException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "merge method not implemented, opcode = "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/reandroid/dex/ins/Ins;->getOpcode()Lcom/reandroid/dex/ins/Opcode;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public moveTo(I)V
    .locals 2

    invoke-virtual {p0}, Lcom/reandroid/dex/ins/Ins;->getInstructionList()Lcom/reandroid/dex/data/InstructionList;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {v0, p0, p1}, Lcom/reandroid/dex/data/InstructionList;->moveTo(Lcom/reandroid/dex/ins/Ins;I)V

    return-void

    :cond_0
    new-instance p1, Lcom/reandroid/dex/base/DexException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Parent "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, " == null"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Lcom/reandroid/dex/base/DexException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public programType()Lcom/reandroid/dex/program/ProgramType;
    .locals 0

    sget-object p0, Lcom/reandroid/dex/program/ProgramType;->DEX:Lcom/reandroid/dex/program/ProgramType;

    return-object p0
.end method

.method public removeReferenceLabels(Lcom/reandroid/dex/program/InstructionLabel;)V
    .locals 1

    iget-object v0, p0, Lcom/reandroid/dex/ins/Ins;->referencingLabelList:Ljava/lang/Object;

    invoke-static {v0, p1}, Lcom/reandroid/utils/ObjectsStore;->remove(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    iput-object p1, p0, Lcom/reandroid/dex/ins/Ins;->referencingLabelList:Ljava/lang/Object;

    return-void
.end method

.method public replace(Lcom/reandroid/dex/ins/Opcode;)Lcom/reandroid/dex/ins/Ins;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T1:",
            "Lcom/reandroid/dex/ins/Ins;",
            ">(",
            "Lcom/reandroid/dex/ins/Opcode<",
            "TT1;>;)TT1;"
        }
    .end annotation

    invoke-virtual {p0}, Lcom/reandroid/dex/ins/Ins;->getInstructionList()Lcom/reandroid/dex/data/InstructionList;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {v0, p0, p1}, Lcom/reandroid/dex/data/InstructionList;->replace(Lcom/reandroid/dex/ins/Ins;Lcom/reandroid/dex/ins/Opcode;)Lcom/reandroid/dex/ins/Ins;

    move-result-object p0

    return-object p0

    :cond_0
    new-instance p0, Lcom/reandroid/dex/base/DexException;

    const-class p1, Lcom/reandroid/dex/data/InstructionList;

    const-string p1, "Missing parent InstructionList"

    invoke-direct {p0, p1}, Lcom/reandroid/dex/base/DexException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public replace(Lcom/reandroid/dex/ins/Ins;)V
    .locals 1

    if-eqz p1, :cond_0

    if-eq p1, p0, :cond_0

    invoke-virtual {p0}, Lcom/reandroid/dex/ins/Ins;->getInstructionList()Lcom/reandroid/dex/data/InstructionList;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {v0, p0, p1}, Lcom/reandroid/dex/data/InstructionList;->replace(Lcom/reandroid/dex/ins/Ins;Lcom/reandroid/dex/ins/Ins;)V

    :cond_0
    return-void
.end method

.method public replaceKeys(Lcom/reandroid/dex/key/Key;Lcom/reandroid/dex/key/Key;)V
    .locals 0

    return-void
.end method

.method public setTargetInstruction(Lcom/reandroid/dex/program/Instruction;)V
    .locals 2

    if-eq p1, p0, :cond_0

    iget-object v0, p0, Lcom/reandroid/dex/ins/Ins;->targetInstruction:Lcom/reandroid/dex/program/Instruction;

    if-eq p1, v0, :cond_0

    iput-object p1, p0, Lcom/reandroid/dex/ins/Ins;->targetInstruction:Lcom/reandroid/dex/program/Instruction;

    if-eqz p1, :cond_0

    move-object v0, p0

    check-cast v0, Lcom/reandroid/dex/program/InstructionLabel;

    invoke-interface {p1}, Lcom/reandroid/dex/program/Instruction;->getAddress()I

    move-result v1

    invoke-interface {v0, v1}, Lcom/reandroid/dex/program/InstructionLabel;->setTargetAddress(I)V

    invoke-interface {p1, p0}, Lcom/reandroid/dex/program/Instruction;->addReferencingLabel(Ljava/lang/Object;)V

    :cond_0
    return-void
.end method

.method public toSmali()Lcom/reandroid/dex/smali/model/SmaliInstruction;
    .locals 1

    new-instance v0, Lcom/reandroid/dex/smali/model/SmaliCodeSet;

    invoke-direct {v0}, Lcom/reandroid/dex/smali/model/SmaliCodeSet;-><init>()V

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/ins/Ins;->toSmali(Lcom/reandroid/dex/smali/model/SmaliCodeSet;)Lcom/reandroid/dex/smali/model/SmaliInstruction;

    move-result-object p0

    return-object p0
.end method

.method public toSmali(Lcom/reandroid/dex/smali/model/SmaliCodeSet;)Lcom/reandroid/dex/smali/model/SmaliInstruction;
    .locals 1

    invoke-virtual {p0}, Lcom/reandroid/dex/ins/Ins;->getOpcode()Lcom/reandroid/dex/ins/Opcode;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/reandroid/dex/smali/model/SmaliCodeSet;->newInstruction(Lcom/reandroid/dex/ins/Opcode;)Lcom/reandroid/dex/smali/model/SmaliInstruction;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/reandroid/dex/ins/Ins;->toSmali(Lcom/reandroid/dex/smali/model/SmaliInstruction;)V

    return-object p1
.end method

.method toSmaliOperand(Lcom/reandroid/dex/smali/model/SmaliInstruction;)V
    .locals 0

    return-void
.end method

.method toSmaliOthers(Lcom/reandroid/dex/smali/model/SmaliInstruction;)V
    .locals 0

    return-void
.end method

.method toSmaliReferenceLabels(Lcom/reandroid/dex/smali/model/SmaliInstruction;)V
    .locals 4

    invoke-virtual {p1}, Lcom/reandroid/dex/smali/model/SmaliInstruction;->getCodeSet()Lcom/reandroid/dex/smali/model/SmaliCodeSet;

    move-result-object v0

    invoke-virtual {p0}, Lcom/reandroid/dex/ins/Ins;->getReferencingLabels()Ljava/util/Iterator;

    move-result-object p0

    const-class v1, Lcom/reandroid/dex/program/InstructionLabel;

    new-instance v2, Lcom/reandroid/dex/ins/Ins$$ExternalSyntheticLambda0;

    invoke-direct {v2}, Lcom/reandroid/dex/ins/Ins$$ExternalSyntheticLambda0;-><init>()V

    invoke-static {p0, v1, v2}, Lcom/reandroid/utils/collection/InstanceIterator;->of(Ljava/util/Iterator;Ljava/lang/Class;Ljava/util/function/Predicate;)Ljava/util/Iterator;

    move-result-object p0

    invoke-virtual {v0, p1}, Lcom/reandroid/dex/smali/model/SmaliCodeSet;->indexOf(Lcom/reandroid/dex/smali/model/Smali;)I

    move-result p1

    const/4 v1, 0x0

    :cond_0
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/reandroid/dex/program/InstructionLabel;

    invoke-interface {v2, v1}, Lcom/reandroid/dex/program/InstructionLabel;->equalsLabel(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_0

    new-instance v1, Lcom/reandroid/dex/smali/model/SmaliLabel;

    invoke-direct {v1}, Lcom/reandroid/dex/smali/model/SmaliLabel;-><init>()V

    invoke-virtual {v0, p1, v1}, Lcom/reandroid/dex/smali/model/SmaliCodeSet;->add(ILcom/reandroid/dex/smali/model/Smali;)V

    invoke-interface {v2}, Lcom/reandroid/dex/program/InstructionLabel;->getLabelName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Lcom/reandroid/dex/smali/model/SmaliLabel;->setLabelName(Ljava/lang/String;)V

    add-int/lit8 p1, p1, 0x1

    move-object v1, v2

    goto :goto_0

    :cond_1
    return-void
.end method

.method toSmaliRegisters(Lcom/reandroid/dex/smali/model/SmaliInstruction;)V
    .locals 0

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    new-instance v0, Ljava/io/StringWriter;

    invoke-direct {v0}, Ljava/io/StringWriter;-><init>()V

    new-instance v1, Lcom/reandroid/dex/smali/SmaliWriter;

    invoke-direct {v1, v0}, Lcom/reandroid/dex/smali/SmaliWriter;-><init>(Ljava/io/Writer;)V

    :try_start_0
    invoke-virtual {p0, v1}, Lcom/reandroid/dex/ins/Ins;->appendCode(Lcom/reandroid/dex/smali/SmaliWriter;)V

    invoke-virtual {v1}, Lcom/reandroid/dex/smali/SmaliWriter;->close()V

    invoke-virtual {v0}, Ljava/io/StringWriter;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    :catchall_0
    move-exception p0

    invoke-virtual {p0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public transferReferenceLabelsTo(Lcom/reandroid/dex/ins/Ins;)V
    .locals 3

    iget-object v0, p1, Lcom/reandroid/dex/ins/Ins;->referencingLabelList:Ljava/lang/Object;

    invoke-virtual {p0}, Lcom/reandroid/dex/ins/Ins;->getReferencingLabels()Ljava/util/Iterator;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/reandroid/utils/ObjectsStore;->addAll(Ljava/lang/Object;Ljava/util/Iterator;)Ljava/lang/Object;

    move-result-object v0

    iput-object v0, p1, Lcom/reandroid/dex/ins/Ins;->referencingLabelList:Ljava/lang/Object;

    invoke-virtual {p1}, Lcom/reandroid/dex/ins/Ins;->getReferencingLabels()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/reandroid/dex/program/InstructionLabel;

    const/4 v2, 0x0

    invoke-interface {v1, v2}, Lcom/reandroid/dex/program/InstructionLabel;->setTargetInstruction(Lcom/reandroid/dex/program/Instruction;)V

    invoke-interface {v1, p1}, Lcom/reandroid/dex/program/InstructionLabel;->setTargetInstruction(Lcom/reandroid/dex/program/Instruction;)V

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/reandroid/dex/ins/Ins;->targetInstruction:Lcom/reandroid/dex/program/Instruction;

    if-eqz v0, :cond_1

    instance-of v1, p1, Lcom/reandroid/dex/program/InstructionLabel;

    if-eqz v1, :cond_1

    invoke-virtual {p1, v0}, Lcom/reandroid/dex/ins/Ins;->setTargetInstruction(Lcom/reandroid/dex/program/Instruction;)V

    :cond_1
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/Ins;->clearReferenceLabels()V

    return-void
.end method

.method public updateTargetAddress()V
    .locals 3

    instance-of v0, p0, Lcom/reandroid/dex/program/InstructionLabel;

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Lcom/reandroid/dex/ins/Ins;->getTargetInstruction()Lcom/reandroid/dex/program/Instruction;

    move-result-object v0

    if-eqz v0, :cond_0

    check-cast p0, Lcom/reandroid/dex/program/InstructionLabel;

    invoke-interface {v0}, Lcom/reandroid/dex/program/Instruction;->getAddress()I

    move-result v0

    invoke-interface {p0, v0}, Lcom/reandroid/dex/program/InstructionLabel;->setTargetAddress(I)V

    return-void

    :cond_0
    new-instance v0, Ljava/lang/NullPointerException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Null target: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ", "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p0}, Lcom/reandroid/dex/ins/Ins;->getMethodKey()Lcom/reandroid/dex/key/MethodKey;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_1
    return-void
.end method

.method public usedIds()Ljava/util/Iterator;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/id/IdItem;",
            ">;"
        }
    .end annotation

    invoke-static {}, Lcom/reandroid/utils/collection/EmptyIterator;->of()Lcom/reandroid/utils/collection/EmptyIterator;

    move-result-object p0

    return-object p0
.end method

.method public uses(Lcom/reandroid/dex/key/Key;)Z
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method validateOpcode(Lcom/reandroid/dex/smali/model/SmaliInstruction;)V
    .locals 3

    invoke-virtual {p0}, Lcom/reandroid/dex/ins/Ins;->getOpcode()Lcom/reandroid/dex/ins/Opcode;

    move-result-object v0

    invoke-virtual {p1}, Lcom/reandroid/dex/smali/model/SmaliInstruction;->getOpcode()Lcom/reandroid/dex/ins/Opcode;

    move-result-object v1

    if-ne v0, v1, :cond_0

    return-void

    :cond_0
    new-instance v0, Lcom/reandroid/dex/base/DexException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Mismatch opcode "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/reandroid/dex/ins/Ins;->getOpcode()Lcom/reandroid/dex/ins/Opcode;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v1, " vs "

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p1}, Lcom/reandroid/dex/smali/model/SmaliInstruction;->getOpcode()Lcom/reandroid/dex/ins/Opcode;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Lcom/reandroid/dex/base/DexException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
