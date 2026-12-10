.class public Lcom/reandroid/graph/BackwardConstValuesFinder;
.super Ljava/lang/Object;
.source "BackwardConstValuesFinder.java"


# instance fields
.field private final mDiscoveredAddresses:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private mResults:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/reandroid/dex/model/DexInstruction;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 37
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 38
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lcom/reandroid/graph/BackwardConstValuesFinder;->mDiscoveredAddresses:Ljava/util/Set;

    return-void
.end method

.method private addDiscovered(Lcom/reandroid/dex/model/DexInstruction;)Z
    .locals 0

    if-eqz p1, :cond_0

    .line 168
    iget-object p0, p0, Lcom/reandroid/graph/BackwardConstValuesFinder;->mDiscoveredAddresses:Ljava/util/Set;

    invoke-virtual {p1}, Lcom/reandroid/dex/model/DexInstruction;->getAddress()I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {p0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result p0

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method private addResult(Lcom/reandroid/dex/model/DexInstruction;)V
    .locals 2

    if-eqz p1, :cond_1

    .line 158
    iget-object v0, p0, Lcom/reandroid/graph/BackwardConstValuesFinder;->mResults:Ljava/util/List;

    if-nez v0, :cond_0

    .line 160
    new-instance v0, Lcom/reandroid/utils/collection/ArrayCollection;

    const/4 v1, 0x2

    invoke-direct {v0, v1}, Lcom/reandroid/utils/collection/ArrayCollection;-><init>(I)V

    .line 161
    iput-object v0, p0, Lcom/reandroid/graph/BackwardConstValuesFinder;->mResults:Ljava/util/List;

    .line 163
    :cond_0
    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_1
    return-void
.end method

.method private getResults()Ljava/util/List;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/reandroid/dex/model/DexInstruction;",
            ">;"
        }
    .end annotation

    .line 149
    iget-object p0, p0, Lcom/reandroid/graph/BackwardConstValuesFinder;->mResults:Ljava/util/List;

    if-nez p0, :cond_0

    .line 151
    invoke-static {}, Lcom/reandroid/utils/collection/EmptyList;->of()Lcom/reandroid/utils/collection/EmptyList;

    move-result-object p0

    :cond_0
    return-object p0
.end method

