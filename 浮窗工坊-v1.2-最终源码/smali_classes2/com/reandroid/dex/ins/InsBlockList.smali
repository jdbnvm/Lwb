.class public Lcom/reandroid/dex/ins/InsBlockList;
.super Lcom/reandroid/arsc/container/BlockList;
.source "InsBlockList.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/reandroid/arsc/container/BlockList<",
        "Lcom/reandroid/dex/ins/Ins;",
        ">;"
    }
.end annotation


# instance fields
.field private final blockAlign:Lcom/reandroid/arsc/item/AlignItem;

.field private final codeUnitsReference:Lcom/reandroid/arsc/item/IntegerReference;

.field private final externalLabels:Ljava/lang/Iterable;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/Iterable<",
            "+",
            "Lcom/reandroid/dex/program/InstructionLabel;",
            ">;"
        }
    .end annotation
.end field

.field private mLinked:Z

.field private mLocked:Z

.field private mLockedBy:Ljava/lang/Object;

.field private mNullInstruction:Lcom/reandroid/dex/ins/NullInstruction;

.field private mSecondUpdateRequired:Z

.field private final outSizReference:Lcom/reandroid/arsc/item/IntegerReference;


# direct methods
.method public constructor <init>(Lcom/reandroid/arsc/item/AlignItem;Lcom/reandroid/arsc/item/IntegerReference;Lcom/reandroid/arsc/item/IntegerReference;Ljava/lang/Iterable;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/arsc/item/AlignItem;",
            "Lcom/reandroid/arsc/item/IntegerReference;",
            "Lcom/reandroid/arsc/item/IntegerReference;",
            "Ljava/lang/Iterable<",
            "+",
            "Lcom/reandroid/dex/program/InstructionLabel;",
            ">;)V"
        }
    .end annotation

    .line 55
    invoke-direct {p0}, Lcom/reandroid/arsc/container/BlockList;-><init>()V

    .line 57
    iput-object p1, p0, Lcom/reandroid/dex/ins/InsBlockList;->blockAlign:Lcom/reandroid/arsc/item/AlignItem;

    .line 58
    iput-object p2, p0, Lcom/reandroid/dex/ins/InsBlockList;->codeUnitsReference:Lcom/reandroid/arsc/item/IntegerReference;

    .line 59
    iput-object p3, p0, Lcom/reandroid/dex/ins/InsBlockList;->outSizReference:Lcom/reandroid/arsc/item/IntegerReference;

    .line 60
    iput-object p4, p0, Lcom/reandroid/dex/ins/InsBlockList;->externalLabels:Ljava/lang/Iterable;

    return-void
.end method

