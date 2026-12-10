.class Lcom/reandroid/dex/data/CodeItem$Header;
.super Lcom/reandroid/dex/common/SectionItem;
.source "CodeItem.java"

# interfaces
.implements Lcom/reandroid/arsc/base/BlockRefresh;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/reandroid/dex/data/CodeItem;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "Header"
.end annotation


# instance fields
.field private final codeItem:Lcom/reandroid/dex/data/CodeItem;

.field final debugInfoOffset:Lcom/reandroid/dex/reference/DataItemIndirectReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/reference/DataItemIndirectReference<",
            "Lcom/reandroid/dex/data/DebugInfo;",
            ">;"
        }
    .end annotation
.end field

.field final instructionCodeUnits:Lcom/reandroid/arsc/item/IntegerReference;

.field final outs:Lcom/reandroid/arsc/item/IntegerReference;

.field final parameterRegisters:Lcom/reandroid/arsc/item/IntegerReference;

.field final registersCount:Lcom/reandroid/arsc/item/IntegerReference;

.field final tryBlockCount:Lcom/reandroid/arsc/item/IntegerReference;


# direct methods
.method public constructor <init>(Lcom/reandroid/dex/data/CodeItem;)V
    .locals 3

    const/16 v0, 0x10

    .line 402
    invoke-direct {p0, v0}, Lcom/reandroid/dex/common/SectionItem;-><init>(I)V

    .line 403
    iput-object p1, p0, Lcom/reandroid/dex/data/CodeItem$Header;->codeItem:Lcom/reandroid/dex/data/CodeItem;

    .line 405
    new-instance p1, Lcom/reandroid/dex/base/IndirectShort;

    const/4 v0, 0x0

    invoke-direct {p1, p0, v0}, Lcom/reandroid/dex/base/IndirectShort;-><init>(Lcom/reandroid/arsc/item/BlockItem;I)V

    iput-object p1, p0, Lcom/reandroid/dex/data/CodeItem$Header;->registersCount:Lcom/reandroid/arsc/item/IntegerReference;

    .line 406
    new-instance p1, Lcom/reandroid/dex/base/IndirectShort;

    const/4 v0, 0x2

    invoke-direct {p1, p0, v0}, Lcom/reandroid/dex/base/IndirectShort;-><init>(Lcom/reandroid/arsc/item/BlockItem;I)V

    iput-object p1, p0, Lcom/reandroid/dex/data/CodeItem$Header;->parameterRegisters:Lcom/reandroid/arsc/item/IntegerReference;

    .line 407
    new-instance p1, Lcom/reandroid/dex/base/IndirectShort;

    const/4 v0, 0x4

    invoke-direct {p1, p0, v0}, Lcom/reandroid/dex/base/IndirectShort;-><init>(Lcom/reandroid/arsc/item/BlockItem;I)V

    iput-object p1, p0, Lcom/reandroid/dex/data/CodeItem$Header;->outs:Lcom/reandroid/arsc/item/IntegerReference;

    .line 408
    new-instance p1, Lcom/reandroid/dex/base/IndirectShort;

    const/4 v0, 0x6

    invoke-direct {p1, p0, v0}, Lcom/reandroid/dex/base/IndirectShort;-><init>(Lcom/reandroid/arsc/item/BlockItem;I)V

    iput-object p1, p0, Lcom/reandroid/dex/data/CodeItem$Header;->tryBlockCount:Lcom/reandroid/arsc/item/IntegerReference;

    .line 409
    new-instance p1, Lcom/reandroid/dex/reference/DataItemIndirectReference;

    sget-object v0, Lcom/reandroid/dex/sections/SectionType;->DEBUG_INFO:Lcom/reandroid/dex/sections/SectionType;

    const/16 v1, 0x8

    sget v2, Lcom/reandroid/dex/base/UsageMarker;->USAGE_DEBUG:I

    invoke-direct {p1, v0, p0, v1, v2}, Lcom/reandroid/dex/reference/DataItemIndirectReference;-><init>(Lcom/reandroid/dex/sections/SectionType;Lcom/reandroid/dex/common/SectionItem;II)V

    iput-object p1, p0, Lcom/reandroid/dex/data/CodeItem$Header;->debugInfoOffset:Lcom/reandroid/dex/reference/DataItemIndirectReference;

    .line 410
    new-instance p1, Lcom/reandroid/arsc/item/IndirectInteger;

    const/16 v0, 0xc

    invoke-direct {p1, p0, v0}, Lcom/reandroid/arsc/item/IndirectInteger;-><init>(Lcom/reandroid/arsc/item/BlockItem;I)V

    iput-object p1, p0, Lcom/reandroid/dex/data/CodeItem$Header;->instructionCodeUnits:Lcom/reandroid/arsc/item/IntegerReference;

    return-void
