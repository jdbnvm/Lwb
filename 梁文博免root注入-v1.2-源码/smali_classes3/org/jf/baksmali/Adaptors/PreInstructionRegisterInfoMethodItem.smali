.class public Lorg/jf/baksmali/Adaptors/PreInstructionRegisterInfoMethodItem;
.super Lorg/jf/baksmali/Adaptors/MethodItem;


# instance fields
.field private final analyzedInstruction:Lorg/jf/dexlib2/analysis/AnalyzedInstruction;

.field private final methodAnalyzer:Lorg/jf/dexlib2/analysis/MethodAnalyzer;

.field private final registerFormatter:Lorg/jf/baksmali/Adaptors/RegisterFormatter;

.field private final registerInfo:I


# direct methods
.method public constructor <init>(ILorg/jf/dexlib2/analysis/MethodAnalyzer;Lorg/jf/baksmali/Adaptors/RegisterFormatter;Lorg/jf/dexlib2/analysis/AnalyzedInstruction;I)V
    .locals 0

    invoke-direct {p0, p5}, Lorg/jf/baksmali/Adaptors/MethodItem;-><init>(I)V

    iput p1, p0, Lorg/jf/baksmali/Adaptors/PreInstructionRegisterInfoMethodItem;->registerInfo:I

    iput-object p2, p0, Lorg/jf/baksmali/Adaptors/PreInstructionRegisterInfoMethodItem;->methodAnalyzer:Lorg/jf/dexlib2/analysis/MethodAnalyzer;

    iput-object p3, p0, Lorg/jf/baksmali/Adaptors/PreInstructionRegisterInfoMethodItem;->registerFormatter:Lorg/jf/baksmali/Adaptors/RegisterFormatter;

    iput-object p4, p0, Lorg/jf/baksmali/Adaptors/PreInstructionRegisterInfoMethodItem;->analyzedInstruction:Lorg/jf/dexlib2/analysis/AnalyzedInstruction;

    return-void
.end method

