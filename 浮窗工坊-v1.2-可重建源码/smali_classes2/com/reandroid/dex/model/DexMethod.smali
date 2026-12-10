.class public Lcom/reandroid/dex/model/DexMethod;
.super Lcom/reandroid/dex/model/DexDeclaration;
.source "DexMethod.java"

# interfaces
.implements Lcom/reandroid/dex/program/MethodProgram;
.implements Lcom/reandroid/arsc/base/BlockRefresh;


# instance fields
.field private final dexClass:Lcom/reandroid/dex/model/DexClass;

.field private mEditIndex:I

.field private final methodDef:Lcom/reandroid/dex/data/MethodDef;


# direct methods
.method public constructor <init>(Lcom/reandroid/dex/model/DexClass;Lcom/reandroid/dex/data/MethodDef;)V
    .locals 0

    .line 57
    invoke-direct {p0}, Lcom/reandroid/dex/model/DexDeclaration;-><init>()V

    .line 58
    iput-object p1, p0, Lcom/reandroid/dex/model/DexMethod;->dexClass:Lcom/reandroid/dex/model/DexClass;

    .line 59
    iput-object p2, p0, Lcom/reandroid/dex/model/DexMethod;->methodDef:Lcom/reandroid/dex/data/MethodDef;

    return-void
.end method

.method private create(Lcom/reandroid/dex/ins/Ins;)Lcom/reandroid/dex/model/DexInstruction;
    .locals 0

    .line 434
    invoke-static {p0, p1}, Lcom/reandroid/dex/model/DexInstruction;->create(Lcom/reandroid/dex/model/DexMethod;Lcom/reandroid/dex/ins/Ins;)Lcom/reandroid/dex/model/DexInstruction;

    move-result-object p0

    return-object p0
.end method

.method private differentPrimitiveForBridging(Lcom/reandroid/dex/key/TypeKey;Lcom/reandroid/dex/key/TypeKey;)Z
    .locals 0

    .line 164
    invoke-virtual {p1}, Lcom/reandroid/dex/key/TypeKey;->isPrimitive()Z

    move-result p0

    if-eqz p0, :cond_0

    .line 165
    invoke-virtual {p1, p2}, Lcom/reandroid/dex/key/TypeKey;->equals(Ljava/lang/Object;)Z

    move-result p0

    xor-int/lit8 p0, p0, 0x1

    return p0

    .line 167
    :cond_0
    invoke-virtual {p2}, Lcom/reandroid/dex/key/TypeKey;->isPrimitive()Z

    move-result p0

    return p0
.end method

.method private equalsForBridging(Lcom/reandroid/dex/key/MethodKey;Lcom/reandroid/dex/key/MethodKey;)Z
    .locals 7

    .line 140
    invoke-virtual {p1}, Lcom/reandroid/dex/key/MethodKey;->getDeclaring()Lcom/reandroid/dex/key/TypeKey;

    move-result-object v0

    invoke-virtual {p2}, Lcom/reandroid/dex/key/MethodKey;->getDeclaring()Lcom/reandroid/dex/key/TypeKey;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/reandroid/dex/key/TypeKey;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_5

    invoke-virtual {p1, p2}, Lcom/reandroid/dex/key/MethodKey;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_5

    .line 143
    invoke-virtual {p1}, Lcom/reandroid/dex/key/MethodKey;->getParametersCount()I

    move-result v0

    .line 144
    invoke-virtual {p2}, Lcom/reandroid/dex/key/MethodKey;->getParametersCount()I

    move-result v2

    if-eq v0, v2, :cond_0

    return v1

    .line 147
    :cond_0
    invoke-virtual {p1}, Lcom/reandroid/dex/key/MethodKey;->getReturnType()Lcom/reandroid/dex/key/TypeKey;

    move-result-object v2

    .line 148
    invoke-virtual {p2}, Lcom/reandroid/dex/key/MethodKey;->getReturnType()Lcom/reandroid/dex/key/TypeKey;

    move-result-object v3

    invoke-direct {p0, v2, v3}, Lcom/reandroid/dex/model/DexMethod;->differentPrimitiveForBridging(Lcom/reandroid/dex/key/TypeKey;Lcom/reandroid/dex/key/TypeKey;)Z

    move-result v3

    if-eqz v3, :cond_1

    return v1

    .line 151
    :cond_1
    invoke-virtual {v2}, Lcom/reandroid/dex/key/TypeKey;->isPrimitive()Z

    move-result v2

    move v3, v1

    :goto_0
    if-ge v3, v0, :cond_4

    .line 153
    invoke-virtual {p1, v3}, Lcom/reandroid/dex/key/MethodKey;->getParameter(I)Lcom/reandroid/dex/key/TypeKey;

    move-result-object v4

    .line 154
    invoke-virtual {p1, v3}, Lcom/reandroid/dex/key/MethodKey;->getParameter(I)Lcom/reandroid/dex/key/TypeKey;

    move-result-object v5

    invoke-virtual {p2, v3}, Lcom/reandroid/dex/key/MethodKey;->getParameter(I)Lcom/reandroid/dex/key/TypeKey;

    move-result-object v6

    invoke-direct {p0, v5, v6}, Lcom/reandroid/dex/model/DexMethod;->differentPrimitiveForBridging(Lcom/reandroid/dex/key/TypeKey;Lcom/reandroid/dex/key/TypeKey;)Z

    move-result v5

    if-eqz v5, :cond_2

    return v1

    :cond_2
    if-eqz v2, :cond_3

    .line 158
    invoke-virtual {v4}, Lcom/reandroid/dex/key/TypeKey;->isPrimitive()Z

    move-result v2

    :cond_3
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_4
    xor-int/lit8 v2, v2, 0x1

    return v2

    :cond_5
    return v1
.end method

.method private getInstructionList()Lcom/reandroid/dex/data/InstructionList;
    .locals 0

    .line 395
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexMethod;->getDefinition()Lcom/reandroid/dex/data/MethodDef;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/data/MethodDef;->getInstructionList()Lcom/reandroid/dex/data/InstructionList;

    move-result-object p0

    return-object p0
.end method

.method static synthetic lambda$getBridgeMethod$2(Lcom/reandroid/dex/key/MethodKey;Lcom/reandroid/dex/model/DexMethod;)Z
    .locals 0

    .line 128
    invoke-virtual {p1}, Lcom/reandroid/dex/model/DexMethod;->getBridgingMethod()Lcom/reandroid/dex/model/DexMethod;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 130
    invoke-virtual {p1}, Lcom/reandroid/dex/model/DexMethod;->getKey()Lcom/reandroid/dex/key/MethodKey;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/key/MethodKey;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method static synthetic lambda$getBridging$1(Lcom/reandroid/dex/model/DexInstruction;)Z
    .locals 1

    .line 104
    sget-object v0, Lcom/reandroid/dex/ins/Opcode;->INVOKE_VIRTUAL:Lcom/reandroid/dex/ins/Opcode;

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/model/DexInstruction;->is(Lcom/reandroid/dex/ins/Opcode;)Z

    move-result v0

    if-nez v0, :cond_0

    sget-object v0, Lcom/reandroid/dex/ins/Opcode;->INVOKE_VIRTUAL_RANGE:Lcom/reandroid/dex/ins/Opcode;

    .line 105
    invoke-virtual {p0, v0}, Lcom/reandroid/dex/model/DexInstruction;->is(Lcom/reandroid/dex/ins/Opcode;)Z

    move-result p0

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    const/4 p0, 0x1

    return p0
