.class public Lcom/reandroid/jcommand/utils/SpreadSheet$Row;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Iterable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/reandroid/jcommand/utils/SpreadSheet;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Row"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/lang/Iterable<",
        "Lcom/reandroid/jcommand/utils/SpreadSheet$Cell;",
        ">;"
    }
.end annotation


# instance fields
.field private final cellList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/reandroid/jcommand/utils/SpreadSheet$Cell;",
            ">;"
        }
    .end annotation
.end field

.field private mTab:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/reandroid/jcommand/utils/SpreadSheet$Row;->cellList:Ljava/util/List;

    const-string v0, ""

    iput-object v0, p0, Lcom/reandroid/jcommand/utils/SpreadSheet$Row;->mTab:Ljava/lang/String;

    return-void
.end method

.method private getCell(I)Lcom/reandroid/jcommand/utils/SpreadSheet$Cell;
    .locals 5

    iget-object v0, p0, Lcom/reandroid/jcommand/utils/SpreadSheet$Row;->cellList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    if-ge v2, v0, :cond_3

    iget-object v3, p0, Lcom/reandroid/jcommand/utils/SpreadSheet$Row;->cellList:Ljava/util/List;

    invoke-interface {v3, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/reandroid/jcommand/utils/SpreadSheet$Cell;

    if-ne v2, p1, :cond_1

    instance-of p0, v3, Lcom/reandroid/jcommand/utils/SpreadSheet$MergedCells;

    if-eqz p0, :cond_0

    check-cast v3, Lcom/reandroid/jcommand/utils/SpreadSheet$MergedCells;

    invoke-virtual {v3, v1}, Lcom/reandroid/jcommand/utils/SpreadSheet$MergedCells;->get(I)Lcom/reandroid/jcommand/utils/SpreadSheet$Cell;

    move-result-object p0

    return-object p0

    :cond_0
    return-object v3

    :cond_1
    instance-of v4, v3, Lcom/reandroid/jcommand/utils/SpreadSheet$MergedCells;

    if-eqz v4, :cond_2

    check-cast v3, Lcom/reandroid/jcommand/utils/SpreadSheet$MergedCells;

    add-int v4, p1, v2

    invoke-virtual {v3, v4}, Lcom/reandroid/jcommand/utils/SpreadSheet$MergedCells;->get(I)Lcom/reandroid/jcommand/utils/SpreadSheet$Cell;

    move-result-object v3

    if-eqz v3, :cond_2

    return-object v3

    :cond_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_3
    const/4 p0, 0x0

    return-object p0
.end method

.method private getSplitLinesSize()I
    .locals 2

    invoke-virtual {p0}, Lcom/reandroid/jcommand/utils/SpreadSheet$Row;->iterator()Ljava/util/Iterator;

    move-result-object p0

    const/4 v0, 0x0

    :cond_0
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/reandroid/jcommand/utils/SpreadSheet$Cell;

    invoke-virtual {v1}, Lcom/reandroid/jcommand/utils/SpreadSheet$Cell;->getSplitLinesSize()I

    move-result v1

    if-le v1, v0, :cond_0

    move v0, v1

    goto :goto_0

    :cond_1
    return v0
.end method

.method private setSplitLinesSize(I)V
    .locals 1

    invoke-virtual {p0}, Lcom/reandroid/jcommand/utils/SpreadSheet$Row;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/jcommand/utils/SpreadSheet$Cell;

    invoke-virtual {v0, p1}, Lcom/reandroid/jcommand/utils/SpreadSheet$Cell;->setSplitLinesSize(I)V

    goto :goto_0

    :cond_0
    return-void
.end method


# virtual methods
.method public add(ILcom/reandroid/jcommand/utils/SpreadSheet$Cell;)V
    .locals 0

    iget-object p0, p0, Lcom/reandroid/jcommand/utils/SpreadSheet$Row;->cellList:Ljava/util/List;

    invoke-interface {p0, p1, p2}, Ljava/util/List;->add(ILjava/lang/Object;)V

    return-void
.end method

.method public add(Lcom/reandroid/jcommand/utils/SpreadSheet$Cell;)V
    .locals 0

    iget-object p0, p0, Lcom/reandroid/jcommand/utils/SpreadSheet$Row;->cellList:Ljava/util/List;

    invoke-interface {p0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public asSeparator()Lcom/reandroid/jcommand/utils/SpreadSheet$SeparatorCells;
    .locals 5

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/reandroid/jcommand/utils/SpreadSheet$Row;->get(I)Lcom/reandroid/jcommand/utils/SpreadSheet$Cell;

    move-result-object v1

    instance-of v2, v1, Lcom/reandroid/jcommand/utils/SpreadSheet$SeparatorCells;

    if-eqz v2, :cond_0

    check-cast v1, Lcom/reandroid/jcommand/utils/SpreadSheet$SeparatorCells;

    return-object v1

    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/jcommand/utils/SpreadSheet$Row;->size()I

    move-result v1

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2, v1}, Ljava/util/ArrayList;-><init>(I)V

    move v3, v0

    :goto_0
    if-ge v3, v1, :cond_1

    invoke-virtual {p0, v0}, Lcom/reandroid/jcommand/utils/SpreadSheet$Row;->remove(I)Lcom/reandroid/jcommand/utils/SpreadSheet$Cell;

    move-result-object v4

    invoke-interface {v2, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_1
    new-instance v0, Lcom/reandroid/jcommand/utils/SpreadSheet$SeparatorCells;

    invoke-direct {v0, v2}, Lcom/reandroid/jcommand/utils/SpreadSheet$SeparatorCells;-><init>(Ljava/util/List;)V

    invoke-virtual {p0, v0}, Lcom/reandroid/jcommand/utils/SpreadSheet$Row;->add(Lcom/reandroid/jcommand/utils/SpreadSheet$Cell;)V

    return-object v0
.end method

.method public ensureSize(I)V
    .locals 3

    invoke-virtual {p0}, Lcom/reandroid/jcommand/utils/SpreadSheet$Row;->getColumnCount()I

    move-result v0

    sub-int/2addr p1, v0

    if-lez p1, :cond_1

    invoke-virtual {p0}, Lcom/reandroid/jcommand/utils/SpreadSheet$Row;->getLast()Lcom/reandroid/jcommand/utils/SpreadSheet$Cell;

    move-result-object v0

    instance-of v1, v0, Lcom/reandroid/jcommand/utils/SpreadSheet$MergedCells;

    if-eqz v1, :cond_0

    check-cast v0, Lcom/reandroid/jcommand/utils/SpreadSheet$MergedCells;

    invoke-virtual {v0, p1}, Lcom/reandroid/jcommand/utils/SpreadSheet$MergedCells;->addEmptyCells(I)V

    return-void

    :cond_0
    const/4 v0, 0x0

    :goto_0
    if-ge v0, p1, :cond_1

    new-instance v1, Lcom/reandroid/jcommand/utils/SpreadSheet$Cell;

    const-string v2, ""

    invoke-direct {v1, v2}, Lcom/reandroid/jcommand/utils/SpreadSheet$Cell;-><init>(Ljava/lang/Object;)V

    invoke-virtual {p0, v1}, Lcom/reandroid/jcommand/utils/SpreadSheet$Row;->add(Lcom/reandroid/jcommand/utils/SpreadSheet$Cell;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method public get(I)Lcom/reandroid/jcommand/utils/SpreadSheet$Cell;
    .locals 1

    if-ltz p1, :cond_0

    iget-object v0, p0, Lcom/reandroid/jcommand/utils/SpreadSheet$Row;->cellList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-ge p1, v0, :cond_0

    iget-object p0, p0, Lcom/reandroid/jcommand/utils/SpreadSheet$Row;->cellList:Ljava/util/List;

    invoke-interface {p0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/reandroid/jcommand/utils/SpreadSheet$Cell;

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public getColumnCount()I
    .locals 2

    invoke-virtual {p0}, Lcom/reandroid/jcommand/utils/SpreadSheet$Row;->iterator()Ljava/util/Iterator;

    move-result-object p0

    const/4 v0, 0x0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/reandroid/jcommand/utils/SpreadSheet$Cell;

    invoke-virtual {v1}, Lcom/reandroid/jcommand/utils/SpreadSheet$Cell;->getCellCount()I

    move-result v1

    add-int/2addr v0, v1

    goto :goto_0

    :cond_0
    return v0
.end method

.method public getColumnPrintWidth(I)I
    .locals 0

    invoke-direct {p0, p1}, Lcom/reandroid/jcommand/utils/SpreadSheet$Row;->getCell(I)Lcom/reandroid/jcommand/utils/SpreadSheet$Cell;

    move-result-object p0

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Lcom/reandroid/jcommand/utils/SpreadSheet$Cell;->getPrintWidth()I

    move-result p0

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public getLast()Lcom/reandroid/jcommand/utils/SpreadSheet$Cell;
    .locals 1

    invoke-virtual {p0}, Lcom/reandroid/jcommand/utils/SpreadSheet$Row;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    invoke-virtual {p0, v0}, Lcom/reandroid/jcommand/utils/SpreadSheet$Row;->get(I)Lcom/reandroid/jcommand/utils/SpreadSheet$Cell;

    move-result-object p0

    return-object p0
.end method

.method public getMergedCellsWidth()I
    .locals 2

    invoke-virtual {p0}, Lcom/reandroid/jcommand/utils/SpreadSheet$Row;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/jcommand/utils/SpreadSheet$Cell;

    instance-of v1, v0, Lcom/reandroid/jcommand/utils/SpreadSheet$MergedCells;

    if-eqz v1, :cond_0

    check-cast v0, Lcom/reandroid/jcommand/utils/SpreadSheet$MergedCells;

    invoke-virtual {v0}, Lcom/reandroid/jcommand/utils/SpreadSheet$MergedCells;->getFirst()Lcom/reandroid/jcommand/utils/SpreadSheet$Cell;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/reandroid/jcommand/utils/SpreadSheet$Cell;->itemWidth()I

    move-result p0

    return p0

    :cond_1
    const/4 p0, 0x0

    return p0
.end method

.method public getPrintWidth()I
    .locals 2

    invoke-virtual {p0}, Lcom/reandroid/jcommand/utils/SpreadSheet$Row;->getTab()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    invoke-virtual {p0}, Lcom/reandroid/jcommand/utils/SpreadSheet$Row;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/reandroid/jcommand/utils/SpreadSheet$Cell;

    invoke-virtual {v1}, Lcom/reandroid/jcommand/utils/SpreadSheet$Cell;->getPrintWidth()I

    move-result v1

    add-int/2addr v0, v1

    goto :goto_0

    :cond_0
    return v0
.end method

.method public getSplitLines()Ljava/util/List;
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/reandroid/jcommand/utils/SpreadSheet$Row;",
            ">;"
        }
    .end annotation

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-direct {p0}, Lcom/reandroid/jcommand/utils/SpreadSheet$Row;->getSplitLinesSize()I

    move-result v1

    invoke-direct {p0, v1}, Lcom/reandroid/jcommand/utils/SpreadSheet$Row;->setSplitLinesSize(I)V

    invoke-virtual {p0}, Lcom/reandroid/jcommand/utils/SpreadSheet$Row;->size()I

    move-result v2

    const/4 v3, 0x0

    move v4, v3

    :goto_0
    if-ge v4, v1, :cond_1

    new-instance v5, Lcom/reandroid/jcommand/utils/SpreadSheet$Row;

    invoke-direct {v5}, Lcom/reandroid/jcommand/utils/SpreadSheet$Row;-><init>()V

    move v6, v3

    :goto_1
    if-ge v6, v2, :cond_0

    invoke-virtual {p0, v6}, Lcom/reandroid/jcommand/utils/SpreadSheet$Row;->get(I)Lcom/reandroid/jcommand/utils/SpreadSheet$Cell;

    move-result-object v7

    invoke-virtual {v7, v4}, Lcom/reandroid/jcommand/utils/SpreadSheet$Cell;->getSplitLine(I)Lcom/reandroid/jcommand/utils/SpreadSheet$Cell;

    move-result-object v7

    invoke-virtual {v5, v7}, Lcom/reandroid/jcommand/utils/SpreadSheet$Row;->add(Lcom/reandroid/jcommand/utils/SpreadSheet$Cell;)V

    add-int/lit8 v6, v6, 0x1

    goto :goto_1

    :cond_0
    invoke-interface {v0, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_1
    return-object v0
.end method

.method public getTab()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/reandroid/jcommand/utils/SpreadSheet$Row;->mTab:Ljava/lang/String;

    return-object p0
.end method

.method public itemWidth(I)I
    .locals 0

    invoke-virtual {p0, p1}, Lcom/reandroid/jcommand/utils/SpreadSheet$Row;->get(I)Lcom/reandroid/jcommand/utils/SpreadSheet$Cell;

    move-result-object p0

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/jcommand/utils/SpreadSheet$Cell;->itemWidth()I

    move-result p0

    return p0
.end method

.method public iterator()Ljava/util/Iterator;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/jcommand/utils/SpreadSheet$Cell;",
            ">;"
        }
    .end annotation

    iget-object p0, p0, Lcom/reandroid/jcommand/utils/SpreadSheet$Row;->cellList:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public merge(II)Lcom/reandroid/jcommand/utils/SpreadSheet$MergedCells;
    .locals 3

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0, p2}, Ljava/util/ArrayList;-><init>(I)V

    const/4 v1, 0x0

    :goto_0
    if-ge v1, p2, :cond_0

    invoke-virtual {p0, p1}, Lcom/reandroid/jcommand/utils/SpreadSheet$Row;->remove(I)Lcom/reandroid/jcommand/utils/SpreadSheet$Cell;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    new-instance p2, Lcom/reandroid/jcommand/utils/SpreadSheet$MergedCells;

    invoke-direct {p2, v0}, Lcom/reandroid/jcommand/utils/SpreadSheet$MergedCells;-><init>(Ljava/util/List;)V

    invoke-virtual {p0, p1, p2}, Lcom/reandroid/jcommand/utils/SpreadSheet$Row;->add(ILcom/reandroid/jcommand/utils/SpreadSheet$Cell;)V

    return-object p2
.end method

.method public remove(I)Lcom/reandroid/jcommand/utils/SpreadSheet$Cell;
    .locals 1

    if-ltz p1, :cond_0

    iget-object v0, p0, Lcom/reandroid/jcommand/utils/SpreadSheet$Row;->cellList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-ge p1, v0, :cond_0

    iget-object p0, p0, Lcom/reandroid/jcommand/utils/SpreadSheet$Row;->cellList:Ljava/util/List;

    invoke-interface {p0, p1}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/reandroid/jcommand/utils/SpreadSheet$Cell;

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public setBorderLeft(ILjava/lang/String;)V
    .locals 0

    invoke-virtual {p0, p1}, Lcom/reandroid/jcommand/utils/SpreadSheet$Row;->get(I)Lcom/reandroid/jcommand/utils/SpreadSheet$Cell;

    move-result-object p0

    if-eqz p0, :cond_0

    invoke-virtual {p0, p2}, Lcom/reandroid/jcommand/utils/SpreadSheet$Cell;->setBorderLeft(Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public setBorderRight(ILjava/lang/String;)V
    .locals 0

    invoke-virtual {p0, p1}, Lcom/reandroid/jcommand/utils/SpreadSheet$Row;->get(I)Lcom/reandroid/jcommand/utils/SpreadSheet$Cell;

    move-result-object p0

    if-eqz p0, :cond_0

    invoke-virtual {p0, p2}, Lcom/reandroid/jcommand/utils/SpreadSheet$Cell;->setBorderRight(Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public setColumnWidth(II)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/reandroid/jcommand/utils/SpreadSheet$Row;->getCell(I)Lcom/reandroid/jcommand/utils/SpreadSheet$Cell;

    move-result-object p0

    if-eqz p0, :cond_0

    invoke-virtual {p0, p2}, Lcom/reandroid/jcommand/utils/SpreadSheet$Cell;->setColumnWidth(I)V

    :cond_0
    return-void
.end method

.method public setIndent(II)V
    .locals 0

    invoke-virtual {p0, p1}, Lcom/reandroid/jcommand/utils/SpreadSheet$Row;->get(I)Lcom/reandroid/jcommand/utils/SpreadSheet$Cell;

    move-result-object p0

    if-eqz p0, :cond_0

    invoke-virtual {p0, p2}, Lcom/reandroid/jcommand/utils/SpreadSheet$Cell;->setHorizontalIndent(I)V

    :cond_0
    return-void
.end method

.method public setTab(Ljava/lang/String;)V
    .locals 0

    if-nez p1, :cond_0

    const-string p1, ""

    :cond_0
    iput-object p1, p0, Lcom/reandroid/jcommand/utils/SpreadSheet$Row;->mTab:Ljava/lang/String;

    return-void
.end method

.method public size()I
    .locals 0

    iget-object p0, p0, Lcom/reandroid/jcommand/utils/SpreadSheet$Row;->cellList:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result p0

    return p0
.end method

.method public toString()Ljava/lang/String;
    .locals 4

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lcom/reandroid/jcommand/utils/SpreadSheet$Row;->getTab()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lcom/reandroid/jcommand/utils/SpreadSheet$Row;->size()I

    move-result v1

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_0

    invoke-virtual {p0, v2}, Lcom/reandroid/jcommand/utils/SpreadSheet$Row;->get(I)Lcom/reandroid/jcommand/utils/SpreadSheet$Cell;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
