.class public Lorg/jf/dexlib2/dexbacked/DexBackedMethodImplementation;
.super Ljava/lang/Object;
.source "DexBackedMethodImplementation.java"

# interfaces
.implements Lorg/jf/dexlib2/iface/MethodImplementation;


# instance fields
.field protected final codeOffset:I

.field public final dexFile:Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;

.field public final method:Lorg/jf/dexlib2/dexbacked/DexBackedMethod;


# direct methods
.method protected constructor <init>(Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;Lorg/jf/dexlib2/dexbacked/DexBackedMethod;I)V
    .locals 0

    .line 61
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 62
    iput-object p1, p0, Lorg/jf/dexlib2/dexbacked/DexBackedMethodImplementation;->dexFile:Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;

    .line 63
    iput-object p2, p0, Lorg/jf/dexlib2/dexbacked/DexBackedMethodImplementation;->method:Lorg/jf/dexlib2/dexbacked/DexBackedMethod;

    .line 64
    iput p3, p0, Lorg/jf/dexlib2/dexbacked/DexBackedMethodImplementation;->codeOffset:I

    return-void
.end method

.method private getDebugInfo()Lorg/jf/dexlib2/dexbacked/util/DebugInfo;
    .locals 5

    .line 152
    invoke-virtual {p0}, Lorg/jf/dexlib2/dexbacked/DexBackedMethodImplementation;->getDebugOffset()I

    move-result v0

    const/4 v1, -0x1

    const/4 v2, 0x0

    if-eq v0, v1, :cond_2

    if-eqz v0, :cond_2

    .line 157
    const-string v1, "%s: Invalid debug offset"

    if-gez v0, :cond_0

    .line 158
    sget-object v0, Ljava/lang/System;->err:Ljava/io/PrintStream;

    iget-object v3, p0, Lorg/jf/dexlib2/dexbacked/DexBackedMethodImplementation;->method:Lorg/jf/dexlib2/dexbacked/DexBackedMethod;

    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v3

    invoke-static {v1, v3}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 159
    iget-object v0, p0, Lorg/jf/dexlib2/dexbacked/DexBackedMethodImplementation;->dexFile:Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;

    invoke-static {v0, v2, p0}, Lorg/jf/dexlib2/dexbacked/util/DebugInfo;->newOrEmpty(Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;ILorg/jf/dexlib2/dexbacked/DexBackedMethodImplementation;)Lorg/jf/dexlib2/dexbacked/util/DebugInfo;

    move-result-object p0

    return-object p0

    .line 161
    :cond_0
    iget-object v3, p0, Lorg/jf/dexlib2/dexbacked/DexBackedMethodImplementation;->dexFile:Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;

    invoke-virtual {v3}, Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;->getBaseDataOffset()I

    move-result v3

    add-int/2addr v3, v0

    iget-object v4, p0, Lorg/jf/dexlib2/dexbacked/DexBackedMethodImplementation;->dexFile:Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;

    invoke-virtual {v4}, Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;->getBuffer()Lorg/jf/dexlib2/dexbacked/DexBuffer;

    move-result-object v4

    iget-object v4, v4, Lorg/jf/dexlib2/dexbacked/DexBuffer;->buf:[B

    array-length v4, v4

    if-lt v3, v4, :cond_1

    .line 162
    sget-object v0, Ljava/lang/System;->err:Ljava/io/PrintStream;

    iget-object v3, p0, Lorg/jf/dexlib2/dexbacked/DexBackedMethodImplementation;->method:Lorg/jf/dexlib2/dexbacked/DexBackedMethod;

    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v3

    invoke-static {v1, v3}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 163
    iget-object v0, p0, Lorg/jf/dexlib2/dexbacked/DexBackedMethodImplementation;->dexFile:Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;

    invoke-static {v0, v2, p0}, Lorg/jf/dexlib2/dexbacked/util/DebugInfo;->newOrEmpty(Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;ILorg/jf/dexlib2/dexbacked/DexBackedMethodImplementation;)Lorg/jf/dexlib2/dexbacked/util/DebugInfo;

    move-result-object p0

    return-object p0

    .line 165
    :cond_1
    iget-object v1, p0, Lorg/jf/dexlib2/dexbacked/DexBackedMethodImplementation;->dexFile:Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;

    invoke-static {v1, v0, p0}, Lorg/jf/dexlib2/dexbacked/util/DebugInfo;->newOrEmpty(Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;ILorg/jf/dexlib2/dexbacked/DexBackedMethodImplementation;)Lorg/jf/dexlib2/dexbacked/util/DebugInfo;

    move-result-object p0

    return-object p0

    .line 155
    :cond_2
    iget-object v0, p0, Lorg/jf/dexlib2/dexbacked/DexBackedMethodImplementation;->dexFile:Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;

    invoke-static {v0, v2, p0}, Lorg/jf/dexlib2/dexbacked/util/DebugInfo;->newOrEmpty(Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;ILorg/jf/dexlib2/dexbacked/DexBackedMethodImplementation;)Lorg/jf/dexlib2/dexbacked/util/DebugInfo;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public getDebugItems()Ljava/lang/Iterable;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/lang/Iterable<",
            "+",
            "Lorg/jf/dexlib2/iface/debug/DebugItem;",
            ">;"
        }
    .end annotation

    .line 171
    invoke-direct {p0}, Lorg/jf/dexlib2/dexbacked/DexBackedMethodImplementation;->getDebugInfo()Lorg/jf/dexlib2/dexbacked/util/DebugInfo;

    move-result-object p0

    return-object p0
