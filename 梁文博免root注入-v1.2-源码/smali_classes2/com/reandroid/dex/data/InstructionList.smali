.class public Lcom/reandroid/dex/data/InstructionList;
.super Lcom/reandroid/arsc/container/FixedBlockContainer;

# interfaces
.implements Ljava/lang/Iterable;
.implements Lcom/reandroid/dex/smali/SmaliFormat;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/reandroid/arsc/container/FixedBlockContainer;",
        "Ljava/lang/Iterable<",
        "Lcom/reandroid/dex/ins/Ins;",
        ">;",
        "Lcom/reandroid/dex/smali/SmaliFormat;"
    }
.end annotation


# instance fields
.field private final blockAlign:Lcom/reandroid/dex/base/DexPositionAlign;

.field private final codeItem:Lcom/reandroid/dex/data/CodeItem;

.field private final insBlockList:Lcom/reandroid/dex/ins/InsBlockList;


# direct methods
.method public constructor <init>(Lcom/reandroid/dex/data/CodeItem;)V
    .locals 4

    const/4 v0, 0x2

    invoke-direct {p0, v0}, Lcom/reandroid/arsc/container/FixedBlockContainer;-><init>(I)V

    iput-object p1, p0, Lcom/reandroid/dex/data/InstructionList;->codeItem:Lcom/reandroid/dex/data/CodeItem;

    new-instance v0, Lcom/reandroid/dex/base/DexPositionAlign;

    invoke-direct {v0}, Lcom/reandroid/dex/base/DexPositionAlign;-><init>()V

    new-instance v1, Lcom/reandroid/dex/ins/InsBlockList;

    invoke-virtual {p1}, Lcom/reandroid/dex/data/CodeItem;->getInstructionCodeUnitsReference()Lcom/reandroid/arsc/item/IntegerReference;

    move-result-object v2

    invoke-virtual {p1}, Lcom/reandroid/dex/data/CodeItem;->getInstructionOutsReference()Lcom/reandroid/arsc/item/IntegerReference;

    move-result-object v3

    invoke-virtual {p1}, Lcom/reandroid/dex/data/CodeItem;->getExternalLabels()Ljava/lang/Iterable;

    move-result-object p1

    invoke-direct {v1, v0, v2, v3, p1}, Lcom/reandroid/dex/ins/InsBlockList;-><init>(Lcom/reandroid/arsc/item/AlignItem;Lcom/reandroid/arsc/item/IntegerReference;Lcom/reandroid/arsc/item/IntegerReference;Ljava/lang/Iterable;)V

    iput-object v1, p0, Lcom/reandroid/dex/data/InstructionList;->insBlockList:Lcom/reandroid/dex/ins/InsBlockList;

    iput-object v0, p0, Lcom/reandroid/dex/data/InstructionList;->blockAlign:Lcom/reandroid/dex/base/DexPositionAlign;

    const/4 p1, 0x0

    invoke-virtual {p0, p1, v1}, Lcom/reandroid/dex/data/InstructionList;->addChild(ILcom/reandroid/arsc/base/Block;)V

    const/4 p1, 0x1

    invoke-virtual {p0, p1, v0}, Lcom/reandroid/dex/data/InstructionList;->addChild(ILcom/reandroid/arsc/base/Block;)V

    return-void
.end method

.method private getInsBlockList()Lcom/reandroid/dex/ins/InsBlockList;
    .locals 0

    iget-object p0, p0, Lcom/reandroid/dex/data/InstructionList;->insBlockList:Lcom/reandroid/dex/ins/InsBlockList;

    return-object p0
.end method

