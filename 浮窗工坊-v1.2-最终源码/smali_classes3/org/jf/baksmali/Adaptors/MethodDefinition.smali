.class public Lorg/jf/baksmali/Adaptors/MethodDefinition;
.super Ljava/lang/Object;
.source "MethodDefinition.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/jf/baksmali/Adaptors/MethodDefinition$InvalidSwitchPayload;,
        Lorg/jf/baksmali/Adaptors/MethodDefinition$LabelCache;
    }
.end annotation


# instance fields
.field public final classDef:Lorg/jf/baksmali/Adaptors/ClassDefinition;

.field public final effectiveInstructions:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/jf/dexlib2/iface/instruction/Instruction;",
            ">;"
        }
    .end annotation
.end field

.field private final instructionOffsetMap:Lorg/jf/dexlib2/util/InstructionOffsetMap;

.field public final instructions:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/jf/dexlib2/iface/instruction/Instruction;",
            ">;"
        }
    .end annotation
.end field

.field private final labelCache:Lorg/jf/baksmali/Adaptors/MethodDefinition$LabelCache;

.field public final method:Lorg/jf/dexlib2/iface/Method;

.field public final methodImpl:Lorg/jf/dexlib2/iface/MethodImplementation;

.field public final methodParameters:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/jf/dexlib2/iface/MethodParameter;",
            ">;"
        }
    .end annotation
.end field

.field private final packedSwitchMap:Lorg/jf/util/SparseIntArray;

.field public registerFormatter:Lorg/jf/baksmali/Adaptors/RegisterFormatter;

.field private final sparseSwitchMap:Lorg/jf/util/SparseIntArray;


