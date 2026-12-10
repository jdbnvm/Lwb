.class public Lcom/reandroid/jcommand/utils/SpreadSheet$Cell;
.super Ljava/lang/Object;
.source "SpreadSheet.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/reandroid/jcommand/utils/SpreadSheet;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Cell"
.end annotation


# instance fields
.field private borderLeft:Ljava/lang/String;

.field private borderRight:Ljava/lang/String;

.field private columnWidth:I

.field private horizontalIndent:I

.field private item:Ljava/lang/Object;

.field private splitLines:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/reandroid/jcommand/utils/SpreadSheet$Cell;",
            ">;"
        }
    .end annotation
.end field

.field private verticalIndent:I


# direct methods
.method public constructor <init>()V
    .locals 1

    const/4 v0, 0x0

    .line 419
    invoke-direct {p0, v0}, Lcom/reandroid/jcommand/utils/SpreadSheet$Cell;-><init>(Ljava/lang/Object;)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/Object;)V
    .locals 0

    .line 410
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 411
    iput-object p1, p0, Lcom/reandroid/jcommand/utils/SpreadSheet$Cell;->item:Ljava/lang/Object;

    .line 412
    const-string p1, ""

    iput-object p1, p0, Lcom/reandroid/jcommand/utils/SpreadSheet$Cell;->borderLeft:Ljava/lang/String;

    .line 413
    const-string p1, "  "

    iput-object p1, p0, Lcom/reandroid/jcommand/utils/SpreadSheet$Cell;->borderRight:Ljava/lang/String;

    const/4 p1, 0x0

    .line 414
    iput p1, p0, Lcom/reandroid/jcommand/utils/SpreadSheet$Cell;->horizontalIndent:I

    .line 415
    iput p1, p0, Lcom/reandroid/jcommand/utils/SpreadSheet$Cell;->verticalIndent:I

    return-void
.end method