.method private getRegistersIterators()Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/ins/RegistersIterator;",
            ">;"
        }
    .end annotation

    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/reandroid/dex/data/InstructionList;->getRegistersIterators(I)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method private getRegistersIterators(I)Ljava/util/Iterator;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/ins/RegistersIterator;",
            ">;"
        }
    .end annotation

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/data/InstructionList;->iterator(I)Ljava/util/Iterator;

    move-result-object p0

    new-instance p1, Lcom/reandroid/dex/data/InstructionList$$ExternalSyntheticLambda0;

    invoke-direct {p1}, Lcom/reandroid/dex/data/InstructionList$$ExternalSyntheticLambda0;-><init>()V

    invoke-static {p0, p1}, Lcom/reandroid/utils/collection/ComputeIterator;->of(Ljava/util/Iterator;Ljava/util/function/Function;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method static synthetic lambda$getRegistersIterators$1(Lcom/reandroid/dex/ins/Ins;)Lcom/reandroid/dex/ins/RegistersIterator;
    .locals 1

    instance-of v0, p0, Lcom/reandroid/dex/ins/SizeXIns;

    if-eqz v0, :cond_0

    check-cast p0, Lcom/reandroid/dex/ins/SizeXIns;

    invoke-virtual {p0}, Lcom/reandroid/dex/ins/SizeXIns;->getRegistersIterator()Lcom/reandroid/dex/ins/RegistersIterator;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method static synthetic lambda$iterator$2(Lcom/reandroid/dex/ins/Opcode;Ljava/util/function/Predicate;Lcom/reandroid/dex/ins/Ins;)Lcom/reandroid/dex/ins/Ins;
    .locals 2

    const/4 v0, 0x0

    if-eqz p2, :cond_1

    invoke-virtual {p2}, Lcom/reandroid/dex/ins/Ins;->getOpcode()Lcom/reandroid/dex/ins/Opcode;

    move-result-object v1

    if-ne v1, p0, :cond_1

    if-eqz p1, :cond_0

    invoke-interface {p1, p2}, Ljava/util/function/Predicate;->test(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_0

    return-object v0

    :cond_0
    return-object p2

    :cond_1
    return-object v0
.end method


# virtual methods
.method public add(ILcom/reandroid/dex/ins/Ins;)V
    .locals 1

    const/4 v0, 0x1

    invoke-virtual {p0, v0, p1, p2}, Lcom/reandroid/dex/data/InstructionList;->add(ZILcom/reandroid/dex/ins/Ins;)V

    return-void
.end method

.method public add(Lcom/reandroid/dex/ins/Ins;)V
    .locals 1

    invoke-direct {p0}, Lcom/reandroid/dex/data/InstructionList;->getInsBlockList()Lcom/reandroid/dex/ins/InsBlockList;

    move-result-object v0

    invoke-virtual {v0}, Lcom/reandroid/dex/ins/InsBlockList;->size()I

    move-result v0

    invoke-virtual {p0, v0, p1}, Lcom/reandroid/dex/data/InstructionList;->add(ILcom/reandroid/dex/ins/Ins;)V

    return-void
.end method

.method public add(ZILcom/reandroid/dex/ins/Ins;)V
    .locals 2

    invoke-direct {p0}, Lcom/reandroid/dex/data/InstructionList;->getInsBlockList()Lcom/reandroid/dex/ins/InsBlockList;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/ins/InsBlockList;->unlink()V

    invoke-virtual {p0, p2}, Lcom/reandroid/dex/ins/InsBlockList;->get(I)Lcom/reandroid/arsc/base/Block;

    move-result-object v0

    check-cast v0, Lcom/reandroid/dex/ins/Ins;

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/reandroid/dex/ins/InsBlockList;->linkLocked()Ljava/lang/Object;

    move-result-object v1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    invoke-virtual {p0, p2, p3}, Lcom/reandroid/dex/ins/InsBlockList;->add(ILcom/reandroid/arsc/base/Block;)V

    if-eqz p1, :cond_1

    if-eqz v0, :cond_1

    invoke-virtual {v0, p3}, Lcom/reandroid/dex/ins/Ins;->transferReferenceLabelsTo(Lcom/reandroid/dex/ins/Ins;)V

    :cond_1
    invoke-virtual {p0, v1}, Lcom/reandroid/dex/ins/InsBlockList;->unlinkLocked(Ljava/lang/Object;)V

    return-void
.end method

.method public addLocalRegisters(I)V
    .locals 1

    const/4 v0, 0x0

    invoke-virtual {p0, v0, p1}, Lcom/reandroid/dex/data/InstructionList;->addLocalRegisters(ZI)V

    return-void
.end method

.method public addLocalRegisters(ZI)V
    .locals 6

    invoke-virtual {p0}, Lcom/reandroid/dex/data/InstructionList;->getRegistersTable()Lcom/reandroid/dex/common/RegistersTable;

    move-result-object v0

    invoke-direct {p0}, Lcom/reandroid/dex/data/InstructionList;->getRegistersIterators()Ljava/util/Iterator;

    move-result-object p0

    :cond_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_4

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/reandroid/dex/ins/RegistersIterator;

    invoke-virtual {v1}, Lcom/reandroid/dex/ins/RegistersIterator;->isRange()Z

    move-result v2

    if-eqz v2, :cond_1

    const/4 v2, 0x1

    goto :goto_0

    :cond_1
    invoke-virtual {v1}, Lcom/reandroid/dex/ins/RegistersIterator;->size()I

    move-result v2

    :goto_0
    const/4 v3, 0x0

    :goto_1
    if-ge v3, v2, :cond_0

    invoke-virtual {v1, v3}, Lcom/reandroid/dex/ins/RegistersIterator;->get(I)Lcom/reandroid/dex/ins/RegisterReference;

    move-result-object v4

    if-nez p1, :cond_2

    invoke-virtual {v4}, Lcom/reandroid/dex/ins/RegisterReference;->isParameter()Z

    move-result v5

    if-eqz v5, :cond_3

    :cond_2
    invoke-virtual {v4}, Lcom/reandroid/dex/ins/RegisterReference;->getValue()I

    move-result v5

    add-int/2addr v5, p2

    invoke-virtual {v4, v5}, Lcom/reandroid/dex/ins/RegisterReference;->setRegisterValue(I)V

    :cond_3
    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    :cond_4
    invoke-interface {v0}, Lcom/reandroid/dex/common/RegistersTable;->getRegistersCount()I

    move-result p0

    add-int/2addr p0, p2

    invoke-interface {v0, p0}, Lcom/reandroid/dex/common/RegistersTable;->setRegistersCount(I)V

    return-void
.end method

.method public append(Lcom/reandroid/dex/smali/SmaliWriter;)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-direct {p0}, Lcom/reandroid/dex/data/InstructionList;->getInsBlockList()Lcom/reandroid/dex/ins/InsBlockList;

    move-result-object v0

    invoke-virtual {v0}, Lcom/reandroid/dex/ins/InsBlockList;->linkLocked()Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {p0}, Lcom/reandroid/dex/data/InstructionList;->getCodeLabels()Ljava/util/Iterator;

    move-result-object v2

    invoke-virtual {p1, v2}, Lcom/reandroid/dex/smali/SmaliWriter;->buildLabels(Ljava/util/Iterator;)V

    const/4 v2, 0x1

    invoke-virtual {p1, v2}, Lcom/reandroid/dex/smali/SmaliWriter;->setStateWritingInstructions(Z)V

    invoke-virtual {p0}, Lcom/reandroid/dex/data/InstructionList;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/reandroid/dex/ins/Ins;

    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliWriter;->newLine()V

    invoke-virtual {v3, p1}, Lcom/reandroid/dex/ins/Ins;->append(Lcom/reandroid/dex/smali/SmaliWriter;)V

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    invoke-virtual {p1, v2}, Lcom/reandroid/dex/smali/SmaliWriter;->setStateWritingInstructions(Z)V

    invoke-direct {p0}, Lcom/reandroid/dex/data/InstructionList;->getInsBlockList()Lcom/reandroid/dex/ins/InsBlockList;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/ins/InsBlockList;->getNullInstruction()Lcom/reandroid/dex/ins/NullInstruction;

    move-result-object p0

    if-eqz p0, :cond_1

    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliWriter;->newLine()V

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/ins/NullInstruction;->append(Lcom/reandroid/dex/smali/SmaliWriter;)V

    :cond_1
    invoke-virtual {v0, v1, v2}, Lcom/reandroid/dex/ins/InsBlockList;->unlink(Ljava/lang/Object;Z)V

    return-void
.end method

.method public arrayIterator()Ljava/util/Iterator;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/ins/Ins;",
            ">;"
        }
    .end annotation

    invoke-direct {p0}, Lcom/reandroid/dex/data/InstructionList;->getInsBlockList()Lcom/reandroid/dex/ins/InsBlockList;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/ins/InsBlockList;->arrayIterator()Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public canAddLocalRegisters(I)Z
    .locals 7

    invoke-virtual {p0}, Lcom/reandroid/dex/data/InstructionList;->getRegistersTable()Lcom/reandroid/dex/common/RegistersTable;

    move-result-object v0

    invoke-interface {v0}, Lcom/reandroid/dex/common/RegistersTable;->getRegistersCount()I

    move-result v0

    add-int/2addr v0, p1

    const/16 v1, 0xf

    const/4 v2, 0x1

    if-ge v0, v1, :cond_0

    return v2

    :cond_0
    invoke-direct {p0}, Lcom/reandroid/dex/data/InstructionList;->getRegistersIterators()Ljava/util/Iterator;

    move-result-object p0

    :cond_1
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_4

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/dex/ins/RegistersIterator;

    invoke-virtual {v0}, Lcom/reandroid/dex/ins/RegistersIterator;->isRange()Z

    move-result v1

    if-eqz v1, :cond_2

    move v1, v2

    goto :goto_0

    :cond_2
    invoke-virtual {v0}, Lcom/reandroid/dex/ins/RegistersIterator;->size()I

    move-result v1

    :goto_0
    const/4 v3, 0x0

    move v4, v3

    :goto_1
    if-ge v4, v1, :cond_1

    invoke-virtual {v0, v4}, Lcom/reandroid/dex/ins/RegistersIterator;->get(I)Lcom/reandroid/dex/ins/RegisterReference;

    move-result-object v5

    invoke-virtual {v5}, Lcom/reandroid/dex/ins/RegisterReference;->isParameter()Z

    move-result v6

    if-eqz v6, :cond_3

    invoke-virtual {v5}, Lcom/reandroid/dex/ins/RegisterReference;->getValue()I

    move-result v6

    add-int/2addr v6, p1

    invoke-virtual {v5}, Lcom/reandroid/dex/ins/RegisterReference;->getLimit()I

    move-result v5

    if-le v6, v5, :cond_3

    return v3

    :cond_3
    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    :cond_4
    return v2
.end method

.method public clonedIterator()Ljava/util/Iterator;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/ins/Ins;",
            ">;"
        }
    .end annotation

    invoke-direct {p0}, Lcom/reandroid/dex/data/InstructionList;->getInsBlockList()Lcom/reandroid/dex/ins/InsBlockList;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/ins/InsBlockList;->clonedIterator()Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public contains(Lcom/reandroid/dex/ins/Ins;)Z
    .locals 0

    invoke-direct {p0}, Lcom/reandroid/dex/data/InstructionList;->getInsBlockList()Lcom/reandroid/dex/ins/InsBlockList;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/ins/InsBlockList;->containsExact(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public createAt(ILcom/reandroid/dex/ins/Opcode;)Lcom/reandroid/dex/ins/Ins;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T1:",
            "Lcom/reandroid/dex/ins/Ins;",
            ">(I",
            "Lcom/reandroid/dex/ins/Opcode<",
            "TT1;>;)TT1;"
        }
    .end annotation

    const/4 v0, 0x1

    invoke-virtual {p0, v0, p1, p2}, Lcom/reandroid/dex/data/InstructionList;->createAt(ZILcom/reandroid/dex/ins/Opcode;)Lcom/reandroid/dex/ins/Ins;

    move-result-object p0

    return-object p0
