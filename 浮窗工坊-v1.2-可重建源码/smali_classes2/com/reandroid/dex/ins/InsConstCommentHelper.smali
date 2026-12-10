.class Lcom/reandroid/dex/ins/InsConstCommentHelper;
.super Ljava/lang/Object;
.source "InsConstCommentHelper.java"


# direct methods
.method constructor <init>()V
    .locals 0

    .line 26
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static findDataTypeFromFieldInsLazy(Lcom/reandroid/dex/ins/SizeXIns;)Lcom/reandroid/dex/key/TypeKey;
    .locals 3

    .line 112
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/SizeXIns;->getKey()Lcom/reandroid/dex/key/Key;

    move-result-object v0

    .line 113
    instance-of v1, v0, Lcom/reandroid/dex/key/FieldKey;

    const/4 v2, 0x0

    if-nez v1, :cond_0

    return-object v2

    .line 116
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/SizeXIns;->getOpcode()Lcom/reandroid/dex/ins/Opcode;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/ins/Opcode;->isFieldPut()Z

    move-result p0

    if-nez p0, :cond_1

    return-object v2

    .line 119
    :cond_1
    check-cast v0, Lcom/reandroid/dex/key/FieldKey;

    invoke-virtual {v0}, Lcom/reandroid/dex/key/FieldKey;->getType()Lcom/reandroid/dex/key/TypeKey;

    move-result-object p0

    return-object p0
.end method

.method private static findDataTypeFromInvokeInsLazy(ILcom/reandroid/dex/ins/SizeXIns;)Lcom/reandroid/dex/key/TypeKey;
    .locals 2

    .line 122
    invoke-virtual {p1}, Lcom/reandroid/dex/ins/SizeXIns;->getKey()Lcom/reandroid/dex/key/Key;

    move-result-object v0

    .line 123
    instance-of v1, v0, Lcom/reandroid/dex/key/MethodKey;

    if-nez v1, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 126
    :cond_0
    check-cast v0, Lcom/reandroid/dex/key/MethodKey;

    .line 127
    check-cast p1, Lcom/reandroid/dex/ins/RegistersSet;

    invoke-static {p0, p1}, Lcom/reandroid/dex/ins/InsConstCommentHelper;->indexOfRegister(ILcom/reandroid/dex/ins/RegistersSet;)I

    move-result p0

    .line 128
    invoke-virtual {v0, p0}, Lcom/reandroid/dex/key/MethodKey;->getParameterIndex(I)I

    move-result p0

    .line 129
    invoke-virtual {v0, p0}, Lcom/reandroid/dex/key/MethodKey;->getParameter(I)Lcom/reandroid/dex/key/TypeKey;

    move-result-object p0

    return-object p0
.end method

.method private static findDataTypeFromNextInsLazy(Lcom/reandroid/dex/ins/SizeXIns;)Lcom/reandroid/dex/key/TypeKey;
    .locals 3

    .line 66
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/SizeXIns;->getInstructionList()Lcom/reandroid/dex/data/InstructionList;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return-object v1

    .line 70
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/SizeXIns;->getIndex()I

    move-result v2

    add-int/lit8 v2, v2, 0x1

    invoke-virtual {v0, v2}, Lcom/reandroid/dex/data/InstructionList;->get(I)Lcom/reandroid/dex/ins/Ins;

    move-result-object v0

    .line 71
    instance-of v2, v0, Lcom/reandroid/dex/ins/RegistersSet;

    if-eqz v2, :cond_5

    instance-of v2, v0, Lcom/reandroid/dex/ins/SizeXIns;

    if-eqz v2, :cond_5

    .line 74
    check-cast p0, Lcom/reandroid/dex/ins/RegistersSet;

    invoke-interface {p0}, Lcom/reandroid/dex/ins/RegistersSet;->getRegister()I

    move-result p0

    .line 75
    move-object v2, v0

    check-cast v2, Lcom/reandroid/dex/ins/RegistersSet;

    invoke-static {p0, v2}, Lcom/reandroid/dex/ins/InsConstCommentHelper;->indexOfRegister(ILcom/reandroid/dex/ins/RegistersSet;)I

    move-result v2

    if-gez v2, :cond_1

    return-object v1

    .line 78
    :cond_1
    invoke-virtual {v0}, Lcom/reandroid/dex/ins/Ins;->getOpcode()Lcom/reandroid/dex/ins/Opcode;

    move-result-object v1

    .line 79
    invoke-virtual {v1}, Lcom/reandroid/dex/ins/Opcode;->getName()Ljava/lang/String;

    move-result-object v1

    .line 80
    const-string v2, "float"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_2

    .line 81
    sget-object p0, Lcom/reandroid/dex/key/TypeKey;->TYPE_F:Lcom/reandroid/dex/key/TypeKey;

    return-object p0

    .line 83
    :cond_2
    const-string v2, "double"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_3

    .line 84
    sget-object p0, Lcom/reandroid/dex/key/TypeKey;->TYPE_D:Lcom/reandroid/dex/key/TypeKey;

    return-object p0

    .line 86
    :cond_3
    check-cast v0, Lcom/reandroid/dex/ins/SizeXIns;

    .line 87
    invoke-static {v0}, Lcom/reandroid/dex/ins/InsConstCommentHelper;->findDataTypeFromFieldInsLazy(Lcom/reandroid/dex/ins/SizeXIns;)Lcom/reandroid/dex/key/TypeKey;

    move-result-object v1

    if-nez v1, :cond_4

    .line 89
    invoke-static {p0, v0}, Lcom/reandroid/dex/ins/InsConstCommentHelper;->findDataTypeFromInvokeInsLazy(ILcom/reandroid/dex/ins/SizeXIns;)Lcom/reandroid/dex/key/TypeKey;

    move-result-object v1

    :cond_4
    if-nez v1, :cond_5

    .line 92
    invoke-static {v0}, Lcom/reandroid/dex/ins/InsConstCommentHelper;->findDataTypeFromReturnInsLazy(Lcom/reandroid/dex/ins/SizeXIns;)Lcom/reandroid/dex/key/TypeKey;

    move-result-object p0

    return-object p0

    :cond_5
    return-object v1
