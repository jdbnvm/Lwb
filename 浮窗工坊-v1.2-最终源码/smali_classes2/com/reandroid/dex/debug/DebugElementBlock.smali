.class public abstract Lcom/reandroid/dex/debug/DebugElementBlock;
.super Lcom/reandroid/dex/data/FixedDexContainerWithTool;
.source "DebugElementBlock.java"

# interfaces
.implements Lcom/reandroid/dex/debug/DebugElement;


# instance fields
.field private address:I

.field private final elementType:Lcom/reandroid/arsc/item/ByteItem;

.field private lineNumber:I

.field private targetIns:Lcom/reandroid/dex/program/Instruction;


# direct methods
.method constructor <init>(II)V
    .locals 0

    add-int/lit8 p1, p1, 0x1

    .line 45
    invoke-direct {p0, p1}, Lcom/reandroid/dex/data/FixedDexContainerWithTool;-><init>(I)V

    .line 47
    new-instance p1, Lcom/reandroid/arsc/item/ByteItem;

    invoke-direct {p1}, Lcom/reandroid/arsc/item/ByteItem;-><init>()V

    iput-object p1, p0, Lcom/reandroid/dex/debug/DebugElementBlock;->elementType:Lcom/reandroid/arsc/item/ByteItem;

    int-to-byte p2, p2

    .line 48
    invoke-virtual {p1, p2}, Lcom/reandroid/arsc/item/ByteItem;->set(B)V

    const/4 p2, 0x0

    .line 50
    invoke-virtual {p0, p2, p1}, Lcom/reandroid/dex/debug/DebugElementBlock;->addChild(ILcom/reandroid/arsc/base/Block;)V

    return-void
.end method

.method constructor <init>(ILcom/reandroid/dex/debug/DebugElementType;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Lcom/reandroid/dex/debug/DebugElementType<",
            "*>;)V"
        }
    .end annotation

    .line 53
    invoke-virtual {p2}, Lcom/reandroid/dex/debug/DebugElementType;->getFlag()I

    move-result p2

    invoke-direct {p0, p1, p2}, Lcom/reandroid/dex/debug/DebugElementBlock;-><init>(II)V

    return-void
.end method

.method constructor <init>(Lcom/reandroid/dex/debug/DebugElementType;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/debug/DebugElementType<",
            "*>;)V"
        }
    .end annotation

    const/4 v0, 0x0

    .line 56
    invoke-virtual {p1}, Lcom/reandroid/dex/debug/DebugElementType;->getFlag()I

    move-result p1

    invoke-direct {p0, v0, p1}, Lcom/reandroid/dex/debug/DebugElementBlock;-><init>(II)V

    return-void
.end method

.method private getDebugAdvancePc()Lcom/reandroid/dex/debug/DebugAdvancePc;
    .locals 2

    .line 182
    invoke-virtual {p0}, Lcom/reandroid/dex/debug/DebugElementBlock;->getDebugSequence()Lcom/reandroid/dex/debug/DebugSequence;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 184
    invoke-virtual {p0}, Lcom/reandroid/dex/debug/DebugElementBlock;->getIndex()I

    move-result p0

    add-int/lit8 p0, p0, -0x1

    invoke-virtual {v0, p0}, Lcom/reandroid/dex/debug/DebugSequence;->get(I)Lcom/reandroid/dex/debug/DebugElementBlock;

    move-result-object p0

    .line 185
    instance-of v1, p0, Lcom/reandroid/dex/debug/DebugAdvanceLine;

    if-eqz v1, :cond_0

    .line 186
    invoke-virtual {p0}, Lcom/reandroid/dex/debug/DebugElementBlock;->getIndex()I

    move-result p0

    add-int/lit8 p0, p0, -0x1

    invoke-virtual {v0, p0}, Lcom/reandroid/dex/debug/DebugSequence;->get(I)Lcom/reandroid/dex/debug/DebugElementBlock;

    move-result-object p0

    .line 188
    :cond_0
    instance-of v0, p0, Lcom/reandroid/dex/debug/DebugAdvancePc;

    if-eqz v0, :cond_1

    .line 189
    check-cast p0, Lcom/reandroid/dex/debug/DebugAdvancePc;

    return-object p0

    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method private getNext()Lcom/reandroid/dex/debug/DebugElementBlock;
    .locals 2

    .line 160
    invoke-virtual {p0}, Lcom/reandroid/dex/debug/DebugElementBlock;->getIndex()I

    move-result v0

    const/4 v1, 0x0

    if-gez v0, :cond_0

    return-object v1

    .line 164
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/dex/debug/DebugElementBlock;->getDebugSequence()Lcom/reandroid/dex/debug/DebugSequence;

    move-result-object p0

    if-eqz p0, :cond_1

    add-int/lit8 v0, v0, 0x1

    .line 166
    invoke-virtual {p0, v0}, Lcom/reandroid/dex/debug/DebugSequence;->get(I)Lcom/reandroid/dex/debug/DebugElementBlock;

    move-result-object p0

    return-object p0

    :cond_1
    return-object v1