.end method

.method public createAt(ZILcom/reandroid/dex/ins/Opcode;)Lcom/reandroid/dex/ins/Ins;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T1:",
            "Lcom/reandroid/dex/ins/Ins;",
            ">(ZI",
            "Lcom/reandroid/dex/ins/Opcode<",
            "TT1;>;)TT1;"
        }
    .end annotation

    invoke-virtual {p0}, Lcom/reandroid/dex/data/InstructionList;->getCount()I

    move-result v0

    if-ne p2, v0, :cond_0

    invoke-virtual {p0, p3}, Lcom/reandroid/dex/data/InstructionList;->createNext(Lcom/reandroid/dex/ins/Opcode;)Lcom/reandroid/dex/ins/Ins;

    move-result-object p0

    return-object p0

    :cond_0
    invoke-virtual {p3}, Lcom/reandroid/dex/ins/Opcode;->newInstance()Lcom/reandroid/dex/ins/Ins;

    move-result-object p3

    invoke-virtual {p0, p1, p2, p3}, Lcom/reandroid/dex/data/InstructionList;->add(ZILcom/reandroid/dex/ins/Ins;)V

    return-object p3
.end method

.method public createConstIntegerAt(III)Lcom/reandroid/dex/ins/ConstNumber;
    .locals 1

    const/16 v0, 0xf

    if-gt p2, v0, :cond_0

    const/4 v0, 0x7

    if-gt p3, v0, :cond_0

    const/4 v0, -0x7

    if-lt p3, v0, :cond_0

    sget-object v0, Lcom/reandroid/dex/ins/Opcode;->CONST_4:Lcom/reandroid/dex/ins/Opcode;

    invoke-virtual {p0, p1, v0}, Lcom/reandroid/dex/data/InstructionList;->createAt(ILcom/reandroid/dex/ins/Opcode;)Lcom/reandroid/dex/ins/Ins;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/ins/ConstNumber;

    goto :goto_0

    :cond_0
    const/16 v0, 0x7fff

    if-gt p3, v0, :cond_1

    const/16 v0, -0x7fff

    if-lt p3, v0, :cond_1

    sget-object v0, Lcom/reandroid/dex/ins/Opcode;->CONST_16:Lcom/reandroid/dex/ins/Opcode;

    invoke-virtual {p0, p1, v0}, Lcom/reandroid/dex/data/InstructionList;->createAt(ILcom/reandroid/dex/ins/Opcode;)Lcom/reandroid/dex/ins/Ins;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/ins/ConstNumber;

    goto :goto_0

    :cond_1
    const v0, 0xffff

    and-int/2addr v0, p3

    if-nez v0, :cond_2

    sget-object v0, Lcom/reandroid/dex/ins/Opcode;->CONST_HIGH16:Lcom/reandroid/dex/ins/Opcode;

    invoke-virtual {p0, p1, v0}, Lcom/reandroid/dex/data/InstructionList;->createAt(ILcom/reandroid/dex/ins/Opcode;)Lcom/reandroid/dex/ins/Ins;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/ins/ConstNumber;

    goto :goto_0

    :cond_2
    sget-object v0, Lcom/reandroid/dex/ins/Opcode;->CONST:Lcom/reandroid/dex/ins/Opcode;

    invoke-virtual {p0, p1, v0}, Lcom/reandroid/dex/data/InstructionList;->createAt(ILcom/reandroid/dex/ins/Opcode;)Lcom/reandroid/dex/ins/Ins;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/ins/ConstNumber;

    :goto_0
    invoke-interface {p0, p2}, Lcom/reandroid/dex/ins/ConstNumber;->setRegister(I)V

    invoke-interface {p0, p3}, Lcom/reandroid/dex/ins/ConstNumber;->set(I)V

    return-object p0
.end method

.method public createConstLongAt(IIJ)Lcom/reandroid/dex/ins/ConstNumberLong;
    .locals 4

    const-wide v0, 0xffff00000000L

    and-long/2addr v0, p3

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-nez v0, :cond_0

    sget-object v0, Lcom/reandroid/dex/ins/Opcode;->CONST_WIDE_HIGH16:Lcom/reandroid/dex/ins/Opcode;

    invoke-virtual {p0, p1, v0}, Lcom/reandroid/dex/data/InstructionList;->createAt(ILcom/reandroid/dex/ins/Opcode;)Lcom/reandroid/dex/ins/Ins;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/ins/ConstNumberLong;

    goto :goto_0

    :cond_0
    const-wide/32 v0, 0xffff

    and-long/2addr v0, p3

    cmp-long v0, v0, p3

    if-nez v0, :cond_1

    sget-object v0, Lcom/reandroid/dex/ins/Opcode;->CONST_WIDE_16:Lcom/reandroid/dex/ins/Opcode;

    invoke-virtual {p0, p1, v0}, Lcom/reandroid/dex/data/InstructionList;->createAt(ILcom/reandroid/dex/ins/Opcode;)Lcom/reandroid/dex/ins/Ins;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/ins/ConstNumberLong;

    goto :goto_0

    :cond_1
    const-wide v0, 0xffffffffL

    and-long/2addr v0, p3

    cmp-long v0, v0, p3

    if-nez v0, :cond_2

    sget-object v0, Lcom/reandroid/dex/ins/Opcode;->CONST_WIDE_32:Lcom/reandroid/dex/ins/Opcode;

    invoke-virtual {p0, p1, v0}, Lcom/reandroid/dex/data/InstructionList;->createAt(ILcom/reandroid/dex/ins/Opcode;)Lcom/reandroid/dex/ins/Ins;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/ins/ConstNumberLong;

    goto :goto_0

    :cond_2
    sget-object v0, Lcom/reandroid/dex/ins/Opcode;->CONST_WIDE:Lcom/reandroid/dex/ins/Opcode;

    invoke-virtual {p0, p1, v0}, Lcom/reandroid/dex/data/InstructionList;->createAt(ILcom/reandroid/dex/ins/Opcode;)Lcom/reandroid/dex/ins/Ins;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/ins/ConstNumberLong;

    :goto_0
    invoke-interface {p0, p2}, Lcom/reandroid/dex/ins/ConstNumberLong;->setRegister(I)V

    invoke-interface {p0, p3, p4}, Lcom/reandroid/dex/ins/ConstNumberLong;->set(J)V

    return-object p0
.end method

.method public createConstLongAt(IJ)Lcom/reandroid/dex/ins/ConstNumberLong;
    .locals 1

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0, p2, p3}, Lcom/reandroid/dex/data/InstructionList;->createConstLongAt(IIJ)Lcom/reandroid/dex/ins/ConstNumberLong;

    move-result-object p0

    return-object p0
.end method