.end method


# virtual methods
.method public editInternal(Lcom/reandroid/arsc/base/Block;)V
    .locals 0

    .line 438
    iget-object p0, p0, Lcom/reandroid/dex/data/CodeItem$Header;->debugInfoOffset:Lcom/reandroid/dex/reference/DataItemIndirectReference;

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/reference/DataItemIndirectReference;->editInternal(Lcom/reandroid/arsc/base/Block;)V

    return-void
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    const/4 v1, 0x0

    if-eqz p1, :cond_1

    .line 459
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    if-ne v2, v3, :cond_1

    .line 462
    check-cast p1, Lcom/reandroid/dex/data/CodeItem$Header;

    .line 463
    iget-object v2, p0, Lcom/reandroid/dex/data/CodeItem$Header;->registersCount:Lcom/reandroid/arsc/item/IntegerReference;

    invoke-interface {v2}, Lcom/reandroid/arsc/item/IntegerReference;->get()I

    move-result v2

    iget-object v3, p1, Lcom/reandroid/dex/data/CodeItem$Header;->registersCount:Lcom/reandroid/arsc/item/IntegerReference;

    invoke-interface {v3}, Lcom/reandroid/arsc/item/IntegerReference;->get()I

    move-result v3

    if-ne v2, v3, :cond_1

    iget-object v2, p0, Lcom/reandroid/dex/data/CodeItem$Header;->parameterRegisters:Lcom/reandroid/arsc/item/IntegerReference;

    .line 464
    invoke-interface {v2}, Lcom/reandroid/arsc/item/IntegerReference;->get()I

    move-result v2

    iget-object v3, p1, Lcom/reandroid/dex/data/CodeItem$Header;->parameterRegisters:Lcom/reandroid/arsc/item/IntegerReference;

    invoke-interface {v3}, Lcom/reandroid/arsc/item/IntegerReference;->get()I

    move-result v3

    if-ne v2, v3, :cond_1

    iget-object v2, p0, Lcom/reandroid/dex/data/CodeItem$Header;->outs:Lcom/reandroid/arsc/item/IntegerReference;

    .line 465
    invoke-interface {v2}, Lcom/reandroid/arsc/item/IntegerReference;->get()I

    move-result v2

    iget-object v3, p1, Lcom/reandroid/dex/data/CodeItem$Header;->outs:Lcom/reandroid/arsc/item/IntegerReference;

    invoke-interface {v3}, Lcom/reandroid/arsc/item/IntegerReference;->get()I

    move-result v3

    if-ne v2, v3, :cond_1

    iget-object v2, p0, Lcom/reandroid/dex/data/CodeItem$Header;->tryBlockCount:Lcom/reandroid/arsc/item/IntegerReference;

    .line 466
    invoke-interface {v2}, Lcom/reandroid/arsc/item/IntegerReference;->get()I

    move-result v2

    iget-object v3, p1, Lcom/reandroid/dex/data/CodeItem$Header;->tryBlockCount:Lcom/reandroid/arsc/item/IntegerReference;

    invoke-interface {v3}, Lcom/reandroid/arsc/item/IntegerReference;->get()I

    move-result v3

    if-ne v2, v3, :cond_1

    iget-object v2, p0, Lcom/reandroid/dex/data/CodeItem$Header;->instructionCodeUnits:Lcom/reandroid/arsc/item/IntegerReference;

    .line 467
    invoke-interface {v2}, Lcom/reandroid/arsc/item/IntegerReference;->get()I

    move-result v2

    iget-object v3, p1, Lcom/reandroid/dex/data/CodeItem$Header;->instructionCodeUnits:Lcom/reandroid/arsc/item/IntegerReference;

    invoke-interface {v3}, Lcom/reandroid/arsc/item/IntegerReference;->get()I

    move-result v3

    if-ne v2, v3, :cond_1

    iget-object p0, p0, Lcom/reandroid/dex/data/CodeItem$Header;->debugInfoOffset:Lcom/reandroid/dex/reference/DataItemIndirectReference;

    .line 468
    invoke-virtual {p0}, Lcom/reandroid/dex/reference/DataItemIndirectReference;->getItem()Lcom/reandroid/dex/data/DataItem;

    move-result-object p0

    iget-object p1, p1, Lcom/reandroid/dex/data/CodeItem$Header;->debugInfoOffset:Lcom/reandroid/dex/reference/DataItemIndirectReference;

    invoke-virtual {p1}, Lcom/reandroid/dex/reference/DataItemIndirectReference;->getItem()Lcom/reandroid/dex/data/DataItem;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/reandroid/utils/ObjectsUtil;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    return v0

    :cond_1
    return v1
