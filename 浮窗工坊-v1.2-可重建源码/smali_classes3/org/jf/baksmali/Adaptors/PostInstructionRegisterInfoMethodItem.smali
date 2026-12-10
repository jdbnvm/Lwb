.class public Lorg/jf/baksmali/Adaptors/PostInstructionRegisterInfoMethodItem;
.super Lorg/jf/baksmali/Adaptors/MethodItem;
.source "PostInstructionRegisterInfoMethodItem.java"


# instance fields
.field private final analyzedInstruction:Lorg/jf/dexlib2/analysis/AnalyzedInstruction;

.field private final registerFormatter:Lorg/jf/baksmali/Adaptors/RegisterFormatter;


# direct methods
.method public constructor <init>(Lorg/jf/baksmali/Adaptors/RegisterFormatter;Lorg/jf/dexlib2/analysis/AnalyzedInstruction;I)V
    .locals 0

    .line 49
    invoke-direct {p0, p3}, Lorg/jf/baksmali/Adaptors/MethodItem;-><init>(I)V

    .line 50
    iput-object p1, p0, Lorg/jf/baksmali/Adaptors/PostInstructionRegisterInfoMethodItem;->registerFormatter:Lorg/jf/baksmali/Adaptors/RegisterFormatter;

    .line 51
    iput-object p2, p0, Lorg/jf/baksmali/Adaptors/PostInstructionRegisterInfoMethodItem;->analyzedInstruction:Lorg/jf/dexlib2/analysis/AnalyzedInstruction;

    return-void
.end method

.method private addDestRegs(Ljava/util/BitSet;I)V
    .locals 3

    const/4 v0, 0x0

    :goto_0
    if-ge v0, p2, :cond_1

    .line 80
    iget-object v1, p0, Lorg/jf/baksmali/Adaptors/PostInstructionRegisterInfoMethodItem;->analyzedInstruction:Lorg/jf/dexlib2/analysis/AnalyzedInstruction;

    invoke-virtual {v1, v0}, Lorg/jf/dexlib2/analysis/AnalyzedInstruction;->getPreInstructionRegisterType(I)Lorg/jf/dexlib2/analysis/RegisterType;

    move-result-object v1

    iget-object v2, p0, Lorg/jf/baksmali/Adaptors/PostInstructionRegisterInfoMethodItem;->analyzedInstruction:Lorg/jf/dexlib2/analysis/AnalyzedInstruction;

    .line 81
    invoke-virtual {v2, v0}, Lorg/jf/dexlib2/analysis/AnalyzedInstruction;->getPostInstructionRegisterType(I)Lorg/jf/dexlib2/analysis/RegisterType;

    move-result-object v2

    .line 80
    invoke-virtual {v1, v2}, Lorg/jf/dexlib2/analysis/RegisterType;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 82
    invoke-virtual {p1, v0}, Ljava/util/BitSet;->set(I)V

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method private writeRegisterInfo(Lorg/jf/baksmali/formatter/BaksmaliWriter;Ljava/util/BitSet;)Z
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 88
    invoke-virtual {p2, v0}, Ljava/util/BitSet;->nextSetBit(I)I

    move-result v1

    if-gez v1, :cond_0

    return v0

    :cond_0
    const/16 v0, 0x23

    .line 93
    invoke-virtual {p1, v0}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->write(I)V

    :goto_0
    if-ltz v1, :cond_1

    .line 95
    iget-object v0, p0, Lorg/jf/baksmali/Adaptors/PostInstructionRegisterInfoMethodItem;->analyzedInstruction:Lorg/jf/dexlib2/analysis/AnalyzedInstruction;

    invoke-virtual {v0, v1}, Lorg/jf/dexlib2/analysis/AnalyzedInstruction;->getPostInstructionRegisterType(I)Lorg/jf/dexlib2/analysis/RegisterType;

    move-result-object v0

    .line 97
    iget-object v2, p0, Lorg/jf/baksmali/Adaptors/PostInstructionRegisterInfoMethodItem;->registerFormatter:Lorg/jf/baksmali/Adaptors/RegisterFormatter;

    invoke-virtual {v2, p1, v1}, Lorg/jf/baksmali/Adaptors/RegisterFormatter;->writeTo(Lorg/jf/baksmali/formatter/BaksmaliWriter;I)V

    const/16 v2, 0x3d

    .line 98
    invoke-virtual {p1, v2}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->write(I)V

    .line 99
    invoke-virtual {v0, p1}, Lorg/jf/dexlib2/analysis/RegisterType;->writeTo(Ljava/io/Writer;)V

    const/16 v0, 0x3b

    .line 100
    invoke-virtual {p1, v0}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->write(I)V

    add-int/lit8 v1, v1, 0x1

    .line 94
    invoke-virtual {p2, v1}, Ljava/util/BitSet;->nextSetBit(I)I

    move-result v1

    goto :goto_0

    :cond_1
    const/4 p0, 0x1

    return p0
.end method


# virtual methods
.method public getSortOrder()D
    .locals 2

    const-wide v0, 0x4059066666666666L    # 100.1

    return-wide v0
.end method

.method public writeTo(Lorg/jf/baksmali/formatter/BaksmaliWriter;)Z
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 61
    iget-object v0, p0, Lorg/jf/baksmali/Adaptors/PostInstructionRegisterInfoMethodItem;->registerFormatter:Lorg/jf/baksmali/Adaptors/RegisterFormatter;

    iget-object v0, v0, Lorg/jf/baksmali/Adaptors/RegisterFormatter;->options:Lorg/jf/baksmali/BaksmaliOptions;

    iget v0, v0, Lorg/jf/baksmali/BaksmaliOptions;->registerInfo:I

    .line 62
    iget-object v1, p0, Lorg/jf/baksmali/Adaptors/PostInstructionRegisterInfoMethodItem;->analyzedInstruction:Lorg/jf/dexlib2/analysis/AnalyzedInstruction;

    invoke-virtual {v1}, Lorg/jf/dexlib2/analysis/AnalyzedInstruction;->getRegisterCount()I

    move-result v1

    .line 63
    new-instance v2, Ljava/util/BitSet;

    invoke-direct {v2, v1}, Ljava/util/BitSet;-><init>(I)V

    and-int/lit8 v3, v0, 0x1

    const/4 v4, 0x0

    if-eqz v3, :cond_0

    .line 66
    invoke-virtual {v2, v4, v1}, Ljava/util/BitSet;->set(II)V

    goto :goto_0

    :cond_0
    and-int/lit8 v3, v0, 0x4

    if-eqz v3, :cond_1

    .line 69
    invoke-virtual {v2, v4, v1}, Ljava/util/BitSet;->set(II)V

    goto :goto_0

    :cond_1
    and-int/lit8 v0, v0, 0x10

    if-eqz v0, :cond_2

    .line 71
    invoke-direct {p0, v2, v1}, Lorg/jf/baksmali/Adaptors/PostInstructionRegisterInfoMethodItem;->addDestRegs(Ljava/util/BitSet;I)V

    .line 75
    :cond_2
    :goto_0
    invoke-direct {p0, p1, v2}, Lorg/jf/baksmali/Adaptors/PostInstructionRegisterInfoMethodItem;->writeRegisterInfo(Lorg/jf/baksmali/formatter/BaksmaliWriter;Ljava/util/BitSet;)Z

    move-result p0

    return p0
.end method
