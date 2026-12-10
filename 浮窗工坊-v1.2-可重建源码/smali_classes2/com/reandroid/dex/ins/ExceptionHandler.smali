.class public abstract Lcom/reandroid/dex/ins/ExceptionHandler;
.super Lcom/reandroid/dex/data/FixedDexContainerWithTool;
.source "ExceptionHandler.java"

# interfaces
.implements Lcom/reandroid/dex/smali/SmaliRegion;
.implements Ljava/lang/Iterable;
.implements Lcom/reandroid/dex/program/InstructionLabelSet;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/reandroid/dex/ins/ExceptionHandler$CatchLabel;,
        Lcom/reandroid/dex/ins/ExceptionHandler$TryEndLabel;,
        Lcom/reandroid/dex/ins/ExceptionHandler$TryStartLabel;,
        Lcom/reandroid/dex/ins/ExceptionHandler$HandlerLabel;,
        Lcom/reandroid/dex/ins/ExceptionHandler$AbstractExceptionLabel;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/reandroid/dex/data/FixedDexContainerWithTool;",
        "Lcom/reandroid/dex/smali/SmaliRegion;",
        "Ljava/lang/Iterable<",
        "Lcom/reandroid/dex/program/InstructionLabel;",
        ">;",
        "Lcom/reandroid/dex/program/InstructionLabelSet;"
    }
.end annotation


# instance fields
.field private final catchAddress:Lcom/reandroid/dex/base/Ule128Item;

.field private final catchLabel:Lcom/reandroid/dex/ins/ExceptionLabel;

.field private final endLabel:Lcom/reandroid/dex/ins/ExceptionLabel;

.field private final handlerLabel:Lcom/reandroid/dex/ins/ExceptionLabel;

