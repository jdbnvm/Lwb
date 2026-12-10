.class public Lcom/reandroid/jcommand/utils/TwoColumnTable;
.super Ljava/lang/Object;


# instance fields
.field private drawBorder:Z

.field private mColumnSeparator:Ljava/lang/String;

.field private final mSpreadSheet:Lcom/reandroid/jcommand/utils/SpreadSheet;

.field private maxWidth:I

.field private tab2:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Lcom/reandroid/jcommand/utils/SpreadSheet;

    invoke-direct {v0}, Lcom/reandroid/jcommand/utils/SpreadSheet;-><init>()V

    iput-object v0, p0, Lcom/reandroid/jcommand/utils/TwoColumnTable;->mSpreadSheet:Lcom/reandroid/jcommand/utils/SpreadSheet;

    const-string v0, "  "

    iput-object v0, p0, Lcom/reandroid/jcommand/utils/TwoColumnTable;->tab2:Ljava/lang/String;

    const-string v0, "   "

    iput-object v0, p0, Lcom/reandroid/jcommand/utils/TwoColumnTable;->mColumnSeparator:Ljava/lang/String;

    const/16 v0, 0x50

    iput v0, p0, Lcom/reandroid/jcommand/utils/TwoColumnTable;->maxWidth:I

    return-void
.end method


# virtual methods
.method public addLine()V
    .locals 4

    invoke-virtual {p0}, Lcom/reandroid/jcommand/utils/TwoColumnTable;->hasSeparatorRow()Z

    move-result v0

    if-nez v0, :cond_3

    iget-boolean v0, p0, Lcom/reandroid/jcommand/utils/TwoColumnTable;->drawBorder:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/reandroid/jcommand/utils/TwoColumnTable;->mSpreadSheet:Lcom/reandroid/jcommand/utils/SpreadSheet;

    invoke-virtual {v0}, Lcom/reandroid/jcommand/utils/SpreadSheet;->size()I

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    move v0, v1

    :goto_0
    const-string v2, ""

    invoke-virtual {p0, v2, v2}, Lcom/reandroid/jcommand/utils/TwoColumnTable;->addRow(Ljava/lang/Object;Ljava/lang/Object;)Lcom/reandroid/jcommand/utils/SpreadSheet$Row;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/jcommand/utils/SpreadSheet$Row;->asSeparator()Lcom/reandroid/jcommand/utils/SpreadSheet$SeparatorCells;

    move-result-object p0

    const-string v2, " "

    if-eqz v0, :cond_1

    const-string v3, "|"

    goto :goto_1

    :cond_1
    move-object v3, v2

    :goto_1
    invoke-virtual {p0, v3}, Lcom/reandroid/jcommand/utils/SpreadSheet$SeparatorCells;->setBorderLeft(Ljava/lang/String;)V

    if-eqz v0, :cond_2

    const-string v2, "_|"

    :cond_2
    invoke-virtual {p0, v2}, Lcom/reandroid/jcommand/utils/SpreadSheet$SeparatorCells;->setBorderRight(Ljava/lang/String;)V

    invoke-virtual {p0, v1}, Lcom/reandroid/jcommand/utils/SpreadSheet$SeparatorCells;->setHorizontalIndent(I)V

    invoke-virtual {p0, v1}, Lcom/reandroid/jcommand/utils/SpreadSheet$SeparatorCells;->setVerticalIndent(I)V

    :cond_3
    return-void
.end method