.end method

.method protected getDebugOffset()I
    .locals 1

    .line 147
    iget-object v0, p0, Lorg/jf/dexlib2/dexbacked/DexBackedMethodImplementation;->dexFile:Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;

    invoke-virtual {v0}, Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;->getDataBuffer()Lorg/jf/dexlib2/dexbacked/DexBuffer;

    move-result-object v0

    iget p0, p0, Lorg/jf/dexlib2/dexbacked/DexBackedMethodImplementation;->codeOffset:I

    add-int/lit8 p0, p0, 0x8

    invoke-virtual {v0, p0}, Lorg/jf/dexlib2/dexbacked/DexBuffer;->readInt(I)I

    move-result p0

    return p0
.end method

.method public getInstructions()Ljava/lang/Iterable;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/lang/Iterable<",
            "+",
            "Lorg/jf/dexlib2/iface/instruction/Instruction;",
            ">;"
        }
    .end annotation

    .line 84
    invoke-virtual {p0}, Lorg/jf/dexlib2/dexbacked/DexBackedMethodImplementation;->getInstructionsSize()I

    move-result v0

    .line 86
    invoke-virtual {p0}, Lorg/jf/dexlib2/dexbacked/DexBackedMethodImplementation;->getInstructionsStartOffset()I

    move-result v1

    shl-int/lit8 v0, v0, 0x1

    add-int/2addr v0, v1

    .line 88
    new-instance v2, Lorg/jf/dexlib2/dexbacked/DexBackedMethodImplementation$1;

    invoke-direct {v2, p0, v1, v0}, Lorg/jf/dexlib2/dexbacked/DexBackedMethodImplementation$1;-><init>(Lorg/jf/dexlib2/dexbacked/DexBackedMethodImplementation;II)V

    return-object v2
.end method

.method protected getInstructionsSize()I
    .locals 1

    .line 73
    iget-object v0, p0, Lorg/jf/dexlib2/dexbacked/DexBackedMethodImplementation;->dexFile:Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;

    invoke-virtual {v0}, Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;->getDataBuffer()Lorg/jf/dexlib2/dexbacked/DexBuffer;

    move-result-object v0

    iget p0, p0, Lorg/jf/dexlib2/dexbacked/DexBackedMethodImplementation;->codeOffset:I

    add-int/lit8 p0, p0, 0xc

    invoke-virtual {v0, p0}, Lorg/jf/dexlib2/dexbacked/DexBuffer;->readSmallUint(I)I

    move-result p0

    return p0
.end method

.method protected getInstructionsStartOffset()I
    .locals 0

    .line 77
    iget p0, p0, Lorg/jf/dexlib2/dexbacked/DexBackedMethodImplementation;->codeOffset:I

    add-int/lit8 p0, p0, 0x10

    return p0
.end method