.method private splitLines()Ljava/util/List;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/reandroid/jcommand/utils/SpreadSheet$Cell;",
            ">;"
        }
    .end annotation

    .line 585
    invoke-virtual {p0}, Lcom/reandroid/jcommand/utils/SpreadSheet$Cell;->getColumnWidth()I

    move-result v0

    .line 586
    invoke-virtual {p0}, Lcom/reandroid/jcommand/utils/SpreadSheet$Cell;->getItemString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/reandroid/jcommand/utils/SpreadSheet;->splitNewLineOrWidth(ILjava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    .line 587
    new-instance v2, Ljava/util/ArrayList;

    array-length v3, v1

    invoke-direct {v2, v3}, Ljava/util/ArrayList;-><init>(I)V

    .line 588
    array-length v3, v1

    const/4 v4, 0x0

    :goto_0
    if-ge v4, v3, :cond_0

    aget-object v5, v1, v4

    .line 589
    invoke-virtual {p0, v0, v5}, Lcom/reandroid/jcommand/utils/SpreadSheet$Cell;->indentHorizontally(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 590
    invoke-virtual {p0, v5}, Lcom/reandroid/jcommand/utils/SpreadSheet$Cell;->copyOf(Ljava/lang/Object;)Lcom/reandroid/jcommand/utils/SpreadSheet$Cell;

    move-result-object v5

    invoke-interface {v2, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_0
    return-object v2
.end method

.method private widthOf(C)I
    .locals 0

    const/16 p0, 0xa

    if-eq p1, p0, :cond_0

    const/16 p0, 0xd

    if-eq p1, p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method


# virtual methods
.method public copyOf(Ljava/lang/Object;)Lcom/reandroid/jcommand/utils/SpreadSheet$Cell;
    .locals 1

    .line 429
    new-instance v0, Lcom/reandroid/jcommand/utils/SpreadSheet$Cell;

    invoke-direct {v0, p1}, Lcom/reandroid/jcommand/utils/SpreadSheet$Cell;-><init>(Ljava/lang/Object;)V

    .line 430
    invoke-virtual {p0}, Lcom/reandroid/jcommand/utils/SpreadSheet$Cell;->getHorizontalIndent()I

    move-result p1

    invoke-virtual {v0, p1}, Lcom/reandroid/jcommand/utils/SpreadSheet$Cell;->setHorizontalIndent(I)V

    .line 431
    invoke-virtual {p0}, Lcom/reandroid/jcommand/utils/SpreadSheet$Cell;->getVerticalIndent()I

    move-result p1

    invoke-virtual {v0, p1}, Lcom/reandroid/jcommand/utils/SpreadSheet$Cell;->setVerticalIndent(I)V

    .line 432
    invoke-virtual {p0}, Lcom/reandroid/jcommand/utils/SpreadSheet$Cell;->getColumnWidth()I

    move-result p1

    invoke-virtual {v0, p1}, Lcom/reandroid/jcommand/utils/SpreadSheet$Cell;->setColumnWidth(I)V

    .line 433
    invoke-virtual {p0}, Lcom/reandroid/jcommand/utils/SpreadSheet$Cell;->getBorderLeft()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/reandroid/jcommand/utils/SpreadSheet$Cell;->setBorderLeft(Ljava/lang/String;)V

    .line 434
    invoke-virtual {p0}, Lcom/reandroid/jcommand/utils/SpreadSheet$Cell;->getBorderRight()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Lcom/reandroid/jcommand/utils/SpreadSheet$Cell;->setBorderRight(Ljava/lang/String;)V

    return-object v0
.end method

.method public getBorderLeft()Ljava/lang/String;
    .locals 0

    .line 442
    iget-object p0, p0, Lcom/reandroid/jcommand/utils/SpreadSheet$Cell;->borderLeft:Ljava/lang/String;

    return-object p0
.end method

.method public getBorderRight()Ljava/lang/String;
    .locals 0

    .line 450
    iget-object p0, p0, Lcom/reandroid/jcommand/utils/SpreadSheet$Cell;->borderRight:Ljava/lang/String;

    return-object p0
.end method

.method public getCellCount()I
    .locals 0

    const/4 p0, 0x1

    return p0
.end method

.method public getColumnWidth()I
    .locals 1

    .line 525
    iget v0, p0, Lcom/reandroid/jcommand/utils/SpreadSheet$Cell;->columnWidth:I

    if-nez v0, :cond_0

    .line 527
    invoke-virtual {p0}, Lcom/reandroid/jcommand/utils/SpreadSheet$Cell;->itemWidth()I

    move-result p0

    return p0

    :cond_0
    return v0
.end method

.method public getHorizontalIndent()I
    .locals 0

    .line 495
    iget p0, p0, Lcom/reandroid/jcommand/utils/SpreadSheet$Cell;->horizontalIndent:I

    return p0
.end method

.method public getItem()Ljava/lang/Object;
    .locals 0

    .line 423
    iget-object p0, p0, Lcom/reandroid/jcommand/utils/SpreadSheet$Cell;->item:Ljava/lang/Object;

    return-object p0
.end method

.method public getItemString()Ljava/lang/String;
    .locals 0

    .line 458
    invoke-virtual {p0}, Lcom/reandroid/jcommand/utils/SpreadSheet$Cell;->getItem()Ljava/lang/Object;

    move-result-object p0

    if-nez p0, :cond_0

    .line 459
    const-string p0, ""

    return-object p0

    :cond_0
    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getPrintWidth()I
    .locals 2

    .line 463
    invoke-virtual {p0}, Lcom/reandroid/jcommand/utils/SpreadSheet$Cell;->getBorderLeft()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    invoke-virtual {p0}, Lcom/reandroid/jcommand/utils/SpreadSheet$Cell;->getColumnWidth()I

    move-result v1

    add-int/2addr v0, v1

    invoke-virtual {p0}, Lcom/reandroid/jcommand/utils/SpreadSheet$Cell;->getBorderRight()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p0

    add-int/2addr v0, p0

    return v0
.end method

.method public getSplitLine(I)Lcom/reandroid/jcommand/utils/SpreadSheet$Cell;
    .locals 0

    .line 540
    invoke-virtual {p0}, Lcom/reandroid/jcommand/utils/SpreadSheet$Cell;->getSplitLines()Ljava/util/List;

    move-result-object p0

    invoke-interface {p0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/reandroid/jcommand/utils/SpreadSheet$Cell;

    return-object p0
.end method

.method public getSplitLines()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/reandroid/jcommand/utils/SpreadSheet$Cell;",
            ">;"
        }
    .end annotation

    .line 576
    iget-object v0, p0, Lcom/reandroid/jcommand/utils/SpreadSheet$Cell;->splitLines:Ljava/util/List;

    if-nez v0, :cond_0

    .line 578
    invoke-direct {p0}, Lcom/reandroid/jcommand/utils/SpreadSheet$Cell;->splitLines()Ljava/util/List;

    move-result-object v0

    .line 579
    iput-object v0, p0, Lcom/reandroid/jcommand/utils/SpreadSheet$Cell;->splitLines:Ljava/util/List;

    :cond_0
    return-object v0
.end method

.method public getSplitLinesSize()I
    .locals 0

    .line 544
    invoke-virtual {p0}, Lcom/reandroid/jcommand/utils/SpreadSheet$Cell;->getSplitLines()Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result p0

    return p0
.end method

.method public getVerticalIndent()I
    .locals 0

    .line 510
    iget p0, p0, Lcom/reandroid/jcommand/utils/SpreadSheet$Cell;->verticalIndent:I

    return p0
.end method

.method indentHorizontally(ILjava/lang/String;)Ljava/lang/String;
    .locals 3

    .line 596
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v0

    sub-int/2addr p1, v0

    if-nez p1, :cond_0

    return-object p2

    .line 601
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/jcommand/utils/SpreadSheet$Cell;->getHorizontalIndent()I

    move-result p0

    const/4 v0, 0x0

    const/4 v1, 0x2

    if-eq p0, v1, :cond_2

    const/4 v1, 0x1

    if-ne p0, v1, :cond_1

    .line 610
    div-int/lit8 p0, p1, 0x2

    sub-int/2addr p1, p0

    move v0, p1

    move p1, p0

    goto :goto_0

    :cond_1
    move v2, v0

    move v0, p1

    move p1, v2

    .line 617
    :cond_2
    :goto_0
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    .line 618
    invoke-static {p0, p1}, Lcom/reandroid/jcommand/utils/SpreadSheet;->fillSpace(Ljava/lang/StringBuilder;I)V

    .line 619
    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 620
    invoke-static {p0, v0}, Lcom/reandroid/jcommand/utils/SpreadSheet;->fillSpace(Ljava/lang/StringBuilder;I)V

    .line 621
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public itemWidth()I
    .locals 1

    .line 466
    invoke-virtual {p0}, Lcom/reandroid/jcommand/utils/SpreadSheet$Cell;->getItemString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/reandroid/jcommand/utils/SpreadSheet$Cell;->widthOf(Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method public setBorderLeft(Ljava/lang/String;)V
    .locals 0

    .line 446
    iput-object p1, p0, Lcom/reandroid/jcommand/utils/SpreadSheet$Cell;->borderLeft:Ljava/lang/String;

    return-void
.end method

.method public setBorderRight(Ljava/lang/String;)V
    .locals 0

    .line 454
    iput-object p1, p0, Lcom/reandroid/jcommand/utils/SpreadSheet$Cell;->borderRight:Ljava/lang/String;

    return-void
.end method

.method public setColumnWidth(I)V
    .locals 1

    .line 533
    iget v0, p0, Lcom/reandroid/jcommand/utils/SpreadSheet$Cell;->columnWidth:I

    if-eq p1, v0, :cond_0

    .line 534
    iput p1, p0, Lcom/reandroid/jcommand/utils/SpreadSheet$Cell;->columnWidth:I

    const/4 p1, 0x0

    .line 535
    iput-object p1, p0, Lcom/reandroid/jcommand/utils/SpreadSheet$Cell;->splitLines:Ljava/util/List;

    :cond_0
    return-void
.end method

.method public setHorizontalIndent(I)V
    .locals 2

    .line 499
    iget v0, p0, Lcom/reandroid/jcommand/utils/SpreadSheet$Cell;->horizontalIndent:I

    if-eq p1, v0, :cond_1

    if-ltz p1, :cond_0

    const/4 v0, 0x2

    if-gt p1, v0, :cond_0

    .line 504
    iput p1, p0, Lcom/reandroid/jcommand/utils/SpreadSheet$Cell;->horizontalIndent:I

    const/4 p1, 0x0

    .line 505
    iput-object p1, p0, Lcom/reandroid/jcommand/utils/SpreadSheet$Cell;->splitLines:Ljava/util/List;

    return-void

    .line 501
    :cond_0
    new-instance p0, Ljava/lang/IllegalArgumentException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Invalid horizontal indent: \'"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "\', should be bn 0~2"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_1
    return-void
.end method

.method public setItem(Ljava/lang/Object;)V
    .locals 0

    .line 426
    iput-object p1, p0, Lcom/reandroid/jcommand/utils/SpreadSheet$Cell;->item:Ljava/lang/Object;

    return-void
.end method

.method public setSplitLinesSize(I)V
    .locals 7

    .line 548
    invoke-virtual {p0}, Lcom/reandroid/jcommand/utils/SpreadSheet$Cell;->getSplitLines()Ljava/util/List;

    move-result-object v0

    .line 549
    invoke-virtual {p0}, Lcom/reandroid/jcommand/utils/SpreadSheet$Cell;->getColumnWidth()I

    move-result v1

    invoke-static {v1}, Lcom/reandroid/jcommand/utils/SpreadSheet;->fillSpace(I)Ljava/lang/String;

    move-result-object v1

    .line 550
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2

    sub-int/2addr p1, v2

    .line 551
    invoke-virtual {p0}, Lcom/reandroid/jcommand/utils/SpreadSheet$Cell;->getVerticalIndent()I

    move-result v2

    const/4 v3, 0x2

    const/4 v4, 0x0

    if-ne v2, v3, :cond_0

    move v2, v4

    goto :goto_0

    :cond_0
    const/4 v3, 0x1

    if-ne v2, v3, :cond_1

    .line 560
    div-int/lit8 v2, p1, 0x2

    sub-int/2addr p1, v2

    move v6, v2

    move v2, p1

    move p1, v6

    goto :goto_0

    :cond_1
    move v2, p1

    move p1, v4

    :goto_0
    move v3, v4

    :goto_1
    if-ge v3, p1, :cond_2

    .line 568
    invoke-virtual {p0, v1}, Lcom/reandroid/jcommand/utils/SpreadSheet$Cell;->copyOf(Ljava/lang/Object;)Lcom/reandroid/jcommand/utils/SpreadSheet$Cell;

    move-result-object v5

    invoke-interface {v0, v4, v5}, Ljava/util/List;->add(ILjava/lang/Object;)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    :cond_2
    :goto_2
    if-ge v4, v2, :cond_3

    .line 571
    invoke-virtual {p0, v1}, Lcom/reandroid/jcommand/utils/SpreadSheet$Cell;->copyOf(Ljava/lang/Object;)Lcom/reandroid/jcommand/utils/SpreadSheet$Cell;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v4, v4, 0x1

    goto :goto_2

    :cond_3
    return-void
.end method

.method public setVerticalIndent(I)V
    .locals 2

    .line 514
    iget v0, p0, Lcom/reandroid/jcommand/utils/SpreadSheet$Cell;->verticalIndent:I

    if-eq p1, v0, :cond_1

    if-ltz p1, :cond_0

    const/4 v0, 0x2

    if-gt p1, v0, :cond_0

    .line 519
    iput p1, p0, Lcom/reandroid/jcommand/utils/SpreadSheet$Cell;->verticalIndent:I

    const/4 p1, 0x0

    .line 520
    iput-object p1, p0, Lcom/reandroid/jcommand/utils/SpreadSheet$Cell;->splitLines:Ljava/util/List;

    return-void

    .line 516
    :cond_0
    new-instance p0, Ljava/lang/IllegalArgumentException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Invalid vertical indent: \'"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "\', should be bn 0~2"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_1
    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 626
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lcom/reandroid/jcommand/utils/SpreadSheet$Cell;->getBorderLeft()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Lcom/reandroid/jcommand/utils/SpreadSheet$Cell;->getItemString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Lcom/reandroid/jcommand/utils/SpreadSheet$Cell;->getBorderRight()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method widthOf(Ljava/lang/String;)I
    .locals 7

    .line 469
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x0

    move v2, v1

    move v3, v2

    move v4, v3

    :goto_0
    if-ge v2, v0, :cond_2

    .line 473
    invoke-virtual {p1, v2}, Ljava/lang/String;->charAt(I)C

    move-result v5

    .line 474
    invoke-direct {p0, v5}, Lcom/reandroid/jcommand/utils/SpreadSheet$Cell;->widthOf(C)I

    move-result v5

    add-int/2addr v3, v5

    .line 475
    invoke-virtual {p1, v2}, Ljava/lang/String;->charAt(I)C

    move-result v5

    const/16 v6, 0xa

    if-ne v5, v6, :cond_1

    if-le v3, v4, :cond_0

    move v4, v3

    :cond_0
    move v3, v1

    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_2
    if-le v3, v4, :cond_3

    return v3

    :cond_3
    return v4
.end method