.method public addMergedRow(Ljava/lang/Object;)Lcom/reandroid/jcommand/utils/SpreadSheet$MergedCells;
    .locals 2

    const-string v0, ""

    invoke-virtual {p0, p1, v0}, Lcom/reandroid/jcommand/utils/TwoColumnTable;->addRow(Ljava/lang/Object;Ljava/lang/Object;)Lcom/reandroid/jcommand/utils/SpreadSheet$Row;

    move-result-object p1

    const/4 v0, 0x2

    const/4 v1, 0x0

    invoke-virtual {p1, v1, v0}, Lcom/reandroid/jcommand/utils/SpreadSheet$Row;->merge(II)Lcom/reandroid/jcommand/utils/SpreadSheet$MergedCells;

    move-result-object p1

    invoke-virtual {p1, v1}, Lcom/reandroid/jcommand/utils/SpreadSheet$MergedCells;->setHorizontalIndent(I)V

    invoke-virtual {p1, v1}, Lcom/reandroid/jcommand/utils/SpreadSheet$MergedCells;->setVerticalIndent(I)V

    iget-boolean p0, p0, Lcom/reandroid/jcommand/utils/TwoColumnTable;->drawBorder:Z

    if-eqz p0, :cond_0

    const-string p0, "|"

    invoke-virtual {p1, p0}, Lcom/reandroid/jcommand/utils/SpreadSheet$MergedCells;->setBorderLeft(Ljava/lang/String;)V

    const-string p0, " |"

    invoke-virtual {p1, p0}, Lcom/reandroid/jcommand/utils/SpreadSheet$MergedCells;->setBorderRight(Ljava/lang/String;)V

    const/4 p0, 0x1

    invoke-virtual {p1, p0}, Lcom/reandroid/jcommand/utils/SpreadSheet$MergedCells;->setHorizontalIndent(I)V

    :cond_0
    return-object p1
.end method

