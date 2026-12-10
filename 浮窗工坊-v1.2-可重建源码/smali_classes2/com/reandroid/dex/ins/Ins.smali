.class public Lcom/reandroid/dex/ins/Ins;
.super Lcom/reandroid/dex/data/FixedDexContainerWithTool;
.source "Ins.java"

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

    .line 52
    invoke-direct {p0, p1}, Lcom/reandroid/dex/data/FixedDexContainerWithTool;-><init>(I)V

    .line 53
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

    .line 56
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

    .line 295
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/Ins;->getReferencingLabels()Ljava/util/Iterator;

    move-result-object p0

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 299
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    .line 300
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/reandroid/dex/program/InstructionLabel;

    if-eqz v1, :cond_0

    .line 301
    invoke-interface {v2, v1}, Lcom/reandroid/dex/program/InstructionLabel;->equalsLabel(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 302
    invoke-interface {v2, p1}, Lcom/reandroid/dex/program/InstructionLabel;->appendLabelComment(Lcom/reandroid/dex/smali/SmaliWriter;)V

    goto :goto_0

    .line 305
    :cond_0
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliWriter;->newLine()V

    .line 306
    invoke-interface {v2}, Lcom/reandroid/dex/program/InstructionLabel;->getLabelType()Lcom/reandroid/dex/program/InstructionLabelType;

    move-result-object v1

    invoke-virtual {v1}, Lcom/reandroid/dex/program/InstructionLabelType;->isHandler()Z

    move-result v1

    if-eqz v0, :cond_1

    if-nez v1, :cond_1

    .line 308
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliWriter;->newLine()V

    .line 310
    :cond_1
    invoke-interface {v2, p1}, Lcom/reandroid/dex/program/InstructionLabel;->appendLabelName(Lcom/reandroid/dex/smali/SmaliWriter;)V

    .line 311
    invoke-interface {v2, p1}, Lcom/reandroid/dex/program/InstructionLabel;->appendLabelComment(Lcom/reandroid/dex/smali/SmaliWriter;)V

    move v0, v1

    move-object v1, v2

    goto :goto_0

    :cond_2
    if-eqz v0, :cond_3

    .line 316
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliWriter;->newLine()V

    :cond_3
    return-void
.end method

.method private ensureTargetNotRemoved()Lcom/reandroid/dex/program/Instruction;
    .locals 2

    .line 236
    iget-object v0, p0, Lcom/reandroid/dex/ins/Ins;->targetInstruction:Lcom/reandroid/dex/program/Instruction;

    if-eqz v0, :cond_0

    .line 237
    invoke-interface {v0}, Lcom/reandroid/dex/program/Instruction;->isRemoved()Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v0, 0x0

    .line 239
    iput-object v0, p0, Lcom/reandroid/dex/ins/Ins;->targetInstruction:Lcom/reandroid/dex/program/Instruction;

    :cond_0
    return-object v0
.end method

.method private findTargetIns()Lcom/reandroid/dex/ins/Ins;
    .locals 2

    .line 244
    instance-of v0, p0, Lcom/reandroid/dex/program/InstructionLabel;

    if-eqz v0, :cond_1

    .line 245
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/Ins;->getInsBlockList()Lcom/reandroid/dex/ins/InsBlockList;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 247
    move-object v1, p0

    check-cast v1, Lcom/reandroid/dex/program/InstructionLabel;

    invoke-interface {v1}, Lcom/reandroid/dex/program/InstructionLabel;->getTargetAddress()I

    move-result v1

    .line 248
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

    .line 372
    instance-of p0, p0, Lcom/reandroid/dex/ins/ExceptionLabel;

    xor-int/lit8 p0, p0, 0x1

    return p0
.end method

.method static toSigned(II)I
    .locals 1

    .line 429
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

    .line 354
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/model/SmaliInstruction;->getOperandType()Lcom/reandroid/dex/common/OperandType;

    move-result-object v0

    sget-object v1, Lcom/reandroid/dex/common/OperandType;->NONE:Lcom/reandroid/dex/common/OperandType;

    if-eq v0, v1, :cond_0

    .line 355
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/ins/Ins;->toSmaliOperand(Lcom/reandroid/dex/smali/model/SmaliInstruction;)V

    .line 357
    :cond_0
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/model/SmaliInstruction;->getRegisterFormat()Lcom/reandroid/dex/common/RegisterFormat;

    move-result-object v0

    sget-object v1, Lcom/reandroid/dex/common/RegisterFormat;->NONE:Lcom/reandroid/dex/common/RegisterFormat;

    if-eq v0, v1, :cond_1

    .line 358
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/ins/Ins;->toSmaliRegisters(Lcom/reandroid/dex/smali/model/SmaliInstruction;)V

    .line 360
    :cond_1
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/Ins;->hasReferenceLabels()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-virtual {p1}, Lcom/reandroid/dex/smali/model/SmaliInstruction;->getCodeSet()Lcom/reandroid/dex/smali/model/SmaliCodeSet;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 361
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/ins/Ins;->toSmaliReferenceLabels(Lcom/reandroid/dex/smali/model/SmaliInstruction;)V

    .line 363
    :cond_2
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/ins/Ins;->toSmaliOthers(Lcom/reandroid/dex/smali/model/SmaliInstruction;)V

    return-void
.end method


# virtual methods
.method public addReferencingLabel(Ljava/lang/Object;)V
    .locals 1

    if-eq p1, p0, :cond_0

    .line 258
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

    .line 398
    invoke-direct {p0, p1}, Lcom/reandroid/dex/ins/Ins;->appendReferenceLabels(Lcom/reandroid/dex/smali/SmaliWriter;)V

    .line 399
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliWriter;->newLine()V

    .line 400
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

    .line 403
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/Ins;->getOpcode()Lcom/reandroid/dex/ins/Opcode;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/ins/Opcode;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Lcom/reandroid/dex/smali/SmaliWriter;->append(Ljava/lang/CharSequence;)Lcom/reandroid/dex/smali/SmaliWriter;

    const/16 p0, 0x20

    .line 404
    invoke-virtual {p1, p0}, Lcom/reandroid/dex/smali/SmaliWriter;->append(C)Lcom/reandroid/dex/smali/SmaliWriter;

    return-void
.end method

.method public clearReferenceLabels()V
    .locals 1

    .line 286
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

    .line 134
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/Ins;->getInstructionList()Lcom/reandroid/dex/data/InstructionList;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 138
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/Ins;->getIndex()I

    move-result p0

    add-int/lit8 p0, p0, 0x1

    invoke-virtual {v0, p0, p1}, Lcom/reandroid/dex/data/InstructionList;->createAt(ILcom/reandroid/dex/ins/Opcode;)Lcom/reandroid/dex/ins/Ins;

    move-result-object p0

    return-object p0

    .line 136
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

    .line 141
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/Ins;->getInstructionList()Lcom/reandroid/dex/data/InstructionList;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 145
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/Ins;->getIndex()I

    move-result p0

    add-int/lit8 p0, p0, 0x1

    invoke-virtual {v0, p1, p0, p2}, Lcom/reandroid/dex/data/InstructionList;->createAt(ZILcom/reandroid/dex/ins/Opcode;)Lcom/reandroid/dex/ins/Ins;

    move-result-object p0

    return-object p0

    .line 143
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

    .line 148
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/Ins;->getInstructionList()Lcom/reandroid/dex/data/InstructionList;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 152
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/Ins;->getIndex()I

    move-result p0

    invoke-virtual {v0, p1, p0, p2}, Lcom/reandroid/dex/data/InstructionList;->createAt(ZILcom/reandroid/dex/ins/Opcode;)Lcom/reandroid/dex/ins/Ins;

    move-result-object p0

    return-object p0

    .line 150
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

    .line 206
    iget-object v0, p0, Lcom/reandroid/dex/ins/Ins;->targetInstruction:Lcom/reandroid/dex/program/Instruction;

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    .line 208
    invoke-virtual {p0, v0}, Lcom/reandroid/dex/ins/Ins;->setTargetInstruction(Lcom/reandroid/dex/program/Instruction;)V

    .line 210
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/Ins;->clearReferenceLabels()V

    return-void
.end method

.method public edit()Lcom/reandroid/dex/ins/Ins;
    .locals 2

    .line 74
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/Ins;->getMethodDef()Lcom/reandroid/dex/data/MethodDef;

    move-result-object v0

    .line 75
    invoke-virtual {v0}, Lcom/reandroid/dex/data/MethodDef;->getInstructionList()Lcom/reandroid/dex/data/InstructionList;

    move-result-object v1

    .line 76
    invoke-virtual {v0}, Lcom/reandroid/dex/data/MethodDef;->edit()V

    .line 77
    invoke-virtual {v0}, Lcom/reandroid/dex/data/MethodDef;->getInstructionList()Lcom/reandroid/dex/data/InstructionList;

    move-result-object v0

    if-eq v1, v0, :cond_0

    .line 79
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

    .line 341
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

    .line 184
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/Ins;->getInsBlockList()Lcom/reandroid/dex/ins/InsBlockList;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 186
    invoke-virtual {v0, p0}, Lcom/reandroid/dex/ins/InsBlockList;->addressOf(Lcom/reandroid/dex/ins/Ins;)I

    move-result p0

    return p0

    :cond_0
    const/4 p0, -0x1

    return p0
.end method

.method public getCodeUnits()I
    .locals 0

    .line 178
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

    .line 270
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/Ins;->getInstructionList()Lcom/reandroid/dex/data/InstructionList;

    move-result-object v0

    if-nez v0, :cond_0

    .line 272
    invoke-static {}, Lcom/reandroid/utils/collection/EmptyIterator;->of()Lcom/reandroid/utils/collection/EmptyIterator;

    move-result-object p0

    return-object p0

    .line 274
    :cond_0
    invoke-virtual {v0}, Lcom/reandroid/dex/data/InstructionList;->linkReferenceLabels()V

    .line 275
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

    .line 278
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/Ins;->getInstructionList()Lcom/reandroid/dex/data/InstructionList;

    move-result-object v0

    if-nez v0, :cond_0

    .line 280
    invoke-static {}, Lcom/reandroid/utils/collection/EmptyIterator;->of()Lcom/reandroid/utils/collection/EmptyIterator;

    move-result-object p0

    return-object p0

    .line 282
    :cond_0
    invoke-virtual {v0}, Lcom/reandroid/dex/data/InstructionList;->linkReferenceLabels()V

    .line 283
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/ins/Ins;->getReferencingLabels(Ljava/lang/Class;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method getInsBlockList()Lcom/reandroid/dex/ins/InsBlockList;
    .locals 1

    .line 84
    const-class v0, Lcom/reandroid/dex/ins/InsBlockList;

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/ins/Ins;->getParentInstance(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/ins/InsBlockList;

    return-object p0
.end method

.method public getInstructionList()Lcom/reandroid/dex/data/InstructionList;
    .locals 1

    .line 87
    const-class v0, Lcom/reandroid/dex/data/InstructionList;

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/ins/Ins;->getParentInstance(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/data/InstructionList;

    return-object p0
.end method

.method public getLabelType()Lcom/reandroid/dex/program/InstructionLabelType;
    .locals 0

    .line 171
    sget-object p0, Lcom/reandroid/dex/program/InstructionLabelType;->INSTRUCTION:Lcom/reandroid/dex/program/InstructionLabelType;

    return-object p0
.end method

.method public getMethodDef()Lcom/reandroid/dex/data/MethodDef;
    .locals 0

    .line 60
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/Ins;->getInstructionList()Lcom/reandroid/dex/data/InstructionList;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 62
    invoke-virtual {p0}, Lcom/reandroid/dex/data/InstructionList;->getMethodDef()Lcom/reandroid/dex/data/MethodDef;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public getMethodKey()Lcom/reandroid/dex/key/MethodKey;
    .locals 0

    .line 67
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/Ins;->getMethodDef()Lcom/reandroid/dex/data/MethodDef;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 69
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

    .line 168
    iget-object p0, p0, Lcom/reandroid/dex/ins/Ins;->opcode:Lcom/reandroid/dex/ins/Opcode;

    return-object p0
.end method

.method public bridge synthetic getOpcode()Lcom/reandroid/dex/program/InstructionOpcode;
    .locals 0

    .line 45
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

    .line 191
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

    .line 262
    iget-object v0, p0, Lcom/reandroid/dex/ins/Ins;->referencingLabelList:Ljava/lang/Object;

    sget-object v1, Lcom/reandroid/dex/program/InstructionLabel;->LABEL_COMPARATOR:Ljava/util/Comparator;

    invoke-static {v0, v1}, Lcom/reandroid/utils/ObjectsStore;->sort(Ljava/lang/Object;Ljava/util/Comparator;)V

    .line 263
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

    .line 266
    iget-object v0, p0, Lcom/reandroid/dex/ins/Ins;->referencingLabelList:Ljava/lang/Object;

    sget-object v1, Lcom/reandroid/dex/program/InstructionLabel;->LABEL_COMPARATOR:Ljava/util/Comparator;

    invoke-static {v0, v1}, Lcom/reandroid/utils/ObjectsStore;->sort(Ljava/lang/Object;Ljava/util/Comparator;)V

    .line 267
    iget-object p0, p0, Lcom/reandroid/dex/ins/Ins;->referencingLabelList:Ljava/lang/Object;

    invoke-static {p0, p1}, Lcom/reandroid/utils/ObjectsStore;->iterator(Ljava/lang/Object;Ljava/lang/Class;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public getRegisterFormat()Lcom/reandroid/dex/common/RegisterFormat;
    .locals 0

    .line 174
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/Ins;->getOpcode()Lcom/reandroid/dex/ins/Opcode;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/ins/Opcode;->getRegisterFormat()Lcom/reandroid/dex/common/RegisterFormat;

    move-result-object p0

    return-object p0
.end method

.method public getTargetInstruction()Lcom/reandroid/dex/program/Instruction;
    .locals 1

    .line 213
    invoke-direct {p0}, Lcom/reandroid/dex/ins/Ins;->ensureTargetNotRemoved()Lcom/reandroid/dex/program/Instruction;

    move-result-object v0

    if-nez v0, :cond_0

    .line 215
    invoke-direct {p0}, Lcom/reandroid/dex/ins/Ins;->findTargetIns()Lcom/reandroid/dex/ins/Ins;

    move-result-object v0

    .line 216
    invoke-virtual {p0, v0}, Lcom/reandroid/dex/ins/Ins;->setTargetInstruction(Lcom/reandroid/dex/program/Instruction;)V

    .line 217
    iget-object p0, p0, Lcom/reandroid/dex/ins/Ins;->targetInstruction:Lcom/reandroid/dex/program/Instruction;

    return-object p0

    :cond_0
    return-object v0
.end method

.method public hasReferenceLabels()Z
    .locals 0

    .line 292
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

    .line 163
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

    .line 335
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

    .line 197
    iget-object v0, p0, Lcom/reandroid/dex/ins/Ins;->targetInstruction:Lcom/reandroid/dex/program/Instruction;

    if-nez v0, :cond_0

    .line 199
    invoke-direct {p0}, Lcom/reandroid/dex/ins/Ins;->findTargetIns()Lcom/reandroid/dex/ins/Ins;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/ins/Ins;->setTargetInstruction(Lcom/reandroid/dex/program/Instruction;)V

    .line 201
    :cond_0
    instance-of v0, p0, Lcom/reandroid/dex/program/InstructionLabel;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/reandroid/dex/ins/Ins;->targetInstruction:Lcom/reandroid/dex/program/Instruction;

    if-nez v0, :cond_1

    .line 202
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

    .line 338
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

    .line 155
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/Ins;->getInstructionList()Lcom/reandroid/dex/data/InstructionList;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 159
    invoke-virtual {v0, p0, p1}, Lcom/reandroid/dex/data/InstructionList;->moveTo(Lcom/reandroid/dex/ins/Ins;I)V

    return-void

    .line 157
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

    .line 409
    sget-object p0, Lcom/reandroid/dex/program/ProgramType;->DEX:Lcom/reandroid/dex/program/ProgramType;

    return-object p0
.end method

.method public removeReferenceLabels(Lcom/reandroid/dex/program/InstructionLabel;)V
    .locals 1

    .line 289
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

    .line 126
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/Ins;->getInstructionList()Lcom/reandroid/dex/data/InstructionList;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 131
    invoke-virtual {v0, p0, p1}, Lcom/reandroid/dex/data/InstructionList;->replace(Lcom/reandroid/dex/ins/Ins;Lcom/reandroid/dex/ins/Opcode;)Lcom/reandroid/dex/ins/Ins;

    move-result-object p0

    return-object p0

    .line 128
    :cond_0
    new-instance p0, Lcom/reandroid/dex/base/DexException;

    const-class p1, Lcom/reandroid/dex/data/InstructionList;

    .line 129
    const-string p1, "Missing parent InstructionList"

    invoke-direct {p0, p1}, Lcom/reandroid/dex/base/DexException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public replace(Lcom/reandroid/dex/ins/Ins;)V
    .locals 1

    if-eqz p1, :cond_0

    if-eq p1, p0, :cond_0

    .line 119
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/Ins;->getInstructionList()Lcom/reandroid/dex/data/InstructionList;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 123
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

    .line 226
    iget-object v0, p0, Lcom/reandroid/dex/ins/Ins;->targetInstruction:Lcom/reandroid/dex/program/Instruction;

    if-eq p1, v0, :cond_0

    .line 227
    iput-object p1, p0, Lcom/reandroid/dex/ins/Ins;->targetInstruction:Lcom/reandroid/dex/program/Instruction;

    if-eqz p1, :cond_0

    .line 229
    move-object v0, p0

    check-cast v0, Lcom/reandroid/dex/program/InstructionLabel;

    invoke-interface {p1}, Lcom/reandroid/dex/program/Instruction;->getAddress()I

    move-result v1

    invoke-interface {v0, v1}, Lcom/reandroid/dex/program/InstructionLabel;->setTargetAddress(I)V

    .line 230
    invoke-interface {p1, p0}, Lcom/reandroid/dex/program/Instruction;->addReferencingLabel(Ljava/lang/Object;)V

    :cond_0
    return-void
.end method

.method public toSmali()Lcom/reandroid/dex/smali/model/SmaliInstruction;
    .locals 1

    .line 345
    new-instance v0, Lcom/reandroid/dex/smali/model/SmaliCodeSet;

    invoke-direct {v0}, Lcom/reandroid/dex/smali/model/SmaliCodeSet;-><init>()V

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/ins/Ins;->toSmali(Lcom/reandroid/dex/smali/model/SmaliCodeSet;)Lcom/reandroid/dex/smali/model/SmaliInstruction;

    move-result-object p0

    return-object p0
.end method

.method public toSmali(Lcom/reandroid/dex/smali/model/SmaliCodeSet;)Lcom/reandroid/dex/smali/model/SmaliInstruction;
    .locals 1

    .line 348
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/Ins;->getOpcode()Lcom/reandroid/dex/ins/Opcode;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/reandroid/dex/smali/model/SmaliCodeSet;->newInstruction(Lcom/reandroid/dex/ins/Opcode;)Lcom/reandroid/dex/smali/model/SmaliInstruction;

    move-result-object p1

    .line 349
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

    .line 370
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/model/SmaliInstruction;->getCodeSet()Lcom/reandroid/dex/smali/model/SmaliCodeSet;

    move-result-object v0

    .line 371
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/Ins;->getReferencingLabels()Ljava/util/Iterator;

    move-result-object p0

    const-class v1, Lcom/reandroid/dex/program/InstructionLabel;

    new-instance v2, Lcom/reandroid/dex/ins/Ins$$ExternalSyntheticLambda0;

    invoke-direct {v2}, Lcom/reandroid/dex/ins/Ins$$ExternalSyntheticLambda0;-><init>()V

    invoke-static {p0, v1, v2}, Lcom/reandroid/utils/collection/InstanceIterator;->of(Ljava/util/Iterator;Ljava/lang/Class;Ljava/util/function/Predicate;)Ljava/util/Iterator;

    move-result-object p0

    .line 375
    invoke-virtual {v0, p1}, Lcom/reandroid/dex/smali/model/SmaliCodeSet;->indexOf(Lcom/reandroid/dex/smali/model/Smali;)I

    move-result p1

    const/4 v1, 0x0

    .line 376
    :cond_0
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    .line 377
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/reandroid/dex/program/InstructionLabel;

    .line 378
    invoke-interface {v2, v1}, Lcom/reandroid/dex/program/InstructionLabel;->equalsLabel(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_0

    .line 381
    new-instance v1, Lcom/reandroid/dex/smali/model/SmaliLabel;

    invoke-direct {v1}, Lcom/reandroid/dex/smali/model/SmaliLabel;-><init>()V

    .line 382
    invoke-virtual {v0, p1, v1}, Lcom/reandroid/dex/smali/model/SmaliCodeSet;->add(ILcom/reandroid/dex/smali/model/Smali;)V

    .line 383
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

    .line 418
    new-instance v0, Ljava/io/StringWriter;

    invoke-direct {v0}, Ljava/io/StringWriter;-><init>()V

    .line 419
    new-instance v1, Lcom/reandroid/dex/smali/SmaliWriter;

    invoke-direct {v1, v0}, Lcom/reandroid/dex/smali/SmaliWriter;-><init>(Ljava/io/Writer;)V

    .line 421
    :try_start_0
    invoke-virtual {p0, v1}, Lcom/reandroid/dex/ins/Ins;->appendCode(Lcom/reandroid/dex/smali/SmaliWriter;)V

    .line 422
    invoke-virtual {v1}, Lcom/reandroid/dex/smali/SmaliWriter;->close()V

    .line 423
    invoke-virtual {v0}, Ljava/io/StringWriter;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    :catchall_0
    move-exception p0

    .line 425
    invoke-virtual {p0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public transferReferenceLabelsTo(Lcom/reandroid/dex/ins/Ins;)V
    .locals 3

    .line 100
    iget-object v0, p1, Lcom/reandroid/dex/ins/Ins;->referencingLabelList:Ljava/lang/Object;

    .line 101
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/Ins;->getReferencingLabels()Ljava/util/Iterator;

    move-result-object v1

    .line 100
    invoke-static {v0, v1}, Lcom/reandroid/utils/ObjectsStore;->addAll(Ljava/lang/Object;Ljava/util/Iterator;)Ljava/lang/Object;

    move-result-object v0

    iput-object v0, p1, Lcom/reandroid/dex/ins/Ins;->referencingLabelList:Ljava/lang/Object;

    .line 103
    invoke-virtual {p1}, Lcom/reandroid/dex/ins/Ins;->getReferencingLabels()Ljava/util/Iterator;

    move-result-object v0

    .line 104
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 105
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/reandroid/dex/program/InstructionLabel;

    const/4 v2, 0x0

    .line 106
    invoke-interface {v1, v2}, Lcom/reandroid/dex/program/InstructionLabel;->setTargetInstruction(Lcom/reandroid/dex/program/Instruction;)V

    .line 107
    invoke-interface {v1, p1}, Lcom/reandroid/dex/program/InstructionLabel;->setTargetInstruction(Lcom/reandroid/dex/program/Instruction;)V

    goto :goto_0

    .line 109
    :cond_0
    iget-object v0, p0, Lcom/reandroid/dex/ins/Ins;->targetInstruction:Lcom/reandroid/dex/program/Instruction;

    if-eqz v0, :cond_1

    .line 110
    instance-of v1, p1, Lcom/reandroid/dex/program/InstructionLabel;

    if-eqz v1, :cond_1

    .line 111
    invoke-virtual {p1, v0}, Lcom/reandroid/dex/ins/Ins;->setTargetInstruction(Lcom/reandroid/dex/program/Instruction;)V

    .line 113
    :cond_1
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/Ins;->clearReferenceLabels()V

    return-void
.end method

.method public updateTargetAddress()V
    .locals 3

    .line 91
    instance-of v0, p0, Lcom/reandroid/dex/program/InstructionLabel;

    if-eqz v0, :cond_1

    .line 92
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/Ins;->getTargetInstruction()Lcom/reandroid/dex/program/Instruction;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 96
    check-cast p0, Lcom/reandroid/dex/program/InstructionLabel;

    invoke-interface {v0}, Lcom/reandroid/dex/program/Instruction;->getAddress()I

    move-result v0

    invoke-interface {p0, v0}, Lcom/reandroid/dex/program/InstructionLabel;->setTargetAddress(I)V

    return-void

    .line 94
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

    .line 332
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

    .line 391
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/Ins;->getOpcode()Lcom/reandroid/dex/ins/Opcode;

    move-result-object v0

    invoke-virtual {p1}, Lcom/reandroid/dex/smali/model/SmaliInstruction;->getOpcode()Lcom/reandroid/dex/ins/Opcode;

    move-result-object v1

    if-ne v0, v1, :cond_0

    return-void

    .line 392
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

    .line 393
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/model/SmaliInstruction;->getOpcode()Lcom/reandroid/dex/ins/Opcode;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Lcom/reandroid/dex/base/DexException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
