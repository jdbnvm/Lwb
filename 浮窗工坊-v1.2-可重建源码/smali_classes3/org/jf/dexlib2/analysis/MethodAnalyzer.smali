.class public Lorg/jf/dexlib2/analysis/MethodAnalyzer;
.super Ljava/lang/Object;
.source "MethodAnalyzer.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/jf/dexlib2/analysis/MethodAnalyzer$ReparentedMethodReference;
    }
.end annotation


# static fields
.field static final synthetic $assertionsDisabled:Z

.field private static final BooleanCategories:Ljava/util/BitSet;

.field private static final Primitive32BitCategories:Ljava/util/BitSet;

.field private static final ReferenceOrUninitCategories:Ljava/util/BitSet;

.field private static final WideHighCategories:Ljava/util/BitSet;

.field private static final WideLowCategories:Ljava/util/BitSet;


# instance fields
.field private analysisException:Lorg/jf/dexlib2/analysis/AnalysisException;

.field private final analyzedInstructions:Lorg/jf/util/SparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/jf/util/SparseArray<",
            "Lorg/jf/dexlib2/analysis/AnalyzedInstruction;",
            ">;"
        }
    .end annotation
.end field

.field private final analyzedState:Ljava/util/BitSet;

.field private final classPath:Lorg/jf/dexlib2/analysis/ClassPath;

.field private final inlineResolver:Lorg/jf/dexlib2/analysis/InlineMethodResolver;

.field private final method:Lorg/jf/dexlib2/iface/Method;

.field private final methodImpl:Lorg/jf/dexlib2/iface/MethodImplementation;

.field private final normalizeVirtualMethods:Z

.field private final paramRegisterCount:I

.field private final startOfMethod:Lorg/jf/dexlib2/analysis/AnalyzedInstruction;