.method private addArgsRegs(Ljava/util/BitSet;)V
    .locals 2

    iget-object v0, p0, Lorg/jf/baksmali/Adaptors/PreInstructionRegisterInfoMethodItem;->analyzedInstruction:Lorg/jf/dexlib2/analysis/AnalyzedInstruction;

    invoke-virtual {v0}, Lorg/jf/dexlib2/analysis/AnalyzedInstruction;->getInstruction()Lorg/jf/dexlib2/iface/instruction/Instruction;

    move-result-object v0

    instance-of v0, v0, Lorg/jf/dexlib2/iface/instruction/RegisterRangeInstruction;

    iget-object v1, p0, Lorg/jf/baksmali/Adaptors/PreInstructionRegisterInfoMethodItem;->analyzedInstruction:Lorg/jf/dexlib2/analysis/AnalyzedInstruction;

    if-eqz v0, :cond_0

    invoke-virtual {v1}, Lorg/jf/dexlib2/analysis/AnalyzedInstruction;->getInstruction()Lorg/jf/dexlib2/iface/instruction/Instruction;

    move-result-object p0

    check-cast p0, Lorg/jf/dexlib2/iface/instruction/RegisterRangeInstruction;

    invoke-interface {p0}, Lorg/jf/dexlib2/iface/instruction/RegisterRangeInstruction;->getStartRegister()I

    move-result v0

    invoke-interface {p0}, Lorg/jf/dexlib2/iface/instruction/RegisterRangeInstruction;->getStartRegister()I

    move-result v1

    invoke-interface {p0}, Lorg/jf/dexlib2/iface/instruction/RegisterRangeInstruction;->getRegisterCount()I

    move-result p0

    add-int/2addr v1, p0

    invoke-virtual {p1, v0, v1}, Ljava/util/BitSet;->set(II)V

    return-void

    :cond_0
    invoke-virtual {v1}, Lorg/jf/dexlib2/analysis/AnalyzedInstruction;->getInstruction()Lorg/jf/dexlib2/iface/instruction/Instruction;

    move-result-object v0

    instance-of v0, v0, Lorg/jf/dexlib2/iface/instruction/FiveRegisterInstruction;

    iget-object v1, p0, Lorg/jf/baksmali/Adaptors/PreInstructionRegisterInfoMethodItem;->analyzedInstruction:Lorg/jf/dexlib2/analysis/AnalyzedInstruction;

    if-eqz v0, :cond_5

    invoke-virtual {v1}, Lorg/jf/dexlib2/analysis/AnalyzedInstruction;->getInstruction()Lorg/jf/dexlib2/iface/instruction/Instruction;

    move-result-object p0

    check-cast p0, Lorg/jf/dexlib2/iface/instruction/FiveRegisterInstruction;

    invoke-interface {p0}, Lorg/jf/dexlib2/iface/instruction/FiveRegisterInstruction;->getRegisterCount()I

    move-result v0

    const/4 v1, 0x1

    if-eq v0, v1, :cond_4

    const/4 v1, 0x2

    if-eq v0, v1, :cond_3

    const/4 v1, 0x3

    if-eq v0, v1, :cond_2

    const/4 v1, 0x4

    if-eq v0, v1, :cond_1

    const/4 v1, 0x5

    if-ne v0, v1, :cond_8

    invoke-interface {p0}, Lorg/jf/dexlib2/iface/instruction/FiveRegisterInstruction;->getRegisterG()I

    move-result v0

    invoke-virtual {p1, v0}, Ljava/util/BitSet;->set(I)V

    :cond_1
    invoke-interface {p0}, Lorg/jf/dexlib2/iface/instruction/FiveRegisterInstruction;->getRegisterF()I

    move-result v0

    invoke-virtual {p1, v0}, Ljava/util/BitSet;->set(I)V

    :cond_2
    invoke-interface {p0}, Lorg/jf/dexlib2/iface/instruction/FiveRegisterInstruction;->getRegisterE()I

    move-result v0

    invoke-virtual {p1, v0}, Ljava/util/BitSet;->set(I)V

    :cond_3
    invoke-interface {p0}, Lorg/jf/dexlib2/iface/instruction/FiveRegisterInstruction;->getRegisterD()I

    move-result v0

    invoke-virtual {p1, v0}, Ljava/util/BitSet;->set(I)V

    :cond_4
    invoke-interface {p0}, Lorg/jf/dexlib2/iface/instruction/FiveRegisterInstruction;->getRegisterC()I

    move-result p0

    invoke-virtual {p1, p0}, Ljava/util/BitSet;->set(I)V

    return-void

    :cond_5
    invoke-virtual {v1}, Lorg/jf/dexlib2/analysis/AnalyzedInstruction;->getInstruction()Lorg/jf/dexlib2/iface/instruction/Instruction;

    move-result-object v0

    instance-of v0, v0, Lorg/jf/dexlib2/iface/instruction/ThreeRegisterInstruction;

    iget-object v1, p0, Lorg/jf/baksmali/Adaptors/PreInstructionRegisterInfoMethodItem;->analyzedInstruction:Lorg/jf/dexlib2/analysis/AnalyzedInstruction;

    if-eqz v0, :cond_6

    invoke-virtual {v1}, Lorg/jf/dexlib2/analysis/AnalyzedInstruction;->getInstruction()Lorg/jf/dexlib2/iface/instruction/Instruction;

    move-result-object p0

    check-cast p0, Lorg/jf/dexlib2/iface/instruction/ThreeRegisterInstruction;

    invoke-interface {p0}, Lorg/jf/dexlib2/iface/instruction/ThreeRegisterInstruction;->getRegisterA()I

    move-result v0

    invoke-virtual {p1, v0}, Ljava/util/BitSet;->set(I)V

    invoke-interface {p0}, Lorg/jf/dexlib2/iface/instruction/ThreeRegisterInstruction;->getRegisterB()I

    move-result v0

    invoke-virtual {p1, v0}, Ljava/util/BitSet;->set(I)V

    invoke-interface {p0}, Lorg/jf/dexlib2/iface/instruction/ThreeRegisterInstruction;->getRegisterC()I

    move-result p0

    invoke-virtual {p1, p0}, Ljava/util/BitSet;->set(I)V

    return-void

    :cond_6
    invoke-virtual {v1}, Lorg/jf/dexlib2/analysis/AnalyzedInstruction;->getInstruction()Lorg/jf/dexlib2/iface/instruction/Instruction;

    move-result-object v0

    instance-of v0, v0, Lorg/jf/dexlib2/iface/instruction/TwoRegisterInstruction;

    iget-object v1, p0, Lorg/jf/baksmali/Adaptors/PreInstructionRegisterInfoMethodItem;->analyzedInstruction:Lorg/jf/dexlib2/analysis/AnalyzedInstruction;

    if-eqz v0, :cond_7

    invoke-virtual {v1}, Lorg/jf/dexlib2/analysis/AnalyzedInstruction;->getInstruction()Lorg/jf/dexlib2/iface/instruction/Instruction;

    move-result-object p0

    check-cast p0, Lorg/jf/dexlib2/iface/instruction/TwoRegisterInstruction;

    invoke-interface {p0}, Lorg/jf/dexlib2/iface/instruction/TwoRegisterInstruction;->getRegisterA()I

    move-result v0

    invoke-virtual {p1, v0}, Ljava/util/BitSet;->set(I)V

    invoke-interface {p0}, Lorg/jf/dexlib2/iface/instruction/TwoRegisterInstruction;->getRegisterB()I

    move-result p0

    invoke-virtual {p1, p0}, Ljava/util/BitSet;->set(I)V

    return-void

    :cond_7
    invoke-virtual {v1}, Lorg/jf/dexlib2/analysis/AnalyzedInstruction;->getInstruction()Lorg/jf/dexlib2/iface/instruction/Instruction;

    move-result-object v0

    instance-of v0, v0, Lorg/jf/dexlib2/iface/instruction/OneRegisterInstruction;

    if-eqz v0, :cond_8

    iget-object p0, p0, Lorg/jf/baksmali/Adaptors/PreInstructionRegisterInfoMethodItem;->analyzedInstruction:Lorg/jf/dexlib2/analysis/AnalyzedInstruction;

    invoke-virtual {p0}, Lorg/jf/dexlib2/analysis/AnalyzedInstruction;->getInstruction()Lorg/jf/dexlib2/iface/instruction/Instruction;

    move-result-object p0

    check-cast p0, Lorg/jf/dexlib2/iface/instruction/OneRegisterInstruction;

    invoke-interface {p0}, Lorg/jf/dexlib2/iface/instruction/OneRegisterInstruction;->getRegisterA()I

    move-result p0

    invoke-virtual {p1, p0}, Ljava/util/BitSet;->set(I)V

    :cond_8
    return-void