.end method

.method static synthetic lambda$getInstructionsIfFieldKey$8(Ljava/util/function/Predicate;Lcom/reandroid/dex/ins/Ins;)Z
    .locals 2

    .line 213
    instance-of v0, p1, Lcom/reandroid/dex/ins/SizeXIns;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 214
    check-cast p1, Lcom/reandroid/dex/ins/SizeXIns;

    invoke-virtual {p1}, Lcom/reandroid/dex/ins/SizeXIns;->getKey()Lcom/reandroid/dex/key/Key;

    move-result-object p1

    .line 215
    instance-of v0, p1, Lcom/reandroid/dex/key/FieldKey;

    if-eqz v0, :cond_0

    .line 216
    check-cast p1, Lcom/reandroid/dex/key/FieldKey;

    invoke-interface {p0, p1}, Ljava/util/function/Predicate;->test(Ljava/lang/Object;)Z

    move-result p0

    return p0

    :cond_0
    return v1
.end method

.method static synthetic lambda$getInstructionsIfKey$6(Ljava/util/function/Predicate;Lcom/reandroid/dex/ins/Ins;)Z
    .locals 2

    .line 192
    instance-of v0, p1, Lcom/reandroid/dex/ins/SizeXIns;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 193
    check-cast p1, Lcom/reandroid/dex/ins/SizeXIns;

    invoke-virtual {p1}, Lcom/reandroid/dex/ins/SizeXIns;->getKey()Lcom/reandroid/dex/key/Key;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 194
    invoke-interface {p0, p1}, Ljava/util/function/Predicate;->test(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    return v1
.end method

.method static synthetic lambda$getInstructionsIfMethodKey$7(Ljava/util/function/Predicate;Lcom/reandroid/dex/ins/Ins;)Z
    .locals 2

    .line 201
    instance-of v0, p1, Lcom/reandroid/dex/ins/SizeXIns;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 202
    check-cast p1, Lcom/reandroid/dex/ins/SizeXIns;

    invoke-virtual {p1}, Lcom/reandroid/dex/ins/SizeXIns;->getKey()Lcom/reandroid/dex/key/Key;

    move-result-object p1

    .line 203
    instance-of v0, p1, Lcom/reandroid/dex/key/MethodKey;

    if-eqz v0, :cond_0

    .line 204
    check-cast p1, Lcom/reandroid/dex/key/MethodKey;

    invoke-interface {p0, p1}, Ljava/util/function/Predicate;->test(Ljava/lang/Object;)Z

    move-result p0

    return p0

    :cond_0
    return v1
.end method

.method static synthetic lambda$getInstructionsIfOpcode$13(Ljava/util/function/Predicate;Lcom/reandroid/dex/ins/Ins;)Z
    .locals 0

    .line 261
    invoke-virtual {p1}, Lcom/reandroid/dex/ins/Ins;->getOpcode()Lcom/reandroid/dex/ins/Opcode;

    move-result-object p1

    invoke-interface {p0, p1}, Ljava/util/function/Predicate;->test(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method static synthetic lambda$getInstructionsIfStringKey$10(Ljava/util/function/Predicate;Lcom/reandroid/dex/ins/Ins;)Z
    .locals 2

    .line 237
    instance-of v0, p1, Lcom/reandroid/dex/ins/SizeXIns;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 238
    check-cast p1, Lcom/reandroid/dex/ins/SizeXIns;

    invoke-virtual {p1}, Lcom/reandroid/dex/ins/SizeXIns;->getKey()Lcom/reandroid/dex/key/Key;

    move-result-object p1

    .line 239
    instance-of v0, p1, Lcom/reandroid/dex/key/StringKey;

    if-eqz v0, :cond_0

    .line 240
    check-cast p1, Lcom/reandroid/dex/key/StringKey;

    invoke-interface {p0, p1}, Ljava/util/function/Predicate;->test(Ljava/lang/Object;)Z

    move-result p0

    return p0

    :cond_0
    return v1
.end method

.method static synthetic lambda$getInstructionsIfTypeKey$9(Ljava/util/function/Predicate;Lcom/reandroid/dex/ins/Ins;)Z
    .locals 2

    .line 225
    instance-of v0, p1, Lcom/reandroid/dex/ins/SizeXIns;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 226
    check-cast p1, Lcom/reandroid/dex/ins/SizeXIns;

    invoke-virtual {p1}, Lcom/reandroid/dex/ins/SizeXIns;->getKey()Lcom/reandroid/dex/key/Key;

    move-result-object p1

    .line 227
    instance-of v0, p1, Lcom/reandroid/dex/key/TypeKey;

    if-eqz v0, :cond_0

    .line 228
    check-cast p1, Lcom/reandroid/dex/key/TypeKey;

    invoke-interface {p0, p1}, Ljava/util/function/Predicate;->test(Ljava/lang/Object;)Z

    move-result p0

    return p0

    :cond_0
    return v1
.end method

.method static synthetic lambda$getInstructionsWithLineNumber$14(ILcom/reandroid/dex/model/DexInstruction;)Z
    .locals 0

    .line 291
    invoke-virtual {p1, p0}, Lcom/reandroid/dex/model/DexInstruction;->hasLineNumber(I)Z

    move-result p0

    return p0
.end method

.method static synthetic lambda$getInstructionsWithOpcode$11(Lcom/reandroid/dex/ins/Opcode;Lcom/reandroid/dex/ins/Opcode;)Z
    .locals 0

    if-ne p1, p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method static synthetic lambda$getInstructionsWithOpcode$12(Lcom/reandroid/dex/ins/Opcode;Lcom/reandroid/dex/ins/Opcode;Lcom/reandroid/dex/ins/Opcode;)Z
    .locals 0

    if-eq p2, p0, :cond_0

    if-eq p2, p1, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    const/4 p0, 0x1

    return p0
.end method

.method static synthetic lambda$getSuperMethods$0(Lcom/reandroid/dex/key/MethodKey;Lcom/reandroid/dex/model/DexClass;)Lcom/reandroid/dex/model/DexMethod;
    .locals 0

    .line 88
    invoke-virtual {p1, p0}, Lcom/reandroid/dex/model/DexClass;->getDeclaredMethod(Lcom/reandroid/dex/key/MethodKey;)Lcom/reandroid/dex/model/DexMethod;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public addInstruction(Lcom/reandroid/dex/ins/Opcode;)Lcom/reandroid/dex/model/DexInstruction;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/ins/Opcode<",
            "*>;)",
            "Lcom/reandroid/dex/model/DexInstruction;"
        }
    .end annotation

    .line 331
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexMethod;->getDefinition()Lcom/reandroid/dex/data/MethodDef;

    move-result-object v0

    invoke-virtual {v0}, Lcom/reandroid/dex/data/MethodDef;->getOrCreateInstructionList()Lcom/reandroid/dex/data/InstructionList;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/reandroid/dex/data/InstructionList;->createNext(Lcom/reandroid/dex/ins/Opcode;)Lcom/reandroid/dex/ins/Ins;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/reandroid/dex/model/DexMethod;->create(Lcom/reandroid/dex/ins/Ins;)Lcom/reandroid/dex/model/DexInstruction;

    move-result-object p0

    return-object p0
.end method

.method public append(Lcom/reandroid/dex/smali/SmaliWriter;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 508
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexMethod;->getDefinition()Lcom/reandroid/dex/data/MethodDef;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/data/MethodDef;->append(Lcom/reandroid/dex/smali/SmaliWriter;)V

    return-void
.end method

.method public clearCode()V
    .locals 0

    .line 304
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexMethod;->getDefinition()Lcom/reandroid/dex/data/MethodDef;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/data/MethodDef;->clearCode()V

    return-void
.end method

.method public clearDebug()V
    .locals 0

    .line 307
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexMethod;->getDefinition()Lcom/reandroid/dex/data/MethodDef;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/data/MethodDef;->clearDebug()V

    return-void
.end method

.method public createDexTry()Lcom/reandroid/dex/model/DexTry;
    .locals 1

    .line 321
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexMethod;->getDefinition()Lcom/reandroid/dex/data/MethodDef;

    move-result-object v0

    invoke-virtual {v0}, Lcom/reandroid/dex/data/MethodDef;->getOrCreateTryBlock()Lcom/reandroid/dex/ins/TryBlock;

    move-result-object v0

    .line 322
    invoke-virtual {v0}, Lcom/reandroid/dex/ins/TryBlock;->createNext()Lcom/reandroid/dex/ins/TryItem;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/reandroid/dex/model/DexTry;->create(Lcom/reandroid/dex/model/DexMethod;Lcom/reandroid/dex/ins/TryItem;)Lcom/reandroid/dex/model/DexTry;

    move-result-object p0

    return-object p0
.end method

.method public createInstruction(ILcom/reandroid/dex/ins/Opcode;)Lcom/reandroid/dex/model/DexInstruction;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Lcom/reandroid/dex/ins/Opcode<",
            "*>;)",
            "Lcom/reandroid/dex/model/DexInstruction;"
        }
    .end annotation

    .line 349
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexMethod;->getDefinition()Lcom/reandroid/dex/data/MethodDef;

    move-result-object v0

    invoke-virtual {v0}, Lcom/reandroid/dex/data/MethodDef;->getOrCreateInstructionList()Lcom/reandroid/dex/data/InstructionList;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lcom/reandroid/dex/data/InstructionList;->createAt(ILcom/reandroid/dex/ins/Opcode;)Lcom/reandroid/dex/ins/Ins;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/reandroid/dex/model/DexMethod;->create(Lcom/reandroid/dex/ins/Ins;)Lcom/reandroid/dex/model/DexInstruction;

    move-result-object p0

    return-object p0
.end method

.method public ensureLocalRegistersCount(I)V
    .locals 1

    if-eqz p1, :cond_0

    .line 371
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexMethod;->getRegistersTable()Lcom/reandroid/dex/common/RegistersTable;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 373
    invoke-interface {v0}, Lcom/reandroid/dex/common/RegistersTable;->getLocalRegistersCount()I

    move-result v0

    if-gt p1, v0, :cond_1

    :cond_0
    return-void

    .line 377
    :cond_1
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexMethod;->getOrCreateRegistersTable()Lcom/reandroid/dex/common/RegistersTable;

    move-result-object p0

    .line 378
    invoke-interface {p0, p1}, Lcom/reandroid/dex/common/RegistersTable;->ensureLocalRegistersCount(I)Z

    return-void
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 3

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    if-eqz p1, :cond_1

    .line 516
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    if-ne v1, v2, :cond_1

    .line 519
    check-cast p1, Lcom/reandroid/dex/model/DexMethod;

    .line 520
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexMethod;->getId()Lcom/reandroid/dex/id/MethodId;

    move-result-object p0

    invoke-virtual {p1}, Lcom/reandroid/dex/model/DexMethod;->getId()Lcom/reandroid/dex/id/MethodId;

    move-result-object p1

    invoke-static {v0, p0, p1}, Lcom/reandroid/dex/id/MethodId;->equals(ZLcom/reandroid/dex/id/MethodId;Lcom/reandroid/dex/id/MethodId;)Z

    move-result p0

    return p0

    :cond_1
    const/4 p0, 0x0

    return p0
.end method

.method public getBridge()Lcom/reandroid/dex/key/MethodKey;
    .locals 0

    .line 117
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexMethod;->getBridgeMethod()Lcom/reandroid/dex/model/DexMethod;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 119
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexMethod;->getKey()Lcom/reandroid/dex/key/MethodKey;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public getBridgeMethod()Lcom/reandroid/dex/model/DexMethod;
    .locals 2

    .line 124
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexMethod;->isBridge()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexMethod;->isVirtual()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 125
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexMethod;->getKey()Lcom/reandroid/dex/key/MethodKey;

    move-result-object v0

    .line 127
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexMethod;->getDexClass()Lcom/reandroid/dex/model/DexClass;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexClass;->getVirtualMethods()Ljava/util/Iterator;

    move-result-object p0

    new-instance v1, Lcom/reandroid/dex/model/DexMethod$$ExternalSyntheticLambda10;

    invoke-direct {v1, v0}, Lcom/reandroid/dex/model/DexMethod$$ExternalSyntheticLambda10;-><init>(Lcom/reandroid/dex/key/MethodKey;)V

    invoke-static {p0, v1}, Lcom/reandroid/utils/collection/FilterIterator;->of(Ljava/util/Iterator;Ljava/util/function/Predicate;)Ljava/util/Iterator;

    move-result-object p0

    .line 126
    invoke-static {p0}, Lcom/reandroid/utils/collection/CollectionUtil;->getSingle(Ljava/util/Iterator;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/model/DexMethod;

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public getBridging()Lcom/reandroid/dex/key/MethodKey;
    .locals 2

    .line 101
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexMethod;->isBridge()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 103
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexMethod;->getInstructions()Ljava/util/Iterator;

    move-result-object v0

    new-instance v1, Lcom/reandroid/dex/model/DexMethod$$ExternalSyntheticLambda5;

    invoke-direct {v1}, Lcom/reandroid/dex/model/DexMethod$$ExternalSyntheticLambda5;-><init>()V

    invoke-static {v0, v1}, Lcom/reandroid/utils/collection/FilterIterator;->of(Ljava/util/Iterator;Ljava/util/function/Predicate;)Ljava/util/Iterator;

    move-result-object v0

    .line 102
    invoke-static {v0}, Lcom/reandroid/utils/collection/CollectionUtil;->getSingle(Ljava/util/Iterator;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/dex/model/DexInstruction;

    if-eqz v0, :cond_0

    .line 107
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexMethod;->getKey()Lcom/reandroid/dex/key/MethodKey;

    move-result-object v1

    .line 108
    invoke-virtual {v0}, Lcom/reandroid/dex/model/DexInstruction;->getKey()Lcom/reandroid/dex/key/Key;

    move-result-object v0

    check-cast v0, Lcom/reandroid/dex/key/MethodKey;

    .line 109
    invoke-direct {p0, v1, v0}, Lcom/reandroid/dex/model/DexMethod;->equalsForBridging(Lcom/reandroid/dex/key/MethodKey;Lcom/reandroid/dex/key/MethodKey;)Z

    move-result p0

    if-eqz p0, :cond_0

    return-object v0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public getBridgingMethod()Lcom/reandroid/dex/model/DexMethod;
    .locals 1

    .line 94
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexMethod;->getBridging()Lcom/reandroid/dex/key/MethodKey;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 96
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexMethod;->getDexClass()Lcom/reandroid/dex/model/DexClass;

    move-result-object p0

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/model/DexClass;->getDeclaredMethod(Lcom/reandroid/dex/key/MethodKey;)Lcom/reandroid/dex/model/DexMethod;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public getDeclared()Lcom/reandroid/dex/model/DexMethod;
    .locals 3

    .line 63
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexMethod;->getDexClass()Lcom/reandroid/dex/model/DexClass;

    move-result-object v0

    invoke-virtual {v0}, Lcom/reandroid/dex/model/DexClass;->getSuperClass()Lcom/reandroid/dex/model/DexClass;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 65
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexMethod;->getKey()Lcom/reandroid/dex/key/MethodKey;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/reandroid/dex/model/DexClass;->getMethod(Lcom/reandroid/dex/key/MethodKey;)Lcom/reandroid/dex/model/DexMethod;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 67
    invoke-virtual {v0}, Lcom/reandroid/dex/model/DexMethod;->getDeclared()Lcom/reandroid/dex/model/DexMethod;

    move-result-object p0

    return-object p0

    .line 70
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexMethod;->getDexClass()Lcom/reandroid/dex/model/DexClass;

    move-result-object v0

    .line 71
    invoke-virtual {v0}, Lcom/reandroid/dex/model/DexClass;->getInterfaceClasses()Ljava/util/Iterator;

    move-result-object v0

    .line 72
    :cond_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    .line 73
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/reandroid/dex/model/DexClass;

    .line 74
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexMethod;->getKey()Lcom/reandroid/dex/key/MethodKey;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/reandroid/dex/model/DexClass;->getMethod(Lcom/reandroid/dex/key/MethodKey;)Lcom/reandroid/dex/model/DexMethod;

    move-result-object v1

    if-eqz v1, :cond_1

    .line 76
    invoke-virtual {v1}, Lcom/reandroid/dex/model/DexMethod;->getDeclared()Lcom/reandroid/dex/model/DexMethod;

    move-result-object p0

    :cond_2
    return-object p0
.end method

.method public bridge synthetic getDefinition()Lcom/reandroid/dex/common/IdDefinition;
    .locals 0

    .line 51
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexMethod;->getDefinition()Lcom/reandroid/dex/data/MethodDef;

    move-result-object p0

    return-object p0
.end method

.method public getDefinition()Lcom/reandroid/dex/data/MethodDef;
    .locals 0

    .line 451
    iget-object p0, p0, Lcom/reandroid/dex/model/DexMethod;->methodDef:Lcom/reandroid/dex/data/MethodDef;

    return-object p0
.end method

.method public getDexClass()Lcom/reandroid/dex/model/DexClass;
    .locals 0

    .line 447
    iget-object p0, p0, Lcom/reandroid/dex/model/DexMethod;->dexClass:Lcom/reandroid/dex/model/DexClass;

    return-object p0
.end method

.method public getDexTry()Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/model/DexTry;",
            ">;"
        }
    .end annotation

    const/4 v0, -0x1

    .line 310
    invoke-virtual {p0, v0}, Lcom/reandroid/dex/model/DexMethod;->getDexTry(I)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public getDexTry(I)Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/model/DexTry;",
            ">;"
        }
    .end annotation

    .line 313
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexMethod;->getDefinition()Lcom/reandroid/dex/data/MethodDef;

    move-result-object v0

    invoke-virtual {v0}, Lcom/reandroid/dex/data/MethodDef;->getTryBlock()Lcom/reandroid/dex/ins/TryBlock;

    move-result-object v0

    if-nez v0, :cond_0

    .line 315
    invoke-static {}, Lcom/reandroid/utils/collection/EmptyIterator;->of()Lcom/reandroid/utils/collection/EmptyIterator;

    move-result-object p0

    return-object p0

    .line 318
    :cond_0
    invoke-virtual {v0, p1}, Lcom/reandroid/dex/ins/TryBlock;->getTriesForAddress(I)Ljava/util/Iterator;

    move-result-object v0

    .line 317
    invoke-static {p0, p1, v0}, Lcom/reandroid/dex/model/DexTry;->create(Lcom/reandroid/dex/model/DexMethod;ILjava/util/Iterator;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method getEditIndex()I
    .locals 0

    .line 297
    iget p0, p0, Lcom/reandroid/dex/model/DexMethod;->mEditIndex:I

    return p0
.end method

.method public getExtending()Ljava/util/Iterator;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/model/DexMethod;",
            ">;"
        }
    .end annotation

    .line 170
    new-instance v0, Lcom/reandroid/utils/collection/MergingIterator;

    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexMethod;->getDexClass()Lcom/reandroid/dex/model/DexClass;

    move-result-object v1

    invoke-virtual {v1}, Lcom/reandroid/dex/model/DexClass;->getExtending()Ljava/util/Iterator;

    move-result-object v1

    new-instance v2, Lcom/reandroid/dex/model/DexMethod$$ExternalSyntheticLambda7;

    invoke-direct {v2, p0}, Lcom/reandroid/dex/model/DexMethod$$ExternalSyntheticLambda7;-><init>(Lcom/reandroid/dex/model/DexMethod;)V

    invoke-static {v1, v2}, Lcom/reandroid/utils/collection/ComputeIterator;->of(Ljava/util/Iterator;Ljava/util/function/Function;)Ljava/util/Iterator;

    move-result-object p0

    invoke-direct {v0, p0}, Lcom/reandroid/utils/collection/MergingIterator;-><init>(Ljava/util/Iterator;)V

    return-object v0
.end method

.method public getHiddenApiFlagsValue()I
    .locals 0

    .line 462
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexMethod;->getDefinition()Lcom/reandroid/dex/data/MethodDef;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/data/MethodDef;->getHiddenApiFlagsValue()I

    move-result p0

    return p0
.end method

.method public bridge synthetic getId()Lcom/reandroid/dex/id/IdItem;
    .locals 0

    .line 51
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexMethod;->getId()Lcom/reandroid/dex/id/MethodId;

    move-result-object p0

    return-object p0
.end method

.method public getId()Lcom/reandroid/dex/id/MethodId;
    .locals 0

    .line 443
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexMethod;->getDefinition()Lcom/reandroid/dex/data/MethodDef;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/data/MethodDef;->getId()Lcom/reandroid/dex/id/IdItem;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/id/MethodId;

    return-object p0
.end method

.method public getImplementations()Ljava/util/Iterator;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/model/DexMethod;",
            ">;"
        }
    .end annotation

    .line 174
    new-instance v0, Lcom/reandroid/utils/collection/MergingIterator;

    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexMethod;->getDexClass()Lcom/reandroid/dex/model/DexClass;

    move-result-object v1

    invoke-virtual {v1}, Lcom/reandroid/dex/model/DexClass;->getImplementations()Ljava/util/Iterator;

    move-result-object v1

    new-instance v2, Lcom/reandroid/dex/model/DexMethod$$ExternalSyntheticLambda3;

    invoke-direct {v2, p0}, Lcom/reandroid/dex/model/DexMethod$$ExternalSyntheticLambda3;-><init>(Lcom/reandroid/dex/model/DexMethod;)V

    invoke-static {v1, v2}, Lcom/reandroid/utils/collection/ComputeIterator;->of(Ljava/util/Iterator;Ljava/util/function/Function;)Ljava/util/Iterator;

    move-result-object p0

    invoke-direct {v0, p0}, Lcom/reandroid/utils/collection/MergingIterator;-><init>(Ljava/util/Iterator;)V

    return-object v0
