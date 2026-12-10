.class public Lcom/reandroid/dex/smali/model/SmaliInstruction;
.super Lcom/reandroid/dex/smali/model/SmaliCode;
.source "SmaliInstruction.java"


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

    .line 40
    invoke-direct {p0}, Lcom/reandroid/dex/smali/model/SmaliCode;-><init>()V

    .line 41
    sget-object v0, Lcom/reandroid/dex/ins/Opcode;->NOP:Lcom/reandroid/dex/ins/Opcode;

    iput-object v0, p0, Lcom/reandroid/dex/smali/model/SmaliInstruction;->opcode:Lcom/reandroid/dex/ins/Opcode;

    .line 42
    sget-object v0, Lcom/reandroid/dex/smali/model/SmaliRegisterSet;->NO_REGISTER_SET:Lcom/reandroid/dex/smali/model/SmaliRegisterSet;

    iput-object v0, p0, Lcom/reandroid/dex/smali/model/SmaliInstruction;->registerSet:Lcom/reandroid/dex/smali/model/SmaliRegisterSet;

    .line 43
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

    .line 46
    invoke-direct {p0}, Lcom/reandroid/dex/smali/model/SmaliCode;-><init>()V

    .line 48
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 50
    iput-object p1, p0, Lcom/reandroid/dex/smali/model/SmaliInstruction;->opcode:Lcom/reandroid/dex/ins/Opcode;

    .line 51
    invoke-direct {p0, p1}, Lcom/reandroid/dex/smali/model/SmaliInstruction;->initRegisterSet(Lcom/reandroid/dex/ins/Opcode;)V

    .line 53
    :try_start_0
    invoke-direct {p0, p1}, Lcom/reandroid/dex/smali/model/SmaliInstruction;->initOperand(Lcom/reandroid/dex/ins/Opcode;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p0

    .line 56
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

    .line 189
    invoke-virtual {p1}, Lcom/reandroid/dex/ins/Opcode;->getOperandType()Lcom/reandroid/dex/common/OperandType;

    move-result-object v0

    .line 191
    sget-object v1, Lcom/reandroid/dex/common/OperandType;->NONE:Lcom/reandroid/dex/common/OperandType;

    if-ne v0, v1, :cond_0

    .line 192
    sget-object p1, Lcom/reandroid/dex/smali/model/SmaliInstructionOperand;->NO_OPERAND:Lcom/reandroid/dex/smali/model/SmaliInstructionOperand;

    goto :goto_0

    .line 193
    :cond_0
    sget-object v1, Lcom/reandroid/dex/common/OperandType;->HEX:Lcom/reandroid/dex/common/OperandType;

    if-ne v0, v1, :cond_1

    .line 194
    new-instance p1, Lcom/reandroid/dex/smali/model/SmaliInstructionOperand$SmaliHexOperand;

    invoke-direct {p1}, Lcom/reandroid/dex/smali/model/SmaliInstructionOperand$SmaliHexOperand;-><init>()V

    goto :goto_0

    .line 195
    :cond_1
    invoke-virtual {v0}, Lcom/reandroid/dex/common/OperandType;->hasSectionId2()Z

    move-result v1

    if-eqz v1, :cond_2

    .line 196
    new-instance p1, Lcom/reandroid/dex/smali/model/SmaliInstructionOperand$SmaliDualKeyOperand;

    invoke-direct {p1, v0}, Lcom/reandroid/dex/smali/model/SmaliInstructionOperand$SmaliDualKeyOperand;-><init>(Lcom/reandroid/dex/common/OperandType;)V

    goto :goto_0

    .line 197
    :cond_2
    invoke-virtual {v0}, Lcom/reandroid/dex/common/OperandType;->hasSectionId()Z

    move-result v1

    if-eqz v1, :cond_3

    .line 198
    new-instance p1, Lcom/reandroid/dex/smali/model/SmaliInstructionOperand$SmaliKeyOperand;

    invoke-direct {p1, v0}, Lcom/reandroid/dex/smali/model/SmaliInstructionOperand$SmaliKeyOperand;-><init>(Lcom/reandroid/dex/common/OperandType;)V

    goto :goto_0

    .line 199
    :cond_3
    sget-object v1, Lcom/reandroid/dex/common/OperandType;->LABEL:Lcom/reandroid/dex/common/OperandType;

    if-ne v0, v1, :cond_4

    .line 200
    new-instance p1, Lcom/reandroid/dex/smali/model/SmaliInstructionOperand$SmaliLabelOperand;

    invoke-direct {p1}, Lcom/reandroid/dex/smali/model/SmaliInstructionOperand$SmaliLabelOperand;-><init>()V

    goto :goto_0

    .line 201
    :cond_4
    sget-object v1, Lcom/reandroid/dex/common/OperandType;->DECIMAL:Lcom/reandroid/dex/common/OperandType;

    if-ne v0, v1, :cond_5

    .line 202
    new-instance p1, Lcom/reandroid/dex/smali/model/SmaliInstructionOperand$SmaliDecimalOperand;

    invoke-direct {p1}, Lcom/reandroid/dex/smali/model/SmaliInstructionOperand$SmaliDecimalOperand;-><init>()V

    .line 207
    :goto_0
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/smali/model/SmaliInstruction;->setOperand(Lcom/reandroid/dex/smali/model/SmaliInstructionOperand;)V

    return-void

    .line 204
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

    .line 179
    invoke-virtual {p1}, Lcom/reandroid/dex/ins/Opcode;->getRegisterFormat()Lcom/reandroid/dex/common/RegisterFormat;

    move-result-object p1

    .line 181
    sget-object v0, Lcom/reandroid/dex/common/RegisterFormat;->NONE:Lcom/reandroid/dex/common/RegisterFormat;

    if-ne p1, v0, :cond_0

    .line 182
    sget-object p1, Lcom/reandroid/dex/smali/model/SmaliRegisterSet;->NO_REGISTER_SET:Lcom/reandroid/dex/smali/model/SmaliRegisterSet;

    goto :goto_0

    .line 184
    :cond_0
    new-instance v0, Lcom/reandroid/dex/smali/model/SmaliRegisterSet;

    invoke-direct {v0, p1}, Lcom/reandroid/dex/smali/model/SmaliRegisterSet;-><init>(Lcom/reandroid/dex/common/RegisterFormat;)V

    move-object p1, v0

    .line 186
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

    .line 245
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliReader;->skipWhitespaces()Z

    const/4 v0, 0x1

    .line 246
    invoke-static {p1, v0}, Lcom/reandroid/dex/ins/Opcode;->parseSmali(Lcom/reandroid/dex/smali/SmaliReader;Z)Lcom/reandroid/dex/ins/Opcode;

    move-result-object v0

    .line 247
    invoke-virtual {p0, v0}, Lcom/reandroid/dex/smali/model/SmaliInstruction;->initializeOpcode(Lcom/reandroid/dex/ins/Opcode;)V

    .line 248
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

    .line 212
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliInstruction;->getOpcode()Lcom/reandroid/dex/ins/Opcode;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    .line 216
    :cond_0
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliWriter;->newLine()V

    .line 217
    invoke-virtual {v0, p1}, Lcom/reandroid/dex/ins/Opcode;->append(Lcom/reandroid/dex/smali/SmaliWriter;)V

    .line 218
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliInstruction;->getRegisterSet()Lcom/reandroid/dex/smali/model/SmaliRegisterSet;

    move-result-object v1

    if-eqz v1, :cond_1

    .line 220
    invoke-virtual {v1, p1}, Lcom/reandroid/dex/smali/model/SmaliRegisterSet;->append(Lcom/reandroid/dex/smali/SmaliWriter;)V

    .line 222
    :cond_1
    invoke-virtual {v0}, Lcom/reandroid/dex/ins/Opcode;->getRegisterFormat()Lcom/reandroid/dex/common/RegisterFormat;

    move-result-object v1

    sget-object v2, Lcom/reandroid/dex/common/RegisterFormat;->NONE:Lcom/reandroid/dex/common/RegisterFormat;

    if-eq v1, v2, :cond_2

    .line 223
    invoke-virtual {v0}, Lcom/reandroid/dex/ins/Opcode;->getOperandType()Lcom/reandroid/dex/common/OperandType;

    move-result-object v0

    sget-object v1, Lcom/reandroid/dex/common/OperandType;->NONE:Lcom/reandroid/dex/common/OperandType;

    if-eq v0, v1, :cond_2

    .line 224
    const-string v0, ", "

    invoke-virtual {p1, v0}, Lcom/reandroid/dex/smali/SmaliWriter;->append(Ljava/lang/CharSequence;)Lcom/reandroid/dex/smali/SmaliWriter;

    .line 226
    :cond_2
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliInstruction;->getOperand()Lcom/reandroid/dex/smali/model/SmaliInstructionOperand;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/smali/model/SmaliInstructionOperand;->append(Lcom/reandroid/dex/smali/SmaliWriter;)V

    return-void
.end method

.method public getAddress()I
    .locals 0

    .line 90
    iget p0, p0, Lcom/reandroid/dex/smali/model/SmaliInstruction;->address:I

    return p0
.end method

.method public getCodeUnits()I
    .locals 0

    .line 97
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliInstruction;->getOpcode()Lcom/reandroid/dex/ins/Opcode;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/ins/Opcode;->size()I

    move-result p0

    div-int/lit8 p0, p0, 0x2

    return p0
.end method

.method public getDataAsLong()J
    .locals 2

    .line 80
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliInstruction;->getOperand()Lcom/reandroid/dex/smali/model/SmaliInstructionOperand;

    move-result-object v0

    .line 81
    instance-of v1, v0, Lcom/reandroid/dex/smali/model/SmaliInstructionOperand$SmaliHexOperand;

    if-eqz v1, :cond_0

    .line 82
    invoke-virtual {v0}, Lcom/reandroid/dex/smali/model/SmaliInstructionOperand;->getValueAsLong()J

    move-result-wide v0

    return-wide v0

    .line 84
    :cond_0
    instance-of v1, v0, Lcom/reandroid/dex/smali/model/SmaliInstructionOperand$SmaliLabelOperand;

    if-eqz v1, :cond_1

    .line 85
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

    .line 61
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliInstruction;->getOperand()Lcom/reandroid/dex/smali/model/SmaliInstructionOperand;

    move-result-object p0

    .line 62
    instance-of v0, p0, Lcom/reandroid/dex/smali/model/SmaliInstructionOperand$SmaliKeyOperand;

    if-eqz v0, :cond_0

    .line 63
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

    .line 68
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliInstruction;->getOperand()Lcom/reandroid/dex/smali/model/SmaliInstructionOperand;

    move-result-object p0

    .line 69
    instance-of v0, p0, Lcom/reandroid/dex/smali/model/SmaliInstructionOperand$SmaliDualKeyOperand;

    if-eqz v0, :cond_0

    .line 70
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

    .line 164
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliInstruction;->getKey()Lcom/reandroid/dex/key/Key;

    move-result-object p0

    .line 165
    instance-of v0, p0, Lcom/reandroid/dex/key/MethodKey;

    if-eqz v0, :cond_0

    .line 166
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

    .line 155
    iget-object p0, p0, Lcom/reandroid/dex/smali/model/SmaliInstruction;->opcode:Lcom/reandroid/dex/ins/Opcode;

    return-object p0
.end method

.method public getOperand()Lcom/reandroid/dex/smali/model/SmaliInstructionOperand;
    .locals 0

    .line 134
    iget-object p0, p0, Lcom/reandroid/dex/smali/model/SmaliInstruction;->operand:Lcom/reandroid/dex/smali/model/SmaliInstructionOperand;

    return-object p0
.end method

.method public getOperandType()Lcom/reandroid/dex/common/OperandType;
    .locals 0

    .line 143
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliInstruction;->getOperand()Lcom/reandroid/dex/smali/model/SmaliInstructionOperand;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliInstructionOperand;->getOperandType()Lcom/reandroid/dex/common/OperandType;

    move-result-object p0

    return-object p0
.end method

.method public getParentClass()Lcom/reandroid/dex/smali/model/SmaliClass;
    .locals 1

    .line 161
    const-class v0, Lcom/reandroid/dex/smali/model/SmaliClass;

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/smali/model/SmaliInstruction;->getParentInstance(Ljava/lang/Class;)Lcom/reandroid/dex/smali/model/Smali;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/smali/model/SmaliClass;

    return-object p0
.end method

.method public getParentMethod()Lcom/reandroid/dex/smali/model/SmaliMethod;
    .locals 1

    .line 158
    const-class v0, Lcom/reandroid/dex/smali/model/SmaliMethod;

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/smali/model/SmaliInstruction;->getParentInstance(Ljava/lang/Class;)Lcom/reandroid/dex/smali/model/Smali;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/smali/model/SmaliMethod;

    return-object p0
.end method

.method public getRegister()Lcom/reandroid/dex/common/Register;
    .locals 1

    const/4 v0, 0x0

    .line 100
    invoke-virtual {p0, v0}, Lcom/reandroid/dex/smali/model/SmaliInstruction;->getRegister(I)Lcom/reandroid/dex/common/Register;

    move-result-object p0

    return-object p0
.end method

.method public getRegister(I)Lcom/reandroid/dex/common/Register;
    .locals 0

    .line 103
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliInstruction;->getRegisterSet()Lcom/reandroid/dex/smali/model/SmaliRegisterSet;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/smali/model/SmaliRegisterSet;->getRegister(I)Lcom/reandroid/dex/common/Register;

    move-result-object p0

    return-object p0
.end method

.method public getRegisterFormat()Lcom/reandroid/dex/common/RegisterFormat;
    .locals 0

    .line 131
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliInstruction;->getOpcode()Lcom/reandroid/dex/ins/Opcode;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/ins/Opcode;->getRegisterFormat()Lcom/reandroid/dex/common/RegisterFormat;

    move-result-object p0

    return-object p0
.end method

.method public getRegisterSet()Lcom/reandroid/dex/smali/model/SmaliRegisterSet;
    .locals 0

    .line 122
    iget-object p0, p0, Lcom/reandroid/dex/smali/model/SmaliInstruction;->registerSet:Lcom/reandroid/dex/smali/model/SmaliRegisterSet;

    return-object p0
.end method

.method public getRegistersCount()I
    .locals 0

    .line 106
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliInstruction;->getRegisterSet()Lcom/reandroid/dex/smali/model/SmaliRegisterSet;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliRegisterSet;->size()I

    move-result p0

    return p0
.end method

.method public getRegistersTable()Lcom/reandroid/dex/common/RegistersTable;
    .locals 0

    .line 109
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliInstruction;->getRegisterSet()Lcom/reandroid/dex/smali/model/SmaliRegisterSet;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 111
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliRegisterSet;->getRegistersTable()Lcom/reandroid/dex/common/RegistersTable;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public hasLabelOperand(Lcom/reandroid/dex/smali/model/SmaliLabel;)Z
    .locals 1

    .line 146
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliInstruction;->getOperand()Lcom/reandroid/dex/smali/model/SmaliInstructionOperand;

    move-result-object p0

    .line 147
    instance-of v0, p0, Lcom/reandroid/dex/smali/model/SmaliInstructionOperand$SmaliLabelOperand;

    if-nez v0, :cond_0

    const/4 p0, 0x0

    return p0

    .line 150
    :cond_0
    check-cast p0, Lcom/reandroid/dex/smali/model/SmaliInstructionOperand$SmaliLabelOperand;

    .line 151
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliInstructionOperand$SmaliLabelOperand;->getLabel()Lcom/reandroid/dex/smali/model/SmaliLabel;

    move-result-object p0

    invoke-virtual {p1, p0}, Lcom/reandroid/dex/smali/model/SmaliLabel;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public hasNumberData()Z
    .locals 1

    .line 75
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliInstruction;->getOperand()Lcom/reandroid/dex/smali/model/SmaliInstructionOperand;

    move-result-object p0

    .line 76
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

    .line 171
    iput-object p1, p0, Lcom/reandroid/dex/smali/model/SmaliInstruction;->opcode:Lcom/reandroid/dex/ins/Opcode;

    .line 172
    invoke-direct {p0, p1}, Lcom/reandroid/dex/smali/model/SmaliInstruction;->initRegisterSet(Lcom/reandroid/dex/ins/Opcode;)V

    .line 173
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

    .line 231
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliReader;->skipWhitespacesOrComment()Z

    .line 232
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliReader;->getCurrentOrigin()Lcom/reandroid/common/Origin;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/smali/model/SmaliInstruction;->setOrigin(Lcom/reandroid/common/Origin;)V

    .line 233
    invoke-direct {p0, p1}, Lcom/reandroid/dex/smali/model/SmaliInstruction;->parseOpcode(Lcom/reandroid/dex/smali/SmaliReader;)Lcom/reandroid/dex/ins/Opcode;

    move-result-object v0

    .line 234
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliInstruction;->getRegisterSet()Lcom/reandroid/dex/smali/model/SmaliRegisterSet;

    move-result-object v1

    invoke-virtual {v1, p1}, Lcom/reandroid/dex/smali/model/SmaliRegisterSet;->parse(Lcom/reandroid/dex/smali/SmaliReader;)V

    .line 236
    invoke-virtual {v0}, Lcom/reandroid/dex/ins/Opcode;->getRegisterFormat()Lcom/reandroid/dex/common/RegisterFormat;

    move-result-object v1

    sget-object v2, Lcom/reandroid/dex/common/RegisterFormat;->NONE:Lcom/reandroid/dex/common/RegisterFormat;

    if-eq v1, v2, :cond_0

    .line 237
    invoke-virtual {v0}, Lcom/reandroid/dex/ins/Opcode;->getOperandType()Lcom/reandroid/dex/common/OperandType;

    move-result-object v1

    sget-object v2, Lcom/reandroid/dex/common/OperandType;->NONE:Lcom/reandroid/dex/common/OperandType;

    if-eq v1, v2, :cond_0

    .line 238
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliReader;->skipWhitespacesOrComment()Z

    const/16 v1, 0x2c

    .line 239
    invoke-static {p1, v1}, Lcom/reandroid/dex/smali/SmaliParseException;->expect(Lcom/reandroid/dex/smali/SmaliReader;C)V

    .line 240
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliReader;->skipWhitespacesOrComment()Z

    .line 242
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

    .line 176
    iput-object p1, p0, Lcom/reandroid/dex/smali/model/SmaliInstruction;->opcode:Lcom/reandroid/dex/ins/Opcode;

    return-void
.end method

.method public setAddress(I)V
    .locals 0

    .line 93
    iput p1, p0, Lcom/reandroid/dex/smali/model/SmaliInstruction;->address:I

    return-void
.end method

.method public setOperand(Lcom/reandroid/dex/smali/model/SmaliInstructionOperand;)V
    .locals 0

    .line 137
    iput-object p1, p0, Lcom/reandroid/dex/smali/model/SmaliInstruction;->operand:Lcom/reandroid/dex/smali/model/SmaliInstructionOperand;

    if-eqz p1, :cond_0

    .line 139
    invoke-virtual {p1, p0}, Lcom/reandroid/dex/smali/model/SmaliInstructionOperand;->setParent(Lcom/reandroid/dex/smali/model/Smali;)V

    :cond_0
    return-void
.end method

.method public setRegisterSet(Lcom/reandroid/dex/smali/model/SmaliRegisterSet;)V
    .locals 0

    .line 125
    iput-object p1, p0, Lcom/reandroid/dex/smali/model/SmaliInstruction;->registerSet:Lcom/reandroid/dex/smali/model/SmaliRegisterSet;

    if-eqz p1, :cond_0

    .line 127
    invoke-virtual {p1, p0}, Lcom/reandroid/dex/smali/model/SmaliRegisterSet;->setParent(Lcom/reandroid/dex/smali/model/Smali;)V

    :cond_0
    return-void
.end method

.method public setRegistersTable(Lcom/reandroid/dex/common/RegistersTable;)V
    .locals 0

    .line 116
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliInstruction;->getRegisterSet()Lcom/reandroid/dex/smali/model/SmaliRegisterSet;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 118
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/smali/model/SmaliRegisterSet;->setRegistersTable(Lcom/reandroid/dex/common/RegistersTable;)V

    :cond_0
    return-void
.end method