.end method

.method private static findDataTypeFromReturnInsLazy(Lcom/reandroid/dex/ins/SizeXIns;)Lcom/reandroid/dex/key/TypeKey;
    .locals 2

    .line 97
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/SizeXIns;->getOpcode()Lcom/reandroid/dex/ins/Opcode;

    move-result-object v0

    .line 98
    invoke-virtual {v0}, Lcom/reandroid/dex/ins/Opcode;->isReturn()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return-object v1

    .line 101
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/SizeXIns;->getMethodDef()Lcom/reandroid/dex/data/MethodDef;

    move-result-object p0

    if-nez p0, :cond_1

    return-object v1

    .line 105
    :cond_1
    invoke-virtual {p0}, Lcom/reandroid/dex/data/MethodDef;->getKey()Lcom/reandroid/dex/key/MethodKey;

    move-result-object p0

    if-nez p0, :cond_2

    return-object v1

    .line 109
    :cond_2
    invoke-virtual {p0}, Lcom/reandroid/dex/key/MethodKey;->getReturnType()Lcom/reandroid/dex/key/TypeKey;

    move-result-object p0

    return-object p0
.end method

.method public static getCommentForConstNumber(Lcom/reandroid/dex/ins/SizeXIns;)Ljava/lang/String;
    .locals 6

    .line 29
    instance-of v0, p0, Lcom/reandroid/dex/ins/ConstNumber;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return-object v1

    .line 32
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/SizeXIns;->getDataAsLong()J

    move-result-wide v2

    const-wide/16 v4, 0x0

    cmp-long v0, v2, v4

    if-nez v0, :cond_1

    return-object v1

    .line 36
    :cond_1
    invoke-static {p0}, Lcom/reandroid/dex/ins/InsConstCommentHelper;->findDataTypeFromNextInsLazy(Lcom/reandroid/dex/ins/SizeXIns;)Lcom/reandroid/dex/key/TypeKey;

    move-result-object p0

    if-nez p0, :cond_2

    return-object v1

    .line 41
    :cond_2
    sget-object v0, Lcom/reandroid/dex/key/TypeKey;->TYPE_D:Lcom/reandroid/dex/key/TypeKey;

    invoke-virtual {v0, p0}, Lcom/reandroid/dex/key/TypeKey;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 42
    invoke-static {v2, v3}, Ljava/lang/Double;->longBitsToDouble(J)D

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Double;->toString(D)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 43
    :cond_3
    sget-object v0, Lcom/reandroid/dex/key/TypeKey;->TYPE_F:Lcom/reandroid/dex/key/TypeKey;

    invoke-virtual {v0, p0}, Lcom/reandroid/dex/key/TypeKey;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 44
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    long-to-int v0, v2

    invoke-static {v0}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, "f"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 45
    :cond_4
    sget-object v0, Lcom/reandroid/dex/key/TypeKey;->TYPE_C:Lcom/reandroid/dex/key/TypeKey;

    invoke-virtual {v0, p0}, Lcom/reandroid/dex/key/TypeKey;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_5

    long-to-int p0, v2

    int-to-char p0, p0

    .line 46
    invoke-static {p0}, Lcom/reandroid/dex/ins/InsConstCommentHelper;->safeQuotedChar(C)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_5
    return-object v1
.end method

.method private static indexOfRegister(ILcom/reandroid/dex/ins/RegistersSet;)I
    .locals 3

    .line 132
    invoke-interface {p1}, Lcom/reandroid/dex/ins/RegistersSet;->getRegistersCount()I

    move-result v0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_1

    .line 134
    invoke-interface {p1, v1}, Lcom/reandroid/dex/ins/RegistersSet;->getRegister(I)I

    move-result v2

    if-ne p0, v2, :cond_0

    return v1

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    const/4 p0, -0x1

    return p0
.end method

.method private static safeQuotedChar(C)Ljava/lang/String;
    .locals 1

    const/16 v0, 0xa

    if-ne p0, v0, :cond_0

    .line 52
    const-string p0, "\'\\n\'"

    return-object p0

    :cond_0
    const/16 v0, 0xd

    if-ne p0, v0, :cond_1

    .line 54
    const-string p0, "\'\\r\'"

    return-object p0

    :cond_1
    const/16 v0, 0x9

    if-ne p0, v0, :cond_2

    .line 56
    const-string p0, "\'\\t\'"

    return-object p0

    :cond_2
    const/16 v0, 0x8

    if-ne p0, v0, :cond_3

    .line 58
    const-string p0, "\'\\b\'"

    return-object p0

    :cond_3
    const/16 v0, 0xc

    if-ne p0, v0, :cond_4

    .line 60
    const-string p0, "\'\\f\'"

    return-object p0

    .line 62
    :cond_4
    invoke-static {p0}, Lcom/reandroid/dex/common/DexUtils;->quoteChar(C)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