.end method

.method private getOrCreateDebugAdvancePc()Lcom/reandroid/dex/debug/DebugAdvancePc;
    .locals 2

    .line 171
    invoke-direct {p0}, Lcom/reandroid/dex/debug/DebugElementBlock;->getDebugAdvancePc()Lcom/reandroid/dex/debug/DebugAdvancePc;

    move-result-object v0

    if-nez v0, :cond_0

    .line 175
    invoke-virtual {p0}, Lcom/reandroid/dex/debug/DebugElementBlock;->getDebugSequence()Lcom/reandroid/dex/debug/DebugSequence;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 177
    sget-object v0, Lcom/reandroid/dex/debug/DebugElementType;->ADVANCE_PC:Lcom/reandroid/dex/debug/DebugElementType;

    invoke-virtual {p0}, Lcom/reandroid/dex/debug/DebugElementBlock;->getIndex()I

    move-result p0

    invoke-virtual {v1, v0, p0}, Lcom/reandroid/dex/debug/DebugSequence;->createAtPosition(Lcom/reandroid/dex/debug/DebugElementType;I)Lcom/reandroid/dex/debug/DebugElementBlock;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/debug/DebugAdvancePc;

    return-object p0

    :cond_0
    return-object v0
.end method

.method private getPrevious()Lcom/reandroid/dex/debug/DebugElementBlock;
    .locals 2

    .line 149
    invoke-virtual {p0}, Lcom/reandroid/dex/debug/DebugElementBlock;->getIndex()I

    move-result v0

    const/4 v1, 0x0

    if-gtz v0, :cond_0

    return-object v1

    .line 153
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/dex/debug/DebugElementBlock;->getDebugSequence()Lcom/reandroid/dex/debug/DebugSequence;

    move-result-object p0

    if-eqz p0, :cond_1

    add-int/lit8 v0, v0, -0x1

    .line 155
    invoke-virtual {p0, v0}, Lcom/reandroid/dex/debug/DebugSequence;->get(I)Lcom/reandroid/dex/debug/DebugElementBlock;

    move-result-object p0

    return-object p0

    :cond_1
    return-object v1
.end method