.method public createNext(Lcom/reandroid/dex/ins/Opcode;)Lcom/reandroid/dex/ins/Ins;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T1:",
            "Lcom/reandroid/dex/ins/Ins;",
            ">(",
            "Lcom/reandroid/dex/ins/Opcode<",
            "TT1;>;)TT1;"
        }
    .end annotation

    invoke-virtual {p1}, Lcom/reandroid/dex/ins/Opcode;->newInstance()Lcom/reandroid/dex/ins/Ins;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/data/InstructionList;->add(Lcom/reandroid/dex/ins/Ins;)V

    return-object p1
.end method

.method public createStringAt(IILcom/reandroid/dex/key/StringKey;)Lcom/reandroid/dex/ins/ConstString;
    .locals 2

    invoke-virtual {p0}, Lcom/reandroid/dex/data/InstructionList;->getCodeItem()Lcom/reandroid/dex/data/CodeItem;

    move-result-object v0

    sget-object v1, Lcom/reandroid/dex/sections/SectionType;->STRING_ID:Lcom/reandroid/dex/sections/SectionType;

    invoke-virtual {v0, v1, p3}, Lcom/reandroid/dex/data/CodeItem;->getOrCreateSectionItem(Lcom/reandroid/dex/sections/SectionType;Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/common/SectionItem;

    move-result-object p3

    check-cast p3, Lcom/reandroid/dex/id/StringId;

    invoke-virtual {p3}, Lcom/reandroid/dex/id/StringId;->getIdx()I

    move-result v0

    const v1, 0xffff

    and-int/2addr v1, v0

    if-ne v1, v0, :cond_0

    sget-object v0, Lcom/reandroid/dex/ins/Opcode;->CONST_STRING:Lcom/reandroid/dex/ins/Opcode;

    invoke-virtual {p0, p1, v0}, Lcom/reandroid/dex/data/InstructionList;->createAt(ILcom/reandroid/dex/ins/Opcode;)Lcom/reandroid/dex/ins/Ins;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/ins/ConstString;

    goto :goto_0

    :cond_0
    sget-object v0, Lcom/reandroid/dex/ins/Opcode;->CONST_STRING_JUMBO:Lcom/reandroid/dex/ins/Opcode;

    invoke-virtual {p0, p1, v0}, Lcom/reandroid/dex/data/InstructionList;->createAt(ILcom/reandroid/dex/ins/Opcode;)Lcom/reandroid/dex/ins/Ins;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/ins/ConstString;

    :goto_0
    invoke-interface {p0, p2}, Lcom/reandroid/dex/ins/ConstString;->setRegister(I)V

    invoke-interface {p0, p3}, Lcom/reandroid/dex/ins/ConstString;->setString(Lcom/reandroid/dex/id/StringId;)V

    return-object p0
.end method

.method public createStringAt(IILjava/lang/String;)Lcom/reandroid/dex/ins/ConstString;
    .locals 0

    invoke-static {p3}, Lcom/reandroid/dex/key/StringKey;->create(Ljava/lang/String;)Lcom/reandroid/dex/key/StringKey;

    move-result-object p3

    invoke-virtual {p0, p1, p2, p3}, Lcom/reandroid/dex/data/InstructionList;->createStringAt(IILcom/reandroid/dex/key/StringKey;)Lcom/reandroid/dex/ins/ConstString;

    move-result-object p0

    return-object p0
.end method

.method public createStringAt(ILcom/reandroid/dex/key/StringKey;)Lcom/reandroid/dex/ins/ConstString;
    .locals 1

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0, p2}, Lcom/reandroid/dex/data/InstructionList;->createStringAt(IILcom/reandroid/dex/key/StringKey;)Lcom/reandroid/dex/ins/ConstString;

    move-result-object p0

    return-object p0
.end method

.method public createStringAt(ILjava/lang/String;)Lcom/reandroid/dex/ins/ConstString;
    .locals 1

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0, p2}, Lcom/reandroid/dex/data/InstructionList;->createStringAt(IILjava/lang/String;)Lcom/reandroid/dex/ins/ConstString;

    move-result-object p0

    return-object p0
.end method

.method public editRegisters()Lcom/reandroid/dex/ins/RegistersEditor;
    .locals 1

    invoke-virtual {p0}, Lcom/reandroid/dex/data/InstructionList;->getCodeItem()Lcom/reandroid/dex/data/CodeItem;

    move-result-object v0

    invoke-virtual {p0}, Lcom/reandroid/dex/data/InstructionList;->iterator()Ljava/util/Iterator;

    move-result-object p0

    invoke-static {v0, p0}, Lcom/reandroid/dex/ins/RegistersEditor;->fromIns(Lcom/reandroid/dex/common/RegistersTable;Ljava/util/Iterator;)Lcom/reandroid/dex/ins/RegistersEditor;

    move-result-object p0

    return-object p0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 2

    if-ne p0, p1, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    if-eqz p1, :cond_1

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    if-ne v0, v1, :cond_1

    check-cast p1, Lcom/reandroid/dex/data/InstructionList;

    iget-object p0, p0, Lcom/reandroid/dex/data/InstructionList;->insBlockList:Lcom/reandroid/dex/ins/InsBlockList;

    iget-object p1, p1, Lcom/reandroid/dex/data/InstructionList;->insBlockList:Lcom/reandroid/dex/ins/InsBlockList;

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/ins/InsBlockList;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0

    :cond_1
    const/4 p0, 0x0

    return p0
.end method

.method public fromSmali(ILcom/reandroid/dex/smali/model/SmaliCodeSet;)V
    .locals 4

    invoke-direct {p0}, Lcom/reandroid/dex/data/InstructionList;->getInsBlockList()Lcom/reandroid/dex/ins/InsBlockList;

    move-result-object v0

    invoke-virtual {v0}, Lcom/reandroid/dex/ins/InsBlockList;->linkLocked()Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {p2}, Lcom/reandroid/dex/smali/model/SmaliCodeSet;->getInstructions()Ljava/util/Iterator;

    move-result-object p2

    :goto_0
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/reandroid/dex/smali/model/SmaliInstruction;

    invoke-virtual {v2}, Lcom/reandroid/dex/smali/model/SmaliInstruction;->getOpcode()Lcom/reandroid/dex/ins/Opcode;

    move-result-object v3

    invoke-virtual {p0, p1, v3}, Lcom/reandroid/dex/data/InstructionList;->createAt(ILcom/reandroid/dex/ins/Opcode;)Lcom/reandroid/dex/ins/Ins;

    move-result-object v3

    invoke-virtual {v3, v2}, Lcom/reandroid/dex/ins/Ins;->fromSmali(Lcom/reandroid/dex/smali/model/SmaliInstruction;)V

    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    :cond_0
    invoke-virtual {v0, v1}, Lcom/reandroid/dex/ins/InsBlockList;->unlinkLocked(Ljava/lang/Object;)V

    return-void
.end method

.method public fromSmali(Lcom/reandroid/dex/smali/model/SmaliCodeSet;)V
    .locals 2

    invoke-virtual {p1}, Lcom/reandroid/dex/smali/model/SmaliCodeSet;->getAddressOffset()I

    move-result v0

    if-eqz v0, :cond_1

    invoke-virtual {p1}, Lcom/reandroid/dex/smali/model/SmaliCodeSet;->getAddressOffset()I

    move-result v1

    invoke-virtual {p0, v1}, Lcom/reandroid/dex/data/InstructionList;->getAtAddress(I)Lcom/reandroid/dex/ins/Ins;

    move-result-object v1

    if-eqz v1, :cond_0

    invoke-virtual {v1}, Lcom/reandroid/dex/ins/Ins;->getIndex()I

    move-result v0

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/dex/data/InstructionList;->getCodeUnits()I

    move-result v1

    if-lt v0, v1, :cond_1

    invoke-virtual {p0}, Lcom/reandroid/dex/data/InstructionList;->getCount()I

    move-result v0

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    :goto_0
    invoke-virtual {p0, v0, p1}, Lcom/reandroid/dex/data/InstructionList;->fromSmali(ILcom/reandroid/dex/smali/model/SmaliCodeSet;)V

    return-void