.end method

.method private addMergeRegs(Ljava/util/BitSet;I)V
    .locals 5

    iget-object v0, p0, Lorg/jf/baksmali/Adaptors/PreInstructionRegisterInfoMethodItem;->analyzedInstruction:Lorg/jf/dexlib2/analysis/AnalyzedInstruction;

    invoke-virtual {v0}, Lorg/jf/dexlib2/analysis/AnalyzedInstruction;->getPredecessorCount()I

    move-result v0

    const/4 v1, 0x1

    if-le v0, v1, :cond_2

    const/4 v0, 0x0

    :goto_0
    if-ge v0, p2, :cond_2

    iget-object v1, p0, Lorg/jf/baksmali/Adaptors/PreInstructionRegisterInfoMethodItem;->analyzedInstruction:Lorg/jf/dexlib2/analysis/AnalyzedInstruction;

    invoke-virtual {v1, v0}, Lorg/jf/dexlib2/analysis/AnalyzedInstruction;->getPreInstructionRegisterType(I)Lorg/jf/dexlib2/analysis/RegisterType;

    move-result-object v1

    iget-object v2, p0, Lorg/jf/baksmali/Adaptors/PreInstructionRegisterInfoMethodItem;->analyzedInstruction:Lorg/jf/dexlib2/analysis/AnalyzedInstruction;

    invoke-virtual {v2}, Lorg/jf/dexlib2/analysis/AnalyzedInstruction;->getPredecessors()Ljava/util/SortedSet;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/SortedSet;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_0
    :goto_1
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/jf/dexlib2/analysis/AnalyzedInstruction;

    iget-object v4, p0, Lorg/jf/baksmali/Adaptors/PreInstructionRegisterInfoMethodItem;->analyzedInstruction:Lorg/jf/dexlib2/analysis/AnalyzedInstruction;

    invoke-virtual {v4, v3, v0}, Lorg/jf/dexlib2/analysis/AnalyzedInstruction;->getPredecessorRegisterType(Lorg/jf/dexlib2/analysis/AnalyzedInstruction;I)Lorg/jf/dexlib2/analysis/RegisterType;

    move-result-object v3

    iget-byte v4, v3, Lorg/jf/dexlib2/analysis/RegisterType;->category:B

    if-eqz v4, :cond_0

    invoke-virtual {v3, v1}, Lorg/jf/dexlib2/analysis/RegisterType;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_0

    invoke-virtual {p1, v0}, Ljava/util/BitSet;->set(I)V

    goto :goto_1

    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_2
    return-void