.method private buildAddressMap()[Lcom/reandroid/dex/ins/Ins;
    .locals 5

    .line 104
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/InsBlockList;->size()I

    move-result v0

    .line 106
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/InsBlockList;->updateCodeUnits()V

    .line 107
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/InsBlockList;->getCodeUnits()I

    move-result v1

    new-array v1, v1, [Lcom/reandroid/dex/ins/Ins;

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-ge v2, v0, :cond_0

    .line 109
    invoke-virtual {p0, v2}, Lcom/reandroid/dex/ins/InsBlockList;->get(I)Lcom/reandroid/arsc/base/Block;

    move-result-object v4

    check-cast v4, Lcom/reandroid/dex/ins/Ins;

    .line 110
    aput-object v4, v1, v3

    .line 111
    invoke-virtual {v4}, Lcom/reandroid/dex/ins/Ins;->getCodeUnits()I

    move-result v4

    add-int/2addr v3, v4

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    return-object v1
.end method

.method private getCurrentMethodForDebug()Ljava/lang/String;
    .locals 1

    .line 299
    const-class v0, Lcom/reandroid/dex/data/InstructionList;

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/ins/InsBlockList;->getParentInstance(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/data/InstructionList;

    if-eqz p0, :cond_0

    .line 301
    invoke-virtual {p0}, Lcom/reandroid/dex/data/InstructionList;->getCodeItem()Lcom/reandroid/dex/data/CodeItem;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/data/CodeItem;->getMethodDef()Lcom/reandroid/dex/data/MethodDef;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 303
    invoke-virtual {p0}, Lcom/reandroid/dex/data/MethodDef;->getKey()Lcom/reandroid/dex/key/MethodKey;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/key/MethodKey;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method private linkExtraLines()V
    .locals 6

    .line 191
    iget-object v0, p0, Lcom/reandroid/dex/ins/InsBlockList;->externalLabels:Ljava/lang/Iterable;

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    .line 192
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_4

    .line 195
    invoke-direct {p0}, Lcom/reandroid/dex/ins/InsBlockList;->buildAddressMap()[Lcom/reandroid/dex/ins/Ins;

    move-result-object v1

    .line 196
    array-length v2, v1

    .line 197
    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_4

    .line 198
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/reandroid/dex/program/InstructionLabel;

    .line 199
    invoke-interface {v3}, Lcom/reandroid/dex/program/InstructionLabel;->isRemoved()Z

    move-result v4

    if-nez v4, :cond_0

    .line 200
    invoke-interface {v3}, Lcom/reandroid/dex/program/InstructionLabel;->getTargetInstruction()Lcom/reandroid/dex/program/Instruction;

    move-result-object v4

    if-nez v4, :cond_0

    .line 203
    invoke-interface {v3}, Lcom/reandroid/dex/program/InstructionLabel;->getTargetAddress()I

    move-result v4

    .line 204
    instance-of v5, v3, Lcom/reandroid/dex/debug/DebugElementBlock;

    if-eqz v5, :cond_1

    if-ltz v4, :cond_0

    if-ge v4, v2, :cond_0

    .line 205
    aget-object v5, v1, v4

    if-eqz v5, :cond_0

    :cond_1
    if-ne v4, v2, :cond_2

    .line 211
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/InsBlockList;->getOrCreateNullInstruction()Lcom/reandroid/dex/ins/NullInstruction;

    move-result-object v5

    goto :goto_1

    .line 213
    :cond_2
    aget-object v5, v1, v4

    :goto_1
    if-eqz v5, :cond_3

    .line 218
    invoke-interface {v3, v5}, Lcom/reandroid/dex/program/InstructionLabel;->setTargetInstruction(Lcom/reandroid/dex/program/Instruction;)V

    goto :goto_0

    .line 216
    :cond_3
    new-instance p0, Ljava/lang/NullPointerException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Invalid address "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ": "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_4
    return-void
.end method

.method private linkTargetIns()V
    .locals 3

    const/4 v0, 0x0

    .line 184
    iput-boolean v0, p0, Lcom/reandroid/dex/ins/InsBlockList;->mSecondUpdateRequired:Z

    .line 185
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/InsBlockList;->size()I

    move-result v1

    :goto_0
    if-ge v0, v1, :cond_0

    .line 187
    invoke-virtual {p0, v0}, Lcom/reandroid/dex/ins/InsBlockList;->get(I)Lcom/reandroid/arsc/base/Block;

    move-result-object v2

    check-cast v2, Lcom/reandroid/dex/ins/Ins;

    invoke-virtual {v2}, Lcom/reandroid/dex/ins/Ins;->linkTargetInstruction()V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method private unlinkTargets()V
    .locals 4

    .line 267
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/InsBlockList;->size()I

    move-result v0

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    if-ge v2, v0, :cond_0

    .line 269
    invoke-virtual {p0, v2}, Lcom/reandroid/dex/ins/InsBlockList;->get(I)Lcom/reandroid/arsc/base/Block;

    move-result-object v3

    check-cast v3, Lcom/reandroid/dex/ins/Ins;

    invoke-virtual {v3}, Lcom/reandroid/dex/ins/Ins;->detachTargetInstructions()V

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 271
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/InsBlockList;->removeNullInstruction()V

    .line 272
    iget-object v0, p0, Lcom/reandroid/dex/ins/InsBlockList;->externalLabels:Ljava/lang/Iterable;

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/reandroid/dex/program/InstructionLabel;

    const/4 v3, 0x0

    .line 273
    invoke-interface {v2, v3}, Lcom/reandroid/dex/program/InstructionLabel;->setTargetInstruction(Lcom/reandroid/dex/program/Instruction;)V

    goto :goto_1

    .line 275
    :cond_1
    iput-boolean v1, p0, Lcom/reandroid/dex/ins/InsBlockList;->mLinked:Z

    return-void
.end method

.method private update()V
    .locals 2

    const/4 v0, 0x0

    .line 278
    iput-boolean v0, p0, Lcom/reandroid/dex/ins/InsBlockList;->mSecondUpdateRequired:Z

    .line 279
    invoke-direct {p0}, Lcom/reandroid/dex/ins/InsBlockList;->updateInsTarget()V

    .line 280
    invoke-direct {p0}, Lcom/reandroid/dex/ins/InsBlockList;->updateExtraLines()V

    .line 281
    iget-boolean v1, p0, Lcom/reandroid/dex/ins/InsBlockList;->mSecondUpdateRequired:Z

    if-eqz v1, :cond_0

    .line 282
    invoke-direct {p0}, Lcom/reandroid/dex/ins/InsBlockList;->updateInsTarget()V

    .line 283
    invoke-direct {p0}, Lcom/reandroid/dex/ins/InsBlockList;->updateExtraLines()V

    .line 284
    iput-boolean v0, p0, Lcom/reandroid/dex/ins/InsBlockList;->mSecondUpdateRequired:Z

    :cond_0
    return-void
.end method

.method private updateExtraLines()V
    .locals 1

    .line 294
    iget-object p0, p0, Lcom/reandroid/dex/ins/InsBlockList;->externalLabels:Ljava/lang/Iterable;

    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/dex/program/InstructionLabel;

    .line 295
    invoke-interface {v0}, Lcom/reandroid/dex/program/InstructionLabel;->updateTarget()V

    goto :goto_0

    :cond_0
    return-void
.end method

.method private updateInsTarget()V
    .locals 3

    .line 288
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/InsBlockList;->size()I

    move-result v0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_0

    .line 290
    invoke-virtual {p0, v1}, Lcom/reandroid/dex/ins/InsBlockList;->get(I)Lcom/reandroid/arsc/base/Block;

    move-result-object v2

    check-cast v2, Lcom/reandroid/dex/ins/Ins;

    invoke-virtual {v2}, Lcom/reandroid/dex/ins/Ins;->updateTargetAddress()V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method


# virtual methods
.method public addressOf(Lcom/reandroid/dex/ins/Ins;)I
    .locals 4

    .line 89
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/InsBlockList;->size()I

    move-result v0

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    if-ge v1, v0, :cond_0

    .line 92
    invoke-virtual {p0, v1}, Lcom/reandroid/dex/ins/InsBlockList;->get(I)Lcom/reandroid/arsc/base/Block;

    move-result-object v3

    check-cast v3, Lcom/reandroid/dex/ins/Ins;

    if-eq v3, p1, :cond_1

    .line 96
    invoke-virtual {v3}, Lcom/reandroid/dex/ins/Ins;->getCodeUnits()I

    move-result v3

    add-int/2addr v2, v3

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 98
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/InsBlockList;->getNullInstruction()Lcom/reandroid/dex/ins/NullInstruction;

    move-result-object p0

    if-ne p1, p0, :cond_2

    :cond_1
    return v2

    :cond_2
    const/4 p0, -0x1

    return p0
.end method

.method public getAtAddress(I)Lcom/reandroid/dex/ins/Ins;
    .locals 4

    .line 74
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/InsBlockList;->size()I

    move-result v0

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    if-ge v1, v0, :cond_1

    .line 77
    invoke-virtual {p0, v1}, Lcom/reandroid/dex/ins/InsBlockList;->get(I)Lcom/reandroid/arsc/base/Block;

    move-result-object v3

    check-cast v3, Lcom/reandroid/dex/ins/Ins;

    if-ne v2, p1, :cond_0

    return-object v3

    .line 81
    :cond_0
    invoke-virtual {v3}, Lcom/reandroid/dex/ins/Ins;->getCodeUnits()I

    move-result v3

    add-int/2addr v2, v3

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    if-ne p1, v2, :cond_2

    .line 84
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/InsBlockList;->getOrCreateNullInstruction()Lcom/reandroid/dex/ins/NullInstruction;

    move-result-object p0

    return-object p0

    :cond_2
    const/4 p0, 0x0

    return-object p0
.end method

.method public getCodeUnits()I
    .locals 0

    .line 335
    iget-object p0, p0, Lcom/reandroid/dex/ins/InsBlockList;->codeUnitsReference:Lcom/reandroid/arsc/item/IntegerReference;

    invoke-interface {p0}, Lcom/reandroid/arsc/item/IntegerReference;->get()I

    move-result p0

    return p0
.end method

.method public getLabels()Ljava/util/Iterator;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/program/InstructionLabel;",
            ">;"
        }
    .end annotation

    .line 116
    new-instance v0, Lcom/reandroid/dex/ins/InsBlockList$1;

    invoke-virtual {p0}, Lcom/reandroid/dex/ins/InsBlockList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    invoke-direct {v0, p0, v1}, Lcom/reandroid/dex/ins/InsBlockList$1;-><init>(Lcom/reandroid/dex/ins/InsBlockList;Ljava/util/Iterator;)V

    return-object v0
.end method

.method public getNext(Lcom/reandroid/dex/ins/Ins;)Lcom/reandroid/dex/ins/Ins;
    .locals 0

    .line 67
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/ins/InsBlockList;->indexOf(Lcom/reandroid/arsc/base/Block;)I

    move-result p1

    if-ltz p1, :cond_0

    add-int/lit8 p1, p1, 0x1

    .line 69
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/ins/InsBlockList;->get(I)Lcom/reandroid/arsc/base/Block;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/ins/Ins;

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public getNullInstruction()Lcom/reandroid/dex/ins/NullInstruction;
    .locals 1

    .line 309
    iget-object v0, p0, Lcom/reandroid/dex/ins/InsBlockList;->mNullInstruction:Lcom/reandroid/dex/ins/NullInstruction;

    if-eqz v0, :cond_0

    .line 311
    invoke-virtual {v0, p0}, Lcom/reandroid/dex/ins/NullInstruction;->setParent(Lcom/reandroid/arsc/base/Block;)V

    .line 312
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/InsBlockList;->getCount()I

    move-result p0

    invoke-virtual {v0, p0}, Lcom/reandroid/dex/ins/NullInstruction;->setIndex(I)V

    :cond_0
    return-object v0
.end method

.method public getOrCreateNullInstruction()Lcom/reandroid/dex/ins/NullInstruction;
    .locals 1

    .line 317
    iget-object v0, p0, Lcom/reandroid/dex/ins/InsBlockList;->mNullInstruction:Lcom/reandroid/dex/ins/NullInstruction;

    if-nez v0, :cond_0

    .line 319
    new-instance v0, Lcom/reandroid/dex/ins/NullInstruction;

    invoke-direct {v0}, Lcom/reandroid/dex/ins/NullInstruction;-><init>()V

    .line 320
    iput-object v0, p0, Lcom/reandroid/dex/ins/InsBlockList;->mNullInstruction:Lcom/reandroid/dex/ins/NullInstruction;

    .line 322
    :cond_0
    invoke-virtual {v0, p0}, Lcom/reandroid/dex/ins/NullInstruction;->setParent(Lcom/reandroid/arsc/base/Block;)V

    .line 323
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/InsBlockList;->getCount()I

    move-result p0

    invoke-virtual {v0, p0}, Lcom/reandroid/dex/ins/NullInstruction;->setIndex(I)V

    return-object v0
.end method

.method public getOutSize()I
    .locals 0

    .line 338
    iget-object p0, p0, Lcom/reandroid/dex/ins/InsBlockList;->outSizReference:Lcom/reandroid/arsc/item/IntegerReference;

    invoke-interface {p0}, Lcom/reandroid/arsc/item/IntegerReference;->get()I

    move-result p0

    return p0
.end method

.method public getPrevious(Lcom/reandroid/dex/ins/Ins;)Lcom/reandroid/dex/ins/Ins;
    .locals 0

    .line 64
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/ins/InsBlockList;->indexOf(Lcom/reandroid/arsc/base/Block;)I

    move-result p1

    add-int/lit8 p1, p1, -0x1

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/ins/InsBlockList;->get(I)Lcom/reandroid/arsc/base/Block;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/ins/Ins;

    return-object p0
.end method

.method public isLinked()Z
    .locals 0

    .line 147
    iget-boolean p0, p0, Lcom/reandroid/dex/ins/InsBlockList;->mLinked:Z

    return p0
.end method

.method public isLocked()Z
    .locals 1

    .line 150
    iget-boolean v0, p0, Lcom/reandroid/dex/ins/InsBlockList;->mLocked:Z

    if-nez v0, :cond_0

    iget-object p0, p0, Lcom/reandroid/dex/ins/InsBlockList;->mLockedBy:Ljava/lang/Object;

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    const/4 p0, 0x1

    return p0
.end method

.method public link(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 3

    .line 156
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/InsBlockList;->isLocked()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    return-object v1

    .line 159
    :cond_0
    iget-boolean v0, p0, Lcom/reandroid/dex/ins/InsBlockList;->mLinked:Z

    if-eqz v0, :cond_2

    if-nez p1, :cond_1

    return-object v1

    .line 163
    :cond_1
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/InsBlockList;->unlink()V

    .line 165
    :cond_2
    iput-object p1, p0, Lcom/reandroid/dex/ins/InsBlockList;->mLockedBy:Ljava/lang/Object;

    const/4 v0, 0x1

    .line 166
    iput-boolean v0, p0, Lcom/reandroid/dex/ins/InsBlockList;->mLocked:Z

    .line 167
    invoke-direct {p0}, Lcom/reandroid/dex/ins/InsBlockList;->linkTargetIns()V

    .line 168
    invoke-direct {p0}, Lcom/reandroid/dex/ins/InsBlockList;->linkExtraLines()V

    .line 169
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/InsBlockList;->size()I

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_3

    move v0, v2

    :cond_3
    iput-boolean v0, p0, Lcom/reandroid/dex/ins/InsBlockList;->mLinked:Z

    .line 170
    iput-boolean v2, p0, Lcom/reandroid/dex/ins/InsBlockList;->mLocked:Z

    return-object p1
.end method

.method public link()V
    .locals 1

    .line 174
    iget-boolean v0, p0, Lcom/reandroid/dex/ins/InsBlockList;->mLinked:Z

    if-nez v0, :cond_0

    invoke-virtual {p0}, Lcom/reandroid/dex/ins/InsBlockList;->isLocked()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    .line 177
    iput-boolean v0, p0, Lcom/reandroid/dex/ins/InsBlockList;->mLocked:Z

    .line 178
    invoke-direct {p0}, Lcom/reandroid/dex/ins/InsBlockList;->linkTargetIns()V

    .line 179
    invoke-direct {p0}, Lcom/reandroid/dex/ins/InsBlockList;->linkExtraLines()V

    .line 180
    iput-boolean v0, p0, Lcom/reandroid/dex/ins/InsBlockList;->mLinked:Z

    const/4 v0, 0x0

    .line 181
    iput-boolean v0, p0, Lcom/reandroid/dex/ins/InsBlockList;->mLocked:Z

    :cond_0
    return-void
.end method

.method public linkLocked()Ljava/lang/Object;
    .locals 1

    .line 153
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/ins/InsBlockList;->link(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public merge(Lcom/reandroid/dex/ins/InsBlockList;)V
    .locals 5

    if-ne p1, p0, :cond_0

    return-void

    .line 395
    :cond_0
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/reandroid/dex/ins/InsBlockList;->mLockedBy:Ljava/lang/Object;

    const/4 v0, 0x1

    .line 396
    iput-boolean v0, p0, Lcom/reandroid/dex/ins/InsBlockList;->mLocked:Z

    .line 397
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/InsBlockList;->clearChildes()V

    .line 398
    invoke-virtual {p1}, Lcom/reandroid/dex/ins/InsBlockList;->size()I

    move-result v0

    .line 399
    invoke-virtual {p0, v0}, Lcom/reandroid/dex/ins/InsBlockList;->ensureCapacity(I)V

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    if-ge v2, v0, :cond_1

    .line 401
    invoke-virtual {p1, v2}, Lcom/reandroid/dex/ins/InsBlockList;->get(I)Lcom/reandroid/arsc/base/Block;

    move-result-object v3

    check-cast v3, Lcom/reandroid/dex/ins/Ins;

    .line 402
    invoke-virtual {v3}, Lcom/reandroid/dex/ins/Ins;->getOpcode()Lcom/reandroid/dex/ins/Opcode;

    move-result-object v4

    invoke-virtual {v4}, Lcom/reandroid/dex/ins/Opcode;->newInstance()Lcom/reandroid/dex/ins/Ins;

    move-result-object v4

    .line 403
    invoke-virtual {p0, v4}, Lcom/reandroid/dex/ins/InsBlockList;->add(Lcom/reandroid/arsc/base/Block;)Z

    .line 404
    invoke-virtual {v4, v3}, Lcom/reandroid/dex/ins/Ins;->merge(Lcom/reandroid/dex/ins/Ins;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 406
    :cond_1
    iput-boolean v1, p0, Lcom/reandroid/dex/ins/InsBlockList;->mLocked:Z

    .line 407
    iput-boolean v1, p0, Lcom/reandroid/dex/ins/InsBlockList;->mLinked:Z

    const/4 p1, 0x0

    .line 408
    iput-object p1, p0, Lcom/reandroid/dex/ins/InsBlockList;->mLockedBy:Ljava/lang/Object;

    .line 409
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/InsBlockList;->updateCodeUnits()V

    return-void
.end method

.method public onEditingInternal(Lcom/reandroid/dex/ins/InsBlockList;)V
    .locals 0

    .line 140
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/InsBlockList;->isLinked()Z

    move-result p0

    if-eqz p0, :cond_0

    invoke-virtual {p1}, Lcom/reandroid/dex/ins/InsBlockList;->isLinked()Z

    move-result p0

    if-nez p0, :cond_0

    .line 141
    invoke-virtual {p1}, Lcom/reandroid/dex/ins/InsBlockList;->linkLocked()Ljava/lang/Object;

    const/4 p0, 0x0

    .line 142
    iput-boolean p0, p1, Lcom/reandroid/dex/ins/InsBlockList;->mLocked:Z

    const/4 p0, 0x0

    .line 143
    iput-object p0, p1, Lcom/reandroid/dex/ins/InsBlockList;->mLockedBy:Ljava/lang/Object;

    :cond_0
    return-void
.end method

.method public onReadBytes(Lcom/reandroid/arsc/io/BlockReader;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 365
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/reandroid/dex/ins/InsBlockList;->mLockedBy:Ljava/lang/Object;

    .line 366
    iget-object v0, p0, Lcom/reandroid/dex/ins/InsBlockList;->codeUnitsReference:Lcom/reandroid/arsc/item/IntegerReference;

    invoke-interface {v0}, Lcom/reandroid/arsc/item/IntegerReference;->get()I

    move-result v0

    .line 367
    invoke-virtual {p1}, Lcom/reandroid/arsc/io/BlockReader;->getPosition()I

    move-result v1

    shl-int/lit8 v2, v0, 0x1

    add-int/2addr v1, v2

    .line 368
    invoke-virtual {p1}, Lcom/reandroid/arsc/io/BlockReader;->getPosition()I

    move-result v2

    add-int/lit8 v0, v0, 0x1

    .line 370
    div-int/lit8 v0, v0, 0x2

    .line 371
    invoke-virtual {p0, v0}, Lcom/reandroid/dex/ins/InsBlockList;->ensureCapacity(I)V

    .line 373
    :goto_0
    invoke-virtual {p1}, Lcom/reandroid/arsc/io/BlockReader;->getPosition()I

    move-result v0

    if-ge v0, v1, :cond_0

    .line 374
    invoke-static {p1}, Lcom/reandroid/dex/ins/Opcode;->read(Lcom/reandroid/arsc/io/BlockReader;)Lcom/reandroid/dex/ins/Opcode;

    move-result-object v0

    .line 375
    invoke-virtual {v0}, Lcom/reandroid/dex/ins/Opcode;->newInstance()Lcom/reandroid/dex/ins/Ins;

    move-result-object v0

    .line 376
    invoke-virtual {p0, v0}, Lcom/reandroid/dex/ins/InsBlockList;->add(Lcom/reandroid/arsc/base/Block;)Z

    .line 377
    invoke-virtual {v0, p1}, Lcom/reandroid/dex/ins/Ins;->readBytes(Lcom/reandroid/arsc/io/BlockReader;)V

    goto :goto_0

    .line 379
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/InsBlockList;->trimToSize()V

    .line 380
    invoke-virtual {p1}, Lcom/reandroid/arsc/io/BlockReader;->getPosition()I

    move-result v0

    if-eq v1, v0, :cond_1

    .line 382
    invoke-virtual {p1, v1}, Lcom/reandroid/arsc/io/BlockReader;->seek(I)V

    .line 384
    :cond_1
    invoke-virtual {p1}, Lcom/reandroid/arsc/io/BlockReader;->getPosition()I

    move-result v0

    sub-int/2addr v0, v2

    .line 385
    iget-object v1, p0, Lcom/reandroid/dex/ins/InsBlockList;->blockAlign:Lcom/reandroid/arsc/item/AlignItem;

    invoke-virtual {v1, v0}, Lcom/reandroid/arsc/item/AlignItem;->align(I)I

    .line 386
    iget-object v0, p0, Lcom/reandroid/dex/ins/InsBlockList;->blockAlign:Lcom/reandroid/arsc/item/AlignItem;

    invoke-virtual {v0}, Lcom/reandroid/arsc/item/AlignItem;->size()I

    move-result v0

    invoke-virtual {p1, v0}, Lcom/reandroid/arsc/io/BlockReader;->offset(I)V

    const/4 p1, 0x0

    .line 387
    iput-boolean p1, p0, Lcom/reandroid/dex/ins/InsBlockList;->mLocked:Z

    .line 388
    iput-boolean p1, p0, Lcom/reandroid/dex/ins/InsBlockList;->mLinked:Z

    const/4 p1, 0x0

    .line 389
    iput-object p1, p0, Lcom/reandroid/dex/ins/InsBlockList;->mLockedBy:Ljava/lang/Object;

    return-void
.end method

.method protected onRefreshed()V
    .locals 1

    .line 356
    invoke-super {p0}, Lcom/reandroid/arsc/container/BlockList;->onRefreshed()V

    .line 357
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/InsBlockList;->updateCodeUnits()V

    const/4 v0, 0x0

    .line 358
    iput-boolean v0, p0, Lcom/reandroid/dex/ins/InsBlockList;->mLocked:Z

    .line 359
    iput-boolean v0, p0, Lcom/reandroid/dex/ins/InsBlockList;->mSecondUpdateRequired:Z

    .line 360
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/InsBlockList;->unlink()V

    const/4 v0, 0x0

    .line 361
    iput-object v0, p0, Lcom/reandroid/dex/ins/InsBlockList;->mLockedBy:Ljava/lang/Object;

    return-void
.end method

.method public removeNullInstruction()V
    .locals 2

    .line 327
    iget-object v0, p0, Lcom/reandroid/dex/ins/InsBlockList;->mNullInstruction:Lcom/reandroid/dex/ins/NullInstruction;

    if-eqz v0, :cond_0

    const/4 v1, 0x0

    .line 329
    iput-object v1, p0, Lcom/reandroid/dex/ins/InsBlockList;->mNullInstruction:Lcom/reandroid/dex/ins/NullInstruction;

    .line 330
    invoke-virtual {v0, v1}, Lcom/reandroid/dex/ins/NullInstruction;->setParent(Lcom/reandroid/arsc/base/Block;)V

    const/4 p0, -0x1

    .line 331
    invoke-virtual {v0, p0}, Lcom/reandroid/dex/ins/NullInstruction;->setIndex(I)V

    :cond_0
    return-void
.end method

.method public unlink()V
    .locals 2

    .line 256
    iget-boolean v0, p0, Lcom/reandroid/dex/ins/InsBlockList;->mLinked:Z

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/reandroid/dex/ins/InsBlockList;->isLocked()Z

    move-result v0

    if-nez v0, :cond_0

    .line 260
    iput-boolean v1, p0, Lcom/reandroid/dex/ins/InsBlockList;->mLocked:Z

    .line 261
    invoke-direct {p0}, Lcom/reandroid/dex/ins/InsBlockList;->update()V

    .line 262
    invoke-direct {p0}, Lcom/reandroid/dex/ins/InsBlockList;->unlinkTargets()V

    .line 263
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/InsBlockList;->updateCodeUnits()V

    const/4 v0, 0x0

    .line 264
    iput-boolean v0, p0, Lcom/reandroid/dex/ins/InsBlockList;->mLocked:Z

    return-void

    .line 257
    :cond_0
    iput-boolean v1, p0, Lcom/reandroid/dex/ins/InsBlockList;->mSecondUpdateRequired:Z

    return-void
.end method

.method public unlink(Ljava/lang/Object;)V
    .locals 1

    const/4 v0, 0x0

    .line 226
    invoke-virtual {p0, p1, v0}, Lcom/reandroid/dex/ins/InsBlockList;->unlink(Ljava/lang/Object;Z)V

    return-void
.end method

.method public unlink(Ljava/lang/Object;Z)V
    .locals 2

    const/4 v0, 0x1

    if-eqz p2, :cond_0

    .line 230
    iput-boolean v0, p0, Lcom/reandroid/dex/ins/InsBlockList;->mSecondUpdateRequired:Z

    .line 232
    :cond_0
    iget-boolean v1, p0, Lcom/reandroid/dex/ins/InsBlockList;->mLocked:Z

    if-nez v1, :cond_5

    if-eqz p1, :cond_5

    .line 235
    iget-object v1, p0, Lcom/reandroid/dex/ins/InsBlockList;->mLockedBy:Ljava/lang/Object;

    if-ne p1, v1, :cond_5

    .line 238
    iput-boolean v0, p0, Lcom/reandroid/dex/ins/InsBlockList;->mLocked:Z

    .line 239
    iget-boolean p1, p0, Lcom/reandroid/dex/ins/InsBlockList;->mLinked:Z

    const/4 v0, 0x0

    const/4 v1, 0x0

    if-nez p1, :cond_2

    if-nez p2, :cond_1

    .line 241
    iput-boolean v1, p0, Lcom/reandroid/dex/ins/InsBlockList;->mLocked:Z

    .line 242
    iput-object v0, p0, Lcom/reandroid/dex/ins/InsBlockList;->mLockedBy:Ljava/lang/Object;

    return-void

    .line 245
    :cond_1
    invoke-direct {p0}, Lcom/reandroid/dex/ins/InsBlockList;->linkTargetIns()V

    .line 246
    invoke-direct {p0}, Lcom/reandroid/dex/ins/InsBlockList;->linkExtraLines()V

    :cond_2
    if-nez p2, :cond_3

    .line 248
    iget-boolean p1, p0, Lcom/reandroid/dex/ins/InsBlockList;->mSecondUpdateRequired:Z

    if-eqz p1, :cond_4

    .line 249
    :cond_3
    invoke-direct {p0}, Lcom/reandroid/dex/ins/InsBlockList;->update()V

    .line 251
    :cond_4
    invoke-direct {p0}, Lcom/reandroid/dex/ins/InsBlockList;->unlinkTargets()V

    .line 252
    iput-boolean v1, p0, Lcom/reandroid/dex/ins/InsBlockList;->mLocked:Z

    .line 253
    iput-object v0, p0, Lcom/reandroid/dex/ins/InsBlockList;->mLockedBy:Ljava/lang/Object;

    :cond_5
    return-void
.end method

.method public unlinkLocked(Ljava/lang/Object;)V
    .locals 1

    const/4 v0, 0x1

    .line 223
    invoke-virtual {p0, p1, v0}, Lcom/reandroid/dex/ins/InsBlockList;->unlink(Ljava/lang/Object;Z)V

    return-void
.end method

.method public updateCodeUnits()V
    .locals 6

    .line 343
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/InsBlockList;->size()I

    move-result v0

    const/4 v1, 0x0

    move v2, v1

    move v3, v2

    :goto_0
    if-ge v1, v0, :cond_0

    .line 345
    invoke-virtual {p0, v1}, Lcom/reandroid/dex/ins/InsBlockList;->get(I)Lcom/reandroid/arsc/base/Block;

    move-result-object v4

    check-cast v4, Lcom/reandroid/dex/ins/Ins;

    .line 346
    invoke-virtual {v4}, Lcom/reandroid/dex/ins/Ins;->getCodeUnits()I

    move-result v5

    add-int/2addr v2, v5

    .line 347
    invoke-virtual {v4}, Lcom/reandroid/dex/ins/Ins;->getOutSize()I

    move-result v4

    invoke-static {v4, v3}, Lcom/reandroid/utils/NumbersUtil;->max(II)I

    move-result v3

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 349
    :cond_0
    iget-object v0, p0, Lcom/reandroid/dex/ins/InsBlockList;->codeUnitsReference:Lcom/reandroid/arsc/item/IntegerReference;

    invoke-interface {v0, v2}, Lcom/reandroid/arsc/item/IntegerReference;->set(I)V

    .line 350
    iget-object v0, p0, Lcom/reandroid/dex/ins/InsBlockList;->outSizReference:Lcom/reandroid/arsc/item/IntegerReference;

    invoke-interface {v0, v3}, Lcom/reandroid/arsc/item/IntegerReference;->set(I)V

    .line 351
    iget-object p0, p0, Lcom/reandroid/dex/ins/InsBlockList;->blockAlign:Lcom/reandroid/arsc/item/AlignItem;

    shl-int/lit8 v2, v2, 0x1

    invoke-virtual {p0, v2}, Lcom/reandroid/arsc/item/AlignItem;->align(I)I

    return-void
.end method