# direct methods
.method public constructor <init>(Lorg/jf/baksmali/Adaptors/ClassDefinition;Lorg/jf/dexlib2/iface/Method;Lorg/jf/dexlib2/iface/MethodImplementation;)V
    .locals 10

    .line 89
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 78
    new-instance v0, Lorg/jf/baksmali/Adaptors/MethodDefinition$LabelCache;

    invoke-direct {v0}, Lorg/jf/baksmali/Adaptors/MethodDefinition$LabelCache;-><init>()V

    iput-object v0, p0, Lorg/jf/baksmali/Adaptors/MethodDefinition;->labelCache:Lorg/jf/baksmali/Adaptors/MethodDefinition$LabelCache;

    .line 90
    iput-object p1, p0, Lorg/jf/baksmali/Adaptors/MethodDefinition;->classDef:Lorg/jf/baksmali/Adaptors/ClassDefinition;

    .line 91
    iput-object p2, p0, Lorg/jf/baksmali/Adaptors/MethodDefinition;->method:Lorg/jf/dexlib2/iface/Method;

    .line 92
    iput-object p3, p0, Lorg/jf/baksmali/Adaptors/MethodDefinition;->methodImpl:Lorg/jf/dexlib2/iface/MethodImplementation;

    const/4 v0, 0x0

    .line 97
    :try_start_0
    invoke-interface {p3}, Lorg/jf/dexlib2/iface/MethodImplementation;->getInstructions()Ljava/lang/Iterable;

    move-result-object p3

    invoke-interface {p3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p3

    invoke-static {p3}, Lorg/jf/util/collection/ListUtil;->copyOf(Ljava/util/Iterator;)Ljava/util/List;

    move-result-object p3

    iput-object p3, p0, Lorg/jf/baksmali/Adaptors/MethodDefinition;->instructions:Ljava/util/List;

    .line 98
    new-instance v1, Ljava/util/ArrayList;

    invoke-interface {p2}, Lorg/jf/dexlib2/iface/Method;->getParameters()Ljava/util/List;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    iput-object v1, p0, Lorg/jf/baksmali/Adaptors/MethodDefinition;->methodParameters:Ljava/util/List;

    .line 100
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1, p3}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    iput-object v1, p0, Lorg/jf/baksmali/Adaptors/MethodDefinition;->effectiveInstructions:Ljava/util/List;

    .line 102
    new-instance v1, Lorg/jf/util/SparseIntArray;

    invoke-direct {v1, v0}, Lorg/jf/util/SparseIntArray;-><init>(I)V

    iput-object v1, p0, Lorg/jf/baksmali/Adaptors/MethodDefinition;->packedSwitchMap:Lorg/jf/util/SparseIntArray;

    .line 103
    new-instance v1, Lorg/jf/util/SparseIntArray;

    invoke-direct {v1, v0}, Lorg/jf/util/SparseIntArray;-><init>(I)V

    iput-object v1, p0, Lorg/jf/baksmali/Adaptors/MethodDefinition;->sparseSwitchMap:Lorg/jf/util/SparseIntArray;

    .line 104
    new-instance v1, Lorg/jf/dexlib2/util/InstructionOffsetMap;

    invoke-direct {v1, p3}, Lorg/jf/dexlib2/util/InstructionOffsetMap;-><init>(Ljava/util/List;)V

    iput-object v1, p0, Lorg/jf/baksmali/Adaptors/MethodDefinition;->instructionOffsetMap:Lorg/jf/dexlib2/util/InstructionOffsetMap;

    .line 106
    invoke-interface {p3}, Ljava/util/List;->size()I

    move-result v2

    const/4 v3, 0x1

    sub-int/2addr v2, v3

    invoke-virtual {v1, v2}, Lorg/jf/dexlib2/util/InstructionOffsetMap;->getInstructionCodeOffset(I)I

    move-result v1

    .line 107
    invoke-interface {p3}, Ljava/util/List;->size()I

    move-result v2

    sub-int/2addr v2, v3

    invoke-interface {p3, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lorg/jf/dexlib2/iface/instruction/Instruction;

    invoke-interface {p3}, Lorg/jf/dexlib2/iface/instruction/Instruction;->getCodeUnits()I

    move-result p3

    add-int/2addr v1, p3

    move p3, v0

    .line 109
    :goto_0
    iget-object v2, p0, Lorg/jf/baksmali/Adaptors/MethodDefinition;->instructions:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-ge p3, v2, :cond_4

    .line 110
    iget-object v2, p0, Lorg/jf/baksmali/Adaptors/MethodDefinition;->instructions:Ljava/util/List;

    invoke-interface {v2, p3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/jf/dexlib2/iface/instruction/Instruction;

    .line 112
    invoke-interface {v2}, Lorg/jf/dexlib2/iface/instruction/Instruction;->getOpcode()Lorg/jf/dexlib2/Opcode;

    move-result-object v4

    .line 113
    sget-object v5, Lorg/jf/dexlib2/Opcode;->PACKED_SWITCH:Lorg/jf/dexlib2/Opcode;

    const/4 v6, -0x1

    if-ne v4, v5, :cond_1

    .line 115
    iget-object v5, p0, Lorg/jf/baksmali/Adaptors/MethodDefinition;->instructionOffsetMap:Lorg/jf/dexlib2/util/InstructionOffsetMap;

    invoke-virtual {v5, p3}, Lorg/jf/dexlib2/util/InstructionOffsetMap;->getInstructionCodeOffset(I)I

    move-result v5

    .line 116
    move-object v7, v2

    check-cast v7, Lorg/jf/dexlib2/iface/instruction/OffsetInstruction;

    invoke-interface {v7}, Lorg/jf/dexlib2/iface/instruction/OffsetInstruction;->getCodeOffset()I

    move-result v7
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_2

    add-int/2addr v7, v5

    .line 118
    :try_start_1
    sget-object v8, Lorg/jf/dexlib2/Opcode;->PACKED_SWITCH_PAYLOAD:Lorg/jf/dexlib2/Opcode;

    invoke-virtual {p0, v7, v8}, Lorg/jf/baksmali/Adaptors/MethodDefinition;->findPayloadOffset(ILorg/jf/dexlib2/Opcode;)I

    move-result v7
    :try_end_1
    .catch Lorg/jf/baksmali/Adaptors/MethodDefinition$InvalidSwitchPayload; {:try_start_1 .. :try_end_1} :catch_0
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_2

    move v8, v3

    goto :goto_1

    :catch_0
    move v8, v0

    :goto_1
    if-eqz v8, :cond_3

    .line 123
    :try_start_2
    iget-object v8, p0, Lorg/jf/baksmali/Adaptors/MethodDefinition;->packedSwitchMap:Lorg/jf/util/SparseIntArray;

    invoke-virtual {v8, v7, v6}, Lorg/jf/util/SparseIntArray;->get(II)I

    move-result v8

    if-eq v8, v6, :cond_0

    .line 124
    sget-object v6, Lorg/jf/dexlib2/Opcode;->PACKED_SWITCH_PAYLOAD:Lorg/jf/dexlib2/Opcode;

    .line 125
    invoke-virtual {p0, v7, v6}, Lorg/jf/baksmali/Adaptors/MethodDefinition;->findSwitchPayload(ILorg/jf/dexlib2/Opcode;)Lorg/jf/dexlib2/iface/instruction/Instruction;

    move-result-object v6

    .line 127
    iget-object v7, p0, Lorg/jf/baksmali/Adaptors/MethodDefinition;->effectiveInstructions:Ljava/util/List;

    new-instance v8, Lorg/jf/dexlib2/immutable/instruction/ImmutableInstruction31t;

    check-cast v2, Lorg/jf/dexlib2/iface/instruction/formats/Instruction31t;

    .line 128
    invoke-interface {v2}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction31t;->getRegisterA()I

    move-result v2

    sub-int v9, v1, v5

    invoke-direct {v8, v4, v2, v9}, Lorg/jf/dexlib2/immutable/instruction/ImmutableInstruction31t;-><init>(Lorg/jf/dexlib2/Opcode;II)V

    .line 127
    invoke-interface {v7, p3, v8}, Ljava/util/List;->set(ILjava/lang/Object;)Ljava/lang/Object;

    .line 129
    iget-object v2, p0, Lorg/jf/baksmali/Adaptors/MethodDefinition;->effectiveInstructions:Ljava/util/List;

    invoke-interface {v2, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 130
    invoke-interface {v6}, Lorg/jf/dexlib2/iface/instruction/Instruction;->getCodeUnits()I

    move-result v2

    add-int/2addr v2, v1

    goto :goto_2

    :cond_0
    move v2, v1

    move v1, v7

    .line 132
    :goto_2
    iget-object v4, p0, Lorg/jf/baksmali/Adaptors/MethodDefinition;->packedSwitchMap:Lorg/jf/util/SparseIntArray;

    invoke-virtual {v4, v1, v5}, Lorg/jf/util/SparseIntArray;->append(II)V

    goto :goto_5

    .line 134
    :cond_1
    sget-object v5, Lorg/jf/dexlib2/Opcode;->SPARSE_SWITCH:Lorg/jf/dexlib2/Opcode;

    if-ne v4, v5, :cond_3

    .line 136
    iget-object v5, p0, Lorg/jf/baksmali/Adaptors/MethodDefinition;->instructionOffsetMap:Lorg/jf/dexlib2/util/InstructionOffsetMap;

    invoke-virtual {v5, p3}, Lorg/jf/dexlib2/util/InstructionOffsetMap;->getInstructionCodeOffset(I)I

    move-result v5

    .line 137
    move-object v7, v2

    check-cast v7, Lorg/jf/dexlib2/iface/instruction/OffsetInstruction;

    invoke-interface {v7}, Lorg/jf/dexlib2/iface/instruction/OffsetInstruction;->getCodeOffset()I

    move-result v7
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_2

    add-int/2addr v7, v5

    .line 139
    :try_start_3
    sget-object v8, Lorg/jf/dexlib2/Opcode;->SPARSE_SWITCH_PAYLOAD:Lorg/jf/dexlib2/Opcode;

    invoke-virtual {p0, v7, v8}, Lorg/jf/baksmali/Adaptors/MethodDefinition;->findPayloadOffset(ILorg/jf/dexlib2/Opcode;)I

    move-result v7
    :try_end_3
    .catch Lorg/jf/baksmali/Adaptors/MethodDefinition$InvalidSwitchPayload; {:try_start_3 .. :try_end_3} :catch_1
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_2

    move v8, v3

    goto :goto_3

    :catch_1
    move v8, v0

    :goto_3
    if-eqz v8, :cond_3

    .line 146
    :try_start_4
    iget-object v8, p0, Lorg/jf/baksmali/Adaptors/MethodDefinition;->sparseSwitchMap:Lorg/jf/util/SparseIntArray;

    invoke-virtual {v8, v7, v6}, Lorg/jf/util/SparseIntArray;->get(II)I

    move-result v8

    if-eq v8, v6, :cond_2

    .line 147
    sget-object v6, Lorg/jf/dexlib2/Opcode;->SPARSE_SWITCH_PAYLOAD:Lorg/jf/dexlib2/Opcode;

    .line 148
    invoke-virtual {p0, v7, v6}, Lorg/jf/baksmali/Adaptors/MethodDefinition;->findSwitchPayload(ILorg/jf/dexlib2/Opcode;)Lorg/jf/dexlib2/iface/instruction/Instruction;

    move-result-object v6

    .line 150
    iget-object v7, p0, Lorg/jf/baksmali/Adaptors/MethodDefinition;->effectiveInstructions:Ljava/util/List;

    new-instance v8, Lorg/jf/dexlib2/immutable/instruction/ImmutableInstruction31t;

    check-cast v2, Lorg/jf/dexlib2/iface/instruction/formats/Instruction31t;

    .line 151
    invoke-interface {v2}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction31t;->getRegisterA()I

    move-result v2

    sub-int v9, v1, v5

    invoke-direct {v8, v4, v2, v9}, Lorg/jf/dexlib2/immutable/instruction/ImmutableInstruction31t;-><init>(Lorg/jf/dexlib2/Opcode;II)V

    .line 150
    invoke-interface {v7, p3, v8}, Ljava/util/List;->set(ILjava/lang/Object;)Ljava/lang/Object;

    .line 152
    iget-object v2, p0, Lorg/jf/baksmali/Adaptors/MethodDefinition;->effectiveInstructions:Ljava/util/List;

    invoke-interface {v2, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 153
    invoke-interface {v6}, Lorg/jf/dexlib2/iface/instruction/Instruction;->getCodeUnits()I

    move-result v2

    add-int/2addr v2, v1

    goto :goto_4

    :cond_2
    move v2, v1

    move v1, v7

    .line 155
    :goto_4
    iget-object v4, p0, Lorg/jf/baksmali/Adaptors/MethodDefinition;->sparseSwitchMap:Lorg/jf/util/SparseIntArray;

    invoke-virtual {v4, v1, v5}, Lorg/jf/util/SparseIntArray;->append(II)V
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_2

    :goto_5
    move v1, v2

    :cond_3
    add-int/lit8 p3, p3, 0x1

    goto/16 :goto_0

    :cond_4
    return-void

    :catch_2
    move-exception p0

    .line 162
    :try_start_5
    invoke-virtual {p1}, Lorg/jf/baksmali/Adaptors/ClassDefinition;->getFormatter()Lorg/jf/baksmali/formatter/BaksmaliFormatter;

    move-result-object p1

    invoke-virtual {p1, p2}, Lorg/jf/baksmali/formatter/BaksmaliFormatter;->getMethodDescriptor(Lorg/jf/dexlib2/iface/reference/MethodReference;)Ljava/lang/String;

    move-result-object p1
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_3

    .line 166
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, "\n"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    .line 167
    invoke-virtual {p0}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    .line 166
    const-string p2, "Error while processing method %s"

    invoke-static {p0, p2, p1}, Lorg/jf/util/ExceptionWithContext;->withContext(Ljava/lang/Throwable;Ljava/lang/String;[Ljava/lang/Object;)Lorg/jf/util/ExceptionWithContext;

    move-result-object p0

    throw p0

    .line 164
    :catch_3
    const-string p1, "Error while processing method"

    new-array p2, v0, [Ljava/lang/Object;

    invoke-static {p0, p1, p2}, Lorg/jf/util/ExceptionWithContext;->withContext(Ljava/lang/Throwable;Ljava/lang/String;[Ljava/lang/Object;)Lorg/jf/util/ExceptionWithContext;

    move-result-object p0

    throw p0
.end method

.method private addAnalyzedInstructionMethodItems(Ljava/util/List;)V
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lorg/jf/baksmali/Adaptors/MethodItem;",
            ">;)V"
        }
    .end annotation

    .line 530
    new-instance v2, Lorg/jf/dexlib2/analysis/MethodAnalyzer;

    iget-object v0, p0, Lorg/jf/baksmali/Adaptors/MethodDefinition;->classDef:Lorg/jf/baksmali/Adaptors/ClassDefinition;

    iget-object v0, v0, Lorg/jf/baksmali/Adaptors/ClassDefinition;->options:Lorg/jf/baksmali/BaksmaliOptions;

    iget-object v0, v0, Lorg/jf/baksmali/BaksmaliOptions;->classPath:Lorg/jf/dexlib2/analysis/ClassPath;

    iget-object v1, p0, Lorg/jf/baksmali/Adaptors/MethodDefinition;->method:Lorg/jf/dexlib2/iface/Method;

    iget-object v3, p0, Lorg/jf/baksmali/Adaptors/MethodDefinition;->classDef:Lorg/jf/baksmali/Adaptors/ClassDefinition;

    iget-object v3, v3, Lorg/jf/baksmali/Adaptors/ClassDefinition;->options:Lorg/jf/baksmali/BaksmaliOptions;

    iget-object v3, v3, Lorg/jf/baksmali/BaksmaliOptions;->inlineResolver:Lorg/jf/dexlib2/analysis/InlineMethodResolver;

    iget-object v4, p0, Lorg/jf/baksmali/Adaptors/MethodDefinition;->classDef:Lorg/jf/baksmali/Adaptors/ClassDefinition;

    iget-object v4, v4, Lorg/jf/baksmali/Adaptors/ClassDefinition;->options:Lorg/jf/baksmali/BaksmaliOptions;

    iget-boolean v4, v4, Lorg/jf/baksmali/BaksmaliOptions;->normalizeVirtualMethods:Z

    invoke-direct {v2, v0, v1, v3, v4}, Lorg/jf/dexlib2/analysis/MethodAnalyzer;-><init>(Lorg/jf/dexlib2/analysis/ClassPath;Lorg/jf/dexlib2/iface/Method;Lorg/jf/dexlib2/analysis/InlineMethodResolver;Z)V

    .line 533
    invoke-virtual {v2}, Lorg/jf/dexlib2/analysis/MethodAnalyzer;->getAnalysisException()Lorg/jf/dexlib2/analysis/AnalysisException;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 536
    new-instance v1, Lorg/jf/baksmali/Adaptors/CommentMethodItem;

    .line 537
    invoke-virtual {v0}, Lorg/jf/dexlib2/analysis/AnalysisException;->getMessage()Ljava/lang/String;

    move-result-object v3

    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v3

    const-string v4, "AnalysisException: %s"

    invoke-static {v4, v3}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    iget v4, v0, Lorg/jf/dexlib2/analysis/AnalysisException;->codeAddress:I

    const-wide/high16 v5, -0x3e20000000000000L    # -2.147483648E9

    invoke-direct {v1, v3, v4, v5, v6}, Lorg/jf/baksmali/Adaptors/CommentMethodItem;-><init>(Ljava/lang/String;ID)V

    .line 536
    invoke-interface {p1, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 539
    sget-object v1, Ljava/lang/System;->err:Ljava/io/PrintStream;

    invoke-virtual {v0, v1}, Lorg/jf/dexlib2/analysis/AnalysisException;->printStackTrace(Ljava/io/PrintStream;)V

    .line 542
    :cond_0
    invoke-virtual {v2}, Lorg/jf/dexlib2/analysis/MethodAnalyzer;->getAnalyzedInstructions()Ljava/util/List;

    move-result-object v6

    const/4 v0, 0x0

    move v5, v0

    move v7, v5

    .line 545
    :goto_0
    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v0

    if-ge v7, v0, :cond_5

    .line 546
    invoke-interface {v6, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    move-object v4, v0

    check-cast v4, Lorg/jf/dexlib2/analysis/AnalyzedInstruction;

    .line 549
    invoke-virtual {v4}, Lorg/jf/dexlib2/analysis/AnalyzedInstruction;->getInstruction()Lorg/jf/dexlib2/iface/instruction/Instruction;

    move-result-object v0

    .line 548
    invoke-static {p0, v5, v0}, Lorg/jf/baksmali/Adaptors/Format/InstructionMethodItemFactory;->makeInstructionFormatMethodItem(Lorg/jf/baksmali/Adaptors/MethodDefinition;ILorg/jf/dexlib2/iface/instruction/Instruction;)Lorg/jf/baksmali/Adaptors/Format/InstructionMethodItem;

    move-result-object v0

    .line 551
    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 553
    invoke-virtual {v4}, Lorg/jf/dexlib2/analysis/AnalyzedInstruction;->getInstruction()Lorg/jf/dexlib2/iface/instruction/Instruction;

    move-result-object v0

    invoke-interface {v0}, Lorg/jf/dexlib2/iface/instruction/Instruction;->getOpcode()Lorg/jf/dexlib2/Opcode;

    move-result-object v0

    iget-object v0, v0, Lorg/jf/dexlib2/Opcode;->format:Lorg/jf/dexlib2/Format;

    sget-object v1, Lorg/jf/dexlib2/Format;->UnresolvedOdexInstruction:Lorg/jf/dexlib2/Format;

    if-ne v0, v1, :cond_1

    .line 554
    new-instance v0, Lorg/jf/baksmali/Adaptors/CommentedOutMethodItem;

    .line 556
    invoke-virtual {v4}, Lorg/jf/dexlib2/analysis/AnalyzedInstruction;->getOriginalInstruction()Lorg/jf/dexlib2/iface/instruction/Instruction;

    move-result-object v1

    .line 555
    invoke-static {p0, v5, v1}, Lorg/jf/baksmali/Adaptors/Format/InstructionMethodItemFactory;->makeInstructionFormatMethodItem(Lorg/jf/baksmali/Adaptors/MethodDefinition;ILorg/jf/dexlib2/iface/instruction/Instruction;)Lorg/jf/baksmali/Adaptors/Format/InstructionMethodItem;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/jf/baksmali/Adaptors/CommentedOutMethodItem;-><init>(Lorg/jf/baksmali/Adaptors/MethodItem;)V

    .line 554
    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 559
    :cond_1
    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    if-eq v7, v0, :cond_2

    .line 560
    new-instance v0, Lorg/jf/baksmali/Adaptors/BlankMethodItem;

    invoke-direct {v0, v5}, Lorg/jf/baksmali/Adaptors/BlankMethodItem;-><init>(I)V

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 563
    :cond_2
    iget-object v0, p0, Lorg/jf/baksmali/Adaptors/MethodDefinition;->classDef:Lorg/jf/baksmali/Adaptors/ClassDefinition;

    iget-object v0, v0, Lorg/jf/baksmali/Adaptors/ClassDefinition;->options:Lorg/jf/baksmali/BaksmaliOptions;

    iget-boolean v0, v0, Lorg/jf/baksmali/BaksmaliOptions;->codeOffsets:Z

    if-eqz v0, :cond_3

    .line 564
    new-instance v0, Lorg/jf/baksmali/Adaptors/MethodDefinition$2;

    invoke-direct {v0, p0, v5}, Lorg/jf/baksmali/Adaptors/MethodDefinition$2;-><init>(Lorg/jf/baksmali/Adaptors/MethodDefinition;I)V

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 580
    :cond_3
    iget-object v0, p0, Lorg/jf/baksmali/Adaptors/MethodDefinition;->classDef:Lorg/jf/baksmali/Adaptors/ClassDefinition;

    iget-object v0, v0, Lorg/jf/baksmali/Adaptors/ClassDefinition;->options:Lorg/jf/baksmali/BaksmaliOptions;

    iget v0, v0, Lorg/jf/baksmali/BaksmaliOptions;->registerInfo:I

    if-eqz v0, :cond_4

    .line 581
    invoke-virtual {v4}, Lorg/jf/dexlib2/analysis/AnalyzedInstruction;->getInstruction()Lorg/jf/dexlib2/iface/instruction/Instruction;

    move-result-object v0

    invoke-interface {v0}, Lorg/jf/dexlib2/iface/instruction/Instruction;->getOpcode()Lorg/jf/dexlib2/Opcode;

    move-result-object v0

    iget-object v0, v0, Lorg/jf/dexlib2/Opcode;->format:Lorg/jf/dexlib2/Format;

    iget-boolean v0, v0, Lorg/jf/dexlib2/Format;->isPayloadFormat:Z

    if-nez v0, :cond_4

    .line 582
    new-instance v0, Lorg/jf/baksmali/Adaptors/PreInstructionRegisterInfoMethodItem;

    iget-object v1, p0, Lorg/jf/baksmali/Adaptors/MethodDefinition;->classDef:Lorg/jf/baksmali/Adaptors/ClassDefinition;

    iget-object v1, v1, Lorg/jf/baksmali/Adaptors/ClassDefinition;->options:Lorg/jf/baksmali/BaksmaliOptions;

    iget v1, v1, Lorg/jf/baksmali/BaksmaliOptions;->registerInfo:I

    iget-object v3, p0, Lorg/jf/baksmali/Adaptors/MethodDefinition;->registerFormatter:Lorg/jf/baksmali/Adaptors/RegisterFormatter;

    invoke-direct/range {v0 .. v5}, Lorg/jf/baksmali/Adaptors/PreInstructionRegisterInfoMethodItem;-><init>(ILorg/jf/dexlib2/analysis/MethodAnalyzer;Lorg/jf/baksmali/Adaptors/RegisterFormatter;Lorg/jf/dexlib2/analysis/AnalyzedInstruction;I)V

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 586
    new-instance v0, Lorg/jf/baksmali/Adaptors/PostInstructionRegisterInfoMethodItem;

    iget-object v1, p0, Lorg/jf/baksmali/Adaptors/MethodDefinition;->registerFormatter:Lorg/jf/baksmali/Adaptors/RegisterFormatter;

    invoke-direct {v0, v1, v4, v5}, Lorg/jf/baksmali/Adaptors/PostInstructionRegisterInfoMethodItem;-><init>(Lorg/jf/baksmali/Adaptors/RegisterFormatter;Lorg/jf/dexlib2/analysis/AnalyzedInstruction;I)V

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 590
    :cond_4
    invoke-virtual {v4}, Lorg/jf/dexlib2/analysis/AnalyzedInstruction;->getInstruction()Lorg/jf/dexlib2/iface/instruction/Instruction;

    move-result-object v0

    invoke-interface {v0}, Lorg/jf/dexlib2/iface/instruction/Instruction;->getCodeUnits()I

    move-result v0

    add-int/2addr v5, v0

    add-int/lit8 v7, v7, 0x1

    goto/16 :goto_0

    :cond_5
    return-void
.end method

.method private addDebugInfo(Ljava/util/List;)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lorg/jf/baksmali/Adaptors/MethodItem;",
            ">;)V"
        }
    .end annotation

    .line 643
    iget-object v0, p0, Lorg/jf/baksmali/Adaptors/MethodDefinition;->methodImpl:Lorg/jf/dexlib2/iface/MethodImplementation;

    invoke-interface {v0}, Lorg/jf/dexlib2/iface/MethodImplementation;->getDebugItems()Ljava/lang/Iterable;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/jf/dexlib2/iface/debug/DebugItem;

    .line 644
    iget-object v2, p0, Lorg/jf/baksmali/Adaptors/MethodDefinition;->classDef:Lorg/jf/baksmali/Adaptors/ClassDefinition;

    iget-object v3, p0, Lorg/jf/baksmali/Adaptors/MethodDefinition;->registerFormatter:Lorg/jf/baksmali/Adaptors/RegisterFormatter;

    invoke-static {v2, v3, v1}, Lorg/jf/baksmali/Adaptors/Debug/DebugMethodItem;->build(Lorg/jf/baksmali/Adaptors/ClassDefinition;Lorg/jf/baksmali/Adaptors/RegisterFormatter;Lorg/jf/dexlib2/iface/debug/DebugItem;)Lorg/jf/baksmali/Adaptors/Debug/DebugMethodItem;

    move-result-object v1

    invoke-interface {p1, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_0
    return-void
.end method

.method private addInstructionMethodItems(Ljava/util/List;)V
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lorg/jf/baksmali/Adaptors/MethodItem;",
            ">;)V"
        }
    .end annotation

    const/4 v0, 0x0

    move v1, v0

    .line 471
    :goto_0
    iget-object v2, p0, Lorg/jf/baksmali/Adaptors/MethodDefinition;->effectiveInstructions:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-ge v0, v2, :cond_3

    .line 472
    iget-object v2, p0, Lorg/jf/baksmali/Adaptors/MethodDefinition;->effectiveInstructions:Ljava/util/List;

    invoke-interface {v2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/jf/dexlib2/iface/instruction/Instruction;

    .line 474
    invoke-static {p0, v1, v2}, Lorg/jf/baksmali/Adaptors/Format/InstructionMethodItemFactory;->makeInstructionFormatMethodItem(Lorg/jf/baksmali/Adaptors/MethodDefinition;ILorg/jf/dexlib2/iface/instruction/Instruction;)Lorg/jf/baksmali/Adaptors/Format/InstructionMethodItem;

    move-result-object v3

    .line 477
    invoke-interface {p1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 479
    iget-object v3, p0, Lorg/jf/baksmali/Adaptors/MethodDefinition;->effectiveInstructions:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    add-int/lit8 v3, v3, -0x1

    if-eq v0, v3, :cond_0

    .line 480
    new-instance v3, Lorg/jf/baksmali/Adaptors/BlankMethodItem;

    invoke-direct {v3, v1}, Lorg/jf/baksmali/Adaptors/BlankMethodItem;-><init>(I)V

    invoke-interface {p1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 483
    :cond_0
    iget-object v3, p0, Lorg/jf/baksmali/Adaptors/MethodDefinition;->classDef:Lorg/jf/baksmali/Adaptors/ClassDefinition;

    iget-object v3, v3, Lorg/jf/baksmali/Adaptors/ClassDefinition;->options:Lorg/jf/baksmali/BaksmaliOptions;

    iget-boolean v3, v3, Lorg/jf/baksmali/BaksmaliOptions;->codeOffsets:Z

    if-eqz v3, :cond_1

    .line 484
    new-instance v3, Lorg/jf/baksmali/Adaptors/MethodDefinition$1;

    invoke-direct {v3, p0, v1}, Lorg/jf/baksmali/Adaptors/MethodDefinition$1;-><init>(Lorg/jf/baksmali/Adaptors/MethodDefinition;I)V

    invoke-interface {p1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 500
    :cond_1
    iget-object v3, p0, Lorg/jf/baksmali/Adaptors/MethodDefinition;->classDef:Lorg/jf/baksmali/Adaptors/ClassDefinition;

    iget-object v3, v3, Lorg/jf/baksmali/Adaptors/ClassDefinition;->options:Lorg/jf/baksmali/BaksmaliOptions;

    iget-boolean v3, v3, Lorg/jf/baksmali/BaksmaliOptions;->accessorComments:Z

    if-eqz v3, :cond_2

    iget-object v3, p0, Lorg/jf/baksmali/Adaptors/MethodDefinition;->classDef:Lorg/jf/baksmali/Adaptors/ClassDefinition;

    iget-object v3, v3, Lorg/jf/baksmali/Adaptors/ClassDefinition;->options:Lorg/jf/baksmali/BaksmaliOptions;

    iget-object v3, v3, Lorg/jf/baksmali/BaksmaliOptions;->syntheticAccessorResolver:Lorg/jf/dexlib2/util/SyntheticAccessorResolver;

    if-eqz v3, :cond_2

    instance-of v3, v2, Lorg/jf/dexlib2/iface/instruction/ReferenceInstruction;

    if-eqz v3, :cond_2

    .line 502
    invoke-interface {v2}, Lorg/jf/dexlib2/iface/instruction/Instruction;->getOpcode()Lorg/jf/dexlib2/Opcode;

    move-result-object v3

    .line 504
    iget v3, v3, Lorg/jf/dexlib2/Opcode;->referenceType:I

    const/4 v4, 0x3

    if-ne v3, v4, :cond_2

    .line 505
    move-object v3, v2

    check-cast v3, Lorg/jf/dexlib2/iface/instruction/ReferenceInstruction;

    .line 506
    invoke-interface {v3}, Lorg/jf/dexlib2/iface/instruction/ReferenceInstruction;->getReference()Lorg/jf/dexlib2/iface/reference/Reference;

    move-result-object v3

    check-cast v3, Lorg/jf/dexlib2/iface/reference/MethodReference;

    .line 509
    :try_start_0
    invoke-interface {v3}, Lorg/jf/dexlib2/iface/reference/MethodReference;->validateReference()V

    .line 511
    invoke-interface {v3}, Lorg/jf/dexlib2/iface/reference/MethodReference;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lorg/jf/dexlib2/util/SyntheticAccessorResolver;->looksLikeSyntheticAccessor(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_2

    .line 512
    iget-object v4, p0, Lorg/jf/baksmali/Adaptors/MethodDefinition;->classDef:Lorg/jf/baksmali/Adaptors/ClassDefinition;

    iget-object v4, v4, Lorg/jf/baksmali/Adaptors/ClassDefinition;->options:Lorg/jf/baksmali/BaksmaliOptions;

    iget-object v4, v4, Lorg/jf/baksmali/BaksmaliOptions;->syntheticAccessorResolver:Lorg/jf/dexlib2/util/SyntheticAccessorResolver;

    .line 513
    invoke-virtual {v4, v3}, Lorg/jf/dexlib2/util/SyntheticAccessorResolver;->getAccessedMember(Lorg/jf/dexlib2/iface/reference/MethodReference;)Lorg/jf/dexlib2/util/SyntheticAccessorResolver$AccessedMember;

    move-result-object v3

    if-eqz v3, :cond_2

    .line 515
    new-instance v4, Lorg/jf/baksmali/Adaptors/SyntheticAccessCommentMethodItem;

    iget-object v5, p0, Lorg/jf/baksmali/Adaptors/MethodDefinition;->classDef:Lorg/jf/baksmali/Adaptors/ClassDefinition;

    invoke-direct {v4, v5, v3, v1}, Lorg/jf/baksmali/Adaptors/SyntheticAccessCommentMethodItem;-><init>(Lorg/jf/baksmali/Adaptors/ClassDefinition;Lorg/jf/dexlib2/util/SyntheticAccessorResolver$AccessedMember;I)V

    invoke-interface {p1, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catch Lorg/jf/dexlib2/iface/reference/Reference$InvalidReferenceException; {:try_start_0 .. :try_end_0} :catch_0

    .line 525
    :catch_0
    :cond_2
    invoke-interface {v2}, Lorg/jf/dexlib2/iface/instruction/Instruction;->getCodeUnits()I

    move-result v2

    add-int/2addr v1, v2

    add-int/lit8 v0, v0, 0x1

    goto/16 :goto_0

    :cond_3
    return-void
.end method

.method private addTries(Ljava/util/List;)V
    .locals 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lorg/jf/baksmali/Adaptors/MethodItem;",
            ">;)V"
        }
    .end annotation

    .line 595
    iget-object v0, p0, Lorg/jf/baksmali/Adaptors/MethodDefinition;->methodImpl:Lorg/jf/dexlib2/iface/MethodImplementation;

    invoke-interface {v0}, Lorg/jf/dexlib2/iface/MethodImplementation;->getTryBlocks()Ljava/util/List;

    move-result-object v0

    .line 596
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    if-eqz v1, :cond_4

    .line 600
    iget-object v1, p0, Lorg/jf/baksmali/Adaptors/MethodDefinition;->instructionOffsetMap:Lorg/jf/dexlib2/util/InstructionOffsetMap;

    iget-object v2, p0, Lorg/jf/baksmali/Adaptors/MethodDefinition;->instructions:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    add-int/lit8 v2, v2, -0x1

    invoke-virtual {v1, v2}, Lorg/jf/dexlib2/util/InstructionOffsetMap;->getInstructionCodeOffset(I)I

    move-result v1

    .line 601
    iget-object v2, p0, Lorg/jf/baksmali/Adaptors/MethodDefinition;->instructions:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v3

    add-int/lit8 v3, v3, -0x1

    invoke-interface {v2, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/jf/dexlib2/iface/instruction/Instruction;

    invoke-interface {v2}, Lorg/jf/dexlib2/iface/instruction/Instruction;->getCodeUnits()I

    move-result v2

    add-int/2addr v1, v2

    .line 603
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_4

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/jf/dexlib2/iface/TryBlock;

    .line 604
    invoke-interface {v2}, Lorg/jf/dexlib2/iface/TryBlock;->getStartCodeAddress()I

    move-result v8

    .line 605
    invoke-interface {v2}, Lorg/jf/dexlib2/iface/TryBlock;->getCodeUnitCount()I

    move-result v3

    add-int v9, v8, v3

    if-ge v8, v1, :cond_3

    if-gt v9, v1, :cond_2

    .line 624
    iget-object v3, p0, Lorg/jf/baksmali/Adaptors/MethodDefinition;->instructionOffsetMap:Lorg/jf/dexlib2/util/InstructionOffsetMap;

    add-int/lit8 v4, v9, -0x1

    const/4 v5, 0x0

    invoke-virtual {v3, v4, v5}, Lorg/jf/dexlib2/util/InstructionOffsetMap;->getInstructionIndexAtCodeOffset(IZ)I

    move-result v3

    .line 625
    iget-object v4, p0, Lorg/jf/baksmali/Adaptors/MethodDefinition;->instructionOffsetMap:Lorg/jf/dexlib2/util/InstructionOffsetMap;

    invoke-virtual {v4, v3}, Lorg/jf/dexlib2/util/InstructionOffsetMap;->getInstructionCodeOffset(I)I

    move-result v6

    .line 627
    invoke-interface {v2}, Lorg/jf/dexlib2/iface/TryBlock;->getExceptionHandlers()Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/jf/dexlib2/iface/ExceptionHandler;

    .line 628
    invoke-interface {v3}, Lorg/jf/dexlib2/iface/ExceptionHandler;->getHandlerCodeAddress()I

    move-result v10

    if-ge v10, v1, :cond_1

    move-object v4, v3

    .line 635
    new-instance v3, Lorg/jf/baksmali/Adaptors/CatchMethodItem;

    iget-object v5, p0, Lorg/jf/baksmali/Adaptors/MethodDefinition;->classDef:Lorg/jf/baksmali/Adaptors/ClassDefinition;

    iget-object v5, v5, Lorg/jf/baksmali/Adaptors/ClassDefinition;->options:Lorg/jf/baksmali/BaksmaliOptions;

    move-object v7, v4

    move-object v4, v5

    iget-object v5, p0, Lorg/jf/baksmali/Adaptors/MethodDefinition;->labelCache:Lorg/jf/baksmali/Adaptors/MethodDefinition$LabelCache;

    .line 636
    invoke-interface {v7}, Lorg/jf/dexlib2/iface/ExceptionHandler;->getExceptionType()Ljava/lang/String;

    move-result-object v7

    invoke-direct/range {v3 .. v10}, Lorg/jf/baksmali/Adaptors/CatchMethodItem;-><init>(Lorg/jf/baksmali/BaksmaliOptions;Lorg/jf/baksmali/Adaptors/MethodDefinition$LabelCache;ILjava/lang/String;III)V

    .line 637
    invoke-interface {p1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 630
    :cond_1
    new-instance p0, Lorg/jf/util/ExceptionWithContext;

    .line 631
    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    const-string v0, "Exception handler offset %d is past the end of the code block."

    invoke-direct {p0, v0, p1}, Lorg/jf/util/ExceptionWithContext;-><init>(Ljava/lang/String;[Ljava/lang/Object;)V

    throw p0

    .line 613
    :cond_2
    new-instance p0, Ljava/lang/RuntimeException;

    .line 614
    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    .line 613
    const-string v0, "Try end offset %d is past the end of the code block."

    invoke-static {v0, p1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 608
    :cond_3
    new-instance p0, Ljava/lang/RuntimeException;

    .line 609
    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    .line 608
    const-string v0, "Try start offset %d is past the end of the code block."

    invoke-static {v0, p1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_4
    return-void
.end method

.method private clearDuplicateLineNumbers(Ljava/util/List;)Ljava/util/List;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lorg/jf/baksmali/Adaptors/MethodItem;",
            ">;)",
            "Ljava/util/List<",
            "Lorg/jf/baksmali/Adaptors/MethodItem;",
            ">;"
        }
    .end annotation

    .line 439
    new-instance p0, Ljava/util/ArrayList;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    invoke-direct {p0, v0}, Ljava/util/ArrayList;-><init>(I)V

    .line 441
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    const/4 v0, 0x0

    move v1, v0

    :cond_0
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/jf/baksmali/Adaptors/MethodItem;

    .line 442
    instance-of v3, v2, Lorg/jf/baksmali/Adaptors/Debug/LineNumberMethodItem;

    if-eqz v3, :cond_2

    if-nez v1, :cond_0

    .line 447
    move-object v1, v2

    check-cast v1, Lorg/jf/baksmali/Adaptors/Debug/LineNumberMethodItem;

    .line 448
    invoke-virtual {v1}, Lorg/jf/baksmali/Adaptors/Debug/LineNumberMethodItem;->getLineNumber()I

    move-result v1

    const/high16 v3, -0x10000

    and-int/2addr v1, v3

    const/4 v3, 0x1

    if-eqz v1, :cond_1

    move v1, v3

    goto :goto_0

    :cond_1
    move v1, v3

    goto :goto_1

    :cond_2
    move v1, v0

    .line 454
    :goto_1
    invoke-interface {p0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_3
    return-object p0
.end method

.method private getMethodItems()Ljava/util/List;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lorg/jf/baksmali/Adaptors/MethodItem;",
            ">;"
        }
    .end annotation

    .line 410
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 412
    iget-object v1, p0, Lorg/jf/baksmali/Adaptors/MethodDefinition;->classDef:Lorg/jf/baksmali/Adaptors/ClassDefinition;

    iget-object v1, v1, Lorg/jf/baksmali/Adaptors/ClassDefinition;->options:Lorg/jf/baksmali/BaksmaliOptions;

    iget v1, v1, Lorg/jf/baksmali/BaksmaliOptions;->registerInfo:I

    if-nez v1, :cond_1

    iget-object v1, p0, Lorg/jf/baksmali/Adaptors/MethodDefinition;->classDef:Lorg/jf/baksmali/Adaptors/ClassDefinition;

    iget-object v1, v1, Lorg/jf/baksmali/Adaptors/ClassDefinition;->options:Lorg/jf/baksmali/BaksmaliOptions;

    iget-boolean v1, v1, Lorg/jf/baksmali/BaksmaliOptions;->normalizeVirtualMethods:Z

    if-nez v1, :cond_1

    iget-object v1, p0, Lorg/jf/baksmali/Adaptors/MethodDefinition;->classDef:Lorg/jf/baksmali/Adaptors/ClassDefinition;

    iget-object v1, v1, Lorg/jf/baksmali/Adaptors/ClassDefinition;->options:Lorg/jf/baksmali/BaksmaliOptions;

    iget-boolean v1, v1, Lorg/jf/baksmali/BaksmaliOptions;->deodex:Z

    if-eqz v1, :cond_0

    .line 413
    invoke-direct {p0}, Lorg/jf/baksmali/Adaptors/MethodDefinition;->needsAnalyzed()Z

    move-result v1

    if-nez v1, :cond_1

    .line 416
    :cond_0
    invoke-direct {p0, v0}, Lorg/jf/baksmali/Adaptors/MethodDefinition;->addInstructionMethodItems(Ljava/util/List;)V

    goto :goto_0

    .line 414
    :cond_1
    invoke-direct {p0, v0}, Lorg/jf/baksmali/Adaptors/MethodDefinition;->addAnalyzedInstructionMethodItems(Ljava/util/List;)V

    .line 419
    :goto_0
    invoke-direct {p0, v0}, Lorg/jf/baksmali/Adaptors/MethodDefinition;->addTries(Ljava/util/List;)V

    .line 420
    iget-object v1, p0, Lorg/jf/baksmali/Adaptors/MethodDefinition;->classDef:Lorg/jf/baksmali/Adaptors/ClassDefinition;

    iget-object v1, v1, Lorg/jf/baksmali/Adaptors/ClassDefinition;->options:Lorg/jf/baksmali/BaksmaliOptions;

    iget-boolean v1, v1, Lorg/jf/baksmali/BaksmaliOptions;->debugInfo:Z

    if-eqz v1, :cond_2

    .line 421
    invoke-direct {p0, v0}, Lorg/jf/baksmali/Adaptors/MethodDefinition;->addDebugInfo(Ljava/util/List;)V

    .line 424
    :cond_2
    iget-object v1, p0, Lorg/jf/baksmali/Adaptors/MethodDefinition;->classDef:Lorg/jf/baksmali/Adaptors/ClassDefinition;

    iget-object v1, v1, Lorg/jf/baksmali/Adaptors/ClassDefinition;->options:Lorg/jf/baksmali/BaksmaliOptions;

    iget-boolean v1, v1, Lorg/jf/baksmali/BaksmaliOptions;->sequentialLabels:Z

    if-eqz v1, :cond_3

    .line 425
    invoke-direct {p0}, Lorg/jf/baksmali/Adaptors/MethodDefinition;->setLabelSequentialNumbers()V

    .line 428
    :cond_3
    iget-object v1, p0, Lorg/jf/baksmali/Adaptors/MethodDefinition;->labelCache:Lorg/jf/baksmali/Adaptors/MethodDefinition$LabelCache;

    invoke-virtual {v1}, Lorg/jf/baksmali/Adaptors/MethodDefinition$LabelCache;->getLabels()Ljava/util/Collection;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_4

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/jf/baksmali/Adaptors/LabelMethodItem;

    .line 429
    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 432
    :cond_4
    invoke-static {v0}, Ljava/util/Collections;->sort(Ljava/util/List;)V

    .line 433
    iget-object v1, p0, Lorg/jf/baksmali/Adaptors/MethodDefinition;->classDef:Lorg/jf/baksmali/Adaptors/ClassDefinition;

    iget-object v1, v1, Lorg/jf/baksmali/Adaptors/ClassDefinition;->options:Lorg/jf/baksmali/BaksmaliOptions;

    iget-boolean v1, v1, Lorg/jf/baksmali/BaksmaliOptions;->skipDuplicateLineNumbers:Z

    if-eqz v1, :cond_5

    .line 434
    invoke-direct {p0, v0}, Lorg/jf/baksmali/Adaptors/MethodDefinition;->clearDuplicateLineNumbers(Ljava/util/List;)Ljava/util/List;

    move-result-object p0

    return-object p0

    :cond_5
    return-object v0
.end method

.method private isLineNumberRequired(Lorg/jf/baksmali/Adaptors/MethodItem;)Z
    .locals 1

    .line 282
    instance-of p0, p1, Lorg/jf/baksmali/Adaptors/Format/InstructionMethodItem;

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    .line 285
    :cond_0
    check-cast p1, Lorg/jf/baksmali/Adaptors/Format/InstructionMethodItem;

    invoke-virtual {p1}, Lorg/jf/baksmali/Adaptors/Format/InstructionMethodItem;->getInstruction()Lorg/jf/dexlib2/iface/instruction/Instruction;

    move-result-object p0

    .line 286
    invoke-interface {p0}, Lorg/jf/dexlib2/iface/instruction/Instruction;->getOpcode()Lorg/jf/dexlib2/Opcode;

    move-result-object p0

    iget p0, p0, Lorg/jf/dexlib2/Opcode;->referenceType:I

    const/4 p1, 0x7

    if-eq p0, p1, :cond_1

    const/4 p0, 0x1

    return p0

    :cond_1
    return v0
.end method

.method private needsAnalyzed()Z
    .locals 1

    .line 460
    iget-object p0, p0, Lorg/jf/baksmali/Adaptors/MethodDefinition;->methodImpl:Lorg/jf/dexlib2/iface/MethodImplementation;

    invoke-interface {p0}, Lorg/jf/dexlib2/iface/MethodImplementation;->getInstructions()Ljava/lang/Iterable;

    move-result-object p0

    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/jf/dexlib2/iface/instruction/Instruction;

    .line 461
    invoke-interface {v0}, Lorg/jf/dexlib2/iface/instruction/Instruction;->getOpcode()Lorg/jf/dexlib2/Opcode;

    move-result-object v0

    invoke-virtual {v0}, Lorg/jf/dexlib2/Opcode;->odexOnly()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_1
    const/4 p0, 0x0

    return p0
.end method

.method private setLabelSequentialNumbers()V
    .locals 4

    .line 649
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 650
    new-instance v1, Ljava/util/ArrayList;

    iget-object p0, p0, Lorg/jf/baksmali/Adaptors/MethodDefinition;->labelCache:Lorg/jf/baksmali/Adaptors/MethodDefinition$LabelCache;

    invoke-virtual {p0}, Lorg/jf/baksmali/Adaptors/MethodDefinition$LabelCache;->getLabels()Ljava/util/Collection;

    move-result-object p0

    invoke-direct {v1, p0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 653
    invoke-static {v1}, Ljava/util/Collections;->sort(Ljava/util/List;)V

    .line 655
    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/jf/baksmali/Adaptors/LabelMethodItem;

    .line 656
    invoke-virtual {v1}, Lorg/jf/baksmali/Adaptors/LabelMethodItem;->getLabelPrefix()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    if-nez v2, :cond_0

    const/4 v2, 0x0

    .line 658
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    .line 660
    :cond_0
    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v3

    invoke-virtual {v1, v3}, Lorg/jf/baksmali/Adaptors/LabelMethodItem;->setLabelSequence(I)V

    .line 661
    invoke-virtual {v1}, Lorg/jf/baksmali/Adaptors/LabelMethodItem;->getLabelPrefix()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    add-int/lit8 v2, v2, 0x1

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    :cond_1
    return-void
.end method

.method private static writeAccessFlagsAndRestrictions(Lorg/jf/baksmali/formatter/BaksmaliWriter;ILjava/util/Set;)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/jf/baksmali/formatter/BaksmaliWriter;",
            "I",
            "Ljava/util/Set<",
            "Lorg/jf/dexlib2/HiddenApiRestriction;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 350
    invoke-static {p1}, Lorg/jf/dexlib2/AccessFlags;->getAccessFlagsForMethod(I)[Lorg/jf/dexlib2/AccessFlags;

    move-result-object p1

    array-length v0, p1

    const/4 v1, 0x0

    :goto_0
    const/16 v2, 0x20

    if-ge v1, v0, :cond_0

    aget-object v3, p1, v1

    .line 351
    invoke-virtual {v3}, Lorg/jf/dexlib2/AccessFlags;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p0, v3}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->write(Ljava/lang/String;)V

    .line 352
    invoke-virtual {p0, v2}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->write(I)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 354
    :cond_0
    invoke-interface {p2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_1
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lorg/jf/dexlib2/HiddenApiRestriction;

    .line 355
    invoke-virtual {p2}, Lorg/jf/dexlib2/HiddenApiRestriction;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p0, p2}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->write(Ljava/lang/String;)V

    .line 356
    invoke-virtual {p0, v2}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->write(I)V

    goto :goto_1

    :cond_1
    return-void
.end method

.method public static writeEmptyMethodTo(Lorg/jf/baksmali/formatter/BaksmaliWriter;Lorg/jf/dexlib2/iface/Method;Lorg/jf/baksmali/Adaptors/ClassDefinition;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 173
    const-string v0, ".method "

    invoke-virtual {p0, v0}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->write(Ljava/lang/String;)V

    .line 174
    invoke-interface {p1}, Lorg/jf/dexlib2/iface/Method;->getAccessFlags()I

    move-result v0

    invoke-interface {p1}, Lorg/jf/dexlib2/iface/Method;->getHiddenApiRestrictions()Ljava/util/Set;

    move-result-object v1

    invoke-static {p0, v0, v1}, Lorg/jf/baksmali/Adaptors/MethodDefinition;->writeAccessFlagsAndRestrictions(Lorg/jf/baksmali/formatter/BaksmaliWriter;ILjava/util/Set;)V

    .line 175
    invoke-interface {p1}, Lorg/jf/dexlib2/iface/Method;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->write(Ljava/lang/String;)V

    .line 176
    const-string v0, "("

    invoke-virtual {p0, v0}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->write(Ljava/lang/String;)V

    .line 177
    new-instance v0, Ljava/util/ArrayList;

    invoke-interface {p1}, Lorg/jf/dexlib2/iface/Method;->getParameters()Ljava/util/List;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 178
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/jf/dexlib2/iface/MethodParameter;

    .line 179
    invoke-interface {v2}, Lorg/jf/dexlib2/iface/MethodParameter;->getType()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->writeType(Ljava/lang/CharSequence;)V

    goto :goto_0

    .line 181
    :cond_0
    const-string v1, ")"

    invoke-virtual {p0, v1}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->write(Ljava/lang/String;)V

    .line 182
    invoke-interface {p1}, Lorg/jf/dexlib2/iface/Method;->getReturnType()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->write(Ljava/lang/String;)V

    const/16 v1, 0xa

    .line 183
    invoke-virtual {p0, v1}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->write(I)V

    const/4 v1, 0x4

    .line 185
    invoke-virtual {p0, v1}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->indent(I)V

    .line 186
    invoke-static {p2, p0, p1, v0}, Lorg/jf/baksmali/Adaptors/MethodDefinition;->writeParameters(Lorg/jf/baksmali/Adaptors/ClassDefinition;Lorg/jf/baksmali/formatter/BaksmaliWriter;Lorg/jf/dexlib2/iface/Method;Ljava/util/List;)V

    .line 188
    invoke-interface {p1}, Lorg/jf/dexlib2/iface/Method;->getAnnotations()Ljava/util/Set;

    move-result-object p1

    invoke-static {p0, p1}, Lorg/jf/baksmali/Adaptors/AnnotationFormatter;->writeTo(Lorg/jf/baksmali/formatter/BaksmaliWriter;Ljava/util/Collection;)V

    .line 190
    invoke-virtual {p0, v1}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->deindent(I)V

    .line 191
    const-string p1, ".end method\n"

    invoke-virtual {p0, p1}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->write(Ljava/lang/String;)V

    return-void
.end method

.method private writeMethodItems(Lorg/jf/baksmali/formatter/BaksmaliWriter;Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/jf/baksmali/formatter/BaksmaliWriter;",
            "Ljava/util/List<",
            "Lorg/jf/baksmali/Adaptors/MethodItem;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 246
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_0
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lorg/jf/baksmali/Adaptors/MethodItem;

    .line 247
    invoke-virtual {p2, p1}, Lorg/jf/baksmali/Adaptors/MethodItem;->writeTo(Lorg/jf/baksmali/formatter/BaksmaliWriter;)Z

    move-result p2

    if-eqz p2, :cond_0

    const/16 p2, 0xa

    .line 248
    invoke-virtual {p1, p2}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->write(I)V

    goto :goto_0

    :cond_1
    return-void
.end method

.method private writeMethodItemsAutoLineNumber(Lorg/jf/baksmali/formatter/BaksmaliWriter;Ljava/util/List;)V
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/jf/baksmali/formatter/BaksmaliWriter;",
            "Ljava/util/List<",
            "Lorg/jf/baksmali/Adaptors/MethodItem;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 256
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    const/4 v0, 0x0

    const/4 v1, 0x0

    move v2, v0

    move v3, v2

    :cond_0
    :goto_0
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_5

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lorg/jf/baksmali/Adaptors/MethodItem;

    .line 257
    instance-of v5, v4, Lorg/jf/baksmali/Adaptors/Debug/LineNumberMethodItem;

    const/16 v6, 0xa

    const/4 v7, 0x1

    if-eqz v5, :cond_2

    if-nez v2, :cond_0

    if-eqz v3, :cond_1

    .line 258
    invoke-direct {p0, v1}, Lorg/jf/baksmali/Adaptors/MethodDefinition;->isLineNumberRequired(Lorg/jf/baksmali/Adaptors/MethodItem;)Z

    move-result v5

    if-eqz v5, :cond_0

    .line 261
    :cond_1
    move-object v2, v4

    check-cast v2, Lorg/jf/baksmali/Adaptors/Debug/LineNumberMethodItem;

    .line 262
    invoke-virtual {p1}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->getLineNumber()I

    move-result v3

    invoke-virtual {v2, v3}, Lorg/jf/baksmali/Adaptors/Debug/LineNumberMethodItem;->setLineNumber(I)V

    move v2, v7

    move v3, v2

    goto :goto_1

    :cond_2
    if-nez v2, :cond_4

    .line 267
    invoke-direct {p0, v4}, Lorg/jf/baksmali/Adaptors/MethodDefinition;->isLineNumberRequired(Lorg/jf/baksmali/Adaptors/MethodItem;)Z

    move-result v1

    if-eqz v1, :cond_4

    .line 268
    new-instance v1, Lorg/jf/baksmali/Adaptors/Debug/LineNumberMethodItem;

    invoke-virtual {p1}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->getLineNumber()I

    move-result v2

    invoke-direct {v1, v2}, Lorg/jf/baksmali/Adaptors/Debug/LineNumberMethodItem;-><init>(I)V

    .line 269
    invoke-virtual {v1, p1}, Lorg/jf/baksmali/Adaptors/Debug/LineNumberMethodItem;->writeTo(Lorg/jf/baksmali/formatter/BaksmaliWriter;)Z

    move-result v1

    if-eqz v1, :cond_3

    .line 270
    invoke-virtual {p1, v6}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->write(I)V

    :cond_3
    move v3, v7

    :cond_4
    move v2, v0

    move-object v1, v4

    .line 276
    :goto_1
    invoke-virtual {v4, p1}, Lorg/jf/baksmali/Adaptors/MethodItem;->writeTo(Lorg/jf/baksmali/formatter/BaksmaliWriter;)Z

    move-result v4

    if-eqz v4, :cond_0

    .line 277
    invoke-virtual {p1, v6}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->write(I)V

    goto :goto_0

    :cond_5
    return-void
.end method

.method private static writeParameters(Lorg/jf/baksmali/Adaptors/ClassDefinition;Lorg/jf/baksmali/formatter/BaksmaliWriter;Lorg/jf/dexlib2/iface/Method;Ljava/util/List;)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/jf/baksmali/Adaptors/ClassDefinition;",
            "Lorg/jf/baksmali/formatter/BaksmaliWriter;",
            "Lorg/jf/dexlib2/iface/Method;",
            "Ljava/util/List<",
            "+",
            "Lorg/jf/dexlib2/iface/MethodParameter;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 362
    sget-object v0, Lorg/jf/dexlib2/AccessFlags;->STATIC:Lorg/jf/dexlib2/AccessFlags;

    invoke-interface {p2}, Lorg/jf/dexlib2/iface/Method;->getAccessFlags()I

    move-result p2

    invoke-virtual {v0, p2}, Lorg/jf/dexlib2/AccessFlags;->isSet(I)Z

    move-result p2

    xor-int/lit8 p2, p2, 0x1

    .line 365
    invoke-interface {p3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p3

    :goto_0
    invoke-interface {p3}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_5

    invoke-interface {p3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/jf/dexlib2/iface/MethodParameter;

    .line 366
    invoke-interface {v0}, Lorg/jf/dexlib2/iface/MethodParameter;->getType()Ljava/lang/String;

    move-result-object v1

    .line 367
    invoke-interface {v0}, Lorg/jf/dexlib2/iface/MethodParameter;->getName()Ljava/lang/String;

    move-result-object v2

    .line 368
    invoke-interface {v0}, Lorg/jf/dexlib2/iface/MethodParameter;->getAnnotations()Ljava/util/Set;

    move-result-object v0

    .line 369
    iget-object v3, p0, Lorg/jf/baksmali/Adaptors/ClassDefinition;->options:Lorg/jf/baksmali/BaksmaliOptions;

    iget-boolean v3, v3, Lorg/jf/baksmali/BaksmaliOptions;->debugInfo:Z

    if-eqz v3, :cond_0

    if-nez v2, :cond_1

    :cond_0
    invoke-interface {v0}, Ljava/util/Collection;->size()I

    move-result v3

    if-eqz v3, :cond_3

    .line 370
    :cond_1
    const-string v3, ".param p"

    invoke-virtual {p1, v3}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->write(Ljava/lang/String;)V

    .line 371
    invoke-virtual {p1, p2}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->writeSignedIntAsDec(I)V

    if-eqz v2, :cond_2

    .line 373
    iget-object v3, p0, Lorg/jf/baksmali/Adaptors/ClassDefinition;->options:Lorg/jf/baksmali/BaksmaliOptions;

    iget-boolean v3, v3, Lorg/jf/baksmali/BaksmaliOptions;->debugInfo:Z

    if-eqz v3, :cond_2

    .line 374
    const-string v3, ", "

    invoke-virtual {p1, v3}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->write(Ljava/lang/String;)V

    .line 375
    invoke-virtual {p1, v2}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->writeQuotedString(Ljava/lang/CharSequence;)V

    .line 377
    :cond_2
    const-string v2, "    # "

    invoke-virtual {p1, v2}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->write(Ljava/lang/String;)V

    .line 379
    invoke-virtual {p1, v1}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->writeType(Ljava/lang/CharSequence;)V

    .line 380
    const-string v2, "\n"

    invoke-virtual {p1, v2}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->write(Ljava/lang/String;)V

    .line 381
    invoke-interface {v0}, Ljava/util/Collection;->size()I

    move-result v2

    if-lez v2, :cond_3

    const/4 v2, 0x4

    .line 382
    invoke-virtual {p1, v2}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->indent(I)V

    .line 383
    invoke-static {p1, v0}, Lorg/jf/baksmali/Adaptors/AnnotationFormatter;->writeTo(Lorg/jf/baksmali/formatter/BaksmaliWriter;Ljava/util/Collection;)V

    .line 384
    invoke-virtual {p1, v2}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->deindent(I)V

    .line 385
    const-string v0, ".end param\n"

    invoke-virtual {p1, v0}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->write(Ljava/lang/String;)V

    :cond_3
    add-int/lit8 v0, p2, 0x1

    .line 390
    invoke-static {v1}, Lorg/jf/dexlib2/util/TypeUtils;->isWideType(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_4

    add-int/lit8 p2, p2, 0x2

    goto :goto_0

    :cond_4
    move p2, v0

    goto :goto_0

    :cond_5
    return-void
.end method


# virtual methods
.method public findPayloadOffset(ILorg/jf/dexlib2/Opcode;)I
    .locals 3

    .line 321
    :try_start_0
    iget-object v0, p0, Lorg/jf/baksmali/Adaptors/MethodDefinition;->instructionOffsetMap:Lorg/jf/dexlib2/util/InstructionOffsetMap;

    invoke-virtual {v0, p1}, Lorg/jf/dexlib2/util/InstructionOffsetMap;->getInstructionIndexAtCodeOffset(I)I

    move-result v0
    :try_end_0
    .catch Lorg/jf/dexlib2/util/InstructionOffsetMap$InvalidInstructionOffset; {:try_start_0 .. :try_end_0} :catch_0

    .line 329
    iget-object v1, p0, Lorg/jf/baksmali/Adaptors/MethodDefinition;->instructions:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/jf/dexlib2/iface/instruction/Instruction;

    .line 330
    invoke-interface {v1}, Lorg/jf/dexlib2/iface/instruction/Instruction;->getOpcode()Lorg/jf/dexlib2/Opcode;

    move-result-object v2

    if-eq v2, p2, :cond_1

    .line 332
    invoke-interface {v1}, Lorg/jf/dexlib2/iface/instruction/Instruction;->getOpcode()Lorg/jf/dexlib2/Opcode;

    move-result-object v1

    sget-object v2, Lorg/jf/dexlib2/Opcode;->NOP:Lorg/jf/dexlib2/Opcode;

    if-ne v1, v2, :cond_0

    add-int/lit8 v0, v0, 0x1

    .line 334
    iget-object v1, p0, Lorg/jf/baksmali/Adaptors/MethodDefinition;->instructions:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_0

    .line 335
    iget-object v1, p0, Lorg/jf/baksmali/Adaptors/MethodDefinition;->instructions:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/jf/dexlib2/iface/instruction/Instruction;

    .line 336
    invoke-interface {v1}, Lorg/jf/dexlib2/iface/instruction/Instruction;->getOpcode()Lorg/jf/dexlib2/Opcode;

    move-result-object v1

    if-ne v1, p2, :cond_0

    .line 337
    iget-object p0, p0, Lorg/jf/baksmali/Adaptors/MethodDefinition;->instructionOffsetMap:Lorg/jf/dexlib2/util/InstructionOffsetMap;

    invoke-virtual {p0, v0}, Lorg/jf/dexlib2/util/InstructionOffsetMap;->getInstructionCodeOffset(I)I

    move-result p0

    return p0

    .line 341
    :cond_0
    new-instance p0, Lorg/jf/baksmali/Adaptors/MethodDefinition$InvalidSwitchPayload;

    invoke-direct {p0, p1}, Lorg/jf/baksmali/Adaptors/MethodDefinition$InvalidSwitchPayload;-><init>(I)V

    throw p0

    :cond_1
    return p1

    .line 323
    :catch_0
    new-instance p0, Lorg/jf/baksmali/Adaptors/MethodDefinition$InvalidSwitchPayload;

    invoke-direct {p0, p1}, Lorg/jf/baksmali/Adaptors/MethodDefinition$InvalidSwitchPayload;-><init>(I)V

    throw p0
.end method

.method public findSwitchPayload(ILorg/jf/dexlib2/Opcode;)Lorg/jf/dexlib2/iface/instruction/Instruction;
    .locals 3

    .line 292
    :try_start_0
    iget-object v0, p0, Lorg/jf/baksmali/Adaptors/MethodDefinition;->instructionOffsetMap:Lorg/jf/dexlib2/util/InstructionOffsetMap;

    invoke-virtual {v0, p1}, Lorg/jf/dexlib2/util/InstructionOffsetMap;->getInstructionIndexAtCodeOffset(I)I

    move-result v0
    :try_end_0
    .catch Lorg/jf/dexlib2/util/InstructionOffsetMap$InvalidInstructionOffset; {:try_start_0 .. :try_end_0} :catch_0

    .line 300
    iget-object v1, p0, Lorg/jf/baksmali/Adaptors/MethodDefinition;->instructions:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/jf/dexlib2/iface/instruction/Instruction;

    .line 301
    invoke-interface {v1}, Lorg/jf/dexlib2/iface/instruction/Instruction;->getOpcode()Lorg/jf/dexlib2/Opcode;

    move-result-object v2

    if-eq v2, p2, :cond_1

    .line 303
    invoke-interface {v1}, Lorg/jf/dexlib2/iface/instruction/Instruction;->getOpcode()Lorg/jf/dexlib2/Opcode;

    move-result-object v1

    sget-object v2, Lorg/jf/dexlib2/Opcode;->NOP:Lorg/jf/dexlib2/Opcode;

    if-ne v1, v2, :cond_0

    add-int/lit8 v0, v0, 0x1

    .line 305
    iget-object v1, p0, Lorg/jf/baksmali/Adaptors/MethodDefinition;->instructions:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_0

    .line 306
    iget-object p0, p0, Lorg/jf/baksmali/Adaptors/MethodDefinition;->instructions:Ljava/util/List;

    invoke-interface {p0, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lorg/jf/dexlib2/iface/instruction/Instruction;

    .line 307
    invoke-interface {p0}, Lorg/jf/dexlib2/iface/instruction/Instruction;->getOpcode()Lorg/jf/dexlib2/Opcode;

    move-result-object v0

    if-ne v0, p2, :cond_0

    return-object p0

    .line 312
    :cond_0
    new-instance p0, Lorg/jf/baksmali/Adaptors/MethodDefinition$InvalidSwitchPayload;

    invoke-direct {p0, p1}, Lorg/jf/baksmali/Adaptors/MethodDefinition$InvalidSwitchPayload;-><init>(I)V

    throw p0

    :cond_1
    return-object v1

    .line 294
    :catch_0
    new-instance p0, Lorg/jf/baksmali/Adaptors/MethodDefinition$InvalidSwitchPayload;

    invoke-direct {p0, p1}, Lorg/jf/baksmali/Adaptors/MethodDefinition$InvalidSwitchPayload;-><init>(I)V

    throw p0
.end method

.method public getLabelCache()Lorg/jf/baksmali/Adaptors/MethodDefinition$LabelCache;
    .locals 0

    .line 398
    iget-object p0, p0, Lorg/jf/baksmali/Adaptors/MethodDefinition;->labelCache:Lorg/jf/baksmali/Adaptors/MethodDefinition$LabelCache;

    return-object p0
.end method

.method public getPackedSwitchBaseAddress(I)I
    .locals 1

    .line 402
    iget-object p0, p0, Lorg/jf/baksmali/Adaptors/MethodDefinition;->packedSwitchMap:Lorg/jf/util/SparseIntArray;

    const/4 v0, -0x1

    invoke-virtual {p0, p1, v0}, Lorg/jf/util/SparseIntArray;->get(II)I

    move-result p0

    return p0
.end method

.method public getSparseSwitchBaseAddress(I)I
    .locals 1

    .line 406
    iget-object p0, p0, Lorg/jf/baksmali/Adaptors/MethodDefinition;->sparseSwitchMap:Lorg/jf/util/SparseIntArray;

    const/4 v0, -0x1

    invoke-virtual {p0, p1, v0}, Lorg/jf/util/SparseIntArray;->get(II)I

    move-result p0

    return p0
.end method

.method public writeTo(Lorg/jf/baksmali/formatter/BaksmaliWriter;)V
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 196
    sget-object v0, Lorg/jf/dexlib2/AccessFlags;->STATIC:Lorg/jf/dexlib2/AccessFlags;

    iget-object v1, p0, Lorg/jf/baksmali/Adaptors/MethodDefinition;->method:Lorg/jf/dexlib2/iface/Method;

    invoke-interface {v1}, Lorg/jf/dexlib2/iface/Method;->getAccessFlags()I

    move-result v1

    invoke-virtual {v0, v1}, Lorg/jf/dexlib2/AccessFlags;->isSet(I)Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    .line 200
    const-string v1, ".method "

    invoke-virtual {p1, v1}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->write(Ljava/lang/String;)V

    .line 201
    iget-object v1, p0, Lorg/jf/baksmali/Adaptors/MethodDefinition;->method:Lorg/jf/dexlib2/iface/Method;

    invoke-interface {v1}, Lorg/jf/dexlib2/iface/Method;->getAccessFlags()I

    move-result v1

    iget-object v2, p0, Lorg/jf/baksmali/Adaptors/MethodDefinition;->method:Lorg/jf/dexlib2/iface/Method;

    invoke-interface {v2}, Lorg/jf/dexlib2/iface/Method;->getHiddenApiRestrictions()Ljava/util/Set;

    move-result-object v2

    invoke-static {p1, v1, v2}, Lorg/jf/baksmali/Adaptors/MethodDefinition;->writeAccessFlagsAndRestrictions(Lorg/jf/baksmali/formatter/BaksmaliWriter;ILjava/util/Set;)V

    .line 202
    iget-object v1, p0, Lorg/jf/baksmali/Adaptors/MethodDefinition;->method:Lorg/jf/dexlib2/iface/Method;

    invoke-interface {v1}, Lorg/jf/dexlib2/iface/Method;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->writeSimpleName(Ljava/lang/CharSequence;)V

    .line 203
    const-string v1, "("

    invoke-virtual {p1, v1}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->write(Ljava/lang/String;)V

    .line 204
    iget-object v1, p0, Lorg/jf/baksmali/Adaptors/MethodDefinition;->methodParameters:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/jf/dexlib2/iface/MethodParameter;

    .line 205
    invoke-interface {v2}, Lorg/jf/dexlib2/iface/MethodParameter;->getType()Ljava/lang/String;

    move-result-object v2

    .line 206
    invoke-virtual {p1, v2}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->writeType(Ljava/lang/CharSequence;)V

    add-int/lit8 v3, v0, 0x1

    .line 208
    invoke-static {v2}, Lorg/jf/dexlib2/util/TypeUtils;->isWideType(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_0

    add-int/lit8 v0, v0, 0x2

    goto :goto_0

    :cond_0
    move v0, v3

    goto :goto_0

    .line 212
    :cond_1
    const-string v1, ")"

    invoke-virtual {p1, v1}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->write(Ljava/lang/String;)V

    .line 213
    iget-object v1, p0, Lorg/jf/baksmali/Adaptors/MethodDefinition;->method:Lorg/jf/dexlib2/iface/Method;

    invoke-interface {v1}, Lorg/jf/dexlib2/iface/Method;->getReturnType()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->writeType(Ljava/lang/CharSequence;)V

    const/16 v1, 0xa

    .line 214
    invoke-virtual {p1, v1}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->write(I)V

    const/4 v2, 0x4

    .line 216
    invoke-virtual {p1, v2}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->indent(I)V

    .line 217
    iget-object v3, p0, Lorg/jf/baksmali/Adaptors/MethodDefinition;->classDef:Lorg/jf/baksmali/Adaptors/ClassDefinition;

    iget-object v3, v3, Lorg/jf/baksmali/Adaptors/ClassDefinition;->options:Lorg/jf/baksmali/BaksmaliOptions;

    iget-boolean v3, v3, Lorg/jf/baksmali/BaksmaliOptions;->localsDirective:Z

    if-eqz v3, :cond_2

    .line 218
    const-string v3, ".locals "

    invoke-virtual {p1, v3}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->write(Ljava/lang/String;)V

    .line 219
    iget-object v3, p0, Lorg/jf/baksmali/Adaptors/MethodDefinition;->methodImpl:Lorg/jf/dexlib2/iface/MethodImplementation;

    invoke-interface {v3}, Lorg/jf/dexlib2/iface/MethodImplementation;->getRegisterCount()I

    move-result v3

    sub-int/2addr v3, v0

    invoke-virtual {p1, v3}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->writeSignedIntAsDec(I)V

    goto :goto_1

    .line 221
    :cond_2
    const-string v3, ".registers "

    invoke-virtual {p1, v3}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->write(Ljava/lang/String;)V

    .line 222
    iget-object v3, p0, Lorg/jf/baksmali/Adaptors/MethodDefinition;->methodImpl:Lorg/jf/dexlib2/iface/MethodImplementation;

    invoke-interface {v3}, Lorg/jf/dexlib2/iface/MethodImplementation;->getRegisterCount()I

    move-result v3

    invoke-virtual {p1, v3}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->writeSignedIntAsDec(I)V

    .line 224
    :goto_1
    invoke-virtual {p1, v1}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->write(I)V

    .line 225
    iget-object v3, p0, Lorg/jf/baksmali/Adaptors/MethodDefinition;->classDef:Lorg/jf/baksmali/Adaptors/ClassDefinition;

    iget-object v4, p0, Lorg/jf/baksmali/Adaptors/MethodDefinition;->method:Lorg/jf/dexlib2/iface/Method;

    iget-object v5, p0, Lorg/jf/baksmali/Adaptors/MethodDefinition;->methodParameters:Ljava/util/List;

    invoke-static {v3, p1, v4, v5}, Lorg/jf/baksmali/Adaptors/MethodDefinition;->writeParameters(Lorg/jf/baksmali/Adaptors/ClassDefinition;Lorg/jf/baksmali/formatter/BaksmaliWriter;Lorg/jf/dexlib2/iface/Method;Ljava/util/List;)V

    .line 227
    iget-object v3, p0, Lorg/jf/baksmali/Adaptors/MethodDefinition;->registerFormatter:Lorg/jf/baksmali/Adaptors/RegisterFormatter;

    if-nez v3, :cond_3

    .line 228
    new-instance v3, Lorg/jf/baksmali/Adaptors/RegisterFormatter;

    iget-object v4, p0, Lorg/jf/baksmali/Adaptors/MethodDefinition;->classDef:Lorg/jf/baksmali/Adaptors/ClassDefinition;

    iget-object v4, v4, Lorg/jf/baksmali/Adaptors/ClassDefinition;->options:Lorg/jf/baksmali/BaksmaliOptions;

    iget-object v5, p0, Lorg/jf/baksmali/Adaptors/MethodDefinition;->methodImpl:Lorg/jf/dexlib2/iface/MethodImplementation;

    invoke-interface {v5}, Lorg/jf/dexlib2/iface/MethodImplementation;->getRegisterCount()I

    move-result v5

    invoke-direct {v3, v4, v5, v0}, Lorg/jf/baksmali/Adaptors/RegisterFormatter;-><init>(Lorg/jf/baksmali/BaksmaliOptions;II)V

    iput-object v3, p0, Lorg/jf/baksmali/Adaptors/MethodDefinition;->registerFormatter:Lorg/jf/baksmali/Adaptors/RegisterFormatter;

    .line 232
    :cond_3
    iget-object v0, p0, Lorg/jf/baksmali/Adaptors/MethodDefinition;->method:Lorg/jf/dexlib2/iface/Method;

    invoke-interface {v0}, Lorg/jf/dexlib2/iface/Method;->getAnnotations()Ljava/util/Set;

    move-result-object v0

    invoke-static {p1, v0}, Lorg/jf/baksmali/Adaptors/AnnotationFormatter;->writeTo(Lorg/jf/baksmali/formatter/BaksmaliWriter;Ljava/util/Collection;)V

    .line 234
    invoke-virtual {p1, v1}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->write(I)V

    .line 236
    invoke-direct {p0}, Lorg/jf/baksmali/Adaptors/MethodDefinition;->getMethodItems()Ljava/util/List;

    move-result-object v0

    .line 237
    iget-object v1, p0, Lorg/jf/baksmali/Adaptors/MethodDefinition;->classDef:Lorg/jf/baksmali/Adaptors/ClassDefinition;

    iget-object v1, v1, Lorg/jf/baksmali/Adaptors/ClassDefinition;->options:Lorg/jf/baksmali/BaksmaliOptions;

    iget-boolean v1, v1, Lorg/jf/baksmali/BaksmaliOptions;->autoLineNumbers:Z

    if-eqz v1, :cond_4

    .line 238
    invoke-direct {p0, p1, v0}, Lorg/jf/baksmali/Adaptors/MethodDefinition;->writeMethodItemsAutoLineNumber(Lorg/jf/baksmali/formatter/BaksmaliWriter;Ljava/util/List;)V

    goto :goto_2

    .line 240
    :cond_4
    invoke-direct {p0, p1, v0}, Lorg/jf/baksmali/Adaptors/MethodDefinition;->writeMethodItems(Lorg/jf/baksmali/formatter/BaksmaliWriter;Ljava/util/List;)V

    .line 242
    :goto_2
    invoke-virtual {p1, v2}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->deindent(I)V

    .line 243
    const-string p0, ".end method\n"

    invoke-virtual {p1, p0}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->write(Ljava/lang/String;)V

    return-void
.end method