.end method

.method public getInstruction(I)Lcom/reandroid/dex/model/DexInstruction;
    .locals 1

    .line 325
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexMethod;->getDefinition()Lcom/reandroid/dex/data/MethodDef;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/reandroid/dex/data/MethodDef;->getInstruction(I)Lcom/reandroid/dex/ins/Ins;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/reandroid/dex/model/DexMethod;->create(Lcom/reandroid/dex/ins/Ins;)Lcom/reandroid/dex/model/DexInstruction;

    move-result-object p0

    return-object p0
.end method

.method public getInstructionAt(I)Lcom/reandroid/dex/model/DexInstruction;
    .locals 1

    .line 328
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexMethod;->getDefinition()Lcom/reandroid/dex/data/MethodDef;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/reandroid/dex/data/MethodDef;->getInstructionAt(I)Lcom/reandroid/dex/ins/Ins;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/reandroid/dex/model/DexMethod;->create(Lcom/reandroid/dex/ins/Ins;)Lcom/reandroid/dex/model/DexInstruction;

    move-result-object p0

    return-object p0
.end method

.method public getInstructionWithLineNumber(I)Lcom/reandroid/dex/model/DexInstruction;
    .locals 2

    .line 278
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexMethod;->hasDebugSequence()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 279
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexMethod;->getInstructions()Ljava/util/Iterator;

    move-result-object p0

    .line 280
    :cond_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 281
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/dex/model/DexInstruction;

    .line 282
    invoke-virtual {v0, p1}, Lcom/reandroid/dex/model/DexInstruction;->hasLineNumber(I)Z

    move-result v1

    if-eqz v1, :cond_0

    return-object v0

    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method public getInstructions()Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/model/DexInstruction;",
            ">;"
        }
    .end annotation

    .line 275
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexMethod;->getDefinition()Lcom/reandroid/dex/data/MethodDef;

    move-result-object v0

    invoke-virtual {v0}, Lcom/reandroid/dex/data/MethodDef;->getInstructions()Ljava/util/Iterator;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/reandroid/dex/model/DexInstruction;->createAll(Lcom/reandroid/dex/model/DexMethod;Ljava/util/Iterator;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public getInstructions(Lcom/reandroid/dex/ins/Opcode;)Ljava/util/Iterator;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/ins/Opcode<",
            "*>;)",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/model/DexInstruction;",
            ">;"
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 252
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/model/DexMethod;->getInstructionsWithOpcode(Lcom/reandroid/dex/ins/Opcode;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public getInstructions(Ljava/util/function/Predicate;)Ljava/util/Iterator;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/function/Predicate<",
            "-",
            "Lcom/reandroid/dex/ins/Ins;",
            ">;)",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/model/DexInstruction;",
            ">;"
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 268
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/model/DexMethod;->getInstructionsIfIns(Ljava/util/function/Predicate;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public getInstructionsCount()I
    .locals 0

    .line 352
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexMethod;->getDefinition()Lcom/reandroid/dex/data/MethodDef;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/data/MethodDef;->getInstructionsCount()I

    move-result p0

    return p0
.end method

.method public getInstructionsIfFieldKey(Ljava/util/function/Predicate;)Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/function/Predicate<",
            "-",
            "Lcom/reandroid/dex/key/FieldKey;",
            ">;)",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/model/DexInstruction;",
            ">;"
        }
    .end annotation

    .line 212
    new-instance v0, Lcom/reandroid/dex/model/DexMethod$$ExternalSyntheticLambda8;

    invoke-direct {v0, p1}, Lcom/reandroid/dex/model/DexMethod$$ExternalSyntheticLambda8;-><init>(Ljava/util/function/Predicate;)V

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/model/DexMethod;->getInstructionsIfIns(Ljava/util/function/Predicate;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public getInstructionsIfIns(Ljava/util/function/Predicate;)Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/function/Predicate<",
            "-",
            "Lcom/reandroid/dex/ins/Ins;",
            ">;)",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/model/DexInstruction;",
            ">;"
        }
    .end annotation

    .line 272
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexMethod;->getDefinition()Lcom/reandroid/dex/data/MethodDef;

    move-result-object v0

    invoke-virtual {v0}, Lcom/reandroid/dex/data/MethodDef;->getInstructions()Ljava/util/Iterator;

    move-result-object v0

    invoke-static {v0, p1}, Lcom/reandroid/utils/collection/FilterIterator;->of(Ljava/util/Iterator;Ljava/util/function/Predicate;)Ljava/util/Iterator;

    move-result-object p1

    .line 271
    invoke-static {p0, p1}, Lcom/reandroid/dex/model/DexInstruction;->createAll(Lcom/reandroid/dex/model/DexMethod;Ljava/util/Iterator;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public getInstructionsIfKey(Ljava/util/function/Predicate;)Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/function/Predicate<",
            "-",
            "Lcom/reandroid/dex/key/Key;",
            ">;)",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/model/DexInstruction;",
            ">;"
        }
    .end annotation

    .line 191
    new-instance v0, Lcom/reandroid/dex/model/DexMethod$$ExternalSyntheticLambda9;

    invoke-direct {v0, p1}, Lcom/reandroid/dex/model/DexMethod$$ExternalSyntheticLambda9;-><init>(Ljava/util/function/Predicate;)V

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/model/DexMethod;->getInstructionsIfIns(Ljava/util/function/Predicate;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public getInstructionsIfMethodKey(Ljava/util/function/Predicate;)Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/function/Predicate<",
            "-",
            "Lcom/reandroid/dex/key/MethodKey;",
            ">;)",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/model/DexInstruction;",
            ">;"
        }
    .end annotation

    .line 200
    new-instance v0, Lcom/reandroid/dex/model/DexMethod$$ExternalSyntheticLambda2;

    invoke-direct {v0, p1}, Lcom/reandroid/dex/model/DexMethod$$ExternalSyntheticLambda2;-><init>(Ljava/util/function/Predicate;)V

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/model/DexMethod;->getInstructionsIfIns(Ljava/util/function/Predicate;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public getInstructionsIfOpcode(Ljava/util/function/Predicate;)Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/function/Predicate<",
            "Lcom/reandroid/dex/ins/Opcode<",
            "*>;>;)",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/model/DexInstruction;",
            ">;"
        }
    .end annotation

    .line 261
    new-instance v0, Lcom/reandroid/dex/model/DexMethod$$ExternalSyntheticLambda13;

    invoke-direct {v0, p1}, Lcom/reandroid/dex/model/DexMethod$$ExternalSyntheticLambda13;-><init>(Ljava/util/function/Predicate;)V

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/model/DexMethod;->getInstructionsIfIns(Ljava/util/function/Predicate;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public getInstructionsIfStringKey(Ljava/util/function/Predicate;)Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/function/Predicate<",
            "-",
            "Lcom/reandroid/dex/key/StringKey;",
            ">;)",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/model/DexInstruction;",
            ">;"
        }
    .end annotation

    .line 236
    new-instance v0, Lcom/reandroid/dex/model/DexMethod$$ExternalSyntheticLambda0;

    invoke-direct {v0, p1}, Lcom/reandroid/dex/model/DexMethod$$ExternalSyntheticLambda0;-><init>(Ljava/util/function/Predicate;)V

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/model/DexMethod;->getInstructionsIfIns(Ljava/util/function/Predicate;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public getInstructionsIfTypeKey(Ljava/util/function/Predicate;)Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/function/Predicate<",
            "-",
            "Lcom/reandroid/dex/key/TypeKey;",
            ">;)",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/model/DexInstruction;",
            ">;"
        }
    .end annotation

    .line 224
    new-instance v0, Lcom/reandroid/dex/model/DexMethod$$ExternalSyntheticLambda15;

    invoke-direct {v0, p1}, Lcom/reandroid/dex/model/DexMethod$$ExternalSyntheticLambda15;-><init>(Ljava/util/function/Predicate;)V

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/model/DexMethod;->getInstructionsIfIns(Ljava/util/function/Predicate;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public getInstructionsWithLineNumber(I)Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/model/DexInstruction;",
            ">;"
        }
    .end annotation

    .line 290
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexMethod;->hasDebugSequence()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 291
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexMethod;->getInstructions()Ljava/util/Iterator;

    move-result-object p0

    new-instance v0, Lcom/reandroid/dex/model/DexMethod$$ExternalSyntheticLambda14;

    invoke-direct {v0, p1}, Lcom/reandroid/dex/model/DexMethod$$ExternalSyntheticLambda14;-><init>(I)V

    invoke-static {p0, v0}, Lcom/reandroid/utils/collection/FilterIterator;->of(Ljava/util/Iterator;Ljava/util/function/Predicate;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0

    .line 293
    :cond_0
    invoke-static {}, Lcom/reandroid/utils/collection/EmptyIterator;->of()Lcom/reandroid/utils/collection/EmptyIterator;

    move-result-object p0

    return-object p0
.end method

.method public getInstructionsWithOpcode(Lcom/reandroid/dex/ins/Opcode;)Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/ins/Opcode<",
            "*>;)",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/model/DexInstruction;",
            ">;"
        }
    .end annotation

    .line 255
    new-instance v0, Lcom/reandroid/dex/model/DexMethod$$ExternalSyntheticLambda6;

    invoke-direct {v0, p1}, Lcom/reandroid/dex/model/DexMethod$$ExternalSyntheticLambda6;-><init>(Lcom/reandroid/dex/ins/Opcode;)V

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/model/DexMethod;->getInstructionsIfOpcode(Ljava/util/function/Predicate;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public getInstructionsWithOpcode(Lcom/reandroid/dex/ins/Opcode;Lcom/reandroid/dex/ins/Opcode;)Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/ins/Opcode<",
            "*>;",
            "Lcom/reandroid/dex/ins/Opcode<",
            "*>;)",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/model/DexInstruction;",
            ">;"
        }
    .end annotation

    .line 258
    new-instance v0, Lcom/reandroid/dex/model/DexMethod$$ExternalSyntheticLambda1;

    invoke-direct {v0, p1, p2}, Lcom/reandroid/dex/model/DexMethod$$ExternalSyntheticLambda1;-><init>(Lcom/reandroid/dex/ins/Opcode;Lcom/reandroid/dex/ins/Opcode;)V

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/model/DexMethod;->getInstructionsIfOpcode(Ljava/util/function/Predicate;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic getKey()Lcom/reandroid/dex/key/MemberKey;
    .locals 0

    .line 51
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexMethod;->getKey()Lcom/reandroid/dex/key/MethodKey;

    move-result-object p0

    return-object p0
.end method

.method public getKey()Lcom/reandroid/dex/key/MethodKey;
    .locals 0

    .line 439
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexMethod;->getId()Lcom/reandroid/dex/id/MethodId;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/id/MethodId;->getKey()Lcom/reandroid/dex/key/MethodKey;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic getKey()Lcom/reandroid/dex/key/ProgramKey;
    .locals 0

    .line 51
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexMethod;->getKey()Lcom/reandroid/dex/key/MethodKey;

    move-result-object p0

    return-object p0
.end method

.method public getLocalFreeRegisters(I)Ljava/util/List;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Ljava/util/List<",
            "Lcom/reandroid/dex/common/Register;",
            ">;"
        }
    .end annotation

    .line 361
    invoke-direct {p0}, Lcom/reandroid/dex/model/DexMethod;->getInstructionList()Lcom/reandroid/dex/data/InstructionList;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 363
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/data/InstructionList;->getLocalFreeRegisters(I)Ljava/util/List;

    move-result-object p0

    return-object p0

    .line 365
    :cond_0
    invoke-static {}, Lcom/reandroid/utils/collection/EmptyList;->of()Lcom/reandroid/utils/collection/EmptyList;

    move-result-object p0

    return-object p0
.end method

.method public getLocalRegistersCount()I
    .locals 0

    .line 415
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexMethod;->getRegistersTable()Lcom/reandroid/dex/common/RegistersTable;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 417
    invoke-interface {p0}, Lcom/reandroid/dex/common/RegistersTable;->getLocalRegistersCount()I

    move-result p0

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public getName()Ljava/lang/String;
    .locals 0

    .line 184
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexMethod;->getDefinition()Lcom/reandroid/dex/data/MethodDef;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/data/MethodDef;->getName()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getOrCreateRegistersTable()Lcom/reandroid/dex/common/RegistersTable;
    .locals 0

    .line 358
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexMethod;->getDefinition()Lcom/reandroid/dex/data/MethodDef;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/data/MethodDef;->getOrCreateCodeItem()Lcom/reandroid/dex/data/CodeItem;

    move-result-object p0

    return-object p0
.end method

.method public getOverriding()Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/model/DexMethod;",
            ">;"
        }
    .end annotation

    .line 91
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexMethod;->getExtending()Ljava/util/Iterator;

    move-result-object v0

    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexMethod;->getImplementations()Ljava/util/Iterator;

    move-result-object p0

    invoke-static {v0, p0}, Lcom/reandroid/utils/collection/CombiningIterator;->two(Ljava/util/Iterator;Ljava/util/Iterator;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public getOverridingKeys()Ljava/util/Iterator;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/key/MethodKey;",
            ">;"
        }
    .end annotation

    .line 178
    new-instance v0, Lcom/reandroid/utils/collection/MergingIterator;

    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexMethod;->getDexClass()Lcom/reandroid/dex/model/DexClass;

    move-result-object v1

    invoke-virtual {v1}, Lcom/reandroid/dex/model/DexClass;->getOverriding()Ljava/util/Iterator;

    move-result-object v1

    new-instance v2, Lcom/reandroid/dex/model/DexMethod$$ExternalSyntheticLambda12;

    invoke-direct {v2, p0}, Lcom/reandroid/dex/model/DexMethod$$ExternalSyntheticLambda12;-><init>(Lcom/reandroid/dex/model/DexMethod;)V

    invoke-static {v1, v2}, Lcom/reandroid/utils/collection/ComputeIterator;->of(Ljava/util/Iterator;Ljava/util/function/Function;)Ljava/util/Iterator;

    move-result-object p0

    invoke-direct {v0, p0}, Lcom/reandroid/utils/collection/MergingIterator;-><init>(Ljava/util/Iterator;)V

    return-object v0
.end method

.method public getParameter(I)Lcom/reandroid/dex/model/DexMethodParameter;
    .locals 1

    .line 475
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexMethod;->getDefinition()Lcom/reandroid/dex/data/MethodDef;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/reandroid/dex/data/MethodDef;->getParameter(I)Lcom/reandroid/dex/data/MethodParameterDef;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/reandroid/dex/model/DexMethodParameter;->create(Lcom/reandroid/dex/model/DexMethod;Lcom/reandroid/dex/data/MethodParameterDef;)Lcom/reandroid/dex/model/DexMethodParameter;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic getParameter(I)Lcom/reandroid/dex/program/MethodParameter;
    .locals 0

    .line 51
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/model/DexMethod;->getParameter(I)Lcom/reandroid/dex/model/DexMethodParameter;

    move-result-object p0

    return-object p0
.end method

.method public getParameterRegistersCount()I
    .locals 0

    .line 407
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexMethod;->getRegistersTable()Lcom/reandroid/dex/common/RegistersTable;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 409
    invoke-interface {p0}, Lcom/reandroid/dex/common/RegistersTable;->getParameterRegistersCount()I

    move-result p0

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public getParameters()Ljava/util/Iterator;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/model/DexMethodParameter;",
            ">;"
        }
    .end annotation

    .line 479
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexMethod;->getDefinition()Lcom/reandroid/dex/data/MethodDef;

    move-result-object v0

    invoke-virtual {v0}, Lcom/reandroid/dex/data/MethodDef;->getParameters()Ljava/util/Iterator;

    move-result-object v0

    new-instance v1, Lcom/reandroid/dex/model/DexMethod$$ExternalSyntheticLambda11;

    invoke-direct {v1, p0}, Lcom/reandroid/dex/model/DexMethod$$ExternalSyntheticLambda11;-><init>(Lcom/reandroid/dex/model/DexMethod;)V

    invoke-static {v0, v1}, Lcom/reandroid/utils/collection/ComputeIterator;->of(Ljava/util/Iterator;Ljava/util/function/Function;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public getParametersCount()I
    .locals 0

    .line 471
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexMethod;->getDefinition()Lcom/reandroid/dex/data/MethodDef;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/data/MethodDef;->getParametersCount()I

    move-result p0

    return p0
.end method

.method public getRegistersCount()I
    .locals 0

    .line 399
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexMethod;->getRegistersTable()Lcom/reandroid/dex/common/RegistersTable;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 401
    invoke-interface {p0}, Lcom/reandroid/dex/common/RegistersTable;->getRegistersCount()I

    move-result p0

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public getRegistersTable()Lcom/reandroid/dex/common/RegistersTable;
    .locals 0

    .line 355
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexMethod;->getDefinition()Lcom/reandroid/dex/data/MethodDef;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/data/MethodDef;->getCodeItem()Lcom/reandroid/dex/data/CodeItem;

    move-result-object p0

    return-object p0
.end method

.method public getSuperMethod()Lcom/reandroid/dex/model/DexMethod;
    .locals 0

    .line 83
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexMethod;->getSuperMethods()Ljava/util/Iterator;

    move-result-object p0

    invoke-static {p0}, Lcom/reandroid/utils/collection/CollectionUtil;->getFirst(Ljava/util/Iterator;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/model/DexMethod;

    return-object p0
.end method

.method public getSuperMethods()Ljava/util/Iterator;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/model/DexMethod;",
            ">;"
        }
    .end annotation

    .line 86
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexMethod;->getKey()Lcom/reandroid/dex/key/MethodKey;

    move-result-object v0

    .line 87
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexMethod;->getDexClass()Lcom/reandroid/dex/model/DexClass;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexClass;->getSuperTypes()Ljava/util/Iterator;

    move-result-object p0

    new-instance v1, Lcom/reandroid/dex/model/DexMethod$$ExternalSyntheticLambda4;

    invoke-direct {v1, v0}, Lcom/reandroid/dex/model/DexMethod$$ExternalSyntheticLambda4;-><init>(Lcom/reandroid/dex/key/MethodKey;)V

    invoke-static {p0, v1}, Lcom/reandroid/utils/collection/ComputeIterator;->of(Ljava/util/Iterator;Ljava/util/function/Function;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public hasDebugInfo()Z
    .locals 0

    .line 454
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexMethod;->getDefinition()Lcom/reandroid/dex/data/MethodDef;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/data/MethodDef;->hasDebugInfo()Z

    move-result p0

    return p0
.end method

.method public hasDebugSequence()Z
    .locals 0

    .line 457
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexMethod;->getDefinition()Lcom/reandroid/dex/data/MethodDef;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/data/MethodDef;->hasDebugSequence()Z

    move-result p0

    return p0
.end method

.method public hasParameter(I)Z
    .locals 0

    .line 487
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexMethod;->getDefinition()Lcom/reandroid/dex/data/MethodDef;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/data/MethodDef;->hasParameter(I)Z

    move-result p0

    return p0
.end method

.method synthetic lambda$getExtending$3$com-reandroid-dex-model-DexMethod(Lcom/reandroid/dex/model/DexClass;)Ljava/util/Iterator;
    .locals 0

    .line 171
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexMethod;->getKey()Lcom/reandroid/dex/key/MethodKey;

    move-result-object p0

    invoke-virtual {p1, p0}, Lcom/reandroid/dex/model/DexClass;->getExtending(Lcom/reandroid/dex/key/MethodKey;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method synthetic lambda$getImplementations$4$com-reandroid-dex-model-DexMethod(Lcom/reandroid/dex/model/DexClass;)Ljava/util/Iterator;
    .locals 0

    .line 175
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexMethod;->getKey()Lcom/reandroid/dex/key/MethodKey;

    move-result-object p0

    invoke-virtual {p1, p0}, Lcom/reandroid/dex/model/DexClass;->getImplementations(Lcom/reandroid/dex/key/MethodKey;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method synthetic lambda$getOverridingKeys$5$com-reandroid-dex-model-DexMethod(Lcom/reandroid/dex/model/DexClass;)Ljava/util/Iterator;
    .locals 0

    .line 179
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexMethod;->getKey()Lcom/reandroid/dex/key/MethodKey;

    move-result-object p0

    invoke-virtual {p1, p0}, Lcom/reandroid/dex/model/DexClass;->getOverridingKeys(Lcom/reandroid/dex/key/MethodKey;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method synthetic lambda$getParameters$15$com-reandroid-dex-model-DexMethod(Lcom/reandroid/dex/data/MethodParameterDef;)Lcom/reandroid/dex/model/DexMethodParameter;
    .locals 0

    .line 480
    invoke-static {p0, p1}, Lcom/reandroid/dex/model/DexMethodParameter;->create(Lcom/reandroid/dex/model/DexMethod;Lcom/reandroid/dex/data/MethodParameterDef;)Lcom/reandroid/dex/model/DexMethodParameter;

    move-result-object p0

    return-object p0
.end method

.method public parseInstruction(ILcom/reandroid/dex/smali/SmaliReader;)Lcom/reandroid/dex/model/DexInstruction;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 341
    new-instance v0, Lcom/reandroid/dex/smali/model/SmaliInstruction;

    invoke-direct {v0}, Lcom/reandroid/dex/smali/model/SmaliInstruction;-><init>()V

    .line 342
    invoke-virtual {v0, p2}, Lcom/reandroid/dex/smali/model/SmaliInstruction;->parse(Lcom/reandroid/dex/smali/SmaliReader;)V

    .line 343
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexMethod;->getDefinition()Lcom/reandroid/dex/data/MethodDef;

    move-result-object p2

    invoke-virtual {p2}, Lcom/reandroid/dex/data/MethodDef;->getOrCreateInstructionList()Lcom/reandroid/dex/data/InstructionList;

    move-result-object p2

    .line 344
    invoke-virtual {v0}, Lcom/reandroid/dex/smali/model/SmaliInstruction;->getOpcode()Lcom/reandroid/dex/ins/Opcode;

    move-result-object v1

    invoke-virtual {p2, p1, v1}, Lcom/reandroid/dex/data/InstructionList;->createAt(ILcom/reandroid/dex/ins/Opcode;)Lcom/reandroid/dex/ins/Ins;

    move-result-object p1

    .line 345
    invoke-virtual {p1, v0}, Lcom/reandroid/dex/ins/Ins;->fromSmali(Lcom/reandroid/dex/smali/model/SmaliInstruction;)V

    .line 346
    invoke-direct {p0, p1}, Lcom/reandroid/dex/model/DexMethod;->create(Lcom/reandroid/dex/ins/Ins;)Lcom/reandroid/dex/model/DexInstruction;

    move-result-object p0

    return-object p0
.end method

.method public parseInstruction(Lcom/reandroid/dex/smali/SmaliReader;)Lcom/reandroid/dex/model/DexInstruction;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 337
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexMethod;->getInstructionsCount()I

    move-result v0

    .line 338
    invoke-virtual {p0, v0, p1}, Lcom/reandroid/dex/model/DexMethod;->parseInstruction(ILcom/reandroid/dex/smali/SmaliReader;)Lcom/reandroid/dex/model/DexInstruction;

    move-result-object p0

    return-object p0
.end method

.method public parseInstruction(Ljava/lang/String;)Lcom/reandroid/dex/model/DexInstruction;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 334
    invoke-static {p1}, Lcom/reandroid/dex/smali/SmaliReader;->of(Ljava/lang/String;)Lcom/reandroid/dex/smali/SmaliReader;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/model/DexMethod;->parseInstruction(Lcom/reandroid/dex/smali/SmaliReader;)Lcom/reandroid/dex/model/DexInstruction;

    move-result-object p0

    return-object p0
.end method

.method public refresh()V
    .locals 1

    .line 497
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexMethod;->isRemoved()Z

    move-result v0

    if-nez v0, :cond_0

    .line 498
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexMethod;->getDefinition()Lcom/reandroid/dex/data/MethodDef;

    move-result-object p0

    .line 499
    invoke-virtual {p0}, Lcom/reandroid/dex/data/MethodDef;->refresh()V

    .line 500
    invoke-virtual {p0}, Lcom/reandroid/dex/data/MethodDef;->getInstructionList()Lcom/reandroid/dex/data/InstructionList;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 502
    invoke-virtual {p0}, Lcom/reandroid/dex/data/InstructionList;->refresh()V

    :cond_0
    return-void
.end method

.method public refreshParameterRegistersCount()I
    .locals 2

    .line 381
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexMethod;->getRegistersTable()Lcom/reandroid/dex/common/RegistersTable;

    move-result-object v0

    if-nez v0, :cond_0

    const/4 p0, 0x0

    return p0

    .line 385
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexMethod;->getKey()Lcom/reandroid/dex/key/MethodKey;

    move-result-object v1

    invoke-virtual {v1}, Lcom/reandroid/dex/key/MethodKey;->getParameterRegistersCount()I

    move-result v1

    .line 386
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexMethod;->isStatic()Z

    move-result p0

    if-nez p0, :cond_1

    add-int/lit8 v1, v1, 0x1

    .line 389
    :cond_1
    invoke-interface {v0}, Lcom/reandroid/dex/common/RegistersTable;->getLocalRegistersCount()I

    move-result p0

    .line 390
    invoke-interface {v0, v1}, Lcom/reandroid/dex/common/RegistersTable;->setParameterRegistersCount(I)V

    add-int/2addr p0, v1

    .line 391
    invoke-interface {v0, p0}, Lcom/reandroid/dex/common/RegistersTable;->setRegistersCount(I)V

    return v1
.end method

.method public removeParameter(I)V
    .locals 0

    .line 484
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexMethod;->getDefinition()Lcom/reandroid/dex/data/MethodDef;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/data/MethodDef;->removeParameter(I)V

    return-void
.end method

.method public removeSelf()V
    .locals 0

    .line 492
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexMethod;->getDefinition()Lcom/reandroid/dex/data/MethodDef;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/data/MethodDef;->removeSelf()V

    return-void
.end method

.method setEditIndex(I)V
    .locals 0

    .line 300
    iput p1, p0, Lcom/reandroid/dex/model/DexMethod;->mEditIndex:I

    return-void
.end method

.method public setHiddenApiFlagsValue(I)V
    .locals 0

    .line 466
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexMethod;->getDefinition()Lcom/reandroid/dex/data/MethodDef;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/data/MethodDef;->setHiddenApiFlagsValue(I)V

    return-void
.end method

.method public setLocalRegistersCount(I)V
    .locals 1

    .line 428
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexMethod;->getDefinition()Lcom/reandroid/dex/data/MethodDef;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/data/MethodDef;->getOrCreateCodeItem()Lcom/reandroid/dex/data/CodeItem;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 430
    invoke-virtual {p0}, Lcom/reandroid/dex/data/CodeItem;->getParameterRegistersCount()I

    move-result v0

    add-int/2addr v0, p1

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/data/CodeItem;->setRegistersCount(I)V

    :cond_0
    return-void
.end method

.method public setName(Ljava/lang/String;)V
    .locals 0

    .line 187
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexMethod;->getDefinition()Lcom/reandroid/dex/data/MethodDef;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/data/MethodDef;->setName(Ljava/lang/String;)V

    return-void
.end method

.method public setParameterRegistersCount(I)V
    .locals 0

    .line 422
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexMethod;->getDefinition()Lcom/reandroid/dex/data/MethodDef;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/data/MethodDef;->getOrCreateCodeItem()Lcom/reandroid/dex/data/CodeItem;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 424
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/data/CodeItem;->setParameterRegistersCount(I)V

    :cond_0
    return-void
.end method