.end method

.method private addParamRegs(Ljava/util/BitSet;I)V
    .locals 0

    iget-object p0, p0, Lorg/jf/baksmali/Adaptors/PreInstructionRegisterInfoMethodItem;->methodAnalyzer:Lorg/jf/dexlib2/analysis/MethodAnalyzer;

    invoke-virtual {p0}, Lorg/jf/dexlib2/analysis/MethodAnalyzer;->getParamRegisterCount()I

    move-result p0

    sub-int p0, p2, p0

    invoke-virtual {p1, p0, p2}, Ljava/util/BitSet;->set(II)V

    return-void
.end method

.method private writeFullMerge(Lorg/jf/baksmali/formatter/BaksmaliWriter;I)V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lorg/jf/baksmali/Adaptors/PreInstructionRegisterInfoMethodItem;->registerFormatter:Lorg/jf/baksmali/Adaptors/RegisterFormatter;

    invoke-virtual {v0, p1, p2}, Lorg/jf/baksmali/Adaptors/RegisterFormatter;->writeTo(Lorg/jf/baksmali/formatter/BaksmaliWriter;I)V

    const/16 v0, 0x3d

    invoke-virtual {p1, v0}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->write(I)V

    iget-object v0, p0, Lorg/jf/baksmali/Adaptors/PreInstructionRegisterInfoMethodItem;->analyzedInstruction:Lorg/jf/dexlib2/analysis/AnalyzedInstruction;

    invoke-virtual {v0, p2}, Lorg/jf/dexlib2/analysis/AnalyzedInstruction;->getPreInstructionRegisterType(I)Lorg/jf/dexlib2/analysis/RegisterType;

    move-result-object v0

    invoke-virtual {v0, p1}, Lorg/jf/dexlib2/analysis/RegisterType;->writeTo(Ljava/io/Writer;)V

    const-string v0, ":merge{"

    invoke-virtual {p1, v0}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->write(Ljava/lang/String;)V

    iget-object v0, p0, Lorg/jf/baksmali/Adaptors/PreInstructionRegisterInfoMethodItem;->analyzedInstruction:Lorg/jf/dexlib2/analysis/AnalyzedInstruction;

    invoke-virtual {v0}, Lorg/jf/dexlib2/analysis/AnalyzedInstruction;->getPredecessors()Ljava/util/SortedSet;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/SortedSet;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v1, 0x1

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/jf/dexlib2/analysis/AnalyzedInstruction;

    iget-object v3, p0, Lorg/jf/baksmali/Adaptors/PreInstructionRegisterInfoMethodItem;->analyzedInstruction:Lorg/jf/dexlib2/analysis/AnalyzedInstruction;

    invoke-virtual {v3, v2, p2}, Lorg/jf/dexlib2/analysis/AnalyzedInstruction;->getPredecessorRegisterType(Lorg/jf/dexlib2/analysis/AnalyzedInstruction;I)Lorg/jf/dexlib2/analysis/RegisterType;

    move-result-object v3

    if-nez v1, :cond_0

    const/16 v1, 0x2c

    invoke-virtual {p1, v1}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->write(I)V

    :cond_0
    invoke-virtual {v2}, Lorg/jf/dexlib2/analysis/AnalyzedInstruction;->getInstructionIndex()I

    move-result v1

    const/4 v4, -0x1

    if-ne v1, v4, :cond_1

    const-string v1, "Start:"

    invoke-virtual {p1, v1}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->write(Ljava/lang/String;)V

    goto :goto_1

    :cond_1
    const-string v1, "0x"

    invoke-virtual {p1, v1}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->write(Ljava/lang/String;)V

    iget-object v1, p0, Lorg/jf/baksmali/Adaptors/PreInstructionRegisterInfoMethodItem;->methodAnalyzer:Lorg/jf/dexlib2/analysis/MethodAnalyzer;

    invoke-virtual {v1, v2}, Lorg/jf/dexlib2/analysis/MethodAnalyzer;->getInstructionAddress(Lorg/jf/dexlib2/analysis/AnalyzedInstruction;)I

    move-result v1

    int-to-long v1, v1

    invoke-virtual {p1, v1, v2}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->writeUnsignedLongAsHex(J)V

    const/16 v1, 0x3a

    invoke-virtual {p1, v1}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->write(I)V

    :goto_1
    invoke-virtual {v3, p1}, Lorg/jf/dexlib2/analysis/RegisterType;->writeTo(Ljava/io/Writer;)V

    const/4 v1, 0x0

    goto :goto_0

    :cond_2
    const/16 p0, 0x7d

    invoke-virtual {p1, p0}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->write(I)V

    return-void
