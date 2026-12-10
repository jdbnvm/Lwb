.class public Lcom/reandroid/jcommand/utils/SpreadSheet;
.super Ljava/lang/Object;
.source "SpreadSheet.java"

# interfaces
.implements Ljava/lang/Iterable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/reandroid/jcommand/utils/SpreadSheet$SeparatorCells;,
        Lcom/reandroid/jcommand/utils/SpreadSheet$MergedCells;,
        Lcom/reandroid/jcommand/utils/SpreadSheet$Cell;,
        Lcom/reandroid/jcommand/utils/SpreadSheet$Row;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/lang/Iterable<",
        "Lcom/reandroid/jcommand/utils/SpreadSheet$Row;",
        ">;"
    }
.end annotation


# static fields
.field public static final INDENT_BOTTOM:I = 0x2

.field public static final INDENT_CENTER:I = 0x1

.field public static final INDENT_LEFT:I = 0x0

.field public static final INDENT_MIDDLE:I = 0x1

.field public static final INDENT_RIGHT:I = 0x2

.field public static final INDENT_TOP:I


# instance fields
.field private final rowList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/reandroid/jcommand/utils/SpreadSheet$Row;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 27
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 28
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/reandroid/jcommand/utils/SpreadSheet;->rowList:Ljava/util/List;

    return-void
.end method

.method public static fill(CI)Ljava/lang/String;
    .locals 1

    .line 834
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, p1}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 835
    invoke-static {v0, p0, p1}, Lcom/reandroid/jcommand/utils/SpreadSheet;->fill(Ljava/lang/StringBuilder;CI)V

    .line 836
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static fill(Ljava/lang/StringBuilder;CI)V
    .locals 1

    if-eqz p1, :cond_0

    const/4 v0, 0x0

    :goto_0
    if-ge v0, p2, :cond_0

    .line 841
    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public static fillSpace(I)Ljava/lang/String;
    .locals 1

    const/16 v0, 0x20

    .line 828
    invoke-static {v0, p0}, Lcom/reandroid/jcommand/utils/SpreadSheet;->fill(CI)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static fillSpace(Ljava/lang/StringBuilder;I)V
    .locals 1

    const/16 v0, 0x20

    .line 831
    invoke-static {p0, v0, p1}, Lcom/reandroid/jcommand/utils/SpreadSheet;->fill(Ljava/lang/StringBuilder;CI)V

    return-void
.end method

.method private static placeNewline(Ljava/lang/StringBuilder;I)I
    .locals 6

    .line 807
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->length()I

    move-result v0

    .line 808
    div-int/lit8 p1, p1, 0x2

    const/4 v1, 0x0

    if-lt p1, v0, :cond_0

    return v1

    :cond_0
    sub-int p1, v0, p1

    add-int/lit8 v2, v0, -0x1

    :goto_0
    const/16 v3, 0xa

    if-le v2, p1, :cond_3

    .line 814
    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->charAt(I)C

    move-result v4

    if-ne v4, v3, :cond_1

    return v1

    :cond_1
    const/16 v5, 0x20

    if-eq v4, v5, :cond_2

    const/16 v5, 0x9

    if-eq v4, v5, :cond_2

    add-int/lit8 v2, v2, -0x1

    goto :goto_0

    .line 819
    :cond_2
    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->deleteCharAt(I)Ljava/lang/StringBuilder;

    .line 820
    invoke-virtual {p0, v2, v3}, Ljava/lang/StringBuilder;->insert(IC)Ljava/lang/StringBuilder;

    sub-int/2addr v0, v2

    return v0

    .line 824
    :cond_3
    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    return v1
.end method

