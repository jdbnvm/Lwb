.class public Lcom/reandroid/dex/model/DexTry;
.super Lcom/reandroid/dex/model/DexCode;
.source "DexTry.java"


# instance fields
.field private final address:I

.field private final dexMethod:Lcom/reandroid/dex/model/DexMethod;

.field private final tryItem:Lcom/reandroid/dex/ins/TryItem;


# direct methods
.method public constructor <init>(Lcom/reandroid/dex/model/DexMethod;Lcom/reandroid/dex/ins/TryItem;)V
    .locals 1

    const/4 v0, -0x1

    .line 48
    invoke-direct {p0, p1, p2, v0}, Lcom/reandroid/dex/model/DexTry;-><init>(Lcom/reandroid/dex/model/DexMethod;Lcom/reandroid/dex/ins/TryItem;I)V

    return-void
.end method

.method public constructor <init>(Lcom/reandroid/dex/model/DexMethod;Lcom/reandroid/dex/ins/TryItem;I)V
    .locals 0

    .line 42
    invoke-direct {p0}, Lcom/reandroid/dex/model/DexCode;-><init>()V

    .line 43
    iput-object p1, p0, Lcom/reandroid/dex/model/DexTry;->dexMethod:Lcom/reandroid/dex/model/DexMethod;

    .line 44
    iput-object p2, p0, Lcom/reandroid/dex/model/DexTry;->tryItem:Lcom/reandroid/dex/ins/TryItem;

    .line 45
    iput p3, p0, Lcom/reandroid/dex/model/DexTry;->address:I

    return-void
.end method

.method public static create(Lcom/reandroid/dex/model/DexMethod;Lcom/reandroid/dex/ins/TryItem;)Lcom/reandroid/dex/model/DexTry;
    .locals 1

    const/4 v0, -0x1

    .line 232
    invoke-static {p0, p1, v0}, Lcom/reandroid/dex/model/DexTry;->create(Lcom/reandroid/dex/model/DexMethod;Lcom/reandroid/dex/ins/TryItem;I)Lcom/reandroid/dex/model/DexTry;

    move-result-object p0

    return-object p0
.end method