.method private getTryForCatchPoint(Lcom/reandroid/dex/model/DexInstruction;)Ljava/util/Iterator;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/model/DexInstruction;",
            ")",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/model/DexInstruction;",
            ">;"
        }
    .end annotation

    .line 140
    invoke-virtual {p1}, Lcom/reandroid/dex/model/DexInstruction;->getTargetingCatches()Ljava/util/Iterator;

    move-result-object p0

    new-instance p1, Lcom/reandroid/graph/BackwardConstValuesFinder$$ExternalSyntheticLambda0;

    invoke-direct {p1}, Lcom/reandroid/graph/BackwardConstValuesFinder$$ExternalSyntheticLambda0;-><init>()V

    invoke-static {p0, p1}, Lcom/reandroid/utils/collection/ComputeIterator;->of(Ljava/util/Iterator;Ljava/util/function/Function;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method static synthetic lambda$getTryForCatchPoint$0(Lcom/reandroid/dex/model/DexCatch;)Lcom/reandroid/dex/model/DexInstruction;
    .locals 0

    .line 141
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexCatch;->getDexTry()Lcom/reandroid/dex/model/DexTry;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexTry;->getFirst()Lcom/reandroid/dex/model/DexInstruction;

    move-result-object p0

    return-object p0
.end method

.method private reset()V
    .locals 1

    const/4 v0, 0x0

    .line 145
    iput-object v0, p0, Lcom/reandroid/graph/BackwardConstValuesFinder;->mResults:Ljava/util/List;

    .line 146
    iget-object p0, p0, Lcom/reandroid/graph/BackwardConstValuesFinder;->mDiscoveredAddresses:Ljava/util/Set;

    invoke-interface {p0}, Ljava/util/Set;->clear()V

    return-void
.end method

.method private scanPrevious(Lcom/reandroid/dex/model/DexInstruction;IZ)V
    .locals 3

    .line 106
    invoke-direct {p0, p1}, Lcom/reandroid/graph/BackwardConstValuesFinder;->addDiscovered(Lcom/reandroid/dex/model/DexInstruction;)Z

    move-result v0

    if-eqz v0, :cond_6

    .line 109
    invoke-virtual {p1}, Lcom/reandroid/dex/model/DexInstruction;->isReturn()Z

    move-result v0

    if-nez v0, :cond_6

    sget-object v0, Lcom/reandroid/dex/ins/Opcode;->THROW:Lcom/reandroid/dex/ins/Opcode;

    invoke-virtual {p1, v0}, Lcom/reandroid/dex/model/DexInstruction;->is(Lcom/reandroid/dex/ins/Opcode;)Z

    move-result v0

    if-nez v0, :cond_6

    if-nez p3, :cond_0

    .line 112
    invoke-virtual {p1}, Lcom/reandroid/dex/model/DexInstruction;->isGoto()Z

    move-result p3

    if-nez p3, :cond_6

    .line 115
    :cond_0
    sget-object p3, Lcom/reandroid/dex/common/RegisterType;->WRITE:Lcom/reandroid/dex/common/RegisterType;

    invoke-virtual {p1, p2, p3}, Lcom/reandroid/dex/model/DexInstruction;->usesRegister(ILcom/reandroid/dex/common/RegisterType;)Z

    move-result p3

    const/4 v0, 0x1

    if-eqz p3, :cond_2

    .line 116
    invoke-virtual {p1}, Lcom/reandroid/dex/model/DexInstruction;->isMove()Z

    move-result p2

    if-eqz p2, :cond_1

    .line 117
    invoke-virtual {p1, v0}, Lcom/reandroid/dex/model/DexInstruction;->getRegister(I)I

    move-result p2

    goto :goto_0

    .line 119
    :cond_1
    invoke-direct {p0, p1}, Lcom/reandroid/graph/BackwardConstValuesFinder;->addResult(Lcom/reandroid/dex/model/DexInstruction;)V

    return-void

    .line 124
    :cond_2
    :goto_0
    invoke-direct {p0, p1}, Lcom/reandroid/graph/BackwardConstValuesFinder;->getTryForCatchPoint(Lcom/reandroid/dex/model/DexInstruction;)Ljava/util/Iterator;

    move-result-object p3

    .line 125
    :goto_1
    invoke-interface {p3}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_3

    .line 126
    invoke-interface {p3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/reandroid/dex/model/DexInstruction;

    invoke-direct {p0, v1, p2, v2}, Lcom/reandroid/graph/BackwardConstValuesFinder;->scanPrevious(Lcom/reandroid/dex/model/DexInstruction;IZ)V

    goto :goto_1

    .line 128
    :cond_3
    invoke-virtual {p1}, Lcom/reandroid/dex/model/DexInstruction;->getTargetingInstructions()Ljava/util/Iterator;

    move-result-object p3

    .line 129
    :goto_2
    invoke-interface {p3}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_4

    .line 130
    invoke-interface {p3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/reandroid/dex/model/DexInstruction;

    invoke-direct {p0, v1, p2, v0}, Lcom/reandroid/graph/BackwardConstValuesFinder;->scanPrevious(Lcom/reandroid/dex/model/DexInstruction;IZ)V

    goto :goto_2

    .line 132
    :cond_4
    invoke-virtual {p1}, Lcom/reandroid/dex/model/DexInstruction;->getTargetingSwitch()Lcom/reandroid/dex/model/DexInstruction;

    move-result-object p3

    if-eqz p3, :cond_5

    .line 134
    invoke-direct {p0, p3, p2, v2}, Lcom/reandroid/graph/BackwardConstValuesFinder;->scanPrevious(Lcom/reandroid/dex/model/DexInstruction;IZ)V

    return-void

    .line 137
    :cond_5
    invoke-virtual {p1}, Lcom/reandroid/dex/model/DexInstruction;->getPrevious()Lcom/reandroid/dex/model/DexInstruction;

    move-result-object p1

    invoke-direct {p0, p1, p2, v2}, Lcom/reandroid/graph/BackwardConstValuesFinder;->scanPrevious(Lcom/reandroid/dex/model/DexInstruction;IZ)V

    :cond_6
    return-void
.end method


# virtual methods
.method public findConstValues(ILcom/reandroid/dex/model/DexInstruction;)[Ljava/lang/Object;
    .locals 3

    .line 50
    invoke-virtual {p2}, Lcom/reandroid/dex/model/DexInstruction;->isMethodInvoke()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 51
    invoke-virtual {p2}, Lcom/reandroid/dex/model/DexInstruction;->getKeyAsMethod()Lcom/reandroid/dex/key/MethodKey;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/reandroid/dex/key/MethodKey;->getParameter(I)Lcom/reandroid/dex/key/TypeKey;

    move-result-object v0

    goto :goto_0

    .line 52
    :cond_0
    invoke-virtual {p2}, Lcom/reandroid/dex/model/DexInstruction;->isFieldOp()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 53
    invoke-virtual {p2}, Lcom/reandroid/dex/model/DexInstruction;->getKeyAsField()Lcom/reandroid/dex/key/FieldKey;

    move-result-object v0

    invoke-virtual {v0}, Lcom/reandroid/dex/key/FieldKey;->getType()Lcom/reandroid/dex/key/TypeKey;

    move-result-object v0

    goto :goto_0

    .line 54
    :cond_1
    sget-object v0, Lcom/reandroid/dex/ins/Opcode;->FILLED_NEW_ARRAY:Lcom/reandroid/dex/ins/Opcode;

    invoke-virtual {p2, v0}, Lcom/reandroid/dex/model/DexInstruction;->is(Lcom/reandroid/dex/ins/Opcode;)Z

    move-result v0

    if-nez v0, :cond_4

    sget-object v0, Lcom/reandroid/dex/ins/Opcode;->FILLED_NEW_ARRAY_RANGE:Lcom/reandroid/dex/ins/Opcode;

    invoke-virtual {p2, v0}, Lcom/reandroid/dex/model/DexInstruction;->is(Lcom/reandroid/dex/ins/Opcode;)Z

    move-result v0

    if-nez v0, :cond_4

    .line 56
    invoke-virtual {p2}, Lcom/reandroid/dex/model/DexInstruction;->isArrayOp()Z

    move-result v0

    if-eqz v0, :cond_3

    const/4 v0, 0x2

    if-ne p1, v0, :cond_2

    .line 58
    sget-object v0, Lcom/reandroid/dex/key/TypeKey;->TYPE_I:Lcom/reandroid/dex/key/TypeKey;

    goto :goto_0

    .line 60
    :cond_2
    invoke-virtual {p2}, Lcom/reandroid/dex/model/DexInstruction;->getOpcode()Lcom/reandroid/dex/ins/Opcode;

    move-result-object v0

    invoke-static {v0}, Lcom/reandroid/dex/ins/Opcode;->typeOfArrayOperation(Lcom/reandroid/dex/ins/Opcode;)Lcom/reandroid/dex/key/TypeKey;

    move-result-object v0

    const/4 v2, 0x1

    if-ne p1, v2, :cond_5

    if-eqz v0, :cond_5

    .line 62
    invoke-virtual {v0, v2}, Lcom/reandroid/dex/key/TypeKey;->setArrayDimension(I)Lcom/reandroid/dex/key/TypeKey;

    move-result-object v0

    goto :goto_0

    :cond_3
    const/4 v0, 0x0

    goto :goto_0

    .line 55
    :cond_4
    invoke-virtual {p2}, Lcom/reandroid/dex/model/DexInstruction;->getKey()Lcom/reandroid/dex/key/Key;

    move-result-object v0

    check-cast v0, Lcom/reandroid/dex/key/TypeKey;

    invoke-virtual {v0, v1}, Lcom/reandroid/dex/key/TypeKey;->setArrayDimension(I)Lcom/reandroid/dex/key/TypeKey;

    move-result-object v0

    .line 69
    :cond_5
    :goto_0
    invoke-virtual {p0, p2, p1}, Lcom/reandroid/graph/BackwardConstValuesFinder;->findForParameter(Lcom/reandroid/dex/model/DexInstruction;I)Ljava/util/List;

    move-result-object p0

    .line 70
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result p1

    .line 71
    new-array p2, p1, [Ljava/lang/Object;

    :goto_1
    if-ge v1, p1, :cond_6

    .line 73
    invoke-interface {p0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/reandroid/dex/model/DexInstruction;

    invoke-virtual {v2, v0}, Lcom/reandroid/dex/model/DexInstruction;->getAsConstValue(Lcom/reandroid/dex/key/TypeKey;)Ljava/lang/Object;

    move-result-object v2

    aput-object v2, p2, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    :cond_6
    return-object p2
.end method

.method public findForParameter(Lcom/reandroid/dex/model/DexInstruction;I)Ljava/util/List;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/model/DexInstruction;",
            "I)",
            "Ljava/util/List<",
            "Lcom/reandroid/dex/model/DexInstruction;",
            ">;"
        }
    .end annotation

    if-ltz p2, :cond_3

    .line 78
    invoke-virtual {p1}, Lcom/reandroid/dex/model/DexInstruction;->getRegistersCount()I

    move-result v0

    if-gt p2, v0, :cond_3

    .line 83
    invoke-virtual {p1}, Lcom/reandroid/dex/model/DexInstruction;->isMethodInvoke()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 84
    invoke-virtual {p1}, Lcom/reandroid/dex/model/DexInstruction;->getKeyAsMethod()Lcom/reandroid/dex/key/MethodKey;

    move-result-object v0

    .line 85
    invoke-virtual {v0, p2}, Lcom/reandroid/dex/key/MethodKey;->getRegister(I)I

    move-result v0

    .line 86
    invoke-virtual {p1}, Lcom/reandroid/dex/model/DexInstruction;->isMethodInvokeStatic()Z

    move-result v1

    if-nez v1, :cond_1

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    move v0, p2

    .line 90
    :cond_1
    :goto_0
    invoke-virtual {p1, v0}, Lcom/reandroid/dex/model/DexInstruction;->getRegister(I)I

    move-result v0

    .line 91
    sget-object v1, Lcom/reandroid/dex/common/RegisterType;->READ:Lcom/reandroid/dex/common/RegisterType;

    invoke-virtual {p1, v0, v1}, Lcom/reandroid/dex/model/DexInstruction;->usesRegister(ILcom/reandroid/dex/common/RegisterType;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 95
    invoke-virtual {p0, p1, v0}, Lcom/reandroid/graph/BackwardConstValuesFinder;->findForRegister(Lcom/reandroid/dex/model/DexInstruction;I)Ljava/util/List;

    move-result-object p0

    return-object p0

    .line 92
    :cond_2
    new-instance p0, Ljava/lang/IllegalArgumentException;

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "Instruction doesn\'t read register at register index: "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 79
    :cond_3
    new-instance p0, Ljava/lang/IndexOutOfBoundsException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Invalid parameter index: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v0, ", expecting: 0 - "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    .line 80
    invoke-virtual {p1}, Lcom/reandroid/dex/model/DexInstruction;->getRegistersCount()I

    move-result p1

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IndexOutOfBoundsException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public findForRegister(Lcom/reandroid/dex/model/DexInstruction;I)Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/model/DexInstruction;",
            "I)",
            "Ljava/util/List<",
            "Lcom/reandroid/dex/model/DexInstruction;",
            ">;"
        }
    .end annotation

    .line 98
    invoke-direct {p0}, Lcom/reandroid/graph/BackwardConstValuesFinder;->reset()V

    const/4 v0, 0x0

    .line 99
    invoke-direct {p0, p1, p2, v0}, Lcom/reandroid/graph/BackwardConstValuesFinder;->scanPrevious(Lcom/reandroid/dex/model/DexInstruction;IZ)V

    .line 100
    invoke-direct {p0}, Lcom/reandroid/graph/BackwardConstValuesFinder;->getResults()Ljava/util/List;

    move-result-object p1

    .line 101
    invoke-direct {p0}, Lcom/reandroid/graph/BackwardConstValuesFinder;->reset()V

    return-object p1
.end method

.method public findSingleConstValue(ILcom/reandroid/dex/model/DexInstruction;)Ljava/lang/Object;
    .locals 0

    .line 42
    invoke-virtual {p0, p1, p2}, Lcom/reandroid/graph/BackwardConstValuesFinder;->findConstValues(ILcom/reandroid/dex/model/DexInstruction;)[Ljava/lang/Object;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 43
    array-length p1, p0

    const/4 p2, 0x1

    if-ne p1, p2, :cond_0

    const/4 p1, 0x0

    .line 44
    aget-object p0, p0, p1

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method