# direct methods
.method static constructor <clinit>()V
    .locals 4

    const/16 v0, 0xa

    .line 1063
    new-array v0, v0, [I

    fill-array-data v0, :array_0

    invoke-static {v0}, Lorg/jf/util/BitSetUtils;->bitSetOfIndexes([I)Ljava/util/BitSet;

    move-result-object v0

    sput-object v0, Lorg/jf/dexlib2/analysis/MethodAnalyzer;->Primitive32BitCategories:Ljava/util/BitSet;

    const/16 v0, 0xc

    const/16 v1, 0xe

    .line 1075
    filled-new-array {v0, v1}, [I

    move-result-object v0

    invoke-static {v0}, Lorg/jf/util/BitSetUtils;->bitSetOfIndexes([I)Ljava/util/BitSet;

    move-result-object v0

    sput-object v0, Lorg/jf/dexlib2/analysis/MethodAnalyzer;->WideLowCategories:Ljava/util/BitSet;

    const/16 v0, 0xd

    const/16 v1, 0xf

    .line 1079
    filled-new-array {v0, v1}, [I

    move-result-object v0

    invoke-static {v0}, Lorg/jf/util/BitSetUtils;->bitSetOfIndexes([I)Ljava/util/BitSet;

    move-result-object v0

    sput-object v0, Lorg/jf/dexlib2/analysis/MethodAnalyzer;->WideHighCategories:Ljava/util/BitSet;

    const/16 v0, 0x11

    const/16 v1, 0x12

    const/4 v2, 0x2

    const/16 v3, 0x10

    .line 1083
    filled-new-array {v2, v3, v0, v1}, [I

    move-result-object v0

    invoke-static {v0}, Lorg/jf/util/BitSetUtils;->bitSetOfIndexes([I)Ljava/util/BitSet;

    move-result-object v0

    sput-object v0, Lorg/jf/dexlib2/analysis/MethodAnalyzer;->ReferenceOrUninitCategories:Ljava/util/BitSet;

    const/4 v0, 0x3

    const/4 v1, 0x4

    .line 1089
    filled-new-array {v2, v0, v1}, [I

    move-result-object v0

    invoke-static {v0}, Lorg/jf/util/BitSetUtils;->bitSetOfIndexes([I)Ljava/util/BitSet;

    move-result-object v0

    sput-object v0, Lorg/jf/dexlib2/analysis/MethodAnalyzer;->BooleanCategories:Ljava/util/BitSet;

    return-void

    nop

    :array_0
    .array-data 4
        0x2
        0x3
        0x4
        0x5
        0x6
        0x7
        0x8
        0x9
        0xa
        0xb
    .end array-data
.end method

.method public constructor <init>(Lorg/jf/dexlib2/analysis/ClassPath;Lorg/jf/dexlib2/iface/Method;Lorg/jf/dexlib2/analysis/InlineMethodResolver;Z)V
    .locals 7

    .line 103
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 86
    new-instance v0, Lorg/jf/util/SparseArray;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lorg/jf/util/SparseArray;-><init>(I)V

    iput-object v0, p0, Lorg/jf/dexlib2/analysis/MethodAnalyzer;->analyzedInstructions:Lorg/jf/util/SparseArray;

    const/4 v1, 0x0

    .line 94
    iput-object v1, p0, Lorg/jf/dexlib2/analysis/MethodAnalyzer;->analysisException:Lorg/jf/dexlib2/analysis/AnalysisException;

    .line 104
    iput-object p1, p0, Lorg/jf/dexlib2/analysis/MethodAnalyzer;->classPath:Lorg/jf/dexlib2/analysis/ClassPath;

    .line 105
    iput-object p3, p0, Lorg/jf/dexlib2/analysis/MethodAnalyzer;->inlineResolver:Lorg/jf/dexlib2/analysis/InlineMethodResolver;

    .line 106
    iput-boolean p4, p0, Lorg/jf/dexlib2/analysis/MethodAnalyzer;->normalizeVirtualMethods:Z

    .line 108
    iput-object p2, p0, Lorg/jf/dexlib2/analysis/MethodAnalyzer;->method:Lorg/jf/dexlib2/iface/Method;

    .line 110
    invoke-interface {p2}, Lorg/jf/dexlib2/iface/Method;->getImplementation()Lorg/jf/dexlib2/iface/MethodImplementation;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 115
    iput-object p1, p0, Lorg/jf/dexlib2/analysis/MethodAnalyzer;->methodImpl:Lorg/jf/dexlib2/iface/MethodImplementation;

    .line 119
    new-instance v1, Lorg/jf/dexlib2/analysis/MethodAnalyzer$1;

    new-instance v4, Lorg/jf/dexlib2/immutable/instruction/ImmutableInstruction10x;

    sget-object p3, Lorg/jf/dexlib2/Opcode;->NOP:Lorg/jf/dexlib2/Opcode;

    invoke-direct {v4, p3}, Lorg/jf/dexlib2/immutable/instruction/ImmutableInstruction10x;-><init>(Lorg/jf/dexlib2/Opcode;)V

    const/4 v5, -0x1

    invoke-interface {p1}, Lorg/jf/dexlib2/iface/MethodImplementation;->getRegisterCount()I

    move-result v6

    move-object v3, p0

    move-object v2, p0

    invoke-direct/range {v1 .. v6}, Lorg/jf/dexlib2/analysis/MethodAnalyzer$1;-><init>(Lorg/jf/dexlib2/analysis/MethodAnalyzer;Lorg/jf/dexlib2/analysis/MethodAnalyzer;Lorg/jf/dexlib2/iface/instruction/Instruction;II)V

    iput-object v1, v2, Lorg/jf/dexlib2/analysis/MethodAnalyzer;->startOfMethod:Lorg/jf/dexlib2/analysis/AnalyzedInstruction;

    .line 130
    invoke-direct {v2}, Lorg/jf/dexlib2/analysis/MethodAnalyzer;->buildInstructionList()V

    .line 132
    new-instance p0, Ljava/util/BitSet;

    invoke-virtual {v0}, Lorg/jf/util/SparseArray;->size()I

    move-result p1

    invoke-direct {p0, p1}, Ljava/util/BitSet;-><init>(I)V

    iput-object p0, v2, Lorg/jf/dexlib2/analysis/MethodAnalyzer;->analyzedState:Ljava/util/BitSet;

    .line 133
    invoke-static {p2}, Lorg/jf/dexlib2/util/MethodUtil;->getParameterRegisterCount(Lorg/jf/dexlib2/iface/Method;)I

    move-result p0

    iput p0, v2, Lorg/jf/dexlib2/analysis/MethodAnalyzer;->paramRegisterCount:I

    .line 134
    invoke-direct {v2}, Lorg/jf/dexlib2/analysis/MethodAnalyzer;->analyze()V

    return-void

    .line 112
    :cond_0
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "The method has no implementation"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private addPredecessorSuccessor(Lorg/jf/dexlib2/analysis/AnalyzedInstruction;Lorg/jf/dexlib2/analysis/AnalyzedInstruction;[[Lorg/jf/dexlib2/analysis/AnalyzedInstruction;Ljava/util/BitSet;)V
    .locals 6

    const/4 v5, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    .line 557
    invoke-direct/range {v0 .. v5}, Lorg/jf/dexlib2/analysis/MethodAnalyzer;->addPredecessorSuccessor(Lorg/jf/dexlib2/analysis/AnalyzedInstruction;Lorg/jf/dexlib2/analysis/AnalyzedInstruction;[[Lorg/jf/dexlib2/analysis/AnalyzedInstruction;Ljava/util/BitSet;Z)V

    return-void
.end method

.method private addPredecessorSuccessor(Lorg/jf/dexlib2/analysis/AnalyzedInstruction;Lorg/jf/dexlib2/analysis/AnalyzedInstruction;[[Lorg/jf/dexlib2/analysis/AnalyzedInstruction;Ljava/util/BitSet;Z)V
    .locals 7

    const/4 v0, 0x0

    if-nez p5, :cond_0

    .line 565
    iget-object p5, p2, Lorg/jf/dexlib2/analysis/AnalyzedInstruction;->instruction:Lorg/jf/dexlib2/iface/instruction/Instruction;

    invoke-interface {p5}, Lorg/jf/dexlib2/iface/instruction/Instruction;->getOpcode()Lorg/jf/dexlib2/Opcode;

    move-result-object p5

    sget-object v1, Lorg/jf/dexlib2/Opcode;->MOVE_EXCEPTION:Lorg/jf/dexlib2/Opcode;

    if-ne p5, v1, :cond_0

    .line 566
    new-instance p3, Lorg/jf/dexlib2/analysis/AnalysisException;

    new-instance p4, Ljava/lang/StringBuilder;

    const-string p5, "Execution can pass from the "

    invoke-direct {p4, p5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p5, p1, Lorg/jf/dexlib2/analysis/AnalyzedInstruction;->instruction:Lorg/jf/dexlib2/iface/instruction/Instruction;

    invoke-interface {p5}, Lorg/jf/dexlib2/iface/instruction/Instruction;->getOpcode()Lorg/jf/dexlib2/Opcode;

    move-result-object p5

    iget-object p5, p5, Lorg/jf/dexlib2/Opcode;->name:Ljava/lang/String;

    invoke-virtual {p4, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p4

    const-string p5, " instruction at code address 0x"

    invoke-virtual {p4, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p4

    .line 567
    invoke-virtual {p0, p1}, Lorg/jf/dexlib2/analysis/MethodAnalyzer;->getInstructionAddress(Lorg/jf/dexlib2/analysis/AnalyzedInstruction;)I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p4, " to the move-exception instruction at address 0x"

    invoke-virtual {p1, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    .line 569
    invoke-virtual {p0, p2}, Lorg/jf/dexlib2/analysis/MethodAnalyzer;->getInstructionAddress(Lorg/jf/dexlib2/analysis/AnalyzedInstruction;)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    new-array p1, v0, [Ljava/lang/Object;

    invoke-direct {p3, p0, p1}, Lorg/jf/dexlib2/analysis/AnalysisException;-><init>(Ljava/lang/String;[Ljava/lang/Object;)V

    throw p3

    .line 572
    :cond_0
    invoke-virtual {p2, p1}, Lorg/jf/dexlib2/analysis/AnalyzedInstruction;->addPredecessor(Lorg/jf/dexlib2/analysis/AnalyzedInstruction;)Z

    move-result p5

    if-eqz p5, :cond_1

    .line 576
    invoke-virtual {p1, p2}, Lorg/jf/dexlib2/analysis/AnalyzedInstruction;->addSuccessor(Lorg/jf/dexlib2/analysis/AnalyzedInstruction;)V

    .line 577
    invoke-virtual {p2}, Lorg/jf/dexlib2/analysis/AnalyzedInstruction;->getInstructionIndex()I

    move-result p5

    invoke-virtual {p4, p5}, Ljava/util/BitSet;->set(I)V

    .line 585
    iget p2, p2, Lorg/jf/dexlib2/analysis/AnalyzedInstruction;->instructionIndex:I

    aget-object p2, p3, p2

    if-eqz p2, :cond_1

    .line 591
    array-length p5, p2

    :goto_0
    if-ge v0, p5, :cond_1

    aget-object v3, p2, v0

    const/4 v6, 0x1

    move-object v1, p0

    move-object v2, p1

    move-object v4, p3

    move-object v5, p4

    .line 592
    invoke-direct/range {v1 .. v6}, Lorg/jf/dexlib2/analysis/MethodAnalyzer;->addPredecessorSuccessor(Lorg/jf/dexlib2/analysis/AnalyzedInstruction;Lorg/jf/dexlib2/analysis/AnalyzedInstruction;[[Lorg/jf/dexlib2/analysis/AnalyzedInstruction;Ljava/util/BitSet;Z)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method private analyze()V
    .locals 10

    .line 143
    iget-object v0, p0, Lorg/jf/dexlib2/analysis/MethodAnalyzer;->method:Lorg/jf/dexlib2/iface/Method;

    .line 144
    iget-object v1, p0, Lorg/jf/dexlib2/analysis/MethodAnalyzer;->methodImpl:Lorg/jf/dexlib2/iface/MethodImplementation;

    .line 146
    invoke-interface {v1}, Lorg/jf/dexlib2/iface/MethodImplementation;->getRegisterCount()I

    move-result v1

    .line 147
    iget v2, p0, Lorg/jf/dexlib2/analysis/MethodAnalyzer;->paramRegisterCount:I

    sub-int/2addr v1, v2

    .line 153
    invoke-static {v0}, Lorg/jf/dexlib2/util/MethodUtil;->isStatic(Lorg/jf/dexlib2/iface/Method;)Z

    move-result v2

    if-nez v2, :cond_1

    .line 157
    invoke-static {v0}, Lorg/jf/dexlib2/util/MethodUtil;->isConstructor(Lorg/jf/dexlib2/iface/reference/MethodReference;)Z

    move-result v2

    .line 162
    iget-object v3, p0, Lorg/jf/dexlib2/analysis/MethodAnalyzer;->startOfMethod:Lorg/jf/dexlib2/analysis/AnalyzedInstruction;

    if-eqz v2, :cond_0

    .line 158
    iget-object v2, p0, Lorg/jf/dexlib2/analysis/MethodAnalyzer;->classPath:Lorg/jf/dexlib2/analysis/ClassPath;

    .line 160
    invoke-interface {v0}, Lorg/jf/dexlib2/iface/Method;->getDefiningClass()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Lorg/jf/dexlib2/analysis/ClassPath;->getClass(Ljava/lang/CharSequence;)Lorg/jf/dexlib2/analysis/TypeProto;

    move-result-object v2

    const/16 v4, 0x11

    .line 159
    invoke-static {v4, v2}, Lorg/jf/dexlib2/analysis/RegisterType;->getRegisterType(BLorg/jf/dexlib2/analysis/TypeProto;)Lorg/jf/dexlib2/analysis/RegisterType;

    move-result-object v2

    .line 158
    invoke-direct {p0, v3, v1, v2}, Lorg/jf/dexlib2/analysis/MethodAnalyzer;->setPostRegisterTypeAndPropagateChanges(Lorg/jf/dexlib2/analysis/AnalyzedInstruction;ILorg/jf/dexlib2/analysis/RegisterType;)V

    goto :goto_0

    .line 162
    :cond_0
    iget-object v2, p0, Lorg/jf/dexlib2/analysis/MethodAnalyzer;->classPath:Lorg/jf/dexlib2/analysis/ClassPath;

    .line 164
    invoke-interface {v0}, Lorg/jf/dexlib2/iface/Method;->getDefiningClass()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Lorg/jf/dexlib2/analysis/ClassPath;->getClass(Ljava/lang/CharSequence;)Lorg/jf/dexlib2/analysis/TypeProto;

    move-result-object v2

    const/16 v4, 0x12

    .line 163
    invoke-static {v4, v2}, Lorg/jf/dexlib2/analysis/RegisterType;->getRegisterType(BLorg/jf/dexlib2/analysis/TypeProto;)Lorg/jf/dexlib2/analysis/RegisterType;

    move-result-object v2

    .line 162
    invoke-direct {p0, v3, v1, v2}, Lorg/jf/dexlib2/analysis/MethodAnalyzer;->setPostRegisterTypeAndPropagateChanges(Lorg/jf/dexlib2/analysis/AnalyzedInstruction;ILorg/jf/dexlib2/analysis/RegisterType;)V

    :goto_0
    add-int/lit8 v2, v1, 0x1

    .line 167
    invoke-direct {p0, v2}, Lorg/jf/dexlib2/analysis/MethodAnalyzer;->propagateParameterTypes(I)V

    goto :goto_1

    .line 169
    :cond_1
    invoke-direct {p0, v1}, Lorg/jf/dexlib2/analysis/MethodAnalyzer;->propagateParameterTypes(I)V

    :goto_1
    const/4 v2, 0x0

    const/4 v3, 0x1

    .line 172
    invoke-static {v3, v2}, Lorg/jf/dexlib2/analysis/RegisterType;->getRegisterType(BLorg/jf/dexlib2/analysis/TypeProto;)Lorg/jf/dexlib2/analysis/RegisterType;

    move-result-object v2

    const/4 v4, 0x0

    move v5, v4

    :goto_2
    if-ge v5, v1, :cond_2

    .line 174
    iget-object v6, p0, Lorg/jf/dexlib2/analysis/MethodAnalyzer;->startOfMethod:Lorg/jf/dexlib2/analysis/AnalyzedInstruction;

    invoke-direct {p0, v6, v5, v2}, Lorg/jf/dexlib2/analysis/MethodAnalyzer;->setPostRegisterTypeAndPropagateChanges(Lorg/jf/dexlib2/analysis/AnalyzedInstruction;ILorg/jf/dexlib2/analysis/RegisterType;)V

    add-int/lit8 v5, v5, 0x1

    goto :goto_2

    .line 177
    :cond_2
    new-instance v1, Ljava/util/BitSet;

    iget-object v2, p0, Lorg/jf/dexlib2/analysis/MethodAnalyzer;->analyzedInstructions:Lorg/jf/util/SparseArray;

    invoke-virtual {v2}, Lorg/jf/util/SparseArray;->size()I

    move-result v2

    invoke-direct {v1, v2}, Ljava/util/BitSet;-><init>(I)V

    .line 180
    iget-object v2, p0, Lorg/jf/dexlib2/analysis/MethodAnalyzer;->startOfMethod:Lorg/jf/dexlib2/analysis/AnalyzedInstruction;

    iget-object v2, v2, Lorg/jf/dexlib2/analysis/AnalyzedInstruction;->successors:Ljava/util/LinkedList;

    invoke-virtual {v2}, Ljava/util/LinkedList;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_3
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_3

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lorg/jf/dexlib2/analysis/AnalyzedInstruction;

    .line 181
    iget v5, v5, Lorg/jf/dexlib2/analysis/AnalyzedInstruction;->instructionIndex:I

    invoke-virtual {v1, v5}, Ljava/util/BitSet;->set(I)V

    goto :goto_3

    .line 184
    :cond_3
    new-instance v2, Ljava/util/BitSet;

    iget-object v5, p0, Lorg/jf/dexlib2/analysis/MethodAnalyzer;->analyzedInstructions:Lorg/jf/util/SparseArray;

    invoke-virtual {v5}, Lorg/jf/util/SparseArray;->size()I

    move-result v5

    invoke-direct {v2, v5}, Ljava/util/BitSet;-><init>(I)V

    :cond_4
    move v5, v4

    .line 189
    :cond_5
    invoke-virtual {v1}, Ljava/util/BitSet;->isEmpty()Z

    move-result v6

    if-nez v6, :cond_b

    .line 190
    invoke-virtual {v1, v4}, Ljava/util/BitSet;->nextSetBit(I)I

    move-result v6

    :goto_4
    if-ltz v6, :cond_a

    .line 191
    invoke-virtual {v1, v6}, Ljava/util/BitSet;->clear(I)V

    .line 192
    iget-object v7, p0, Lorg/jf/dexlib2/analysis/MethodAnalyzer;->analyzedState:Ljava/util/BitSet;

    invoke-virtual {v7, v6}, Ljava/util/BitSet;->get(I)Z

    move-result v7

    if-nez v7, :cond_9

    .line 195
    iget-object v7, p0, Lorg/jf/dexlib2/analysis/MethodAnalyzer;->analyzedInstructions:Lorg/jf/util/SparseArray;

    invoke-virtual {v7, v6}, Lorg/jf/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lorg/jf/dexlib2/analysis/AnalyzedInstruction;

    .line 197
    :try_start_0
    iget-object v8, v7, Lorg/jf/dexlib2/analysis/AnalyzedInstruction;->originalInstruction:Lorg/jf/dexlib2/iface/instruction/Instruction;

    invoke-interface {v8}, Lorg/jf/dexlib2/iface/instruction/Instruction;->getOpcode()Lorg/jf/dexlib2/Opcode;

    move-result-object v8

    invoke-virtual {v8}, Lorg/jf/dexlib2/Opcode;->odexOnly()Z

    move-result v8

    if-eqz v8, :cond_6

    .line 201
    invoke-virtual {v7}, Lorg/jf/dexlib2/analysis/AnalyzedInstruction;->restoreOdexedInstruction()V

    .line 204
    :cond_6
    invoke-direct {p0, v7}, Lorg/jf/dexlib2/analysis/MethodAnalyzer;->analyzeInstruction(Lorg/jf/dexlib2/analysis/AnalyzedInstruction;)Z

    move-result v8

    if-nez v8, :cond_7

    .line 205
    invoke-virtual {v2, v6}, Ljava/util/BitSet;->set(I)V
    :try_end_0
    .catch Lorg/jf/dexlib2/analysis/AnalysisException; {:try_start_0 .. :try_end_0} :catch_1

    goto :goto_6

    .line 209
    :cond_7
    :try_start_1
    invoke-virtual {v2, v6}, Ljava/util/BitSet;->clear(I)V
    :try_end_1
    .catch Lorg/jf/dexlib2/analysis/AnalysisException; {:try_start_1 .. :try_end_1} :catch_0

    .line 221
    iget-object v5, p0, Lorg/jf/dexlib2/analysis/MethodAnalyzer;->analyzedState:Ljava/util/BitSet;

    invoke-virtual {v7}, Lorg/jf/dexlib2/analysis/AnalyzedInstruction;->getInstructionIndex()I

    move-result v8

    invoke-virtual {v5, v8}, Ljava/util/BitSet;->set(I)V

    .line 223
    iget-object v5, v7, Lorg/jf/dexlib2/analysis/AnalyzedInstruction;->successors:Ljava/util/LinkedList;

    invoke-virtual {v5}, Ljava/util/LinkedList;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_5
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_8

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lorg/jf/dexlib2/analysis/AnalyzedInstruction;

    .line 224
    invoke-virtual {v7}, Lorg/jf/dexlib2/analysis/AnalyzedInstruction;->getInstructionIndex()I

    move-result v7

    invoke-virtual {v1, v7}, Ljava/util/BitSet;->set(I)V

    goto :goto_5

    :cond_8
    move v5, v3

    :cond_9
    :goto_6
    add-int/lit8 v6, v6, 0x1

    .line 190
    invoke-virtual {v1, v6}, Ljava/util/BitSet;->nextSetBit(I)I

    move-result v6

    goto :goto_4

    :catch_0
    move-exception v6

    move v5, v3

    goto :goto_7

    :catch_1
    move-exception v6

    .line 212
    :goto_7
    iput-object v6, p0, Lorg/jf/dexlib2/analysis/MethodAnalyzer;->analysisException:Lorg/jf/dexlib2/analysis/AnalysisException;

    .line 213
    invoke-virtual {p0, v7}, Lorg/jf/dexlib2/analysis/MethodAnalyzer;->getInstructionAddress(Lorg/jf/dexlib2/analysis/AnalyzedInstruction;)I

    move-result v8

    .line 214
    iput v8, v6, Lorg/jf/dexlib2/analysis/AnalysisException;->codeAddress:I

    .line 215
    iget-object v7, v7, Lorg/jf/dexlib2/analysis/AnalyzedInstruction;->instruction:Lorg/jf/dexlib2/iface/instruction/Instruction;

    invoke-interface {v7}, Lorg/jf/dexlib2/iface/instruction/Instruction;->getOpcode()Lorg/jf/dexlib2/Opcode;

    move-result-object v7

    iget-object v7, v7, Lorg/jf/dexlib2/Opcode;->name:Ljava/lang/String;

    filled-new-array {v7}, [Ljava/lang/Object;

    move-result-object v7

    const-string v9, "opcode: %s"

    invoke-static {v9, v7}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Lorg/jf/dexlib2/analysis/AnalysisException;->addContext(Ljava/lang/String;)V

    .line 216
    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    filled-new-array {v7}, [Ljava/lang/Object;

    move-result-object v7

    const-string v8, "code address: %d"

    invoke-static {v8, v7}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Lorg/jf/dexlib2/analysis/AnalysisException;->addContext(Ljava/lang/String;)V

    .line 217
    const-string v7, "method: %s"

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v8

    invoke-static {v7, v8}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Lorg/jf/dexlib2/analysis/AnalysisException;->addContext(Ljava/lang/String;)V

    .line 227
    :cond_a
    iget-object v6, p0, Lorg/jf/dexlib2/analysis/MethodAnalyzer;->analysisException:Lorg/jf/dexlib2/analysis/AnalysisException;

    if-eqz v6, :cond_5

    :cond_b
    if-nez v5, :cond_e

    move v0, v4

    .line 247
    :goto_8
    iget-object v1, p0, Lorg/jf/dexlib2/analysis/MethodAnalyzer;->analyzedInstructions:Lorg/jf/util/SparseArray;

    invoke-virtual {v1}, Lorg/jf/util/SparseArray;->size()I

    move-result v1

    if-ge v0, v1, :cond_d

    .line 248
    iget-object v1, p0, Lorg/jf/dexlib2/analysis/MethodAnalyzer;->analyzedInstructions:Lorg/jf/util/SparseArray;

    invoke-virtual {v1, v0}, Lorg/jf/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/jf/dexlib2/analysis/AnalyzedInstruction;

    .line 250
    invoke-virtual {v1}, Lorg/jf/dexlib2/analysis/AnalyzedInstruction;->getInstruction()Lorg/jf/dexlib2/iface/instruction/Instruction;

    move-result-object v2

    .line 252
    invoke-interface {v2}, Lorg/jf/dexlib2/iface/instruction/Instruction;->getOpcode()Lorg/jf/dexlib2/Opcode;

    move-result-object v3

    invoke-virtual {v3}, Lorg/jf/dexlib2/Opcode;->odexOnly()Z

    move-result v3

    if-eqz v3, :cond_c

    .line 254
    sget-object v3, Lorg/jf/dexlib2/analysis/MethodAnalyzer$3;->$SwitchMap$org$jf$dexlib2$Format:[I

    invoke-interface {v2}, Lorg/jf/dexlib2/iface/instruction/Instruction;->getOpcode()Lorg/jf/dexlib2/Opcode;

    move-result-object v5

    iget-object v5, v5, Lorg/jf/dexlib2/Opcode;->format:Lorg/jf/dexlib2/Format;

    invoke-virtual {v5}, Lorg/jf/dexlib2/Format;->ordinal()I

    move-result v5

    aget v3, v3, v5

    packed-switch v3, :pswitch_data_0

    goto :goto_a

    .line 277
    :pswitch_0
    move-object v3, v2

    check-cast v3, Lorg/jf/dexlib2/iface/instruction/RegisterRangeInstruction;

    invoke-interface {v3}, Lorg/jf/dexlib2/iface/instruction/RegisterRangeInstruction;->getStartRegister()I

    move-result v3

    goto :goto_9

    .line 273
    :pswitch_1
    move-object v3, v2

    check-cast v3, Lorg/jf/dexlib2/iface/instruction/FiveRegisterInstruction;

    invoke-interface {v3}, Lorg/jf/dexlib2/iface/instruction/FiveRegisterInstruction;->getRegisterC()I

    move-result v3

    goto :goto_9

    .line 269
    :pswitch_2
    move-object v3, v2

    check-cast v3, Lorg/jf/dexlib2/iface/instruction/formats/Instruction22cs;

    invoke-interface {v3}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction22cs;->getRegisterB()I

    move-result v3

    .line 283
    :goto_9
    new-instance v5, Lorg/jf/dexlib2/analysis/UnresolvedOdexInstruction;

    invoke-direct {v5, v2, v3}, Lorg/jf/dexlib2/analysis/UnresolvedOdexInstruction;-><init>(Lorg/jf/dexlib2/iface/instruction/Instruction;I)V

    invoke-virtual {v1, v5}, Lorg/jf/dexlib2/analysis/AnalyzedInstruction;->setDeodexedInstruction(Lorg/jf/dexlib2/iface/instruction/Instruction;)V

    goto :goto_a

    .line 266
    :pswitch_3
    invoke-direct {p0, v1, v4}, Lorg/jf/dexlib2/analysis/MethodAnalyzer;->analyzeInvokeObjectInitRange(Lorg/jf/dexlib2/analysis/AnalyzedInstruction;Z)V

    goto :goto_a

    .line 263
    :pswitch_4
    invoke-direct {p0, v1, v4}, Lorg/jf/dexlib2/analysis/MethodAnalyzer;->analyzeInvokeDirectEmpty(Lorg/jf/dexlib2/analysis/AnalyzedInstruction;Z)V

    goto :goto_a

    .line 260
    :pswitch_5
    invoke-direct {p0, v1, v4}, Lorg/jf/dexlib2/analysis/MethodAnalyzer;->analyzePutGetVolatile(Lorg/jf/dexlib2/analysis/AnalyzedInstruction;Z)Z

    goto :goto_a

    .line 256
    :pswitch_6
    invoke-direct {p0, v1, v4}, Lorg/jf/dexlib2/analysis/MethodAnalyzer;->analyzeOdexReturnVoid(Lorg/jf/dexlib2/analysis/AnalyzedInstruction;Z)V

    :cond_c
    :goto_a
    add-int/lit8 v0, v0, 0x1

    goto :goto_8

    :cond_d
    return-void

    .line 236
    :cond_e
    invoke-virtual {v2}, Ljava/util/BitSet;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_4

    .line 237
    invoke-virtual {v2, v4}, Ljava/util/BitSet;->nextSetBit(I)I

    move-result v5

    :goto_b
    if-ltz v5, :cond_4

    .line 238
    invoke-virtual {v1, v5}, Ljava/util/BitSet;->set(I)V

    add-int/lit8 v5, v5, 0x1

    .line 237
    invoke-virtual {v2, v5}, Ljava/util/BitSet;->nextSetBit(I)I

    move-result v5

    goto :goto_b

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_6
        :pswitch_5
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_1
        :pswitch_0
        :pswitch_0
    .end packed-switch
.end method

.method private analyze32BitPrimitiveAget(Lorg/jf/dexlib2/analysis/AnalyzedInstruction;Lorg/jf/dexlib2/analysis/RegisterType;)V
    .locals 0

    .line 1337
    invoke-direct {p0, p1, p2}, Lorg/jf/dexlib2/analysis/MethodAnalyzer;->setDestinationRegisterTypeAndPropagateChanges(Lorg/jf/dexlib2/analysis/AnalyzedInstruction;Lorg/jf/dexlib2/analysis/RegisterType;)V

    return-void
.end method

.method private analyze32BitPrimitiveIgetSget(Lorg/jf/dexlib2/analysis/AnalyzedInstruction;Lorg/jf/dexlib2/analysis/RegisterType;)V
    .locals 0

    .line 1397
    invoke-direct {p0, p1, p2}, Lorg/jf/dexlib2/analysis/MethodAnalyzer;->setDestinationRegisterTypeAndPropagateChanges(Lorg/jf/dexlib2/analysis/AnalyzedInstruction;Lorg/jf/dexlib2/analysis/RegisterType;)V

    return-void
.end method

.method private analyzeAgetObject(Lorg/jf/dexlib2/analysis/AnalyzedInstruction;)V
    .locals 3

    .line 1372
    iget-object v0, p1, Lorg/jf/dexlib2/analysis/AnalyzedInstruction;->instruction:Lorg/jf/dexlib2/iface/instruction/Instruction;

    check-cast v0, Lorg/jf/dexlib2/iface/instruction/ThreeRegisterInstruction;

    .line 1374
    invoke-interface {v0}, Lorg/jf/dexlib2/iface/instruction/ThreeRegisterInstruction;->getRegisterB()I

    move-result v0

    invoke-virtual {p1, v0}, Lorg/jf/dexlib2/analysis/AnalyzedInstruction;->getPreInstructionRegisterType(I)Lorg/jf/dexlib2/analysis/RegisterType;

    move-result-object v0

    .line 1375
    iget-byte v1, v0, Lorg/jf/dexlib2/analysis/RegisterType;->category:B

    const/4 v2, 0x2

    if-eq v1, v2, :cond_1

    .line 1376
    iget-byte v1, v0, Lorg/jf/dexlib2/analysis/RegisterType;->category:B

    const/16 v2, 0x12

    if-ne v1, v2, :cond_0

    iget-object v1, v0, Lorg/jf/dexlib2/analysis/RegisterType;->type:Lorg/jf/dexlib2/analysis/TypeProto;

    instance-of v1, v1, Lorg/jf/dexlib2/analysis/ArrayProto;

    if-eqz v1, :cond_0

    .line 1382
    iget-object v0, v0, Lorg/jf/dexlib2/analysis/RegisterType;->type:Lorg/jf/dexlib2/analysis/TypeProto;

    check-cast v0, Lorg/jf/dexlib2/analysis/ArrayProto;

    .line 1384
    invoke-virtual {v0}, Lorg/jf/dexlib2/analysis/ArrayProto;->getImmediateElementType()Ljava/lang/String;

    move-result-object v0

    .line 1386
    iget-object v1, p0, Lorg/jf/dexlib2/analysis/MethodAnalyzer;->classPath:Lorg/jf/dexlib2/analysis/ClassPath;

    .line 1387
    invoke-virtual {v1, v0}, Lorg/jf/dexlib2/analysis/ClassPath;->getClass(Ljava/lang/CharSequence;)Lorg/jf/dexlib2/analysis/TypeProto;

    move-result-object v0

    invoke-static {v2, v0}, Lorg/jf/dexlib2/analysis/RegisterType;->getRegisterType(BLorg/jf/dexlib2/analysis/TypeProto;)Lorg/jf/dexlib2/analysis/RegisterType;

    move-result-object v0

    .line 1386
    invoke-direct {p0, p1, v0}, Lorg/jf/dexlib2/analysis/MethodAnalyzer;->setDestinationRegisterTypeAndPropagateChanges(Lorg/jf/dexlib2/analysis/AnalyzedInstruction;Lorg/jf/dexlib2/analysis/RegisterType;)V

    return-void

    .line 1378
    :cond_0
    new-instance p0, Lorg/jf/dexlib2/analysis/AnalysisException;

    .line 1379
    invoke-virtual {v0}, Lorg/jf/dexlib2/analysis/RegisterType;->toString()Ljava/lang/String;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    const-string v0, "aget-object used with non-array register: %s"

    invoke-direct {p0, v0, p1}, Lorg/jf/dexlib2/analysis/AnalysisException;-><init>(Ljava/lang/String;[Ljava/lang/Object;)V

    throw p0

    .line 1391
    :cond_1
    sget-object v0, Lorg/jf/dexlib2/analysis/RegisterType;->NULL_TYPE:Lorg/jf/dexlib2/analysis/RegisterType;

    invoke-direct {p0, p1, v0}, Lorg/jf/dexlib2/analysis/MethodAnalyzer;->setDestinationRegisterTypeAndPropagateChanges(Lorg/jf/dexlib2/analysis/AnalyzedInstruction;Lorg/jf/dexlib2/analysis/RegisterType;)V

    return-void
.end method

.method private analyzeAgetWide(Lorg/jf/dexlib2/analysis/AnalyzedInstruction;)V
    .locals 4

    .line 1341
    iget-object v0, p1, Lorg/jf/dexlib2/analysis/AnalyzedInstruction;->instruction:Lorg/jf/dexlib2/iface/instruction/Instruction;

    check-cast v0, Lorg/jf/dexlib2/iface/instruction/ThreeRegisterInstruction;

    .line 1343
    invoke-interface {v0}, Lorg/jf/dexlib2/iface/instruction/ThreeRegisterInstruction;->getRegisterB()I

    move-result v0

    invoke-virtual {p1, v0}, Lorg/jf/dexlib2/analysis/AnalyzedInstruction;->getPreInstructionRegisterType(I)Lorg/jf/dexlib2/analysis/RegisterType;

    move-result-object v0

    .line 1344
    iget-byte v1, v0, Lorg/jf/dexlib2/analysis/RegisterType;->category:B

    const/4 v2, 0x2

    if-eq v1, v2, :cond_4

    .line 1345
    iget-byte v1, v0, Lorg/jf/dexlib2/analysis/RegisterType;->category:B

    const/16 v2, 0x12

    if-ne v1, v2, :cond_3

    iget-object v1, v0, Lorg/jf/dexlib2/analysis/RegisterType;->type:Lorg/jf/dexlib2/analysis/TypeProto;

    instance-of v1, v1, Lorg/jf/dexlib2/analysis/ArrayProto;

    if-eqz v1, :cond_3

    .line 1349
    iget-object v1, v0, Lorg/jf/dexlib2/analysis/RegisterType;->type:Lorg/jf/dexlib2/analysis/TypeProto;

    check-cast v1, Lorg/jf/dexlib2/analysis/ArrayProto;

    .line 1351
    iget v2, v1, Lorg/jf/dexlib2/analysis/ArrayProto;->dimensions:I

    const/4 v3, 0x1

    if-ne v2, v3, :cond_2

    .line 1356
    invoke-virtual {v1}, Lorg/jf/dexlib2/analysis/ArrayProto;->getElementType()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Ljava/lang/String;->charAt(I)C

    move-result v1

    const/16 v2, 0x4a

    if-ne v1, v2, :cond_0

    .line 1358
    sget-object v0, Lorg/jf/dexlib2/analysis/RegisterType;->LONG_LO_TYPE:Lorg/jf/dexlib2/analysis/RegisterType;

    invoke-direct {p0, p1, v0}, Lorg/jf/dexlib2/analysis/MethodAnalyzer;->setDestinationRegisterTypeAndPropagateChanges(Lorg/jf/dexlib2/analysis/AnalyzedInstruction;Lorg/jf/dexlib2/analysis/RegisterType;)V

    return-void

    :cond_0
    const/16 v2, 0x44

    if-ne v1, v2, :cond_1

    .line 1360
    sget-object v0, Lorg/jf/dexlib2/analysis/RegisterType;->DOUBLE_LO_TYPE:Lorg/jf/dexlib2/analysis/RegisterType;

    invoke-direct {p0, p1, v0}, Lorg/jf/dexlib2/analysis/MethodAnalyzer;->setDestinationRegisterTypeAndPropagateChanges(Lorg/jf/dexlib2/analysis/AnalyzedInstruction;Lorg/jf/dexlib2/analysis/RegisterType;)V

    return-void

    .line 1362
    :cond_1
    new-instance p0, Lorg/jf/dexlib2/analysis/AnalysisException;

    const-string p1, "aget-wide used with narrow array: %s"

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    invoke-direct {p0, p1, v0}, Lorg/jf/dexlib2/analysis/AnalysisException;-><init>(Ljava/lang/String;[Ljava/lang/Object;)V

    throw p0

    .line 1352
    :cond_2
    new-instance p0, Lorg/jf/dexlib2/analysis/AnalysisException;

    .line 1353
    invoke-virtual {v0}, Lorg/jf/dexlib2/analysis/RegisterType;->toString()Ljava/lang/String;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    const-string v0, "aget-wide used with multi-dimensional array: %s"

    invoke-direct {p0, v0, p1}, Lorg/jf/dexlib2/analysis/AnalysisException;-><init>(Ljava/lang/String;[Ljava/lang/Object;)V

    throw p0

    .line 1347
    :cond_3
    new-instance p0, Lorg/jf/dexlib2/analysis/AnalysisException;

    invoke-virtual {v0}, Lorg/jf/dexlib2/analysis/RegisterType;->toString()Ljava/lang/String;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    const-string v0, "aget-wide used with non-array register: %s"

    invoke-direct {p0, v0, p1}, Lorg/jf/dexlib2/analysis/AnalysisException;-><init>(Ljava/lang/String;[Ljava/lang/Object;)V

    throw p0

    .line 1367
    :cond_4
    sget-object v0, Lorg/jf/dexlib2/analysis/RegisterType;->LONG_LO_TYPE:Lorg/jf/dexlib2/analysis/RegisterType;

    invoke-direct {p0, p1, v0}, Lorg/jf/dexlib2/analysis/MethodAnalyzer;->setDestinationRegisterTypeAndPropagateChanges(Lorg/jf/dexlib2/analysis/AnalyzedInstruction;Lorg/jf/dexlib2/analysis/RegisterType;)V

    return-void
.end method

.method private analyzeArrayLength(Lorg/jf/dexlib2/analysis/AnalyzedInstruction;)V
    .locals 1

    .line 1294
    sget-object v0, Lorg/jf/dexlib2/analysis/RegisterType;->INTEGER_TYPE:Lorg/jf/dexlib2/analysis/RegisterType;

    invoke-direct {p0, p1, v0}, Lorg/jf/dexlib2/analysis/MethodAnalyzer;->setDestinationRegisterTypeAndPropagateChanges(Lorg/jf/dexlib2/analysis/AnalyzedInstruction;Lorg/jf/dexlib2/analysis/RegisterType;)V

    return-void
.end method

.method private analyzeBinary2AddrOp(Lorg/jf/dexlib2/analysis/AnalyzedInstruction;Lorg/jf/dexlib2/analysis/RegisterType;Z)V
    .locals 2

    if-eqz p3, :cond_0

    .line 1478
    iget-object p3, p1, Lorg/jf/dexlib2/analysis/AnalyzedInstruction;->instruction:Lorg/jf/dexlib2/iface/instruction/Instruction;

    check-cast p3, Lorg/jf/dexlib2/iface/instruction/TwoRegisterInstruction;

    .line 1481
    invoke-interface {p3}, Lorg/jf/dexlib2/iface/instruction/TwoRegisterInstruction;->getRegisterA()I

    move-result v0

    invoke-virtual {p1, v0}, Lorg/jf/dexlib2/analysis/AnalyzedInstruction;->getPreInstructionRegisterType(I)Lorg/jf/dexlib2/analysis/RegisterType;

    move-result-object v0

    .line 1483
    invoke-interface {p3}, Lorg/jf/dexlib2/iface/instruction/TwoRegisterInstruction;->getRegisterB()I

    move-result p3

    invoke-virtual {p1, p3}, Lorg/jf/dexlib2/analysis/AnalyzedInstruction;->getPreInstructionRegisterType(I)Lorg/jf/dexlib2/analysis/RegisterType;

    move-result-object p3

    .line 1485
    sget-object v1, Lorg/jf/dexlib2/analysis/MethodAnalyzer;->BooleanCategories:Ljava/util/BitSet;

    iget-byte v0, v0, Lorg/jf/dexlib2/analysis/RegisterType;->category:B

    invoke-virtual {v1, v0}, Ljava/util/BitSet;->get(I)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-byte p3, p3, Lorg/jf/dexlib2/analysis/RegisterType;->category:B

    .line 1486
    invoke-virtual {v1, p3}, Ljava/util/BitSet;->get(I)Z

    move-result p3

    if-eqz p3, :cond_0

    .line 1487
    sget-object p2, Lorg/jf/dexlib2/analysis/RegisterType;->BOOLEAN_TYPE:Lorg/jf/dexlib2/analysis/RegisterType;

    .line 1491
    :cond_0
    invoke-direct {p0, p1, p2}, Lorg/jf/dexlib2/analysis/MethodAnalyzer;->setDestinationRegisterTypeAndPropagateChanges(Lorg/jf/dexlib2/analysis/AnalyzedInstruction;Lorg/jf/dexlib2/analysis/RegisterType;)V

    return-void
.end method

.method private analyzeBinaryOp(Lorg/jf/dexlib2/analysis/AnalyzedInstruction;Lorg/jf/dexlib2/analysis/RegisterType;Z)V
    .locals 2

    if-eqz p3, :cond_0

    .line 1459
    iget-object p3, p1, Lorg/jf/dexlib2/analysis/AnalyzedInstruction;->instruction:Lorg/jf/dexlib2/iface/instruction/Instruction;

    check-cast p3, Lorg/jf/dexlib2/iface/instruction/ThreeRegisterInstruction;

    .line 1462
    invoke-interface {p3}, Lorg/jf/dexlib2/iface/instruction/ThreeRegisterInstruction;->getRegisterB()I

    move-result v0

    invoke-virtual {p1, v0}, Lorg/jf/dexlib2/analysis/AnalyzedInstruction;->getPreInstructionRegisterType(I)Lorg/jf/dexlib2/analysis/RegisterType;

    move-result-object v0

    .line 1464
    invoke-interface {p3}, Lorg/jf/dexlib2/iface/instruction/ThreeRegisterInstruction;->getRegisterC()I

    move-result p3

    invoke-virtual {p1, p3}, Lorg/jf/dexlib2/analysis/AnalyzedInstruction;->getPreInstructionRegisterType(I)Lorg/jf/dexlib2/analysis/RegisterType;

    move-result-object p3

    .line 1466
    sget-object v1, Lorg/jf/dexlib2/analysis/MethodAnalyzer;->BooleanCategories:Ljava/util/BitSet;

    iget-byte v0, v0, Lorg/jf/dexlib2/analysis/RegisterType;->category:B

    invoke-virtual {v1, v0}, Ljava/util/BitSet;->get(I)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-byte p3, p3, Lorg/jf/dexlib2/analysis/RegisterType;->category:B

    .line 1467
    invoke-virtual {v1, p3}, Ljava/util/BitSet;->get(I)Z

    move-result p3

    if-eqz p3, :cond_0

    .line 1468
    sget-object p2, Lorg/jf/dexlib2/analysis/RegisterType;->BOOLEAN_TYPE:Lorg/jf/dexlib2/analysis/RegisterType;

    .line 1472
    :cond_0
    invoke-direct {p0, p1, p2}, Lorg/jf/dexlib2/analysis/MethodAnalyzer;->setDestinationRegisterTypeAndPropagateChanges(Lorg/jf/dexlib2/analysis/AnalyzedInstruction;Lorg/jf/dexlib2/analysis/RegisterType;)V

    return-void
.end method

.method private analyzeCheckCast(Lorg/jf/dexlib2/analysis/AnalyzedInstruction;)V
    .locals 2

    .line 1192
    iget-object v0, p1, Lorg/jf/dexlib2/analysis/AnalyzedInstruction;->instruction:Lorg/jf/dexlib2/iface/instruction/Instruction;

    check-cast v0, Lorg/jf/dexlib2/iface/instruction/ReferenceInstruction;

    .line 1193
    invoke-interface {v0}, Lorg/jf/dexlib2/iface/instruction/ReferenceInstruction;->getReference()Lorg/jf/dexlib2/iface/reference/Reference;

    move-result-object v0

    check-cast v0, Lorg/jf/dexlib2/iface/reference/TypeReference;

    .line 1194
    iget-object v1, p0, Lorg/jf/dexlib2/analysis/MethodAnalyzer;->classPath:Lorg/jf/dexlib2/analysis/ClassPath;

    invoke-static {v1, v0}, Lorg/jf/dexlib2/analysis/RegisterType;->getRegisterType(Lorg/jf/dexlib2/analysis/ClassPath;Ljava/lang/CharSequence;)Lorg/jf/dexlib2/analysis/RegisterType;

    move-result-object v0

    .line 1195
    invoke-direct {p0, p1, v0}, Lorg/jf/dexlib2/analysis/MethodAnalyzer;->setDestinationRegisterTypeAndPropagateChanges(Lorg/jf/dexlib2/analysis/AnalyzedInstruction;Lorg/jf/dexlib2/analysis/RegisterType;)V

    return-void
.end method

.method private analyzeConst(Lorg/jf/dexlib2/analysis/AnalyzedInstruction;)V
    .locals 1

    .line 1167
    iget-object v0, p1, Lorg/jf/dexlib2/analysis/AnalyzedInstruction;->instruction:Lorg/jf/dexlib2/iface/instruction/Instruction;

    check-cast v0, Lorg/jf/dexlib2/iface/instruction/NarrowLiteralInstruction;

    .line 1172
    invoke-interface {v0}, Lorg/jf/dexlib2/iface/instruction/NarrowLiteralInstruction;->getNarrowLiteral()I

    move-result v0

    invoke-static {v0}, Lorg/jf/dexlib2/analysis/RegisterType;->getRegisterTypeForLiteral(I)Lorg/jf/dexlib2/analysis/RegisterType;

    move-result-object v0

    .line 1171
    invoke-direct {p0, p1, v0}, Lorg/jf/dexlib2/analysis/MethodAnalyzer;->setDestinationRegisterTypeAndPropagateChanges(Lorg/jf/dexlib2/analysis/AnalyzedInstruction;Lorg/jf/dexlib2/analysis/RegisterType;)V

    return-void
.end method

.method private analyzeConstClass(Lorg/jf/dexlib2/analysis/AnalyzedInstruction;)V
    .locals 2

    .line 1186
    iget-object v0, p0, Lorg/jf/dexlib2/analysis/MethodAnalyzer;->classPath:Lorg/jf/dexlib2/analysis/ClassPath;

    const-string v1, "Ljava/lang/Class;"

    invoke-virtual {v0, v1}, Lorg/jf/dexlib2/analysis/ClassPath;->getClass(Ljava/lang/CharSequence;)Lorg/jf/dexlib2/analysis/TypeProto;

    move-result-object v0

    const/16 v1, 0x12

    .line 1187
    invoke-static {v1, v0}, Lorg/jf/dexlib2/analysis/RegisterType;->getRegisterType(BLorg/jf/dexlib2/analysis/TypeProto;)Lorg/jf/dexlib2/analysis/RegisterType;

    move-result-object v0

    .line 1188
    invoke-direct {p0, p1, v0}, Lorg/jf/dexlib2/analysis/MethodAnalyzer;->setDestinationRegisterTypeAndPropagateChanges(Lorg/jf/dexlib2/analysis/AnalyzedInstruction;Lorg/jf/dexlib2/analysis/RegisterType;)V

    return-void
.end method

.method private analyzeConstString(Lorg/jf/dexlib2/analysis/AnalyzedInstruction;)V
    .locals 2

    .line 1180
    iget-object v0, p0, Lorg/jf/dexlib2/analysis/MethodAnalyzer;->classPath:Lorg/jf/dexlib2/analysis/ClassPath;

    const-string v1, "Ljava/lang/String;"

    invoke-virtual {v0, v1}, Lorg/jf/dexlib2/analysis/ClassPath;->getClass(Ljava/lang/CharSequence;)Lorg/jf/dexlib2/analysis/TypeProto;

    move-result-object v0

    const/16 v1, 0x12

    .line 1181
    invoke-static {v1, v0}, Lorg/jf/dexlib2/analysis/RegisterType;->getRegisterType(BLorg/jf/dexlib2/analysis/TypeProto;)Lorg/jf/dexlib2/analysis/RegisterType;

    move-result-object v0

    .line 1182
    invoke-direct {p0, p1, v0}, Lorg/jf/dexlib2/analysis/MethodAnalyzer;->setDestinationRegisterTypeAndPropagateChanges(Lorg/jf/dexlib2/analysis/AnalyzedInstruction;Lorg/jf/dexlib2/analysis/RegisterType;)V

    return-void
.end method

.method private analyzeExecuteInline(Lorg/jf/dexlib2/analysis/AnalyzedInstruction;)V
    .locals 11

    .line 1584
    iget-object v0, p0, Lorg/jf/dexlib2/analysis/MethodAnalyzer;->inlineResolver:Lorg/jf/dexlib2/analysis/InlineMethodResolver;

    if-eqz v0, :cond_2

    .line 1588
    iget-object v0, p1, Lorg/jf/dexlib2/analysis/AnalyzedInstruction;->instruction:Lorg/jf/dexlib2/iface/instruction/Instruction;

    check-cast v0, Lorg/jf/dexlib2/iface/instruction/formats/Instruction35mi;

    .line 1589
    iget-object v1, p0, Lorg/jf/dexlib2/analysis/MethodAnalyzer;->inlineResolver:Lorg/jf/dexlib2/analysis/InlineMethodResolver;

    invoke-virtual {v1, p1}, Lorg/jf/dexlib2/analysis/InlineMethodResolver;->resolveExecuteInline(Lorg/jf/dexlib2/analysis/AnalyzedInstruction;)Lorg/jf/dexlib2/iface/Method;

    move-result-object v10

    .line 1592
    invoke-interface {v10}, Lorg/jf/dexlib2/iface/Method;->getAccessFlags()I

    move-result v1

    .line 1593
    sget-object v2, Lorg/jf/dexlib2/AccessFlags;->STATIC:Lorg/jf/dexlib2/AccessFlags;

    invoke-virtual {v2, v1}, Lorg/jf/dexlib2/AccessFlags;->isSet(I)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 1594
    sget-object v1, Lorg/jf/dexlib2/Opcode;->INVOKE_STATIC:Lorg/jf/dexlib2/Opcode;

    :goto_0
    move-object v3, v1

    goto :goto_1

    .line 1595
    :cond_0
    sget-object v2, Lorg/jf/dexlib2/AccessFlags;->PRIVATE:Lorg/jf/dexlib2/AccessFlags;

    invoke-virtual {v2, v1}, Lorg/jf/dexlib2/AccessFlags;->isSet(I)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 1596
    sget-object v1, Lorg/jf/dexlib2/Opcode;->INVOKE_DIRECT:Lorg/jf/dexlib2/Opcode;

    goto :goto_0

    .line 1598
    :cond_1
    sget-object v1, Lorg/jf/dexlib2/Opcode;->INVOKE_VIRTUAL:Lorg/jf/dexlib2/Opcode;

    goto :goto_0

    .line 1601
    :goto_1
    new-instance v2, Lorg/jf/dexlib2/immutable/instruction/ImmutableInstruction35c;

    invoke-interface {v0}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction35mi;->getRegisterCount()I

    move-result v4

    .line 1602
    invoke-interface {v0}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction35mi;->getRegisterC()I

    move-result v5

    invoke-interface {v0}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction35mi;->getRegisterD()I

    move-result v6

    invoke-interface {v0}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction35mi;->getRegisterE()I

    move-result v7

    .line 1603
    invoke-interface {v0}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction35mi;->getRegisterF()I

    move-result v8

    invoke-interface {v0}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction35mi;->getRegisterG()I

    move-result v9

    invoke-direct/range {v2 .. v10}, Lorg/jf/dexlib2/immutable/instruction/ImmutableInstruction35c;-><init>(Lorg/jf/dexlib2/Opcode;IIIIIILorg/jf/dexlib2/iface/reference/Reference;)V

    .line 1605
    invoke-virtual {p1, v2}, Lorg/jf/dexlib2/analysis/AnalyzedInstruction;->setDeodexedInstruction(Lorg/jf/dexlib2/iface/instruction/Instruction;)V

    .line 1606
    invoke-direct {p0, p1}, Lorg/jf/dexlib2/analysis/MethodAnalyzer;->analyzeInstruction(Lorg/jf/dexlib2/analysis/AnalyzedInstruction;)Z

    return-void

    .line 1585
    :cond_2
    new-instance p0, Lorg/jf/dexlib2/analysis/AnalysisException;

    const/4 p1, 0x0

    new-array p1, p1, [Ljava/lang/Object;

    const-string v0, "Cannot analyze an odexed instruction unless we are deodexing"

    invoke-direct {p0, v0, p1}, Lorg/jf/dexlib2/analysis/AnalysisException;-><init>(Ljava/lang/String;[Ljava/lang/Object;)V

    throw p0
.end method

.method private analyzeExecuteInlineRange(Lorg/jf/dexlib2/analysis/AnalyzedInstruction;)V
    .locals 5

    .line 1610
    iget-object v0, p0, Lorg/jf/dexlib2/analysis/MethodAnalyzer;->inlineResolver:Lorg/jf/dexlib2/analysis/InlineMethodResolver;

    if-eqz v0, :cond_2

    .line 1614
    iget-object v0, p1, Lorg/jf/dexlib2/analysis/AnalyzedInstruction;->instruction:Lorg/jf/dexlib2/iface/instruction/Instruction;

    check-cast v0, Lorg/jf/dexlib2/iface/instruction/formats/Instruction3rmi;

    .line 1615
    iget-object v1, p0, Lorg/jf/dexlib2/analysis/MethodAnalyzer;->inlineResolver:Lorg/jf/dexlib2/analysis/InlineMethodResolver;

    invoke-virtual {v1, p1}, Lorg/jf/dexlib2/analysis/InlineMethodResolver;->resolveExecuteInline(Lorg/jf/dexlib2/analysis/AnalyzedInstruction;)Lorg/jf/dexlib2/iface/Method;

    move-result-object v1

    .line 1618
    invoke-interface {v1}, Lorg/jf/dexlib2/iface/Method;->getAccessFlags()I

    move-result v2

    .line 1619
    sget-object v3, Lorg/jf/dexlib2/AccessFlags;->STATIC:Lorg/jf/dexlib2/AccessFlags;

    invoke-virtual {v3, v2}, Lorg/jf/dexlib2/AccessFlags;->isSet(I)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 1620
    sget-object v2, Lorg/jf/dexlib2/Opcode;->INVOKE_STATIC_RANGE:Lorg/jf/dexlib2/Opcode;

    goto :goto_0

    .line 1621
    :cond_0
    sget-object v3, Lorg/jf/dexlib2/AccessFlags;->PRIVATE:Lorg/jf/dexlib2/AccessFlags;

    invoke-virtual {v3, v2}, Lorg/jf/dexlib2/AccessFlags;->isSet(I)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 1622
    sget-object v2, Lorg/jf/dexlib2/Opcode;->INVOKE_DIRECT_RANGE:Lorg/jf/dexlib2/Opcode;

    goto :goto_0

    .line 1624
    :cond_1
    sget-object v2, Lorg/jf/dexlib2/Opcode;->INVOKE_VIRTUAL_RANGE:Lorg/jf/dexlib2/Opcode;

    .line 1627
    :goto_0
    new-instance v3, Lorg/jf/dexlib2/immutable/instruction/ImmutableInstruction3rc;

    invoke-interface {v0}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction3rmi;->getStartRegister()I

    move-result v4

    .line 1628
    invoke-interface {v0}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction3rmi;->getRegisterCount()I

    move-result v0

    invoke-direct {v3, v2, v4, v0, v1}, Lorg/jf/dexlib2/immutable/instruction/ImmutableInstruction3rc;-><init>(Lorg/jf/dexlib2/Opcode;IILorg/jf/dexlib2/iface/reference/Reference;)V

    .line 1630
    invoke-virtual {p1, v3}, Lorg/jf/dexlib2/analysis/AnalyzedInstruction;->setDeodexedInstruction(Lorg/jf/dexlib2/iface/instruction/Instruction;)V

    .line 1631
    invoke-direct {p0, p1}, Lorg/jf/dexlib2/analysis/MethodAnalyzer;->analyzeInstruction(Lorg/jf/dexlib2/analysis/AnalyzedInstruction;)Z

    return-void

    .line 1611
    :cond_2
    new-instance p0, Lorg/jf/dexlib2/analysis/AnalysisException;

    const/4 p1, 0x0

    new-array p1, p1, [Ljava/lang/Object;

    const-string v0, "Cannot analyze an odexed instruction unless we are deodexing"

    invoke-direct {p0, v0, p1}, Lorg/jf/dexlib2/analysis/AnalysisException;-><init>(Ljava/lang/String;[Ljava/lang/Object;)V

    throw p0
.end method

.method private analyzeFloatWideCmp(Lorg/jf/dexlib2/analysis/AnalyzedInstruction;)V
    .locals 1

    .line 1332
    sget-object v0, Lorg/jf/dexlib2/analysis/RegisterType;->BYTE_TYPE:Lorg/jf/dexlib2/analysis/RegisterType;

    invoke-direct {p0, p1, v0}, Lorg/jf/dexlib2/analysis/MethodAnalyzer;->setDestinationRegisterTypeAndPropagateChanges(Lorg/jf/dexlib2/analysis/AnalyzedInstruction;Lorg/jf/dexlib2/analysis/RegisterType;)V

    return-void
.end method

.method private analyzeIfEqzNez(Lorg/jf/dexlib2/analysis/AnalyzedInstruction;)V
    .locals 8

    .line 1248
    iget-object v0, p0, Lorg/jf/dexlib2/analysis/MethodAnalyzer;->classPath:Lorg/jf/dexlib2/analysis/ClassPath;

    invoke-virtual {v0}, Lorg/jf/dexlib2/analysis/ClassPath;->isArt()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 1249
    invoke-virtual {p1}, Lorg/jf/dexlib2/analysis/AnalyzedInstruction;->getInstructionIndex()I

    move-result v0

    if-lez v0, :cond_1

    .line 1251
    invoke-virtual {p1}, Lorg/jf/dexlib2/analysis/AnalyzedInstruction;->getPredecessorCount()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_1

    .line 1254
    invoke-virtual {p1}, Lorg/jf/dexlib2/analysis/AnalyzedInstruction;->getPredecessors()Ljava/util/SortedSet;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/SortedSet;->first()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/jf/dexlib2/analysis/AnalyzedInstruction;

    .line 1255
    iget-object v2, v0, Lorg/jf/dexlib2/analysis/AnalyzedInstruction;->instruction:Lorg/jf/dexlib2/iface/instruction/Instruction;

    invoke-interface {v2}, Lorg/jf/dexlib2/iface/instruction/Instruction;->getOpcode()Lorg/jf/dexlib2/Opcode;

    move-result-object v2

    sget-object v3, Lorg/jf/dexlib2/Opcode;->INSTANCE_OF:Lorg/jf/dexlib2/Opcode;

    if-ne v2, v3, :cond_1

    .line 1257
    iget-object v2, p0, Lorg/jf/dexlib2/analysis/MethodAnalyzer;->analyzedInstructions:Lorg/jf/util/SparseArray;

    .line 1258
    invoke-virtual {p1}, Lorg/jf/dexlib2/analysis/AnalyzedInstruction;->getInstructionIndex()I

    move-result v3

    add-int/2addr v3, v1

    .line 1257
    invoke-virtual {v2, v3}, Lorg/jf/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/jf/dexlib2/analysis/AnalyzedInstruction;

    .line 1260
    invoke-virtual {p0, p1}, Lorg/jf/dexlib2/analysis/MethodAnalyzer;->getInstructionAddress(Lorg/jf/dexlib2/analysis/AnalyzedInstruction;)I

    move-result v2

    iget-object v3, p1, Lorg/jf/dexlib2/analysis/AnalyzedInstruction;->instruction:Lorg/jf/dexlib2/iface/instruction/Instruction;

    check-cast v3, Lorg/jf/dexlib2/iface/instruction/formats/Instruction21t;

    .line 1261
    invoke-interface {v3}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction21t;->getCodeOffset()I

    move-result v3

    add-int/2addr v2, v3

    .line 1262
    iget-object v3, p0, Lorg/jf/dexlib2/analysis/MethodAnalyzer;->analyzedInstructions:Lorg/jf/util/SparseArray;

    invoke-virtual {v3, v2}, Lorg/jf/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/jf/dexlib2/analysis/AnalyzedInstruction;

    .line 1264
    iget-object v3, v0, Lorg/jf/dexlib2/analysis/AnalyzedInstruction;->instruction:Lorg/jf/dexlib2/iface/instruction/Instruction;

    check-cast v3, Lorg/jf/dexlib2/iface/instruction/formats/Instruction22c;

    invoke-interface {v3}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction22c;->getRegisterB()I

    move-result v3

    .line 1265
    invoke-virtual {p1, v3}, Lorg/jf/dexlib2/analysis/AnalyzedInstruction;->getPreInstructionRegisterType(I)Lorg/jf/dexlib2/analysis/RegisterType;

    move-result-object v3

    .line 1267
    iget-object v0, v0, Lorg/jf/dexlib2/analysis/AnalyzedInstruction;->instruction:Lorg/jf/dexlib2/iface/instruction/Instruction;

    check-cast v0, Lorg/jf/dexlib2/iface/instruction/formats/Instruction22c;

    .line 1268
    iget-object v4, p0, Lorg/jf/dexlib2/analysis/MethodAnalyzer;->classPath:Lorg/jf/dexlib2/analysis/ClassPath;

    .line 1269
    invoke-interface {v0}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction22c;->getReference()Lorg/jf/dexlib2/iface/reference/Reference;

    move-result-object v0

    check-cast v0, Lorg/jf/dexlib2/iface/reference/TypeReference;

    .line 1268
    invoke-static {v4, v0}, Lorg/jf/dexlib2/analysis/RegisterType;->getRegisterType(Lorg/jf/dexlib2/analysis/ClassPath;Ljava/lang/CharSequence;)Lorg/jf/dexlib2/analysis/RegisterType;

    move-result-object v0

    .line 1271
    invoke-virtual {p1}, Lorg/jf/dexlib2/analysis/AnalyzedInstruction;->getSetRegisters()Ljava/util/List;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_0
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_1

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Integer;

    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v5

    .line 1272
    iget-object v6, p1, Lorg/jf/dexlib2/analysis/AnalyzedInstruction;->instruction:Lorg/jf/dexlib2/iface/instruction/Instruction;

    invoke-interface {v6}, Lorg/jf/dexlib2/iface/instruction/Instruction;->getOpcode()Lorg/jf/dexlib2/Opcode;

    move-result-object v6

    sget-object v7, Lorg/jf/dexlib2/Opcode;->IF_EQZ:Lorg/jf/dexlib2/Opcode;

    if-ne v6, v7, :cond_0

    .line 1273
    invoke-direct {p0, v1, p1, v5, v0}, Lorg/jf/dexlib2/analysis/MethodAnalyzer;->overridePredecessorRegisterTypeAndPropagateChanges(Lorg/jf/dexlib2/analysis/AnalyzedInstruction;Lorg/jf/dexlib2/analysis/AnalyzedInstruction;ILorg/jf/dexlib2/analysis/RegisterType;)V

    .line 1275
    invoke-direct {p0, v2, p1, v5, v3}, Lorg/jf/dexlib2/analysis/MethodAnalyzer;->overridePredecessorRegisterTypeAndPropagateChanges(Lorg/jf/dexlib2/analysis/AnalyzedInstruction;Lorg/jf/dexlib2/analysis/AnalyzedInstruction;ILorg/jf/dexlib2/analysis/RegisterType;)V

    goto :goto_0

    .line 1278
    :cond_0
    invoke-direct {p0, v1, p1, v5, v3}, Lorg/jf/dexlib2/analysis/MethodAnalyzer;->overridePredecessorRegisterTypeAndPropagateChanges(Lorg/jf/dexlib2/analysis/AnalyzedInstruction;Lorg/jf/dexlib2/analysis/AnalyzedInstruction;ILorg/jf/dexlib2/analysis/RegisterType;)V

    .line 1280
    invoke-direct {p0, v2, p1, v5, v0}, Lorg/jf/dexlib2/analysis/MethodAnalyzer;->overridePredecessorRegisterTypeAndPropagateChanges(Lorg/jf/dexlib2/analysis/AnalyzedInstruction;Lorg/jf/dexlib2/analysis/AnalyzedInstruction;ILorg/jf/dexlib2/analysis/RegisterType;)V

    goto :goto_0

    :cond_1
    return-void
.end method

.method private analyzeIgetSgetWideObject(Lorg/jf/dexlib2/analysis/AnalyzedInstruction;)V
    .locals 2

    .line 1401
    iget-object v0, p1, Lorg/jf/dexlib2/analysis/AnalyzedInstruction;->instruction:Lorg/jf/dexlib2/iface/instruction/Instruction;

    check-cast v0, Lorg/jf/dexlib2/iface/instruction/ReferenceInstruction;

    .line 1403
    invoke-interface {v0}, Lorg/jf/dexlib2/iface/instruction/ReferenceInstruction;->getReference()Lorg/jf/dexlib2/iface/reference/Reference;

    move-result-object v0

    check-cast v0, Lorg/jf/dexlib2/iface/reference/FieldReference;

    .line 1405
    iget-object v1, p0, Lorg/jf/dexlib2/analysis/MethodAnalyzer;->classPath:Lorg/jf/dexlib2/analysis/ClassPath;

    invoke-interface {v0}, Lorg/jf/dexlib2/iface/reference/FieldReference;->getType()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lorg/jf/dexlib2/analysis/RegisterType;->getRegisterType(Lorg/jf/dexlib2/analysis/ClassPath;Ljava/lang/CharSequence;)Lorg/jf/dexlib2/analysis/RegisterType;

    move-result-object v0

    .line 1406
    invoke-direct {p0, p1, v0}, Lorg/jf/dexlib2/analysis/MethodAnalyzer;->setDestinationRegisterTypeAndPropagateChanges(Lorg/jf/dexlib2/analysis/AnalyzedInstruction;Lorg/jf/dexlib2/analysis/RegisterType;)V

    return-void
.end method

.method private analyzeInstanceOf(Lorg/jf/dexlib2/analysis/AnalyzedInstruction;)V
    .locals 1

    .line 1290
    sget-object v0, Lorg/jf/dexlib2/analysis/RegisterType;->BOOLEAN_TYPE:Lorg/jf/dexlib2/analysis/RegisterType;

    invoke-direct {p0, p1, v0}, Lorg/jf/dexlib2/analysis/MethodAnalyzer;->setDestinationRegisterTypeAndPropagateChanges(Lorg/jf/dexlib2/analysis/AnalyzedInstruction;Lorg/jf/dexlib2/analysis/RegisterType;)V

    return-void
.end method

.method private analyzeInstruction(Lorg/jf/dexlib2/analysis/AnalyzedInstruction;)Z
    .locals 3

    .line 614
    iget-object v0, p1, Lorg/jf/dexlib2/analysis/AnalyzedInstruction;->instruction:Lorg/jf/dexlib2/iface/instruction/Instruction;

    .line 616
    sget-object v1, Lorg/jf/dexlib2/analysis/MethodAnalyzer$3;->$SwitchMap$org$jf$dexlib2$Opcode:[I

    invoke-interface {v0}, Lorg/jf/dexlib2/iface/instruction/Instruction;->getOpcode()Lorg/jf/dexlib2/Opcode;

    move-result-object v0

    invoke-virtual {v0}, Lorg/jf/dexlib2/Opcode;->ordinal()I

    move-result v0

    aget v0, v1, v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    packed-switch v0, :pswitch_data_0

    return v2

    .line 1055
    :pswitch_0
    invoke-direct {p0, p1}, Lorg/jf/dexlib2/analysis/MethodAnalyzer;->analyzePutGetVolatile(Lorg/jf/dexlib2/analysis/AnalyzedInstruction;)Z

    return v2

    .line 1051
    :pswitch_1
    invoke-direct {p0, p1, v2, v2}, Lorg/jf/dexlib2/analysis/MethodAnalyzer;->analyzeInvokeVirtualQuick(Lorg/jf/dexlib2/analysis/AnalyzedInstruction;ZZ)Z

    move-result p0

    return p0

    .line 1049
    :pswitch_2
    invoke-direct {p0, p1, v1, v2}, Lorg/jf/dexlib2/analysis/MethodAnalyzer;->analyzeInvokeVirtualQuick(Lorg/jf/dexlib2/analysis/AnalyzedInstruction;ZZ)Z

    move-result p0

    return p0

    .line 1047
    :pswitch_3
    invoke-direct {p0, p1, v2, v1}, Lorg/jf/dexlib2/analysis/MethodAnalyzer;->analyzeInvokeVirtualQuick(Lorg/jf/dexlib2/analysis/AnalyzedInstruction;ZZ)Z

    move-result p0

    return p0

    .line 1045
    :pswitch_4
    invoke-direct {p0, p1, v1, v1}, Lorg/jf/dexlib2/analysis/MethodAnalyzer;->analyzeInvokeVirtualQuick(Lorg/jf/dexlib2/analysis/AnalyzedInstruction;ZZ)Z

    move-result p0

    return p0

    .line 1043
    :pswitch_5
    invoke-direct {p0, p1}, Lorg/jf/dexlib2/analysis/MethodAnalyzer;->analyzeIputIgetQuick(Lorg/jf/dexlib2/analysis/AnalyzedInstruction;)Z

    move-result p0

    return p0

    .line 1027
    :pswitch_6
    invoke-direct {p0, p1}, Lorg/jf/dexlib2/analysis/MethodAnalyzer;->analyzeInvokeObjectInitRange(Lorg/jf/dexlib2/analysis/AnalyzedInstruction;)V

    return v2

    .line 1024
    :pswitch_7
    invoke-direct {p0, p1}, Lorg/jf/dexlib2/analysis/MethodAnalyzer;->analyzeInvokeDirectEmpty(Lorg/jf/dexlib2/analysis/AnalyzedInstruction;)V

    return v2

    .line 1021
    :pswitch_8
    invoke-direct {p0, p1}, Lorg/jf/dexlib2/analysis/MethodAnalyzer;->analyzeExecuteInlineRange(Lorg/jf/dexlib2/analysis/AnalyzedInstruction;)V

    return v2

    .line 1018
    :pswitch_9
    invoke-direct {p0, p1}, Lorg/jf/dexlib2/analysis/MethodAnalyzer;->analyzeExecuteInline(Lorg/jf/dexlib2/analysis/AnalyzedInstruction;)V

    :pswitch_a
    return v2

    .line 1013
    :pswitch_b
    invoke-direct {p0, p1}, Lorg/jf/dexlib2/analysis/MethodAnalyzer;->analyzePutGetVolatile(Lorg/jf/dexlib2/analysis/AnalyzedInstruction;)Z

    return v2

    .line 999
    :pswitch_c
    invoke-direct {p0, p1, v1}, Lorg/jf/dexlib2/analysis/MethodAnalyzer;->getDestTypeForLiteralShiftRight(Lorg/jf/dexlib2/analysis/AnalyzedInstruction;Z)Lorg/jf/dexlib2/analysis/RegisterType;

    move-result-object v0

    invoke-direct {p0, p1, v0, v1}, Lorg/jf/dexlib2/analysis/MethodAnalyzer;->analyzeLiteralBinaryOp(Lorg/jf/dexlib2/analysis/AnalyzedInstruction;Lorg/jf/dexlib2/analysis/RegisterType;Z)V

    return v2

    .line 995
    :pswitch_d
    invoke-direct {p0, p1, v2}, Lorg/jf/dexlib2/analysis/MethodAnalyzer;->getDestTypeForLiteralShiftRight(Lorg/jf/dexlib2/analysis/AnalyzedInstruction;Z)Lorg/jf/dexlib2/analysis/RegisterType;

    move-result-object v0

    invoke-direct {p0, p1, v0, v1}, Lorg/jf/dexlib2/analysis/MethodAnalyzer;->analyzeLiteralBinaryOp(Lorg/jf/dexlib2/analysis/AnalyzedInstruction;Lorg/jf/dexlib2/analysis/RegisterType;Z)V

    return v2

    .line 992
    :pswitch_e
    sget-object v0, Lorg/jf/dexlib2/analysis/RegisterType;->INTEGER_TYPE:Lorg/jf/dexlib2/analysis/RegisterType;

    invoke-direct {p0, p1, v0, v2}, Lorg/jf/dexlib2/analysis/MethodAnalyzer;->analyzeLiteralBinaryOp(Lorg/jf/dexlib2/analysis/AnalyzedInstruction;Lorg/jf/dexlib2/analysis/RegisterType;Z)V

    return v2

    .line 987
    :pswitch_f
    sget-object v0, Lorg/jf/dexlib2/analysis/RegisterType;->INTEGER_TYPE:Lorg/jf/dexlib2/analysis/RegisterType;

    invoke-direct {p0, p1, v0, v1}, Lorg/jf/dexlib2/analysis/MethodAnalyzer;->analyzeLiteralBinaryOp(Lorg/jf/dexlib2/analysis/AnalyzedInstruction;Lorg/jf/dexlib2/analysis/RegisterType;Z)V

    return v2

    .line 979
    :pswitch_10
    sget-object v0, Lorg/jf/dexlib2/analysis/RegisterType;->INTEGER_TYPE:Lorg/jf/dexlib2/analysis/RegisterType;

    invoke-direct {p0, p1, v0, v2}, Lorg/jf/dexlib2/analysis/MethodAnalyzer;->analyzeLiteralBinaryOp(Lorg/jf/dexlib2/analysis/AnalyzedInstruction;Lorg/jf/dexlib2/analysis/RegisterType;Z)V

    return v2

    .line 974
    :pswitch_11
    sget-object v0, Lorg/jf/dexlib2/analysis/RegisterType;->INTEGER_TYPE:Lorg/jf/dexlib2/analysis/RegisterType;

    invoke-direct {p0, p1, v0, v1}, Lorg/jf/dexlib2/analysis/MethodAnalyzer;->analyzeLiteralBinaryOp(Lorg/jf/dexlib2/analysis/AnalyzedInstruction;Lorg/jf/dexlib2/analysis/RegisterType;Z)V

    return v2

    .line 967
    :pswitch_12
    sget-object v0, Lorg/jf/dexlib2/analysis/RegisterType;->DOUBLE_LO_TYPE:Lorg/jf/dexlib2/analysis/RegisterType;

    invoke-direct {p0, p1, v0, v1}, Lorg/jf/dexlib2/analysis/MethodAnalyzer;->analyzeBinary2AddrOp(Lorg/jf/dexlib2/analysis/AnalyzedInstruction;Lorg/jf/dexlib2/analysis/RegisterType;Z)V

    return v2

    .line 960
    :pswitch_13
    sget-object v0, Lorg/jf/dexlib2/analysis/RegisterType;->FLOAT_TYPE:Lorg/jf/dexlib2/analysis/RegisterType;

    invoke-direct {p0, p1, v0, v1}, Lorg/jf/dexlib2/analysis/MethodAnalyzer;->analyzeBinary2AddrOp(Lorg/jf/dexlib2/analysis/AnalyzedInstruction;Lorg/jf/dexlib2/analysis/RegisterType;Z)V

    return v2

    .line 953
    :pswitch_14
    sget-object v0, Lorg/jf/dexlib2/analysis/RegisterType;->LONG_LO_TYPE:Lorg/jf/dexlib2/analysis/RegisterType;

    invoke-direct {p0, p1, v0, v1}, Lorg/jf/dexlib2/analysis/MethodAnalyzer;->analyzeBinary2AddrOp(Lorg/jf/dexlib2/analysis/AnalyzedInstruction;Lorg/jf/dexlib2/analysis/RegisterType;Z)V

    return v2

    .line 940
    :pswitch_15
    sget-object v0, Lorg/jf/dexlib2/analysis/RegisterType;->INTEGER_TYPE:Lorg/jf/dexlib2/analysis/RegisterType;

    invoke-direct {p0, p1, v0, v2}, Lorg/jf/dexlib2/analysis/MethodAnalyzer;->analyzeBinary2AddrOp(Lorg/jf/dexlib2/analysis/AnalyzedInstruction;Lorg/jf/dexlib2/analysis/RegisterType;Z)V

    return v2

    .line 935
    :pswitch_16
    sget-object v0, Lorg/jf/dexlib2/analysis/RegisterType;->INTEGER_TYPE:Lorg/jf/dexlib2/analysis/RegisterType;

    invoke-direct {p0, p1, v0, v1}, Lorg/jf/dexlib2/analysis/MethodAnalyzer;->analyzeBinary2AddrOp(Lorg/jf/dexlib2/analysis/AnalyzedInstruction;Lorg/jf/dexlib2/analysis/RegisterType;Z)V

    return v2

    .line 925
    :pswitch_17
    sget-object v0, Lorg/jf/dexlib2/analysis/RegisterType;->DOUBLE_LO_TYPE:Lorg/jf/dexlib2/analysis/RegisterType;

    invoke-direct {p0, p1, v0, v1}, Lorg/jf/dexlib2/analysis/MethodAnalyzer;->analyzeBinaryOp(Lorg/jf/dexlib2/analysis/AnalyzedInstruction;Lorg/jf/dexlib2/analysis/RegisterType;Z)V

    return v2

    .line 918
    :pswitch_18
    sget-object v0, Lorg/jf/dexlib2/analysis/RegisterType;->FLOAT_TYPE:Lorg/jf/dexlib2/analysis/RegisterType;

    invoke-direct {p0, p1, v0, v1}, Lorg/jf/dexlib2/analysis/MethodAnalyzer;->analyzeBinaryOp(Lorg/jf/dexlib2/analysis/AnalyzedInstruction;Lorg/jf/dexlib2/analysis/RegisterType;Z)V

    return v2

    .line 911
    :pswitch_19
    sget-object v0, Lorg/jf/dexlib2/analysis/RegisterType;->LONG_LO_TYPE:Lorg/jf/dexlib2/analysis/RegisterType;

    invoke-direct {p0, p1, v0, v1}, Lorg/jf/dexlib2/analysis/MethodAnalyzer;->analyzeBinaryOp(Lorg/jf/dexlib2/analysis/AnalyzedInstruction;Lorg/jf/dexlib2/analysis/RegisterType;Z)V

    return v2

    .line 898
    :pswitch_1a
    sget-object v0, Lorg/jf/dexlib2/analysis/RegisterType;->INTEGER_TYPE:Lorg/jf/dexlib2/analysis/RegisterType;

    invoke-direct {p0, p1, v0, v2}, Lorg/jf/dexlib2/analysis/MethodAnalyzer;->analyzeBinaryOp(Lorg/jf/dexlib2/analysis/AnalyzedInstruction;Lorg/jf/dexlib2/analysis/RegisterType;Z)V

    return v2

    .line 893
    :pswitch_1b
    sget-object v0, Lorg/jf/dexlib2/analysis/RegisterType;->INTEGER_TYPE:Lorg/jf/dexlib2/analysis/RegisterType;

    invoke-direct {p0, p1, v0, v1}, Lorg/jf/dexlib2/analysis/MethodAnalyzer;->analyzeBinaryOp(Lorg/jf/dexlib2/analysis/AnalyzedInstruction;Lorg/jf/dexlib2/analysis/RegisterType;Z)V

    return v2

    .line 883
    :pswitch_1c
    sget-object v0, Lorg/jf/dexlib2/analysis/RegisterType;->SHORT_TYPE:Lorg/jf/dexlib2/analysis/RegisterType;

    invoke-direct {p0, p1, v0}, Lorg/jf/dexlib2/analysis/MethodAnalyzer;->analyzeUnaryOp(Lorg/jf/dexlib2/analysis/AnalyzedInstruction;Lorg/jf/dexlib2/analysis/RegisterType;)V

    return v2

    .line 880
    :pswitch_1d
    sget-object v0, Lorg/jf/dexlib2/analysis/RegisterType;->CHAR_TYPE:Lorg/jf/dexlib2/analysis/RegisterType;

    invoke-direct {p0, p1, v0}, Lorg/jf/dexlib2/analysis/MethodAnalyzer;->analyzeUnaryOp(Lorg/jf/dexlib2/analysis/AnalyzedInstruction;Lorg/jf/dexlib2/analysis/RegisterType;)V

    return v2

    .line 877
    :pswitch_1e
    sget-object v0, Lorg/jf/dexlib2/analysis/RegisterType;->BYTE_TYPE:Lorg/jf/dexlib2/analysis/RegisterType;

    invoke-direct {p0, p1, v0}, Lorg/jf/dexlib2/analysis/MethodAnalyzer;->analyzeUnaryOp(Lorg/jf/dexlib2/analysis/AnalyzedInstruction;Lorg/jf/dexlib2/analysis/RegisterType;)V

    return v2

    .line 874
    :pswitch_1f
    sget-object v0, Lorg/jf/dexlib2/analysis/RegisterType;->LONG_LO_TYPE:Lorg/jf/dexlib2/analysis/RegisterType;

    invoke-direct {p0, p1, v0}, Lorg/jf/dexlib2/analysis/MethodAnalyzer;->analyzeUnaryOp(Lorg/jf/dexlib2/analysis/AnalyzedInstruction;Lorg/jf/dexlib2/analysis/RegisterType;)V

    return v2

    .line 871
    :pswitch_20
    sget-object v0, Lorg/jf/dexlib2/analysis/RegisterType;->DOUBLE_LO_TYPE:Lorg/jf/dexlib2/analysis/RegisterType;

    invoke-direct {p0, p1, v0}, Lorg/jf/dexlib2/analysis/MethodAnalyzer;->analyzeUnaryOp(Lorg/jf/dexlib2/analysis/AnalyzedInstruction;Lorg/jf/dexlib2/analysis/RegisterType;)V

    return v2

    .line 868
    :pswitch_21
    sget-object v0, Lorg/jf/dexlib2/analysis/RegisterType;->LONG_LO_TYPE:Lorg/jf/dexlib2/analysis/RegisterType;

    invoke-direct {p0, p1, v0}, Lorg/jf/dexlib2/analysis/MethodAnalyzer;->analyzeUnaryOp(Lorg/jf/dexlib2/analysis/AnalyzedInstruction;Lorg/jf/dexlib2/analysis/RegisterType;)V

    return v2

    .line 865
    :pswitch_22
    sget-object v0, Lorg/jf/dexlib2/analysis/RegisterType;->INTEGER_TYPE:Lorg/jf/dexlib2/analysis/RegisterType;

    invoke-direct {p0, p1, v0}, Lorg/jf/dexlib2/analysis/MethodAnalyzer;->analyzeUnaryOp(Lorg/jf/dexlib2/analysis/AnalyzedInstruction;Lorg/jf/dexlib2/analysis/RegisterType;)V

    return v2

    .line 862
    :pswitch_23
    sget-object v0, Lorg/jf/dexlib2/analysis/RegisterType;->DOUBLE_LO_TYPE:Lorg/jf/dexlib2/analysis/RegisterType;

    invoke-direct {p0, p1, v0}, Lorg/jf/dexlib2/analysis/MethodAnalyzer;->analyzeUnaryOp(Lorg/jf/dexlib2/analysis/AnalyzedInstruction;Lorg/jf/dexlib2/analysis/RegisterType;)V

    return v2

    .line 859
    :pswitch_24
    sget-object v0, Lorg/jf/dexlib2/analysis/RegisterType;->FLOAT_TYPE:Lorg/jf/dexlib2/analysis/RegisterType;

    invoke-direct {p0, p1, v0}, Lorg/jf/dexlib2/analysis/MethodAnalyzer;->analyzeUnaryOp(Lorg/jf/dexlib2/analysis/AnalyzedInstruction;Lorg/jf/dexlib2/analysis/RegisterType;)V

    return v2

    .line 855
    :pswitch_25
    sget-object v0, Lorg/jf/dexlib2/analysis/RegisterType;->INTEGER_TYPE:Lorg/jf/dexlib2/analysis/RegisterType;

    invoke-direct {p0, p1, v0}, Lorg/jf/dexlib2/analysis/MethodAnalyzer;->analyzeUnaryOp(Lorg/jf/dexlib2/analysis/AnalyzedInstruction;Lorg/jf/dexlib2/analysis/RegisterType;)V

    return v2

    .line 851
    :pswitch_26
    sget-object v0, Lorg/jf/dexlib2/analysis/RegisterType;->DOUBLE_LO_TYPE:Lorg/jf/dexlib2/analysis/RegisterType;

    invoke-direct {p0, p1, v0}, Lorg/jf/dexlib2/analysis/MethodAnalyzer;->analyzeUnaryOp(Lorg/jf/dexlib2/analysis/AnalyzedInstruction;Lorg/jf/dexlib2/analysis/RegisterType;)V

    return v2

    .line 848
    :pswitch_27
    sget-object v0, Lorg/jf/dexlib2/analysis/RegisterType;->FLOAT_TYPE:Lorg/jf/dexlib2/analysis/RegisterType;

    invoke-direct {p0, p1, v0}, Lorg/jf/dexlib2/analysis/MethodAnalyzer;->analyzeUnaryOp(Lorg/jf/dexlib2/analysis/AnalyzedInstruction;Lorg/jf/dexlib2/analysis/RegisterType;)V

    return v2

    .line 845
    :pswitch_28
    sget-object v0, Lorg/jf/dexlib2/analysis/RegisterType;->LONG_LO_TYPE:Lorg/jf/dexlib2/analysis/RegisterType;

    invoke-direct {p0, p1, v0}, Lorg/jf/dexlib2/analysis/MethodAnalyzer;->analyzeUnaryOp(Lorg/jf/dexlib2/analysis/AnalyzedInstruction;Lorg/jf/dexlib2/analysis/RegisterType;)V

    return v2

    .line 842
    :pswitch_29
    sget-object v0, Lorg/jf/dexlib2/analysis/RegisterType;->DOUBLE_LO_TYPE:Lorg/jf/dexlib2/analysis/RegisterType;

    invoke-direct {p0, p1, v0}, Lorg/jf/dexlib2/analysis/MethodAnalyzer;->analyzeUnaryOp(Lorg/jf/dexlib2/analysis/AnalyzedInstruction;Lorg/jf/dexlib2/analysis/RegisterType;)V

    return v2

    .line 839
    :pswitch_2a
    sget-object v0, Lorg/jf/dexlib2/analysis/RegisterType;->FLOAT_TYPE:Lorg/jf/dexlib2/analysis/RegisterType;

    invoke-direct {p0, p1, v0}, Lorg/jf/dexlib2/analysis/MethodAnalyzer;->analyzeUnaryOp(Lorg/jf/dexlib2/analysis/AnalyzedInstruction;Lorg/jf/dexlib2/analysis/RegisterType;)V

    return v2

    .line 836
    :pswitch_2b
    sget-object v0, Lorg/jf/dexlib2/analysis/RegisterType;->LONG_LO_TYPE:Lorg/jf/dexlib2/analysis/RegisterType;

    invoke-direct {p0, p1, v0}, Lorg/jf/dexlib2/analysis/MethodAnalyzer;->analyzeUnaryOp(Lorg/jf/dexlib2/analysis/AnalyzedInstruction;Lorg/jf/dexlib2/analysis/RegisterType;)V

    return v2

    .line 832
    :pswitch_2c
    sget-object v0, Lorg/jf/dexlib2/analysis/RegisterType;->INTEGER_TYPE:Lorg/jf/dexlib2/analysis/RegisterType;

    invoke-direct {p0, p1, v0}, Lorg/jf/dexlib2/analysis/MethodAnalyzer;->analyzeUnaryOp(Lorg/jf/dexlib2/analysis/AnalyzedInstruction;Lorg/jf/dexlib2/analysis/RegisterType;)V

    :pswitch_2d
    return v2

    .line 823
    :pswitch_2e
    invoke-direct {p0, p1}, Lorg/jf/dexlib2/analysis/MethodAnalyzer;->analyzeInvokeDirectRange(Lorg/jf/dexlib2/analysis/AnalyzedInstruction;)V

    return v2

    .line 820
    :pswitch_2f
    invoke-direct {p0, p1, v2}, Lorg/jf/dexlib2/analysis/MethodAnalyzer;->analyzeInvokeVirtual(Lorg/jf/dexlib2/analysis/AnalyzedInstruction;Z)Z

    return v2

    .line 817
    :pswitch_30
    invoke-direct {p0, p1, v2}, Lorg/jf/dexlib2/analysis/MethodAnalyzer;->analyzeInvokeVirtual(Lorg/jf/dexlib2/analysis/AnalyzedInstruction;Z)Z

    :pswitch_31
    return v2

    .line 809
    :pswitch_32
    invoke-direct {p0, p1}, Lorg/jf/dexlib2/analysis/MethodAnalyzer;->analyzeInvokeDirect(Lorg/jf/dexlib2/analysis/AnalyzedInstruction;)V

    return v2

    .line 806
    :pswitch_33
    invoke-direct {p0, p1, v1}, Lorg/jf/dexlib2/analysis/MethodAnalyzer;->analyzeInvokeVirtual(Lorg/jf/dexlib2/analysis/AnalyzedInstruction;Z)Z

    return v2

    .line 803
    :pswitch_34
    invoke-direct {p0, p1, v1}, Lorg/jf/dexlib2/analysis/MethodAnalyzer;->analyzeInvokeVirtual(Lorg/jf/dexlib2/analysis/AnalyzedInstruction;Z)Z

    :pswitch_35
    return v2

    .line 792
    :pswitch_36
    invoke-direct {p0, p1}, Lorg/jf/dexlib2/analysis/MethodAnalyzer;->analyzeIgetSgetWideObject(Lorg/jf/dexlib2/analysis/AnalyzedInstruction;)V

    return v2

    .line 788
    :pswitch_37
    sget-object v0, Lorg/jf/dexlib2/analysis/RegisterType;->SHORT_TYPE:Lorg/jf/dexlib2/analysis/RegisterType;

    invoke-direct {p0, p1, v0}, Lorg/jf/dexlib2/analysis/MethodAnalyzer;->analyze32BitPrimitiveIgetSget(Lorg/jf/dexlib2/analysis/AnalyzedInstruction;Lorg/jf/dexlib2/analysis/RegisterType;)V

    return v2

    .line 785
    :pswitch_38
    sget-object v0, Lorg/jf/dexlib2/analysis/RegisterType;->CHAR_TYPE:Lorg/jf/dexlib2/analysis/RegisterType;

    invoke-direct {p0, p1, v0}, Lorg/jf/dexlib2/analysis/MethodAnalyzer;->analyze32BitPrimitiveIgetSget(Lorg/jf/dexlib2/analysis/AnalyzedInstruction;Lorg/jf/dexlib2/analysis/RegisterType;)V

    return v2

    .line 782
    :pswitch_39
    sget-object v0, Lorg/jf/dexlib2/analysis/RegisterType;->BYTE_TYPE:Lorg/jf/dexlib2/analysis/RegisterType;

    invoke-direct {p0, p1, v0}, Lorg/jf/dexlib2/analysis/MethodAnalyzer;->analyze32BitPrimitiveIgetSget(Lorg/jf/dexlib2/analysis/AnalyzedInstruction;Lorg/jf/dexlib2/analysis/RegisterType;)V

    return v2

    .line 779
    :pswitch_3a
    sget-object v0, Lorg/jf/dexlib2/analysis/RegisterType;->BOOLEAN_TYPE:Lorg/jf/dexlib2/analysis/RegisterType;

    invoke-direct {p0, p1, v0}, Lorg/jf/dexlib2/analysis/MethodAnalyzer;->analyze32BitPrimitiveIgetSget(Lorg/jf/dexlib2/analysis/AnalyzedInstruction;Lorg/jf/dexlib2/analysis/RegisterType;)V

    return v2

    .line 776
    :pswitch_3b
    sget-object v0, Lorg/jf/dexlib2/analysis/RegisterType;->INTEGER_TYPE:Lorg/jf/dexlib2/analysis/RegisterType;

    invoke-direct {p0, p1, v0}, Lorg/jf/dexlib2/analysis/MethodAnalyzer;->analyze32BitPrimitiveIgetSget(Lorg/jf/dexlib2/analysis/AnalyzedInstruction;Lorg/jf/dexlib2/analysis/RegisterType;)V

    :pswitch_3c
    return v2

    .line 765
    :pswitch_3d
    invoke-direct {p0, p1}, Lorg/jf/dexlib2/analysis/MethodAnalyzer;->analyzeIgetSgetWideObject(Lorg/jf/dexlib2/analysis/AnalyzedInstruction;)V

    return v2

    .line 761
    :pswitch_3e
    sget-object v0, Lorg/jf/dexlib2/analysis/RegisterType;->SHORT_TYPE:Lorg/jf/dexlib2/analysis/RegisterType;

    invoke-direct {p0, p1, v0}, Lorg/jf/dexlib2/analysis/MethodAnalyzer;->analyze32BitPrimitiveIgetSget(Lorg/jf/dexlib2/analysis/AnalyzedInstruction;Lorg/jf/dexlib2/analysis/RegisterType;)V

    return v2

    .line 758
    :pswitch_3f
    sget-object v0, Lorg/jf/dexlib2/analysis/RegisterType;->CHAR_TYPE:Lorg/jf/dexlib2/analysis/RegisterType;

    invoke-direct {p0, p1, v0}, Lorg/jf/dexlib2/analysis/MethodAnalyzer;->analyze32BitPrimitiveIgetSget(Lorg/jf/dexlib2/analysis/AnalyzedInstruction;Lorg/jf/dexlib2/analysis/RegisterType;)V

    return v2

    .line 755
    :pswitch_40
    sget-object v0, Lorg/jf/dexlib2/analysis/RegisterType;->BYTE_TYPE:Lorg/jf/dexlib2/analysis/RegisterType;

    invoke-direct {p0, p1, v0}, Lorg/jf/dexlib2/analysis/MethodAnalyzer;->analyze32BitPrimitiveIgetSget(Lorg/jf/dexlib2/analysis/AnalyzedInstruction;Lorg/jf/dexlib2/analysis/RegisterType;)V

    return v2

    .line 752
    :pswitch_41
    sget-object v0, Lorg/jf/dexlib2/analysis/RegisterType;->BOOLEAN_TYPE:Lorg/jf/dexlib2/analysis/RegisterType;

    invoke-direct {p0, p1, v0}, Lorg/jf/dexlib2/analysis/MethodAnalyzer;->analyze32BitPrimitiveIgetSget(Lorg/jf/dexlib2/analysis/AnalyzedInstruction;Lorg/jf/dexlib2/analysis/RegisterType;)V

    return v2

    .line 749
    :pswitch_42
    sget-object v0, Lorg/jf/dexlib2/analysis/RegisterType;->INTEGER_TYPE:Lorg/jf/dexlib2/analysis/RegisterType;

    invoke-direct {p0, p1, v0}, Lorg/jf/dexlib2/analysis/MethodAnalyzer;->analyze32BitPrimitiveIgetSget(Lorg/jf/dexlib2/analysis/AnalyzedInstruction;Lorg/jf/dexlib2/analysis/RegisterType;)V

    :pswitch_43
    return v2

    .line 738
    :pswitch_44
    invoke-direct {p0, p1}, Lorg/jf/dexlib2/analysis/MethodAnalyzer;->analyzeAgetObject(Lorg/jf/dexlib2/analysis/AnalyzedInstruction;)V

    return v2

    .line 735
    :pswitch_45
    invoke-direct {p0, p1}, Lorg/jf/dexlib2/analysis/MethodAnalyzer;->analyzeAgetWide(Lorg/jf/dexlib2/analysis/AnalyzedInstruction;)V

    return v2

    .line 732
    :pswitch_46
    sget-object v0, Lorg/jf/dexlib2/analysis/RegisterType;->SHORT_TYPE:Lorg/jf/dexlib2/analysis/RegisterType;

    invoke-direct {p0, p1, v0}, Lorg/jf/dexlib2/analysis/MethodAnalyzer;->analyze32BitPrimitiveAget(Lorg/jf/dexlib2/analysis/AnalyzedInstruction;Lorg/jf/dexlib2/analysis/RegisterType;)V

    return v2

    .line 729
    :pswitch_47
    sget-object v0, Lorg/jf/dexlib2/analysis/RegisterType;->CHAR_TYPE:Lorg/jf/dexlib2/analysis/RegisterType;

    invoke-direct {p0, p1, v0}, Lorg/jf/dexlib2/analysis/MethodAnalyzer;->analyze32BitPrimitiveAget(Lorg/jf/dexlib2/analysis/AnalyzedInstruction;Lorg/jf/dexlib2/analysis/RegisterType;)V

    return v2

    .line 726
    :pswitch_48
    sget-object v0, Lorg/jf/dexlib2/analysis/RegisterType;->BYTE_TYPE:Lorg/jf/dexlib2/analysis/RegisterType;

    invoke-direct {p0, p1, v0}, Lorg/jf/dexlib2/analysis/MethodAnalyzer;->analyze32BitPrimitiveAget(Lorg/jf/dexlib2/analysis/AnalyzedInstruction;Lorg/jf/dexlib2/analysis/RegisterType;)V

    return v2

    .line 723
    :pswitch_49
    sget-object v0, Lorg/jf/dexlib2/analysis/RegisterType;->BOOLEAN_TYPE:Lorg/jf/dexlib2/analysis/RegisterType;

    invoke-direct {p0, p1, v0}, Lorg/jf/dexlib2/analysis/MethodAnalyzer;->analyze32BitPrimitiveAget(Lorg/jf/dexlib2/analysis/AnalyzedInstruction;Lorg/jf/dexlib2/analysis/RegisterType;)V

    return v2

    .line 720
    :pswitch_4a
    sget-object v0, Lorg/jf/dexlib2/analysis/RegisterType;->INTEGER_TYPE:Lorg/jf/dexlib2/analysis/RegisterType;

    invoke-direct {p0, p1, v0}, Lorg/jf/dexlib2/analysis/MethodAnalyzer;->analyze32BitPrimitiveAget(Lorg/jf/dexlib2/analysis/AnalyzedInstruction;Lorg/jf/dexlib2/analysis/RegisterType;)V

    return v2

    .line 717
    :pswitch_4b
    invoke-direct {p0, p1}, Lorg/jf/dexlib2/analysis/MethodAnalyzer;->analyzeIfEqzNez(Lorg/jf/dexlib2/analysis/AnalyzedInstruction;)V

    :pswitch_4c
    return v2

    .line 702
    :pswitch_4d
    invoke-direct {p0, p1}, Lorg/jf/dexlib2/analysis/MethodAnalyzer;->analyzeFloatWideCmp(Lorg/jf/dexlib2/analysis/AnalyzedInstruction;)V

    :pswitch_4e
    return v2

    .line 682
    :pswitch_4f
    invoke-direct {p0, p1}, Lorg/jf/dexlib2/analysis/MethodAnalyzer;->analyzeNewArray(Lorg/jf/dexlib2/analysis/AnalyzedInstruction;)V

    return v2

    .line 679
    :pswitch_50
    invoke-direct {p0, p1}, Lorg/jf/dexlib2/analysis/MethodAnalyzer;->analyzeNewInstance(Lorg/jf/dexlib2/analysis/AnalyzedInstruction;)V

    return v2

    .line 676
    :pswitch_51
    invoke-direct {p0, p1}, Lorg/jf/dexlib2/analysis/MethodAnalyzer;->analyzeArrayLength(Lorg/jf/dexlib2/analysis/AnalyzedInstruction;)V

    return v2

    .line 673
    :pswitch_52
    invoke-direct {p0, p1}, Lorg/jf/dexlib2/analysis/MethodAnalyzer;->analyzeInstanceOf(Lorg/jf/dexlib2/analysis/AnalyzedInstruction;)V

    return v2

    .line 670
    :pswitch_53
    invoke-direct {p0, p1}, Lorg/jf/dexlib2/analysis/MethodAnalyzer;->analyzeCheckCast(Lorg/jf/dexlib2/analysis/AnalyzedInstruction;)V

    :pswitch_54
    return v2

    .line 664
    :pswitch_55
    invoke-direct {p0, p1}, Lorg/jf/dexlib2/analysis/MethodAnalyzer;->analyzeConstClass(Lorg/jf/dexlib2/analysis/AnalyzedInstruction;)V

    return v2

    .line 661
    :pswitch_56
    invoke-direct {p0, p1}, Lorg/jf/dexlib2/analysis/MethodAnalyzer;->analyzeConstString(Lorg/jf/dexlib2/analysis/AnalyzedInstruction;)V

    return v2

    .line 657
    :pswitch_57
    invoke-direct {p0, p1}, Lorg/jf/dexlib2/analysis/MethodAnalyzer;->analyzeWideConst(Lorg/jf/dexlib2/analysis/AnalyzedInstruction;)V

    return v2

    .line 651
    :pswitch_58
    invoke-direct {p0, p1}, Lorg/jf/dexlib2/analysis/MethodAnalyzer;->analyzeConst(Lorg/jf/dexlib2/analysis/AnalyzedInstruction;)V

    return v2

    .line 645
    :pswitch_59
    invoke-direct {p0, p1}, Lorg/jf/dexlib2/analysis/MethodAnalyzer;->analyzeOdexReturnVoid(Lorg/jf/dexlib2/analysis/AnalyzedInstruction;)V

    :pswitch_5a
    return v2

    .line 636
    :pswitch_5b
    invoke-direct {p0, p1}, Lorg/jf/dexlib2/analysis/MethodAnalyzer;->analyzeMoveException(Lorg/jf/dexlib2/analysis/AnalyzedInstruction;)V

    return v2

    .line 633
    :pswitch_5c
    invoke-direct {p0, p1}, Lorg/jf/dexlib2/analysis/MethodAnalyzer;->analyzeMoveResult(Lorg/jf/dexlib2/analysis/AnalyzedInstruction;)V

    return v2

    .line 628
    :pswitch_5d
    invoke-direct {p0, p1}, Lorg/jf/dexlib2/analysis/MethodAnalyzer;->analyzeMove(Lorg/jf/dexlib2/analysis/AnalyzedInstruction;)V

    :pswitch_5e
    return v2

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_5e
        :pswitch_5d
        :pswitch_5d
        :pswitch_5d
        :pswitch_5d
        :pswitch_5d
        :pswitch_5d
        :pswitch_5d
        :pswitch_5d
        :pswitch_5d
        :pswitch_5c
        :pswitch_5c
        :pswitch_5c
        :pswitch_5b
        :pswitch_5a
        :pswitch_5a
        :pswitch_5a
        :pswitch_5a
        :pswitch_59
        :pswitch_59
        :pswitch_58
        :pswitch_58
        :pswitch_58
        :pswitch_58
        :pswitch_57
        :pswitch_57
        :pswitch_57
        :pswitch_57
        :pswitch_56
        :pswitch_56
        :pswitch_55
        :pswitch_54
        :pswitch_54
        :pswitch_53
        :pswitch_52
        :pswitch_51
        :pswitch_50
        :pswitch_4f
        :pswitch_4e
        :pswitch_4e
        :pswitch_4e
        :pswitch_4e
        :pswitch_4e
        :pswitch_4e
        :pswitch_4e
        :pswitch_4e
        :pswitch_4e
        :pswitch_4d
        :pswitch_4d
        :pswitch_4d
        :pswitch_4d
        :pswitch_4d
        :pswitch_4c
        :pswitch_4c
        :pswitch_4c
        :pswitch_4c
        :pswitch_4c
        :pswitch_4c
        :pswitch_4c
        :pswitch_4c
        :pswitch_4c
        :pswitch_4c
        :pswitch_4b
        :pswitch_4b
        :pswitch_4a
        :pswitch_49
        :pswitch_48
        :pswitch_47
        :pswitch_46
        :pswitch_45
        :pswitch_44
        :pswitch_43
        :pswitch_43
        :pswitch_43
        :pswitch_43
        :pswitch_43
        :pswitch_43
        :pswitch_43
        :pswitch_42
        :pswitch_41
        :pswitch_40
        :pswitch_3f
        :pswitch_3e
        :pswitch_3d
        :pswitch_3d
        :pswitch_3c
        :pswitch_3c
        :pswitch_3c
        :pswitch_3c
        :pswitch_3c
        :pswitch_3c
        :pswitch_3c
        :pswitch_3b
        :pswitch_3a
        :pswitch_39
        :pswitch_38
        :pswitch_37
        :pswitch_36
        :pswitch_36
        :pswitch_35
        :pswitch_35
        :pswitch_35
        :pswitch_35
        :pswitch_35
        :pswitch_35
        :pswitch_35
        :pswitch_34
        :pswitch_33
        :pswitch_32
        :pswitch_31
        :pswitch_31
        :pswitch_30
        :pswitch_2f
        :pswitch_2e
        :pswitch_2d
        :pswitch_2d
        :pswitch_2c
        :pswitch_2c
        :pswitch_2b
        :pswitch_2b
        :pswitch_2a
        :pswitch_29
        :pswitch_28
        :pswitch_27
        :pswitch_26
        :pswitch_25
        :pswitch_25
        :pswitch_24
        :pswitch_24
        :pswitch_23
        :pswitch_22
        :pswitch_21
        :pswitch_20
        :pswitch_1f
        :pswitch_1e
        :pswitch_1d
        :pswitch_1c
        :pswitch_1b
        :pswitch_1b
        :pswitch_1b
        :pswitch_1b
        :pswitch_1b
        :pswitch_1b
        :pswitch_1b
        :pswitch_1b
        :pswitch_1a
        :pswitch_1a
        :pswitch_1a
        :pswitch_19
        :pswitch_19
        :pswitch_19
        :pswitch_19
        :pswitch_19
        :pswitch_19
        :pswitch_19
        :pswitch_19
        :pswitch_19
        :pswitch_19
        :pswitch_19
        :pswitch_18
        :pswitch_18
        :pswitch_18
        :pswitch_18
        :pswitch_18
        :pswitch_17
        :pswitch_17
        :pswitch_17
        :pswitch_17
        :pswitch_17
        :pswitch_16
        :pswitch_16
        :pswitch_16
        :pswitch_16
        :pswitch_16
        :pswitch_16
        :pswitch_16
        :pswitch_16
        :pswitch_15
        :pswitch_15
        :pswitch_15
        :pswitch_14
        :pswitch_14
        :pswitch_14
        :pswitch_14
        :pswitch_14
        :pswitch_14
        :pswitch_14
        :pswitch_14
        :pswitch_14
        :pswitch_14
        :pswitch_14
        :pswitch_13
        :pswitch_13
        :pswitch_13
        :pswitch_13
        :pswitch_13
        :pswitch_12
        :pswitch_12
        :pswitch_12
        :pswitch_12
        :pswitch_12
        :pswitch_11
        :pswitch_11
        :pswitch_11
        :pswitch_11
        :pswitch_11
        :pswitch_10
        :pswitch_10
        :pswitch_10
        :pswitch_f
        :pswitch_f
        :pswitch_f
        :pswitch_f
        :pswitch_f
        :pswitch_f
        :pswitch_e
        :pswitch_e
        :pswitch_e
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_b
        :pswitch_b
        :pswitch_b
        :pswitch_b
        :pswitch_b
        :pswitch_b
        :pswitch_b
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
        :pswitch_0
        :pswitch_0
    .end packed-switch
.end method

.method private analyzeInvokeDirect(Lorg/jf/dexlib2/analysis/AnalyzedInstruction;)V
    .locals 1

    .line 1410
    iget-object v0, p1, Lorg/jf/dexlib2/analysis/AnalyzedInstruction;->instruction:Lorg/jf/dexlib2/iface/instruction/Instruction;

    check-cast v0, Lorg/jf/dexlib2/iface/instruction/FiveRegisterInstruction;

    .line 1411
    invoke-interface {v0}, Lorg/jf/dexlib2/iface/instruction/FiveRegisterInstruction;->getRegisterC()I

    move-result v0

    invoke-direct {p0, p1, v0}, Lorg/jf/dexlib2/analysis/MethodAnalyzer;->analyzeInvokeDirectCommon(Lorg/jf/dexlib2/analysis/AnalyzedInstruction;I)V

    return-void
.end method

.method private analyzeInvokeDirectCommon(Lorg/jf/dexlib2/analysis/AnalyzedInstruction;I)V
    .locals 4

    .line 1429
    invoke-virtual {p1}, Lorg/jf/dexlib2/analysis/AnalyzedInstruction;->isInvokeInit()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 1430
    invoke-virtual {p1, p2}, Lorg/jf/dexlib2/analysis/AnalyzedInstruction;->getPreInstructionRegisterType(I)Lorg/jf/dexlib2/analysis/RegisterType;

    move-result-object p2

    .line 1431
    iget-byte v0, p2, Lorg/jf/dexlib2/analysis/RegisterType;->category:B

    const/16 v1, 0x10

    if-eq v0, v1, :cond_0

    iget-byte v0, p2, Lorg/jf/dexlib2/analysis/RegisterType;->category:B

    const/16 v1, 0x11

    if-eq v0, v1, :cond_0

    return-void

    :cond_0
    const/16 v0, 0x12

    .line 1436
    iget-object v1, p2, Lorg/jf/dexlib2/analysis/RegisterType;->type:Lorg/jf/dexlib2/analysis/TypeProto;

    invoke-static {v0, v1}, Lorg/jf/dexlib2/analysis/RegisterType;->getRegisterType(BLorg/jf/dexlib2/analysis/TypeProto;)Lorg/jf/dexlib2/analysis/RegisterType;

    move-result-object v0

    .line 1438
    invoke-virtual {p1}, Lorg/jf/dexlib2/analysis/AnalyzedInstruction;->getSetRegisters()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    .line 1439
    invoke-virtual {p1, v2}, Lorg/jf/dexlib2/analysis/AnalyzedInstruction;->getPreInstructionRegisterType(I)Lorg/jf/dexlib2/analysis/RegisterType;

    move-result-object v3

    if-ne v3, p2, :cond_1

    .line 1442
    invoke-direct {p0, p1, v2, v0}, Lorg/jf/dexlib2/analysis/MethodAnalyzer;->setPostRegisterTypeAndPropagateChanges(Lorg/jf/dexlib2/analysis/AnalyzedInstruction;ILorg/jf/dexlib2/analysis/RegisterType;)V

    goto :goto_0

    .line 1445
    :cond_1
    invoke-direct {p0, p1, v2, v3}, Lorg/jf/dexlib2/analysis/MethodAnalyzer;->setPostRegisterTypeAndPropagateChanges(Lorg/jf/dexlib2/analysis/AnalyzedInstruction;ILorg/jf/dexlib2/analysis/RegisterType;)V

    goto :goto_0

    :cond_2
    return-void
.end method

.method private analyzeInvokeDirectEmpty(Lorg/jf/dexlib2/analysis/AnalyzedInstruction;)V
    .locals 1

    const/4 v0, 0x1

    .line 1635
    invoke-direct {p0, p1, v0}, Lorg/jf/dexlib2/analysis/MethodAnalyzer;->analyzeInvokeDirectEmpty(Lorg/jf/dexlib2/analysis/AnalyzedInstruction;Z)V

    return-void
.end method

.method private analyzeInvokeDirectEmpty(Lorg/jf/dexlib2/analysis/AnalyzedInstruction;Z)V
    .locals 10

    .line 1639
    iget-object v0, p1, Lorg/jf/dexlib2/analysis/AnalyzedInstruction;->instruction:Lorg/jf/dexlib2/iface/instruction/Instruction;

    check-cast v0, Lorg/jf/dexlib2/iface/instruction/formats/Instruction35c;

    .line 1641
    new-instance v1, Lorg/jf/dexlib2/immutable/instruction/ImmutableInstruction35c;

    sget-object v2, Lorg/jf/dexlib2/Opcode;->INVOKE_DIRECT:Lorg/jf/dexlib2/Opcode;

    .line 1642
    invoke-interface {v0}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction35c;->getRegisterCount()I

    move-result v3

    invoke-interface {v0}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction35c;->getRegisterC()I

    move-result v4

    invoke-interface {v0}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction35c;->getRegisterD()I

    move-result v5

    .line 1643
    invoke-interface {v0}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction35c;->getRegisterE()I

    move-result v6

    invoke-interface {v0}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction35c;->getRegisterF()I

    move-result v7

    invoke-interface {v0}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction35c;->getRegisterG()I

    move-result v8

    .line 1644
    invoke-interface {v0}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction35c;->getReference()Lorg/jf/dexlib2/iface/reference/Reference;

    move-result-object v9

    invoke-direct/range {v1 .. v9}, Lorg/jf/dexlib2/immutable/instruction/ImmutableInstruction35c;-><init>(Lorg/jf/dexlib2/Opcode;IIIIIILorg/jf/dexlib2/iface/reference/Reference;)V

    .line 1646
    invoke-virtual {p1, v1}, Lorg/jf/dexlib2/analysis/AnalyzedInstruction;->setDeodexedInstruction(Lorg/jf/dexlib2/iface/instruction/Instruction;)V

    if-eqz p2, :cond_0

    .line 1649
    invoke-direct {p0, p1}, Lorg/jf/dexlib2/analysis/MethodAnalyzer;->analyzeInstruction(Lorg/jf/dexlib2/analysis/AnalyzedInstruction;)Z

    :cond_0
    return-void
.end method

.method private analyzeInvokeDirectRange(Lorg/jf/dexlib2/analysis/AnalyzedInstruction;)V
    .locals 1

    .line 1415
    iget-object v0, p1, Lorg/jf/dexlib2/analysis/AnalyzedInstruction;->instruction:Lorg/jf/dexlib2/iface/instruction/Instruction;

    check-cast v0, Lorg/jf/dexlib2/iface/instruction/RegisterRangeInstruction;

    .line 1416
    invoke-interface {v0}, Lorg/jf/dexlib2/iface/instruction/RegisterRangeInstruction;->getStartRegister()I

    move-result v0

    invoke-direct {p0, p1, v0}, Lorg/jf/dexlib2/analysis/MethodAnalyzer;->analyzeInvokeDirectCommon(Lorg/jf/dexlib2/analysis/AnalyzedInstruction;I)V

    return-void
.end method

.method private analyzeInvokeObjectInitRange(Lorg/jf/dexlib2/analysis/AnalyzedInstruction;)V
    .locals 1

    const/4 v0, 0x1

    .line 1654
    invoke-direct {p0, p1, v0}, Lorg/jf/dexlib2/analysis/MethodAnalyzer;->analyzeInvokeObjectInitRange(Lorg/jf/dexlib2/analysis/AnalyzedInstruction;Z)V

    return-void
.end method

.method private analyzeInvokeObjectInitRange(Lorg/jf/dexlib2/analysis/AnalyzedInstruction;Z)V
    .locals 10

    .line 1658
    iget-object v0, p1, Lorg/jf/dexlib2/analysis/AnalyzedInstruction;->instruction:Lorg/jf/dexlib2/iface/instruction/Instruction;

    check-cast v0, Lorg/jf/dexlib2/iface/instruction/formats/Instruction3rc;

    .line 1662
    invoke-interface {v0}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction3rc;->getStartRegister()I

    move-result v4

    const/16 v1, 0x10

    const/4 v3, 0x1

    if-ge v4, v1, :cond_0

    .line 1668
    new-instance v1, Lorg/jf/dexlib2/immutable/instruction/ImmutableInstruction35c;

    sget-object v2, Lorg/jf/dexlib2/Opcode;->INVOKE_DIRECT:Lorg/jf/dexlib2/Opcode;

    const/4 v8, 0x0

    .line 1669
    invoke-interface {v0}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction3rc;->getReference()Lorg/jf/dexlib2/iface/reference/Reference;

    move-result-object v9

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    invoke-direct/range {v1 .. v9}, Lorg/jf/dexlib2/immutable/instruction/ImmutableInstruction35c;-><init>(Lorg/jf/dexlib2/Opcode;IIIIIILorg/jf/dexlib2/iface/reference/Reference;)V

    goto :goto_0

    .line 1671
    :cond_0
    new-instance v1, Lorg/jf/dexlib2/immutable/instruction/ImmutableInstruction3rc;

    sget-object v2, Lorg/jf/dexlib2/Opcode;->INVOKE_DIRECT_RANGE:Lorg/jf/dexlib2/Opcode;

    .line 1672
    invoke-interface {v0}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction3rc;->getReference()Lorg/jf/dexlib2/iface/reference/Reference;

    move-result-object v0

    invoke-direct {v1, v2, v4, v3, v0}, Lorg/jf/dexlib2/immutable/instruction/ImmutableInstruction3rc;-><init>(Lorg/jf/dexlib2/Opcode;IILorg/jf/dexlib2/iface/reference/Reference;)V

    .line 1675
    :goto_0
    invoke-virtual {p1, v1}, Lorg/jf/dexlib2/analysis/AnalyzedInstruction;->setDeodexedInstruction(Lorg/jf/dexlib2/iface/instruction/Instruction;)V

    if-eqz p2, :cond_1

    .line 1678
    invoke-direct {p0, p1}, Lorg/jf/dexlib2/analysis/MethodAnalyzer;->analyzeInstruction(Lorg/jf/dexlib2/analysis/AnalyzedInstruction;)Z

    :cond_1
    return-void
.end method

.method private analyzeInvokeVirtual(Lorg/jf/dexlib2/analysis/AnalyzedInstruction;Z)Z
    .locals 11

    .line 1749
    iget-boolean v0, p0, Lorg/jf/dexlib2/analysis/MethodAnalyzer;->normalizeVirtualMethods:Z

    const/4 v1, 0x1

    if-nez v0, :cond_0

    return v1

    :cond_0
    if-eqz p2, :cond_1

    .line 1754
    iget-object v0, p1, Lorg/jf/dexlib2/analysis/AnalyzedInstruction;->instruction:Lorg/jf/dexlib2/iface/instruction/Instruction;

    check-cast v0, Lorg/jf/dexlib2/iface/instruction/formats/Instruction3rc;

    .line 1755
    invoke-interface {v0}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction3rc;->getReference()Lorg/jf/dexlib2/iface/reference/Reference;

    move-result-object v0

    check-cast v0, Lorg/jf/dexlib2/iface/reference/MethodReference;

    goto :goto_0

    .line 1757
    :cond_1
    iget-object v0, p1, Lorg/jf/dexlib2/analysis/AnalyzedInstruction;->instruction:Lorg/jf/dexlib2/iface/instruction/Instruction;

    check-cast v0, Lorg/jf/dexlib2/iface/instruction/formats/Instruction35c;

    .line 1758
    invoke-interface {v0}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction35c;->getReference()Lorg/jf/dexlib2/iface/reference/Reference;

    move-result-object v0

    check-cast v0, Lorg/jf/dexlib2/iface/reference/MethodReference;

    .line 1761
    :goto_0
    invoke-direct {p0, v0}, Lorg/jf/dexlib2/analysis/MethodAnalyzer;->normalizeMethodReference(Lorg/jf/dexlib2/iface/reference/MethodReference;)Lorg/jf/dexlib2/iface/reference/MethodReference;

    move-result-object v10

    if-eqz v10, :cond_3

    .line 1763
    invoke-interface {v10, v0}, Lorg/jf/dexlib2/iface/reference/MethodReference;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_3

    if-eqz p2, :cond_2

    .line 1769
    iget-object p0, p1, Lorg/jf/dexlib2/analysis/AnalyzedInstruction;->instruction:Lorg/jf/dexlib2/iface/instruction/Instruction;

    check-cast p0, Lorg/jf/dexlib2/iface/instruction/formats/Instruction3rc;

    .line 1770
    new-instance p2, Lorg/jf/dexlib2/immutable/instruction/ImmutableInstruction3rc;

    invoke-interface {p0}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction3rc;->getOpcode()Lorg/jf/dexlib2/Opcode;

    move-result-object v0

    invoke-interface {p0}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction3rc;->getStartRegister()I

    move-result v2

    .line 1771
    invoke-interface {p0}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction3rc;->getRegisterCount()I

    move-result p0

    invoke-direct {p2, v0, v2, p0, v10}, Lorg/jf/dexlib2/immutable/instruction/ImmutableInstruction3rc;-><init>(Lorg/jf/dexlib2/Opcode;IILorg/jf/dexlib2/iface/reference/Reference;)V

    goto :goto_1

    .line 1773
    :cond_2
    iget-object p0, p1, Lorg/jf/dexlib2/analysis/AnalyzedInstruction;->instruction:Lorg/jf/dexlib2/iface/instruction/Instruction;

    check-cast p0, Lorg/jf/dexlib2/iface/instruction/formats/Instruction35c;

    .line 1774
    new-instance v2, Lorg/jf/dexlib2/immutable/instruction/ImmutableInstruction35c;

    invoke-interface {p0}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction35c;->getOpcode()Lorg/jf/dexlib2/Opcode;

    move-result-object v3

    invoke-interface {p0}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction35c;->getRegisterCount()I

    move-result v4

    .line 1775
    invoke-interface {p0}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction35c;->getRegisterC()I

    move-result v5

    invoke-interface {p0}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction35c;->getRegisterD()I

    move-result v6

    invoke-interface {p0}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction35c;->getRegisterE()I

    move-result v7

    .line 1776
    invoke-interface {p0}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction35c;->getRegisterF()I

    move-result v8

    invoke-interface {p0}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction35c;->getRegisterG()I

    move-result v9

    invoke-direct/range {v2 .. v10}, Lorg/jf/dexlib2/immutable/instruction/ImmutableInstruction35c;-><init>(Lorg/jf/dexlib2/Opcode;IIIIIILorg/jf/dexlib2/iface/reference/Reference;)V

    move-object p2, v2

    .line 1779
    :goto_1
    invoke-virtual {p1, p2}, Lorg/jf/dexlib2/analysis/AnalyzedInstruction;->setDeodexedInstruction(Lorg/jf/dexlib2/iface/instruction/Instruction;)V

    :cond_3
    return v1
.end method

.method private analyzeInvokeVirtualQuick(Lorg/jf/dexlib2/analysis/AnalyzedInstruction;ZZ)Z
    .locals 14

    if-eqz p3, :cond_0

    .line 1789
    iget-object v1, p1, Lorg/jf/dexlib2/analysis/AnalyzedInstruction;->instruction:Lorg/jf/dexlib2/iface/instruction/Instruction;

    check-cast v1, Lorg/jf/dexlib2/iface/instruction/formats/Instruction3rms;

    .line 1790
    invoke-interface {v1}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction3rms;->getVtableIndex()I

    move-result v2

    .line 1791
    invoke-interface {v1}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction3rms;->getStartRegister()I

    move-result v1

    goto :goto_0

    .line 1793
    :cond_0
    iget-object v1, p1, Lorg/jf/dexlib2/analysis/AnalyzedInstruction;->instruction:Lorg/jf/dexlib2/iface/instruction/Instruction;

    check-cast v1, Lorg/jf/dexlib2/iface/instruction/formats/Instruction35ms;

    .line 1794
    invoke-interface {v1}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction35ms;->getVtableIndex()I

    move-result v2

    .line 1795
    invoke-interface {v1}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction35ms;->getRegisterC()I

    move-result v1

    .line 1798
    :goto_0
    sget-object v3, Lorg/jf/dexlib2/analysis/MethodAnalyzer;->ReferenceOrUninitCategories:Ljava/util/BitSet;

    invoke-static {p1, v1, v3}, Lorg/jf/dexlib2/analysis/MethodAnalyzer;->getAndCheckSourceRegister(Lorg/jf/dexlib2/analysis/AnalyzedInstruction;ILjava/util/BitSet;)Lorg/jf/dexlib2/analysis/RegisterType;

    move-result-object v1

    .line 1800
    iget-object v3, v1, Lorg/jf/dexlib2/analysis/RegisterType;->type:Lorg/jf/dexlib2/analysis/TypeProto;

    .line 1802
    iget-byte v4, v1, Lorg/jf/dexlib2/analysis/RegisterType;->category:B

    const/4 v5, 0x2

    if-ne v4, v5, :cond_1

    const/4 p0, 0x0

    return p0

    :cond_1
    if-eqz p2, :cond_3

    .line 1811
    iget-object v4, p0, Lorg/jf/dexlib2/analysis/MethodAnalyzer;->classPath:Lorg/jf/dexlib2/analysis/ClassPath;

    iget-object v5, p0, Lorg/jf/dexlib2/analysis/MethodAnalyzer;->method:Lorg/jf/dexlib2/iface/Method;

    invoke-interface {v5}, Lorg/jf/dexlib2/iface/Method;->getDefiningClass()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Lorg/jf/dexlib2/analysis/ClassPath;->getClass(Ljava/lang/CharSequence;)Lorg/jf/dexlib2/analysis/TypeProto;

    move-result-object v4

    .line 1814
    invoke-interface {v4}, Lorg/jf/dexlib2/analysis/TypeProto;->getSuperclass()Ljava/lang/String;

    move-result-object v5

    if-eqz v5, :cond_2

    .line 1816
    iget-object v4, p0, Lorg/jf/dexlib2/analysis/MethodAnalyzer;->classPath:Lorg/jf/dexlib2/analysis/ClassPath;

    invoke-virtual {v4, v5}, Lorg/jf/dexlib2/analysis/ClassPath;->getClass(Ljava/lang/CharSequence;)Lorg/jf/dexlib2/analysis/TypeProto;

    move-result-object v4

    .line 1822
    :cond_2
    invoke-interface {v4, v2}, Lorg/jf/dexlib2/analysis/TypeProto;->getMethodByVtableIndex(I)Lorg/jf/dexlib2/iface/Method;

    move-result-object v4

    goto :goto_1

    .line 1824
    :cond_3
    invoke-interface {v3, v2}, Lorg/jf/dexlib2/analysis/TypeProto;->getMethodByVtableIndex(I)Lorg/jf/dexlib2/iface/Method;

    move-result-object v4

    :goto_1
    if-eqz v4, :cond_d

    .line 1833
    iget-object v1, p0, Lorg/jf/dexlib2/analysis/MethodAnalyzer;->classPath:Lorg/jf/dexlib2/analysis/ClassPath;

    iget-object v5, p0, Lorg/jf/dexlib2/analysis/MethodAnalyzer;->method:Lorg/jf/dexlib2/iface/Method;

    invoke-interface {v5}, Lorg/jf/dexlib2/iface/Method;->getDefiningClass()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v1, v5}, Lorg/jf/dexlib2/analysis/ClassPath;->getClassDef(Ljava/lang/String;)Lorg/jf/dexlib2/iface/ClassDef;

    move-result-object v1

    .line 1835
    iget-object v5, p0, Lorg/jf/dexlib2/analysis/MethodAnalyzer;->classPath:Lorg/jf/dexlib2/analysis/ClassPath;

    invoke-interface {v4}, Lorg/jf/dexlib2/iface/reference/MethodReference;->getDefiningClass()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Lorg/jf/dexlib2/analysis/ClassPath;->getClass(Ljava/lang/CharSequence;)Lorg/jf/dexlib2/analysis/TypeProto;

    move-result-object v5

    invoke-interface {v5}, Lorg/jf/dexlib2/analysis/TypeProto;->isInterface()Z

    move-result v5

    if-eqz v5, :cond_4

    .line 1836
    new-instance v1, Lorg/jf/dexlib2/analysis/MethodAnalyzer$ReparentedMethodReference;

    invoke-interface {v3}, Lorg/jf/dexlib2/analysis/TypeProto;->getType()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v4, v2}, Lorg/jf/dexlib2/analysis/MethodAnalyzer$ReparentedMethodReference;-><init>(Lorg/jf/dexlib2/iface/reference/MethodReference;Ljava/lang/String;)V

    move-object v4, v1

    goto :goto_3

    :cond_4
    if-nez p2, :cond_8

    .line 1838
    invoke-interface {v1}, Lorg/jf/dexlib2/iface/ClassDef;->getType()Ljava/lang/String;

    move-result-object v5

    iget-object v6, p0, Lorg/jf/dexlib2/analysis/MethodAnalyzer;->classPath:Lorg/jf/dexlib2/analysis/ClassPath;

    invoke-interface {v4}, Lorg/jf/dexlib2/iface/reference/MethodReference;->getDefiningClass()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Lorg/jf/dexlib2/analysis/ClassPath;->getClassDef(Ljava/lang/String;)Lorg/jf/dexlib2/iface/ClassDef;

    move-result-object v6

    .line 1837
    invoke-static {v5, v6}, Lorg/jf/dexlib2/util/TypeUtils;->canAccessClass(Ljava/lang/String;Lorg/jf/dexlib2/iface/ClassDef;)Z

    move-result v5

    if-nez v5, :cond_8

    .line 1842
    iget-object v5, p0, Lorg/jf/dexlib2/analysis/MethodAnalyzer;->classPath:Lorg/jf/dexlib2/analysis/ClassPath;

    invoke-interface {v3}, Lorg/jf/dexlib2/analysis/TypeProto;->getType()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v5, v3}, Lorg/jf/dexlib2/analysis/ClassPath;->getClassDef(Ljava/lang/String;)Lorg/jf/dexlib2/iface/ClassDef;

    move-result-object v3

    .line 1843
    :goto_2
    invoke-interface {v1}, Lorg/jf/dexlib2/iface/ClassDef;->getType()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5, v3}, Lorg/jf/dexlib2/util/TypeUtils;->canAccessClass(Ljava/lang/String;Lorg/jf/dexlib2/iface/ClassDef;)Z

    move-result v5

    const-string v6, "Couldn\'t find accessible class while resolving method %s"

    if-nez v5, :cond_6

    .line 1844
    invoke-interface {v3}, Lorg/jf/dexlib2/iface/ClassDef;->getSuperclass()Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_5

    .line 1850
    iget-object v5, p0, Lorg/jf/dexlib2/analysis/MethodAnalyzer;->classPath:Lorg/jf/dexlib2/analysis/ClassPath;

    invoke-virtual {v5, v3}, Lorg/jf/dexlib2/analysis/ClassPath;->getClassDef(Ljava/lang/String;)Lorg/jf/dexlib2/iface/ClassDef;

    move-result-object v3

    goto :goto_2

    .line 1846
    :cond_5
    new-instance p0, Lorg/jf/util/ExceptionWithContext;

    filled-new-array {v4}, [Ljava/lang/Object;

    move-result-object v0

    invoke-direct {p0, v6, v0}, Lorg/jf/util/ExceptionWithContext;-><init>(Ljava/lang/String;[Ljava/lang/Object;)V

    throw p0

    .line 1855
    :cond_6
    iget-object v1, p0, Lorg/jf/dexlib2/analysis/MethodAnalyzer;->classPath:Lorg/jf/dexlib2/analysis/ClassPath;

    .line 1856
    invoke-interface {v3}, Lorg/jf/dexlib2/iface/ClassDef;->getType()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v1, v5}, Lorg/jf/dexlib2/analysis/ClassPath;->getClass(Ljava/lang/CharSequence;)Lorg/jf/dexlib2/analysis/TypeProto;

    move-result-object v1

    invoke-interface {v1, v2}, Lorg/jf/dexlib2/analysis/TypeProto;->getMethodByVtableIndex(I)Lorg/jf/dexlib2/iface/Method;

    move-result-object v1

    if-eqz v1, :cond_7

    .line 1862
    new-instance v4, Lorg/jf/dexlib2/immutable/reference/ImmutableMethodReference;

    invoke-interface {v3}, Lorg/jf/dexlib2/iface/ClassDef;->getType()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1}, Lorg/jf/dexlib2/iface/reference/MethodReference;->getName()Ljava/lang/String;

    move-result-object v3

    .line 1863
    invoke-interface {v1}, Lorg/jf/dexlib2/iface/reference/MethodReference;->getParameterTypes()Ljava/util/List;

    move-result-object v5

    invoke-interface {v1}, Lorg/jf/dexlib2/iface/reference/MethodReference;->getReturnType()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v4, v2, v3, v5, v1}, Lorg/jf/dexlib2/immutable/reference/ImmutableMethodReference;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Iterable;Ljava/lang/String;)V

    goto :goto_3

    .line 1858
    :cond_7
    new-instance p0, Lorg/jf/util/ExceptionWithContext;

    filled-new-array {v4}, [Ljava/lang/Object;

    move-result-object v0

    invoke-direct {p0, v6, v0}, Lorg/jf/util/ExceptionWithContext;-><init>(Ljava/lang/String;[Ljava/lang/Object;)V

    throw p0

    .line 1867
    :cond_8
    :goto_3
    iget-boolean v1, p0, Lorg/jf/dexlib2/analysis/MethodAnalyzer;->normalizeVirtualMethods:Z

    if-eqz v1, :cond_9

    .line 1868
    invoke-direct {p0, v4}, Lorg/jf/dexlib2/analysis/MethodAnalyzer;->normalizeMethodReference(Lorg/jf/dexlib2/iface/reference/MethodReference;)Lorg/jf/dexlib2/iface/reference/MethodReference;

    move-result-object v1

    if-eqz v1, :cond_9

    move-object v13, v1

    goto :goto_4

    :cond_9
    move-object v13, v4

    :goto_4
    if-eqz p3, :cond_b

    .line 1876
    iget-object v1, p1, Lorg/jf/dexlib2/analysis/AnalyzedInstruction;->instruction:Lorg/jf/dexlib2/iface/instruction/Instruction;

    check-cast v1, Lorg/jf/dexlib2/iface/instruction/formats/Instruction3rms;

    if-eqz p2, :cond_a

    .line 1879
    sget-object v2, Lorg/jf/dexlib2/Opcode;->INVOKE_SUPER_RANGE:Lorg/jf/dexlib2/Opcode;

    goto :goto_5

    .line 1881
    :cond_a
    sget-object v2, Lorg/jf/dexlib2/Opcode;->INVOKE_VIRTUAL_RANGE:Lorg/jf/dexlib2/Opcode;

    .line 1884
    :goto_5
    new-instance v3, Lorg/jf/dexlib2/immutable/instruction/ImmutableInstruction3rc;

    invoke-interface {v1}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction3rms;->getStartRegister()I

    move-result v4

    .line 1885
    invoke-interface {v1}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction3rms;->getRegisterCount()I

    move-result v1

    invoke-direct {v3, v2, v4, v1, v13}, Lorg/jf/dexlib2/immutable/instruction/ImmutableInstruction3rc;-><init>(Lorg/jf/dexlib2/Opcode;IILorg/jf/dexlib2/iface/reference/Reference;)V

    goto :goto_7

    .line 1887
    :cond_b
    iget-object v1, p1, Lorg/jf/dexlib2/analysis/AnalyzedInstruction;->instruction:Lorg/jf/dexlib2/iface/instruction/Instruction;

    check-cast v1, Lorg/jf/dexlib2/iface/instruction/formats/Instruction35ms;

    if-eqz p2, :cond_c

    .line 1890
    sget-object v2, Lorg/jf/dexlib2/Opcode;->INVOKE_SUPER:Lorg/jf/dexlib2/Opcode;

    goto :goto_6

    .line 1892
    :cond_c
    sget-object v2, Lorg/jf/dexlib2/Opcode;->INVOKE_VIRTUAL:Lorg/jf/dexlib2/Opcode;

    :goto_6
    move-object v6, v2

    .line 1895
    new-instance v5, Lorg/jf/dexlib2/immutable/instruction/ImmutableInstruction35c;

    invoke-interface {v1}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction35ms;->getRegisterCount()I

    move-result v7

    .line 1896
    invoke-interface {v1}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction35ms;->getRegisterC()I

    move-result v8

    invoke-interface {v1}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction35ms;->getRegisterD()I

    move-result v9

    invoke-interface {v1}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction35ms;->getRegisterE()I

    move-result v10

    .line 1897
    invoke-interface {v1}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction35ms;->getRegisterF()I

    move-result v11

    invoke-interface {v1}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction35ms;->getRegisterG()I

    move-result v12

    invoke-direct/range {v5 .. v13}, Lorg/jf/dexlib2/immutable/instruction/ImmutableInstruction35c;-><init>(Lorg/jf/dexlib2/Opcode;IIIIIILorg/jf/dexlib2/iface/reference/Reference;)V

    move-object v3, v5

    .line 1900
    :goto_7
    invoke-virtual {p1, v3}, Lorg/jf/dexlib2/analysis/AnalyzedInstruction;->setDeodexedInstruction(Lorg/jf/dexlib2/iface/instruction/Instruction;)V

    .line 1901
    invoke-direct/range {p0 .. p1}, Lorg/jf/dexlib2/analysis/MethodAnalyzer;->analyzeInstruction(Lorg/jf/dexlib2/analysis/AnalyzedInstruction;)Z

    const/4 p0, 0x1

    return p0

    .line 1828
    :cond_d
    new-instance p0, Lorg/jf/dexlib2/analysis/AnalysisException;

    iget-object v0, v1, Lorg/jf/dexlib2/analysis/RegisterType;->type:Lorg/jf/dexlib2/analysis/TypeProto;

    .line 1829
    invoke-interface {v0}, Lorg/jf/dexlib2/analysis/TypeProto;->getType()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    filled-new-array {v0, v1}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "Could not resolve the method in class %s at index %d"

    invoke-direct {p0, v1, v0}, Lorg/jf/dexlib2/analysis/AnalysisException;-><init>(Ljava/lang/String;[Ljava/lang/Object;)V

    throw p0
.end method

.method private analyzeIputIgetQuick(Lorg/jf/dexlib2/analysis/AnalyzedInstruction;)Z
    .locals 8

    .line 1683
    iget-object v0, p1, Lorg/jf/dexlib2/analysis/AnalyzedInstruction;->instruction:Lorg/jf/dexlib2/iface/instruction/Instruction;

    check-cast v0, Lorg/jf/dexlib2/iface/instruction/formats/Instruction22cs;

    .line 1685
    invoke-interface {v0}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction22cs;->getFieldOffset()I

    move-result v1

    .line 1686
    invoke-interface {v0}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction22cs;->getRegisterB()I

    move-result v2

    sget-object v3, Lorg/jf/dexlib2/analysis/MethodAnalyzer;->ReferenceOrUninitCategories:Ljava/util/BitSet;

    invoke-static {p1, v2, v3}, Lorg/jf/dexlib2/analysis/MethodAnalyzer;->getAndCheckSourceRegister(Lorg/jf/dexlib2/analysis/AnalyzedInstruction;ILjava/util/BitSet;)Lorg/jf/dexlib2/analysis/RegisterType;

    move-result-object v2

    .line 1689
    iget-byte v3, v2, Lorg/jf/dexlib2/analysis/RegisterType;->category:B

    const/4 v4, 0x2

    if-ne v3, v4, :cond_0

    const/4 p0, 0x0

    return p0

    .line 1693
    :cond_0
    iget-object v3, v2, Lorg/jf/dexlib2/analysis/RegisterType;->type:Lorg/jf/dexlib2/analysis/TypeProto;

    .line 1696
    iget-object v4, p0, Lorg/jf/dexlib2/analysis/MethodAnalyzer;->classPath:Lorg/jf/dexlib2/analysis/ClassPath;

    invoke-interface {v3}, Lorg/jf/dexlib2/analysis/TypeProto;->getType()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Lorg/jf/dexlib2/analysis/ClassPath;->getClass(Ljava/lang/CharSequence;)Lorg/jf/dexlib2/analysis/TypeProto;

    move-result-object v4

    .line 1697
    invoke-interface {v4, v1}, Lorg/jf/dexlib2/analysis/TypeProto;->getFieldByOffset(I)Lorg/jf/dexlib2/iface/reference/FieldReference;

    move-result-object v4

    if-eqz v4, :cond_5

    .line 1704
    iget-object v2, p0, Lorg/jf/dexlib2/analysis/MethodAnalyzer;->classPath:Lorg/jf/dexlib2/analysis/ClassPath;

    iget-object v5, p0, Lorg/jf/dexlib2/analysis/MethodAnalyzer;->method:Lorg/jf/dexlib2/iface/Method;

    invoke-interface {v5}, Lorg/jf/dexlib2/iface/Method;->getDefiningClass()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2, v5}, Lorg/jf/dexlib2/analysis/ClassPath;->getClassDef(Ljava/lang/String;)Lorg/jf/dexlib2/iface/ClassDef;

    move-result-object v2

    .line 1706
    invoke-interface {v2}, Lorg/jf/dexlib2/iface/ClassDef;->getType()Ljava/lang/String;

    move-result-object v5

    iget-object v6, p0, Lorg/jf/dexlib2/analysis/MethodAnalyzer;->classPath:Lorg/jf/dexlib2/analysis/ClassPath;

    invoke-interface {v4}, Lorg/jf/dexlib2/iface/reference/FieldReference;->getDefiningClass()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Lorg/jf/dexlib2/analysis/ClassPath;->getClassDef(Ljava/lang/String;)Lorg/jf/dexlib2/iface/ClassDef;

    move-result-object v6

    invoke-static {v5, v6}, Lorg/jf/dexlib2/util/TypeUtils;->canAccessClass(Ljava/lang/String;Lorg/jf/dexlib2/iface/ClassDef;)Z

    move-result v5

    if-nez v5, :cond_4

    .line 1710
    iget-object v5, p0, Lorg/jf/dexlib2/analysis/MethodAnalyzer;->classPath:Lorg/jf/dexlib2/analysis/ClassPath;

    invoke-interface {v3}, Lorg/jf/dexlib2/analysis/TypeProto;->getType()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v5, v3}, Lorg/jf/dexlib2/analysis/ClassPath;->getClassDef(Ljava/lang/String;)Lorg/jf/dexlib2/iface/ClassDef;

    move-result-object v3

    .line 1711
    :goto_0
    invoke-interface {v2}, Lorg/jf/dexlib2/iface/ClassDef;->getType()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5, v3}, Lorg/jf/dexlib2/util/TypeUtils;->canAccessClass(Ljava/lang/String;Lorg/jf/dexlib2/iface/ClassDef;)Z

    move-result v5

    const-string v6, "Couldn\'t find accessible class while resolving field %s"

    if-nez v5, :cond_2

    .line 1712
    invoke-interface {v3}, Lorg/jf/dexlib2/iface/ClassDef;->getSuperclass()Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_1

    .line 1718
    iget-object v5, p0, Lorg/jf/dexlib2/analysis/MethodAnalyzer;->classPath:Lorg/jf/dexlib2/analysis/ClassPath;

    invoke-virtual {v5, v3}, Lorg/jf/dexlib2/analysis/ClassPath;->getClassDef(Ljava/lang/String;)Lorg/jf/dexlib2/iface/ClassDef;

    move-result-object v3

    goto :goto_0

    .line 1714
    :cond_1
    new-instance p0, Lorg/jf/util/ExceptionWithContext;

    filled-new-array {v4}, [Ljava/lang/Object;

    move-result-object p1

    invoke-direct {p0, v6, p1}, Lorg/jf/util/ExceptionWithContext;-><init>(Ljava/lang/String;[Ljava/lang/Object;)V

    throw p0

    .line 1723
    :cond_2
    iget-object v2, p0, Lorg/jf/dexlib2/analysis/MethodAnalyzer;->classPath:Lorg/jf/dexlib2/analysis/ClassPath;

    invoke-interface {v3}, Lorg/jf/dexlib2/iface/ClassDef;->getType()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2, v5}, Lorg/jf/dexlib2/analysis/ClassPath;->getClass(Ljava/lang/CharSequence;)Lorg/jf/dexlib2/analysis/TypeProto;

    move-result-object v2

    invoke-interface {v2, v1}, Lorg/jf/dexlib2/analysis/TypeProto;->getFieldByOffset(I)Lorg/jf/dexlib2/iface/reference/FieldReference;

    move-result-object v1

    if-eqz v1, :cond_3

    .line 1728
    new-instance v4, Lorg/jf/dexlib2/immutable/reference/ImmutableFieldReference;

    invoke-interface {v3}, Lorg/jf/dexlib2/iface/ClassDef;->getType()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1}, Lorg/jf/dexlib2/iface/reference/FieldReference;->getName()Ljava/lang/String;

    move-result-object v3

    .line 1729
    invoke-interface {v1}, Lorg/jf/dexlib2/iface/reference/FieldReference;->getType()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v4, v2, v3, v1}, Lorg/jf/dexlib2/immutable/reference/ImmutableFieldReference;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_1

    .line 1725
    :cond_3
    new-instance p0, Lorg/jf/util/ExceptionWithContext;

    filled-new-array {v4}, [Ljava/lang/Object;

    move-result-object p1

    invoke-direct {p0, v6, p1}, Lorg/jf/util/ExceptionWithContext;-><init>(Ljava/lang/String;[Ljava/lang/Object;)V

    throw p0

    .line 1732
    :cond_4
    :goto_1
    invoke-interface {v4}, Lorg/jf/dexlib2/iface/reference/FieldReference;->getType()Ljava/lang/String;

    move-result-object v1

    .line 1734
    iget-object v2, p0, Lorg/jf/dexlib2/analysis/MethodAnalyzer;->classPath:Lorg/jf/dexlib2/analysis/ClassPath;

    invoke-virtual {v2}, Lorg/jf/dexlib2/analysis/ClassPath;->getFieldInstructionMapper()Lorg/jf/dexlib2/analysis/OdexedFieldInstructionMapper;

    move-result-object v2

    .line 1735
    invoke-interface {v0}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction22cs;->getOpcode()Lorg/jf/dexlib2/Opcode;

    move-result-object v3

    .line 1734
    invoke-virtual {v2, v1, v3}, Lorg/jf/dexlib2/analysis/OdexedFieldInstructionMapper;->getAndCheckDeodexedOpcode(Ljava/lang/String;Lorg/jf/dexlib2/Opcode;)Lorg/jf/dexlib2/Opcode;

    move-result-object v1

    .line 1737
    new-instance v2, Lorg/jf/dexlib2/immutable/instruction/ImmutableInstruction22c;

    invoke-interface {v0}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction22cs;->getRegisterA()I

    move-result v3

    int-to-byte v3, v3

    .line 1738
    invoke-interface {v0}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction22cs;->getRegisterB()I

    move-result v0

    int-to-byte v0, v0

    invoke-direct {v2, v1, v3, v0, v4}, Lorg/jf/dexlib2/immutable/instruction/ImmutableInstruction22c;-><init>(Lorg/jf/dexlib2/Opcode;IILorg/jf/dexlib2/iface/reference/Reference;)V

    .line 1739
    invoke-virtual {p1, v2}, Lorg/jf/dexlib2/analysis/AnalyzedInstruction;->setDeodexedInstruction(Lorg/jf/dexlib2/iface/instruction/Instruction;)V

    .line 1741
    invoke-direct {p0, p1}, Lorg/jf/dexlib2/analysis/MethodAnalyzer;->analyzeInstruction(Lorg/jf/dexlib2/analysis/AnalyzedInstruction;)Z

    const/4 p0, 0x1

    return p0

    .line 1700
    :cond_5
    new-instance p0, Lorg/jf/dexlib2/analysis/AnalysisException;

    iget-object p1, v2, Lorg/jf/dexlib2/analysis/RegisterType;->type:Lorg/jf/dexlib2/analysis/TypeProto;

    .line 1701
    invoke-interface {p1}, Lorg/jf/dexlib2/analysis/TypeProto;->getType()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    filled-new-array {p1, v0}, [Ljava/lang/Object;

    move-result-object p1

    const-string v0, "Could not resolve the field in class %s at offset %d"

    invoke-direct {p0, v0, p1}, Lorg/jf/dexlib2/analysis/AnalysisException;-><init>(Ljava/lang/String;[Ljava/lang/Object;)V

    throw p0
.end method

.method private analyzeLiteralBinaryOp(Lorg/jf/dexlib2/analysis/AnalyzedInstruction;Lorg/jf/dexlib2/analysis/RegisterType;Z)V
    .locals 1

    if-eqz p3, :cond_1

    .line 1497
    iget-object p3, p1, Lorg/jf/dexlib2/analysis/AnalyzedInstruction;->instruction:Lorg/jf/dexlib2/iface/instruction/Instruction;

    check-cast p3, Lorg/jf/dexlib2/iface/instruction/TwoRegisterInstruction;

    .line 1500
    invoke-interface {p3}, Lorg/jf/dexlib2/iface/instruction/TwoRegisterInstruction;->getRegisterB()I

    move-result p3

    invoke-virtual {p1, p3}, Lorg/jf/dexlib2/analysis/AnalyzedInstruction;->getPreInstructionRegisterType(I)Lorg/jf/dexlib2/analysis/RegisterType;

    move-result-object p3

    .line 1502
    sget-object v0, Lorg/jf/dexlib2/analysis/MethodAnalyzer;->BooleanCategories:Ljava/util/BitSet;

    iget-byte p3, p3, Lorg/jf/dexlib2/analysis/RegisterType;->category:B

    invoke-virtual {v0, p3}, Ljava/util/BitSet;->get(I)Z

    move-result p3

    if-eqz p3, :cond_1

    .line 1503
    iget-object p3, p1, Lorg/jf/dexlib2/analysis/AnalyzedInstruction;->instruction:Lorg/jf/dexlib2/iface/instruction/Instruction;

    check-cast p3, Lorg/jf/dexlib2/iface/instruction/NarrowLiteralInstruction;

    invoke-interface {p3}, Lorg/jf/dexlib2/iface/instruction/NarrowLiteralInstruction;->getNarrowLiteral()I

    move-result p3

    if-eqz p3, :cond_0

    const/4 v0, 0x1

    if-ne p3, v0, :cond_1

    .line 1505
    :cond_0
    sget-object p2, Lorg/jf/dexlib2/analysis/RegisterType;->BOOLEAN_TYPE:Lorg/jf/dexlib2/analysis/RegisterType;

    .line 1510
    :cond_1
    invoke-direct {p0, p1, p2}, Lorg/jf/dexlib2/analysis/MethodAnalyzer;->setDestinationRegisterTypeAndPropagateChanges(Lorg/jf/dexlib2/analysis/AnalyzedInstruction;Lorg/jf/dexlib2/analysis/RegisterType;)V

    return-void
.end method

.method private analyzeMove(Lorg/jf/dexlib2/analysis/AnalyzedInstruction;)V
    .locals 1

    .line 1095
    iget-object v0, p1, Lorg/jf/dexlib2/analysis/AnalyzedInstruction;->instruction:Lorg/jf/dexlib2/iface/instruction/Instruction;

    check-cast v0, Lorg/jf/dexlib2/iface/instruction/TwoRegisterInstruction;

    .line 1097
    invoke-interface {v0}, Lorg/jf/dexlib2/iface/instruction/TwoRegisterInstruction;->getRegisterB()I

    move-result v0

    invoke-virtual {p1, v0}, Lorg/jf/dexlib2/analysis/AnalyzedInstruction;->getPreInstructionRegisterType(I)Lorg/jf/dexlib2/analysis/RegisterType;

    move-result-object v0

    .line 1098
    invoke-direct {p0, p1, v0}, Lorg/jf/dexlib2/analysis/MethodAnalyzer;->setDestinationRegisterTypeAndPropagateChanges(Lorg/jf/dexlib2/analysis/AnalyzedInstruction;Lorg/jf/dexlib2/analysis/RegisterType;)V

    return-void
.end method

.method private analyzeMoveException(Lorg/jf/dexlib2/analysis/AnalyzedInstruction;)V
    .locals 7

    .line 1125
    invoke-virtual {p0, p1}, Lorg/jf/dexlib2/analysis/MethodAnalyzer;->getInstructionAddress(Lorg/jf/dexlib2/analysis/AnalyzedInstruction;)I

    move-result v0

    .line 1127
    sget-object v1, Lorg/jf/dexlib2/analysis/RegisterType;->UNKNOWN_TYPE:Lorg/jf/dexlib2/analysis/RegisterType;

    .line 1129
    iget-object v2, p0, Lorg/jf/dexlib2/analysis/MethodAnalyzer;->methodImpl:Lorg/jf/dexlib2/iface/MethodImplementation;

    invoke-interface {v2}, Lorg/jf/dexlib2/iface/MethodImplementation;->getTryBlocks()Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_3

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/jf/dexlib2/iface/TryBlock;

    .line 1130
    invoke-interface {v3}, Lorg/jf/dexlib2/iface/TryBlock;->getExceptionHandlers()Ljava/util/List;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_1
    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_0

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lorg/jf/dexlib2/iface/ExceptionHandler;

    .line 1132
    invoke-interface {v4}, Lorg/jf/dexlib2/iface/ExceptionHandler;->getHandlerCodeAddress()I

    move-result v5

    if-ne v5, v0, :cond_1

    .line 1133
    invoke-interface {v4}, Lorg/jf/dexlib2/iface/ExceptionHandler;->getExceptionType()Ljava/lang/String;

    move-result-object v4

    .line 1138
    iget-object v5, p0, Lorg/jf/dexlib2/analysis/MethodAnalyzer;->classPath:Lorg/jf/dexlib2/analysis/ClassPath;

    const/16 v6, 0x12

    if-nez v4, :cond_2

    .line 1135
    const-string v1, "Ljava/lang/Throwable;"

    .line 1136
    invoke-virtual {v5, v1}, Lorg/jf/dexlib2/analysis/ClassPath;->getClass(Ljava/lang/CharSequence;)Lorg/jf/dexlib2/analysis/TypeProto;

    move-result-object v1

    .line 1135
    invoke-static {v6, v1}, Lorg/jf/dexlib2/analysis/RegisterType;->getRegisterType(BLorg/jf/dexlib2/analysis/TypeProto;)Lorg/jf/dexlib2/analysis/RegisterType;

    move-result-object v1

    goto :goto_0

    .line 1138
    :cond_2
    invoke-virtual {v5, v4}, Lorg/jf/dexlib2/analysis/ClassPath;->getClass(Ljava/lang/CharSequence;)Lorg/jf/dexlib2/analysis/TypeProto;

    move-result-object v4

    invoke-static {v6, v4}, Lorg/jf/dexlib2/analysis/RegisterType;->getRegisterType(BLorg/jf/dexlib2/analysis/TypeProto;)Lorg/jf/dexlib2/analysis/RegisterType;

    move-result-object v4

    .line 1139
    invoke-virtual {v4, v1}, Lorg/jf/dexlib2/analysis/RegisterType;->merge(Lorg/jf/dexlib2/analysis/RegisterType;)Lorg/jf/dexlib2/analysis/RegisterType;

    move-result-object v1

    goto :goto_0

    .line 1145
    :cond_3
    iget-byte v0, v1, Lorg/jf/dexlib2/analysis/RegisterType;->category:B

    if-eqz v0, :cond_4

    .line 1149
    invoke-direct {p0, p1, v1}, Lorg/jf/dexlib2/analysis/MethodAnalyzer;->setDestinationRegisterTypeAndPropagateChanges(Lorg/jf/dexlib2/analysis/AnalyzedInstruction;Lorg/jf/dexlib2/analysis/RegisterType;)V

    return-void

    .line 1146
    :cond_4
    new-instance p0, Lorg/jf/dexlib2/analysis/AnalysisException;

    const/4 p1, 0x0

    new-array p1, p1, [Ljava/lang/Object;

    const-string v0, "move-exception must be the first instruction in an exception handler block"

    invoke-direct {p0, v0, p1}, Lorg/jf/dexlib2/analysis/AnalysisException;-><init>(Ljava/lang/String;[Ljava/lang/Object;)V

    throw p0
.end method

.method private analyzeMoveResult(Lorg/jf/dexlib2/analysis/AnalyzedInstruction;)V
    .locals 3

    .line 1103
    iget v0, p1, Lorg/jf/dexlib2/analysis/AnalyzedInstruction;->instructionIndex:I

    if-lez v0, :cond_0

    .line 1104
    iget-object v0, p0, Lorg/jf/dexlib2/analysis/MethodAnalyzer;->analyzedInstructions:Lorg/jf/util/SparseArray;

    iget v1, p1, Lorg/jf/dexlib2/analysis/AnalyzedInstruction;->instructionIndex:I

    add-int/lit8 v1, v1, -0x1

    invoke-virtual {v0, v1}, Lorg/jf/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/jf/dexlib2/analysis/AnalyzedInstruction;

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    if-eqz v0, :cond_2

    .line 1106
    iget-object v1, v0, Lorg/jf/dexlib2/analysis/AnalyzedInstruction;->instruction:Lorg/jf/dexlib2/iface/instruction/Instruction;

    invoke-interface {v1}, Lorg/jf/dexlib2/iface/instruction/Instruction;->getOpcode()Lorg/jf/dexlib2/Opcode;

    move-result-object v1

    invoke-virtual {v1}, Lorg/jf/dexlib2/Opcode;->setsResult()Z

    move-result v1

    if-eqz v1, :cond_2

    .line 1112
    iget-object v0, v0, Lorg/jf/dexlib2/analysis/AnalyzedInstruction;->instruction:Lorg/jf/dexlib2/iface/instruction/Instruction;

    check-cast v0, Lorg/jf/dexlib2/iface/instruction/ReferenceInstruction;

    .line 1113
    invoke-interface {v0}, Lorg/jf/dexlib2/iface/instruction/ReferenceInstruction;->getReference()Lorg/jf/dexlib2/iface/reference/Reference;

    move-result-object v0

    .line 1115
    instance-of v1, v0, Lorg/jf/dexlib2/iface/reference/MethodReference;

    .line 1118
    iget-object v2, p0, Lorg/jf/dexlib2/analysis/MethodAnalyzer;->classPath:Lorg/jf/dexlib2/analysis/ClassPath;

    if-eqz v1, :cond_1

    .line 1116
    check-cast v0, Lorg/jf/dexlib2/iface/reference/MethodReference;

    invoke-interface {v0}, Lorg/jf/dexlib2/iface/reference/MethodReference;->getReturnType()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Lorg/jf/dexlib2/analysis/RegisterType;->getRegisterType(Lorg/jf/dexlib2/analysis/ClassPath;Ljava/lang/CharSequence;)Lorg/jf/dexlib2/analysis/RegisterType;

    move-result-object v0

    goto :goto_1

    .line 1118
    :cond_1
    check-cast v0, Lorg/jf/dexlib2/iface/reference/TypeReference;

    invoke-static {v2, v0}, Lorg/jf/dexlib2/analysis/RegisterType;->getRegisterType(Lorg/jf/dexlib2/analysis/ClassPath;Ljava/lang/CharSequence;)Lorg/jf/dexlib2/analysis/RegisterType;

    move-result-object v0

    .line 1121
    :goto_1
    invoke-direct {p0, p1, v0}, Lorg/jf/dexlib2/analysis/MethodAnalyzer;->setDestinationRegisterTypeAndPropagateChanges(Lorg/jf/dexlib2/analysis/AnalyzedInstruction;Lorg/jf/dexlib2/analysis/RegisterType;)V

    return-void

    .line 1107
    :cond_2
    new-instance p0, Lorg/jf/dexlib2/analysis/AnalysisException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object p1, p1, Lorg/jf/dexlib2/analysis/AnalyzedInstruction;->instruction:Lorg/jf/dexlib2/iface/instruction/Instruction;

    invoke-interface {p1}, Lorg/jf/dexlib2/iface/instruction/Instruction;->getOpcode()Lorg/jf/dexlib2/Opcode;

    move-result-object p1

    iget-object p1, p1, Lorg/jf/dexlib2/Opcode;->name:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, " must occur after an invoke-*/fill-new-array instruction"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/Object;

    invoke-direct {p0, p1, v0}, Lorg/jf/dexlib2/analysis/AnalysisException;-><init>(Ljava/lang/String;[Ljava/lang/Object;)V

    throw p0
.end method

.method private analyzeNewArray(Lorg/jf/dexlib2/analysis/AnalyzedInstruction;)V
    .locals 4

    .line 1319
    iget-object v0, p1, Lorg/jf/dexlib2/analysis/AnalyzedInstruction;->instruction:Lorg/jf/dexlib2/iface/instruction/Instruction;

    check-cast v0, Lorg/jf/dexlib2/iface/instruction/ReferenceInstruction;

    .line 1321
    invoke-interface {v0}, Lorg/jf/dexlib2/iface/instruction/ReferenceInstruction;->getReference()Lorg/jf/dexlib2/iface/reference/Reference;

    move-result-object v0

    check-cast v0, Lorg/jf/dexlib2/iface/reference/TypeReference;

    .line 1322
    invoke-interface {v0}, Lorg/jf/dexlib2/iface/reference/TypeReference;->getType()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Ljava/lang/String;->charAt(I)C

    move-result v1

    const/16 v3, 0x5b

    if-ne v1, v3, :cond_0

    .line 1326
    iget-object v1, p0, Lorg/jf/dexlib2/analysis/MethodAnalyzer;->classPath:Lorg/jf/dexlib2/analysis/ClassPath;

    invoke-static {v1, v0}, Lorg/jf/dexlib2/analysis/RegisterType;->getRegisterType(Lorg/jf/dexlib2/analysis/ClassPath;Ljava/lang/CharSequence;)Lorg/jf/dexlib2/analysis/RegisterType;

    move-result-object v0

    .line 1328
    invoke-direct {p0, p1, v0}, Lorg/jf/dexlib2/analysis/MethodAnalyzer;->setDestinationRegisterTypeAndPropagateChanges(Lorg/jf/dexlib2/analysis/AnalyzedInstruction;Lorg/jf/dexlib2/analysis/RegisterType;)V

    return-void

    .line 1323
    :cond_0
    new-instance p0, Lorg/jf/dexlib2/analysis/AnalysisException;

    const-string p1, "new-array used with non-array type"

    new-array v0, v2, [Ljava/lang/Object;

    invoke-direct {p0, p1, v0}, Lorg/jf/dexlib2/analysis/AnalysisException;-><init>(Ljava/lang/String;[Ljava/lang/Object;)V

    throw p0
.end method

.method private analyzeNewInstance(Lorg/jf/dexlib2/analysis/AnalyzedInstruction;)V
    .locals 2

    .line 1298
    iget-object v0, p1, Lorg/jf/dexlib2/analysis/AnalyzedInstruction;->instruction:Lorg/jf/dexlib2/iface/instruction/Instruction;

    check-cast v0, Lorg/jf/dexlib2/iface/instruction/ReferenceInstruction;

    .line 1300
    iget-object v1, p1, Lorg/jf/dexlib2/analysis/AnalyzedInstruction;->instruction:Lorg/jf/dexlib2/iface/instruction/Instruction;

    check-cast v1, Lorg/jf/dexlib2/iface/instruction/OneRegisterInstruction;

    invoke-interface {v1}, Lorg/jf/dexlib2/iface/instruction/OneRegisterInstruction;->getRegisterA()I

    move-result v1

    .line 1301
    invoke-virtual {p1, v1}, Lorg/jf/dexlib2/analysis/AnalyzedInstruction;->getPostInstructionRegisterType(I)Lorg/jf/dexlib2/analysis/RegisterType;

    move-result-object v1

    .line 1302
    iget-byte v1, v1, Lorg/jf/dexlib2/analysis/RegisterType;->category:B

    if-eqz v1, :cond_0

    return-void

    .line 1310
    :cond_0
    invoke-interface {v0}, Lorg/jf/dexlib2/iface/instruction/ReferenceInstruction;->getReference()Lorg/jf/dexlib2/iface/reference/Reference;

    move-result-object v0

    check-cast v0, Lorg/jf/dexlib2/iface/reference/TypeReference;

    .line 1312
    iget-object v1, p0, Lorg/jf/dexlib2/analysis/MethodAnalyzer;->classPath:Lorg/jf/dexlib2/analysis/ClassPath;

    invoke-static {v1, v0}, Lorg/jf/dexlib2/analysis/RegisterType;->getRegisterType(Lorg/jf/dexlib2/analysis/ClassPath;Ljava/lang/CharSequence;)Lorg/jf/dexlib2/analysis/RegisterType;

    move-result-object v0

    const/16 v1, 0x10

    .line 1314
    iget-object v0, v0, Lorg/jf/dexlib2/analysis/RegisterType;->type:Lorg/jf/dexlib2/analysis/TypeProto;

    .line 1315
    invoke-static {v1, v0}, Lorg/jf/dexlib2/analysis/RegisterType;->getRegisterType(BLorg/jf/dexlib2/analysis/TypeProto;)Lorg/jf/dexlib2/analysis/RegisterType;

    move-result-object v0

    .line 1314
    invoke-direct {p0, p1, v0}, Lorg/jf/dexlib2/analysis/MethodAnalyzer;->setDestinationRegisterTypeAndPropagateChanges(Lorg/jf/dexlib2/analysis/AnalyzedInstruction;Lorg/jf/dexlib2/analysis/RegisterType;)V

    return-void
.end method

.method private analyzeOdexReturnVoid(Lorg/jf/dexlib2/analysis/AnalyzedInstruction;)V
    .locals 1

    const/4 v0, 0x1

    .line 1153
    invoke-direct {p0, p1, v0}, Lorg/jf/dexlib2/analysis/MethodAnalyzer;->analyzeOdexReturnVoid(Lorg/jf/dexlib2/analysis/AnalyzedInstruction;Z)V

    return-void
.end method

.method private analyzeOdexReturnVoid(Lorg/jf/dexlib2/analysis/AnalyzedInstruction;Z)V
    .locals 2

    .line 1157
    new-instance v0, Lorg/jf/dexlib2/immutable/instruction/ImmutableInstruction10x;

    sget-object v1, Lorg/jf/dexlib2/Opcode;->RETURN_VOID:Lorg/jf/dexlib2/Opcode;

    invoke-direct {v0, v1}, Lorg/jf/dexlib2/immutable/instruction/ImmutableInstruction10x;-><init>(Lorg/jf/dexlib2/Opcode;)V

    .line 1159
    invoke-virtual {p1, v0}, Lorg/jf/dexlib2/analysis/AnalyzedInstruction;->setDeodexedInstruction(Lorg/jf/dexlib2/iface/instruction/Instruction;)V

    if-eqz p2, :cond_0

    .line 1162
    invoke-direct {p0, p1}, Lorg/jf/dexlib2/analysis/MethodAnalyzer;->analyzeInstruction(Lorg/jf/dexlib2/analysis/AnalyzedInstruction;)Z

    :cond_0
    return-void
.end method

.method private analyzePutGetVolatile(Lorg/jf/dexlib2/analysis/AnalyzedInstruction;)Z
    .locals 1

    const/4 v0, 0x1

    .line 1907
    invoke-direct {p0, p1, v0}, Lorg/jf/dexlib2/analysis/MethodAnalyzer;->analyzePutGetVolatile(Lorg/jf/dexlib2/analysis/AnalyzedInstruction;Z)Z

    move-result p0

    return p0
.end method

.method private analyzePutGetVolatile(Lorg/jf/dexlib2/analysis/AnalyzedInstruction;Z)Z
    .locals 5

    .line 1911
    iget-object v0, p1, Lorg/jf/dexlib2/analysis/AnalyzedInstruction;->instruction:Lorg/jf/dexlib2/iface/instruction/Instruction;

    check-cast v0, Lorg/jf/dexlib2/iface/instruction/ReferenceInstruction;

    invoke-interface {v0}, Lorg/jf/dexlib2/iface/instruction/ReferenceInstruction;->getReference()Lorg/jf/dexlib2/iface/reference/Reference;

    move-result-object v0

    check-cast v0, Lorg/jf/dexlib2/iface/reference/FieldReference;

    .line 1912
    invoke-interface {v0}, Lorg/jf/dexlib2/iface/reference/FieldReference;->getType()Ljava/lang/String;

    move-result-object v1

    .line 1914
    iget-object v2, p1, Lorg/jf/dexlib2/analysis/AnalyzedInstruction;->instruction:Lorg/jf/dexlib2/iface/instruction/Instruction;

    invoke-interface {v2}, Lorg/jf/dexlib2/iface/instruction/Instruction;->getOpcode()Lorg/jf/dexlib2/Opcode;

    move-result-object v2

    .line 1916
    iget-object v3, p0, Lorg/jf/dexlib2/analysis/MethodAnalyzer;->classPath:Lorg/jf/dexlib2/analysis/ClassPath;

    invoke-virtual {v3}, Lorg/jf/dexlib2/analysis/ClassPath;->getFieldInstructionMapper()Lorg/jf/dexlib2/analysis/OdexedFieldInstructionMapper;

    move-result-object v3

    invoke-virtual {v3, v1, v2}, Lorg/jf/dexlib2/analysis/OdexedFieldInstructionMapper;->getAndCheckDeodexedOpcode(Ljava/lang/String;Lorg/jf/dexlib2/Opcode;)Lorg/jf/dexlib2/Opcode;

    move-result-object v1

    .line 1921
    invoke-virtual {v2}, Lorg/jf/dexlib2/Opcode;->isStaticFieldAccessor()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 1922
    iget-object v2, p1, Lorg/jf/dexlib2/analysis/AnalyzedInstruction;->instruction:Lorg/jf/dexlib2/iface/instruction/Instruction;

    check-cast v2, Lorg/jf/dexlib2/iface/instruction/OneRegisterInstruction;

    .line 1923
    new-instance v3, Lorg/jf/dexlib2/immutable/instruction/ImmutableInstruction21c;

    invoke-interface {v2}, Lorg/jf/dexlib2/iface/instruction/OneRegisterInstruction;->getRegisterA()I

    move-result v2

    invoke-direct {v3, v1, v2, v0}, Lorg/jf/dexlib2/immutable/instruction/ImmutableInstruction21c;-><init>(Lorg/jf/dexlib2/Opcode;ILorg/jf/dexlib2/iface/reference/Reference;)V

    goto :goto_0

    .line 1925
    :cond_0
    iget-object v2, p1, Lorg/jf/dexlib2/analysis/AnalyzedInstruction;->instruction:Lorg/jf/dexlib2/iface/instruction/Instruction;

    check-cast v2, Lorg/jf/dexlib2/iface/instruction/TwoRegisterInstruction;

    .line 1927
    new-instance v3, Lorg/jf/dexlib2/immutable/instruction/ImmutableInstruction22c;

    invoke-interface {v2}, Lorg/jf/dexlib2/iface/instruction/TwoRegisterInstruction;->getRegisterA()I

    move-result v4

    .line 1928
    invoke-interface {v2}, Lorg/jf/dexlib2/iface/instruction/TwoRegisterInstruction;->getRegisterB()I

    move-result v2

    invoke-direct {v3, v1, v4, v2, v0}, Lorg/jf/dexlib2/immutable/instruction/ImmutableInstruction22c;-><init>(Lorg/jf/dexlib2/Opcode;IILorg/jf/dexlib2/iface/reference/Reference;)V

    .line 1931
    :goto_0
    invoke-virtual {p1, v3}, Lorg/jf/dexlib2/analysis/AnalyzedInstruction;->setDeodexedInstruction(Lorg/jf/dexlib2/iface/instruction/Instruction;)V

    if-eqz p2, :cond_1

    .line 1934
    invoke-direct {p0, p1}, Lorg/jf/dexlib2/analysis/MethodAnalyzer;->analyzeInstruction(Lorg/jf/dexlib2/analysis/AnalyzedInstruction;)Z

    :cond_1
    const/4 p0, 0x1

    return p0
.end method

.method private analyzeUnaryOp(Lorg/jf/dexlib2/analysis/AnalyzedInstruction;Lorg/jf/dexlib2/analysis/RegisterType;)V
    .locals 0

    .line 1453
    invoke-direct {p0, p1, p2}, Lorg/jf/dexlib2/analysis/MethodAnalyzer;->setDestinationRegisterTypeAndPropagateChanges(Lorg/jf/dexlib2/analysis/AnalyzedInstruction;Lorg/jf/dexlib2/analysis/RegisterType;)V

    return-void
.end method

.method private analyzeWideConst(Lorg/jf/dexlib2/analysis/AnalyzedInstruction;)V
    .locals 1

    .line 1176
    sget-object v0, Lorg/jf/dexlib2/analysis/RegisterType;->LONG_LO_TYPE:Lorg/jf/dexlib2/analysis/RegisterType;

    invoke-direct {p0, p1, v0}, Lorg/jf/dexlib2/analysis/MethodAnalyzer;->setDestinationRegisterTypeAndPropagateChanges(Lorg/jf/dexlib2/analysis/AnalyzedInstruction;Lorg/jf/dexlib2/analysis/RegisterType;)V

    return-void
.end method

.method private buildExceptionHandlerArray(Lorg/jf/dexlib2/iface/TryBlock;)[Lorg/jf/dexlib2/analysis/AnalyzedInstruction;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/jf/dexlib2/iface/TryBlock<",
            "+",
            "Lorg/jf/dexlib2/iface/ExceptionHandler;",
            ">;)[",
            "Lorg/jf/dexlib2/analysis/AnalyzedInstruction;"
        }
    .end annotation

    .line 599
    invoke-interface {p1}, Lorg/jf/dexlib2/iface/TryBlock;->getExceptionHandlers()Ljava/util/List;

    move-result-object p1

    .line 601
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    new-array v0, v0, [Lorg/jf/dexlib2/analysis/AnalyzedInstruction;

    const/4 v1, 0x0

    .line 602
    :goto_0
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_0

    .line 603
    iget-object v2, p0, Lorg/jf/dexlib2/analysis/MethodAnalyzer;->analyzedInstructions:Lorg/jf/util/SparseArray;

    invoke-interface {p1, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/jf/dexlib2/iface/ExceptionHandler;

    invoke-interface {v3}, Lorg/jf/dexlib2/iface/ExceptionHandler;->getHandlerCodeAddress()I

    move-result v3

    invoke-virtual {v2, v3}, Lorg/jf/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/jf/dexlib2/analysis/AnalyzedInstruction;

    aput-object v2, v0, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-object v0
.end method

.method private buildInstructionList()V
    .locals 13

    .line 438
    iget-object v0, p0, Lorg/jf/dexlib2/analysis/MethodAnalyzer;->methodImpl:Lorg/jf/dexlib2/iface/MethodImplementation;

    invoke-interface {v0}, Lorg/jf/dexlib2/iface/MethodImplementation;->getRegisterCount()I

    move-result v0

    .line 440
    iget-object v1, p0, Lorg/jf/dexlib2/analysis/MethodAnalyzer;->methodImpl:Lorg/jf/dexlib2/iface/MethodImplementation;

    invoke-interface {v1}, Lorg/jf/dexlib2/iface/MethodImplementation;->getInstructions()Ljava/lang/Iterable;

    move-result-object v1

    invoke-static {v1}, Lorg/jf/util/collection/ListUtil;->copyOf(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v1

    .line 442
    iget-object v2, p0, Lorg/jf/dexlib2/analysis/MethodAnalyzer;->analyzedInstructions:Lorg/jf/util/SparseArray;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v3

    invoke-virtual {v2, v3}, Lorg/jf/util/SparseArray;->ensureCapacity(I)V

    const/4 v2, 0x0

    move v3, v2

    move v4, v3

    .line 446
    :goto_0
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v5

    if-ge v3, v5, :cond_0

    .line 447
    invoke-interface {v1, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lorg/jf/dexlib2/iface/instruction/Instruction;

    .line 448
    iget-object v6, p0, Lorg/jf/dexlib2/analysis/MethodAnalyzer;->analyzedInstructions:Lorg/jf/util/SparseArray;

    new-instance v7, Lorg/jf/dexlib2/analysis/AnalyzedInstruction;

    invoke-direct {v7, p0, v5, v3, v0}, Lorg/jf/dexlib2/analysis/AnalyzedInstruction;-><init>(Lorg/jf/dexlib2/analysis/MethodAnalyzer;Lorg/jf/dexlib2/iface/instruction/Instruction;II)V

    invoke-virtual {v6, v4, v7}, Lorg/jf/util/SparseArray;->append(ILjava/lang/Object;)V

    .line 451
    invoke-interface {v5}, Lorg/jf/dexlib2/iface/instruction/Instruction;->getCodeUnits()I

    move-result v5

    add-int/2addr v4, v5

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 457
    :cond_0
    iget-object v0, p0, Lorg/jf/dexlib2/analysis/MethodAnalyzer;->methodImpl:Lorg/jf/dexlib2/iface/MethodImplementation;

    invoke-interface {v0}, Lorg/jf/dexlib2/iface/MethodImplementation;->getTryBlocks()Ljava/util/List;

    move-result-object v0

    .line 458
    invoke-static {v0}, Lorg/jf/dexlib2/writer/util/TryListBuilder;->massageTryBlocks(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    .line 462
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v3

    new-array v3, v3, [[Lorg/jf/dexlib2/analysis/AnalyzedInstruction;

    if-eqz v0, :cond_4

    const/4 v4, 0x0

    move v5, v2

    move v7, v5

    move-object v6, v4

    move-object v8, v6

    .line 465
    :goto_1
    iget-object v9, p0, Lorg/jf/dexlib2/analysis/MethodAnalyzer;->analyzedInstructions:Lorg/jf/util/SparseArray;

    invoke-virtual {v9}, Lorg/jf/util/SparseArray;->size()I

    move-result v9

    if-ge v5, v9, :cond_4

    .line 466
    iget-object v9, p0, Lorg/jf/dexlib2/analysis/MethodAnalyzer;->analyzedInstructions:Lorg/jf/util/SparseArray;

    invoke-virtual {v9, v5}, Lorg/jf/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lorg/jf/dexlib2/analysis/AnalyzedInstruction;

    .line 467
    iget-object v10, v9, Lorg/jf/dexlib2/analysis/AnalyzedInstruction;->instruction:Lorg/jf/dexlib2/iface/instruction/Instruction;

    invoke-interface {v10}, Lorg/jf/dexlib2/iface/instruction/Instruction;->getOpcode()Lorg/jf/dexlib2/Opcode;

    move-result-object v10

    .line 468
    invoke-virtual {p0, v9}, Lorg/jf/dexlib2/analysis/MethodAnalyzer;->getInstructionAddress(Lorg/jf/dexlib2/analysis/AnalyzedInstruction;)I

    move-result v9

    if-eqz v6, :cond_1

    .line 472
    invoke-interface {v6}, Lorg/jf/dexlib2/iface/TryBlock;->getStartCodeAddress()I

    move-result v11

    invoke-interface {v6}, Lorg/jf/dexlib2/iface/TryBlock;->getCodeUnitCount()I

    move-result v12

    add-int/2addr v11, v12

    if-gt v11, v9, :cond_1

    add-int/lit8 v7, v7, 0x1

    move-object v6, v4

    :cond_1
    if-nez v6, :cond_2

    .line 479
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v11

    if-ge v7, v11, :cond_2

    .line 480
    invoke-interface {v0, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Lorg/jf/dexlib2/iface/TryBlock;

    .line 481
    invoke-interface {v11}, Lorg/jf/dexlib2/iface/TryBlock;->getStartCodeAddress()I

    move-result v12

    if-gt v12, v9, :cond_2

    .line 486
    invoke-direct {p0, v11}, Lorg/jf/dexlib2/analysis/MethodAnalyzer;->buildExceptionHandlerArray(Lorg/jf/dexlib2/iface/TryBlock;)[Lorg/jf/dexlib2/analysis/AnalyzedInstruction;

    move-result-object v8

    move-object v6, v11

    :cond_2
    if-eqz v6, :cond_3

    .line 492
    invoke-virtual {v10}, Lorg/jf/dexlib2/Opcode;->canThrow()Z

    move-result v9

    if-eqz v9, :cond_3

    .line 493
    aput-object v8, v3, v5

    :cond_3
    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    .line 502
    :cond_4
    new-instance v0, Ljava/util/BitSet;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    invoke-direct {v0, v1}, Ljava/util/BitSet;-><init>(I)V

    .line 504
    iget-object v1, p0, Lorg/jf/dexlib2/analysis/MethodAnalyzer;->startOfMethod:Lorg/jf/dexlib2/analysis/AnalyzedInstruction;

    iget-object v4, p0, Lorg/jf/dexlib2/analysis/MethodAnalyzer;->analyzedInstructions:Lorg/jf/util/SparseArray;

    invoke-virtual {v4, v2}, Lorg/jf/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lorg/jf/dexlib2/analysis/AnalyzedInstruction;

    invoke-direct {p0, v1, v4, v3, v0}, Lorg/jf/dexlib2/analysis/MethodAnalyzer;->addPredecessorSuccessor(Lorg/jf/dexlib2/analysis/AnalyzedInstruction;Lorg/jf/dexlib2/analysis/AnalyzedInstruction;[[Lorg/jf/dexlib2/analysis/AnalyzedInstruction;Ljava/util/BitSet;)V

    .line 505
    :cond_5
    :goto_2
    invoke-virtual {v0}, Ljava/util/BitSet;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_b

    .line 506
    invoke-virtual {v0, v2}, Ljava/util/BitSet;->nextSetBit(I)I

    move-result v1

    .line 507
    invoke-virtual {v0, v1}, Ljava/util/BitSet;->clear(I)V

    .line 509
    iget-object v4, p0, Lorg/jf/dexlib2/analysis/MethodAnalyzer;->analyzedInstructions:Lorg/jf/util/SparseArray;

    invoke-virtual {v4, v1}, Lorg/jf/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lorg/jf/dexlib2/analysis/AnalyzedInstruction;

    .line 510
    iget-object v5, v4, Lorg/jf/dexlib2/analysis/AnalyzedInstruction;->instruction:Lorg/jf/dexlib2/iface/instruction/Instruction;

    invoke-interface {v5}, Lorg/jf/dexlib2/iface/instruction/Instruction;->getOpcode()Lorg/jf/dexlib2/Opcode;

    move-result-object v5

    .line 511
    invoke-virtual {p0, v4}, Lorg/jf/dexlib2/analysis/MethodAnalyzer;->getInstructionAddress(Lorg/jf/dexlib2/analysis/AnalyzedInstruction;)I

    move-result v6

    .line 513
    iget-object v7, v4, Lorg/jf/dexlib2/analysis/AnalyzedInstruction;->instruction:Lorg/jf/dexlib2/iface/instruction/Instruction;

    invoke-interface {v7}, Lorg/jf/dexlib2/iface/instruction/Instruction;->getOpcode()Lorg/jf/dexlib2/Opcode;

    move-result-object v7

    invoke-virtual {v7}, Lorg/jf/dexlib2/Opcode;->canContinue()Z

    move-result v7

    if-eqz v7, :cond_7

    .line 514
    iget-object v7, p0, Lorg/jf/dexlib2/analysis/MethodAnalyzer;->analyzedInstructions:Lorg/jf/util/SparseArray;

    invoke-virtual {v7}, Lorg/jf/util/SparseArray;->size()I

    move-result v7

    add-int/lit8 v7, v7, -0x1

    if-eq v1, v7, :cond_6

    .line 518
    iget-object v7, p0, Lorg/jf/dexlib2/analysis/MethodAnalyzer;->analyzedInstructions:Lorg/jf/util/SparseArray;

    add-int/lit8 v1, v1, 0x1

    invoke-virtual {v7, v1}, Lorg/jf/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/jf/dexlib2/analysis/AnalyzedInstruction;

    .line 519
    invoke-direct {p0, v4, v1, v3, v0}, Lorg/jf/dexlib2/analysis/MethodAnalyzer;->addPredecessorSuccessor(Lorg/jf/dexlib2/analysis/AnalyzedInstruction;Lorg/jf/dexlib2/analysis/AnalyzedInstruction;[[Lorg/jf/dexlib2/analysis/AnalyzedInstruction;Ljava/util/BitSet;)V

    goto :goto_3

    .line 515
    :cond_6
    new-instance p0, Lorg/jf/dexlib2/analysis/AnalysisException;

    const-string v0, "Execution can continue past the last instruction"

    new-array v1, v2, [Ljava/lang/Object;

    invoke-direct {p0, v0, v1}, Lorg/jf/dexlib2/analysis/AnalysisException;-><init>(Ljava/lang/String;[Ljava/lang/Object;)V

    throw p0

    .line 522
    :cond_7
    :goto_3
    iget-object v1, v4, Lorg/jf/dexlib2/analysis/AnalyzedInstruction;->instruction:Lorg/jf/dexlib2/iface/instruction/Instruction;

    instance-of v1, v1, Lorg/jf/dexlib2/iface/instruction/OffsetInstruction;

    if-eqz v1, :cond_5

    .line 523
    iget-object v1, v4, Lorg/jf/dexlib2/analysis/AnalyzedInstruction;->instruction:Lorg/jf/dexlib2/iface/instruction/Instruction;

    check-cast v1, Lorg/jf/dexlib2/iface/instruction/OffsetInstruction;

    .line 525
    sget-object v7, Lorg/jf/dexlib2/Opcode;->PACKED_SWITCH:Lorg/jf/dexlib2/Opcode;

    if-eq v5, v7, :cond_8

    sget-object v7, Lorg/jf/dexlib2/Opcode;->SPARSE_SWITCH:Lorg/jf/dexlib2/Opcode;

    if-eq v5, v7, :cond_8

    .line 543
    sget-object v7, Lorg/jf/dexlib2/Opcode;->FILL_ARRAY_DATA:Lorg/jf/dexlib2/Opcode;

    if-eq v5, v7, :cond_5

    .line 544
    invoke-interface {v1}, Lorg/jf/dexlib2/iface/instruction/OffsetInstruction;->getCodeOffset()I

    move-result v1

    .line 545
    iget-object v5, p0, Lorg/jf/dexlib2/analysis/MethodAnalyzer;->analyzedInstructions:Lorg/jf/util/SparseArray;

    add-int/2addr v6, v1

    invoke-virtual {v5, v6}, Lorg/jf/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/jf/dexlib2/analysis/AnalyzedInstruction;

    .line 547
    invoke-direct {p0, v4, v1, v3, v0}, Lorg/jf/dexlib2/analysis/MethodAnalyzer;->addPredecessorSuccessor(Lorg/jf/dexlib2/analysis/AnalyzedInstruction;Lorg/jf/dexlib2/analysis/AnalyzedInstruction;[[Lorg/jf/dexlib2/analysis/AnalyzedInstruction;Ljava/util/BitSet;)V

    goto :goto_2

    .line 526
    :cond_8
    iget-object v5, p0, Lorg/jf/dexlib2/analysis/MethodAnalyzer;->analyzedInstructions:Lorg/jf/util/SparseArray;

    .line 527
    invoke-interface {v1}, Lorg/jf/dexlib2/iface/instruction/OffsetInstruction;->getCodeOffset()I

    move-result v1

    add-int/2addr v1, v6

    .line 526
    invoke-virtual {v5, v1}, Lorg/jf/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/jf/dexlib2/analysis/AnalyzedInstruction;

    if-eqz v1, :cond_a

    .line 531
    iget-object v1, v1, Lorg/jf/dexlib2/analysis/AnalyzedInstruction;->instruction:Lorg/jf/dexlib2/iface/instruction/Instruction;

    check-cast v1, Lorg/jf/dexlib2/iface/instruction/SwitchPayload;

    .line 533
    invoke-interface {v1}, Lorg/jf/dexlib2/iface/instruction/SwitchPayload;->getSwitchElements()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_4
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_5

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lorg/jf/dexlib2/iface/instruction/SwitchElement;

    .line 534
    iget-object v7, p0, Lorg/jf/dexlib2/analysis/MethodAnalyzer;->analyzedInstructions:Lorg/jf/util/SparseArray;

    .line 535
    invoke-interface {v5}, Lorg/jf/dexlib2/iface/instruction/SwitchElement;->getOffset()I

    move-result v5

    add-int/2addr v5, v6

    .line 534
    invoke-virtual {v7, v5}, Lorg/jf/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lorg/jf/dexlib2/analysis/AnalyzedInstruction;

    if-eqz v5, :cond_9

    .line 540
    invoke-direct {p0, v4, v5, v3, v0}, Lorg/jf/dexlib2/analysis/MethodAnalyzer;->addPredecessorSuccessor(Lorg/jf/dexlib2/analysis/AnalyzedInstruction;Lorg/jf/dexlib2/analysis/AnalyzedInstruction;[[Lorg/jf/dexlib2/analysis/AnalyzedInstruction;Ljava/util/BitSet;)V

    goto :goto_4

    .line 537
    :cond_9
    new-instance p0, Lorg/jf/dexlib2/analysis/AnalysisException;

    const-string v0, "Invalid switch target offset"

    new-array v1, v2, [Ljava/lang/Object;

    invoke-direct {p0, v0, v1}, Lorg/jf/dexlib2/analysis/AnalysisException;-><init>(Ljava/lang/String;[Ljava/lang/Object;)V

    throw p0

    .line 529
    :cond_a
    new-instance p0, Lorg/jf/dexlib2/analysis/AnalysisException;

    const-string v0, "Invalid switch payload offset"

    new-array v1, v2, [Ljava/lang/Object;

    invoke-direct {p0, v0, v1}, Lorg/jf/dexlib2/analysis/AnalysisException;-><init>(Ljava/lang/String;[Ljava/lang/Object;)V

    throw p0

    :cond_b
    return-void
.end method

.method static canPropagateTypeAfterInstanceOf(Lorg/jf/dexlib2/analysis/AnalyzedInstruction;Lorg/jf/dexlib2/analysis/AnalyzedInstruction;Lorg/jf/dexlib2/analysis/ClassPath;)Z
    .locals 3

    .line 1218
    invoke-virtual {p2}, Lorg/jf/dexlib2/analysis/ClassPath;->isArt()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 1222
    :cond_0
    iget-object v0, p1, Lorg/jf/dexlib2/analysis/AnalyzedInstruction;->instruction:Lorg/jf/dexlib2/iface/instruction/Instruction;

    .line 1223
    check-cast v0, Lorg/jf/dexlib2/iface/instruction/formats/Instruction21t;

    invoke-interface {v0}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction21t;->getRegisterA()I

    move-result v0

    invoke-virtual {p0}, Lorg/jf/dexlib2/analysis/AnalyzedInstruction;->getDestinationRegister()I

    move-result v2

    if-ne v0, v2, :cond_1

    .line 1224
    invoke-virtual {p0}, Lorg/jf/dexlib2/analysis/AnalyzedInstruction;->getInstruction()Lorg/jf/dexlib2/iface/instruction/Instruction;

    move-result-object v0

    check-cast v0, Lorg/jf/dexlib2/iface/instruction/formats/Instruction22c;

    invoke-interface {v0}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction22c;->getReference()Lorg/jf/dexlib2/iface/reference/Reference;

    move-result-object v0

    .line 1225
    check-cast v0, Lorg/jf/dexlib2/iface/reference/TypeReference;

    invoke-static {p2, v0}, Lorg/jf/dexlib2/analysis/RegisterType;->getRegisterType(Lorg/jf/dexlib2/analysis/ClassPath;Ljava/lang/CharSequence;)Lorg/jf/dexlib2/analysis/RegisterType;

    move-result-object p2

    .line 1228
    :try_start_0
    iget-object v0, p2, Lorg/jf/dexlib2/analysis/RegisterType;->type:Lorg/jf/dexlib2/analysis/TypeProto;

    if-eqz v0, :cond_1

    iget-object v0, p2, Lorg/jf/dexlib2/analysis/RegisterType;->type:Lorg/jf/dexlib2/analysis/TypeProto;

    invoke-interface {v0}, Lorg/jf/dexlib2/analysis/TypeProto;->isInterface()Z

    move-result v0

    if-nez v0, :cond_1

    .line 1229
    invoke-virtual {p0}, Lorg/jf/dexlib2/analysis/AnalyzedInstruction;->getInstruction()Lorg/jf/dexlib2/iface/instruction/Instruction;

    move-result-object p0

    check-cast p0, Lorg/jf/dexlib2/iface/instruction/TwoRegisterInstruction;

    .line 1230
    invoke-interface {p0}, Lorg/jf/dexlib2/iface/instruction/TwoRegisterInstruction;->getRegisterB()I

    move-result p0

    .line 1232
    invoke-virtual {p1, p0}, Lorg/jf/dexlib2/analysis/AnalyzedInstruction;->getPreInstructionRegisterType(I)Lorg/jf/dexlib2/analysis/RegisterType;

    move-result-object p0

    .line 1234
    invoke-static {p0, p2}, Lorg/jf/dexlib2/analysis/MethodAnalyzer;->isNotWideningConversion(Lorg/jf/dexlib2/analysis/RegisterType;Lorg/jf/dexlib2/analysis/RegisterType;)Z

    move-result p0
    :try_end_0
    .catch Lorg/jf/dexlib2/analysis/UnresolvedClassException; {:try_start_0 .. :try_end_0} :catch_0

    return p0

    :catch_0
    :cond_1
    return v1
.end method

.method private static checkRegister(Lorg/jf/dexlib2/analysis/RegisterType;ILjava/util/BitSet;)V
    .locals 1

    .line 1960
    iget-byte v0, p0, Lorg/jf/dexlib2/analysis/RegisterType;->category:B

    invoke-virtual {p2, v0}, Ljava/util/BitSet;->get(I)Z

    move-result p2

    if-eqz p2, :cond_0

    return-void

    .line 1961
    :cond_0
    new-instance p2, Lorg/jf/dexlib2/analysis/AnalysisException;

    .line 1962
    invoke-virtual {p0}, Lorg/jf/dexlib2/analysis/RegisterType;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    filled-new-array {p0, p1}, [Ljava/lang/Object;

    move-result-object p0

    .line 1961
    const-string p1, "Invalid register type %s for register v%d."

    invoke-static {p1, p0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    const/4 p1, 0x0

    new-array p1, p1, [Ljava/lang/Object;

    invoke-direct {p2, p0, p1}, Lorg/jf/dexlib2/analysis/AnalysisException;-><init>(Ljava/lang/String;[Ljava/lang/Object;)V

    throw p2
.end method

.method private static checkWidePair(ILorg/jf/dexlib2/analysis/AnalyzedInstruction;)V
    .locals 1

    add-int/lit8 v0, p0, 0x1

    .line 1967
    iget-object p1, p1, Lorg/jf/dexlib2/analysis/AnalyzedInstruction;->postRegisterMap:[Lorg/jf/dexlib2/analysis/RegisterType;

    array-length p1, p1

    if-ge v0, p1, :cond_0

    return-void

    .line 1968
    :cond_0
    new-instance p1, Lorg/jf/dexlib2/analysis/AnalysisException;

    .line 1969
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    .line 1968
    const-string v0, "v%d cannot be used as the first register in a wide registerpair because it is the last register."

    invoke-static {v0, p0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/Object;

    invoke-direct {p1, p0, v0}, Lorg/jf/dexlib2/analysis/AnalysisException;-><init>(Ljava/lang/String;[Ljava/lang/Object;)V

    throw p1
.end method

.method private static getAndCheckSourceRegister(Lorg/jf/dexlib2/analysis/AnalyzedInstruction;ILjava/util/BitSet;)Lorg/jf/dexlib2/analysis/RegisterType;
    .locals 2

    .line 1944
    invoke-virtual {p0, p1}, Lorg/jf/dexlib2/analysis/AnalyzedInstruction;->getPreInstructionRegisterType(I)Lorg/jf/dexlib2/analysis/RegisterType;

    move-result-object v0

    .line 1946
    invoke-static {v0, p1, p2}, Lorg/jf/dexlib2/analysis/MethodAnalyzer;->checkRegister(Lorg/jf/dexlib2/analysis/RegisterType;ILjava/util/BitSet;)V

    .line 1948
    sget-object v1, Lorg/jf/dexlib2/analysis/MethodAnalyzer;->WideLowCategories:Ljava/util/BitSet;

    if-ne p2, v1, :cond_0

    .line 1949
    invoke-static {v0, p1, v1}, Lorg/jf/dexlib2/analysis/MethodAnalyzer;->checkRegister(Lorg/jf/dexlib2/analysis/RegisterType;ILjava/util/BitSet;)V

    .line 1950
    invoke-static {p1, p0}, Lorg/jf/dexlib2/analysis/MethodAnalyzer;->checkWidePair(ILorg/jf/dexlib2/analysis/AnalyzedInstruction;)V

    add-int/lit8 p1, p1, 0x1

    .line 1952
    invoke-virtual {p0, p1}, Lorg/jf/dexlib2/analysis/AnalyzedInstruction;->getPreInstructionRegisterType(I)Lorg/jf/dexlib2/analysis/RegisterType;

    move-result-object p0

    .line 1953
    sget-object p2, Lorg/jf/dexlib2/analysis/MethodAnalyzer;->WideHighCategories:Ljava/util/BitSet;

    invoke-static {p0, p1, p2}, Lorg/jf/dexlib2/analysis/MethodAnalyzer;->checkRegister(Lorg/jf/dexlib2/analysis/RegisterType;ILjava/util/BitSet;)V

    :cond_0
    return-object v0
.end method

.method private getDestTypeForLiteralShiftRight(Lorg/jf/dexlib2/analysis/AnalyzedInstruction;Z)Lorg/jf/dexlib2/analysis/RegisterType;
    .locals 6

    .line 1514
    iget-object p0, p1, Lorg/jf/dexlib2/analysis/AnalyzedInstruction;->instruction:Lorg/jf/dexlib2/iface/instruction/Instruction;

    check-cast p0, Lorg/jf/dexlib2/iface/instruction/TwoRegisterInstruction;

    .line 1516
    invoke-interface {p0}, Lorg/jf/dexlib2/iface/instruction/TwoRegisterInstruction;->getRegisterB()I

    move-result p0

    sget-object v0, Lorg/jf/dexlib2/analysis/MethodAnalyzer;->Primitive32BitCategories:Ljava/util/BitSet;

    invoke-static {p1, p0, v0}, Lorg/jf/dexlib2/analysis/MethodAnalyzer;->getAndCheckSourceRegister(Lorg/jf/dexlib2/analysis/AnalyzedInstruction;ILjava/util/BitSet;)Lorg/jf/dexlib2/analysis/RegisterType;

    move-result-object p0

    .line 1518
    iget-object p1, p1, Lorg/jf/dexlib2/analysis/AnalyzedInstruction;->instruction:Lorg/jf/dexlib2/iface/instruction/Instruction;

    check-cast p1, Lorg/jf/dexlib2/iface/instruction/NarrowLiteralInstruction;

    invoke-interface {p1}, Lorg/jf/dexlib2/iface/instruction/NarrowLiteralInstruction;->getNarrowLiteral()I

    move-result p1

    int-to-long v0, p1

    const-wide/16 v2, 0x0

    cmp-long p1, v0, v2

    if-nez p1, :cond_0

    return-object p0

    :cond_0
    if-nez p2, :cond_1

    .line 1526
    sget-object p1, Lorg/jf/dexlib2/analysis/RegisterType;->INTEGER_TYPE:Lorg/jf/dexlib2/analysis/RegisterType;

    goto :goto_0

    :cond_1
    move-object p1, p0

    :goto_0
    const-wide/16 v2, 0x1f

    and-long/2addr v0, v2

    .line 1533
    iget-byte p0, p0, Lorg/jf/dexlib2/analysis/RegisterType;->category:B

    const-wide/16 v2, 0x8

    packed-switch p0, :pswitch_data_0

    return-object p1

    :pswitch_0
    const-wide/16 v2, 0x10

    const-wide/16 v4, 0x18

    cmp-long p0, v0, v4

    if-nez p2, :cond_3

    if-lez p0, :cond_2

    .line 1538
    sget-object p0, Lorg/jf/dexlib2/analysis/RegisterType;->POS_BYTE_TYPE:Lorg/jf/dexlib2/analysis/RegisterType;

    return-object p0

    :cond_2
    cmp-long p0, v0, v2

    if-ltz p0, :cond_5

    .line 1541
    sget-object p0, Lorg/jf/dexlib2/analysis/RegisterType;->CHAR_TYPE:Lorg/jf/dexlib2/analysis/RegisterType;

    return-object p0

    :cond_3
    if-ltz p0, :cond_4

    .line 1545
    sget-object p0, Lorg/jf/dexlib2/analysis/RegisterType;->BYTE_TYPE:Lorg/jf/dexlib2/analysis/RegisterType;

    return-object p0

    :cond_4
    cmp-long p0, v0, v2

    if-ltz p0, :cond_5

    .line 1548
    sget-object p0, Lorg/jf/dexlib2/analysis/RegisterType;->SHORT_TYPE:Lorg/jf/dexlib2/analysis/RegisterType;

    return-object p0

    :pswitch_1
    cmp-long p0, v0, v2

    if-lez p0, :cond_5

    .line 1564
    sget-object p0, Lorg/jf/dexlib2/analysis/RegisterType;->POS_BYTE_TYPE:Lorg/jf/dexlib2/analysis/RegisterType;

    return-object p0

    :pswitch_2
    cmp-long p0, v0, v2

    if-ltz p0, :cond_5

    .line 1559
    sget-object p0, Lorg/jf/dexlib2/analysis/RegisterType;->POS_BYTE_TYPE:Lorg/jf/dexlib2/analysis/RegisterType;

    return-object p0

    :pswitch_3
    if-eqz p2, :cond_5

    cmp-long p0, v0, v2

    if-ltz p0, :cond_5

    .line 1554
    sget-object p0, Lorg/jf/dexlib2/analysis/RegisterType;->BYTE_TYPE:Lorg/jf/dexlib2/analysis/RegisterType;

    return-object p0

    .line 1570
    :pswitch_4
    sget-object p0, Lorg/jf/dexlib2/analysis/RegisterType;->POS_BYTE_TYPE:Lorg/jf/dexlib2/analysis/RegisterType;

    return-object p0

    :cond_5
    :pswitch_5
    return-object p1

    .line 1574
    :pswitch_6
    sget-object p0, Lorg/jf/dexlib2/analysis/RegisterType;->NULL_TYPE:Lorg/jf/dexlib2/analysis/RegisterType;

    return-object p0

    nop

    :pswitch_data_0
    .packed-switch 0x2
        :pswitch_6
        :pswitch_6
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
        :pswitch_0
    .end packed-switch
.end method

.method private initializeRefAndPropagateChanges(Lorg/jf/dexlib2/analysis/AnalyzedInstruction;ILorg/jf/dexlib2/analysis/RegisterType;)V
    .locals 2

    .line 386
    new-instance v0, Ljava/util/BitSet;

    iget-object v1, p0, Lorg/jf/dexlib2/analysis/MethodAnalyzer;->analyzedInstructions:Lorg/jf/util/SparseArray;

    invoke-virtual {v1}, Lorg/jf/util/SparseArray;->size()I

    move-result v1

    invoke-direct {v0, v1}, Ljava/util/BitSet;-><init>(I)V

    .line 388
    invoke-virtual {p1, p2, p3}, Lorg/jf/dexlib2/analysis/AnalyzedInstruction;->setPostRegisterType(ILorg/jf/dexlib2/analysis/RegisterType;)Z

    move-result v1

    if-eqz v1, :cond_1

    const/4 v1, 0x0

    .line 392
    invoke-direct {p0, p1, p2, v0, v1}, Lorg/jf/dexlib2/analysis/MethodAnalyzer;->propagateRegisterToSuccessors(Lorg/jf/dexlib2/analysis/AnalyzedInstruction;ILjava/util/BitSet;Z)V

    .line 394
    invoke-direct {p0, v0, p2, v1}, Lorg/jf/dexlib2/analysis/MethodAnalyzer;->propagateChanges(Ljava/util/BitSet;IZ)V

    .line 396
    iget-byte v0, p3, Lorg/jf/dexlib2/analysis/RegisterType;->category:B

    const/16 v1, 0xc

    if-ne v0, v1, :cond_0

    .line 397
    invoke-static {p2, p1}, Lorg/jf/dexlib2/analysis/MethodAnalyzer;->checkWidePair(ILorg/jf/dexlib2/analysis/AnalyzedInstruction;)V

    add-int/lit8 p2, p2, 0x1

    .line 398
    sget-object p3, Lorg/jf/dexlib2/analysis/RegisterType;->LONG_HI_TYPE:Lorg/jf/dexlib2/analysis/RegisterType;

    invoke-direct {p0, p1, p2, p3}, Lorg/jf/dexlib2/analysis/MethodAnalyzer;->setPostRegisterTypeAndPropagateChanges(Lorg/jf/dexlib2/analysis/AnalyzedInstruction;ILorg/jf/dexlib2/analysis/RegisterType;)V

    return-void

    .line 399
    :cond_0
    iget-byte p3, p3, Lorg/jf/dexlib2/analysis/RegisterType;->category:B

    const/16 v0, 0xe

    if-ne p3, v0, :cond_1

    .line 400
    invoke-static {p2, p1}, Lorg/jf/dexlib2/analysis/MethodAnalyzer;->checkWidePair(ILorg/jf/dexlib2/analysis/AnalyzedInstruction;)V

    add-int/lit8 p2, p2, 0x1

    .line 401
    sget-object p3, Lorg/jf/dexlib2/analysis/RegisterType;->DOUBLE_HI_TYPE:Lorg/jf/dexlib2/analysis/RegisterType;

    invoke-direct {p0, p1, p2, p3}, Lorg/jf/dexlib2/analysis/MethodAnalyzer;->setPostRegisterTypeAndPropagateChanges(Lorg/jf/dexlib2/analysis/AnalyzedInstruction;ILorg/jf/dexlib2/analysis/RegisterType;)V

    :cond_1
    return-void
.end method

.method public static isNotWideningConversion(Lorg/jf/dexlib2/analysis/RegisterType;Lorg/jf/dexlib2/analysis/RegisterType;)Z
    .locals 3

    .line 1199
    iget-object v0, p0, Lorg/jf/dexlib2/analysis/RegisterType;->type:Lorg/jf/dexlib2/analysis/TypeProto;

    const/4 v1, 0x1

    if-eqz v0, :cond_2

    iget-object v0, p1, Lorg/jf/dexlib2/analysis/RegisterType;->type:Lorg/jf/dexlib2/analysis/TypeProto;

    if-eqz v0, :cond_2

    .line 1202
    iget-object v0, p0, Lorg/jf/dexlib2/analysis/RegisterType;->type:Lorg/jf/dexlib2/analysis/TypeProto;

    invoke-interface {v0}, Lorg/jf/dexlib2/analysis/TypeProto;->isInterface()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1203
    iget-object p1, p1, Lorg/jf/dexlib2/analysis/RegisterType;->type:Lorg/jf/dexlib2/analysis/TypeProto;

    iget-object p0, p0, Lorg/jf/dexlib2/analysis/RegisterType;->type:Lorg/jf/dexlib2/analysis/TypeProto;

    invoke-interface {p0}, Lorg/jf/dexlib2/analysis/TypeProto;->getType()Ljava/lang/String;

    move-result-object p0

    invoke-interface {p1, p0}, Lorg/jf/dexlib2/analysis/TypeProto;->implementsInterface(Ljava/lang/String;)Z

    move-result p0

    return p0

    .line 1205
    :cond_0
    iget-object v0, p1, Lorg/jf/dexlib2/analysis/RegisterType;->type:Lorg/jf/dexlib2/analysis/TypeProto;

    iget-object v2, p0, Lorg/jf/dexlib2/analysis/RegisterType;->type:Lorg/jf/dexlib2/analysis/TypeProto;

    invoke-interface {v0, v2}, Lorg/jf/dexlib2/analysis/TypeProto;->getCommonSuperclass(Lorg/jf/dexlib2/analysis/TypeProto;)Lorg/jf/dexlib2/analysis/TypeProto;

    move-result-object v0

    .line 1206
    invoke-interface {v0}, Lorg/jf/dexlib2/analysis/TypeProto;->getType()Ljava/lang/String;

    move-result-object v2

    iget-object p0, p0, Lorg/jf/dexlib2/analysis/RegisterType;->type:Lorg/jf/dexlib2/analysis/TypeProto;

    invoke-interface {p0}, Lorg/jf/dexlib2/analysis/TypeProto;->getType()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v2, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    return v1

    .line 1209
    :cond_1
    invoke-interface {v0}, Lorg/jf/dexlib2/analysis/TypeProto;->getType()Ljava/lang/String;

    move-result-object p0

    iget-object p1, p1, Lorg/jf/dexlib2/analysis/RegisterType;->type:Lorg/jf/dexlib2/analysis/TypeProto;

    invoke-interface {p1}, Lorg/jf/dexlib2/analysis/TypeProto;->getType()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_2

    const/4 p0, 0x0

    return p0

    :cond_2
    return v1
.end method

.method private normalizeMethodReference(Lorg/jf/dexlib2/iface/reference/MethodReference;)Lorg/jf/dexlib2/iface/reference/MethodReference;
    .locals 6

    .line 1975
    iget-object v0, p0, Lorg/jf/dexlib2/analysis/MethodAnalyzer;->classPath:Lorg/jf/dexlib2/analysis/ClassPath;

    invoke-interface {p1}, Lorg/jf/dexlib2/iface/reference/MethodReference;->getDefiningClass()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/jf/dexlib2/analysis/ClassPath;->getClass(Ljava/lang/CharSequence;)Lorg/jf/dexlib2/analysis/TypeProto;

    move-result-object v0

    const/4 v1, 0x0

    .line 1978
    :try_start_0
    invoke-interface {v0, p1}, Lorg/jf/dexlib2/analysis/TypeProto;->findMethodIndexInVtable(Lorg/jf/dexlib2/iface/reference/MethodReference;)I

    move-result p1
    :try_end_0
    .catch Lorg/jf/dexlib2/analysis/UnresolvedClassException; {:try_start_0 .. :try_end_0} :catch_0

    if-gez p1, :cond_0

    return-object v1

    .line 1987
    :cond_0
    iget-object v1, p0, Lorg/jf/dexlib2/analysis/MethodAnalyzer;->classPath:Lorg/jf/dexlib2/analysis/ClassPath;

    iget-object v2, p0, Lorg/jf/dexlib2/analysis/MethodAnalyzer;->method:Lorg/jf/dexlib2/iface/Method;

    invoke-interface {v2}, Lorg/jf/dexlib2/iface/Method;->getDefiningClass()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lorg/jf/dexlib2/analysis/ClassPath;->getClass(Ljava/lang/CharSequence;)Lorg/jf/dexlib2/analysis/TypeProto;

    move-result-object v1

    move-object v2, v1

    check-cast v2, Lorg/jf/dexlib2/analysis/ClassProto;

    .line 1989
    invoke-interface {v0, p1}, Lorg/jf/dexlib2/analysis/TypeProto;->getMethodByVtableIndex(I)Lorg/jf/dexlib2/iface/Method;

    move-result-object v1

    .line 1992
    :cond_1
    :goto_0
    invoke-interface {v0}, Lorg/jf/dexlib2/analysis/TypeProto;->getSuperclass()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 1996
    iget-object v3, p0, Lorg/jf/dexlib2/analysis/MethodAnalyzer;->classPath:Lorg/jf/dexlib2/analysis/ClassPath;

    invoke-virtual {v3, v0}, Lorg/jf/dexlib2/analysis/ClassPath;->getClass(Ljava/lang/CharSequence;)Lorg/jf/dexlib2/analysis/TypeProto;

    move-result-object v0

    .line 1997
    invoke-interface {v0, p1}, Lorg/jf/dexlib2/analysis/TypeProto;->getMethodByVtableIndex(I)Lorg/jf/dexlib2/iface/Method;

    move-result-object v3

    if-nez v3, :cond_3

    :cond_2
    return-object v1

    .line 2002
    :cond_3
    invoke-virtual {v3, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_1

    const/4 v4, 0x1

    const/4 v5, 0x0

    .line 2003
    invoke-static {v2, v3, v5, v5, v4}, Lorg/jf/dexlib2/analysis/AnalyzedMethodUtil;->canAccess(Lorg/jf/dexlib2/analysis/TypeProto;Lorg/jf/dexlib2/iface/Method;ZZZ)Z

    move-result v4

    if-eqz v4, :cond_1

    move-object v1, v3

    goto :goto_0

    :catch_0
    return-object v1
.end method

.method private overridePredecessorRegisterTypeAndPropagateChanges(Lorg/jf/dexlib2/analysis/AnalyzedInstruction;Lorg/jf/dexlib2/analysis/AnalyzedInstruction;ILorg/jf/dexlib2/analysis/RegisterType;)V
    .locals 3

    .line 362
    new-instance v0, Ljava/util/BitSet;

    iget-object v1, p0, Lorg/jf/dexlib2/analysis/MethodAnalyzer;->analyzedInstructions:Lorg/jf/util/SparseArray;

    invoke-virtual {v1}, Lorg/jf/util/SparseArray;->size()I

    move-result v1

    invoke-direct {v0, v1}, Ljava/util/BitSet;-><init>(I)V

    .line 364
    iget-object v1, p0, Lorg/jf/dexlib2/analysis/MethodAnalyzer;->analyzedState:Ljava/util/BitSet;

    invoke-virtual {p1, p2, p3, p4, v1}, Lorg/jf/dexlib2/analysis/AnalyzedInstruction;->overridePredecessorRegisterType(Lorg/jf/dexlib2/analysis/AnalyzedInstruction;ILorg/jf/dexlib2/analysis/RegisterType;Ljava/util/BitSet;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 368
    iget v1, p1, Lorg/jf/dexlib2/analysis/AnalyzedInstruction;->instructionIndex:I

    invoke-virtual {v0, v1}, Ljava/util/BitSet;->set(I)V

    const/4 v1, 0x1

    .line 370
    invoke-direct {p0, v0, p3, v1}, Lorg/jf/dexlib2/analysis/MethodAnalyzer;->propagateChanges(Ljava/util/BitSet;IZ)V

    .line 372
    iget-byte v0, p4, Lorg/jf/dexlib2/analysis/RegisterType;->category:B

    const/16 v2, 0xc

    if-ne v0, v2, :cond_0

    .line 373
    invoke-static {p3, p1}, Lorg/jf/dexlib2/analysis/MethodAnalyzer;->checkWidePair(ILorg/jf/dexlib2/analysis/AnalyzedInstruction;)V

    add-int/2addr p3, v1

    .line 374
    sget-object p4, Lorg/jf/dexlib2/analysis/RegisterType;->LONG_HI_TYPE:Lorg/jf/dexlib2/analysis/RegisterType;

    invoke-direct {p0, p1, p2, p3, p4}, Lorg/jf/dexlib2/analysis/MethodAnalyzer;->overridePredecessorRegisterTypeAndPropagateChanges(Lorg/jf/dexlib2/analysis/AnalyzedInstruction;Lorg/jf/dexlib2/analysis/AnalyzedInstruction;ILorg/jf/dexlib2/analysis/RegisterType;)V

    return-void

    .line 376
    :cond_0
    iget-byte p4, p4, Lorg/jf/dexlib2/analysis/RegisterType;->category:B

    const/16 v0, 0xe

    if-ne p4, v0, :cond_1

    .line 377
    invoke-static {p3, p1}, Lorg/jf/dexlib2/analysis/MethodAnalyzer;->checkWidePair(ILorg/jf/dexlib2/analysis/AnalyzedInstruction;)V

    add-int/2addr p3, v1

    .line 378
    sget-object p4, Lorg/jf/dexlib2/analysis/RegisterType;->DOUBLE_HI_TYPE:Lorg/jf/dexlib2/analysis/RegisterType;

    invoke-direct {p0, p1, p2, p3, p4}, Lorg/jf/dexlib2/analysis/MethodAnalyzer;->overridePredecessorRegisterTypeAndPropagateChanges(Lorg/jf/dexlib2/analysis/AnalyzedInstruction;Lorg/jf/dexlib2/analysis/AnalyzedInstruction;ILorg/jf/dexlib2/analysis/RegisterType;)V

    :cond_1
    return-void
.end method

.method private propagateChanges(Ljava/util/BitSet;IZ)V
    .locals 2

    .line 345
    :cond_0
    invoke-virtual {p1}, Ljava/util/BitSet;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1

    const/4 v0, 0x0

    .line 346
    invoke-virtual {p1, v0}, Ljava/util/BitSet;->nextSetBit(I)I

    move-result v0

    :goto_0
    if-ltz v0, :cond_0

    .line 350
    invoke-virtual {p1, v0}, Ljava/util/BitSet;->clear(I)V

    .line 352
    iget-object v1, p0, Lorg/jf/dexlib2/analysis/MethodAnalyzer;->analyzedInstructions:Lorg/jf/util/SparseArray;

    invoke-virtual {v1, v0}, Lorg/jf/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/jf/dexlib2/analysis/AnalyzedInstruction;

    invoke-direct {p0, v1, p2, p1, p3}, Lorg/jf/dexlib2/analysis/MethodAnalyzer;->propagateRegisterToSuccessors(Lorg/jf/dexlib2/analysis/AnalyzedInstruction;ILjava/util/BitSet;Z)V

    add-int/lit8 v0, v0, 0x1

    .line 348
    invoke-virtual {p1, v0}, Ljava/util/BitSet;->nextSetBit(I)I

    move-result v0

    goto :goto_0

    :cond_1
    return-void
.end method

.method private propagateParameterTypes(I)V
    .locals 8

    .line 291
    iget-object v0, p0, Lorg/jf/dexlib2/analysis/MethodAnalyzer;->method:Lorg/jf/dexlib2/iface/Method;

    invoke-interface {v0}, Lorg/jf/dexlib2/iface/Method;->getParameters()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/jf/dexlib2/iface/MethodParameter;

    .line 292
    invoke-static {v3}, Lorg/jf/dexlib2/util/TypeUtils;->isWideType(Lorg/jf/dexlib2/iface/reference/TypeReference;)Z

    move-result v4

    .line 298
    iget-object v5, p0, Lorg/jf/dexlib2/analysis/MethodAnalyzer;->startOfMethod:Lorg/jf/dexlib2/analysis/AnalyzedInstruction;

    if-eqz v4, :cond_0

    add-int/lit8 v4, v2, 0x1

    add-int v6, p1, v2

    const/4 v7, 0x1

    .line 294
    invoke-static {v3, v7}, Lorg/jf/dexlib2/analysis/RegisterType;->getWideRegisterType(Ljava/lang/CharSequence;Z)Lorg/jf/dexlib2/analysis/RegisterType;

    move-result-object v7

    .line 293
    invoke-direct {p0, v5, v6, v7}, Lorg/jf/dexlib2/analysis/MethodAnalyzer;->setPostRegisterTypeAndPropagateChanges(Lorg/jf/dexlib2/analysis/AnalyzedInstruction;ILorg/jf/dexlib2/analysis/RegisterType;)V

    .line 295
    iget-object v5, p0, Lorg/jf/dexlib2/analysis/MethodAnalyzer;->startOfMethod:Lorg/jf/dexlib2/analysis/AnalyzedInstruction;

    add-int/lit8 v2, v2, 0x2

    add-int/2addr v4, p1

    .line 296
    invoke-static {v3, v1}, Lorg/jf/dexlib2/analysis/RegisterType;->getWideRegisterType(Ljava/lang/CharSequence;Z)Lorg/jf/dexlib2/analysis/RegisterType;

    move-result-object v3

    .line 295
    invoke-direct {p0, v5, v4, v3}, Lorg/jf/dexlib2/analysis/MethodAnalyzer;->setPostRegisterTypeAndPropagateChanges(Lorg/jf/dexlib2/analysis/AnalyzedInstruction;ILorg/jf/dexlib2/analysis/RegisterType;)V

    goto :goto_0

    :cond_0
    add-int/lit8 v4, v2, 0x1

    add-int/2addr v2, p1

    .line 298
    iget-object v6, p0, Lorg/jf/dexlib2/analysis/MethodAnalyzer;->classPath:Lorg/jf/dexlib2/analysis/ClassPath;

    .line 299
    invoke-static {v6, v3}, Lorg/jf/dexlib2/analysis/RegisterType;->getRegisterType(Lorg/jf/dexlib2/analysis/ClassPath;Ljava/lang/CharSequence;)Lorg/jf/dexlib2/analysis/RegisterType;

    move-result-object v3

    .line 298
    invoke-direct {p0, v5, v2, v3}, Lorg/jf/dexlib2/analysis/MethodAnalyzer;->setPostRegisterTypeAndPropagateChanges(Lorg/jf/dexlib2/analysis/AnalyzedInstruction;ILorg/jf/dexlib2/analysis/RegisterType;)V

    move v2, v4

    goto :goto_0

    :cond_1
    return-void
.end method

.method private propagateRegisterToSuccessors(Lorg/jf/dexlib2/analysis/AnalyzedInstruction;ILjava/util/BitSet;Z)V
    .locals 3

    .line 429
    invoke-virtual {p1, p2}, Lorg/jf/dexlib2/analysis/AnalyzedInstruction;->getPostInstructionRegisterType(I)Lorg/jf/dexlib2/analysis/RegisterType;

    move-result-object v0

    .line 430
    iget-object p1, p1, Lorg/jf/dexlib2/analysis/AnalyzedInstruction;->successors:Ljava/util/LinkedList;

    invoke-virtual {p1}, Ljava/util/LinkedList;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_0
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/jf/dexlib2/analysis/AnalyzedInstruction;

    .line 431
    iget-object v2, p0, Lorg/jf/dexlib2/analysis/MethodAnalyzer;->analyzedState:Ljava/util/BitSet;

    invoke-virtual {v1, p2, v0, v2, p4}, Lorg/jf/dexlib2/analysis/AnalyzedInstruction;->mergeRegister(ILorg/jf/dexlib2/analysis/RegisterType;Ljava/util/BitSet;Z)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 432
    iget v1, v1, Lorg/jf/dexlib2/analysis/AnalyzedInstruction;->instructionIndex:I

    invoke-virtual {p3, v1}, Ljava/util/BitSet;->set(I)V

    goto :goto_0

    :cond_1
    return-void
.end method

.method private setDestinationRegisterTypeAndPropagateChanges(Lorg/jf/dexlib2/analysis/AnalyzedInstruction;Lorg/jf/dexlib2/analysis/RegisterType;)V
    .locals 1

    .line 336
    invoke-virtual {p1}, Lorg/jf/dexlib2/analysis/AnalyzedInstruction;->getDestinationRegister()I

    move-result v0

    invoke-direct {p0, p1, v0, p2}, Lorg/jf/dexlib2/analysis/MethodAnalyzer;->setPostRegisterTypeAndPropagateChanges(Lorg/jf/dexlib2/analysis/AnalyzedInstruction;ILorg/jf/dexlib2/analysis/RegisterType;)V

    return-void
.end method

.method private setPostRegisterTypeAndPropagateChanges(Lorg/jf/dexlib2/analysis/AnalyzedInstruction;ILorg/jf/dexlib2/analysis/RegisterType;)V
    .locals 2

    .line 408
    new-instance v0, Ljava/util/BitSet;

    iget-object v1, p0, Lorg/jf/dexlib2/analysis/MethodAnalyzer;->analyzedInstructions:Lorg/jf/util/SparseArray;

    invoke-virtual {v1}, Lorg/jf/util/SparseArray;->size()I

    move-result v1

    invoke-direct {v0, v1}, Ljava/util/BitSet;-><init>(I)V

    .line 410
    invoke-virtual {p1, p2, p3}, Lorg/jf/dexlib2/analysis/AnalyzedInstruction;->setPostRegisterType(ILorg/jf/dexlib2/analysis/RegisterType;)Z

    move-result v1

    if-eqz v1, :cond_1

    const/4 v1, 0x0

    .line 414
    invoke-direct {p0, p1, p2, v0, v1}, Lorg/jf/dexlib2/analysis/MethodAnalyzer;->propagateRegisterToSuccessors(Lorg/jf/dexlib2/analysis/AnalyzedInstruction;ILjava/util/BitSet;Z)V

    .line 416
    invoke-direct {p0, v0, p2, v1}, Lorg/jf/dexlib2/analysis/MethodAnalyzer;->propagateChanges(Ljava/util/BitSet;IZ)V

    .line 418
    iget-byte v0, p3, Lorg/jf/dexlib2/analysis/RegisterType;->category:B

    const/16 v1, 0xc

    if-ne v0, v1, :cond_0

    .line 419
    invoke-static {p2, p1}, Lorg/jf/dexlib2/analysis/MethodAnalyzer;->checkWidePair(ILorg/jf/dexlib2/analysis/AnalyzedInstruction;)V

    add-int/lit8 p2, p2, 0x1

    .line 420
    sget-object p3, Lorg/jf/dexlib2/analysis/RegisterType;->LONG_HI_TYPE:Lorg/jf/dexlib2/analysis/RegisterType;

    invoke-direct {p0, p1, p2, p3}, Lorg/jf/dexlib2/analysis/MethodAnalyzer;->setPostRegisterTypeAndPropagateChanges(Lorg/jf/dexlib2/analysis/AnalyzedInstruction;ILorg/jf/dexlib2/analysis/RegisterType;)V

    return-void

    .line 421
    :cond_0
    iget-byte p3, p3, Lorg/jf/dexlib2/analysis/RegisterType;->category:B

    const/16 v0, 0xe

    if-ne p3, v0, :cond_1

    .line 422
    invoke-static {p2, p1}, Lorg/jf/dexlib2/analysis/MethodAnalyzer;->checkWidePair(ILorg/jf/dexlib2/analysis/AnalyzedInstruction;)V

    add-int/lit8 p2, p2, 0x1

    .line 423
    sget-object p3, Lorg/jf/dexlib2/analysis/RegisterType;->DOUBLE_HI_TYPE:Lorg/jf/dexlib2/analysis/RegisterType;

    invoke-direct {p0, p1, p2, p3}, Lorg/jf/dexlib2/analysis/MethodAnalyzer;->setPostRegisterTypeAndPropagateChanges(Lorg/jf/dexlib2/analysis/AnalyzedInstruction;ILorg/jf/dexlib2/analysis/RegisterType;)V

    :cond_1
    return-void
.end method


# virtual methods
.method public getAnalysisException()Lorg/jf/dexlib2/analysis/AnalysisException;
    .locals 0

    .line 323
    iget-object p0, p0, Lorg/jf/dexlib2/analysis/MethodAnalyzer;->analysisException:Lorg/jf/dexlib2/analysis/AnalysisException;

    return-object p0
.end method

.method public getAnalyzedInstructions()Ljava/util/List;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lorg/jf/dexlib2/analysis/AnalyzedInstruction;",
            ">;"
        }
    .end annotation

    .line 305
    iget-object p0, p0, Lorg/jf/dexlib2/analysis/MethodAnalyzer;->analyzedInstructions:Lorg/jf/util/SparseArray;

    invoke-virtual {p0}, Lorg/jf/util/SparseArray;->getValues()Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public getClassPath()Lorg/jf/dexlib2/analysis/ClassPath;
    .locals 0

    .line 139
    iget-object p0, p0, Lorg/jf/dexlib2/analysis/MethodAnalyzer;->classPath:Lorg/jf/dexlib2/analysis/ClassPath;

    return-object p0
.end method

.method public getInstructionAddress(Lorg/jf/dexlib2/analysis/AnalyzedInstruction;)I
    .locals 0

    .line 331
    iget-object p0, p0, Lorg/jf/dexlib2/analysis/MethodAnalyzer;->analyzedInstructions:Lorg/jf/util/SparseArray;

    iget p1, p1, Lorg/jf/dexlib2/analysis/AnalyzedInstruction;->instructionIndex:I

    invoke-virtual {p0, p1}, Lorg/jf/util/SparseArray;->keyAt(I)I

    move-result p0

    return p0
.end method

.method public getInstructions()Ljava/util/List;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lorg/jf/dexlib2/iface/instruction/Instruction;",
            ">;"
        }
    .end annotation

    .line 309
    iget-object v0, p0, Lorg/jf/dexlib2/analysis/MethodAnalyzer;->analyzedInstructions:Lorg/jf/util/SparseArray;

    invoke-virtual {v0}, Lorg/jf/util/SparseArray;->getValues()Ljava/util/List;

    move-result-object v0

    new-instance v1, Lorg/jf/dexlib2/analysis/MethodAnalyzer$2;

    invoke-direct {v1, p0}, Lorg/jf/dexlib2/analysis/MethodAnalyzer$2;-><init>(Lorg/jf/dexlib2/analysis/MethodAnalyzer;)V

    invoke-static {v0, v1}, Lorg/jf/util/collection/ListUtil;->transform(Ljava/util/Collection;Ljava/util/function/Function;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public getParamRegisterCount()I
    .locals 0

    .line 327
    iget p0, p0, Lorg/jf/dexlib2/analysis/MethodAnalyzer;->paramRegisterCount:I

    return p0
.end method