.method public static splitNewLineOrWidth(ILjava/lang/String;)[Ljava/lang/String;
    .locals 8

    .line 768
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x0

    if-ne p0, v0, :cond_0

    neg-int v2, v0

    goto :goto_0

    :cond_0
    move v2, v1

    .line 773
    :goto_0
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    move v4, v1

    move v5, v4

    :goto_1
    const/16 v6, 0xa

    if-ge v4, v0, :cond_4

    .line 775
    invoke-virtual {p1, v4}, Ljava/lang/String;->charAt(I)C

    move-result v7

    .line 776
    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    add-int/lit8 v2, v2, 0x1

    if-eq v7, v6, :cond_1

    if-ne v2, p0, :cond_3

    :cond_1
    add-int/lit8 v5, v5, 0x1

    if-eq v7, v6, :cond_2

    .line 782
    invoke-static {v3, p0}, Lcom/reandroid/jcommand/utils/SpreadSheet;->placeNewline(Ljava/lang/StringBuilder;I)I

    move-result v2

    goto :goto_2

    :cond_2
    move v2, v1

    :cond_3
    :goto_2
    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    .line 786
    :cond_4
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 787
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p1

    add-int/lit8 v5, v5, 0x1

    .line 788
    new-array v0, v5, [Ljava/lang/String;

    .line 790
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    move-object v3, v2

    move v2, v1

    :goto_3
    if-ge v1, p1, :cond_6

    .line 792
    invoke-virtual {p0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v4

    if-ne v4, v6, :cond_5

    .line 794
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    aput-object v3, v0, v2

    .line 795
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    add-int/lit8 v2, v2, 0x1

    goto :goto_4

    .line 798
    :cond_5
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :goto_4
    add-int/lit8 v1, v1, 0x1

    goto :goto_3

    :cond_6
    if-ge v2, v5, :cond_7

    .line 802
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    aput-object p0, v0, v2

    :cond_7
    return-object v0
.end method


# virtual methods
.method public add(Lcom/reandroid/jcommand/utils/SpreadSheet$Row;)Lcom/reandroid/jcommand/utils/SpreadSheet;
    .locals 1

    .line 41
    iget-object v0, p0, Lcom/reandroid/jcommand/utils/SpreadSheet;->rowList:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-object p0
.end method

.method public addAll(Ljava/util/Collection;)Lcom/reandroid/jcommand/utils/SpreadSheet;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "+",
            "Lcom/reandroid/jcommand/utils/SpreadSheet$Row;",
            ">;)",
            "Lcom/reandroid/jcommand/utils/SpreadSheet;"
        }
    .end annotation

    .line 46
    iget-object v0, p0, Lcom/reandroid/jcommand/utils/SpreadSheet;->rowList:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    return-object p0
.end method

.method public clear()V
    .locals 0

    .line 61
    iget-object p0, p0, Lcom/reandroid/jcommand/utils/SpreadSheet;->rowList:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->clear()V

    return-void
.end method

.method public fitColumnWidth(I)I
    .locals 1

    .line 149
    invoke-virtual {p0, p1}, Lcom/reandroid/jcommand/utils/SpreadSheet;->itemWidth(I)I

    move-result v0

    .line 150
    invoke-virtual {p0, p1, v0}, Lcom/reandroid/jcommand/utils/SpreadSheet;->setColumnWidth(II)V

    return v0
.end method

.method public fitColumnWidth()V
    .locals 2

    .line 154
    invoke-virtual {p0}, Lcom/reandroid/jcommand/utils/SpreadSheet;->getColumnCount()I

    move-result v0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_0

    .line 156
    invoke-virtual {p0, v1}, Lcom/reandroid/jcommand/utils/SpreadSheet;->fitColumnWidth(I)I

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public fixColumnCount()V
    .locals 1

    .line 106
    invoke-virtual {p0}, Lcom/reandroid/jcommand/utils/SpreadSheet;->getColumnCount()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/reandroid/jcommand/utils/SpreadSheet;->setColumnCount(I)V

    return-void
.end method

.method public format()Lcom/reandroid/jcommand/utils/SpreadSheet;
    .locals 2

    .line 32
    new-instance v0, Lcom/reandroid/jcommand/utils/SpreadSheet;

    invoke-direct {v0}, Lcom/reandroid/jcommand/utils/SpreadSheet;-><init>()V

    .line 33
    invoke-virtual {p0}, Lcom/reandroid/jcommand/utils/SpreadSheet;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/reandroid/jcommand/utils/SpreadSheet$Row;

    .line 34
    invoke-virtual {v1}, Lcom/reandroid/jcommand/utils/SpreadSheet$Row;->getSplitLines()Ljava/util/List;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/reandroid/jcommand/utils/SpreadSheet;->addAll(Ljava/util/Collection;)Lcom/reandroid/jcommand/utils/SpreadSheet;

    goto :goto_0

    :cond_0
    return-object v0
.end method

.method public get(I)Lcom/reandroid/jcommand/utils/SpreadSheet$Row;
    .locals 1

    if-ltz p1, :cond_0

    .line 51
    iget-object v0, p0, Lcom/reandroid/jcommand/utils/SpreadSheet;->rowList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-ge p1, v0, :cond_0

    .line 52
    iget-object p0, p0, Lcom/reandroid/jcommand/utils/SpreadSheet;->rowList:Ljava/util/List;

    invoke-interface {p0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/reandroid/jcommand/utils/SpreadSheet$Row;

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public getColumnCount()I
    .locals 2

    .line 92
    invoke-virtual {p0}, Lcom/reandroid/jcommand/utils/SpreadSheet;->iterator()Ljava/util/Iterator;

    move-result-object p0

    const/4 v0, 0x0

    :cond_0
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/reandroid/jcommand/utils/SpreadSheet$Row;

    .line 93
    invoke-virtual {v1}, Lcom/reandroid/jcommand/utils/SpreadSheet$Row;->getColumnCount()I

    move-result v1

    if-le v1, v0, :cond_0

    move v0, v1

    goto :goto_0

    :cond_1
    return v0
.end method

.method public getColumnPrintWidth(I)I
    .locals 2

    .line 133
    invoke-virtual {p0}, Lcom/reandroid/jcommand/utils/SpreadSheet;->iterator()Ljava/util/Iterator;

    move-result-object p0

    const/4 v0, 0x0

    :cond_0
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/reandroid/jcommand/utils/SpreadSheet$Row;

    .line 134
    invoke-virtual {v1, p1}, Lcom/reandroid/jcommand/utils/SpreadSheet$Row;->getColumnPrintWidth(I)I

    move-result v1

    if-le v1, v0, :cond_0

    move v0, v1

    goto :goto_0

    :cond_1
    return v0
.end method

.method public getMergedCellsWidth()I
    .locals 2

    .line 76
    invoke-virtual {p0}, Lcom/reandroid/jcommand/utils/SpreadSheet;->iterator()Ljava/util/Iterator;

    move-result-object p0

    const/4 v0, 0x0

    :cond_0
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/reandroid/jcommand/utils/SpreadSheet$Row;

    .line 77
    invoke-virtual {v1}, Lcom/reandroid/jcommand/utils/SpreadSheet$Row;->getMergedCellsWidth()I

    move-result v1

    if-le v1, v0, :cond_0

    move v0, v1

    goto :goto_0

    :cond_1
    return v0
.end method

.method public getPrintWidth()I
    .locals 2

    .line 66
    invoke-virtual {p0}, Lcom/reandroid/jcommand/utils/SpreadSheet;->iterator()Ljava/util/Iterator;

    move-result-object p0

    const/4 v0, 0x0

    :cond_0
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/reandroid/jcommand/utils/SpreadSheet$Row;

    .line 67
    invoke-virtual {v1}, Lcom/reandroid/jcommand/utils/SpreadSheet$Row;->getPrintWidth()I

    move-result v1

    if-le v1, v0, :cond_0

    move v0, v1

    goto :goto_0

    :cond_1
    return v0
.end method

.method public itemWidth(I)I
    .locals 2

    .line 123
    invoke-virtual {p0}, Lcom/reandroid/jcommand/utils/SpreadSheet;->iterator()Ljava/util/Iterator;

    move-result-object p0

    const/4 v0, 0x0

    :cond_0
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/reandroid/jcommand/utils/SpreadSheet$Row;

    .line 124
    invoke-virtual {v1, p1}, Lcom/reandroid/jcommand/utils/SpreadSheet$Row;->itemWidth(I)I

    move-result v1

    if-le v1, v0, :cond_0

    move v0, v1

    goto :goto_0

    :cond_1
    return v0
.end method

.method public iterator()Ljava/util/Iterator;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/jcommand/utils/SpreadSheet$Row;",
            ">;"
        }
    .end annotation

    .line 162
    iget-object p0, p0, Lcom/reandroid/jcommand/utils/SpreadSheet;->rowList:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public setBorderLeft(ILjava/lang/String;)V
    .locals 1

    .line 110
    invoke-virtual {p0}, Lcom/reandroid/jcommand/utils/SpreadSheet;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/jcommand/utils/SpreadSheet$Row;

    .line 111
    invoke-virtual {v0, p1, p2}, Lcom/reandroid/jcommand/utils/SpreadSheet$Row;->setBorderLeft(ILjava/lang/String;)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public setBorderRight(ILjava/lang/String;)V
    .locals 1

    .line 116
    invoke-virtual {p0}, Lcom/reandroid/jcommand/utils/SpreadSheet;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/jcommand/utils/SpreadSheet$Row;

    .line 117
    invoke-virtual {v0, p1, p2}, Lcom/reandroid/jcommand/utils/SpreadSheet$Row;->setBorderRight(ILjava/lang/String;)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public setColumnCount(I)V
    .locals 1

    .line 101
    invoke-virtual {p0}, Lcom/reandroid/jcommand/utils/SpreadSheet;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/jcommand/utils/SpreadSheet$Row;

    .line 102
    invoke-virtual {v0, p1}, Lcom/reandroid/jcommand/utils/SpreadSheet$Row;->ensureSize(I)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public setColumnWidth(II)V
    .locals 1

    .line 143
    invoke-virtual {p0}, Lcom/reandroid/jcommand/utils/SpreadSheet;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/jcommand/utils/SpreadSheet$Row;

    .line 144
    invoke-virtual {v0, p1, p2}, Lcom/reandroid/jcommand/utils/SpreadSheet$Row;->setColumnWidth(II)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public setIndent(II)V
    .locals 1

    .line 85
    invoke-virtual {p0}, Lcom/reandroid/jcommand/utils/SpreadSheet;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/jcommand/utils/SpreadSheet$Row;

    .line 86
    invoke-virtual {v0, p1, p2}, Lcom/reandroid/jcommand/utils/SpreadSheet$Row;->setIndent(II)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public size()I
    .locals 0

    .line 58
    iget-object p0, p0, Lcom/reandroid/jcommand/utils/SpreadSheet;->rowList:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result p0

    return p0
.end method

.method public toString()Ljava/lang/String;
    .locals 4

    .line 167
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 168
    invoke-virtual {p0}, Lcom/reandroid/jcommand/utils/SpreadSheet;->size()I

    move-result v1

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    if-eqz v2, :cond_0

    const/16 v3, 0xa

    .line 171
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 173
    :cond_0
    invoke-virtual {p0, v2}, Lcom/reandroid/jcommand/utils/SpreadSheet;->get(I)Lcom/reandroid/jcommand/utils/SpreadSheet$Row;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 175
    :cond_1
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