.end method

.method public get(I)Lcom/reandroid/dex/ins/Ins;
    .locals 0

    invoke-direct {p0}, Lcom/reandroid/dex/data/InstructionList;->getInsBlockList()Lcom/reandroid/dex/ins/InsBlockList;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/ins/InsBlockList;->get(I)Lcom/reandroid/arsc/base/Block;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/ins/Ins;

    return-object p0
.end method

.method public getAtAddress(I)Lcom/reandroid/dex/ins/Ins;
    .locals 0

    invoke-direct {p0}, Lcom/reandroid/dex/data/InstructionList;->getInsBlockList()Lcom/reandroid/dex/ins/InsBlockList;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/ins/InsBlockList;->getAtAddress(I)Lcom/reandroid/dex/ins/Ins;

    move-result-object p0

    return-object p0
.end method

.method public getBlockAlign()Lcom/reandroid/dex/base/DexPositionAlign;
    .locals 0

    iget-object p0, p0, Lcom/reandroid/dex/data/InstructionList;->blockAlign:Lcom/reandroid/dex/base/DexPositionAlign;

    return-object p0
.end method

.method public getCodeItem()Lcom/reandroid/dex/data/CodeItem;
    .locals 0

    iget-object p0, p0, Lcom/reandroid/dex/data/InstructionList;->codeItem:Lcom/reandroid/dex/data/CodeItem;

    return-object p0
.end method

.method public getCodeLabels()Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/program/InstructionLabel;",
            ">;"
        }
    .end annotation

    invoke-direct {p0}, Lcom/reandroid/dex/data/InstructionList;->getInsBlockList()Lcom/reandroid/dex/ins/InsBlockList;

    move-result-object v0

    invoke-virtual {v0}, Lcom/reandroid/dex/ins/InsBlockList;->getLabels()Ljava/util/Iterator;

    move-result-object v0

    invoke-virtual {p0}, Lcom/reandroid/dex/data/InstructionList;->getCodeItem()Lcom/reandroid/dex/data/CodeItem;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/data/CodeItem;->getTryBlockLabels()Ljava/util/Iterator;

    move-result-object p0

    invoke-static {v0, p0}, Lcom/reandroid/utils/collection/CombiningIterator;->two(Ljava/util/Iterator;Ljava/util/Iterator;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public getCodeUnits()I
    .locals 0

    invoke-direct {p0}, Lcom/reandroid/dex/data/InstructionList;->getInsBlockList()Lcom/reandroid/dex/ins/InsBlockList;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/ins/InsBlockList;->getCodeUnits()I

    move-result p0

    return p0
.end method

.method public getCount()I
    .locals 0

    invoke-direct {p0}, Lcom/reandroid/dex/data/InstructionList;->getInsBlockList()Lcom/reandroid/dex/ins/InsBlockList;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/ins/InsBlockList;->size()I

    move-result p0

    return p0
.end method

.method public getDebugInfo()Lcom/reandroid/dex/data/DebugInfo;
    .locals 0

    invoke-virtual {p0}, Lcom/reandroid/dex/data/InstructionList;->getCodeItem()Lcom/reandroid/dex/data/CodeItem;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/data/CodeItem;->getDebugInfo()Lcom/reandroid/dex/data/DebugInfo;

    move-result-object p0

    return-object p0
.end method

.method public getDebugSequence()Lcom/reandroid/dex/debug/DebugSequence;
    .locals 0

    invoke-virtual {p0}, Lcom/reandroid/dex/data/InstructionList;->getDebugInfo()Lcom/reandroid/dex/data/DebugInfo;

    move-result-object p0

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Lcom/reandroid/dex/data/DebugInfo;->getDebugSequence()Lcom/reandroid/dex/debug/DebugSequence;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public getLocalFreeRegisters(I)Ljava/util/List;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Ljava/util/List<",
            "Lcom/reandroid/dex/common/Register;",
            ">;"
        }
    .end annotation

    invoke-virtual {p0}, Lcom/reandroid/dex/data/InstructionList;->getRegistersTable()Lcom/reandroid/dex/common/RegistersTable;

    move-result-object v0

    invoke-interface {v0}, Lcom/reandroid/dex/common/RegistersTable;->getLocalRegistersCount()I

    move-result v1

    new-instance v2, Lcom/reandroid/utils/collection/ArraySupplierIterator;

    new-instance v3, Lcom/reandroid/dex/data/InstructionList$1;

    invoke-direct {v3, p0, v0, v1}, Lcom/reandroid/dex/data/InstructionList$1;-><init>(Lcom/reandroid/dex/data/InstructionList;Lcom/reandroid/dex/common/RegistersTable;I)V

    invoke-direct {v2, v3}, Lcom/reandroid/utils/collection/ArraySupplierIterator;-><init>(Lcom/reandroid/common/ArraySupplier;)V

    new-instance v0, Lcom/reandroid/dex/data/InstructionList$$ExternalSyntheticLambda1;

    invoke-direct {v0, p0, v1, p1}, Lcom/reandroid/dex/data/InstructionList$$ExternalSyntheticLambda1;-><init>(Lcom/reandroid/dex/data/InstructionList;II)V

    invoke-static {v2, v0}, Lcom/reandroid/utils/collection/FilterIterator;->of(Ljava/util/Iterator;Ljava/util/function/Predicate;)Ljava/util/Iterator;

    move-result-object p0

    invoke-static {p0}, Lcom/reandroid/utils/collection/CollectionUtil;->toUniqueList(Ljava/util/Iterator;)Ljava/util/List;

    move-result-object p0

    invoke-static {}, Lcom/reandroid/utils/CompareUtil;->getComparableComparator()Ljava/util/Comparator;

    move-result-object p1

    invoke-interface {p0, p1}, Ljava/util/List;->sort(Ljava/util/Comparator;)V

    return-object p0
.end method

.method public getMethodDef()Lcom/reandroid/dex/data/MethodDef;
    .locals 0

    invoke-virtual {p0}, Lcom/reandroid/dex/data/InstructionList;->getCodeItem()Lcom/reandroid/dex/data/CodeItem;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/data/CodeItem;->getMethodDef()Lcom/reandroid/dex/data/MethodDef;

    move-result-object p0

    return-object p0
.end method

.method public getOrCreateDebugInfo()Lcom/reandroid/dex/data/DebugInfo;
    .locals 0

    invoke-virtual {p0}, Lcom/reandroid/dex/data/InstructionList;->getCodeItem()Lcom/reandroid/dex/data/CodeItem;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/data/CodeItem;->getOrCreateDebugInfo()Lcom/reandroid/dex/data/DebugInfo;

    move-result-object p0

    return-object p0
.end method

.method public getOrCreateDebugSequence()Lcom/reandroid/dex/debug/DebugSequence;
    .locals 0

    invoke-virtual {p0}, Lcom/reandroid/dex/data/InstructionList;->getOrCreateDebugInfo()Lcom/reandroid/dex/data/DebugInfo;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/data/DebugInfo;->getDebugSequence()Lcom/reandroid/dex/debug/DebugSequence;

    move-result-object p0

    return-object p0