.end method

.method public hashCode()I
    .locals 3

    .line 474
    iget-object v0, p0, Lcom/reandroid/dex/data/CodeItem$Header;->registersCount:Lcom/reandroid/arsc/item/IntegerReference;

    invoke-interface {v0}, Lcom/reandroid/arsc/item/IntegerReference;->get()I

    move-result v0

    const/16 v1, 0x1f

    add-int/2addr v0, v1

    mul-int/2addr v0, v1

    .line 475
    iget-object v2, p0, Lcom/reandroid/dex/data/CodeItem$Header;->parameterRegisters:Lcom/reandroid/arsc/item/IntegerReference;

    invoke-interface {v2}, Lcom/reandroid/arsc/item/IntegerReference;->get()I

    move-result v2

    add-int/2addr v0, v2

    mul-int/2addr v0, v1

    .line 476
    iget-object v2, p0, Lcom/reandroid/dex/data/CodeItem$Header;->outs:Lcom/reandroid/arsc/item/IntegerReference;

    invoke-interface {v2}, Lcom/reandroid/arsc/item/IntegerReference;->get()I

    move-result v2

    add-int/2addr v0, v2

    mul-int/2addr v0, v1

    .line 477
    iget-object v2, p0, Lcom/reandroid/dex/data/CodeItem$Header;->tryBlockCount:Lcom/reandroid/arsc/item/IntegerReference;

    invoke-interface {v2}, Lcom/reandroid/arsc/item/IntegerReference;->get()I

    move-result v2

    add-int/2addr v0, v2

    mul-int/2addr v0, v1

    .line 478
    iget-object v2, p0, Lcom/reandroid/dex/data/CodeItem$Header;->instructionCodeUnits:Lcom/reandroid/arsc/item/IntegerReference;

    invoke-interface {v2}, Lcom/reandroid/arsc/item/IntegerReference;->get()I

    move-result v2

    add-int/2addr v0, v2

    mul-int/2addr v0, v1

    .line 480
    iget-object p0, p0, Lcom/reandroid/dex/data/CodeItem$Header;->debugInfoOffset:Lcom/reandroid/dex/reference/DataItemIndirectReference;

    invoke-virtual {p0}, Lcom/reandroid/dex/reference/DataItemIndirectReference;->getItem()Lcom/reandroid/dex/data/DataItem;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/data/DebugInfo;

    if-eqz p0, :cond_0

    .line 482
    invoke-virtual {p0}, Lcom/reandroid/dex/data/DebugInfo;->hashCode()I

    move-result p0

    add-int/2addr v0, p0

    :cond_0
    return v0
.end method