.end method

.method private writeRegisterInfo(Lorg/jf/baksmali/formatter/BaksmaliWriter;Ljava/util/BitSet;Ljava/util/BitSet;)Z
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    invoke-virtual {p2, v0}, Ljava/util/BitSet;->nextSetBit(I)I

    move-result v1

    if-gez v1, :cond_0

    return v0

    :cond_0
    const/16 v2, 0x23

    invoke-virtual {p1, v2}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->write(I)V

    const/4 v3, 0x1

    move v4, v0

    move v5, v3

    :goto_0
    if-ltz v1, :cond_4

    const/16 v6, 0xa

    if-eqz p3, :cond_2

    invoke-virtual {p3, v1}, Ljava/util/BitSet;->get(I)Z

    move-result v7

    if-eqz v7, :cond_2

    if-nez v5, :cond_1

    invoke-virtual {p1, v6}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->write(I)V

    invoke-virtual {p1, v2}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->write(I)V

    :cond_1
    invoke-direct {p0, p1, v1}, Lorg/jf/baksmali/Adaptors/PreInstructionRegisterInfoMethodItem;->writeFullMerge(Lorg/jf/baksmali/formatter/BaksmaliWriter;I)V

    move v4, v3

    goto :goto_1

    :cond_2
    if-eqz v4, :cond_3

    invoke-virtual {p1, v6}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->write(I)V

    invoke-virtual {p1, v2}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->write(I)V

    move v4, v0

    :cond_3
    iget-object v5, p0, Lorg/jf/baksmali/Adaptors/PreInstructionRegisterInfoMethodItem;->analyzedInstruction:Lorg/jf/dexlib2/analysis/AnalyzedInstruction;

    invoke-virtual {v5, v1}, Lorg/jf/dexlib2/analysis/AnalyzedInstruction;->getPreInstructionRegisterType(I)Lorg/jf/dexlib2/analysis/RegisterType;

    move-result-object v5

    iget-object v6, p0, Lorg/jf/baksmali/Adaptors/PreInstructionRegisterInfoMethodItem;->registerFormatter:Lorg/jf/baksmali/Adaptors/RegisterFormatter;

    invoke-virtual {v6, p1, v1}, Lorg/jf/baksmali/Adaptors/RegisterFormatter;->writeTo(Lorg/jf/baksmali/formatter/BaksmaliWriter;I)V

    const/16 v6, 0x3d

    invoke-virtual {p1, v6}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->write(I)V

    invoke-virtual {v5, p1}, Lorg/jf/dexlib2/analysis/RegisterType;->writeTo(Ljava/io/Writer;)V

    const/16 v5, 0x3b

    invoke-virtual {p1, v5}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->write(I)V

    :goto_1
    add-int/lit8 v1, v1, 0x1

    invoke-virtual {p2, v1}, Ljava/util/BitSet;->nextSetBit(I)I

    move-result v1

    move v5, v0

    goto :goto_0

    :cond_4
    return v3
.end method


# virtual methods
.method public getSortOrder()D
    .locals 2

    const-wide v0, 0x4058f9999999999aL    # 99.9

    return-wide v0
.end method

