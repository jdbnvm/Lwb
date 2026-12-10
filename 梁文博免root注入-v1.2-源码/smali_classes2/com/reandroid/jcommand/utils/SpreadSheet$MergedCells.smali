.class public Lcom/reandroid/jcommand/utils/SpreadSheet$MergedCells;
.super Lcom/reandroid/jcommand/utils/SpreadSheet$Cell;

# interfaces
.implements Ljava/lang/Iterable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/reandroid/jcommand/utils/SpreadSheet;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "MergedCells"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/reandroid/jcommand/utils/SpreadSheet$Cell;",
        "Ljava/lang/Iterable<",
        "Lcom/reandroid/jcommand/utils/SpreadSheet$Cell;",
        ">;"
    }
.end annotation


# instance fields
.field private final childCells:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/reandroid/jcommand/utils/SpreadSheet$Cell;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/reandroid/jcommand/utils/SpreadSheet$Cell;",
            ">;)V"
        }
    .end annotation

    invoke-direct {p0}, Lcom/reandroid/jcommand/utils/SpreadSheet$Cell;-><init>()V

    iput-object p1, p0, Lcom/reandroid/jcommand/utils/SpreadSheet$MergedCells;->childCells:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public add(Lcom/reandroid/jcommand/utils/SpreadSheet$Cell;)V
    .locals 0

    iget-object p0, p0, Lcom/reandroid/jcommand/utils/SpreadSheet$MergedCells;->childCells:Ljava/util/List;

    invoke-interface {p0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method addEmptyCells(I)V
    .locals 3

    const/4 v0, 0x0

    :goto_0
    if-ge v0, p1, :cond_0

    new-instance v1, Lcom/reandroid/jcommand/utils/SpreadSheet$Cell;

    const-string v2, ""

    invoke-direct {v1, v2}, Lcom/reandroid/jcommand/utils/SpreadSheet$Cell;-><init>(Ljava/lang/Object;)V

    invoke-virtual {p0, v1}, Lcom/reandroid/jcommand/utils/SpreadSheet$MergedCells;->add(Lcom/reandroid/jcommand/utils/SpreadSheet$Cell;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public bridge synthetic copyOf(Ljava/lang/Object;)Lcom/reandroid/jcommand/utils/SpreadSheet$Cell;
    .locals 0

    invoke-virtual {p0, p1}, Lcom/reandroid/jcommand/utils/SpreadSheet$MergedCells;->copyOf(Ljava/lang/Object;)Lcom/reandroid/jcommand/utils/SpreadSheet$MergedCells;

    move-result-object p0

    return-object p0
.end method

.method public copyOf(Ljava/lang/Object;)Lcom/reandroid/jcommand/utils/SpreadSheet$MergedCells;
    .locals 4

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {p0}, Lcom/reandroid/jcommand/utils/SpreadSheet$MergedCells;->getFirst()Lcom/reandroid/jcommand/utils/SpreadSheet$Cell;

    move-result-object v1

    if-eqz v1, :cond_0

    invoke-virtual {v1, p1}, Lcom/reandroid/jcommand/utils/SpreadSheet$Cell;->copyOf(Ljava/lang/Object;)Lcom/reandroid/jcommand/utils/SpreadSheet$Cell;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    invoke-virtual {p0}, Lcom/reandroid/jcommand/utils/SpreadSheet$MergedCells;->size()I

    move-result p1

    const/4 v1, 0x1

    :goto_0
    if-ge v1, p1, :cond_0

    invoke-virtual {p0, v1}, Lcom/reandroid/jcommand/utils/SpreadSheet$MergedCells;->get(I)Lcom/reandroid/jcommand/utils/SpreadSheet$Cell;

    move-result-object v2

    const-string v3, ""

    invoke-virtual {v2, v3}, Lcom/reandroid/jcommand/utils/SpreadSheet$Cell;->copyOf(Ljava/lang/Object;)Lcom/reandroid/jcommand/utils/SpreadSheet$Cell;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    invoke-virtual {p0, v0}, Lcom/reandroid/jcommand/utils/SpreadSheet$MergedCells;->createNew(Ljava/util/List;)Lcom/reandroid/jcommand/utils/SpreadSheet$MergedCells;

    move-result-object p1

    invoke-virtual {p0}, Lcom/reandroid/jcommand/utils/SpreadSheet$MergedCells;->getHorizontalIndent()I

    move-result v0

    invoke-virtual {p1, v0}, Lcom/reandroid/jcommand/utils/SpreadSheet$MergedCells;->setHorizontalIndent(I)V

    invoke-virtual {p0}, Lcom/reandroid/jcommand/utils/SpreadSheet$MergedCells;->getVerticalIndent()I

    move-result v0

    invoke-virtual {p1, v0}, Lcom/reandroid/jcommand/utils/SpreadSheet$MergedCells;->setVerticalIndent(I)V

    invoke-virtual {p0}, Lcom/reandroid/jcommand/utils/SpreadSheet$MergedCells;->getBorderLeft()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/reandroid/jcommand/utils/SpreadSheet$MergedCells;->setBorderLeft(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/reandroid/jcommand/utils/SpreadSheet$MergedCells;->getBorderRight()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Lcom/reandroid/jcommand/utils/SpreadSheet$MergedCells;->setBorderRight(Ljava/lang/String;)V

    return-object p1
.end method

.method createNew(Ljava/util/List;)Lcom/reandroid/jcommand/utils/SpreadSheet$MergedCells;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/reandroid/jcommand/utils/SpreadSheet$Cell;",
            ">;)",
            "Lcom/reandroid/jcommand/utils/SpreadSheet$MergedCells;"
        }
    .end annotation

    new-instance p0, Lcom/reandroid/jcommand/utils/SpreadSheet$MergedCells;

    invoke-direct {p0, p1}, Lcom/reandroid/jcommand/utils/SpreadSheet$MergedCells;-><init>(Ljava/util/List;)V

    return-object p0
.end method

.method public get(I)Lcom/reandroid/jcommand/utils/SpreadSheet$Cell;
    .locals 1

    if-ltz p1, :cond_0

    iget-object v0, p0, Lcom/reandroid/jcommand/utils/SpreadSheet$MergedCells;->childCells:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-ge p1, v0, :cond_0

    iget-object p0, p0, Lcom/reandroid/jcommand/utils/SpreadSheet$MergedCells;->childCells:Ljava/util/List;

    invoke-interface {p0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/reandroid/jcommand/utils/SpreadSheet$Cell;

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public getCellCount()I
    .locals 0

    invoke-virtual {p0}, Lcom/reandroid/jcommand/utils/SpreadSheet$MergedCells;->size()I

    move-result p0

    return p0
.end method

.method public getColumnWidth()I
    .locals 4

    invoke-virtual {p0}, Lcom/reandroid/jcommand/utils/SpreadSheet$MergedCells;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/reandroid/jcommand/utils/SpreadSheet$Cell;

    invoke-virtual {v3}, Lcom/reandroid/jcommand/utils/SpreadSheet$Cell;->getPrintWidth()I

    move-result v3

    add-int/2addr v2, v3

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/jcommand/utils/SpreadSheet$MergedCells;->getBorderLeft()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    sub-int/2addr v2, v0

    invoke-virtual {p0}, Lcom/reandroid/jcommand/utils/SpreadSheet$MergedCells;->getBorderRight()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p0

    sub-int/2addr v2, p0

    if-gez v2, :cond_1

    return v1

    :cond_1
    return v2
.end method

.method public getFirst()Lcom/reandroid/jcommand/utils/SpreadSheet$Cell;
    .locals 1

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/reandroid/jcommand/utils/SpreadSheet$MergedCells;->get(I)Lcom/reandroid/jcommand/utils/SpreadSheet$Cell;

    move-result-object p0

    return-object p0
.end method

.method public getItem()Ljava/lang/Object;
    .locals 0

    invoke-virtual {p0}, Lcom/reandroid/jcommand/utils/SpreadSheet$MergedCells;->getFirst()Lcom/reandroid/jcommand/utils/SpreadSheet$Cell;

    move-result-object p0

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Lcom/reandroid/jcommand/utils/SpreadSheet$Cell;->getItem()Ljava/lang/Object;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method indentHorizontally(ILjava/lang/String;)Ljava/lang/String;
    .locals 0

    invoke-super {p0, p1, p2}, Lcom/reandroid/jcommand/utils/SpreadSheet$Cell;->indentHorizontally(ILjava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public itemWidth()I
    .locals 0

    const/4 p0, 0x0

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

    iget-object p0, p0, Lcom/reandroid/jcommand/utils/SpreadSheet$MergedCells;->childCells:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public setItem(Ljava/lang/Object;)V
    .locals 0

    invoke-virtual {p0}, Lcom/reandroid/jcommand/utils/SpreadSheet$MergedCells;->getFirst()Lcom/reandroid/jcommand/utils/SpreadSheet$Cell;

    move-result-object p0

    if-eqz p0, :cond_0

    invoke-virtual {p0, p1}, Lcom/reandroid/jcommand/utils/SpreadSheet$Cell;->setItem(Ljava/lang/Object;)V

    :cond_0
    return-void
.end method

.method public size()I
    .locals 0

    iget-object p0, p0, Lcom/reandroid/jcommand/utils/SpreadSheet$MergedCells;->childCells:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result p0

    return p0
.end method