.method public merge(Lcom/reandroid/dex/data/CodeItem$Header;)V
    .locals 2

    .line 442
    iget-object v0, p0, Lcom/reandroid/dex/data/CodeItem$Header;->registersCount:Lcom/reandroid/arsc/item/IntegerReference;

    iget-object v1, p1, Lcom/reandroid/dex/data/CodeItem$Header;->registersCount:Lcom/reandroid/arsc/item/IntegerReference;

    invoke-interface {v1}, Lcom/reandroid/arsc/item/IntegerReference;->get()I

    move-result v1

    invoke-interface {v0, v1}, Lcom/reandroid/arsc/item/IntegerReference;->set(I)V

    .line 443
    iget-object v0, p0, Lcom/reandroid/dex/data/CodeItem$Header;->parameterRegisters:Lcom/reandroid/arsc/item/IntegerReference;

    iget-object v1, p1, Lcom/reandroid/dex/data/CodeItem$Header;->parameterRegisters:Lcom/reandroid/arsc/item/IntegerReference;

    invoke-interface {v1}, Lcom/reandroid/arsc/item/IntegerReference;->get()I

    move-result v1

    invoke-interface {v0, v1}, Lcom/reandroid/arsc/item/IntegerReference;->set(I)V

    .line 444
    iget-object v0, p0, Lcom/reandroid/dex/data/CodeItem$Header;->outs:Lcom/reandroid/arsc/item/IntegerReference;

    iget-object v1, p1, Lcom/reandroid/dex/data/CodeItem$Header;->outs:Lcom/reandroid/arsc/item/IntegerReference;

    invoke-interface {v1}, Lcom/reandroid/arsc/item/IntegerReference;->get()I

    move-result v1

    invoke-interface {v0, v1}, Lcom/reandroid/arsc/item/IntegerReference;->set(I)V

    .line 445
    iget-object v0, p0, Lcom/reandroid/dex/data/CodeItem$Header;->tryBlockCount:Lcom/reandroid/arsc/item/IntegerReference;

    iget-object v1, p1, Lcom/reandroid/dex/data/CodeItem$Header;->tryBlockCount:Lcom/reandroid/arsc/item/IntegerReference;

    invoke-interface {v1}, Lcom/reandroid/arsc/item/IntegerReference;->get()I

    move-result v1

    invoke-interface {v0, v1}, Lcom/reandroid/arsc/item/IntegerReference;->set(I)V

    .line 446
    iget-object v0, p1, Lcom/reandroid/dex/data/CodeItem$Header;->debugInfoOffset:Lcom/reandroid/dex/reference/DataItemIndirectReference;

    invoke-virtual {v0}, Lcom/reandroid/dex/reference/DataItemIndirectReference;->getItem()Lcom/reandroid/dex/data/DataItem;

    move-result-object v0

    check-cast v0, Lcom/reandroid/dex/data/DebugInfo;

    if-eqz v0, :cond_0

    .line 448
    iget-object v1, p0, Lcom/reandroid/dex/data/CodeItem$Header;->debugInfoOffset:Lcom/reandroid/dex/reference/DataItemIndirectReference;

    invoke-virtual {v0}, Lcom/reandroid/dex/data/DebugInfo;->getKey()Lcom/reandroid/dex/key/DataKey;

    move-result-object v0

    invoke-virtual {v1, v0}, Lcom/reandroid/dex/reference/DataItemIndirectReference;->setKey(Lcom/reandroid/dex/key/Key;)V

    .line 449
    iget-object v0, p0, Lcom/reandroid/dex/data/CodeItem$Header;->debugInfoOffset:Lcom/reandroid/dex/reference/DataItemIndirectReference;

    iget-object v1, p0, Lcom/reandroid/dex/data/CodeItem$Header;->codeItem:Lcom/reandroid/dex/data/CodeItem;

    invoke-virtual {v0, v1}, Lcom/reandroid/dex/reference/DataItemIndirectReference;->addUniqueUser(Lcom/reandroid/arsc/base/Block;)V

    .line 451
    :cond_0
    iget-object p0, p0, Lcom/reandroid/dex/data/CodeItem$Header;->instructionCodeUnits:Lcom/reandroid/arsc/item/IntegerReference;

    iget-object p1, p1, Lcom/reandroid/dex/data/CodeItem$Header;->instructionCodeUnits:Lcom/reandroid/arsc/item/IntegerReference;

    invoke-interface {p1}, Lcom/reandroid/arsc/item/IntegerReference;->get()I

    move-result p1

    invoke-interface {p0, p1}, Lcom/reandroid/arsc/item/IntegerReference;->set(I)V

    return-void
.end method

