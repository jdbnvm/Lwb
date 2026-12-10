.class public Lcom/reandroid/dex/smali/model/SmaliInstruction;
.super Lcom/reandroid/dex/smali/model/SmaliCode;


# instance fields
.field private address:I

.field private opcode:Lcom/reandroid/dex/ins/Opcode;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/ins/Opcode<",
            "*>;"
        }
    .end annotation
.end field

.field private operand:Lcom/reandroid/dex/smali/model/SmaliInstructionOperand;

.field private registerSet:Lcom/reandroid/dex/smali/model/SmaliRegisterSet;


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Lcom/reandroid/dex/smali/model/SmaliCode;-><init>()V

    sget-object v0, Lcom/reandroid/dex/ins/Opcode;->NOP:Lcom/reandroid/dex/ins/Opcode;

    iput-object v0, p0, Lcom/reandroid/dex/smali/model/SmaliInstruction;->opcode:Lcom/reandroid/dex/ins/Opcode;

    sget-object v0, Lcom/reandroid/dex/smali/model/SmaliRegisterSet;->NO_REGISTER_SET:Lcom/reandroid/dex/smali/model/SmaliRegisterSet;

    iput-object v0, p0, Lcom/reandroid/dex/smali/model/SmaliInstruction;->registerSet:Lcom/reandroid/dex/smali/model/SmaliRegisterSet;

    sget-object v0, Lcom/reandroid/dex/smali/model/SmaliInstructionOperand;->NO_OPERAND:Lcom/reandroid/dex/smali/model/SmaliInstructionOperand;

    iput-object v0, p0, Lcom/reandroid/dex/smali/model/SmaliInstruction;->operand:Lcom/reandroid/dex/smali/model/SmaliInstructionOperand;

    return-void
.end method

