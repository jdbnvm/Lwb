.class public Lcom/reandroid/jcommand/utils/TwoColumnTable;
.super Ljava/lang/Object;
.source "TwoColumnTable.java"


# instance fields
.field private drawBorder:Z

.field private mColumnSeparator:Ljava/lang/String;

.field private final mSpreadSheet:Lcom/reandroid/jcommand/utils/SpreadSheet;

.field private maxWidth:I

.field private tab2:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 26
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 27
    new-instance v0, Lcom/reandroid/jcommand/utils/SpreadSheet;

    invoke-direct {v0}, Lcom/reandroid/jcommand/utils/SpreadSheet;-><init>()V

    iput-object v0, p0, Lcom/reandroid/jcommand/utils/TwoColumnTable;->mSpreadSheet:Lcom/reandroid/jcommand/utils/SpreadSheet;

    .line 28
    const-string v0, "  "

    iput-object v0, p0, Lcom/reandroid/jcommand/utils/TwoColumnTable;->tab2:Ljava/lang/String;

    .line 29
    const-string v0, "   "

    iput-object v0, p0, Lcom/reandroid/jcommand/utils/TwoColumnTable;->mColumnSeparator:Ljava/lang/String;

    const/16 v0, 0x50

    .line 30
    iput v0, p0, Lcom/reandroid/jcommand/utils/TwoColumnTable;->maxWidth:I

    return-void
.end method


# virtual methods
.method public addLine()V
    .locals 4

    .line 144
    invoke-virtual {p0}, Lcom/reandroid/jcommand/utils/TwoColumnTable;->hasSeparatorRow()Z

    move-result v0

    if-nez v0, :cond_3

    .line 146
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

    .line 148
    :goto_0
    const-string v2, ""

    invoke-virtual {p0, v2, v2}, Lcom/reandroid/jcommand/utils/TwoColumnTable;->addRow(Ljava/lang/Object;Ljava/lang/Object;)Lcom/reandroid/jcommand/utils/SpreadSheet$Row;

    move-result-object p0

    .line 149
    invoke-virtual {p0}, Lcom/reandroid/jcommand/utils/SpreadSheet$Row;->asSeparator()Lcom/reandroid/jcommand/utils/SpreadSheet$SeparatorCells;

    move-result-object p0

    .line 150
    const-string v2, " "

    if-eqz v0, :cond_1

    const-string v3, "|"

    goto :goto_1

    :cond_1
    move-object v3, v2

    :goto_1
    invoke-virtual {p0, v3}, Lcom/reandroid/jcommand/utils/SpreadSheet$SeparatorCells;->setBorderLeft(Ljava/lang/String;)V

    if-eqz v0, :cond_2

    .line 151
    const-string v2, "_|"

    :cond_2
    invoke-virtual {p0, v2}, Lcom/reandroid/jcommand/utils/SpreadSheet$SeparatorCells;->setBorderRight(Ljava/lang/String;)V

    .line 152
    invoke-virtual {p0, v1}, Lcom/reandroid/jcommand/utils/SpreadSheet$SeparatorCells;->setHorizontalIndent(I)V

    .line 153
    invoke-virtual {p0, v1}, Lcom/reandroid/jcommand/utils/SpreadSheet$SeparatorCells;->setVerticalIndent(I)V

    :cond_3
    return-void
.end method

.method public addMergedRow(Ljava/lang/Object;)Lcom/reandroid/jcommand/utils/SpreadSheet$MergedCells;
    .locals 2

    .line 109
    const-string v0, ""

    invoke-virtual {p0, p1, v0}, Lcom/reandroid/jcommand/utils/TwoColumnTable;->addRow(Ljava/lang/Object;Ljava/lang/Object;)Lcom/reandroid/jcommand/utils/SpreadSheet$Row;

    move-result-object p1

    const/4 v0, 0x2

    const/4 v1, 0x0

    .line 110
    invoke-virtual {p1, v1, v0}, Lcom/reandroid/jcommand/utils/SpreadSheet$Row;->merge(II)Lcom/reandroid/jcommand/utils/SpreadSheet$MergedCells;

    move-result-object p1

    .line 111
    invoke-virtual {p1, v1}, Lcom/reandroid/jcommand/utils/SpreadSheet$MergedCells;->setHorizontalIndent(I)V

    .line 112
    invoke-virtual {p1, v1}, Lcom/reandroid/jcommand/utils/SpreadSheet$MergedCells;->setVerticalIndent(I)V

    .line 113
    iget-boolean p0, p0, Lcom/reandroid/jcommand/utils/TwoColumnTable;->drawBorder:Z

    if-eqz p0, :cond_0

    .line 114
    const-string p0, "|"

    invoke-virtual {p1, p0}, Lcom/reandroid/jcommand/utils/SpreadSheet$MergedCells;->setBorderLeft(Ljava/lang/String;)V

    .line 115
    const-string p0, " |"

    invoke-virtual {p1, p0}, Lcom/reandroid/jcommand/utils/SpreadSheet$MergedCells;->setBorderRight(Ljava/lang/String;)V

    const/4 p0, 0x1

    .line 116
    invoke-virtual {p1, p0}, Lcom/reandroid/jcommand/utils/SpreadSheet$MergedCells;->setHorizontalIndent(I)V

    :cond_0
    return-object p1