.method public onReadBytes(Lcom/reandroid/arsc/io/BlockReader;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 424
    invoke-super {p0, p1}, Lcom/reandroid/dex/common/SectionItem;->onReadBytes(Lcom/reandroid/arsc/io/BlockReader;)V

    .line 425
    iget-object p1, p0, Lcom/reandroid/dex/data/CodeItem$Header;->debugInfoOffset:Lcom/reandroid/dex/reference/DataItemIndirectReference;

    invoke-virtual {p1}, Lcom/reandroid/dex/reference/DataItemIndirectReference;->pullItem()V

    .line 426
    iget-object p1, p0, Lcom/reandroid/dex/data/CodeItem$Header;->debugInfoOffset:Lcom/reandroid/dex/reference/DataItemIndirectReference;

    iget-object v0, p0, Lcom/reandroid/dex/data/CodeItem$Header;->codeItem:Lcom/reandroid/dex/data/CodeItem;

    invoke-virtual {p1, v0}, Lcom/reandroid/dex/reference/DataItemIndirectReference;->addUniqueUser(Lcom/reandroid/arsc/base/Block;)V

    .line 427
    iget-object p1, p0, Lcom/reandroid/dex/data/CodeItem$Header;->tryBlockCount:Lcom/reandroid/arsc/item/IntegerReference;

    invoke-interface {p1}, Lcom/reandroid/arsc/item/IntegerReference;->get()I

    move-result p1

    if-eqz p1, :cond_0

    .line 428
    iget-object p0, p0, Lcom/reandroid/dex/data/CodeItem$Header;->codeItem:Lcom/reandroid/dex/data/CodeItem;

    invoke-virtual {p0}, Lcom/reandroid/dex/data/CodeItem;->initTryBlock()V

    :cond_0
    return-void
.end method

.method public onRemove()V
    .locals 1

    .line 433
    iget-object p0, p0, Lcom/reandroid/dex/data/CodeItem$Header;->debugInfoOffset:Lcom/reandroid/dex/reference/DataItemIndirectReference;

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/reference/DataItemIndirectReference;->setItem(Lcom/reandroid/dex/data/DataItem;)V

    return-void
.end method

.method public refresh()V
    .locals 2

    .line 416
    iget-object v0, p0, Lcom/reandroid/dex/data/CodeItem$Header;->debugInfoOffset:Lcom/reandroid/dex/reference/DataItemIndirectReference;

    iget-object v1, p0, Lcom/reandroid/dex/data/CodeItem$Header;->codeItem:Lcom/reandroid/dex/data/CodeItem;

    invoke-virtual {v0, v1}, Lcom/reandroid/dex/reference/DataItemIndirectReference;->addUniqueUser(Lcom/reandroid/arsc/base/Block;)V

    .line 417
    iget-object v0, p0, Lcom/reandroid/dex/data/CodeItem$Header;->debugInfoOffset:Lcom/reandroid/dex/reference/DataItemIndirectReference;

    invoke-virtual {v0}, Lcom/reandroid/dex/reference/DataItemIndirectReference;->refresh()V

    .line 418
    iget-object v0, p0, Lcom/reandroid/dex/data/CodeItem$Header;->codeItem:Lcom/reandroid/dex/data/CodeItem;

    invoke-virtual {v0}, Lcom/reandroid/dex/data/CodeItem;->getTryBlock()Lcom/reandroid/dex/ins/TryBlock;

    move-result-object v0

    if-nez v0, :cond_0

    .line 419
    iget-object p0, p0, Lcom/reandroid/dex/data/CodeItem$Header;->tryBlockCount:Lcom/reandroid/arsc/item/IntegerReference;

    const/4 v0, 0x0

    invoke-interface {p0, v0}, Lcom/reandroid/arsc/item/IntegerReference;->set(I)V

    :cond_0
    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 489
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "registers="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/reandroid/dex/data/CodeItem$Header;->registersCount:Lcom/reandroid/arsc/item/IntegerReference;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", parameters="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/reandroid/dex/data/CodeItem$Header;->parameterRegisters:Lcom/reandroid/arsc/item/IntegerReference;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", outs="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/reandroid/dex/data/CodeItem$Header;->outs:Lcom/reandroid/arsc/item/IntegerReference;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", tries="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/reandroid/dex/data/CodeItem$Header;->tryBlockCount:Lcom/reandroid/arsc/item/IntegerReference;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", debugInfo="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/reandroid/dex/data/CodeItem$Header;->debugInfoOffset:Lcom/reandroid/dex/reference/DataItemIndirectReference;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", codeUnits="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object p0, p0, Lcom/reandroid/dex/data/CodeItem$Header;->instructionCodeUnits:Lcom/reandroid/arsc/item/IntegerReference;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