.end method

.method public getRegistersTable()Lcom/reandroid/dex/common/RegistersTable;
    .locals 0

    invoke-virtual {p0}, Lcom/reandroid/dex/data/InstructionList;->getCodeItem()Lcom/reandroid/dex/data/CodeItem;

    move-result-object p0

    return-object p0
.end method

.method public hashCode()I
    .locals 0

    iget-object p0, p0, Lcom/reandroid/dex/data/InstructionList;->insBlockList:Lcom/reandroid/dex/ins/InsBlockList;

    invoke-virtual {p0}, Lcom/reandroid/dex/ins/InsBlockList;->hashCode()I

    move-result p0

    return p0
.end method

.method public isEmpty()Z
    .locals 0

    invoke-direct {p0}, Lcom/reandroid/dex/data/InstructionList;->getInsBlockList()Lcom/reandroid/dex/ins/InsBlockList;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/ins/InsBlockList;->size()I

    move-result p0

    if-nez p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public isFreeRegister(II)Z
    .locals 5

    invoke-direct {p0, p2}, Lcom/reandroid/dex/data/InstructionList;->getRegistersIterators(I)Ljava/util/Iterator;

    move-result-object p2

    :cond_0
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_3

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/dex/ins/RegistersIterator;

    invoke-virtual {v0}, Lcom/reandroid/dex/ins/RegistersIterator;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/reandroid/dex/ins/RegisterReference;

    invoke-virtual {v3}, Lcom/reandroid/dex/ins/RegisterReference;->getValue()I

    move-result v4

    if-ne v4, p1, :cond_1

    invoke-virtual {v3}, Lcom/reandroid/dex/ins/RegisterReference;->getRegisterType()Lcom/reandroid/dex/common/RegisterType;

    move-result-object p0

    sget-object p1, Lcom/reandroid/dex/common/RegisterType;->WRITE:Lcom/reandroid/dex/common/RegisterType;

    if-ne p0, p1, :cond_2

    return v1

    :cond_2
    return v2

    :cond_3
    invoke-virtual {p0}, Lcom/reandroid/dex/data/InstructionList;->getRegistersTable()Lcom/reandroid/dex/common/RegistersTable;

    move-result-object p0

    invoke-interface {p0}, Lcom/reandroid/dex/common/RegistersTable;->getLocalRegistersCount()I

    move-result p0

    if-eq p1, p0, :cond_4

    return v1

    :cond_4
    return v2
.end method

.method public isLonelyInTryCatch(Lcom/reandroid/dex/ins/Ins;)Z
    .locals 3

    const-class v0, Lcom/reandroid/dex/ins/ExceptionHandler$TryStartLabel;

    invoke-virtual {p1, v0}, Lcom/reandroid/dex/ins/Ins;->getReferencingLabels(Ljava/lang/Class;)Ljava/util/Iterator;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_0

    return v2

    :cond_0
    invoke-direct {p0}, Lcom/reandroid/dex/data/InstructionList;->getInsBlockList()Lcom/reandroid/dex/ins/InsBlockList;

    move-result-object p0

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/ins/InsBlockList;->link(Ljava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {p1}, Lcom/reandroid/dex/ins/Ins;->getCodeUnits()I

    move-result p1

    :cond_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/reandroid/dex/ins/ExceptionHandler$TryStartLabel;

    invoke-virtual {v1}, Lcom/reandroid/dex/ins/ExceptionHandler$TryStartLabel;->getHandler()Lcom/reandroid/dex/ins/ExceptionHandler;

    move-result-object v1

    invoke-virtual {v1}, Lcom/reandroid/dex/ins/ExceptionHandler;->getCodeUnit()I

    move-result v1

    if-gt v1, p1, :cond_1

    const/4 v2, 0x1

    :cond_2
    invoke-virtual {p0, v0}, Lcom/reandroid/dex/ins/InsBlockList;->unlink(Ljava/lang/Object;)V

    return v2
.end method

.method public iterator()Ljava/util/Iterator;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/ins/Ins;",
            ">;"
        }
    .end annotation

    invoke-direct {p0}, Lcom/reandroid/dex/data/InstructionList;->getInsBlockList()Lcom/reandroid/dex/ins/InsBlockList;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/ins/InsBlockList;->iterator()Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public iterator(I)Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/ins/Ins;",
            ">;"
        }
    .end annotation

    invoke-direct {p0}, Lcom/reandroid/dex/data/InstructionList;->getInsBlockList()Lcom/reandroid/dex/ins/InsBlockList;

    move-result-object v0

    invoke-virtual {p0}, Lcom/reandroid/dex/data/InstructionList;->getCount()I

    move-result p0

    sub-int/2addr p0, p1

    invoke-virtual {v0, p1, p0}, Lcom/reandroid/arsc/container/BlockList;->iterator(II)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public iterator(II)Ljava/util/Iterator;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(II)",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/ins/Ins;",
            ">;"
        }
    .end annotation

    invoke-direct {p0}, Lcom/reandroid/dex/data/InstructionList;->getInsBlockList()Lcom/reandroid/dex/ins/InsBlockList;

    move-result-object p0

    invoke-virtual {p0, p1, p2}, Lcom/reandroid/dex/ins/InsBlockList;->iterator(II)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public iterator(Lcom/reandroid/dex/ins/Opcode;)Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T1:",
            "Lcom/reandroid/dex/ins/Ins;",
            ">(",
            "Lcom/reandroid/dex/ins/Opcode<",
            "TT1;>;)",
            "Ljava/util/Iterator<",
            "TT1;>;"
        }
    .end annotation

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Lcom/reandroid/dex/data/InstructionList;->iterator(Lcom/reandroid/dex/ins/Opcode;Ljava/util/function/Predicate;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public iterator(Lcom/reandroid/dex/ins/Opcode;Ljava/util/function/Predicate;)Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T1:",
            "Lcom/reandroid/dex/ins/Ins;",
            ">(",
            "Lcom/reandroid/dex/ins/Opcode<",
            "TT1;>;",
            "Ljava/util/function/Predicate<",
            "-TT1;>;)",
            "Ljava/util/Iterator<",
            "TT1;>;"
        }
    .end annotation

    invoke-virtual {p0}, Lcom/reandroid/dex/data/InstructionList;->iterator()Ljava/util/Iterator;

    move-result-object p0

    new-instance v0, Lcom/reandroid/dex/data/InstructionList$$ExternalSyntheticLambda2;

    invoke-direct {v0, p1, p2}, Lcom/reandroid/dex/data/InstructionList$$ExternalSyntheticLambda2;-><init>(Lcom/reandroid/dex/ins/Opcode;Ljava/util/function/Predicate;)V

    invoke-static {p0, v0}, Lcom/reandroid/utils/collection/ComputeIterator;->of(Ljava/util/Iterator;Ljava/util/function/Function;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public iteratorByAddress(II)Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(II)",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/ins/Ins;",
            ">;"
        }
    .end annotation

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/data/InstructionList;->getAtAddress(I)Lcom/reandroid/dex/ins/Ins;

    move-result-object v0

    if-nez v0, :cond_0

    invoke-static {}, Lcom/reandroid/utils/collection/EmptyIterator;->of()Lcom/reandroid/utils/collection/EmptyIterator;

    move-result-object p0

    return-object p0

    :cond_0
    add-int/2addr p1, p2

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/data/InstructionList;->getAtAddress(I)Lcom/reandroid/dex/ins/Ins;

    move-result-object p1

    invoke-virtual {p1}, Lcom/reandroid/dex/ins/Ins;->getIndex()I

    move-result p1

    invoke-virtual {v0}, Lcom/reandroid/dex/ins/Ins;->getIndex()I

    move-result p2

    sub-int/2addr p1, p2

    invoke-virtual {v0}, Lcom/reandroid/dex/ins/Ins;->getIndex()I

    move-result p2

    invoke-virtual {p0, p2, p1}, Lcom/reandroid/dex/data/InstructionList;->iterator(II)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method synthetic lambda$getLocalFreeRegisters$0$com-reandroid-dex-data-InstructionList(IILcom/reandroid/dex/common/Register;)Z
    .locals 0

    invoke-virtual {p3}, Lcom/reandroid/dex/common/Register;->getValue()I

    move-result p3

    if-ge p3, p1, :cond_0

    invoke-virtual {p0, p3, p2}, Lcom/reandroid/dex/data/InstructionList;->isFreeRegister(II)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public linkReferenceLabels()V
    .locals 0

    invoke-direct {p0}, Lcom/reandroid/dex/data/InstructionList;->getInsBlockList()Lcom/reandroid/dex/ins/InsBlockList;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/ins/InsBlockList;->link()V

    return-void