.end method

.method public addMergedRowTabbed(Ljava/lang/Object;)Lcom/reandroid/jcommand/utils/SpreadSheet$MergedCells;
    .locals 2

    .line 121
    invoke-virtual {p0, p1}, Lcom/reandroid/jcommand/utils/TwoColumnTable;->addMergedRow(Ljava/lang/Object;)Lcom/reandroid/jcommand/utils/SpreadSheet$MergedCells;

    move-result-object p1

    .line 122
    iget-object v0, p0, Lcom/reandroid/jcommand/utils/TwoColumnTable;->tab2:Ljava/lang/String;

    .line 123
    iget-boolean p0, p0, Lcom/reandroid/jcommand/utils/TwoColumnTable;->drawBorder:Z

    if-eqz p0, :cond_0

    .line 124
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v1, "|"

    invoke-direct {p0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :cond_0
    const/4 p0, 0x0

    .line 126
    invoke-virtual {p1, p0}, Lcom/reandroid/jcommand/utils/SpreadSheet$MergedCells;->setHorizontalIndent(I)V

    .line 127
    invoke-virtual {p1, v0}, Lcom/reandroid/jcommand/utils/SpreadSheet$MergedCells;->setBorderLeft(Ljava/lang/String;)V

    return-object p1
.end method

.method public addRow(Ljava/lang/Object;Ljava/lang/Object;)Lcom/reandroid/jcommand/utils/SpreadSheet$Row;
    .locals 4

    .line 81
    new-instance v0, Lcom/reandroid/jcommand/utils/SpreadSheet$Row;

    invoke-direct {v0}, Lcom/reandroid/jcommand/utils/SpreadSheet$Row;-><init>()V

    .line 82
    new-instance v1, Lcom/reandroid/jcommand/utils/SpreadSheet$Cell;

    invoke-direct {v1, p1}, Lcom/reandroid/jcommand/utils/SpreadSheet$Cell;-><init>(Ljava/lang/Object;)V

    .line 83
    new-instance p1, Lcom/reandroid/jcommand/utils/SpreadSheet$Cell;

    invoke-direct {p1, p2}, Lcom/reandroid/jcommand/utils/SpreadSheet$Cell;-><init>(Ljava/lang/Object;)V

    .line 84
    invoke-virtual {v0, v1}, Lcom/reandroid/jcommand/utils/SpreadSheet$Row;->add(Lcom/reandroid/jcommand/utils/SpreadSheet$Cell;)V

    .line 85
    invoke-virtual {v0, p1}, Lcom/reandroid/jcommand/utils/SpreadSheet$Row;->add(Lcom/reandroid/jcommand/utils/SpreadSheet$Cell;)V

    .line 86
    iget-object p2, p0, Lcom/reandroid/jcommand/utils/TwoColumnTable;->tab2:Ljava/lang/String;

    .line 87
    iget-boolean v2, p0, Lcom/reandroid/jcommand/utils/TwoColumnTable;->drawBorder:Z

    if-eqz v2, :cond_0

    .line 88
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "|"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 90
    :cond_0
    invoke-virtual {v1, p2}, Lcom/reandroid/jcommand/utils/SpreadSheet$Cell;->setBorderLeft(Ljava/lang/String;)V

    .line 91
    const-string p2, ""

    invoke-virtual {v1, p2}, Lcom/reandroid/jcommand/utils/SpreadSheet$Cell;->setBorderRight(Ljava/lang/String;)V

    .line 92
    iget-object v1, p0, Lcom/reandroid/jcommand/utils/TwoColumnTable;->mColumnSeparator:Ljava/lang/String;

    invoke-virtual {p1, v1}, Lcom/reandroid/jcommand/utils/SpreadSheet$Cell;->setBorderLeft(Ljava/lang/String;)V

    .line 93
    iget-boolean v1, p0, Lcom/reandroid/jcommand/utils/TwoColumnTable;->drawBorder:Z

    if-eqz v1, :cond_1

    .line 94
    const-string p2, " |"

    invoke-virtual {p1, p2}, Lcom/reandroid/jcommand/utils/SpreadSheet$Cell;->setBorderRight(Ljava/lang/String;)V

    goto :goto_0

    .line 96
    :cond_1
    invoke-virtual {p1, p2}, Lcom/reandroid/jcommand/utils/SpreadSheet$Cell;->setBorderRight(Ljava/lang/String;)V

    .line 98
    :goto_0
    iget-object p0, p0, Lcom/reandroid/jcommand/utils/TwoColumnTable;->mSpreadSheet:Lcom/reandroid/jcommand/utils/SpreadSheet;

    invoke-virtual {p0, v0}, Lcom/reandroid/jcommand/utils/SpreadSheet;->add(Lcom/reandroid/jcommand/utils/SpreadSheet$Row;)Lcom/reandroid/jcommand/utils/SpreadSheet;

    return-object v0
.end method

.method public addSeparator()V
    .locals 4

    .line 131
    iget-boolean v0, p0, Lcom/reandroid/jcommand/utils/TwoColumnTable;->drawBorder:Z

    if-eqz v0, :cond_3

    invoke-virtual {p0}, Lcom/reandroid/jcommand/utils/TwoColumnTable;->hasSeparatorRow()Z

    move-result v0

    if-nez v0, :cond_3

    .line 133
    iget-object v0, p0, Lcom/reandroid/jcommand/utils/TwoColumnTable;->mSpreadSheet:Lcom/reandroid/jcommand/utils/SpreadSheet;

    invoke-virtual {v0}, Lcom/reandroid/jcommand/utils/SpreadSheet;->size()I

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    move v0, v1

    .line 135
    :goto_0
    const-string v2, ""

    invoke-virtual {p0, v2, v2}, Lcom/reandroid/jcommand/utils/TwoColumnTable;->addRow(Ljava/lang/Object;Ljava/lang/Object;)Lcom/reandroid/jcommand/utils/SpreadSheet$Row;

    move-result-object p0

    .line 136
    invoke-virtual {p0}, Lcom/reandroid/jcommand/utils/SpreadSheet$Row;->asSeparator()Lcom/reandroid/jcommand/utils/SpreadSheet$SeparatorCells;

    move-result-object p0

    .line 137
    const-string v2, " "

    if-eqz v0, :cond_1

    move-object v3, v2

    goto :goto_1

    :cond_1
    const-string v3, "|"

    :goto_1
    invoke-virtual {p0, v3}, Lcom/reandroid/jcommand/utils/SpreadSheet$SeparatorCells;->setBorderLeft(Ljava/lang/String;)V

    if-nez v0, :cond_2

    .line 138
    const-string v2, "_|"

    :cond_2
    invoke-virtual {p0, v2}, Lcom/reandroid/jcommand/utils/SpreadSheet$SeparatorCells;->setBorderRight(Ljava/lang/String;)V

    .line 139
    invoke-virtual {p0, v1}, Lcom/reandroid/jcommand/utils/SpreadSheet$SeparatorCells;->setHorizontalIndent(I)V

    .line 140
    invoke-virtual {p0, v1}, Lcom/reandroid/jcommand/utils/SpreadSheet$SeparatorCells;->setVerticalIndent(I)V

    :cond_3
    return-void
.end method

.method public build()Ljava/lang/String;
    .locals 0

    .line 54
    invoke-virtual {p0}, Lcom/reandroid/jcommand/utils/TwoColumnTable;->buildTable()Lcom/reandroid/jcommand/utils/SpreadSheet;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/jcommand/utils/SpreadSheet;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public buildTable()Lcom/reandroid/jcommand/utils/SpreadSheet;
    .locals 5

    .line 57
    invoke-virtual {p0}, Lcom/reandroid/jcommand/utils/TwoColumnTable;->getSpreadSheet()Lcom/reandroid/jcommand/utils/SpreadSheet;

    move-result-object v0

    .line 58
    invoke-virtual {v0}, Lcom/reandroid/jcommand/utils/SpreadSheet;->fixColumnCount()V

    const/4 v1, 0x0

    .line 59
    invoke-virtual {v0, v1}, Lcom/reandroid/jcommand/utils/SpreadSheet;->fitColumnWidth(I)I

    .line 60
    invoke-virtual {v0, v1}, Lcom/reandroid/jcommand/utils/SpreadSheet;->getColumnPrintWidth(I)I

    move-result v1

    .line 61
    iget p0, p0, Lcom/reandroid/jcommand/utils/TwoColumnTable;->maxWidth:I

    sub-int/2addr p0, v1

    const/4 v2, 0x1

    if-gtz p0, :cond_0

    move p0, v2

    .line 65
    :cond_0
    invoke-virtual {v0}, Lcom/reandroid/jcommand/utils/SpreadSheet;->getMergedCellsWidth()I

    move-result v3

    sub-int/2addr v3, v1

    .line 66
    invoke-virtual {v0, v2}, Lcom/reandroid/jcommand/utils/SpreadSheet;->fitColumnWidth(I)I

    move-result v1

    .line 67
    invoke-virtual {v0, v2}, Lcom/reandroid/jcommand/utils/SpreadSheet;->getColumnPrintWidth(I)I

    move-result v4

    sub-int/2addr v4, v1

    sub-int/2addr p0, v4

    if-gt v3, v1, :cond_1

    move v3, v1

    :cond_1
    if-gt v3, p0, :cond_2

    move p0, v3

    .line 76
    :cond_2
    invoke-virtual {v0, v2, p0}, Lcom/reandroid/jcommand/utils/SpreadSheet;->setColumnWidth(II)V

    .line 77
    invoke-virtual {v0}, Lcom/reandroid/jcommand/utils/SpreadSheet;->format()Lcom/reandroid/jcommand/utils/SpreadSheet;

    move-result-object p0

    return-object p0
.end method

.method public clear()V
    .locals 0

    .line 50
    invoke-virtual {p0}, Lcom/reandroid/jcommand/utils/TwoColumnTable;->getSpreadSheet()Lcom/reandroid/jcommand/utils/SpreadSheet;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/jcommand/utils/SpreadSheet;->clear()V

    return-void
.end method

.method public getSpreadSheet()Lcom/reandroid/jcommand/utils/SpreadSheet;
    .locals 0

    .line 47
    iget-object p0, p0, Lcom/reandroid/jcommand/utils/TwoColumnTable;->mSpreadSheet:Lcom/reandroid/jcommand/utils/SpreadSheet;

    return-object p0
.end method

.method public hasSeparatorRow()Z
    .locals 1

    .line 102
    iget-object p0, p0, Lcom/reandroid/jcommand/utils/TwoColumnTable;->mSpreadSheet:Lcom/reandroid/jcommand/utils/SpreadSheet;

    invoke-virtual {p0}, Lcom/reandroid/jcommand/utils/SpreadSheet;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    invoke-virtual {p0, v0}, Lcom/reandroid/jcommand/utils/SpreadSheet;->get(I)Lcom/reandroid/jcommand/utils/SpreadSheet$Row;

    move-result-object p0

    const/4 v0, 0x0

    if-eqz p0, :cond_0

    .line 104
    invoke-virtual {p0, v0}, Lcom/reandroid/jcommand/utils/SpreadSheet$Row;->get(I)Lcom/reandroid/jcommand/utils/SpreadSheet$Cell;

    move-result-object p0

    instance-of p0, p0, Lcom/reandroid/jcommand/utils/SpreadSheet$SeparatorCells;

    return p0

    :cond_0
    return v0
.end method

.method public setColumnSeparator(Ljava/lang/String;)V
    .locals 0

    .line 40
    iput-object p1, p0, Lcom/reandroid/jcommand/utils/TwoColumnTable;->mColumnSeparator:Ljava/lang/String;

    return-void
.end method

.method public setDrawBorder(Z)V
    .locals 0

    .line 43
    iput-boolean p1, p0, Lcom/reandroid/jcommand/utils/TwoColumnTable;->drawBorder:Z

    return-void
.end method

.method public setMaxWidth(I)V
    .locals 0

    .line 34
    iput p1, p0, Lcom/reandroid/jcommand/utils/TwoColumnTable;->maxWidth:I

    return-void
.end method

.method public setTab2(Ljava/lang/String;)V
    .locals 0

    .line 37
    iput-object p1, p0, Lcom/reandroid/jcommand/utils/TwoColumnTable;->tab2:Ljava/lang/String;

    return-void
.end method