.method public constructor <init>(Lcom/reandroid/dex/ins/Opcode;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/ins/Opcode<",
            "*>;)V"
        }
    .end annotation

    invoke-direct {p0}, Lcom/reandroid/dex/smali/model/SmaliCode;-><init>()V

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iput-object p1, p0, Lcom/reandroid/dex/smali/model/SmaliInstruction;->opcode:Lcom/reandroid/dex/ins/Opcode;

    invoke-direct {p0, p1}, Lcom/reandroid/dex/smali/model/SmaliInstruction;->initRegisterSet(Lcom/reandroid/dex/ins/Opcode;)V

    :try_start_0
    invoke-direct {p0, p1}, Lcom/reandroid/dex/smali/model/SmaliInstruction;->initOperand(Lcom/reandroid/dex/ins/Opcode;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p0

    new-instance p1, Ljava/lang/RuntimeException;

    invoke-direct {p1, p0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw p1
.end method

.method private initOperand(Lcom/reandroid/dex/ins/Opcode;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/ins/Opcode<",
            "*>;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p1}, Lcom/reandroid/dex/ins/Opcode;->getOperandType()Lcom/reandroid/dex/common/OperandType;

    move-result-object v0

    sget-object v1, Lcom/reandroid/dex/common/OperandType;->NONE:Lcom/reandroid/dex/common/OperandType;

    if-ne v0, v1, :cond_0

    sget-object p1, Lcom/reandroid/dex/smali/model/SmaliInstructionOperand;->NO_OPERAND:Lcom/reandroid/dex/smali/model/SmaliInstructionOperand;

    goto :goto_0

    :cond_0
    sget-object v1, Lcom/reandroid/dex/common/OperandType;->HEX:Lcom/reandroid/dex/common/OperandType;

    if-ne v0, v1, :cond_1

    new-instance p1, Lcom/reandroid/dex/smali/model/SmaliInstructionOperand$SmaliHexOperand;

    invoke-direct {p1}, Lcom/reandroid/dex/smali/model/SmaliInstructionOperand$SmaliHexOperand;-><init>()V

    goto :goto_0

    :cond_1
    invoke-virtual {v0}, Lcom/reandroid/dex/common/OperandType;->hasSectionId2()Z

    move-result v1

    if-eqz v1, :cond_2

    new-instance p1, Lcom/reandroid/dex/smali/model/SmaliInstructionOperand$SmaliDualKeyOperand;

    invoke-direct {p1, v0}, Lcom/reandroid/dex/smali/model/SmaliInstructionOperand$SmaliDualKeyOperand;-><init>(Lcom/reandroid/dex/common/OperandType;)V

    goto :goto_0

    :cond_2
    invoke-virtual {v0}, Lcom/reandroid/dex/common/OperandType;->hasSectionId()Z

    move-result v1

    if-eqz v1, :cond_3

    new-instance p1, Lcom/reandroid/dex/smali/model/SmaliInstructionOperand$SmaliKeyOperand;

    invoke-direct {p1, v0}, Lcom/reandroid/dex/smali/model/SmaliInstructionOperand$SmaliKeyOperand;-><init>(Lcom/reandroid/dex/common/OperandType;)V

    goto :goto_0

    :cond_3
    sget-object v1, Lcom/reandroid/dex/common/OperandType;->LABEL:Lcom/reandroid/dex/common/OperandType;

    if-ne v0, v1, :cond_4

    new-instance p1, Lcom/reandroid/dex/smali/model/SmaliInstructionOperand$SmaliLabelOperand;

    invoke-direct {p1}, Lcom/reandroid/dex/smali/model/SmaliInstructionOperand$SmaliLabelOperand;-><init>()V

    goto :goto_0

    :cond_4
    sget-object v1, Lcom/reandroid/dex/common/OperandType;->DECIMAL:Lcom/reandroid/dex/common/OperandType;

    if-ne v0, v1, :cond_5

    new-instance p1, Lcom/reandroid/dex/smali/model/SmaliInstructionOperand$SmaliDecimalOperand;

    invoke-direct {p1}, Lcom/reandroid/dex/smali/model/SmaliInstructionOperand$SmaliDecimalOperand;-><init>()V

    :goto_0
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/smali/model/SmaliInstruction;->setOperand(Lcom/reandroid/dex/smali/model/SmaliInstructionOperand;)V

    return-void

    :cond_5
    new-instance p0, Ljava/io/IOException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Unknown operand type: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", opcode = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private initRegisterSet(Lcom/reandroid/dex/ins/Opcode;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/ins/Opcode<",
            "*>;)V"
        }
    .end annotation

    invoke-virtual {p1}, Lcom/reandroid/dex/ins/Opcode;->getRegisterFormat()Lcom/reandroid/dex/common/RegisterFormat;

    move-result-object p1

    sget-object v0, Lcom/reandroid/dex/common/RegisterFormat;->NONE:Lcom/reandroid/dex/common/RegisterFormat;

    if-ne p1, v0, :cond_0

    sget-object p1, Lcom/reandroid/dex/smali/model/SmaliRegisterSet;->NO_REGISTER_SET:Lcom/reandroid/dex/smali/model/SmaliRegisterSet;

    goto :goto_0

    :cond_0
    new-instance v0, Lcom/reandroid/dex/smali/model/SmaliRegisterSet;

    invoke-direct {v0, p1}, Lcom/reandroid/dex/smali/model/SmaliRegisterSet;-><init>(Lcom/reandroid/dex/common/RegisterFormat;)V

    move-object p1, v0

    :goto_0
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/smali/model/SmaliInstruction;->setRegisterSet(Lcom/reandroid/dex/smali/model/SmaliRegisterSet;)V

    return-void
.end method

.method private parseOpcode(Lcom/reandroid/dex/smali/SmaliReader;)Lcom/reandroid/dex/ins/Opcode;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/smali/SmaliReader;",
            ")",
            "Lcom/reandroid/dex/ins/Opcode<",
            "*>;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliReader;->skipWhitespaces()Z

    const/4 v0, 0x1

    invoke-static {p1, v0}, Lcom/reandroid/dex/ins/Opcode;->parseSmali(Lcom/reandroid/dex/smali/SmaliReader;Z)Lcom/reandroid/dex/ins/Opcode;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/smali/model/SmaliInstruction;->initializeOpcode(Lcom/reandroid/dex/ins/Opcode;)V

    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliReader;->skipSpaces()Z

    return-object v0
.end method


# virtual methods
.method public append(Lcom/reandroid/dex/smali/SmaliWriter;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliInstruction;->getOpcode()Lcom/reandroid/dex/ins/Opcode;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliWriter;->newLine()V

    invoke-virtual {v0, p1}, Lcom/reandroid/dex/ins/Opcode;->append(Lcom/reandroid/dex/smali/SmaliWriter;)V

    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliInstruction;->getRegisterSet()Lcom/reandroid/dex/smali/model/SmaliRegisterSet;

    move-result-object v1

    if-eqz v1, :cond_1

    invoke-virtual {v1, p1}, Lcom/reandroid/dex/smali/model/SmaliRegisterSet;->append(Lcom/reandroid/dex/smali/SmaliWriter;)V

    :cond_1
    invoke-virtual {v0}, Lcom/reandroid/dex/ins/Opcode;->getRegisterFormat()Lcom/reandroid/dex/common/RegisterFormat;

    move-result-object v1

    sget-object v2, Lcom/reandroid/dex/common/RegisterFormat;->NONE:Lcom/reandroid/dex/common/RegisterFormat;

    if-eq v1, v2, :cond_2

    invoke-virtual {v0}, Lcom/reandroid/dex/ins/Opcode;->getOperandType()Lcom/reandroid/dex/common/OperandType;

    move-result-object v0

    sget-object v1, Lcom/reandroid/dex/common/OperandType;->NONE:Lcom/reandroid/dex/common/OperandType;

    if-eq v0, v1, :cond_2

    const-string v0, ", "

    invoke-virtual {p1, v0}, Lcom/reandroid/dex/smali/SmaliWriter;->append(Ljava/lang/CharSequence;)Lcom/reandroid/dex/smali/SmaliWriter;

    :cond_2
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliInstruction;->getOperand()Lcom/reandroid/dex/smali/model/SmaliInstructionOperand;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/smali/model/SmaliInstructionOperand;->append(Lcom/reandroid/dex/smali/SmaliWriter;)V

    return-void
.end method

.method public getAddress()I
    .locals 0

    iget p0, p0, Lcom/reandroid/dex/smali/model/SmaliInstruction;->address:I

    return p0
.end method

.method public getCodeUnits()I
    .locals 0

    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliInstruction;->getOpcode()Lcom/reandroid/dex/ins/Opcode;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/ins/Opcode;->size()I

    move-result p0

    div-int/lit8 p0, p0, 0x2

    return p0
.end method

.method public getDataAsLong()J
    .locals 2

    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliInstruction;->getOperand()Lcom/reandroid/dex/smali/model/SmaliInstructionOperand;

    move-result-object v0

    instance-of v1, v0, Lcom/reandroid/dex/smali/model/SmaliInstructionOperand$SmaliHexOperand;

    if-eqz v1, :cond_0

    invoke-virtual {v0}, Lcom/reandroid/dex/smali/model/SmaliInstructionOperand;->getValueAsLong()J

    move-result-wide v0

    return-wide v0

    :cond_0
    instance-of v1, v0, Lcom/reandroid/dex/smali/model/SmaliInstructionOperand$SmaliLabelOperand;

    if-eqz v1, :cond_1

    invoke-virtual {v0}, Lcom/reandroid/dex/smali/model/SmaliInstructionOperand;->getValueAsLong()J

    move-result-wide v0

    long-to-int v0, v0

    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliInstruction;->getAddress()I

    move-result p0

    sub-int/2addr v0, p0

    int-to-long v0, v0

    return-wide v0

    :cond_1
    const-wide/16 v0, 0x0

    return-wide v0
.end method

.method public getKey()Lcom/reandroid/dex/key/Key;
    .locals 1

    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliInstruction;->getOperand()Lcom/reandroid/dex/smali/model/SmaliInstructionOperand;

    move-result-object p0

    instance-of v0, p0, Lcom/reandroid/dex/smali/model/SmaliInstructionOperand$SmaliKeyOperand;

    if-eqz v0, :cond_0

    check-cast p0, Lcom/reandroid/dex/smali/model/SmaliInstructionOperand$SmaliKeyOperand;

    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliInstructionOperand$SmaliKeyOperand;->getKey()Lcom/reandroid/dex/key/Key;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public getKey2()Lcom/reandroid/dex/key/Key;
    .locals 1

    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliInstruction;->getOperand()Lcom/reandroid/dex/smali/model/SmaliInstructionOperand;

    move-result-object p0

    instance-of v0, p0, Lcom/reandroid/dex/smali/model/SmaliInstructionOperand$SmaliDualKeyOperand;

    if-eqz v0, :cond_0

    check-cast p0, Lcom/reandroid/dex/smali/model/SmaliInstructionOperand$SmaliDualKeyOperand;

    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliInstructionOperand$SmaliDualKeyOperand;->getKey2()Lcom/reandroid/dex/key/Key;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public getKeyAsMethod()Lcom/reandroid/dex/key/MethodKey;
    .locals 1

    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliInstruction;->getKey()Lcom/reandroid/dex/key/Key;

    move-result-object p0

    instance-of v0, p0, Lcom/reandroid/dex/key/MethodKey;

    if-eqz v0, :cond_0

    check-cast p0, Lcom/reandroid/dex/key/MethodKey;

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

    iget-object p0, p0, Lcom/reandroid/dex/smali/model/SmaliInstruction;->opcode:Lcom/reandroid/dex/ins/Opcode;

    return-object p0
.end method

.method public getOperand()Lcom/reandroid/dex/smali/model/SmaliInstructionOperand;
    .locals 0

    iget-object p0, p0, Lcom/reandroid/dex/smali/model/SmaliInstruction;->operand:Lcom/reandroid/dex/smali/model/SmaliInstructionOperand;

    return-object p0
.end method

.method public getOperandType()Lcom/reandroid/dex/common/OperandType;
    .locals 0

    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliInstruction;->getOperand()Lcom/reandroid/dex/smali/model/SmaliInstructionOperand;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliInstructionOperand;->getOperandType()Lcom/reandroid/dex/common/OperandType;

    move-result-object p0

    return-object p0
.end method

.method public getParentClass()Lcom/reandroid/dex/smali/model/SmaliClass;
    .locals 1

    const-class v0, Lcom/reandroid/dex/smali/model/SmaliClass;

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/smali/model/SmaliInstruction;->getParentInstance(Ljava/lang/Class;)Lcom/reandroid/dex/smali/model/Smali;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/smali/model/SmaliClass;

    return-object p0
.end method

.method public getParentMethod()Lcom/reandroid/dex/smali/model/SmaliMethod;
    .locals 1

    const-class v0, Lcom/reandroid/dex/smali/model/SmaliMethod;

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/smali/model/SmaliInstruction;->getParentInstance(Ljava/lang/Class;)Lcom/reandroid/dex/smali/model/Smali;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/smali/model/SmaliMethod;

    return-object p0
.end method

.method public getRegister()Lcom/reandroid/dex/common/Register;
    .locals 1

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/smali/model/SmaliInstruction;->getRegister(I)Lcom/reandroid/dex/common/Register;

    move-result-object p0

    return-object p0
.end method

.method public getRegister(I)Lcom/reandroid/dex/common/Register;
    .locals 0

    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliInstruction;->getRegisterSet()Lcom/reandroid/dex/smali/model/SmaliRegisterSet;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/smali/model/SmaliRegisterSet;->getRegister(I)Lcom/reandroid/dex/common/Register;

    move-result-object p0

    return-object p0
.end method

.method public getRegisterFormat()Lcom/reandroid/dex/common/RegisterFormat;
    .locals 0

    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliInstruction;->getOpcode()Lcom/reandroid/dex/ins/Opcode;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/ins/Opcode;->getRegisterFormat()Lcom/reandroid/dex/common/RegisterFormat;

    move-result-object p0

    return-object p0
.end method

.method public getRegisterSet()Lcom/reandroid/dex/smali/model/SmaliRegisterSet;
    .locals 0

    iget-object p0, p0, Lcom/reandroid/dex/smali/model/SmaliInstruction;->registerSet:Lcom/reandroid/dex/smali/model/SmaliRegisterSet;

    return-object p0
.end method

.method public getRegistersCount()I
    .locals 0

    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliInstruction;->getRegisterSet()Lcom/reandroid/dex/smali/model/SmaliRegisterSet;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliRegisterSet;->size()I

    move-result p0

    return p0
.end method

.method public getRegistersTable()Lcom/reandroid/dex/common/RegistersTable;
    .locals 0

    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliInstruction;->getRegisterSet()Lcom/reandroid/dex/smali/model/SmaliRegisterSet;

    move-result-object p0

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliRegisterSet;->getRegistersTable()Lcom/reandroid/dex/common/RegistersTable;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public hasLabelOperand(Lcom/reandroid/dex/smali/model/SmaliLabel;)Z
    .locals 1

    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliInstruction;->getOperand()Lcom/reandroid/dex/smali/model/SmaliInstructionOperand;

    move-result-object p0

    instance-of v0, p0, Lcom/reandroid/dex/smali/model/SmaliInstructionOperand$SmaliLabelOperand;

    if-nez v0, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    check-cast p0, Lcom/reandroid/dex/smali/model/SmaliInstructionOperand$SmaliLabelOperand;

    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliInstructionOperand$SmaliLabelOperand;->getLabel()Lcom/reandroid/dex/smali/model/SmaliLabel;

    move-result-object p0

    invoke-virtual {p1, p0}, Lcom/reandroid/dex/smali/model/SmaliLabel;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public hasNumberData()Z
    .locals 1

    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliInstruction;->getOperand()Lcom/reandroid/dex/smali/model/SmaliInstructionOperand;

    move-result-object p0

    instance-of v0, p0, Lcom/reandroid/dex/smali/model/SmaliInstructionOperand$SmaliHexOperand;

    if-nez v0, :cond_0

    instance-of p0, p0, Lcom/reandroid/dex/smali/model/SmaliInstructionOperand$SmaliLabelOperand;

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    const/4 p0, 0x1

    return p0
.end method

.method public initializeOpcode(Lcom/reandroid/dex/ins/Opcode;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/ins/Opcode<",
            "*>;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iput-object p1, p0, Lcom/reandroid/dex/smali/model/SmaliInstruction;->opcode:Lcom/reandroid/dex/ins/Opcode;

    invoke-direct {p0, p1}, Lcom/reandroid/dex/smali/model/SmaliInstruction;->initRegisterSet(Lcom/reandroid/dex/ins/Opcode;)V

    invoke-direct {p0, p1}, Lcom/reandroid/dex/smali/model/SmaliInstruction;->initOperand(Lcom/reandroid/dex/ins/Opcode;)V

    return-void
.end method

.method public parse(Lcom/reandroid/dex/smali/SmaliReader;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliReader;->skipWhitespacesOrComment()Z

    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliReader;->getCurrentOrigin()Lcom/reandroid/common/Origin;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/smali/model/SmaliInstruction;->setOrigin(Lcom/reandroid/common/Origin;)V

    invoke-direct {p0, p1}, Lcom/reandroid/dex/smali/model/SmaliInstruction;->parseOpcode(Lcom/reandroid/dex/smali/SmaliReader;)Lcom/reandroid/dex/ins/Opcode;

    move-result-object v0

    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliInstruction;->getRegisterSet()Lcom/reandroid/dex/smali/model/SmaliRegisterSet;

    move-result-object v1

    invoke-virtual {v1, p1}, Lcom/reandroid/dex/smali/model/SmaliRegisterSet;->parse(Lcom/reandroid/dex/smali/SmaliReader;)V

    invoke-virtual {v0}, Lcom/reandroid/dex/ins/Opcode;->getRegisterFormat()Lcom/reandroid/dex/common/RegisterFormat;

    move-result-object v1

    sget-object v2, Lcom/reandroid/dex/common/RegisterFormat;->NONE:Lcom/reandroid/dex/common/RegisterFormat;

    if-eq v1, v2, :cond_0

    invoke-virtual {v0}, Lcom/reandroid/dex/ins/Opcode;->getOperandType()Lcom/reandroid/dex/common/OperandType;

    move-result-object v1

    sget-object v2, Lcom/reandroid/dex/common/OperandType;->NONE:Lcom/reandroid/dex/common/OperandType;

    if-eq v1, v2, :cond_0

    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliReader;->skipWhitespacesOrComment()Z

    const/16 v1, 0x2c

    invoke-static {p1, v1}, Lcom/reandroid/dex/smali/SmaliParseException;->expect(Lcom/reandroid/dex/smali/SmaliReader;C)V

    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliReader;->skipWhitespacesOrComment()Z

    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliInstruction;->getOperand()Lcom/reandroid/dex/smali/model/SmaliInstructionOperand;

    move-result-object p0

    invoke-virtual {p0, v0, p1}, Lcom/reandroid/dex/smali/model/SmaliInstructionOperand;->parse(Lcom/reandroid/dex/ins/Opcode;Lcom/reandroid/dex/smali/SmaliReader;)V

    return-void
.end method

.method public replaceOpcode(Lcom/reandroid/dex/ins/Opcode;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/ins/Opcode<",
            "*>;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/reandroid/dex/smali/model/SmaliInstruction;->opcode:Lcom/reandroid/dex/ins/Opcode;

    return-void
.end method

.method public setAddress(I)V
    .locals 0

    iput p1, p0, Lcom/reandroid/dex/smali/model/SmaliInstruction;->address:I

    return-void
.end method

.method public setOperand(Lcom/reandroid/dex/smali/model/SmaliInstructionOperand;)V
    .locals 0

    iput-object p1, p0, Lcom/reandroid/dex/smali/model/SmaliInstruction;->operand:Lcom/reandroid/dex/smali/model/SmaliInstructionOperand;

    if-eqz p1, :cond_0

    invoke-virtual {p1, p0}, Lcom/reandroid/dex/smali/model/SmaliInstructionOperand;->setParent(Lcom/reandroid/dex/smali/model/Smali;)V

    :cond_0
    return-void
.end method

.method public setRegisterSet(Lcom/reandroid/dex/smali/model/SmaliRegisterSet;)V
    .locals 0

    iput-object p1, p0, Lcom/reandroid/dex/smali/model/SmaliInstruction;->registerSet:Lcom/reandroid/dex/smali/model/SmaliRegisterSet;

    if-eqz p1, :cond_0

    invoke-virtual {p1, p0}, Lcom/reandroid/dex/smali/model/SmaliRegisterSet;->setParent(Lcom/reandroid/dex/smali/model/Smali;)V

    :cond_0
    return-void
.end method

.method public setRegistersTable(Lcom/reandroid/dex/common/RegistersTable;)V
    .locals 0

    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliInstruction;->getRegisterSet()Lcom/reandroid/dex/smali/model/SmaliRegisterSet;

    move-result-object p0

    if-eqz p0, :cond_0

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/smali/model/SmaliRegisterSet;->setRegistersTable(Lcom/reandroid/dex/common/RegistersTable;)V

    :cond_0
    return-void
.end method