.method private transferLineOffset(Lcom/reandroid/dex/debug/DebugSequence;)V
    .locals 4

    .line 273
    invoke-virtual {p0}, Lcom/reandroid/dex/debug/DebugElementBlock;->getLineDiff()I

    move-result v0

    if-eqz v0, :cond_4

    .line 277
    invoke-virtual {p0}, Lcom/reandroid/dex/debug/DebugElementBlock;->getIndex()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    invoke-virtual {p1, v1}, Lcom/reandroid/dex/debug/DebugSequence;->get(I)Lcom/reandroid/dex/debug/DebugElementBlock;

    move-result-object v1

    if-nez v1, :cond_0

    .line 279
    invoke-virtual {p1}, Lcom/reandroid/dex/debug/DebugSequence;->getLineStart()I

    move-result p0

    add-int/2addr p0, v0

    invoke-virtual {p1, p0}, Lcom/reandroid/dex/debug/DebugSequence;->setLineStart(I)V

    return-void

    .line 282
    :cond_0
    invoke-virtual {v1}, Lcom/reandroid/dex/debug/DebugElementBlock;->getLineDiff()I

    move-result v2

    rsub-int v2, v2, 0xf5

    if-lez v2, :cond_2

    if-le v0, v2, :cond_1

    .line 285
    invoke-virtual {v1}, Lcom/reandroid/dex/debug/DebugElementBlock;->getLineDiff()I

    move-result v3

    add-int/2addr v3, v2

    invoke-virtual {v1, v3}, Lcom/reandroid/dex/debug/DebugElementBlock;->setLineDiff(I)V

    sub-int/2addr v0, v2

    goto :goto_0

    .line 288
    :cond_1
    invoke-virtual {v1}, Lcom/reandroid/dex/debug/DebugElementBlock;->getLineDiff()I

    move-result v2

    add-int/2addr v2, v0

    invoke-virtual {v1, v2}, Lcom/reandroid/dex/debug/DebugElementBlock;->setLineDiff(I)V

    const/4 v0, 0x0

    :cond_2
    :goto_0
    if-eqz v0, :cond_4

    .line 295
    invoke-virtual {p0}, Lcom/reandroid/dex/debug/DebugElementBlock;->getIndex()I

    move-result p0

    add-int/lit8 p0, p0, 0x1

    invoke-virtual {p1, p0}, Lcom/reandroid/dex/debug/DebugSequence;->get(I)Lcom/reandroid/dex/debug/DebugElementBlock;

    move-result-object p0

    if-eqz p0, :cond_4

    .line 299
    invoke-virtual {p0}, Lcom/reandroid/dex/debug/DebugElementBlock;->getLineDiff()I

    move-result p1

    rsub-int p1, p1, 0xf5

    if-lez p1, :cond_4

    if-le v0, p1, :cond_3

    .line 302
    invoke-virtual {v1}, Lcom/reandroid/dex/debug/DebugElementBlock;->getLineDiff()I

    move-result v0

    add-int/2addr v0, p1

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/debug/DebugElementBlock;->setLineDiff(I)V

    return-void

    .line 304
    :cond_3
    invoke-virtual {v1}, Lcom/reandroid/dex/debug/DebugElementBlock;->getLineDiff()I

    move-result p1

    add-int/2addr p1, v0

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/debug/DebugElementBlock;->setLineDiff(I)V

    :cond_4
    return-void
.end method

.method private updateTargetAddress(I)Z
    .locals 2

    .line 131
    invoke-virtual {p0}, Lcom/reandroid/dex/debug/DebugElementBlock;->getTargetAddress()I

    move-result v0

    const/4 v1, 0x0

    if-ne p1, v0, :cond_0

    return v1

    .line 134
    :cond_0
    invoke-direct {p0}, Lcom/reandroid/dex/debug/DebugElementBlock;->getPrevious()Lcom/reandroid/dex/debug/DebugElementBlock;

    move-result-object v0

    if-nez v0, :cond_1

    move v1, p1

    goto :goto_0

    .line 139
    :cond_1
    invoke-virtual {v0}, Lcom/reandroid/dex/debug/DebugElementBlock;->getTargetAddress()I

    move-result v0

    sub-int v0, p1, v0

    if-ltz v0, :cond_2

    move v1, v0

    .line 144
    :cond_2
    :goto_0
    invoke-virtual {p0, v1}, Lcom/reandroid/dex/debug/DebugElementBlock;->setAddressDiff(I)V

    .line 145
    iput p1, p0, Lcom/reandroid/dex/debug/DebugElementBlock;->address:I

    const/4 p0, 0x1

    return p0
.end method