.method public writeTo(Lorg/jf/baksmali/formatter/BaksmaliWriter;)Z
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lorg/jf/baksmali/Adaptors/PreInstructionRegisterInfoMethodItem;->analyzedInstruction:Lorg/jf/dexlib2/analysis/AnalyzedInstruction;

    invoke-virtual {v0}, Lorg/jf/dexlib2/analysis/AnalyzedInstruction;->getRegisterCount()I

    move-result v0

    new-instance v1, Ljava/util/BitSet;

    invoke-direct {v1, v0}, Ljava/util/BitSet;-><init>(I)V

    iget v2, p0, Lorg/jf/baksmali/Adaptors/PreInstructionRegisterInfoMethodItem;->registerInfo:I

    and-int/lit8 v3, v2, 0x1

    const/4 v4, 0x0

    const/4 v5, 0x0

    if-eqz v3, :cond_0

    invoke-virtual {v1, v4, v0}, Ljava/util/BitSet;->set(II)V

    goto :goto_0

    :cond_0
    and-int/lit8 v3, v2, 0x2

    if-eqz v3, :cond_1

    invoke-virtual {v1, v4, v0}, Ljava/util/BitSet;->set(II)V

    goto :goto_0

    :cond_1
    and-int/lit8 v2, v2, 0x8

    if-eqz v2, :cond_2

    invoke-direct {p0, v1}, Lorg/jf/baksmali/Adaptors/PreInstructionRegisterInfoMethodItem;->addArgsRegs(Ljava/util/BitSet;)V

    :cond_2
    iget v2, p0, Lorg/jf/baksmali/Adaptors/PreInstructionRegisterInfoMethodItem;->registerInfo:I

    and-int/lit8 v3, v2, 0x20

    if-eqz v3, :cond_4

    iget-object v2, p0, Lorg/jf/baksmali/Adaptors/PreInstructionRegisterInfoMethodItem;->analyzedInstruction:Lorg/jf/dexlib2/analysis/AnalyzedInstruction;

    invoke-virtual {v2}, Lorg/jf/dexlib2/analysis/AnalyzedInstruction;->isBeginningInstruction()Z

    move-result v2

    if-eqz v2, :cond_3

    invoke-direct {p0, v1, v0}, Lorg/jf/baksmali/Adaptors/PreInstructionRegisterInfoMethodItem;->addParamRegs(Ljava/util/BitSet;I)V

    :cond_3
    new-instance v2, Ljava/util/BitSet;

    invoke-direct {v2, v0}, Ljava/util/BitSet;-><init>(I)V

    invoke-direct {p0, v2, v0}, Lorg/jf/baksmali/Adaptors/PreInstructionRegisterInfoMethodItem;->addMergeRegs(Ljava/util/BitSet;I)V

    goto :goto_1

    :cond_4
    and-int/lit8 v2, v2, 0x40

    if-eqz v2, :cond_5

    iget-object v2, p0, Lorg/jf/baksmali/Adaptors/PreInstructionRegisterInfoMethodItem;->analyzedInstruction:Lorg/jf/dexlib2/analysis/AnalyzedInstruction;

    invoke-virtual {v2}, Lorg/jf/dexlib2/analysis/AnalyzedInstruction;->isBeginningInstruction()Z

    move-result v2

    if-eqz v2, :cond_5

    invoke-direct {p0, v1, v0}, Lorg/jf/baksmali/Adaptors/PreInstructionRegisterInfoMethodItem;->addParamRegs(Ljava/util/BitSet;I)V

    :cond_5
    :goto_0
    move-object v2, v5

    :goto_1
    iget v3, p0, Lorg/jf/baksmali/Adaptors/PreInstructionRegisterInfoMethodItem;->registerInfo:I

    and-int/lit8 v3, v3, 0x40

    if-eqz v3, :cond_7

    if-nez v2, :cond_6

    new-instance v2, Ljava/util/BitSet;

    invoke-direct {v2, v0}, Ljava/util/BitSet;-><init>(I)V

    invoke-direct {p0, v2, v0}, Lorg/jf/baksmali/Adaptors/PreInstructionRegisterInfoMethodItem;->addMergeRegs(Ljava/util/BitSet;I)V

    :cond_6
    move-object v5, v2

    invoke-virtual {v1, v5}, Ljava/util/BitSet;->or(Ljava/util/BitSet;)V

    goto :goto_2

    :cond_7
    if-eqz v2, :cond_8

    invoke-virtual {v1, v2}, Ljava/util/BitSet;->or(Ljava/util/BitSet;)V

    goto :goto_2

    :cond_8
    move-object v5, v2

    :goto_2
    invoke-direct {p0, p1, v1, v5}, Lorg/jf/baksmali/Adaptors/PreInstructionRegisterInfoMethodItem;->writeRegisterInfo(Lorg/jf/baksmali/formatter/BaksmaliWriter;Ljava/util/BitSet;Ljava/util/BitSet;)Z

    move-result p0

    return p0
.end method