.method public static create(Lcom/reandroid/dex/model/DexMethod;Lcom/reandroid/dex/ins/TryItem;I)Lcom/reandroid/dex/model/DexTry;
    .locals 1

    if-eqz p0, :cond_0

    if-eqz p1, :cond_0

    .line 238
    new-instance v0, Lcom/reandroid/dex/model/DexTry;

    invoke-direct {v0, p0, p1, p2}, Lcom/reandroid/dex/model/DexTry;-><init>(Lcom/reandroid/dex/model/DexMethod;Lcom/reandroid/dex/ins/TryItem;I)V

    return-object v0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public static create(Lcom/reandroid/dex/model/DexMethod;ILjava/util/Iterator;)Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/model/DexMethod;",
            "I",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/ins/TryItem;",
            ">;)",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/model/DexTry;",
            ">;"
        }
    .end annotation

    if-nez p0, :cond_0

    .line 227
    invoke-static {}, Lcom/reandroid/utils/collection/EmptyIterator;->of()Lcom/reandroid/utils/collection/EmptyIterator;

    move-result-object p0

    return-object p0

    .line 229
    :cond_0
    new-instance v0, Lcom/reandroid/dex/model/DexTry$$ExternalSyntheticLambda2;

    invoke-direct {v0, p0, p1}, Lcom/reandroid/dex/model/DexTry$$ExternalSyntheticLambda2;-><init>(Lcom/reandroid/dex/model/DexMethod;I)V

    invoke-static {p2, v0}, Lcom/reandroid/utils/collection/ComputeIterator;->of(Ljava/util/Iterator;Ljava/util/function/Function;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public static create(Lcom/reandroid/dex/model/DexMethod;Ljava/util/Iterator;)Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/model/DexMethod;",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/ins/TryItem;",
            ">;)",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/model/DexTry;",
            ">;"
        }
    .end annotation

    const/4 v0, -0x1

    .line 223
    invoke-static {p0, v0, p1}, Lcom/reandroid/dex/model/DexTry;->create(Lcom/reandroid/dex/model/DexMethod;ILjava/util/Iterator;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method static synthetic lambda$create$1(Lcom/reandroid/dex/model/DexMethod;ILcom/reandroid/dex/ins/TryItem;)Lcom/reandroid/dex/model/DexTry;
    .locals 0

    .line 229
    invoke-static {p0, p2, p1}, Lcom/reandroid/dex/model/DexTry;->create(Lcom/reandroid/dex/model/DexMethod;Lcom/reandroid/dex/ins/TryItem;I)Lcom/reandroid/dex/model/DexTry;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public append(Lcom/reandroid/dex/smali/SmaliWriter;)V
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 182
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexTry;->getTryItem()Lcom/reandroid/dex/ins/TryItem;

    move-result-object v0

    .line 183
    invoke-virtual {v0}, Lcom/reandroid/dex/ins/TryItem;->getExceptionHandlers()Ljava/util/Iterator;

    move-result-object v1

    .line 184
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-nez v2, :cond_0

    .line 185
    const-string p0, "Empty try-catch"

    invoke-virtual {p1, p0}, Lcom/reandroid/dex/smali/SmaliWriter;->appendComment(Ljava/lang/String;)V

    .line 186
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliWriter;->newLine()V

    return-void

    :cond_0
    const/4 v2, 0x0

    move-object v3, v2

    .line 190
    :cond_1
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_2

    .line 191
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/reandroid/dex/ins/ExceptionHandler;

    invoke-virtual {v4}, Lcom/reandroid/dex/ins/ExceptionHandler;->getStartLabel()Lcom/reandroid/dex/ins/ExceptionLabel;

    move-result-object v4

    .line 192
    invoke-interface {v4, v3}, Lcom/reandroid/dex/ins/ExceptionLabel;->equalsLabel(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_1

    .line 196
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliWriter;->newLine()V

    .line 197
    invoke-interface {v4, p1}, Lcom/reandroid/dex/ins/ExceptionLabel;->appendLabelName(Lcom/reandroid/dex/smali/SmaliWriter;)V

    move-object v3, v4

    goto :goto_0

    .line 199
    :cond_2
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliWriter;->indentPlus()V

    .line 200
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexTry;->getInstructions()Ljava/util/Iterator;

    move-result-object p0

    const/4 v1, 0x1

    .line 201
    invoke-virtual {p1, p0, v1}, Lcom/reandroid/dex/smali/SmaliWriter;->appendAll(Ljava/util/Iterator;Z)V

    .line 202
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliWriter;->indentMinus()V

    .line 203
    invoke-virtual {v0}, Lcom/reandroid/dex/ins/TryItem;->getExceptionHandlers()Ljava/util/Iterator;

    move-result-object p0

    .line 205
    :cond_3
    :goto_1
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_4

    .line 206
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/reandroid/dex/ins/ExceptionHandler;

    invoke-virtual {v1}, Lcom/reandroid/dex/ins/ExceptionHandler;->getEndLabel()Lcom/reandroid/dex/ins/ExceptionLabel;

    move-result-object v1

    .line 207
    invoke-interface {v1, v2}, Lcom/reandroid/dex/ins/ExceptionLabel;->equalsLabel(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_3

    .line 211
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliWriter;->newLine()V

    .line 212
    invoke-interface {v1, p1}, Lcom/reandroid/dex/ins/ExceptionLabel;->appendLabelName(Lcom/reandroid/dex/smali/SmaliWriter;)V

    move-object v2, v1

    goto :goto_1

    .line 214
    :cond_4
    invoke-virtual {v0}, Lcom/reandroid/dex/ins/TryItem;->getExceptionHandlers()Ljava/util/Iterator;

    move-result-object p0

    .line 215
    :goto_2
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_5

    .line 216
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/dex/ins/ExceptionHandler;

    invoke-virtual {v0}, Lcom/reandroid/dex/ins/ExceptionHandler;->getHandlerLabel()Lcom/reandroid/dex/ins/ExceptionLabel;

    move-result-object v0

    .line 217
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliWriter;->newLine()V

    .line 218
    invoke-interface {v0, p1}, Lcom/reandroid/dex/ins/ExceptionLabel;->appendLabelName(Lcom/reandroid/dex/smali/SmaliWriter;)V

    goto :goto_2

    :cond_5
    return-void
.end method

.method create(Lcom/reandroid/dex/ins/ExceptionHandler;)Lcom/reandroid/dex/model/DexCatch;
    .locals 1

    if-eqz p1, :cond_0

    .line 146
    new-instance v0, Lcom/reandroid/dex/model/DexCatch;

    invoke-direct {v0, p0, p1}, Lcom/reandroid/dex/model/DexCatch;-><init>(Lcom/reandroid/dex/model/DexTry;Lcom/reandroid/dex/ins/ExceptionHandler;)V

    return-object v0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public getCatch(Lcom/reandroid/dex/key/TypeKey;)Lcom/reandroid/dex/model/DexCatch;
    .locals 1

    .line 110
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexTry;->getTryItem()Lcom/reandroid/dex/ins/TryItem;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/reandroid/dex/ins/TryItem;->getExceptionHandler(Lcom/reandroid/dex/key/TypeKey;)Lcom/reandroid/dex/ins/ExceptionHandler;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/model/DexTry;->create(Lcom/reandroid/dex/ins/ExceptionHandler;)Lcom/reandroid/dex/model/DexCatch;

    move-result-object p0

    return-object p0
.end method

.method public getCatchAll()Lcom/reandroid/dex/model/DexCatch;
    .locals 1

    .line 98
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexTry;->getTryItem()Lcom/reandroid/dex/ins/TryItem;

    move-result-object v0

    invoke-virtual {v0}, Lcom/reandroid/dex/ins/TryItem;->getCatchAllHandler()Lcom/reandroid/dex/ins/CatchAllHandler;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/model/DexTry;->create(Lcom/reandroid/dex/ins/ExceptionHandler;)Lcom/reandroid/dex/model/DexCatch;

    move-result-object p0

    return-object p0
.end method

.method public getCatchCount()I
    .locals 1

    .line 113
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexTry;->getTryItem()Lcom/reandroid/dex/ins/TryItem;

    move-result-object p0

    .line 115
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/TryItem;->hasCatchAllHandler()Z

    move-result v0

    .line 118
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/TryItem;->getCatchTypedHandlersCount()I

    move-result p0

    add-int/2addr v0, p0

    return v0
.end method

.method public getCatches()Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/model/DexCatch;",
            ">;"
        }
    .end annotation

    .line 122
    iget v0, p0, Lcom/reandroid/dex/model/DexTry;->address:I

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/model/DexTry;->getCatches(I)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public getCatches(I)Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/model/DexCatch;",
            ">;"
        }
    .end annotation

    .line 125
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexTry;->getTryItem()Lcom/reandroid/dex/ins/TryItem;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/reandroid/dex/ins/TryItem;->getExceptionHandlersForAddress(I)Ljava/util/Iterator;

    move-result-object p1

    new-instance v0, Lcom/reandroid/dex/model/DexTry$$ExternalSyntheticLambda1;

    invoke-direct {v0, p0}, Lcom/reandroid/dex/model/DexTry$$ExternalSyntheticLambda1;-><init>(Lcom/reandroid/dex/model/DexTry;)V

    invoke-static {p1, v0}, Lcom/reandroid/utils/collection/ComputeIterator;->of(Ljava/util/Iterator;Ljava/util/function/Function;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public getCatchesAt(I)Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/model/DexCatch;",
            ">;"
        }
    .end annotation

    .line 129
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexTry;->getTryItem()Lcom/reandroid/dex/ins/TryItem;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/reandroid/dex/ins/TryItem;->getExceptionHandlersForCatchAddress(I)Ljava/util/Iterator;

    move-result-object p1

    new-instance v0, Lcom/reandroid/dex/model/DexTry$$ExternalSyntheticLambda1;

    invoke-direct {v0, p0}, Lcom/reandroid/dex/model/DexTry$$ExternalSyntheticLambda1;-><init>(Lcom/reandroid/dex/model/DexTry;)V

    invoke-static {p1, v0}, Lcom/reandroid/utils/collection/ComputeIterator;->of(Ljava/util/Iterator;Ljava/util/function/Function;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public getDexMethod()Lcom/reandroid/dex/model/DexMethod;
    .locals 0

    .line 178
    iget-object p0, p0, Lcom/reandroid/dex/model/DexTry;->dexMethod:Lcom/reandroid/dex/model/DexMethod;

    return-object p0
.end method

.method public getEndAddress()I
    .locals 1

    .line 85
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexTry;->getTryItem()Lcom/reandroid/dex/ins/TryItem;

    move-result-object p0

    .line 86
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/TryItem;->getStartAddress()I

    move-result v0

    invoke-virtual {p0}, Lcom/reandroid/dex/ins/TryItem;->getCatchCodeUnit()I

    move-result p0

    add-int/2addr v0, p0

    return v0
.end method

.method public getFirst()Lcom/reandroid/dex/model/DexInstruction;
    .locals 0

    .line 52
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexTry;->getInstructions()Ljava/util/Iterator;

    move-result-object p0

    invoke-static {p0}, Lcom/reandroid/utils/collection/CollectionUtil;->getFirst(Ljava/util/Iterator;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/model/DexInstruction;

    return-object p0
.end method

.method public getInstructions()Ljava/util/Iterator;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/model/DexInstruction;",
            ">;"
        }
    .end annotation

    .line 65
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexTry;->getDexMethod()Lcom/reandroid/dex/model/DexMethod;

    move-result-object v0

    .line 66
    invoke-virtual {v0}, Lcom/reandroid/dex/model/DexMethod;->getDefinition()Lcom/reandroid/dex/data/MethodDef;

    move-result-object v0

    .line 67
    invoke-virtual {v0}, Lcom/reandroid/dex/data/MethodDef;->getInstructionList()Lcom/reandroid/dex/data/InstructionList;

    move-result-object v0

    if-nez v0, :cond_0

    .line 69
    invoke-static {}, Lcom/reandroid/utils/collection/EmptyIterator;->of()Lcom/reandroid/utils/collection/EmptyIterator;

    move-result-object p0

    return-object p0

    .line 71
    :cond_0
    invoke-virtual {v0}, Lcom/reandroid/dex/data/InstructionList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    new-instance v1, Lcom/reandroid/dex/model/DexTry$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lcom/reandroid/dex/model/DexTry$$ExternalSyntheticLambda0;-><init>(Lcom/reandroid/dex/model/DexTry;)V

    invoke-static {v0, v1}, Lcom/reandroid/utils/collection/FilterIterator;->of(Ljava/util/Iterator;Ljava/util/function/Predicate;)Ljava/util/Iterator;

    move-result-object v0

    .line 76
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexTry;->getDexMethod()Lcom/reandroid/dex/model/DexMethod;

    move-result-object p0

    invoke-static {p0, v0}, Lcom/reandroid/dex/model/DexInstruction;->createAll(Lcom/reandroid/dex/model/DexMethod;Ljava/util/Iterator;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public getLast()Lcom/reandroid/dex/model/DexInstruction;
    .locals 0

    .line 58
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexTry;->getInstructions()Ljava/util/Iterator;

    move-result-object p0

    invoke-static {p0}, Lcom/reandroid/utils/collection/CollectionUtil;->getLast(Ljava/util/Iterator;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/model/DexInstruction;

    return-object p0
.end method

.method public getOrCreateCatchAll()Lcom/reandroid/dex/model/DexCatch;
    .locals 2

    .line 101
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexTry;->getTryItem()Lcom/reandroid/dex/ins/TryItem;

    move-result-object v0

    .line 102
    invoke-virtual {v0}, Lcom/reandroid/dex/ins/TryItem;->hasCatchAllHandler()Z

    move-result v0

    .line 103
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexTry;->getTryItem()Lcom/reandroid/dex/ins/TryItem;

    move-result-object v1

    invoke-virtual {v1}, Lcom/reandroid/dex/ins/TryItem;->getOrCreateCatchAll()Lcom/reandroid/dex/ins/CatchAllHandler;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/reandroid/dex/model/DexTry;->create(Lcom/reandroid/dex/ins/ExceptionHandler;)Lcom/reandroid/dex/model/DexCatch;

    move-result-object v1

    if-nez v0, :cond_0

    .line 105
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexTry;->getEndAddress()I

    move-result p0

    invoke-virtual {v1, p0}, Lcom/reandroid/dex/model/DexCatch;->setCatchAddress(I)V

    :cond_0
    return-object v1
.end method

.method public getStartAddress()I
    .locals 0

    .line 79
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexTry;->getTryItem()Lcom/reandroid/dex/ins/TryItem;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/ins/TryItem;->getStartAddress()I

    move-result p0

    return p0
.end method

.method public getTryItem()Lcom/reandroid/dex/ins/TryItem;
    .locals 0

    .line 161
    iget-object p0, p0, Lcom/reandroid/dex/model/DexTry;->tryItem:Lcom/reandroid/dex/ins/TryItem;

    return-object p0
.end method

.method public isRemoved()Z
    .locals 1

    .line 156
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexTry;->getDexMethod()Lcom/reandroid/dex/model/DexMethod;

    move-result-object v0

    invoke-virtual {v0}, Lcom/reandroid/dex/model/DexMethod;->isRemoved()Z

    move-result v0

    if-nez v0, :cond_0

    .line 157
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexTry;->getTryItem()Lcom/reandroid/dex/ins/TryItem;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/ins/TryItem;->isRemoved()Z

    move-result p0

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    const/4 p0, 0x1

    return p0
.end method

.method synthetic lambda$getInstructions$0$com-reandroid-dex-model-DexTry(Lcom/reandroid/dex/ins/Ins;)Z
    .locals 1

    .line 73
    invoke-virtual {p1}, Lcom/reandroid/dex/ins/Ins;->getAddress()I

    move-result p1

    .line 74
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexTry;->getStartAddress()I

    move-result v0

    if-lt p1, v0, :cond_0

    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexTry;->getEndAddress()I

    move-result p0

    if-ge p1, p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public removeSelf()V
    .locals 0

    .line 152
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexTry;->getTryItem()Lcom/reandroid/dex/ins/TryItem;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/ins/TryItem;->removeSelf()V

    return-void
.end method

.method public setEndAddress(I)V
    .locals 3

    .line 89
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexTry;->getTryItem()Lcom/reandroid/dex/ins/TryItem;

    move-result-object v0

    .line 90
    invoke-virtual {v0}, Lcom/reandroid/dex/ins/TryItem;->getStartAddress()I

    move-result v0

    if-lt p1, v0, :cond_0

    .line 95
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexTry;->getTryItem()Lcom/reandroid/dex/ins/TryItem;

    move-result-object p0

    sub-int/2addr p1, v0

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/ins/TryItem;->setCatchCodeUnit(I)V

    return-void

    .line 92
    :cond_0
    new-instance p0, Lcom/reandroid/dex/base/DexException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Invalid try end address "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, "<"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/reandroid/dex/base/DexException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public setFirst(Lcom/reandroid/dex/model/DexInstruction;)V
    .locals 0

    .line 55
    invoke-virtual {p1}, Lcom/reandroid/dex/model/DexInstruction;->getAddress()I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/model/DexTry;->setStartAddress(I)V

    return-void
.end method

.method public setLast(Lcom/reandroid/dex/model/DexInstruction;)V
    .locals 1

    .line 61
    invoke-virtual {p1}, Lcom/reandroid/dex/model/DexInstruction;->getAddress()I

    move-result v0

    invoke-virtual {p1}, Lcom/reandroid/dex/model/DexInstruction;->getCodeUnits()I

    move-result p1

    add-int/2addr v0, p1

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/model/DexTry;->setEndAddress(I)V

    return-void
.end method

.method public setStartAddress(I)V
    .locals 0

    .line 82
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexTry;->getTryItem()Lcom/reandroid/dex/ins/TryItem;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/ins/TryItem;->setStartAddress(I)V

    return-void
.end method

.method public traps(Lcom/reandroid/dex/key/TypeKey;)Z
    .locals 1

    .line 139
    iget v0, p0, Lcom/reandroid/dex/model/DexTry;->address:I

    invoke-virtual {p0, p1, v0}, Lcom/reandroid/dex/model/DexTry;->traps(Lcom/reandroid/dex/key/TypeKey;I)Z

    move-result p0

    return p0
.end method

.method public traps(Lcom/reandroid/dex/key/TypeKey;I)Z
    .locals 0

    .line 142
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexTry;->getTryItem()Lcom/reandroid/dex/ins/TryItem;

    move-result-object p0

    invoke-virtual {p0, p1, p2}, Lcom/reandroid/dex/ins/TryItem;->traps(Lcom/reandroid/dex/key/TypeKey;I)Z

    move-result p0

    return p0
.end method

.method public trapsCatchAll()Z
    .locals 2

    const/4 v0, 0x0

    .line 133
    iget v1, p0, Lcom/reandroid/dex/model/DexTry;->address:I

    invoke-virtual {p0, v0, v1}, Lcom/reandroid/dex/model/DexTry;->traps(Lcom/reandroid/dex/key/TypeKey;I)Z

    move-result p0

    return p0
.end method

.method public trapsCatchAll(I)Z
    .locals 1

    const/4 v0, 0x0

    .line 136
    invoke-virtual {p0, v0, p1}, Lcom/reandroid/dex/model/DexTry;->traps(Lcom/reandroid/dex/key/TypeKey;I)Z

    move-result p0

    return p0
.end method

.method public uses(Lcom/reandroid/dex/key/Key;)Z
    .locals 1

    .line 166
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexTry;->getCatches()Ljava/util/Iterator;

    move-result-object p0

    .line 167
    :cond_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 168
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/dex/model/DexCatch;

    .line 169
    invoke-virtual {v0, p1}, Lcom/reandroid/dex/model/DexCatch;->uses(Lcom/reandroid/dex/key/Key;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_1
    const/4 p0, 0x0

    return p0
.end method