.end method

.method public merge(Lcom/reandroid/dex/data/InstructionList;)V
    .locals 1

    invoke-direct {p0}, Lcom/reandroid/dex/data/InstructionList;->getInsBlockList()Lcom/reandroid/dex/ins/InsBlockList;

    move-result-object v0

    invoke-direct {p1}, Lcom/reandroid/dex/data/InstructionList;->getInsBlockList()Lcom/reandroid/dex/ins/InsBlockList;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/reandroid/dex/ins/InsBlockList;->merge(Lcom/reandroid/dex/ins/InsBlockList;)V

    invoke-direct {p0}, Lcom/reandroid/dex/data/InstructionList;->getInsBlockList()Lcom/reandroid/dex/ins/InsBlockList;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/ins/InsBlockList;->updateCodeUnits()V

    return-void
.end method

.method public moveTo(Lcom/reandroid/dex/ins/Ins;I)V
    .locals 3

    invoke-virtual {p1}, Lcom/reandroid/dex/ins/Ins;->getIndex()I

    move-result v0

    if-ne p2, v0, :cond_0

    return-void

    :cond_0
    if-ltz v0, :cond_3

    if-ltz p2, :cond_2

    invoke-virtual {p0}, Lcom/reandroid/dex/data/InstructionList;->getCount()I

    move-result v1

    if-ge p2, v1, :cond_1

    invoke-direct {p0}, Lcom/reandroid/dex/data/InstructionList;->getInsBlockList()Lcom/reandroid/dex/ins/InsBlockList;

    move-result-object v1

    invoke-virtual {v1}, Lcom/reandroid/dex/ins/InsBlockList;->linkLocked()Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v1, p1, p2}, Lcom/reandroid/dex/ins/InsBlockList;->moveTo(Lcom/reandroid/arsc/base/Block;I)V

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/data/InstructionList;->get(I)Lcom/reandroid/dex/ins/Ins;

    move-result-object p0

    invoke-virtual {p1, p0}, Lcom/reandroid/dex/ins/Ins;->transferReferenceLabelsTo(Lcom/reandroid/dex/ins/Ins;)V

    invoke-virtual {v1, v2}, Lcom/reandroid/dex/ins/InsBlockList;->unlinkLocked(Ljava/lang/Object;)V

    return-void

    :cond_1
    new-instance p1, Ljava/lang/IndexOutOfBoundsException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Size = "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/reandroid/dex/data/InstructionList;->getCount()I

    move-result p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, ", "

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/lang/IndexOutOfBoundsException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_2
    new-instance p0, Ljava/lang/IndexOutOfBoundsException;

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "Negative index: "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IndexOutOfBoundsException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_3
    new-instance p0, Ljava/lang/IndexOutOfBoundsException;

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "Removed ins, negative index: "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IndexOutOfBoundsException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method onEditing(Lcom/reandroid/dex/data/InstructionList;)V
    .locals 0

    invoke-direct {p0}, Lcom/reandroid/dex/data/InstructionList;->getInsBlockList()Lcom/reandroid/dex/ins/InsBlockList;

    move-result-object p0

    invoke-direct {p1}, Lcom/reandroid/dex/data/InstructionList;->getInsBlockList()Lcom/reandroid/dex/ins/InsBlockList;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/ins/InsBlockList;->onEditingInternal(Lcom/reandroid/dex/ins/InsBlockList;)V

    return-void
.end method

.method protected onRefreshed()V
    .locals 0

    invoke-super {p0}, Lcom/reandroid/arsc/container/FixedBlockContainer;->onRefreshed()V

    invoke-direct {p0}, Lcom/reandroid/dex/data/InstructionList;->getInsBlockList()Lcom/reandroid/dex/ins/InsBlockList;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/ins/InsBlockList;->unlink()V

    return-void
.end method

.method public remove(Lcom/reandroid/dex/ins/Ins;)Z
    .locals 1

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Lcom/reandroid/dex/data/InstructionList;->remove(Lcom/reandroid/dex/ins/Ins;Z)Z

    move-result p0

    return p0
.end method

.method public remove(Lcom/reandroid/dex/ins/Ins;Z)Z
    .locals 4

    invoke-direct {p0}, Lcom/reandroid/dex/data/InstructionList;->getInsBlockList()Lcom/reandroid/dex/ins/InsBlockList;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/reandroid/dex/ins/InsBlockList;->containsExact(Ljava/lang/Object;)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_0

    return v2

    :cond_0
    invoke-virtual {v0}, Lcom/reandroid/dex/ins/InsBlockList;->linkLocked()Ljava/lang/Object;

    move-result-object v1

    const/4 v3, 0x1

    if-nez p2, :cond_2

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/data/InstructionList;->isLonelyInTryCatch(Lcom/reandroid/dex/ins/Ins;)Z

    move-result p2

    if-eqz p2, :cond_2

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/data/InstructionList;->replaceWithNop(Lcom/reandroid/dex/ins/Ins;)Lcom/reandroid/dex/ins/InsNop;

    move-result-object p0

    if-eqz p0, :cond_1

    return v3

    :cond_1
    return v2

    :cond_2
    invoke-virtual {p1}, Lcom/reandroid/dex/ins/Ins;->getIndex()I

    move-result p2

    add-int/2addr p2, v3

    invoke-virtual {p0, p2}, Lcom/reandroid/dex/data/InstructionList;->get(I)Lcom/reandroid/dex/ins/Ins;

    move-result-object p0

    if-nez p0, :cond_3

    invoke-virtual {p1}, Lcom/reandroid/dex/ins/Ins;->hasReferenceLabels()Z

    move-result p2

    if-eqz p2, :cond_3

    invoke-virtual {v0}, Lcom/reandroid/dex/ins/InsBlockList;->getOrCreateNullInstruction()Lcom/reandroid/dex/ins/NullInstruction;

    move-result-object p0

    :cond_3
    if-eqz p0, :cond_4

    invoke-virtual {p1, p0}, Lcom/reandroid/dex/ins/Ins;->transferReferenceLabelsTo(Lcom/reandroid/dex/ins/Ins;)V

    :cond_4
    invoke-virtual {v0, p1}, Lcom/reandroid/dex/ins/InsBlockList;->remove(Lcom/reandroid/arsc/base/Block;)Z

    const/4 p0, 0x0

    invoke-virtual {p1, p0}, Lcom/reandroid/dex/ins/Ins;->setParent(Lcom/reandroid/arsc/base/Block;)V

    const/4 p0, -0x1

    invoke-virtual {p1, p0}, Lcom/reandroid/dex/ins/Ins;->setIndex(I)V

    invoke-virtual {v0, v1}, Lcom/reandroid/dex/ins/InsBlockList;->unlinkLocked(Ljava/lang/Object;)V

    return v3
