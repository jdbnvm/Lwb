.class public Lcom/reandroid/dex/model/DexInstruction;
.super Lcom/reandroid/dex/model/DexCode;
.source "DexInstruction.java"

# interfaces
.implements Lcom/reandroid/dex/program/Instruction;


# instance fields
.field private final dexMethod:Lcom/reandroid/dex/model/DexMethod;

.field private mEdit:Z

.field private mIns:Lcom/reandroid/dex/ins/Ins;


# direct methods
.method public constructor <init>(Lcom/reandroid/dex/model/DexMethod;Lcom/reandroid/dex/ins/Ins;)V
    .locals 0

    .line 65
    invoke-direct {p0}, Lcom/reandroid/dex/model/DexCode;-><init>()V

    .line 66
    iput-object p1, p0, Lcom/reandroid/dex/model/DexInstruction;->dexMethod:Lcom/reandroid/dex/model/DexMethod;

    .line 67
    iput-object p2, p0, Lcom/reandroid/dex/model/DexInstruction;->mIns:Lcom/reandroid/dex/ins/Ins;

    return-void
.end method

.method public static create(Lcom/reandroid/dex/model/DexMethod;Lcom/reandroid/dex/ins/Ins;)Lcom/reandroid/dex/model/DexInstruction;
    .locals 1

    if-eqz p0, :cond_0

    if-eqz p1, :cond_0

    .line 948
    new-instance v0, Lcom/reandroid/dex/model/DexInstruction;

    invoke-direct {v0, p0, p1}, Lcom/reandroid/dex/model/DexInstruction;-><init>(Lcom/reandroid/dex/model/DexMethod;Lcom/reandroid/dex/ins/Ins;)V

    return-object v0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public static createAll(Lcom/reandroid/dex/model/DexMethod;Ljava/util/Iterator;)Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/model/DexMethod;",
            "Ljava/util/Iterator<",
            "+",
            "Lcom/reandroid/dex/ins/Ins;",
            ">;)",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/model/DexInstruction;",
            ">;"
        }
    .end annotation

    if-eqz p0, :cond_0

    .line 939
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 942
    new-instance v0, Lcom/reandroid/dex/model/DexInstruction$$ExternalSyntheticLambda10;

    invoke-direct {v0, p0}, Lcom/reandroid/dex/model/DexInstruction$$ExternalSyntheticLambda10;-><init>(Lcom/reandroid/dex/model/DexMethod;)V

    invoke-static {p1, v0}, Lcom/reandroid/utils/collection/ComputeIterator;->of(Ljava/util/Iterator;Ljava/util/function/Function;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0

    .line 940
    :cond_0
    invoke-static {}, Lcom/reandroid/utils/collection/EmptyIterator;->of()Lcom/reandroid/utils/collection/EmptyIterator;

    move-result-object p0

    return-object p0
.end method

.method private debugLineNumbers()Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/debug/DebugLineNumberBlock;",
            ">;"
        }
    .end annotation

    .line 796
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexInstruction;->getDexMethod()Lcom/reandroid/dex/model/DexMethod;

    move-result-object v0

    invoke-virtual {v0}, Lcom/reandroid/dex/model/DexMethod;->hasDebugSequence()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 797
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexInstruction;->getIns()Lcom/reandroid/dex/ins/Ins;

    move-result-object p0

    const-class v0, Lcom/reandroid/dex/debug/DebugLineNumberBlock;

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/ins/Ins;->getForcedReferencingLabels(Ljava/lang/Class;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0

    .line 799
    :cond_0
    invoke-static {}, Lcom/reandroid/utils/collection/EmptyIterator;->of()Lcom/reandroid/utils/collection/EmptyIterator;

    move-result-object p0

    return-object p0
.end method

.method private ensureRegistersCount(I)V
    .locals 1

    .line 254
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexInstruction;->getRegistersCount()I

    move-result v0

    if-le p1, v0, :cond_0

    .line 255
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexInstruction;->getOpcode()Lcom/reandroid/dex/ins/Opcode;

    move-result-object v0

    invoke-virtual {v0}, Lcom/reandroid/dex/ins/Opcode;->getRegisterFormat()Lcom/reandroid/dex/common/RegisterFormat;

    move-result-object v0

    invoke-virtual {v0}, Lcom/reandroid/dex/common/RegisterFormat;->isOut()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 256
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/model/DexInstruction;->setRegistersCount(I)V

    :cond_0
    return-void
.end method

.method private getAsConstNumberValue(Lcom/reandroid/dex/key/TypeKey;J)Ljava/lang/Object;
    .locals 1

    if-nez p1, :cond_0

    .line 455
    invoke-static {p2, p3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p0

    return-object p0

    .line 457
    :cond_0
    sget-object p0, Lcom/reandroid/dex/key/TypeKey;->TYPE_I:Lcom/reandroid/dex/key/TypeKey;

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/key/TypeKey;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    long-to-int p0, p2

    .line 458
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    .line 460
    :cond_1
    sget-object p0, Lcom/reandroid/dex/key/TypeKey;->TYPE_B:Lcom/reandroid/dex/key/TypeKey;

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/key/TypeKey;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_2

    long-to-int p0, p2

    int-to-byte p0, p0

    .line 461
    invoke-static {p0}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object p0

    return-object p0

    .line 463
    :cond_2
    sget-object p0, Lcom/reandroid/dex/key/TypeKey;->TYPE_S:Lcom/reandroid/dex/key/TypeKey;

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/key/TypeKey;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_3

    long-to-int p0, p2

    int-to-short p0, p0

    .line 464
    invoke-static {p0}, Ljava/lang/Short;->valueOf(S)Ljava/lang/Short;

    move-result-object p0

    return-object p0

    .line 466
    :cond_3
    sget-object p0, Lcom/reandroid/dex/key/TypeKey;->TYPE_C:Lcom/reandroid/dex/key/TypeKey;

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/key/TypeKey;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_4

    long-to-int p0, p2

    int-to-char p0, p0

    .line 467
    invoke-static {p0}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    move-result-object p0

    return-object p0

    .line 469
    :cond_4
    sget-object p0, Lcom/reandroid/dex/key/TypeKey;->TYPE_Z:Lcom/reandroid/dex/key/TypeKey;

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/key/TypeKey;->equals(Ljava/lang/Object;)Z

    move-result p0

    const/4 v0, 0x0

    if-eqz p0, :cond_7

    const-wide/16 p0, 0x1

    cmp-long p0, p2, p0

    if-nez p0, :cond_5

    const/4 p0, 0x1

    .line 471
    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0

    :cond_5
    const-wide/16 p0, 0x0

    cmp-long p0, p2, p0

    if-nez p0, :cond_6

    const/4 p0, 0x0

    .line 474
    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0

    :cond_6
    return-object v0

    .line 478
    :cond_7
    invoke-virtual {p1}, Lcom/reandroid/dex/key/TypeKey;->isPrimitive()Z

    move-result p0

    if-eqz p0, :cond_8

    .line 479
    invoke-static {p2, p3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p0

    return-object p0

    .line 481
    :cond_8
    invoke-virtual {p1}, Lcom/reandroid/dex/key/TypeKey;->isPrimitive()Z

    return-object v0
.end method

.method static synthetic lambda$createAll$6(Lcom/reandroid/dex/model/DexMethod;Lcom/reandroid/dex/ins/Ins;)Lcom/reandroid/dex/model/DexInstruction;
    .locals 0

    .line 942
    invoke-static {p0, p1}, Lcom/reandroid/dex/model/DexInstruction;->create(Lcom/reandroid/dex/model/DexMethod;Lcom/reandroid/dex/ins/Ins;)Lcom/reandroid/dex/model/DexInstruction;

    move-result-object p0

    return-object p0
.end method

.method static synthetic lambda$getCatches$0(Lcom/reandroid/dex/key/TypeKey;Lcom/reandroid/dex/model/DexCatch;)Z
    .locals 0

    .line 507
    invoke-virtual {p1, p0}, Lcom/reandroid/dex/model/DexCatch;->traps(Lcom/reandroid/dex/key/TypeKey;)Z

    move-result p0

    return p0
.end method

.method static synthetic lambda$getPreviousReader$4(Lcom/reandroid/dex/ins/Opcode;Lcom/reandroid/dex/model/DexInstruction;)Z
    .locals 0

    .line 842
    invoke-virtual {p1, p0}, Lcom/reandroid/dex/model/DexInstruction;->is(Lcom/reandroid/dex/ins/Opcode;)Z

    move-result p0

    return p0
.end method

.method static synthetic lambda$getPreviousSetter$5(Lcom/reandroid/dex/ins/Opcode;Lcom/reandroid/dex/model/DexInstruction;)Z
    .locals 0

    .line 871
    invoke-virtual {p1, p0}, Lcom/reandroid/dex/model/DexInstruction;->is(Lcom/reandroid/dex/ins/Opcode;)Z

    move-result p0

    return p0
.end method

.method static synthetic lambda$getTargetingInstructionsIfOpcode$2(Ljava/util/function/Predicate;Lcom/reandroid/dex/ins/Ins;)Z
    .locals 0

    .line 709
    invoke-virtual {p1}, Lcom/reandroid/dex/ins/Ins;->getOpcode()Lcom/reandroid/dex/ins/Opcode;

    move-result-object p1

    invoke-interface {p0, p1}, Ljava/util/function/Predicate;->test(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method static synthetic lambda$getTargetingSwitches$3(Lcom/reandroid/dex/ins/Opcode;Lcom/reandroid/dex/ins/InsSwitch;)Z
    .locals 0

    .line 737
    invoke-virtual {p1}, Lcom/reandroid/dex/ins/InsSwitch;->getOpcode()Lcom/reandroid/dex/ins/Opcode;

    move-result-object p1

    if-ne p1, p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method static synthetic lambda$hasTargetingInstructionsIfOpcode$1(Ljava/util/function/Predicate;Lcom/reandroid/dex/ins/Ins;)Z
    .locals 0

    .line 698
    invoke-virtual {p1}, Lcom/reandroid/dex/ins/Ins;->getOpcode()Lcom/reandroid/dex/ins/Opcode;

    move-result-object p1

    invoke-interface {p0, p1}, Ljava/util/function/Predicate;->test(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method


# virtual methods
.method public addReferencingLabel(Ljava/lang/Object;)V
    .locals 0

    return-void
.end method

.method public append(Lcom/reandroid/dex/smali/SmaliWriter;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 925
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexInstruction;->getIns()Lcom/reandroid/dex/ins/Ins;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/ins/Ins;->append(Lcom/reandroid/dex/smali/SmaliWriter;)V

    return-void
.end method

.method public createNext(Lcom/reandroid/dex/ins/Opcode;)Lcom/reandroid/dex/model/DexInstruction;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/ins/Opcode<",
            "*>;)",
            "Lcom/reandroid/dex/model/DexInstruction;"
        }
    .end annotation

    .line 531
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexInstruction;->getDexMethod()Lcom/reandroid/dex/model/DexMethod;

    move-result-object v0

    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexInstruction;->edit()Lcom/reandroid/dex/ins/Ins;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/ins/Ins;->createNext(Lcom/reandroid/dex/ins/Opcode;)Lcom/reandroid/dex/ins/Ins;

    move-result-object p0

    invoke-static {v0, p0}, Lcom/reandroid/dex/model/DexInstruction;->create(Lcom/reandroid/dex/model/DexMethod;Lcom/reandroid/dex/ins/Ins;)Lcom/reandroid/dex/model/DexInstruction;

    move-result-object p0

    return-object p0
.end method

.method public createNext(Lcom/reandroid/dex/smali/model/SmaliInstruction;)Lcom/reandroid/dex/model/DexInstruction;
    .locals 1

    .line 537
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/model/SmaliInstruction;->getOpcode()Lcom/reandroid/dex/ins/Opcode;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/model/DexInstruction;->createNext(Lcom/reandroid/dex/ins/Opcode;)Lcom/reandroid/dex/model/DexInstruction;

    move-result-object p0

    .line 538
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexInstruction;->getIns()Lcom/reandroid/dex/ins/Ins;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/reandroid/dex/ins/Ins;->fromSmali(Lcom/reandroid/dex/smali/model/SmaliInstruction;)V

    return-object p0
.end method

.method public createNext(ZLcom/reandroid/dex/ins/Opcode;)Lcom/reandroid/dex/model/DexInstruction;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(Z",
            "Lcom/reandroid/dex/ins/Opcode<",
            "*>;)",
            "Lcom/reandroid/dex/model/DexInstruction;"
        }
    .end annotation

    .line 534
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexInstruction;->getDexMethod()Lcom/reandroid/dex/model/DexMethod;

    move-result-object v0

    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexInstruction;->edit()Lcom/reandroid/dex/ins/Ins;

    move-result-object p0

    invoke-virtual {p0, p1, p2}, Lcom/reandroid/dex/ins/Ins;->createNext(ZLcom/reandroid/dex/ins/Opcode;)Lcom/reandroid/dex/ins/Ins;

    move-result-object p0

    invoke-static {v0, p0}, Lcom/reandroid/dex/model/DexInstruction;->create(Lcom/reandroid/dex/model/DexMethod;Lcom/reandroid/dex/ins/Ins;)Lcom/reandroid/dex/model/DexInstruction;

    move-result-object p0

    return-object p0
.end method

.method public createNextFromSmali(Lcom/reandroid/dex/smali/SmaliReader;)Lcom/reandroid/dex/model/DexInstruction;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 572
    new-instance v0, Lcom/reandroid/dex/smali/model/SmaliInstruction;

    invoke-direct {v0}, Lcom/reandroid/dex/smali/model/SmaliInstruction;-><init>()V

    .line 573
    invoke-virtual {v0, p1}, Lcom/reandroid/dex/smali/model/SmaliInstruction;->parse(Lcom/reandroid/dex/smali/SmaliReader;)V

    .line 574
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexInstruction;->edit()Lcom/reandroid/dex/ins/Ins;

    move-result-object p1

    invoke-virtual {v0}, Lcom/reandroid/dex/smali/model/SmaliInstruction;->getOpcode()Lcom/reandroid/dex/ins/Opcode;

    move-result-object v1

    invoke-virtual {p1, v1}, Lcom/reandroid/dex/ins/Ins;->createNext(Lcom/reandroid/dex/ins/Opcode;)Lcom/reandroid/dex/ins/Ins;

    move-result-object p1

    .line 575
    invoke-virtual {p1, v0}, Lcom/reandroid/dex/ins/Ins;->fromSmali(Lcom/reandroid/dex/smali/model/SmaliInstruction;)V

    .line 576
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexInstruction;->getDexMethod()Lcom/reandroid/dex/model/DexMethod;

    move-result-object p0

    invoke-static {p0, p1}, Lcom/reandroid/dex/model/DexInstruction;->create(Lcom/reandroid/dex/model/DexMethod;Lcom/reandroid/dex/ins/Ins;)Lcom/reandroid/dex/model/DexInstruction;

    move-result-object p0

    return-object p0
.end method

.method public createNextFromSmali(Ljava/lang/String;)Lcom/reandroid/dex/model/DexInstruction;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 569
    invoke-static {p1}, Lcom/reandroid/dex/smali/SmaliReader;->of(Ljava/lang/String;)Lcom/reandroid/dex/smali/SmaliReader;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/model/DexInstruction;->createNextFromSmali(Lcom/reandroid/dex/smali/SmaliReader;)Lcom/reandroid/dex/model/DexInstruction;

    move-result-object p0

    return-object p0
.end method

.method public createNextFromSmaliAll(Lcom/reandroid/dex/smali/SmaliReader;)Lcom/reandroid/dex/model/DexInstruction;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 582
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexInstruction;->getDexMethod()Lcom/reandroid/dex/model/DexMethod;

    move-result-object v0

    invoke-static {v0}, Lcom/reandroid/dex/smali/model/SmaliMethod;->create(Lcom/reandroid/dex/program/MethodProgram;)Lcom/reandroid/dex/smali/model/SmaliMethod;

    move-result-object v0

    .line 583
    invoke-virtual {v0}, Lcom/reandroid/dex/smali/model/SmaliMethod;->getCodeSet()Lcom/reandroid/dex/smali/model/SmaliCodeSet;

    move-result-object v1

    invoke-virtual {v1, p1}, Lcom/reandroid/dex/smali/model/SmaliCodeSet;->parse(Lcom/reandroid/dex/smali/SmaliReader;)V

    .line 585
    invoke-virtual {v0}, Lcom/reandroid/dex/smali/model/SmaliMethod;->getInstructions()Ljava/util/Iterator;

    move-result-object p1

    .line 586
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 587
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/dex/smali/model/SmaliInstruction;

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/model/DexInstruction;->createNext(Lcom/reandroid/dex/smali/model/SmaliInstruction;)Lcom/reandroid/dex/model/DexInstruction;

    move-result-object p0

    goto :goto_0

    :cond_0
    return-object p0
.end method

.method public createNextFromSmaliAll(Ljava/lang/String;)Lcom/reandroid/dex/model/DexInstruction;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 579
    invoke-static {p1}, Lcom/reandroid/dex/smali/SmaliReader;->of(Ljava/lang/String;)Lcom/reandroid/dex/smali/SmaliReader;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/model/DexInstruction;->createNextFromSmaliAll(Lcom/reandroid/dex/smali/SmaliReader;)Lcom/reandroid/dex/model/DexInstruction;

    move-result-object p0

    return-object p0
.end method

.method public createPrevious(ZLcom/reandroid/dex/ins/Opcode;)Lcom/reandroid/dex/model/DexInstruction;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(Z",
            "Lcom/reandroid/dex/ins/Opcode<",
            "*>;)",
            "Lcom/reandroid/dex/model/DexInstruction;"
        }
    .end annotation

    .line 542
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexInstruction;->getDexMethod()Lcom/reandroid/dex/model/DexMethod;

    move-result-object v0

    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexInstruction;->edit()Lcom/reandroid/dex/ins/Ins;

    move-result-object p0

    invoke-virtual {p0, p1, p2}, Lcom/reandroid/dex/ins/Ins;->createPrevious(ZLcom/reandroid/dex/ins/Opcode;)Lcom/reandroid/dex/ins/Ins;

    move-result-object p0

    invoke-static {v0, p0}, Lcom/reandroid/dex/model/DexInstruction;->create(Lcom/reandroid/dex/model/DexMethod;Lcom/reandroid/dex/ins/Ins;)Lcom/reandroid/dex/model/DexInstruction;

    move-result-object p0

    return-object p0
.end method

.method public edit()Lcom/reandroid/dex/ins/Ins;
    .locals 3

    .line 641
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexInstruction;->getIns()Lcom/reandroid/dex/ins/Ins;

    move-result-object v0

    .line 642
    iget-boolean v1, p0, Lcom/reandroid/dex/model/DexInstruction;->mEdit:Z

    if-eqz v1, :cond_0

    return-object v0

    .line 645
    :cond_0
    iget-object v0, p0, Lcom/reandroid/dex/model/DexInstruction;->mIns:Lcom/reandroid/dex/ins/Ins;

    invoke-virtual {v0}, Lcom/reandroid/dex/ins/Ins;->edit()Lcom/reandroid/dex/ins/Ins;

    move-result-object v0

    .line 646
    iget-object v1, p0, Lcom/reandroid/dex/model/DexInstruction;->mIns:Lcom/reandroid/dex/ins/Ins;

    if-eq v0, v1, :cond_1

    .line 647
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexInstruction;->getDexMethod()Lcom/reandroid/dex/model/DexMethod;

    move-result-object v1

    invoke-virtual {v0}, Lcom/reandroid/dex/ins/Ins;->getIndex()I

    move-result v2

    invoke-virtual {v1, v2}, Lcom/reandroid/dex/model/DexMethod;->setEditIndex(I)V

    .line 648
    iput-object v0, p0, Lcom/reandroid/dex/model/DexInstruction;->mIns:Lcom/reandroid/dex/ins/Ins;

    const/4 v1, 0x1

    .line 649
    iput-boolean v1, p0, Lcom/reandroid/dex/model/DexInstruction;->mEdit:Z

    :cond_1
    return-object v0
.end method

.method public findDeclaration()Lcom/reandroid/dex/model/DexDeclaration;
    .locals 1

    .line 674
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexInstruction;->getKey()Lcom/reandroid/dex/key/Key;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 676
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexInstruction;->getClassRepository()Lcom/reandroid/dex/model/DexClassRepository;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 678
    invoke-interface {p0, v0}, Lcom/reandroid/dex/model/DexClassRepository;->getDexDeclaration(Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/model/DexDeclaration;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public getAddress()I
    .locals 0

    .line 99
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexInstruction;->getIns()Lcom/reandroid/dex/ins/Ins;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/ins/Ins;->getAddress()I

    move-result p0

    return p0
.end method

.method public getAsConstValue()Ljava/lang/Object;
    .locals 1

    const/4 v0, 0x0

    .line 414
    invoke-virtual {p0, v0}, Lcom/reandroid/dex/model/DexInstruction;->getAsConstValue(Lcom/reandroid/dex/key/TypeKey;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public getAsConstValue(Lcom/reandroid/dex/key/TypeKey;)Ljava/lang/Object;
    .locals 3

    .line 417
    sget-object v0, Lcom/reandroid/dex/ins/Opcode;->CONST_CLASS:Lcom/reandroid/dex/ins/Opcode;

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/model/DexInstruction;->is(Lcom/reandroid/dex/ins/Opcode;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 418
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexInstruction;->getKey()Lcom/reandroid/dex/key/Key;

    move-result-object p0

    return-object p0

    .line 420
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexInstruction;->isConstString()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_2

    if-eqz p1, :cond_1

    .line 421
    invoke-virtual {p1}, Lcom/reandroid/dex/key/TypeKey;->isPrimitive()Z

    move-result p1

    if-eqz p1, :cond_1

    return-object v1

    .line 424
    :cond_1
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexInstruction;->getString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 426
    :cond_2
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexInstruction;->isConstWide()Z

    move-result v0

    if-eqz v0, :cond_5

    .line 427
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexInstruction;->getAsLong()Ljava/lang/Long;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    if-eqz p1, :cond_4

    .line 428
    sget-object v2, Lcom/reandroid/dex/key/TypeKey;->TYPE_J:Lcom/reandroid/dex/key/TypeKey;

    invoke-virtual {v2, p1}, Lcom/reandroid/dex/key/TypeKey;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_4

    .line 431
    sget-object v2, Lcom/reandroid/dex/key/TypeKey;->TYPE_D:Lcom/reandroid/dex/key/TypeKey;

    invoke-virtual {v2, p1}, Lcom/reandroid/dex/key/TypeKey;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3

    .line 432
    invoke-static {v0, v1}, Ljava/lang/Double;->longBitsToDouble(J)D

    move-result-wide p0

    invoke-static {p0, p1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p0

    return-object p0

    .line 434
    :cond_3
    invoke-direct {p0, p1, v0, v1}, Lcom/reandroid/dex/model/DexInstruction;->getAsConstNumberValue(Lcom/reandroid/dex/key/TypeKey;J)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    .line 429
    :cond_4
    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p0

    return-object p0

    .line 436
    :cond_5
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexInstruction;->isConstInteger()Z

    move-result v0

    if-eqz v0, :cond_8

    .line 437
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexInstruction;->getAsInteger()Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    if-eqz p1, :cond_7

    .line 438
    sget-object v1, Lcom/reandroid/dex/key/TypeKey;->TYPE_I:Lcom/reandroid/dex/key/TypeKey;

    invoke-virtual {v1, p1}, Lcom/reandroid/dex/key/TypeKey;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_7

    .line 441
    sget-object v1, Lcom/reandroid/dex/key/TypeKey;->TYPE_F:Lcom/reandroid/dex/key/TypeKey;

    invoke-virtual {v1, p1}, Lcom/reandroid/dex/key/TypeKey;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_6

    .line 442
    invoke-static {v0}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result p0

    invoke-static {p0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p0

    return-object p0

    :cond_6
    int-to-long v0, v0

    .line 444
    invoke-direct {p0, p1, v0, v1}, Lcom/reandroid/dex/model/DexInstruction;->getAsConstNumberValue(Lcom/reandroid/dex/key/TypeKey;J)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    .line 439
    :cond_7
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    .line 446
    :cond_8
    sget-object p1, Lcom/reandroid/dex/ins/Opcode;->ARRAY_PAYLOAD:Lcom/reandroid/dex/ins/Opcode;

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/model/DexInstruction;->is(Lcom/reandroid/dex/ins/Opcode;)Z

    return-object v1
.end method

.method public getAsInteger()Ljava/lang/Integer;
    .locals 1

    .line 400
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexInstruction;->getIns()Lcom/reandroid/dex/ins/Ins;

    move-result-object p0

    .line 401
    instance-of v0, p0, Lcom/reandroid/arsc/item/IntegerReference;

    if-eqz v0, :cond_0

    .line 402
    check-cast p0, Lcom/reandroid/arsc/item/IntegerReference;

    invoke-interface {p0}, Lcom/reandroid/arsc/item/IntegerReference;->get()I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public getAsIntegerReference()Lcom/reandroid/arsc/item/IntegerReference;
    .locals 1

    .line 393
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexInstruction;->getIns()Lcom/reandroid/dex/ins/Ins;

    move-result-object p0

    .line 394
    instance-of v0, p0, Lcom/reandroid/dex/ins/ConstNumber;

    if-eqz v0, :cond_0

    .line 395
    check-cast p0, Lcom/reandroid/dex/ins/ConstNumber;

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public getAsLong()Ljava/lang/Long;
    .locals 2

    .line 407
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexInstruction;->getIns()Lcom/reandroid/dex/ins/Ins;

    move-result-object p0

    .line 408
    instance-of v0, p0, Lcom/reandroid/arsc/item/LongReference;

    if-eqz v0, :cond_0

    .line 409
    check-cast p0, Lcom/reandroid/arsc/item/LongReference;

    invoke-interface {p0}, Lcom/reandroid/arsc/item/LongReference;->getLong()J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public getCatches()Ljava/util/Iterator;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/model/DexCatch;",
            ">;"
        }
    .end annotation

    .line 510
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexInstruction;->getAddress()I

    move-result v0

    .line 511
    new-instance v1, Lcom/reandroid/dex/model/DexInstruction$1;

    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexInstruction;->getTries()Ljava/util/Iterator;

    move-result-object v2

    invoke-direct {v1, p0, v2, v0}, Lcom/reandroid/dex/model/DexInstruction$1;-><init>(Lcom/reandroid/dex/model/DexInstruction;Ljava/util/Iterator;I)V

    return-object v1
.end method

.method public getCatches(Lcom/reandroid/dex/key/TypeKey;)Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/key/TypeKey;",
            ")",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/model/DexCatch;",
            ">;"
        }
    .end annotation

    .line 507
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexInstruction;->getCatches()Ljava/util/Iterator;

    move-result-object p0

    new-instance v0, Lcom/reandroid/dex/model/DexInstruction$$ExternalSyntheticLambda2;

    invoke-direct {v0, p1}, Lcom/reandroid/dex/model/DexInstruction$$ExternalSyntheticLambda2;-><init>(Lcom/reandroid/dex/key/TypeKey;)V

    invoke-static {p0, v0}, Lcom/reandroid/utils/collection/FilterIterator;->of(Ljava/util/Iterator;Ljava/util/function/Predicate;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public getClassRepository()Lcom/reandroid/dex/model/DexClassRepository;
    .locals 0

    .line 920
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexInstruction;->getDexMethod()Lcom/reandroid/dex/model/DexMethod;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexMethod;->getClassRepository()Lcom/reandroid/dex/model/DexClassRepository;

    move-result-object p0

    return-object p0
.end method

.method public getCodeUnits()I
    .locals 0

    .line 103
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexInstruction;->getIns()Lcom/reandroid/dex/ins/Ins;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/ins/Ins;->getCodeUnits()I

    move-result p0

    return p0
.end method

.method public getDexMethod()Lcom/reandroid/dex/model/DexMethod;
    .locals 0

    .line 670
    iget-object p0, p0, Lcom/reandroid/dex/model/DexInstruction;->dexMethod:Lcom/reandroid/dex/model/DexMethod;

    return-object p0
.end method

.method public getIdSectionEntry()Lcom/reandroid/dex/id/IdItem;
    .locals 1

    .line 166
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexInstruction;->getIns()Lcom/reandroid/dex/ins/Ins;

    move-result-object p0

    .line 167
    instance-of v0, p0, Lcom/reandroid/dex/ins/SizeXIns;

    if-eqz v0, :cond_0

    .line 168
    check-cast p0, Lcom/reandroid/dex/ins/SizeXIns;

    invoke-virtual {p0}, Lcom/reandroid/dex/ins/SizeXIns;->getSectionId()Lcom/reandroid/dex/id/IdItem;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public getIndex()I
    .locals 0

    .line 897
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexInstruction;->getIns()Lcom/reandroid/dex/ins/Ins;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/ins/Ins;->getIndex()I

    move-result p0

    return p0
.end method

.method public getIns()Lcom/reandroid/dex/ins/Ins;
    .locals 4

    .line 625
    iget-object v0, p0, Lcom/reandroid/dex/model/DexInstruction;->mIns:Lcom/reandroid/dex/ins/Ins;

    .line 626
    iget-boolean v1, p0, Lcom/reandroid/dex/model/DexInstruction;->mEdit:Z

    if-nez v1, :cond_0

    .line 629
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexInstruction;->getDexMethod()Lcom/reandroid/dex/model/DexMethod;

    move-result-object v1

    .line 630
    invoke-virtual {v1}, Lcom/reandroid/dex/model/DexMethod;->getEditIndex()I

    move-result v2

    .line 631
    invoke-virtual {v0}, Lcom/reandroid/dex/ins/Ins;->getIndex()I

    move-result v3

    if-ge v2, v3, :cond_0

    .line 633
    invoke-virtual {v1}, Lcom/reandroid/dex/model/DexMethod;->getDefinition()Lcom/reandroid/dex/data/MethodDef;

    move-result-object v0

    .line 634
    invoke-virtual {v0, v3}, Lcom/reandroid/dex/data/MethodDef;->getInstruction(I)Lcom/reandroid/dex/ins/Ins;

    move-result-object v0

    .line 635
    iput-object v0, p0, Lcom/reandroid/dex/model/DexInstruction;->mIns:Lcom/reandroid/dex/ins/Ins;

    const/4 v1, 0x1

    .line 636
    iput-boolean v1, p0, Lcom/reandroid/dex/model/DexInstruction;->mEdit:Z

    :cond_0
    return-object v0
.end method

.method public getKey()Lcom/reandroid/dex/key/Key;
    .locals 0

    .line 153
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexInstruction;->getIdSectionEntry()Lcom/reandroid/dex/id/IdItem;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 155
    invoke-virtual {p0}, Lcom/reandroid/dex/id/IdItem;->getKey()Lcom/reandroid/dex/key/Key;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public getKeyAsField()Lcom/reandroid/dex/key/FieldKey;
    .locals 1

    .line 139
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexInstruction;->getIdSectionEntry()Lcom/reandroid/dex/id/IdItem;

    move-result-object p0

    .line 140
    instance-of v0, p0, Lcom/reandroid/dex/id/FieldId;

    if-eqz v0, :cond_0

    .line 141
    check-cast p0, Lcom/reandroid/dex/id/FieldId;

    invoke-virtual {p0}, Lcom/reandroid/dex/id/FieldId;->getKey()Lcom/reandroid/dex/key/FieldKey;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public getKeyAsMethod()Lcom/reandroid/dex/key/MethodKey;
    .locals 1

    .line 146
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexInstruction;->getIdSectionEntry()Lcom/reandroid/dex/id/IdItem;

    move-result-object p0

    .line 147
    instance-of v0, p0, Lcom/reandroid/dex/id/MethodId;

    if-eqz v0, :cond_0

    .line 148
    check-cast p0, Lcom/reandroid/dex/id/MethodId;

    invoke-virtual {p0}, Lcom/reandroid/dex/id/MethodId;->getKey()Lcom/reandroid/dex/key/MethodKey;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public getLineNumber()I
    .locals 1

    .line 752
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexInstruction;->getDexMethod()Lcom/reandroid/dex/model/DexMethod;

    move-result-object v0

    invoke-virtual {v0}, Lcom/reandroid/dex/model/DexMethod;->hasDebugSequence()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 753
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexInstruction;->lineNumber()Ljava/lang/Integer;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 755
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    return p0

    .line 757
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexInstruction;->getPrevious()Lcom/reandroid/dex/model/DexInstruction;

    move-result-object p0

    if-eqz p0, :cond_1

    .line 759
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexInstruction;->getLineNumber()I

    move-result p0

    return p0

    :cond_1
    const/4 p0, 0x0

    return p0
.end method

.method public getLineNumbers()Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 781
    invoke-direct {p0}, Lcom/reandroid/dex/model/DexInstruction;->debugLineNumbers()Ljava/util/Iterator;

    move-result-object p0

    new-instance v0, Lcom/reandroid/dex/model/DexInstruction$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lcom/reandroid/dex/model/DexInstruction$$ExternalSyntheticLambda0;-><init>()V

    invoke-static {p0, v0}, Lcom/reandroid/utils/collection/ComputeIterator;->of(Ljava/util/Iterator;Ljava/util/function/Function;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public getLocalFreeRegisters()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/reandroid/dex/common/Register;",
            ">;"
        }
    .end annotation

    .line 112
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexInstruction;->getDexMethod()Lcom/reandroid/dex/model/DexMethod;

    move-result-object v0

    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexInstruction;->getIndex()I

    move-result p0

    invoke-virtual {v0, p0}, Lcom/reandroid/dex/model/DexMethod;->getLocalFreeRegisters(I)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public getMoveResult()Lcom/reandroid/dex/model/DexInstruction;
    .locals 2

    .line 828
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexInstruction;->hasOutRegisters()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return-object v1

    .line 831
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexInstruction;->getNext()Lcom/reandroid/dex/model/DexInstruction;

    move-result-object p0

    if-eqz p0, :cond_1

    .line 832
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexInstruction;->isMoveResult()Z

    move-result v0

    if-eqz v0, :cond_1

    return-object p0

    :cond_1
    return-object v1
.end method

.method public getNext()Lcom/reandroid/dex/model/DexInstruction;
    .locals 1

    .line 816
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexInstruction;->getDexMethod()Lcom/reandroid/dex/model/DexMethod;

    move-result-object v0

    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexInstruction;->getIndex()I

    move-result p0

    add-int/lit8 p0, p0, 0x1

    invoke-virtual {v0, p0}, Lcom/reandroid/dex/model/DexMethod;->getInstruction(I)Lcom/reandroid/dex/model/DexInstruction;

    move-result-object p0

    return-object p0
.end method

.method public getNextInstructions()Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/model/DexInstruction;",
            ">;"
        }
    .end annotation

    .line 819
    new-instance v0, Lcom/reandroid/dex/model/DexInstruction$$ExternalSyntheticLambda9;

    invoke-direct {v0}, Lcom/reandroid/dex/model/DexInstruction$$ExternalSyntheticLambda9;-><init>()V

    invoke-static {p0, v0}, Lcom/reandroid/utils/collection/LinkedIterator;->of(Ljava/lang/Object;Ljava/util/function/Function;)Ljava/util/Iterator;

    move-result-object p0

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

    .line 622
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexInstruction;->getIns()Lcom/reandroid/dex/ins/Ins;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/ins/Ins;->getOpcode()Lcom/reandroid/dex/ins/Opcode;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic getOpcode()Lcom/reandroid/dex/program/InstructionOpcode;
    .locals 0

    .line 59
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexInstruction;->getOpcode()Lcom/reandroid/dex/ins/Opcode;

    move-result-object p0

    return-object p0
.end method

.method public getPrevious()Lcom/reandroid/dex/model/DexInstruction;
    .locals 1

    .line 822
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexInstruction;->getDexMethod()Lcom/reandroid/dex/model/DexMethod;

    move-result-object v0

    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexInstruction;->getIndex()I

    move-result p0

    add-int/lit8 p0, p0, -0x1

    invoke-virtual {v0, p0}, Lcom/reandroid/dex/model/DexMethod;->getInstruction(I)Lcom/reandroid/dex/model/DexInstruction;

    move-result-object p0

    return-object p0
.end method

.method public getPreviousInstructions()Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/model/DexInstruction;",
            ">;"
        }
    .end annotation

    .line 825
    new-instance v0, Lcom/reandroid/dex/model/DexInstruction$$ExternalSyntheticLambda8;

    invoke-direct {v0}, Lcom/reandroid/dex/model/DexInstruction$$ExternalSyntheticLambda8;-><init>()V

    invoke-static {p0, v0}, Lcom/reandroid/utils/collection/LinkedIterator;->of(Ljava/lang/Object;Ljava/util/function/Function;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public getPreviousReader(I)Lcom/reandroid/dex/model/DexInstruction;
    .locals 1

    .line 839
    invoke-static {}, Lcom/reandroid/utils/collection/CollectionUtil;->getAcceptAll()Ljava/util/function/Predicate;

    move-result-object v0

    invoke-virtual {p0, p1, v0}, Lcom/reandroid/dex/model/DexInstruction;->getPreviousReader(ILjava/util/function/Predicate;)Lcom/reandroid/dex/model/DexInstruction;

    move-result-object p0

    return-object p0
.end method

.method public getPreviousReader(ILcom/reandroid/dex/ins/Opcode;)Lcom/reandroid/dex/model/DexInstruction;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Lcom/reandroid/dex/ins/Opcode<",
            "*>;)",
            "Lcom/reandroid/dex/model/DexInstruction;"
        }
    .end annotation

    .line 842
    new-instance v0, Lcom/reandroid/dex/model/DexInstruction$$ExternalSyntheticLambda3;

    invoke-direct {v0, p2}, Lcom/reandroid/dex/model/DexInstruction$$ExternalSyntheticLambda3;-><init>(Lcom/reandroid/dex/ins/Opcode;)V

    invoke-virtual {p0, p1, v0}, Lcom/reandroid/dex/model/DexInstruction;->getPreviousReader(ILjava/util/function/Predicate;)Lcom/reandroid/dex/model/DexInstruction;

    move-result-object p0

    return-object p0
.end method

.method public getPreviousReader(ILjava/util/function/Predicate;)Lcom/reandroid/dex/model/DexInstruction;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/function/Predicate<",
            "Lcom/reandroid/dex/model/DexInstruction;",
            ">;)",
            "Lcom/reandroid/dex/model/DexInstruction;"
        }
    .end annotation

    .line 845
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexInstruction;->getPrevious()Lcom/reandroid/dex/model/DexInstruction;

    move-result-object p0

    :goto_0
    const/4 v0, 0x0

    if-eqz p0, :cond_4

    .line 847
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexInstruction;->getOpcode()Lcom/reandroid/dex/ins/Opcode;

    move-result-object v1

    .line 848
    invoke-virtual {v1}, Lcom/reandroid/dex/ins/Opcode;->isMove()Z

    move-result v2

    const/4 v3, 0x0

    if-eqz v2, :cond_0

    invoke-virtual {p0, v3}, Lcom/reandroid/dex/model/DexInstruction;->getRegister(I)I

    move-result v2

    if-ne v2, p1, :cond_0

    const/4 p1, 0x1

    .line 849
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/model/DexInstruction;->getRegister(I)I

    move-result p1

    goto :goto_2

    .line 851
    :cond_0
    invoke-virtual {v1}, Lcom/reandroid/dex/ins/Opcode;->getRegisterFormat()Lcom/reandroid/dex/common/RegisterFormat;

    move-result-object v1

    .line 852
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexInstruction;->getRegistersCount()I

    move-result v2

    :goto_1
    if-ge v3, v2, :cond_3

    .line 854
    invoke-virtual {p0, v3}, Lcom/reandroid/dex/model/DexInstruction;->getRegister(I)I

    move-result v4

    if-ne p1, v4, :cond_2

    sget-object v4, Lcom/reandroid/dex/common/RegisterType;->READ:Lcom/reandroid/dex/common/RegisterType;

    .line 855
    invoke-virtual {v1, v3}, Lcom/reandroid/dex/common/RegisterFormat;->get(I)Lcom/reandroid/dex/common/RegisterType;

    move-result-object v5

    invoke-virtual {v4, v5}, Lcom/reandroid/dex/common/RegisterType;->is(Lcom/reandroid/dex/common/RegisterType;)Z

    move-result v4

    if-eqz v4, :cond_2

    .line 856
    invoke-interface {p2, p0}, Ljava/util/function/Predicate;->test(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    return-object p0

    :cond_1
    return-object v0

    :cond_2
    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    .line 863
    :cond_3
    :goto_2
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexInstruction;->getPrevious()Lcom/reandroid/dex/model/DexInstruction;

    move-result-object p0

    goto :goto_0

    :cond_4
    return-object v0
.end method

.method public getPreviousSetter(I)Lcom/reandroid/dex/model/DexInstruction;
    .locals 1

    .line 868
    invoke-static {}, Lcom/reandroid/utils/collection/CollectionUtil;->getAcceptAll()Ljava/util/function/Predicate;

    move-result-object v0

    invoke-virtual {p0, p1, v0}, Lcom/reandroid/dex/model/DexInstruction;->getPreviousSetter(ILjava/util/function/Predicate;)Lcom/reandroid/dex/model/DexInstruction;

    move-result-object p0

    return-object p0
.end method

.method public getPreviousSetter(ILcom/reandroid/dex/ins/Opcode;)Lcom/reandroid/dex/model/DexInstruction;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Lcom/reandroid/dex/ins/Opcode<",
            "*>;)",
            "Lcom/reandroid/dex/model/DexInstruction;"
        }
    .end annotation

    .line 871
    new-instance v0, Lcom/reandroid/dex/model/DexInstruction$$ExternalSyntheticLambda7;

    invoke-direct {v0, p2}, Lcom/reandroid/dex/model/DexInstruction$$ExternalSyntheticLambda7;-><init>(Lcom/reandroid/dex/ins/Opcode;)V

    invoke-virtual {p0, p1, v0}, Lcom/reandroid/dex/model/DexInstruction;->getPreviousSetter(ILjava/util/function/Predicate;)Lcom/reandroid/dex/model/DexInstruction;

    move-result-object p0

    return-object p0
.end method

.method public getPreviousSetter(ILjava/util/function/Predicate;)Lcom/reandroid/dex/model/DexInstruction;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/function/Predicate<",
            "Lcom/reandroid/dex/model/DexInstruction;",
            ">;)",
            "Lcom/reandroid/dex/model/DexInstruction;"
        }
    .end annotation

    .line 874
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexInstruction;->getPrevious()Lcom/reandroid/dex/model/DexInstruction;

    move-result-object p0

    :goto_0
    const/4 v0, 0x0

    if-eqz p0, :cond_4

    .line 876
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexInstruction;->getOpcode()Lcom/reandroid/dex/ins/Opcode;

    move-result-object v1

    .line 877
    invoke-virtual {v1}, Lcom/reandroid/dex/ins/Opcode;->isMove()Z

    move-result v2

    const/4 v3, 0x0

    if-eqz v2, :cond_0

    invoke-virtual {p0, v3}, Lcom/reandroid/dex/model/DexInstruction;->getRegister(I)I

    move-result v2

    if-ne v2, p1, :cond_0

    const/4 p1, 0x1

    .line 878
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/model/DexInstruction;->getRegister(I)I

    move-result p1

    goto :goto_2

    .line 880
    :cond_0
    invoke-virtual {v1}, Lcom/reandroid/dex/ins/Opcode;->getRegisterFormat()Lcom/reandroid/dex/common/RegisterFormat;

    move-result-object v1

    .line 881
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexInstruction;->getRegistersCount()I

    move-result v2

    :goto_1
    if-ge v3, v2, :cond_3

    .line 883
    invoke-virtual {p0, v3}, Lcom/reandroid/dex/model/DexInstruction;->getRegister(I)I

    move-result v4

    if-ne p1, v4, :cond_2

    sget-object v4, Lcom/reandroid/dex/common/RegisterType;->WRITE:Lcom/reandroid/dex/common/RegisterType;

    .line 884
    invoke-virtual {v1, v3}, Lcom/reandroid/dex/common/RegisterFormat;->get(I)Lcom/reandroid/dex/common/RegisterType;

    move-result-object v5

    invoke-virtual {v4, v5}, Lcom/reandroid/dex/common/RegisterType;->is(Lcom/reandroid/dex/common/RegisterType;)Z

    move-result v4

    if-eqz v4, :cond_2

    .line 885
    invoke-interface {p2, p0}, Ljava/util/function/Predicate;->test(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    return-object p0

    :cond_1
    return-object v0

    :cond_2
    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    .line 892
    :cond_3
    :goto_2
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexInstruction;->getPrevious()Lcom/reandroid/dex/model/DexInstruction;

    move-result-object p0

    goto :goto_0

    :cond_4
    return-object v0
.end method

.method public getRegister()I
    .locals 1

    const/4 v0, 0x0

    .line 193
    invoke-virtual {p0, v0}, Lcom/reandroid/dex/model/DexInstruction;->getRegister(I)I

    move-result p0

    return p0
.end method

.method public getRegister(I)I
    .locals 2

    const/4 v0, -0x1

    if-gez p1, :cond_0

    return v0

    .line 186
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexInstruction;->getRegistersSet()Lcom/reandroid/dex/ins/RegistersSet;

    move-result-object p0

    .line 187
    invoke-interface {p0}, Lcom/reandroid/dex/ins/RegistersSet;->getRegistersCount()I

    move-result v1

    if-ge p1, v1, :cond_1

    .line 188
    invoke-interface {p0, p1}, Lcom/reandroid/dex/ins/RegistersSet;->getRegister(I)I

    move-result p0

    return p0

    :cond_1
    return v0
.end method

.method public getRegisterFormat()Lcom/reandroid/dex/common/RegisterFormat;
    .locals 0

    .line 173
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexInstruction;->getOpcode()Lcom/reandroid/dex/ins/Opcode;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/ins/Opcode;->getRegisterFormat()Lcom/reandroid/dex/common/RegisterFormat;

    move-result-object p0

    return-object p0
.end method

.method public getRegisters()[I
    .locals 1

    .line 233
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexInstruction;->getIns()Lcom/reandroid/dex/ins/Ins;

    move-result-object p0

    .line 234
    instance-of v0, p0, Lcom/reandroid/dex/ins/RegistersSet;

    if-eqz v0, :cond_0

    .line 235
    check-cast p0, Lcom/reandroid/dex/ins/RegistersSet;

    invoke-interface {p0}, Lcom/reandroid/dex/ins/RegistersSet;->getRegisters()[I

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public getRegistersCount()I
    .locals 1

    .line 196
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexInstruction;->getIns()Lcom/reandroid/dex/ins/Ins;

    move-result-object p0

    .line 197
    instance-of v0, p0, Lcom/reandroid/dex/ins/RegistersSet;

    if-eqz v0, :cond_0

    .line 198
    check-cast p0, Lcom/reandroid/dex/ins/RegistersSet;

    invoke-interface {p0}, Lcom/reandroid/dex/ins/RegistersSet;->getRegistersCount()I

    move-result p0

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public getRegistersSet()Lcom/reandroid/dex/ins/RegistersSet;
    .locals 1

    .line 176
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexInstruction;->getIns()Lcom/reandroid/dex/ins/Ins;

    move-result-object p0

    .line 177
    instance-of v0, p0, Lcom/reandroid/dex/ins/RegistersSet;

    if-eqz v0, :cond_0

    .line 178
    check-cast p0, Lcom/reandroid/dex/ins/RegistersSet;

    return-object p0

    .line 180
    :cond_0
    sget-object p0, Lcom/reandroid/dex/ins/RegistersSet;->NO_REGISTERS:Lcom/reandroid/dex/ins/RegistersSet;

    return-object p0
.end method

.method public getString()Ljava/lang/String;
    .locals 1

    .line 115
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexInstruction;->getIdSectionEntry()Lcom/reandroid/dex/id/IdItem;

    move-result-object p0

    .line 116
    instance-of v0, p0, Lcom/reandroid/dex/id/StringId;

    if-eqz v0, :cond_0

    .line 117
    check-cast p0, Lcom/reandroid/dex/id/StringId;

    invoke-virtual {p0}, Lcom/reandroid/dex/id/StringId;->getString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public getTargetAddress()I
    .locals 1

    .line 374
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexInstruction;->getIns()Lcom/reandroid/dex/ins/Ins;

    move-result-object p0

    .line 375
    instance-of v0, p0, Lcom/reandroid/dex/program/InstructionLabel;

    if-eqz v0, :cond_0

    .line 376
    check-cast p0, Lcom/reandroid/dex/program/InstructionLabel;

    invoke-interface {p0}, Lcom/reandroid/dex/program/InstructionLabel;->getTargetAddress()I

    move-result p0

    return p0

    :cond_0
    const/4 p0, -0x1

    return p0
.end method

.method public getTargetInstruction()Lcom/reandroid/dex/model/DexInstruction;
    .locals 1

    .line 684
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexInstruction;->getDexMethod()Lcom/reandroid/dex/model/DexMethod;

    move-result-object v0

    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexInstruction;->getIns()Lcom/reandroid/dex/ins/Ins;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/ins/Ins;->getTargetInstruction()Lcom/reandroid/dex/program/Instruction;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/ins/Ins;

    invoke-static {v0, p0}, Lcom/reandroid/dex/model/DexInstruction;->create(Lcom/reandroid/dex/model/DexMethod;Lcom/reandroid/dex/ins/Ins;)Lcom/reandroid/dex/model/DexInstruction;

    move-result-object p0

    return-object p0
.end method

.method public getTargetSwitchCases()Ljava/util/Iterator;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/model/DexInstruction;",
            ">;"
        }
    .end annotation

    .line 714
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexInstruction;->getIns()Lcom/reandroid/dex/ins/Ins;

    move-result-object v0

    .line 715
    instance-of v1, v0, Lcom/reandroid/dex/ins/InsSwitchPayload;

    if-nez v1, :cond_0

    .line 716
    invoke-static {}, Lcom/reandroid/utils/collection/EmptyIterator;->of()Lcom/reandroid/utils/collection/EmptyIterator;

    move-result-object p0

    return-object p0

    .line 718
    :cond_0
    check-cast v0, Lcom/reandroid/dex/ins/InsSwitchPayload;

    .line 719
    invoke-virtual {v0}, Lcom/reandroid/dex/ins/InsSwitchPayload;->iterator()Ljava/util/Iterator;

    move-result-object v0

    .line 720
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-nez v1, :cond_1

    .line 721
    invoke-static {}, Lcom/reandroid/utils/collection/EmptyIterator;->of()Lcom/reandroid/utils/collection/EmptyIterator;

    move-result-object p0

    return-object p0

    .line 723
    :cond_1
    new-instance v1, Lcom/reandroid/dex/model/DexInstruction$$ExternalSyntheticLambda5;

    invoke-direct {v1}, Lcom/reandroid/dex/model/DexInstruction$$ExternalSyntheticLambda5;-><init>()V

    invoke-static {v0, v1}, Lcom/reandroid/utils/collection/ComputeIterator;->of(Ljava/util/Iterator;Ljava/util/function/Function;)Ljava/util/Iterator;

    move-result-object v0

    .line 724
    invoke-static {v0}, Lcom/reandroid/utils/collection/CollectionUtil;->copyOfUniqueOf(Ljava/util/Iterator;)Ljava/util/Iterator;

    move-result-object v0

    .line 725
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexInstruction;->getDexMethod()Lcom/reandroid/dex/model/DexMethod;

    move-result-object p0

    invoke-static {v0}, Lcom/reandroid/utils/ObjectsUtil;->cast(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Iterator;

    invoke-static {p0, v0}, Lcom/reandroid/dex/model/DexInstruction;->createAll(Lcom/reandroid/dex/model/DexMethod;Ljava/util/Iterator;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public getTargetingCatches()Ljava/util/Iterator;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/model/DexCatch;",
            ">;"
        }
    .end annotation

    .line 743
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexInstruction;->getAddress()I

    move-result v0

    .line 744
    new-instance v1, Lcom/reandroid/dex/model/DexInstruction$2;

    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexInstruction;->getDexMethod()Lcom/reandroid/dex/model/DexMethod;

    move-result-object v2

    invoke-virtual {v2}, Lcom/reandroid/dex/model/DexMethod;->getDexTry()Ljava/util/Iterator;

    move-result-object v2

    invoke-direct {v1, p0, v2, v0}, Lcom/reandroid/dex/model/DexInstruction$2;-><init>(Lcom/reandroid/dex/model/DexInstruction;Ljava/util/Iterator;I)V

    return-object v1
.end method

.method public getTargetingInstructions()Ljava/util/Iterator;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/model/DexInstruction;",
            ">;"
        }
    .end annotation

    .line 701
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexInstruction;->getDexMethod()Lcom/reandroid/dex/model/DexMethod;

    move-result-object v0

    .line 702
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexInstruction;->getIns()Lcom/reandroid/dex/ins/Ins;

    move-result-object p0

    const-class v1, Lcom/reandroid/dex/ins/Ins;

    invoke-virtual {p0, v1}, Lcom/reandroid/dex/ins/Ins;->getForcedReferencingLabels(Ljava/lang/Class;)Ljava/util/Iterator;

    move-result-object p0

    invoke-static {p0}, Lcom/reandroid/utils/collection/CollectionUtil;->copyOf(Ljava/util/Iterator;)Ljava/util/Iterator;

    move-result-object p0

    .line 701
    invoke-static {v0, p0}, Lcom/reandroid/dex/model/DexInstruction;->createAll(Lcom/reandroid/dex/model/DexMethod;Ljava/util/Iterator;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public getTargetingInstructionsIfOpcode(Ljava/util/function/Predicate;)Ljava/util/Iterator;
    .locals 2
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

    .line 705
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexInstruction;->getIns()Lcom/reandroid/dex/ins/Ins;

    move-result-object v0

    const-class v1, Lcom/reandroid/dex/ins/Ins;

    invoke-virtual {v0, v1}, Lcom/reandroid/dex/ins/Ins;->getForcedReferencingLabels(Ljava/lang/Class;)Ljava/util/Iterator;

    move-result-object v0

    invoke-static {v0}, Lcom/reandroid/utils/collection/CollectionUtil;->copyOf(Ljava/util/Iterator;)Ljava/util/Iterator;

    move-result-object v0

    .line 706
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-nez v1, :cond_0

    .line 707
    invoke-static {}, Lcom/reandroid/utils/collection/EmptyIterator;->of()Lcom/reandroid/utils/collection/EmptyIterator;

    move-result-object p0

    return-object p0

    .line 709
    :cond_0
    new-instance v1, Lcom/reandroid/dex/model/DexInstruction$$ExternalSyntheticLambda4;

    invoke-direct {v1, p1}, Lcom/reandroid/dex/model/DexInstruction$$ExternalSyntheticLambda4;-><init>(Ljava/util/function/Predicate;)V

    invoke-static {v0, v1}, Lcom/reandroid/utils/collection/FilterIterator;->of(Ljava/util/Iterator;Ljava/util/function/Predicate;)Ljava/util/Iterator;

    move-result-object p1

    .line 710
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexInstruction;->getDexMethod()Lcom/reandroid/dex/model/DexMethod;

    move-result-object p0

    invoke-static {p0, p1}, Lcom/reandroid/dex/model/DexInstruction;->createAll(Lcom/reandroid/dex/model/DexMethod;Ljava/util/Iterator;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public getTargetingSwitch()Lcom/reandroid/dex/model/DexInstruction;
    .locals 1

    const/4 v0, 0x0

    .line 728
    invoke-virtual {p0, v0}, Lcom/reandroid/dex/model/DexInstruction;->getTargetingSwitches(Lcom/reandroid/dex/ins/Opcode;)Ljava/util/Iterator;

    move-result-object p0

    invoke-static {p0}, Lcom/reandroid/utils/collection/CollectionUtil;->getFirst(Ljava/util/Iterator;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/model/DexInstruction;

    return-object p0
.end method

.method public getTargetingSwitches(Lcom/reandroid/dex/ins/Opcode;)Ljava/util/Iterator;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/ins/Opcode<",
            "+",
            "Lcom/reandroid/dex/ins/InsSwitch;",
            ">;)",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/model/DexInstruction;",
            ">;"
        }
    .end annotation

    .line 731
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexInstruction;->getIns()Lcom/reandroid/dex/ins/Ins;

    move-result-object v0

    const-class v1, Lcom/reandroid/dex/ins/SwitchEntry;

    invoke-virtual {v0, v1}, Lcom/reandroid/dex/ins/Ins;->getForcedReferencingLabels(Ljava/lang/Class;)Ljava/util/Iterator;

    move-result-object v0

    .line 732
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-nez v1, :cond_0

    .line 733
    invoke-static {}, Lcom/reandroid/utils/collection/EmptyIterator;->of()Lcom/reandroid/utils/collection/EmptyIterator;

    move-result-object p0

    return-object p0

    .line 735
    :cond_0
    new-instance v1, Lcom/reandroid/dex/model/DexInstruction$$ExternalSyntheticLambda11;

    invoke-direct {v1}, Lcom/reandroid/dex/model/DexInstruction$$ExternalSyntheticLambda11;-><init>()V

    invoke-static {v0, v1}, Lcom/reandroid/utils/collection/ComputeIterator;->of(Ljava/util/Iterator;Ljava/util/function/Function;)Ljava/util/Iterator;

    move-result-object v0

    if-eqz p1, :cond_1

    .line 737
    new-instance v1, Lcom/reandroid/dex/model/DexInstruction$$ExternalSyntheticLambda1;

    invoke-direct {v1, p1}, Lcom/reandroid/dex/model/DexInstruction$$ExternalSyntheticLambda1;-><init>(Lcom/reandroid/dex/ins/Opcode;)V

    invoke-static {v0, v1}, Lcom/reandroid/utils/collection/FilterIterator;->of(Ljava/util/Iterator;Ljava/util/function/Predicate;)Ljava/util/Iterator;

    move-result-object v0

    .line 739
    :cond_1
    invoke-static {v0}, Lcom/reandroid/utils/collection/CollectionUtil;->copyOfUniqueOf(Ljava/util/Iterator;)Ljava/util/Iterator;

    move-result-object p1

    .line 740
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexInstruction;->getDexMethod()Lcom/reandroid/dex/model/DexMethod;

    move-result-object p0

    invoke-static {p0, p1}, Lcom/reandroid/dex/model/DexInstruction;->createAll(Lcom/reandroid/dex/model/DexMethod;Ljava/util/Iterator;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public getTries()Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/model/DexTry;",
            ">;"
        }
    .end annotation

    .line 519
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexInstruction;->getDexMethod()Lcom/reandroid/dex/model/DexMethod;

    move-result-object v0

    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexInstruction;->getAddress()I

    move-result p0

    invoke-virtual {v0, p0}, Lcom/reandroid/dex/model/DexMethod;->getDexTry(I)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public hasLineNumber(I)Z
    .locals 1

    .line 772
    invoke-direct {p0}, Lcom/reandroid/dex/model/DexInstruction;->debugLineNumbers()Ljava/util/Iterator;

    move-result-object p0

    .line 773
    :cond_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 774
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/dex/debug/DebugLineNumberBlock;

    invoke-virtual {v0}, Lcom/reandroid/dex/debug/DebugLineNumberBlock;->getLineNumber()I

    move-result v0

    if-ne v0, p1, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_1
    const/4 p0, 0x0

    return p0
.end method

.method public hasOutRegisters()Z
    .locals 0

    .line 371
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexInstruction;->getOpcode()Lcom/reandroid/dex/ins/Opcode;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/ins/Opcode;->hasOutRegisters()Z

    move-result p0

    return p0
.end method

.method public hasTargetingInstructions()Z
    .locals 1

    .line 687
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexInstruction;->getIns()Lcom/reandroid/dex/ins/Ins;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/ins/Ins;->getForcedReferencingLabels()Ljava/util/Iterator;

    move-result-object p0

    .line 688
    :cond_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 689
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/dex/program/InstructionLabel;

    .line 690
    instance-of v0, v0, Lcom/reandroid/dex/debug/DebugElementBlock;

    if-nez v0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_1
    const/4 p0, 0x0

    return p0
.end method

.method public hasTargetingInstructionsIfOpcode(Ljava/util/function/Predicate;)Z
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/function/Predicate<",
            "Lcom/reandroid/dex/ins/Opcode<",
            "*>;>;)Z"
        }
    .end annotation

    .line 697
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexInstruction;->getIns()Lcom/reandroid/dex/ins/Ins;

    move-result-object p0

    const-class v0, Lcom/reandroid/dex/ins/Ins;

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/ins/Ins;->getForcedReferencingLabels(Ljava/lang/Class;)Ljava/util/Iterator;

    move-result-object p0

    new-instance v0, Lcom/reandroid/dex/model/DexInstruction$$ExternalSyntheticLambda6;

    invoke-direct {v0, p1}, Lcom/reandroid/dex/model/DexInstruction$$ExternalSyntheticLambda6;-><init>(Ljava/util/function/Predicate;)V

    invoke-static {p0, v0}, Lcom/reandroid/utils/collection/FilterIterator;->of(Ljava/util/Iterator;Ljava/util/function/Predicate;)Ljava/util/Iterator;

    move-result-object p0

    .line 698
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p0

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

    .line 266
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexInstruction;->getOpcode()Lcom/reandroid/dex/ins/Opcode;

    move-result-object p0

    if-ne p1, p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public isArrayGet()Z
    .locals 0

    .line 314
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexInstruction;->getOpcode()Lcom/reandroid/dex/ins/Opcode;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/ins/Opcode;->isArrayGet()Z

    move-result p0

    return p0
.end method

.method public isArrayOp()Z
    .locals 0

    .line 311
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexInstruction;->getOpcode()Lcom/reandroid/dex/ins/Opcode;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/ins/Opcode;->isArrayOp()Z

    move-result p0

    return p0
.end method

.method public isArrayPut()Z
    .locals 0

    .line 317
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexInstruction;->getOpcode()Lcom/reandroid/dex/ins/Opcode;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/ins/Opcode;->isArrayPut()Z

    move-result p0

    return p0
.end method

.method public isConst()Z
    .locals 1

    .line 269
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexInstruction;->getOpcode()Lcom/reandroid/dex/ins/Opcode;

    move-result-object p0

    .line 270
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/Opcode;->isConstNumber()Z

    move-result v0

    if-nez v0, :cond_0

    .line 271
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/Opcode;->isConstString()Z

    move-result v0

    if-nez v0, :cond_0

    sget-object v0, Lcom/reandroid/dex/ins/Opcode;->CONST_CLASS:Lcom/reandroid/dex/ins/Opcode;

    if-eq p0, v0, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    const/4 p0, 0x1

    return p0
.end method

.method public isConstInteger()Z
    .locals 0

    .line 281
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexInstruction;->getOpcode()Lcom/reandroid/dex/ins/Opcode;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/ins/Opcode;->isConstInteger()Z

    move-result p0

    return p0
.end method

.method public isConstNumber()Z
    .locals 0

    .line 278
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexInstruction;->getOpcode()Lcom/reandroid/dex/ins/Opcode;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/ins/Opcode;->isConstNumber()Z

    move-result p0

    return p0
.end method

.method public isConstString()Z
    .locals 0

    .line 275
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexInstruction;->getOpcode()Lcom/reandroid/dex/ins/Opcode;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/ins/Opcode;->isConstString()Z

    move-result p0

    return p0
.end method

.method public isConstWide()Z
    .locals 0

    .line 284
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexInstruction;->getOpcode()Lcom/reandroid/dex/ins/Opcode;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/ins/Opcode;->isConstWide()Z

    move-result p0

    return p0
.end method

.method public isFieldGet()Z
    .locals 0

    .line 335
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexInstruction;->getOpcode()Lcom/reandroid/dex/ins/Opcode;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/ins/Opcode;->isFieldGet()Z

    move-result p0

    return p0
.end method

.method public isFieldInstanceGet()Z
    .locals 0

    .line 320
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexInstruction;->getOpcode()Lcom/reandroid/dex/ins/Opcode;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/ins/Opcode;->isFieldInstanceGet()Z

    move-result p0

    return p0
.end method

.method public isFieldInstanceOp()Z
    .locals 0

    .line 326
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexInstruction;->getOpcode()Lcom/reandroid/dex/ins/Opcode;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/ins/Opcode;->isFieldInstanceOp()Z

    move-result p0

    return p0
.end method

.method public isFieldInstancePut()Z
    .locals 0

    .line 323
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexInstruction;->getOpcode()Lcom/reandroid/dex/ins/Opcode;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/ins/Opcode;->isFieldInstancePut()Z

    move-result p0

    return p0
.end method

.method public isFieldOp()Z
    .locals 0

    .line 344
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexInstruction;->getOpcode()Lcom/reandroid/dex/ins/Opcode;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/ins/Opcode;->isFieldOp()Z

    move-result p0

    return p0
.end method

.method public isFieldPut()Z
    .locals 0

    .line 338
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexInstruction;->getOpcode()Lcom/reandroid/dex/ins/Opcode;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/ins/Opcode;->isFieldPut()Z

    move-result p0

    return p0
.end method

.method public isFieldStaticGet()Z
    .locals 0

    .line 329
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexInstruction;->getOpcode()Lcom/reandroid/dex/ins/Opcode;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/ins/Opcode;->isFieldStaticGet()Z

    move-result p0

    return p0
.end method

.method public isFieldStaticOp()Z
    .locals 0

    .line 341
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexInstruction;->getOpcode()Lcom/reandroid/dex/ins/Opcode;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/ins/Opcode;->isFieldStaticOp()Z

    move-result p0

    return p0
.end method

.method public isFieldStaticPut()Z
    .locals 0

    .line 332
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexInstruction;->getOpcode()Lcom/reandroid/dex/ins/Opcode;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/ins/Opcode;->isFieldStaticPut()Z

    move-result p0

    return p0
.end method

.method public isGoto()Z
    .locals 0

    .line 287
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexInstruction;->getOpcode()Lcom/reandroid/dex/ins/Opcode;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/ins/Opcode;->isGoto()Z

    move-result p0

    return p0
.end method

.method public isIfTest()Z
    .locals 0

    .line 290
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexInstruction;->getOpcode()Lcom/reandroid/dex/ins/Opcode;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/ins/Opcode;->isIfTest()Z

    move-result p0

    return p0
.end method

.method public isInsBranching()Z
    .locals 0

    .line 308
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexInstruction;->getOpcode()Lcom/reandroid/dex/ins/Opcode;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/ins/Opcode;->isInsBranching()Z

    move-result p0

    return p0
.end method

.method public isMethodExit()Z
    .locals 0

    .line 305
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexInstruction;->getOpcode()Lcom/reandroid/dex/ins/Opcode;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/ins/Opcode;->isMethodExit()Z

    move-result p0

    return p0
.end method

.method public isMethodInvoke()Z
    .locals 0

    .line 362
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexInstruction;->getOpcode()Lcom/reandroid/dex/ins/Opcode;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/ins/Opcode;->isMethodInvoke()Z

    move-result p0

    return p0
.end method

.method public isMethodInvokeDirect()Z
    .locals 0

    .line 353
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexInstruction;->getOpcode()Lcom/reandroid/dex/ins/Opcode;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/ins/Opcode;->isMethodInvokeDirect()Z

    move-result p0

    return p0
.end method

.method public isMethodInvokeInterface()Z
    .locals 0

    .line 359
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexInstruction;->getOpcode()Lcom/reandroid/dex/ins/Opcode;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/ins/Opcode;->isMethodInvokeInterface()Z

    move-result p0

    return p0
.end method

.method public isMethodInvokeStatic()Z
    .locals 0

    .line 356
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexInstruction;->getOpcode()Lcom/reandroid/dex/ins/Opcode;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/ins/Opcode;->isMethodInvokeStatic()Z

    move-result p0

    return p0
.end method

.method public isMethodInvokeSuper()Z
    .locals 0

    .line 350
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexInstruction;->getOpcode()Lcom/reandroid/dex/ins/Opcode;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/ins/Opcode;->isMethodInvokeSuper()Z

    move-result p0

    return p0
.end method

.method public isMethodInvokeVirtual()Z
    .locals 0

    .line 347
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexInstruction;->getOpcode()Lcom/reandroid/dex/ins/Opcode;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/ins/Opcode;->isMethodInvokeVirtual()Z

    move-result p0

    return p0
.end method

.method public isMove()Z
    .locals 0

    .line 365
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexInstruction;->getOpcode()Lcom/reandroid/dex/ins/Opcode;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/ins/Opcode;->isMove()Z

    move-result p0

    return p0
.end method

.method public isMoveResult()Z
    .locals 0

    .line 368
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexInstruction;->getOpcode()Lcom/reandroid/dex/ins/Opcode;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/ins/Opcode;->isMoveResult()Z

    move-result p0

    return p0
.end method

.method public isPayload()Z
    .locals 0

    .line 296
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexInstruction;->getOpcode()Lcom/reandroid/dex/ins/Opcode;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/ins/Opcode;->isPayload()Z

    move-result p0

    return p0
.end method

.method public isRemoved()Z
    .locals 2

    .line 613
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexInstruction;->getDexMethod()Lcom/reandroid/dex/model/DexMethod;

    move-result-object v0

    invoke-virtual {v0}, Lcom/reandroid/dex/model/DexMethod;->isRemoved()Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    return v1

    .line 616
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexInstruction;->getIns()Lcom/reandroid/dex/ins/Ins;

    move-result-object p0

    if-eqz p0, :cond_1

    .line 617
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/Ins;->isRemoved()Z

    move-result p0

    if-nez p0, :cond_1

    const/4 p0, 0x0

    return p0

    :cond_1
    return v1
.end method

.method public isReturn()Z
    .locals 0

    .line 299
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexInstruction;->getOpcode()Lcom/reandroid/dex/ins/Opcode;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/ins/Opcode;->isReturn()Z

    move-result p0

    return p0
.end method

.method public isSwitch()Z
    .locals 0

    .line 293
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexInstruction;->getOpcode()Lcom/reandroid/dex/ins/Opcode;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/ins/Opcode;->isSwitch()Z

    move-result p0

    return p0
.end method

.method public isThrow()Z
    .locals 1

    .line 302
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexInstruction;->getOpcode()Lcom/reandroid/dex/ins/Opcode;

    move-result-object p0

    sget-object v0, Lcom/reandroid/dex/ins/Opcode;->THROW:Lcom/reandroid/dex/ins/Opcode;

    if-ne p0, v0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public lineNumber()Ljava/lang/Integer;
    .locals 0

    .line 765
    invoke-direct {p0}, Lcom/reandroid/dex/model/DexInstruction;->debugLineNumbers()Ljava/util/Iterator;

    move-result-object p0

    invoke-static {p0}, Lcom/reandroid/utils/collection/CollectionUtil;->getLast(Ljava/util/Iterator;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/debug/DebugLineNumberBlock;

    if-eqz p0, :cond_0

    .line 767
    invoke-virtual {p0}, Lcom/reandroid/dex/debug/DebugLineNumberBlock;->getLineNumber()I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public merge(Lcom/reandroid/dex/model/DexInstruction;)V
    .locals 0

    .line 915
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexInstruction;->getIns()Lcom/reandroid/dex/ins/Ins;

    move-result-object p0

    invoke-virtual {p1}, Lcom/reandroid/dex/model/DexInstruction;->getIns()Lcom/reandroid/dex/ins/Ins;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/ins/Ins;->merge(Lcom/reandroid/dex/ins/Ins;)V

    return-void
.end method

.method public moveBackward()V
    .locals 1

    .line 900
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexInstruction;->getIndex()I

    move-result v0

    if-eqz v0, :cond_0

    .line 902
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexInstruction;->edit()Lcom/reandroid/dex/ins/Ins;

    move-result-object p0

    add-int/lit8 v0, v0, -0x1

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/ins/Ins;->moveTo(I)V

    :cond_0
    return-void
.end method

.method public moveForward()V
    .locals 2

    .line 906
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexInstruction;->getIndex()I

    move-result v0

    add-int/lit8 v0, v0, 0x1

    .line 907
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexInstruction;->getDexMethod()Lcom/reandroid/dex/model/DexMethod;

    move-result-object v1

    invoke-virtual {v1}, Lcom/reandroid/dex/model/DexMethod;->getInstructionsCount()I

    move-result v1

    if-ge v0, v1, :cond_0

    .line 908
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexInstruction;->edit()Lcom/reandroid/dex/ins/Ins;

    move-result-object p0

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/ins/Ins;->moveTo(I)V

    :cond_0
    return-void
.end method

.method public moveTo(I)V
    .locals 0

    .line 912
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexInstruction;->edit()Lcom/reandroid/dex/ins/Ins;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/ins/Ins;->moveTo(I)V

    return-void
.end method

.method public programType()Lcom/reandroid/dex/program/ProgramType;
    .locals 0

    .line 930
    sget-object p0, Lcom/reandroid/dex/program/ProgramType;->DEX:Lcom/reandroid/dex/program/ProgramType;

    return-object p0
.end method

.method public removeRegisterAt(I)Z
    .locals 1

    .line 247
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexInstruction;->edit()Lcom/reandroid/dex/ins/Ins;

    move-result-object p0

    .line 248
    instance-of v0, p0, Lcom/reandroid/dex/ins/RegistersSet;

    if-eqz v0, :cond_0

    .line 249
    check-cast p0, Lcom/reandroid/dex/ins/RegistersSet;

    invoke-interface {p0, p1}, Lcom/reandroid/dex/ins/RegistersSet;->removeRegisterAt(I)Z

    move-result p0

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public removeSafe()Lcom/reandroid/dex/model/DexInstruction;
    .locals 1

    .line 592
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexInstruction;->safeToRemove()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 593
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexInstruction;->isRemoved()Z

    move-result v0

    if-nez v0, :cond_0

    .line 594
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexInstruction;->removeSelf()V

    :cond_0
    const/4 p0, 0x0

    return-object p0

    .line 598
    :cond_1
    sget-object v0, Lcom/reandroid/dex/ins/Opcode;->NOP:Lcom/reandroid/dex/ins/Opcode;

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/model/DexInstruction;->is(Lcom/reandroid/dex/ins/Opcode;)Z

    move-result v0

    if-eqz v0, :cond_2

    return-object p0

    .line 601
    :cond_2
    sget-object v0, Lcom/reandroid/dex/ins/Opcode;->NOP:Lcom/reandroid/dex/ins/Opcode;

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/model/DexInstruction;->replace(Lcom/reandroid/dex/ins/Opcode;)Lcom/reandroid/dex/model/DexInstruction;

    move-result-object p0

    return-object p0
.end method

.method public removeSelf()V
    .locals 1

    .line 605
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexInstruction;->edit()Lcom/reandroid/dex/ins/Ins;

    move-result-object p0

    .line 606
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/Ins;->getInstructionList()Lcom/reandroid/dex/data/InstructionList;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 608
    invoke-virtual {v0, p0}, Lcom/reandroid/dex/data/InstructionList;->remove(Lcom/reandroid/dex/ins/Ins;)Z

    :cond_0
    return-void
.end method

.method public replace(Lcom/reandroid/dex/ins/Opcode;)Lcom/reandroid/dex/model/DexInstruction;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/ins/Opcode<",
            "*>;)",
            "Lcom/reandroid/dex/model/DexInstruction;"
        }
    .end annotation

    .line 523
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexInstruction;->getDexMethod()Lcom/reandroid/dex/model/DexMethod;

    move-result-object v0

    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexInstruction;->edit()Lcom/reandroid/dex/ins/Ins;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/ins/Ins;->replace(Lcom/reandroid/dex/ins/Opcode;)Lcom/reandroid/dex/ins/Ins;

    move-result-object p0

    invoke-static {v0, p0}, Lcom/reandroid/dex/model/DexInstruction;->create(Lcom/reandroid/dex/model/DexMethod;Lcom/reandroid/dex/ins/Ins;)Lcom/reandroid/dex/model/DexInstruction;

    move-result-object p0

    return-object p0
.end method

.method public replace(Lcom/reandroid/dex/smali/model/SmaliInstruction;)Lcom/reandroid/dex/model/DexInstruction;
    .locals 1

    .line 526
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/model/SmaliInstruction;->getOpcode()Lcom/reandroid/dex/ins/Opcode;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/model/DexInstruction;->replace(Lcom/reandroid/dex/ins/Opcode;)Lcom/reandroid/dex/model/DexInstruction;

    move-result-object p0

    .line 527
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexInstruction;->getIns()Lcom/reandroid/dex/ins/Ins;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/reandroid/dex/ins/Ins;->fromSmali(Lcom/reandroid/dex/smali/model/SmaliInstruction;)V

    return-object p0
.end method

.method public replaceFromSmaliAll(Lcom/reandroid/dex/smali/SmaliReader;)Lcom/reandroid/dex/model/DexInstruction;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 556
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexInstruction;->getDexMethod()Lcom/reandroid/dex/model/DexMethod;

    move-result-object v0

    invoke-static {v0}, Lcom/reandroid/dex/smali/model/SmaliMethod;->create(Lcom/reandroid/dex/program/MethodProgram;)Lcom/reandroid/dex/smali/model/SmaliMethod;

    move-result-object v0

    .line 557
    invoke-virtual {v0}, Lcom/reandroid/dex/smali/model/SmaliMethod;->getCodeSet()Lcom/reandroid/dex/smali/model/SmaliCodeSet;

    move-result-object v1

    invoke-virtual {v1, p1}, Lcom/reandroid/dex/smali/model/SmaliCodeSet;->parse(Lcom/reandroid/dex/smali/SmaliReader;)V

    .line 559
    invoke-virtual {v0}, Lcom/reandroid/dex/smali/model/SmaliMethod;->getInstructions()Ljava/util/Iterator;

    move-result-object p1

    .line 560
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 561
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/dex/smali/model/SmaliInstruction;

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/model/DexInstruction;->replace(Lcom/reandroid/dex/smali/model/SmaliInstruction;)Lcom/reandroid/dex/model/DexInstruction;

    move-result-object p0

    .line 563
    :cond_0
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 564
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/dex/smali/model/SmaliInstruction;

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/model/DexInstruction;->createNext(Lcom/reandroid/dex/smali/model/SmaliInstruction;)Lcom/reandroid/dex/model/DexInstruction;

    move-result-object p0

    goto :goto_0

    :cond_1
    return-object p0
.end method

.method public replaceFromSmaliAll(Ljava/lang/String;)Lcom/reandroid/dex/model/DexInstruction;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 553
    invoke-static {p1}, Lcom/reandroid/dex/smali/SmaliReader;->of(Ljava/lang/String;)Lcom/reandroid/dex/smali/SmaliReader;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/model/DexInstruction;->replaceFromSmaliAll(Lcom/reandroid/dex/smali/SmaliReader;)Lcom/reandroid/dex/model/DexInstruction;

    move-result-object p0

    return-object p0
.end method

.method public replaceWithSmali(Lcom/reandroid/dex/smali/SmaliReader;)Lcom/reandroid/dex/model/DexInstruction;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 548
    new-instance v0, Lcom/reandroid/dex/smali/model/SmaliInstruction;

    invoke-direct {v0}, Lcom/reandroid/dex/smali/model/SmaliInstruction;-><init>()V

    .line 549
    invoke-virtual {v0, p1}, Lcom/reandroid/dex/smali/model/SmaliInstruction;->parse(Lcom/reandroid/dex/smali/SmaliReader;)V

    .line 550
    invoke-virtual {p0, v0}, Lcom/reandroid/dex/model/DexInstruction;->replace(Lcom/reandroid/dex/smali/model/SmaliInstruction;)Lcom/reandroid/dex/model/DexInstruction;

    move-result-object p0

    return-object p0
.end method

.method public replaceWithSmali(Ljava/lang/String;)Lcom/reandroid/dex/model/DexInstruction;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 545
    invoke-static {p1}, Lcom/reandroid/dex/smali/SmaliReader;->of(Ljava/lang/String;)Lcom/reandroid/dex/smali/SmaliReader;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/model/DexInstruction;->replaceWithSmali(Lcom/reandroid/dex/smali/SmaliReader;)Lcom/reandroid/dex/model/DexInstruction;

    move-result-object p0

    return-object p0
.end method

.method public safeToRemove()Z
    .locals 4

    .line 802
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexInstruction;->isRemoved()Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    return v1

    .line 805
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexInstruction;->hasTargetingInstructions()Z

    move-result v0

    const/4 v2, 0x0

    if-eqz v0, :cond_1

    return v2

    .line 808
    :cond_1
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexInstruction;->getPrevious()Lcom/reandroid/dex/model/DexInstruction;

    move-result-object v0

    if-eqz v0, :cond_3

    .line 809
    invoke-virtual {v0}, Lcom/reandroid/dex/model/DexInstruction;->isIfTest()Z

    move-result v3

    if-eqz v3, :cond_3

    .line 810
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexInstruction;->getNext()Lcom/reandroid/dex/model/DexInstruction;

    move-result-object p0

    if-eqz p0, :cond_2

    .line 811
    invoke-virtual {v0}, Lcom/reandroid/dex/model/DexInstruction;->getTargetAddress()I

    move-result v0

    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexInstruction;->getAddress()I

    move-result p0

    if-eq v0, p0, :cond_2

    return v1

    :cond_2
    return v2

    :cond_3
    return v1
.end method

.method public setAsInteger(I)V
    .locals 1

    .line 489
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexInstruction;->edit()Lcom/reandroid/dex/ins/Ins;

    move-result-object p0

    .line 490
    instance-of v0, p0, Lcom/reandroid/dex/ins/ConstNumber;

    if-eqz v0, :cond_0

    .line 491
    check-cast p0, Lcom/reandroid/dex/ins/ConstNumber;

    invoke-interface {p0, p1}, Lcom/reandroid/dex/ins/ConstNumber;->set(I)V

    :cond_0
    return-void
.end method

.method public setAsLong(J)V
    .locals 1

    .line 495
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexInstruction;->edit()Lcom/reandroid/dex/ins/Ins;

    move-result-object p0

    .line 496
    instance-of v0, p0, Lcom/reandroid/dex/ins/ConstNumberLong;

    if-eqz v0, :cond_0

    .line 497
    check-cast p0, Lcom/reandroid/dex/ins/ConstNumberLong;

    invoke-interface {p0, p1, p2}, Lcom/reandroid/dex/ins/ConstNumberLong;->set(J)V

    :cond_0
    return-void
.end method

.method public setKey(Lcom/reandroid/dex/key/Key;)V
    .locals 1

    .line 160
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexInstruction;->getIns()Lcom/reandroid/dex/ins/Ins;

    move-result-object v0

    .line 161
    instance-of v0, v0, Lcom/reandroid/dex/ins/SizeXIns;

    if-eqz v0, :cond_0

    .line 162
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexInstruction;->edit()Lcom/reandroid/dex/ins/Ins;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/ins/SizeXIns;

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/ins/SizeXIns;->setKey(Lcom/reandroid/dex/key/Key;)V

    :cond_0
    return-void
.end method

.method public setLineNumber(I)V
    .locals 2

    .line 785
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexInstruction;->edit()Lcom/reandroid/dex/ins/Ins;

    move-result-object v0

    .line 786
    invoke-direct {p0}, Lcom/reandroid/dex/model/DexInstruction;->debugLineNumbers()Ljava/util/Iterator;

    move-result-object v1

    invoke-static {v1}, Lcom/reandroid/utils/collection/CollectionUtil;->getLast(Ljava/util/Iterator;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/reandroid/dex/debug/DebugLineNumberBlock;

    if-nez v1, :cond_0

    .line 788
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexInstruction;->getDexMethod()Lcom/reandroid/dex/model/DexMethod;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexMethod;->getDefinition()Lcom/reandroid/dex/data/MethodDef;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/data/MethodDef;->getOrCreateDebugSequence()Lcom/reandroid/dex/debug/DebugSequence;

    move-result-object p0

    .line 789
    sget-object v1, Lcom/reandroid/dex/debug/DebugElementType;->LINE_NUMBER:Lcom/reandroid/dex/debug/DebugElementType;

    invoke-virtual {p0, v1}, Lcom/reandroid/dex/debug/DebugSequence;->createNext(Lcom/reandroid/dex/debug/DebugElementType;)Lcom/reandroid/dex/debug/DebugElementBlock;

    move-result-object p0

    move-object v1, p0

    check-cast v1, Lcom/reandroid/dex/debug/DebugLineNumberBlock;

    .line 790
    invoke-virtual {v0}, Lcom/reandroid/dex/ins/Ins;->getAddress()I

    move-result p0

    invoke-virtual {v1, p0}, Lcom/reandroid/dex/debug/DebugLineNumberBlock;->setTargetAddress(I)V

    .line 791
    invoke-virtual {v1, v0}, Lcom/reandroid/dex/debug/DebugLineNumberBlock;->setTargetInstruction(Lcom/reandroid/dex/program/Instruction;)V

    .line 793
    :cond_0
    invoke-virtual {v1, p1}, Lcom/reandroid/dex/debug/DebugLineNumberBlock;->setLineNumber(I)V

    return-void
.end method

.method public setRegister(I)V
    .locals 1

    const/4 v0, 0x0

    .line 203
    invoke-virtual {p0, v0, p1}, Lcom/reandroid/dex/model/DexInstruction;->setRegister(II)V

    return-void
.end method

.method public setRegister(II)V
    .locals 2

    .line 206
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexInstruction;->getIns()Lcom/reandroid/dex/ins/Ins;

    move-result-object v0

    .line 207
    instance-of v1, v0, Lcom/reandroid/dex/ins/RegistersSet;

    if-eqz v1, :cond_0

    add-int/lit8 v1, p1, 0x1

    .line 208
    invoke-direct {p0, v1}, Lcom/reandroid/dex/model/DexInstruction;->ensureRegistersCount(I)V

    .line 209
    check-cast v0, Lcom/reandroid/dex/ins/RegistersSet;

    invoke-interface {v0, p1, p2}, Lcom/reandroid/dex/ins/RegistersSet;->setRegister(II)V

    :cond_0
    return-void
.end method

.method public setRegisters(Lcom/reandroid/dex/ins/RegistersSet;)V
    .locals 3

    .line 214
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexInstruction;->getIns()Lcom/reandroid/dex/ins/Ins;

    move-result-object p0

    .line 215
    instance-of v0, p0, Lcom/reandroid/dex/ins/RegistersSet;

    if-eqz v0, :cond_0

    .line 216
    check-cast p0, Lcom/reandroid/dex/ins/RegistersSet;

    .line 220
    invoke-interface {p1}, Lcom/reandroid/dex/ins/RegistersSet;->getRegistersCount()I

    move-result v0

    .line 221
    invoke-interface {p0, v0}, Lcom/reandroid/dex/ins/RegistersSet;->setRegistersCount(I)V

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_0

    .line 223
    invoke-interface {p1, v1}, Lcom/reandroid/dex/ins/RegistersSet;->getRegister(I)I

    move-result v2

    invoke-interface {p0, v1, v2}, Lcom/reandroid/dex/ins/RegistersSet;->setRegister(II)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public setRegisters(Lcom/reandroid/dex/model/DexInstruction;)V
    .locals 1

    .line 227
    invoke-virtual {p1}, Lcom/reandroid/dex/model/DexInstruction;->getIns()Lcom/reandroid/dex/ins/Ins;

    move-result-object p1

    .line 228
    instance-of v0, p1, Lcom/reandroid/dex/ins/RegistersSet;

    if-eqz v0, :cond_0

    .line 229
    check-cast p1, Lcom/reandroid/dex/ins/RegistersSet;

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/model/DexInstruction;->setRegisters(Lcom/reandroid/dex/ins/RegistersSet;)V

    :cond_0
    return-void
.end method

.method public setRegisters([I)V
    .locals 1

    .line 240
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexInstruction;->getIns()Lcom/reandroid/dex/ins/Ins;

    move-result-object p0

    .line 241
    instance-of v0, p0, Lcom/reandroid/dex/ins/RegistersSet;

    if-eqz v0, :cond_0

    .line 242
    check-cast p0, Lcom/reandroid/dex/ins/RegistersSet;

    invoke-interface {p0, p1}, Lcom/reandroid/dex/ins/RegistersSet;->setRegisters([I)V

    :cond_0
    return-void
.end method

.method public setRegistersCount(I)V
    .locals 1

    .line 261
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexInstruction;->getIns()Lcom/reandroid/dex/ins/Ins;

    move-result-object v0

    instance-of v0, v0, Lcom/reandroid/dex/ins/RegistersSet;

    if-eqz v0, :cond_0

    .line 262
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexInstruction;->edit()Lcom/reandroid/dex/ins/Ins;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/ins/RegistersSet;

    invoke-interface {p0, p1}, Lcom/reandroid/dex/ins/RegistersSet;->setRegistersCount(I)V

    :cond_0
    return-void
.end method

.method public setString(Ljava/lang/String;)V
    .locals 0

    .line 122
    invoke-static {p1}, Lcom/reandroid/dex/key/StringKey;->create(Ljava/lang/String;)Lcom/reandroid/dex/key/StringKey;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/model/DexInstruction;->setKey(Lcom/reandroid/dex/key/Key;)V

    return-void
.end method

.method public setStringWithJumbo(Ljava/lang/String;)Lcom/reandroid/dex/model/DexInstruction;
    .locals 3

    .line 125
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexInstruction;->edit()Lcom/reandroid/dex/ins/Ins;

    move-result-object v0

    check-cast v0, Lcom/reandroid/dex/ins/SizeXIns;

    .line 126
    sget-object v1, Lcom/reandroid/dex/sections/SectionType;->STRING_ID:Lcom/reandroid/dex/sections/SectionType;

    .line 127
    invoke-static {p1}, Lcom/reandroid/dex/key/StringKey;->create(Ljava/lang/String;)Lcom/reandroid/dex/key/StringKey;

    move-result-object p1

    .line 126
    invoke-virtual {v0, v1, p1}, Lcom/reandroid/dex/ins/SizeXIns;->getOrCreateSectionItem(Lcom/reandroid/dex/sections/SectionType;Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/common/SectionItem;

    move-result-object p1

    check-cast p1, Lcom/reandroid/dex/id/StringId;

    .line 128
    invoke-virtual {p1}, Lcom/reandroid/dex/id/StringId;->getIdx()I

    move-result v1

    const/high16 v2, -0x10000

    and-int/2addr v1, v2

    if-eqz v1, :cond_0

    sget-object v1, Lcom/reandroid/dex/ins/Opcode;->CONST_STRING:Lcom/reandroid/dex/ins/Opcode;

    invoke-virtual {v0, v1}, Lcom/reandroid/dex/ins/SizeXIns;->is(Lcom/reandroid/dex/ins/Opcode;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 132
    move-object v1, v0

    check-cast v1, Lcom/reandroid/dex/ins/RegistersSet;

    invoke-interface {v1}, Lcom/reandroid/dex/ins/RegistersSet;->getRegister()I

    move-result v1

    .line 133
    sget-object v2, Lcom/reandroid/dex/ins/Opcode;->CONST_STRING_JUMBO:Lcom/reandroid/dex/ins/Opcode;

    invoke-virtual {v0, v2}, Lcom/reandroid/dex/ins/SizeXIns;->replace(Lcom/reandroid/dex/ins/Opcode;)Lcom/reandroid/dex/ins/Ins;

    move-result-object v0

    check-cast v0, Lcom/reandroid/dex/ins/InsConstStringJumbo;

    .line 134
    invoke-virtual {v0, v1}, Lcom/reandroid/dex/ins/InsConstStringJumbo;->setRegister(I)V

    .line 135
    invoke-virtual {v0, p1}, Lcom/reandroid/dex/ins/InsConstStringJumbo;->setSectionId(Lcom/reandroid/dex/id/IdItem;)V

    .line 136
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexInstruction;->getDexMethod()Lcom/reandroid/dex/model/DexMethod;

    move-result-object p0

    invoke-static {p0, v0}, Lcom/reandroid/dex/model/DexInstruction;->create(Lcom/reandroid/dex/model/DexMethod;Lcom/reandroid/dex/ins/Ins;)Lcom/reandroid/dex/model/DexInstruction;

    move-result-object p0

    return-object p0

    .line 129
    :cond_0
    invoke-virtual {v0, p1}, Lcom/reandroid/dex/ins/SizeXIns;->setSectionId(Lcom/reandroid/dex/id/IdItem;)V

    return-object p0
.end method

.method public setTargetAddress(I)V
    .locals 1

    .line 381
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexInstruction;->getIns()Lcom/reandroid/dex/ins/Ins;

    move-result-object v0

    instance-of v0, v0, Lcom/reandroid/dex/program/InstructionLabel;

    if-eqz v0, :cond_0

    .line 382
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexInstruction;->edit()Lcom/reandroid/dex/ins/Ins;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/program/InstructionLabel;

    invoke-interface {p0, p1}, Lcom/reandroid/dex/program/InstructionLabel;->setTargetAddress(I)V

    :cond_0
    return-void
.end method

.method public setTargetInstruction(Lcom/reandroid/dex/model/DexInstruction;)V
    .locals 1

    .line 386
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexInstruction;->getIns()Lcom/reandroid/dex/ins/Ins;

    move-result-object v0

    instance-of v0, v0, Lcom/reandroid/dex/program/InstructionLabel;

    if-eqz v0, :cond_0

    .line 387
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexInstruction;->edit()Lcom/reandroid/dex/ins/Ins;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/program/InstructionLabel;

    .line 388
    invoke-virtual {p1}, Lcom/reandroid/dex/model/DexInstruction;->getAddress()I

    move-result v0

    invoke-interface {p0, v0}, Lcom/reandroid/dex/program/InstructionLabel;->setTargetAddress(I)V

    .line 389
    invoke-virtual {p1}, Lcom/reandroid/dex/model/DexInstruction;->getIns()Lcom/reandroid/dex/ins/Ins;

    move-result-object p1

    invoke-interface {p0, p1}, Lcom/reandroid/dex/program/InstructionLabel;->setTargetInstruction(Lcom/reandroid/dex/program/Instruction;)V

    :cond_0
    return-void
.end method

.method public toSmali()Lcom/reandroid/dex/smali/model/SmaliInstruction;
    .locals 2

    .line 655
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexInstruction;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, " Lkr/co/psynet/LiveScoreApplication;->getInstance()Lkr/co/psynet/LiveScoreApplication;"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    .line 658
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexInstruction;->getIns()Lcom/reandroid/dex/ins/Ins;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/ins/Ins;->toSmali()Lcom/reandroid/dex/smali/model/SmaliInstruction;

    move-result-object p0

    return-object p0
.end method

.method public toString()Ljava/lang/String;
    .locals 0

    .line 935
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexInstruction;->getIns()Lcom/reandroid/dex/ins/Ins;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/ins/Ins;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public traps(Lcom/reandroid/dex/key/TypeKey;)Z
    .locals 0

    .line 504
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/model/DexInstruction;->getCatches(Lcom/reandroid/dex/key/TypeKey;)Ljava/util/Iterator;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p0

    return p0
.end method

.method public trapsCatchAll()Z
    .locals 1

    const/4 v0, 0x0

    .line 501
    invoke-virtual {p0, v0}, Lcom/reandroid/dex/model/DexInstruction;->traps(Lcom/reandroid/dex/key/TypeKey;)Z

    move-result p0

    return p0
.end method

.method public uses(Lcom/reandroid/dex/key/Key;)Z
    .locals 0

    .line 662
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexInstruction;->getKey()Lcom/reandroid/dex/key/Key;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 664
    invoke-interface {p0, p1}, Lcom/reandroid/dex/key/Key;->uses(Lcom/reandroid/dex/key/Key;)Z

    move-result p0

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public usesRegister(I)Z
    .locals 5

    .line 71
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexInstruction;->getRegistersSet()Lcom/reandroid/dex/ins/RegistersSet;

    move-result-object v0

    .line 72
    invoke-interface {v0}, Lcom/reandroid/dex/ins/RegistersSet;->getRegistersCount()I

    move-result v1

    .line 73
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexInstruction;->getRegisterFormat()Lcom/reandroid/dex/common/RegisterFormat;

    move-result-object p0

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-ge v3, v1, :cond_2

    .line 75
    invoke-interface {v0, v3}, Lcom/reandroid/dex/ins/RegistersSet;->getRegister(I)I

    move-result v4

    if-eq p1, v4, :cond_1

    add-int/lit8 v4, v4, 0x1

    if-ne p1, v4, :cond_0

    .line 76
    invoke-virtual {p0, v3}, Lcom/reandroid/dex/common/RegisterFormat;->isWide(I)Z

    move-result v4

    if-nez v4, :cond_1

    :cond_0
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_1
    const/4 p0, 0x1

    return p0

    :cond_2
    return v2
.end method

.method public usesRegister(ILcom/reandroid/dex/common/RegisterType;)Z
    .locals 5

    .line 83
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexInstruction;->getOpcode()Lcom/reandroid/dex/ins/Opcode;

    move-result-object v0

    invoke-virtual {v0}, Lcom/reandroid/dex/ins/Opcode;->getRegisterFormat()Lcom/reandroid/dex/common/RegisterFormat;

    move-result-object v0

    .line 84
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexInstruction;->getRegistersSet()Lcom/reandroid/dex/ins/RegistersSet;

    move-result-object p0

    .line 85
    invoke-interface {p0}, Lcom/reandroid/dex/ins/RegistersSet;->getRegistersCount()I

    move-result v1

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-ge v3, v1, :cond_2

    .line 87
    invoke-virtual {v0, v3}, Lcom/reandroid/dex/common/RegisterFormat;->get(I)Lcom/reandroid/dex/common/RegisterType;

    move-result-object v4

    invoke-virtual {p2, v4}, Lcom/reandroid/dex/common/RegisterType;->is(Lcom/reandroid/dex/common/RegisterType;)Z

    move-result v4

    if-eqz v4, :cond_0

    .line 90
    invoke-interface {p0, v3}, Lcom/reandroid/dex/ins/RegistersSet;->getRegister(I)I

    move-result v4

    if-eq p1, v4, :cond_1

    add-int/lit8 v4, v4, 0x1

    if-ne p1, v4, :cond_0

    .line 91
    invoke-virtual {v0, v3}, Lcom/reandroid/dex/common/RegisterFormat;->isWide(I)Z

    move-result v4

    if-nez v4, :cond_1

    :cond_0
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_1
    const/4 p0, 0x1

    return p0

    :cond_2
    return v2
.end method