.field private mLabels:[Lcom/reandroid/dex/program/InstructionLabel;

.field private final startLabel:Lcom/reandroid/dex/ins/ExceptionLabel;


# direct methods
.method constructor <init>()V
    .locals 2

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 73
    invoke-direct {p0, v0, v1, v0}, Lcom/reandroid/dex/ins/ExceptionHandler;-><init>(ILcom/reandroid/dex/base/Ule128Item;I)V

    return-void
.end method

.method constructor <init>(I)V
    .locals 2

    add-int/lit8 v0, p1, 0x1

    .line 69
    new-instance v1, Lcom/reandroid/dex/base/Ule128Item;

    invoke-direct {v1}, Lcom/reandroid/dex/base/Ule128Item;-><init>()V

    invoke-direct {p0, v0, v1, p1}, Lcom/reandroid/dex/ins/ExceptionHandler;-><init>(ILcom/reandroid/dex/base/Ule128Item;I)V

    return-void
.end method

.method private constructor <init>(ILcom/reandroid/dex/base/Ule128Item;I)V
    .locals 3

    .line 55
    invoke-direct {p0, p1}, Lcom/reandroid/dex/data/FixedDexContainerWithTool;-><init>(I)V

    .line 56
    iput-object p2, p0, Lcom/reandroid/dex/ins/ExceptionHandler;->catchAddress:Lcom/reandroid/dex/base/Ule128Item;

    if-eqz p2, :cond_0

    .line 58
    invoke-virtual {p0, p3, p2}, Lcom/reandroid/dex/ins/ExceptionHandler;->addChild(ILcom/reandroid/arsc/base/Block;)V

    .line 61
    :cond_0
    new-instance p1, Lcom/reandroid/dex/ins/ExceptionHandler$TryStartLabel;

    invoke-direct {p1, p0}, Lcom/reandroid/dex/ins/ExceptionHandler$TryStartLabel;-><init>(Lcom/reandroid/dex/ins/ExceptionHandler;)V

    iput-object p1, p0, Lcom/reandroid/dex/ins/ExceptionHandler;->startLabel:Lcom/reandroid/dex/ins/ExceptionLabel;

    .line 62
    new-instance p2, Lcom/reandroid/dex/ins/ExceptionHandler$TryEndLabel;

    invoke-direct {p2, p0}, Lcom/reandroid/dex/ins/ExceptionHandler$TryEndLabel;-><init>(Lcom/reandroid/dex/ins/ExceptionHandler;)V

    iput-object p2, p0, Lcom/reandroid/dex/ins/ExceptionHandler;->endLabel:Lcom/reandroid/dex/ins/ExceptionLabel;

    .line 63
    new-instance p3, Lcom/reandroid/dex/ins/ExceptionHandler$HandlerLabel;

    invoke-direct {p3, p0}, Lcom/reandroid/dex/ins/ExceptionHandler$HandlerLabel;-><init>(Lcom/reandroid/dex/ins/ExceptionHandler;)V

    iput-object p3, p0, Lcom/reandroid/dex/ins/ExceptionHandler;->handlerLabel:Lcom/reandroid/dex/ins/ExceptionLabel;

    .line 64
    new-instance v0, Lcom/reandroid/dex/ins/ExceptionHandler$CatchLabel;

    invoke-direct {v0, p0}, Lcom/reandroid/dex/ins/ExceptionHandler$CatchLabel;-><init>(Lcom/reandroid/dex/ins/ExceptionHandler;)V

    iput-object v0, p0, Lcom/reandroid/dex/ins/ExceptionHandler;->catchLabel:Lcom/reandroid/dex/ins/ExceptionLabel;

    const/4 v1, 0x4

    .line 66
    new-array v1, v1, [Lcom/reandroid/dex/program/InstructionLabel;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    const/4 p1, 0x1

    aput-object p2, v1, p1

    const/4 p1, 0x2

    aput-object p3, v1, p1

    const/4 p1, 0x3

    aput-object v0, v1, p1

    iput-object v1, p0, Lcom/reandroid/dex/ins/ExceptionHandler;->mLabels:[Lcom/reandroid/dex/program/InstructionLabel;

    return-void
.end method

.method static areSimilar(Lcom/reandroid/dex/ins/ExceptionHandler;Lcom/reandroid/dex/ins/ExceptionHandler;)Z
    .locals 4

    const/4 v0, 0x1

    const/4 v1, 0x0

    if-eqz p0, :cond_1

    if-eqz p1, :cond_1

    .line 593
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/ExceptionHandler;->getCatchAddress()I

    move-result v2

    invoke-virtual {p1}, Lcom/reandroid/dex/ins/ExceptionHandler;->getCatchAddress()I

    move-result v3

    if-ne v2, v3, :cond_0

    .line 594
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/ExceptionHandler;->getKey()Lcom/reandroid/dex/key/TypeKey;

    move-result-object p0

    invoke-virtual {p1}, Lcom/reandroid/dex/ins/ExceptionHandler;->getKey()Lcom/reandroid/dex/key/TypeKey;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/reandroid/utils/ObjectsUtil;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    return v0

    :cond_0
    return v1

    :cond_1
    if-ne p0, p1, :cond_2

    return v0

    :cond_2
    return v1
.end method

.method private getInstructionList()Lcom/reandroid/dex/data/InstructionList;
    .locals 0

    .line 103
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/ExceptionHandler;->getTryItem()Lcom/reandroid/dex/ins/TryItem;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 105
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/TryItem;->getInstructionList()Lcom/reandroid/dex/data/InstructionList;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method


# virtual methods
.method public append(Lcom/reandroid/dex/smali/SmaliWriter;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    return-void
.end method

.method compareHandler(Lcom/reandroid/dex/ins/ExceptionHandler;)I
    .locals 2

    if-ne p1, p0, :cond_0

    const/4 p0, 0x0

    return p0

    .line 216
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/ExceptionHandler;->getAddress()I

    move-result v0

    invoke-virtual {p1}, Lcom/reandroid/dex/ins/ExceptionHandler;->getAddress()I

    move-result v1

    invoke-static {v0, v1}, Lcom/reandroid/utils/CompareUtil;->compare(II)I

    move-result v0

    if-eqz v0, :cond_1

    return v0

    .line 220
    :cond_1
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/ExceptionHandler;->getTryItem()Lcom/reandroid/dex/ins/TryItem;

    move-result-object v0

    .line 221
    invoke-virtual {p1}, Lcom/reandroid/dex/ins/ExceptionHandler;->getTryItem()Lcom/reandroid/dex/ins/TryItem;

    move-result-object v1

    .line 222
    invoke-virtual {v0}, Lcom/reandroid/dex/ins/TryItem;->getIndex()I

    move-result v0

    invoke-virtual {v1}, Lcom/reandroid/dex/ins/TryItem;->getIndex()I

    move-result v1

    invoke-static {v0, v1}, Lcom/reandroid/utils/CompareUtil;->compare(II)I

    move-result v0

    if-eqz v0, :cond_2

    return v0

    .line 226
    :cond_2
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/ExceptionHandler;->isCatchAll()Z

    move-result v0

    invoke-virtual {p1}, Lcom/reandroid/dex/ins/ExceptionHandler;->isCatchAll()Z

    move-result v1

    invoke-static {v0, v1}, Lcom/reandroid/utils/CompareUtil;->compare(ZZ)I

    move-result v0

    if-eqz v0, :cond_3

    return v0

    .line 230
    :cond_3
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/ExceptionHandler;->getIndex()I

    move-result p0

    .line 231
    invoke-virtual {p1}, Lcom/reandroid/dex/ins/ExceptionHandler;->getIndex()I

    move-result p1

    .line 230
    invoke-static {p0, p1}, Lcom/reandroid/utils/CompareUtil;->compare(II)I

    move-result p0

    return p0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    const/4 v1, 0x0

    if-eqz p1, :cond_1

    .line 252
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    if-ne v2, v3, :cond_1

    .line 255
    check-cast p1, Lcom/reandroid/dex/ins/ExceptionHandler;

    .line 256
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/ExceptionHandler;->getStartAddress()I

    move-result v2

    invoke-virtual {p1}, Lcom/reandroid/dex/ins/ExceptionHandler;->getStartAddress()I

    move-result v3

    if-ne v2, v3, :cond_1

    .line 257
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/ExceptionHandler;->getAddress()I

    move-result v2

    invoke-virtual {p1}, Lcom/reandroid/dex/ins/ExceptionHandler;->getAddress()I

    move-result v3

    if-ne v2, v3, :cond_1

    .line 258
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/ExceptionHandler;->getCatchAddress()I

    move-result v2

    invoke-virtual {p1}, Lcom/reandroid/dex/ins/ExceptionHandler;->getCatchAddress()I

    move-result v3

    if-ne v2, v3, :cond_1

    .line 259
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/ExceptionHandler;->getKey()Lcom/reandroid/dex/key/TypeKey;

    move-result-object p0

    invoke-virtual {p1}, Lcom/reandroid/dex/ins/ExceptionHandler;->getKey()Lcom/reandroid/dex/key/TypeKey;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/reandroid/utils/ObjectsUtil;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    return v0

    :cond_1
    return v1
.end method

.method public fromSmali(Lcom/reandroid/dex/smali/model/SmaliCodeExceptionHandler;)V
    .locals 2

    .line 241
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/ExceptionHandler;->getHandlerLabel()Lcom/reandroid/dex/ins/ExceptionLabel;

    move-result-object v0

    invoke-virtual {p1}, Lcom/reandroid/dex/smali/model/SmaliCodeExceptionHandler;->getAddress()I

    move-result v1

    invoke-interface {v0, v1}, Lcom/reandroid/dex/ins/ExceptionLabel;->setTargetAddress(I)V

    .line 242
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/ExceptionHandler;->getStartLabel()Lcom/reandroid/dex/ins/ExceptionLabel;

    move-result-object v0

    invoke-virtual {p1}, Lcom/reandroid/dex/smali/model/SmaliCodeExceptionHandler;->getStart()Lcom/reandroid/dex/smali/model/SmaliLabel;

    move-result-object v1

    invoke-virtual {v1}, Lcom/reandroid/dex/smali/model/SmaliLabel;->getAddress()I

    move-result v1

    invoke-interface {v0, v1}, Lcom/reandroid/dex/ins/ExceptionLabel;->setTargetAddress(I)V

    .line 243
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/ExceptionHandler;->getEndLabel()Lcom/reandroid/dex/ins/ExceptionLabel;

    move-result-object v0

    invoke-virtual {p1}, Lcom/reandroid/dex/smali/model/SmaliCodeExceptionHandler;->getEnd()Lcom/reandroid/dex/smali/model/SmaliLabel;

    move-result-object v1

    invoke-virtual {v1}, Lcom/reandroid/dex/smali/model/SmaliLabel;->getAddress()I

    move-result v1

    invoke-interface {v0, v1}, Lcom/reandroid/dex/ins/ExceptionLabel;->setTargetAddress(I)V

    .line 244
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/ExceptionHandler;->getCatchLabel()Lcom/reandroid/dex/ins/ExceptionLabel;

    move-result-object p0

    invoke-virtual {p1}, Lcom/reandroid/dex/smali/model/SmaliCodeExceptionHandler;->getCatchLabel()Lcom/reandroid/dex/smali/model/SmaliLabel;

    move-result-object p1

    invoke-virtual {p1}, Lcom/reandroid/dex/smali/model/SmaliLabel;->getAddress()I

    move-result p1

    invoke-interface {p0, p1}, Lcom/reandroid/dex/ins/ExceptionLabel;->setTargetAddress(I)V

    return-void
.end method

.method public getAddress()I
    .locals 1

    .line 163
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/ExceptionHandler;->getStartAddress()I

    move-result v0

    invoke-virtual {p0}, Lcom/reandroid/dex/ins/ExceptionHandler;->getCodeUnit()I

    move-result p0

    add-int/2addr v0, p0

    return v0
.end method

.method public getCatchAddress()I
    .locals 0

    .line 157
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/ExceptionHandler;->getCatchAddressUle128()Lcom/reandroid/dex/base/Ule128Item;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/base/Ule128Item;->get()I

    move-result p0

    return p0
.end method

.method getCatchAddressUle128()Lcom/reandroid/dex/base/Ule128Item;
    .locals 0

    .line 114
    iget-object p0, p0, Lcom/reandroid/dex/ins/ExceptionHandler;->catchAddress:Lcom/reandroid/dex/base/Ule128Item;

    return-object p0
.end method

.method public getCatchLabel()Lcom/reandroid/dex/ins/ExceptionLabel;
    .locals 0

    .line 135
    iget-object p0, p0, Lcom/reandroid/dex/ins/ExceptionHandler;->catchLabel:Lcom/reandroid/dex/ins/ExceptionLabel;

    return-object p0
.end method

.method public getCodeUnit()I
    .locals 0

    .line 183
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/ExceptionHandler;->getTryItem()Lcom/reandroid/dex/ins/TryItem;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 185
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/TryItem;->getCatchCodeUnit()I

    move-result p0

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public getEndLabel()Lcom/reandroid/dex/ins/ExceptionLabel;
    .locals 0

    .line 132
    iget-object p0, p0, Lcom/reandroid/dex/ins/ExceptionHandler;->endLabel:Lcom/reandroid/dex/ins/ExceptionLabel;

    return-object p0
.end method

.method public getHandlerLabel()Lcom/reandroid/dex/ins/ExceptionLabel;
    .locals 0

    .line 126
    iget-object p0, p0, Lcom/reandroid/dex/ins/ExceptionHandler;->handlerLabel:Lcom/reandroid/dex/ins/ExceptionLabel;

    return-object p0
.end method

.method public getInstructionCount()I
    .locals 0

    .line 92
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/ExceptionHandler;->getTryInstructions()Ljava/util/Iterator;

    move-result-object p0

    invoke-static {p0}, Lcom/reandroid/utils/collection/CollectionUtil;->count(Ljava/util/Iterator;)I

    move-result p0

    return p0
.end method

.method public getKey()Lcom/reandroid/dex/key/TypeKey;
    .locals 0

    const/4 p0, 0x0

    return-object p0
.end method

.method public getLabels()Ljava/util/Iterator;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/program/InstructionLabel;",
            ">;"
        }
    .end annotation

    .line 119
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/ExceptionHandler;->iterator()Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public abstract getSmaliDirective()Lcom/reandroid/dex/smali/SmaliDirective;
.end method

.method public getStartAddress()I
    .locals 0

    .line 170
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/ExceptionHandler;->getTryItem()Lcom/reandroid/dex/ins/TryItem;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 172
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/TryItem;->getStartAddress()I

    move-result p0

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public getStartLabel()Lcom/reandroid/dex/ins/ExceptionLabel;
    .locals 0

    .line 129
    iget-object p0, p0, Lcom/reandroid/dex/ins/ExceptionHandler;->startLabel:Lcom/reandroid/dex/ins/ExceptionLabel;

    return-object p0
.end method

.method public getTryInstructions()Ljava/util/Iterator;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/ins/Ins;",
            ">;"
        }
    .end annotation

    .line 95
    invoke-direct {p0}, Lcom/reandroid/dex/ins/ExceptionHandler;->getInstructionList()Lcom/reandroid/dex/data/InstructionList;

    move-result-object v0

    if-nez v0, :cond_0

    .line 97
    invoke-static {}, Lcom/reandroid/utils/collection/EmptyIterator;->of()Lcom/reandroid/utils/collection/EmptyIterator;

    move-result-object p0

    return-object p0

    .line 100
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/ExceptionHandler;->getStartLabel()Lcom/reandroid/dex/ins/ExceptionLabel;

    move-result-object v1

    invoke-interface {v1}, Lcom/reandroid/dex/ins/ExceptionLabel;->getTargetAddress()I

    move-result v1

    invoke-virtual {p0}, Lcom/reandroid/dex/ins/ExceptionHandler;->getCodeUnit()I

    move-result p0

    .line 99
    invoke-virtual {v0, v1, p0}, Lcom/reandroid/dex/data/InstructionList;->iteratorByAddress(II)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method getTryItem()Lcom/reandroid/dex/ins/TryItem;
    .locals 1

    .line 196
    const-class v0, Lcom/reandroid/dex/ins/TryItem;

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/ins/ExceptionHandler;->getParentInstance(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/ins/TryItem;

    return-object p0
.end method

.method abstract getTypeId()Lcom/reandroid/dex/id/TypeId;
.end method

.method public hashCode()I
    .locals 3

    .line 265
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/ExceptionHandler;->getStartAddress()I

    move-result v0

    const/16 v1, 0x1f

    add-int/2addr v0, v1

    mul-int/2addr v0, v1

    .line 266
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/ExceptionHandler;->getAddress()I

    move-result v2

    add-int/2addr v0, v2

    mul-int/2addr v0, v1

    .line 267
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/ExceptionHandler;->getCatchAddress()I

    move-result v2

    add-int/2addr v0, v2

    mul-int/2addr v0, v1

    .line 269
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/ExceptionHandler;->getKey()Lcom/reandroid/dex/key/TypeKey;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 271
    invoke-virtual {p0}, Lcom/reandroid/dex/key/TypeKey;->hashCode()I

    move-result p0

    add-int/2addr v0, p0

    :cond_0
    return v0
.end method

.method public isAddressBounded(I)Z
    .locals 2

    const/4 v0, -0x1

    const/4 v1, 0x1

    if-ne p1, v0, :cond_0

    return v1

    .line 89
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/ExceptionHandler;->getStartAddress()I

    move-result v0

    if-lt p1, v0, :cond_1

    invoke-virtual {p0}, Lcom/reandroid/dex/ins/ExceptionHandler;->getAddress()I

    move-result p0

    if-gt p1, p0, :cond_1

    return v1

    :cond_1
    const/4 p0, 0x0

    return p0
.end method

.method public abstract isCatchAll()Z
.end method

.method public isRemoved()Z
    .locals 0

    .line 210
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/ExceptionHandler;->getParent()Lcom/reandroid/arsc/base/Block;

    move-result-object p0

    if-nez p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public iterator()Ljava/util/Iterator;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/program/InstructionLabel;",
            ">;"
        }
    .end annotation

    .line 123
    iget-object p0, p0, Lcom/reandroid/dex/ins/ExceptionHandler;->mLabels:[Lcom/reandroid/dex/program/InstructionLabel;

    invoke-static {p0}, Lcom/reandroid/utils/collection/ArrayIterator;->of([Ljava/lang/Object;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public merge(Lcom/reandroid/dex/ins/ExceptionHandler;)V
    .locals 0

    .line 234
    iget-object p0, p0, Lcom/reandroid/dex/ins/ExceptionHandler;->catchAddress:Lcom/reandroid/dex/base/Ule128Item;

    invoke-virtual {p1}, Lcom/reandroid/dex/ins/ExceptionHandler;->getCatchAddress()I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/base/Ule128Item;->set(I)V

    return-void
.end method

.method public onRemove()V
    .locals 1

    const/4 v0, 0x0

    .line 200
    iput-object v0, p0, Lcom/reandroid/dex/ins/ExceptionHandler;->mLabels:[Lcom/reandroid/dex/program/InstructionLabel;

    .line 201
    invoke-virtual {p0, v0}, Lcom/reandroid/dex/ins/ExceptionHandler;->setParent(Lcom/reandroid/arsc/base/Block;)V

    return-void
.end method

.method public refreshAddresses()V
    .locals 4

    .line 139
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/ExceptionHandler;->getHandlerLabel()Lcom/reandroid/dex/ins/ExceptionLabel;

    move-result-object v0

    invoke-interface {v0}, Lcom/reandroid/dex/ins/ExceptionLabel;->getTargetInstruction()Lcom/reandroid/dex/program/Instruction;

    move-result-object v0

    .line 140
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/ExceptionHandler;->getStartLabel()Lcom/reandroid/dex/ins/ExceptionLabel;

    move-result-object v1

    invoke-interface {v1}, Lcom/reandroid/dex/ins/ExceptionLabel;->getTargetInstruction()Lcom/reandroid/dex/program/Instruction;

    move-result-object v1

    .line 141
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/ExceptionHandler;->getEndLabel()Lcom/reandroid/dex/ins/ExceptionLabel;

    move-result-object v2

    invoke-interface {v2}, Lcom/reandroid/dex/ins/ExceptionLabel;->getTargetInstruction()Lcom/reandroid/dex/program/Instruction;

    move-result-object v2

    .line 142
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/ExceptionHandler;->getCatchLabel()Lcom/reandroid/dex/ins/ExceptionLabel;

    move-result-object v3

    invoke-interface {v3}, Lcom/reandroid/dex/ins/ExceptionLabel;->getTargetInstruction()Lcom/reandroid/dex/program/Instruction;

    move-result-object v3

    if-eqz v0, :cond_0

    if-eqz v1, :cond_0

    if-eqz v2, :cond_0

    if-eqz v3, :cond_0

    .line 146
    invoke-interface {v0}, Lcom/reandroid/dex/program/Instruction;->getAddress()I

    move-result v0

    .line 147
    invoke-interface {v1}, Lcom/reandroid/dex/program/Instruction;->getAddress()I

    move-result v2

    .line 148
    invoke-interface {v3}, Lcom/reandroid/dex/program/Instruction;->getAddress()I

    move-result v3

    .line 150
    invoke-interface {v1}, Lcom/reandroid/dex/program/Instruction;->getAddress()I

    move-result v1

    invoke-virtual {p0, v1}, Lcom/reandroid/dex/ins/ExceptionHandler;->setStartAddress(I)V

    .line 151
    invoke-virtual {p0, v3}, Lcom/reandroid/dex/ins/ExceptionHandler;->setCatchAddress(I)V

    sub-int/2addr v0, v2

    .line 152
    invoke-virtual {p0, v0}, Lcom/reandroid/dex/ins/ExceptionHandler;->setCodeUnit(I)V

    :cond_0
    return-void
.end method

.method public removeSelf()V
    .locals 1

    .line 204
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/ExceptionHandler;->getTryItem()Lcom/reandroid/dex/ins/TryItem;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 206
    invoke-virtual {v0, p0}, Lcom/reandroid/dex/ins/TryItem;->remove(Lcom/reandroid/dex/ins/ExceptionHandler;)V

    :cond_0
    return-void
.end method

.method public setAddress(I)V
    .locals 1

    .line 166
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/ExceptionHandler;->getStartAddress()I

    move-result v0

    sub-int/2addr p1, v0

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/ins/ExceptionHandler;->setCodeUnit(I)V

    return-void
.end method

.method public setCatchAddress(I)V
    .locals 0

    .line 160
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/ExceptionHandler;->getCatchAddressUle128()Lcom/reandroid/dex/base/Ule128Item;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/base/Ule128Item;->set(I)V

    return-void
.end method

.method public setCodeUnit(I)V
    .locals 0

    .line 190
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/ExceptionHandler;->getTryItem()Lcom/reandroid/dex/ins/TryItem;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 192
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/TryItem;->getHandlerOffset()Lcom/reandroid/dex/ins/HandlerOffset;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/ins/HandlerOffset;->setCatchCodeUnit(I)V

    :cond_0
    return-void
.end method

.method public setKey(Lcom/reandroid/dex/key/TypeKey;)V
    .locals 0

    return-void
.end method

.method public setStartAddress(I)V
    .locals 0

    .line 177
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/ExceptionHandler;->getTryItem()Lcom/reandroid/dex/ins/TryItem;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 179
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/ins/TryItem;->setStartAddress(I)V

    :cond_0
    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 0

    .line 278
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/ExceptionHandler;->getHandlerLabel()Lcom/reandroid/dex/ins/ExceptionLabel;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public abstract traps(Lcom/reandroid/dex/key/TypeKey;)Z
.end method