.end method

.method public replace(Lcom/reandroid/dex/ins/Ins;Lcom/reandroid/dex/ins/Opcode;)Lcom/reandroid/dex/ins/Ins;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T1:",
            "Lcom/reandroid/dex/ins/Ins;",
            ">(",
            "Lcom/reandroid/dex/ins/Ins;",
            "Lcom/reandroid/dex/ins/Opcode<",
            "TT1;>;)TT1;"
        }
    .end annotation

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/data/InstructionList;->contains(Lcom/reandroid/dex/ins/Ins;)Z

    move-result v0

    if-nez v0, :cond_0

    const/4 p0, 0x0

    return-object p0

    :cond_0
    invoke-virtual {p2}, Lcom/reandroid/dex/ins/Opcode;->newInstance()Lcom/reandroid/dex/ins/Ins;

    move-result-object p2

    invoke-virtual {p0, p1, p2}, Lcom/reandroid/dex/data/InstructionList;->replace(Lcom/reandroid/dex/ins/Ins;Lcom/reandroid/dex/ins/Ins;)V

    return-object p2
.end method

.method public replace(Lcom/reandroid/dex/ins/Ins;Lcom/reandroid/dex/ins/Ins;)V
    .locals 2

    if-ne p1, p2, :cond_0

    return-void

    :cond_0
    invoke-direct {p0}, Lcom/reandroid/dex/data/InstructionList;->getInsBlockList()Lcom/reandroid/dex/ins/InsBlockList;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/ins/InsBlockList;->containsExact(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Lcom/reandroid/dex/ins/InsBlockList;->linkLocked()Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {p1}, Lcom/reandroid/dex/ins/Ins;->getIndex()I

    move-result v1

    invoke-virtual {p0, v1, p2}, Lcom/reandroid/dex/ins/InsBlockList;->set(ILcom/reandroid/arsc/base/Block;)V

    invoke-virtual {p1, p2}, Lcom/reandroid/dex/ins/Ins;->transferReferenceLabelsTo(Lcom/reandroid/dex/ins/Ins;)V

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Lcom/reandroid/dex/ins/Ins;->setParent(Lcom/reandroid/arsc/base/Block;)V

    const/4 p2, -0x1

    invoke-virtual {p1, p2}, Lcom/reandroid/dex/ins/Ins;->setIndex(I)V

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/ins/InsBlockList;->unlinkLocked(Ljava/lang/Object;)V

    return-void

    :cond_1
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "Not a member of this instruction list"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public replaceKeys(Lcom/reandroid/dex/key/Key;Lcom/reandroid/dex/key/Key;)V
    .locals 1

    invoke-virtual {p0}, Lcom/reandroid/dex/data/InstructionList;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/dex/ins/Ins;

    invoke-virtual {v0, p1, p2}, Lcom/reandroid/dex/ins/Ins;->replaceKeys(Lcom/reandroid/dex/key/Key;Lcom/reandroid/dex/key/Key;)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public replaceWithNop(Lcom/reandroid/dex/ins/Ins;)Lcom/reandroid/dex/ins/InsNop;
    .locals 1

    sget-object v0, Lcom/reandroid/dex/ins/Opcode;->NOP:Lcom/reandroid/dex/ins/Opcode;

    invoke-virtual {p0, p1, v0}, Lcom/reandroid/dex/data/InstructionList;->replace(Lcom/reandroid/dex/ins/Ins;Lcom/reandroid/dex/ins/Opcode;)Lcom/reandroid/dex/ins/Ins;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/ins/InsNop;

    return-object p0
.end method

.method public toSmali(Lcom/reandroid/dex/smali/model/SmaliMethod;)V
    .locals 5

    invoke-direct {p0}, Lcom/reandroid/dex/data/InstructionList;->getInsBlockList()Lcom/reandroid/dex/ins/InsBlockList;

    move-result-object v0

    invoke-virtual {v0}, Lcom/reandroid/dex/ins/InsBlockList;->linkLocked()Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {p1}, Lcom/reandroid/dex/smali/model/SmaliMethod;->getCodeSet()Lcom/reandroid/dex/smali/model/SmaliCodeSet;

    move-result-object p1

    invoke-virtual {v0}, Lcom/reandroid/dex/ins/InsBlockList;->size()I

    move-result v2

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v2, :cond_0

    invoke-virtual {p0, v3}, Lcom/reandroid/dex/data/InstructionList;->get(I)Lcom/reandroid/dex/ins/Ins;

    move-result-object v4

    invoke-virtual {v4, p1}, Lcom/reandroid/dex/ins/Ins;->toSmali(Lcom/reandroid/dex/smali/model/SmaliCodeSet;)Lcom/reandroid/dex/smali/model/SmaliInstruction;

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_0
    invoke-virtual {v0, v1}, Lcom/reandroid/dex/ins/InsBlockList;->unlinkLocked(Ljava/lang/Object;)V

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    new-instance v0, Ljava/io/StringWriter;

    invoke-direct {v0}, Ljava/io/StringWriter;-><init>()V

    new-instance v1, Lcom/reandroid/dex/smali/SmaliWriter;

    invoke-direct {v1, v0}, Lcom/reandroid/dex/smali/SmaliWriter;-><init>(Ljava/io/Writer;)V

    invoke-virtual {v1}, Lcom/reandroid/dex/smali/SmaliWriter;->indentPlus()V

    :try_start_0
    invoke-virtual {p0, v1}, Lcom/reandroid/dex/data/InstructionList;->append(Lcom/reandroid/dex/smali/SmaliWriter;)V

    invoke-virtual {v1}, Lcom/reandroid/dex/smali/SmaliWriter;->close()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    invoke-virtual {v0}, Ljava/io/StringWriter;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :catch_0
    move-exception p0

    invoke-virtual {p0}, Ljava/io/IOException;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public usedIds()Ljava/util/Iterator;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/id/IdItem;",
            ">;"
        }
    .end annotation

    new-instance v0, Lcom/reandroid/dex/data/InstructionList$2;

    invoke-virtual {p0}, Lcom/reandroid/dex/data/InstructionList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    invoke-direct {v0, p0, v1}, Lcom/reandroid/dex/data/InstructionList$2;-><init>(Lcom/reandroid/dex/data/InstructionList;Ljava/util/Iterator;)V

    return-object v0
.end method

.method public uses(Lcom/reandroid/dex/key/Key;)Z
    .locals 4

    invoke-virtual {p0}, Lcom/reandroid/dex/data/InstructionList;->getCount()I

    move-result v0

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    if-ge v2, v0, :cond_1

    invoke-virtual {p0, v2}, Lcom/reandroid/dex/data/InstructionList;->get(I)Lcom/reandroid/dex/ins/Ins;

    move-result-object v3

    invoke-virtual {v3, p1}, Lcom/reandroid/dex/ins/Ins;->uses(Lcom/reandroid/dex/key/Key;)Z

    move-result v3

    if-eqz v3, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    return v1
.end method