# virtual methods
.method public appendLabelName(Lcom/reandroid/dex/smali/SmaliWriter;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 322
    invoke-virtual {p0}, Lcom/reandroid/dex/debug/DebugElementBlock;->isValid()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 323
    invoke-virtual {p0}, Lcom/reandroid/dex/debug/DebugElementBlock;->getSmaliDirective()Lcom/reandroid/dex/smali/SmaliDirective;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/smali/SmaliDirective;->append(Lcom/reandroid/dex/smali/SmaliWriter;)V

    :cond_0
    return-void
.end method

.method cacheValues(Lcom/reandroid/dex/debug/DebugSequence;Lcom/reandroid/dex/debug/DebugElementBlock;)V
    .locals 2

    if-nez p2, :cond_0

    .line 238
    invoke-virtual {p1}, Lcom/reandroid/dex/debug/DebugSequence;->getLineStart()I

    move-result p1

    const/4 p2, 0x0

    goto :goto_0

    .line 240
    :cond_0
    invoke-virtual {p2}, Lcom/reandroid/dex/debug/DebugElementBlock;->getTargetAddress()I

    move-result p1

    .line 241
    invoke-virtual {p2}, Lcom/reandroid/dex/debug/DebugElementBlock;->getLineNumber()I

    move-result p2

    move v1, p2

    move p2, p1

    move p1, v1

    .line 243
    :goto_0
    invoke-virtual {p0}, Lcom/reandroid/dex/debug/DebugElementBlock;->getAddressDiff()I

    move-result v0

    add-int/2addr p2, v0

    .line 244
    invoke-virtual {p0}, Lcom/reandroid/dex/debug/DebugElementBlock;->getLineDiff()I

    move-result v0

    add-int/2addr p1, v0

    .line 245
    iput p2, p0, Lcom/reandroid/dex/debug/DebugElementBlock;->address:I

    .line 246
    iput p1, p0, Lcom/reandroid/dex/debug/DebugElementBlock;->lineNumber:I

    return-void
.end method

.method compareDetailElement(Lcom/reandroid/dex/debug/DebugElementBlock;)I
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method public compareElement(Lcom/reandroid/dex/debug/DebugElementBlock;)I
    .locals 2

    .line 362
    invoke-virtual {p0}, Lcom/reandroid/dex/debug/DebugElementBlock;->getFlag()I

    move-result v0

    invoke-virtual {p1}, Lcom/reandroid/dex/debug/DebugElementBlock;->getFlag()I

    move-result v1

    invoke-static {v0, v1}, Lcom/reandroid/utils/CompareUtil;->compare(II)I

    move-result v0

    if-eqz v0, :cond_0

    return v0

    .line 366
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/dex/debug/DebugElementBlock;->getTargetAddress()I

    move-result v0

    invoke-virtual {p1}, Lcom/reandroid/dex/debug/DebugElementBlock;->getTargetAddress()I

    move-result v1

    invoke-static {v0, v1}, Lcom/reandroid/utils/CompareUtil;->compare(II)I

    move-result v0

    if-eqz v0, :cond_1

    return v0

    .line 370
    :cond_1
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/debug/DebugElementBlock;->compareDetailElement(Lcom/reandroid/dex/debug/DebugElementBlock;)I

    move-result p0

    return p0
.end method

.method public compareLabel(Lcom/reandroid/dex/program/InstructionLabel;)I
    .locals 1

    if-ne p1, p0, :cond_0

    const/4 p0, 0x0

    return p0

    .line 344
    :cond_0
    instance-of v0, p1, Lcom/reandroid/dex/debug/DebugElementBlock;

    if-nez v0, :cond_1

    .line 345
    invoke-static {p0, p1}, Lcom/reandroid/dex/program/InstructionLabel;->compareLabels(Lcom/reandroid/dex/program/InstructionLabel;Lcom/reandroid/dex/program/InstructionLabel;)I

    move-result p0

    return p0

    .line 347
    :cond_1
    check-cast p1, Lcom/reandroid/dex/debug/DebugElementBlock;

    .line 348
    invoke-virtual {p0}, Lcom/reandroid/dex/debug/DebugElementBlock;->getIndex()I

    move-result p0

    invoke-virtual {p1}, Lcom/reandroid/dex/debug/DebugElementBlock;->getIndex()I

    move-result p1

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

    .line 380
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    if-ne v2, v3, :cond_1

    .line 383
    check-cast p1, Lcom/reandroid/dex/debug/DebugElementBlock;

    .line 384
    iget-object p0, p0, Lcom/reandroid/dex/debug/DebugElementBlock;->elementType:Lcom/reandroid/arsc/item/ByteItem;

    invoke-virtual {p0}, Lcom/reandroid/arsc/item/ByteItem;->getByte()B

    move-result p0

    iget-object p1, p1, Lcom/reandroid/dex/debug/DebugElementBlock;->elementType:Lcom/reandroid/arsc/item/ByteItem;

    invoke-virtual {p1}, Lcom/reandroid/arsc/item/ByteItem;->getByte()B

    move-result p1

    if-ne p0, p1, :cond_1

    return v0

    :cond_1
    return v1
.end method

.method public equalsLabel(Ljava/lang/Object;)Z
    .locals 0

    if-ne p1, p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public fromSmali(Lcom/reandroid/dex/smali/model/Smali;)V
    .locals 0

    .line 358
    check-cast p1, Lcom/reandroid/dex/smali/model/SmaliDebugElement;

    invoke-virtual {p1}, Lcom/reandroid/dex/smali/model/SmaliDebugElement;->getTargetAddress()I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/debug/DebugElementBlock;->setTargetAddress(I)V

    return-void
.end method

.method getAddressDiff()I
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method getDebugSequence()Lcom/reandroid/dex/debug/DebugSequence;
    .locals 1

    .line 108
    const-class v0, Lcom/reandroid/dex/debug/DebugSequence;

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/debug/DebugElementBlock;->getParent(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/debug/DebugSequence;

    if-eqz p0, :cond_0

    .line 109
    invoke-virtual {p0}, Lcom/reandroid/dex/debug/DebugSequence;->isRemoved()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p0, 0x0

    :cond_0
    return-object p0
.end method

.method public abstract getElementType()Lcom/reandroid/dex/debug/DebugElementType;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/reandroid/dex/debug/DebugElementType<",
            "*>;"
        }
    .end annotation
.end method

.method getFlag()I
    .locals 1

    .line 202
    iget-object p0, p0, Lcom/reandroid/dex/debug/DebugElementBlock;->elementType:Lcom/reandroid/arsc/item/ByteItem;

    invoke-virtual {p0}, Lcom/reandroid/arsc/item/ByteItem;->get()I

    move-result p0

    const/16 v0, 0xa

    if-le p0, v0, :cond_0

    return v0

    :cond_0
    return p0
.end method

.method getFlagOffset()I
    .locals 1

    .line 209
    iget-object p0, p0, Lcom/reandroid/dex/debug/DebugElementBlock;->elementType:Lcom/reandroid/arsc/item/ByteItem;

    invoke-virtual {p0}, Lcom/reandroid/arsc/item/ByteItem;->get()I

    move-result p0

    const/16 v0, 0xa

    if-ge p0, v0, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    sub-int/2addr p0, v0

    return p0
.end method

.method public getLabelType()Lcom/reandroid/dex/program/InstructionLabelType;
    .locals 0

    .line 317
    sget-object p0, Lcom/reandroid/dex/program/InstructionLabelType;->DEBUG:Lcom/reandroid/dex/program/InstructionLabelType;

    return-object p0
.end method

.method getLineDiff()I
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method getLineNumber()I
    .locals 0

    .line 195
    iget p0, p0, Lcom/reandroid/dex/debug/DebugElementBlock;->lineNumber:I

    return p0
.end method

.method public getOwnerAddress()I
    .locals 0

    const/4 p0, -0x1

    return p0
.end method

.method public getSmaliDirective()Lcom/reandroid/dex/smali/SmaliDirective;
    .locals 0

    .line 231
    invoke-virtual {p0}, Lcom/reandroid/dex/debug/DebugElementBlock;->getElementType()Lcom/reandroid/dex/debug/DebugElementType;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/debug/DebugElementType;->getSmaliDirective()Lcom/reandroid/dex/smali/SmaliDirective;

    move-result-object p0

    return-object p0
.end method

.method public getTargetAddress()I
    .locals 0

    .line 117
    iget p0, p0, Lcom/reandroid/dex/debug/DebugElementBlock;->address:I

    return p0
.end method

.method public getTargetInstruction()Lcom/reandroid/dex/program/Instruction;
    .locals 0

    .line 61
    iget-object p0, p0, Lcom/reandroid/dex/debug/DebugElementBlock;->targetIns:Lcom/reandroid/dex/program/Instruction;

    return-object p0
.end method

.method public hashCode()I
    .locals 0

    .line 388
    iget-object p0, p0, Lcom/reandroid/dex/debug/DebugElementBlock;->elementType:Lcom/reandroid/arsc/item/ByteItem;

    invoke-virtual {p0}, Lcom/reandroid/arsc/item/ByteItem;->getByte()B

    move-result p0

    return p0
.end method

.method public isRemoved()Z
    .locals 0

    .line 105
    invoke-virtual {p0}, Lcom/reandroid/dex/debug/DebugElementBlock;->getDebugSequence()Lcom/reandroid/dex/debug/DebugSequence;

    move-result-object p0

    if-nez p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public isValid()Z
    .locals 0

    .line 80
    invoke-virtual {p0}, Lcom/reandroid/dex/debug/DebugElementBlock;->isRemoved()Z

    move-result p0

    xor-int/lit8 p0, p0, 0x1

    return p0
.end method

.method public isVisible()Z
    .locals 0

    .line 83
    invoke-virtual {p0}, Lcom/reandroid/dex/debug/DebugElementBlock;->isValid()Z

    move-result p0

    return p0
.end method

.method public merge(Lcom/reandroid/dex/debug/DebugElementBlock;)V
    .locals 0

    .line 355
    iget-object p0, p0, Lcom/reandroid/dex/debug/DebugElementBlock;->elementType:Lcom/reandroid/arsc/item/ByteItem;

    iget-object p1, p1, Lcom/reandroid/dex/debug/DebugElementBlock;->elementType:Lcom/reandroid/arsc/item/ByteItem;

    invoke-virtual {p1}, Lcom/reandroid/arsc/item/ByteItem;->getByte()B

    move-result p1

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/item/ByteItem;->set(B)V

    return-void
.end method

.method onPreRemove(Lcom/reandroid/dex/debug/DebugSequence;)V
    .locals 0

    .line 270
    invoke-direct {p0, p1}, Lcom/reandroid/dex/debug/DebugElementBlock;->transferLineOffset(Lcom/reandroid/dex/debug/DebugSequence;)V

    return-void
.end method

.method public onReadBytes(Lcom/reandroid/arsc/io/BlockReader;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 312
    invoke-super {p0, p1}, Lcom/reandroid/dex/data/FixedDexContainerWithTool;->nonCheckRead(Lcom/reandroid/arsc/io/BlockReader;)V

    return-void
.end method

.method public removeSelf()V
    .locals 1

    .line 74
    invoke-virtual {p0}, Lcom/reandroid/dex/debug/DebugElementBlock;->getDebugSequence()Lcom/reandroid/dex/debug/DebugSequence;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 76
    invoke-virtual {v0, p0}, Lcom/reandroid/dex/debug/DebugSequence;->remove(Lcom/reandroid/dex/debug/DebugElementBlock;)Z

    :cond_0
    return-void
.end method

.method setAddressDiff(I)V
    .locals 0

    if-eqz p1, :cond_0

    .line 93
    invoke-direct {p0}, Lcom/reandroid/dex/debug/DebugElementBlock;->getOrCreateDebugAdvancePc()Lcom/reandroid/dex/debug/DebugAdvancePc;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 95
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/debug/DebugAdvancePc;->setAddressDiff(I)V

    :cond_0
    return-void
.end method

.method setFlagOffset(I)V
    .locals 3

    .line 216
    invoke-virtual {p0}, Lcom/reandroid/dex/debug/DebugElementBlock;->getFlag()I

    move-result v0

    const/16 v1, 0xa

    if-ge v0, v1, :cond_1

    if-nez p1, :cond_0

    return-void

    .line 221
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Can not set offset for: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/reandroid/dex/debug/DebugElementBlock;->getElementType()Lcom/reandroid/dex/debug/DebugElementType;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1
    if-ltz p1, :cond_2

    const/16 v1, 0xf5

    if-gt p1, v1, :cond_2

    add-int/2addr v0, p1

    .line 227
    iget-object p0, p0, Lcom/reandroid/dex/debug/DebugElementBlock;->elementType:Lcom/reandroid/arsc/item/ByteItem;

    int-to-byte p1, v0

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/item/ByteItem;->set(B)V

    return-void

    .line 224
    :cond_2
    new-instance v0, Lcom/reandroid/dex/base/DexException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Value out of range should be [0 - 245]: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, ", prev = "

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p0}, Lcom/reandroid/dex/debug/DebugElementBlock;->getFlagOffset()I

    move-result p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Lcom/reandroid/dex/base/DexException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method setLineDiff(I)V
    .locals 0

    return-void
.end method

.method setLineNumber(I)V
    .locals 0

    .line 198
    iput p1, p0, Lcom/reandroid/dex/debug/DebugElementBlock;->lineNumber:I

    return-void
.end method

.method public setTargetAddress(I)V
    .locals 1

    .line 122
    :goto_0
    invoke-direct {p0, p1}, Lcom/reandroid/dex/debug/DebugElementBlock;->updateTargetAddress(I)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 123
    invoke-direct {p0}, Lcom/reandroid/dex/debug/DebugElementBlock;->getNext()Lcom/reandroid/dex/debug/DebugElementBlock;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 127
    invoke-virtual {p0}, Lcom/reandroid/dex/debug/DebugElementBlock;->getAddressDiff()I

    move-result v0

    add-int/2addr p1, v0

    goto :goto_0

    :cond_0
    return-void
.end method

.method public setTargetInstruction(Lcom/reandroid/dex/program/Instruction;)V
    .locals 1

    .line 65
    iget-object v0, p0, Lcom/reandroid/dex/debug/DebugElementBlock;->targetIns:Lcom/reandroid/dex/program/Instruction;

    if-eq p1, v0, :cond_0

    .line 66
    iput-object p1, p0, Lcom/reandroid/dex/debug/DebugElementBlock;->targetIns:Lcom/reandroid/dex/program/Instruction;

    if-eqz p1, :cond_0

    .line 68
    invoke-interface {p1, p0}, Lcom/reandroid/dex/program/Instruction;->addReferencingLabel(Ljava/lang/Object;)V

    :cond_0
    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 393
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Type = "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/reandroid/dex/debug/DebugElementBlock;->getElementType()Lcom/reandroid/dex/debug/DebugElementType;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public updateTarget()V
    .locals 0

    return-void
.end method

.method updateValues(Lcom/reandroid/dex/debug/DebugSequence;Lcom/reandroid/dex/debug/DebugElementBlock;)V
    .locals 1

    if-eq p2, p0, :cond_0

    if-eqz p2, :cond_2

    .line 252
    invoke-virtual {p2}, Lcom/reandroid/dex/debug/DebugElementBlock;->getParent()Lcom/reandroid/arsc/base/Block;

    move-result-object p1

    if-nez p1, :cond_1

    :cond_0
    return-void

    .line 261
    :cond_1
    invoke-virtual {p2}, Lcom/reandroid/dex/debug/DebugElementBlock;->getTargetAddress()I

    move-result p1

    .line 262
    invoke-virtual {p2}, Lcom/reandroid/dex/debug/DebugElementBlock;->getLineNumber()I

    move-result p2

    goto :goto_0

    .line 259
    :cond_2
    invoke-virtual {p1}, Lcom/reandroid/dex/debug/DebugSequence;->getLineStart()I

    move-result p2

    const/4 p1, 0x0

    .line 264
    :goto_0
    invoke-virtual {p0}, Lcom/reandroid/dex/debug/DebugElementBlock;->getTargetAddress()I

    move-result v0

    sub-int/2addr v0, p1

    .line 265
    invoke-virtual {p0}, Lcom/reandroid/dex/debug/DebugElementBlock;->getLineNumber()I

    move-result p1

    sub-int/2addr p1, p2

    .line 266
    invoke-virtual {p0, v0}, Lcom/reandroid/dex/debug/DebugElementBlock;->setAddressDiff(I)V

    .line 267
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/debug/DebugElementBlock;->setLineDiff(I)V

    return-void
.end method

.method public usedIds()Ljava/util/Iterator;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/id/IdItem;",
            ">;"
        }
    .end annotation

    .line 352
    invoke-static {}, Lcom/reandroid/utils/collection/EmptyIterator;->of()Lcom/reandroid/utils/collection/EmptyIterator;

    move-result-object p0

    return-object p0
.end method