.method public getParameterNames(Lorg/jf/dexlib2/dexbacked/DexReader;)Ljava/util/Iterator;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/jf/dexlib2/dexbacked/DexReader;",
            ")",
            "Ljava/util/Iterator<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 176
    invoke-direct {p0}, Lorg/jf/dexlib2/dexbacked/DexBackedMethodImplementation;->getDebugInfo()Lorg/jf/dexlib2/dexbacked/util/DebugInfo;

    move-result-object p0

    invoke-virtual {p0, p1}, Lorg/jf/dexlib2/dexbacked/util/DebugInfo;->getParameterNames(Lorg/jf/dexlib2/dexbacked/DexReader;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public getRegisterCount()I
    .locals 1

    .line 69
    iget-object v0, p0, Lorg/jf/dexlib2/dexbacked/DexBackedMethodImplementation;->dexFile:Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;

    invoke-virtual {v0}, Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;->getDataBuffer()Lorg/jf/dexlib2/dexbacked/DexBuffer;

    move-result-object v0

    iget p0, p0, Lorg/jf/dexlib2/dexbacked/DexBackedMethodImplementation;->codeOffset:I

    invoke-virtual {v0, p0}, Lorg/jf/dexlib2/dexbacked/DexBuffer;->readUshort(I)I

    move-result p0

    return p0
.end method

.method public getSize()I
    .locals 4

    .line 187
    invoke-direct {p0}, Lorg/jf/dexlib2/dexbacked/DexBackedMethodImplementation;->getDebugInfo()Lorg/jf/dexlib2/dexbacked/util/DebugInfo;

    move-result-object v0

    invoke-virtual {v0}, Lorg/jf/dexlib2/dexbacked/util/DebugInfo;->getSize()I

    move-result v0

    .line 190
    invoke-virtual {p0}, Lorg/jf/dexlib2/dexbacked/DexBackedMethodImplementation;->getInstructionsStartOffset()I

    move-result v1

    .line 193
    invoke-virtual {p0}, Lorg/jf/dexlib2/dexbacked/DexBackedMethodImplementation;->getInstructionsSize()I

    move-result v2

    shl-int/lit8 v2, v2, 0x1

    add-int/2addr v1, v2

    .line 196
    invoke-virtual {p0}, Lorg/jf/dexlib2/dexbacked/DexBackedMethodImplementation;->getTryBlocks()Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/jf/dexlib2/dexbacked/DexBackedTryBlock;

    .line 198
    invoke-virtual {v1}, Lorg/jf/dexlib2/dexbacked/DexBackedTryBlock;->getExceptionHandlers()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    .line 199
    :goto_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_0

    .line 200
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    goto :goto_1

    .line 202
    :cond_0
    check-cast v1, Lorg/jf/dexlib2/dexbacked/util/VariableSizeListIterator;

    invoke-virtual {v1}, Lorg/jf/dexlib2/dexbacked/util/VariableSizeListIterator;->getReaderOffset()I

    move-result v1

    goto :goto_0

    .line 206
    :cond_1
    iget p0, p0, Lorg/jf/dexlib2/dexbacked/DexBackedMethodImplementation;->codeOffset:I

    sub-int/2addr v1, p0

    add-int/2addr v0, v1

    return v0
.end method

.method protected getTriesSize()I
    .locals 1

    .line 115
    iget-object v0, p0, Lorg/jf/dexlib2/dexbacked/DexBackedMethodImplementation;->dexFile:Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;

    invoke-virtual {v0}, Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;->getDataBuffer()Lorg/jf/dexlib2/dexbacked/DexBuffer;

    move-result-object v0

    iget p0, p0, Lorg/jf/dexlib2/dexbacked/DexBackedMethodImplementation;->codeOffset:I

    add-int/lit8 p0, p0, 0x6

    invoke-virtual {v0, p0}, Lorg/jf/dexlib2/dexbacked/DexBuffer;->readUshort(I)I

    move-result p0

    return p0
.end method

.method public getTryBlocks()Ljava/util/List;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "+",
            "Lorg/jf/dexlib2/dexbacked/DexBackedTryBlock;",
            ">;"
        }
    .end annotation

    .line 121
    invoke-virtual {p0}, Lorg/jf/dexlib2/dexbacked/DexBackedMethodImplementation;->getTriesSize()I

    move-result v0

    if-lez v0, :cond_0

    .line 123
    invoke-virtual {p0}, Lorg/jf/dexlib2/dexbacked/DexBackedMethodImplementation;->getInstructionsSize()I

    move-result v1

    .line 125
    invoke-virtual {p0}, Lorg/jf/dexlib2/dexbacked/DexBackedMethodImplementation;->getInstructionsStartOffset()I

    move-result v2

    shl-int/lit8 v1, v1, 0x1

    add-int/2addr v2, v1

    const/4 v1, 0x4

    .line 124
    invoke-static {v2, v1}, Lorg/jf/dexlib2/util/AlignmentUtils;->alignOffset(II)I

    move-result v1

    shl-int/lit8 v2, v0, 0x3

    add-int/2addr v2, v1

    .line 128
    new-instance v3, Lorg/jf/dexlib2/dexbacked/DexBackedMethodImplementation$2;

    invoke-direct {v3, p0, v1, v2, v0}, Lorg/jf/dexlib2/dexbacked/DexBackedMethodImplementation$2;-><init>(Lorg/jf/dexlib2/dexbacked/DexBackedMethodImplementation;III)V

    return-object v3

    .line 143
    :cond_0
    invoke-static {}, Lorg/jf/util/collection/EmptyList;->of()Lorg/jf/util/collection/EmptyList;

    move-result-object p0

    return-object p0
.end method