.method public addMergedRowTabbed(Ljava/lang/Object;)Lcom/reandroid/jcommand/utils/SpreadSheet$MergedCells;
    .locals 2

    invoke-virtual {p0, p1}, Lcom/reandroid/jcommand/utils/TwoColumnTable;->addMergedRow(Ljava/lang/Object;)Lcom/reandroid/jcommand/utils/SpreadSheet$MergedCells;

    move-result-object p1

    iget-object v0, p0, Lcom/reandroid/jcommand/utils/TwoColumnTable;->tab2:Ljava/lang/String;

    iget-boolean p0, p0, Lcom/reandroid/jcommand/utils/TwoColumnTable;->drawBorder:Z

    if-eqz p0, :cond_0

    new-instance p0, Ljava/lang/StringBuilder;

    const-string v1, "|"

    invoke-direct {p0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :cond_0
    const/4 p0, 0x0

    invoke-virtual {p1, p0}, Lcom/reandroid/jcommand/utils/SpreadSheet$MergedCells;->setHorizontalIndent(I)V

    invoke-virtual {p1, v0}, Lcom/reandroid/jcommand/utils/SpreadSheet$MergedCells;->setBorderLeft(Ljava/lang/String;)V

    return-object p1
.end method

.method public addRow(Ljava/lang/Object;Ljava/lang/Object;)Lcom/reandroid/jcommand/utils/SpreadSheet$Row;
    .locals 4

    new-instance v0, Lcom/reandroid/jcommand/utils/SpreadSheet$Row;

    invoke-direct {v0}, Lcom/reandroid/jcommand/utils/SpreadSheet$Row;-><init>()V

    new-instance v1, Lcom/reandroid/jcommand/utils/SpreadSheet$Cell;

    invoke-direct {v1, p1}, Lcom/reandroid/jcommand/utils/SpreadSheet$Cell;-><init>(Ljava/lang/Object;)V

    new-instance p1, Lcom/reandroid/jcommand/utils/SpreadSheet$Cell;

    invoke-direct {p1, p2}, Lcom/reandroid/jcommand/utils/SpreadSheet$Cell;-><init>(Ljava/lang/Object;)V

    invoke-virtual {v0, v1}, Lcom/reandroid/jcommand/utils/SpreadSheet$Row;->add(Lcom/reandroid/jcommand/utils/SpreadSheet$Cell;)V

    invoke-virtual {v0, p1}, Lcom/reandroid/jcommand/utils/SpreadSheet$Row;->add(Lcom/reandroid/jcommand/utils/SpreadSheet$Cell;)V

    iget-object p2, p0, Lcom/reandroid/jcommand/utils/TwoColumnTable;->tab2:Ljava/lang/String;

    iget-boolean v2, p0, Lcom/reandroid/jcommand/utils/TwoColumnTable;->drawBorder:Z

    if-eqz v2, :cond_0

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "|"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    :cond_0
    invoke-virtual {v1, p2}, Lcom/reandroid/jcommand/utils/SpreadSheet$Cell;->setBorderLeft(Ljava/lang/String;)V

    const-string p2, ""

    invoke-virtual {v1, p2}, Lcom/reandroid/jcommand/utils/SpreadSheet$Cell;->setBorderRight(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/reandroid/jcommand/utils/TwoColumnTable;->mColumnSeparator:Ljava/lang/String;

    invoke-virtual {p1, v1}, Lcom/reandroid/jcommand/utils/SpreadSheet$Cell;->setBorderLeft(Ljava/lang/String;)V

    iget-boolean v1, p0, Lcom/reandroid/jcommand/utils/TwoColumnTable;->drawBorder:Z

    if-eqz v1, :cond_1

    const-string p2, " |"

    invoke-virtual {p1, p2}, Lcom/reandroid/jcommand/utils/SpreadSheet$Cell;->setBorderRight(Ljava/lang/String;)V

    goto :goto_0

    :cond_1
    invoke-virtual {p1, p2}, Lcom/reandroid/jcommand/utils/SpreadSheet$Cell;->setBorderRight(Ljava/lang/String;)V

    :goto_0
    iget-object p0, p0, Lcom/reandroid/jcommand/utils/TwoColumnTable;->mSpreadSheet:Lcom/reandroid/jcommand/utils/SpreadSheet;

    invoke-virtual {p0, v0}, Lcom/reandroid/jcommand/utils/SpreadSheet;->add(Lcom/reandroid/jcommand/utils/SpreadSheet$Row;)Lcom/reandroid/jcommand/utils/SpreadSheet;

    return-object v0
.end method

.method public addSeparator()V
    .locals 4

    iget-boolean v0, p0, Lcom/reandroid/jcommand/utils/TwoColumnTable;->drawBorder:Z

    if-eqz v0, :cond_3

    invoke-virtual {p0}, Lcom/reandroid/jcommand/utils/TwoColumnTable;->hasSeparatorRow()Z

    move-result v0

    if-nez v0, :cond_3

    iget-object v0, p0, Lcom/reandroid/jcommand/utils/TwoColumnTable;->mSpreadSheet:Lcom/reandroid/jcommand/utils/SpreadSheet;

    invoke-virtual {v0}, Lcom/reandroid/jcommand/utils/SpreadSheet;->size()I

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    move v0, v1

    :goto_0
    const-string v2, ""

    invoke-virtual {p0, v2, v2}, Lcom/reandroid/jcommand/utils/TwoColumnTable;->addRow(Ljava/lang/Object;Ljava/lang/Object;)Lcom/reandroid/jcommand/utils/SpreadSheet$Row;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/jcommand/utils/SpreadSheet$Row;->asSeparator()Lcom/reandroid/jcommand/utils/SpreadSheet$SeparatorCells;

    move-result-object p0

    const-string v2, " "

    if-eqz v0, :cond_1

    move-object v3, v2

    goto :goto_1

    :cond_1
    const-string v3, "|"

    :goto_1
    invoke-virtual {p0, v3}, Lcom/reandroid/jcommand/utils/SpreadSheet$SeparatorCells;->setBorderLeft(Ljava/lang/String;)V

    if-nez v0, :cond_2

    const-string v2, "_|"

    :cond_2
    invoke-virtual {p0, v2}, Lcom/reandroid/jcommand/utils/SpreadSheet$SeparatorCells;->setBorderRight(Ljava/lang/String;)V

    invoke-virtual {p0, v1}, Lcom/reandroid/jcommand/utils/SpreadSheet$SeparatorCells;->setHorizontalIndent(I)V

    invoke-virtual {p0, v1}, Lcom/reandroid/jcommand/utils/SpreadSheet$SeparatorCells;->setVerticalIndent(I)V

    :cond_3
    return-void
.end method

.method public build()Ljava/lang/String;
    .locals 0

    invoke-virtual {p0}, Lcom/reandroid/jcommand/utils/TwoColumnTable;->buildTable()Lcom/reandroid/jcommand/utils/SpreadSheet;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/jcommand/utils/SpreadSheet;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public buildTable()Lcom/reandroid/jcommand/utils/SpreadSheet;
    .locals 5

    invoke-virtual {p0}, Lcom/reandroid/jcommand/utils/TwoColumnTable;->getSpreadSheet()Lcom/reandroid/jcommand/utils/SpreadSheet;

    move-result-object v0

    invoke-virtual {v0}, Lcom/reandroid/jcommand/utils/SpreadSheet;->fixColumnCount()V

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/reandroid/jcommand/utils/SpreadSheet;->fitColumnWidth(I)I

    invoke-virtual {v0, v1}, Lcom/reandroid/jcommand/utils/SpreadSheet;->getColumnPrintWidth(I)I

    move-result v1

    iget p0, p0, Lcom/reandroid/jcommand/utils/TwoColumnTable;->maxWidth:I

    sub-int/2addr p0, v1

    const/4 v2, 0x1

    if-gtz p0, :cond_0

    move p0, v2

    :cond_0
    invoke-virtual {v0}, Lcom/reandroid/jcommand/utils/SpreadSheet;->getMergedCellsWidth()I

    move-result v3

    sub-int/2addr v3, v1

    invoke-virtual {v0, v2}, Lcom/reandroid/jcommand/utils/SpreadSheet;->fitColumnWidth(I)I

    move-result v1

    invoke-virtual {v0, v2}, Lcom/reandroid/jcommand/utils/SpreadSheet;->getColumnPrintWidth(I)I

    move-result v4

    sub-int/2addr v4, v1

    sub-int/2addr p0, v4

    if-gt v3, v1, :cond_1

    move v3, v1

    :cond_1
    if-gt v3, p0, :cond_2

    move p0, v3

    :cond_2
    invoke-virtual {v0, v2, p0}, Lcom/reandroid/jcommand/utils/SpreadSheet;->setColumnWidth(II)V

    invoke-virtual {v0}, Lcom/reandroid/jcommand/utils/SpreadSheet;->format()Lcom/reandroid/jcommand/utils/SpreadSheet;

    move-result-object p0

    return-object p0
.end method

.method public clear()V
    .locals 0

    invoke-virtual {p0}, Lcom/reandroid/jcommand/utils/TwoColumnTable;->getSpreadSheet()Lcom/reandroid/jcommand/utils/SpreadSheet;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/jcommand/utils/SpreadSheet;->clear()V

    return-void
.end method

.method public getSpreadSheet()Lcom/reandroid/jcommand/utils/SpreadSheet;
    .locals 0

    iget-object p0, p0, Lcom/reandroid/jcommand/utils/TwoColumnTable;->mSpreadSheet:Lcom/reandroid/jcommand/utils/SpreadSheet;

    return-object p0
.end method

.method public hasSeparatorRow()Z
    .locals 1

    iget-object p0, p0, Lcom/reandroid/jcommand/utils/TwoColumnTable;->mSpreadSheet:Lcom/reandroid/jcommand/utils/SpreadSheet;

    invoke-virtual {p0}, Lcom/reandroid/jcommand/utils/SpreadSheet;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    invoke-virtual {p0, v0}, Lcom/reandroid/jcommand/utils/SpreadSheet;->get(I)Lcom/reandroid/jcommand/utils/SpreadSheet$Row;

    move-result-object p0

    const/4 v0, 0x0

    if-eqz p0, :cond_0

    invoke-virtual {p0, v0}, Lcom/reandroid/jcommand/utils/SpreadSheet$Row;->get(I)Lcom/reandroid/jcommand/utils/SpreadSheet$Cell;

    move-result-object p0

    instance-of p0, p0, Lcom/reandroid/jcommand/utils/SpreadSheet$SeparatorCells;

    return p0

    :cond_0
    return v0
.end method

.method public setColumnSeparator(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/reandroid/jcommand/utils/TwoColumnTable;->mColumnSeparator:Ljava/lang/String;

    return-void
.end method

.method public setDrawBorder(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/reandroid/jcommand/utils/TwoColumnTable;->drawBorder:Z

    return-void
.end method

.method public setMaxWidth(I)V
    .locals 0

    iput p1, p0, Lcom/reandroid/jcommand/utils/TwoColumnTable;->maxWidth:I

    return-void
.end method

.method public setTab2(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/reandroid/jcommand/utils/TwoColumnTable;->tab2:Ljava/lang/String;

    return-void
.end method
