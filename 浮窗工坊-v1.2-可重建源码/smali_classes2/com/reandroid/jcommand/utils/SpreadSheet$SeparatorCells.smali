.class public Lcom/reandroid/jcommand/utils/SpreadSheet$SeparatorCells;
.super Lcom/reandroid/jcommand/utils/SpreadSheet$MergedCells;
.source "SpreadSheet.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/reandroid/jcommand/utils/SpreadSheet;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "SeparatorCells"
.end annotation


# instance fields
.field private mChar:C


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

    .line 736
    invoke-direct {p0, p1}, Lcom/reandroid/jcommand/utils/SpreadSheet$MergedCells;-><init>(Ljava/util/List;)V

    const/16 p1, 0x5f

    .line 733
    iput-char p1, p0, Lcom/reandroid/jcommand/utils/SpreadSheet$SeparatorCells;->mChar:C

    return-void
.end method


# virtual methods
.method public bridge synthetic copyOf(Ljava/lang/Object;)Lcom/reandroid/jcommand/utils/SpreadSheet$Cell;
    .locals 0

    .line 731
    invoke-virtual {p0, p1}, Lcom/reandroid/jcommand/utils/SpreadSheet$SeparatorCells;->copyOf(Ljava/lang/Object;)Lcom/reandroid/jcommand/utils/SpreadSheet$MergedCells;

    move-result-object p0

    return-object p0
.end method

.method public copyOf(Ljava/lang/Object;)Lcom/reandroid/jcommand/utils/SpreadSheet$MergedCells;
    .locals 0

    .line 749
    invoke-super {p0, p1}, Lcom/reandroid/jcommand/utils/SpreadSheet$MergedCells;->copyOf(Ljava/lang/Object;)Lcom/reandroid/jcommand/utils/SpreadSheet$MergedCells;

    move-result-object p1

    check-cast p1, Lcom/reandroid/jcommand/utils/SpreadSheet$SeparatorCells;

    .line 750
    invoke-virtual {p0}, Lcom/reandroid/jcommand/utils/SpreadSheet$SeparatorCells;->getChar()C

    move-result p0

    invoke-virtual {p1, p0}, Lcom/reandroid/jcommand/utils/SpreadSheet$SeparatorCells;->setChar(C)V

    return-object p1
.end method

.method bridge synthetic createNew(Ljava/util/List;)Lcom/reandroid/jcommand/utils/SpreadSheet$MergedCells;
    .locals 0

    .line 731
    invoke-virtual {p0, p1}, Lcom/reandroid/jcommand/utils/SpreadSheet$SeparatorCells;->createNew(Ljava/util/List;)Lcom/reandroid/jcommand/utils/SpreadSheet$SeparatorCells;

    move-result-object p0

    return-object p0
.end method

.method createNew(Ljava/util/List;)Lcom/reandroid/jcommand/utils/SpreadSheet$SeparatorCells;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/reandroid/jcommand/utils/SpreadSheet$Cell;",
            ">;)",
            "Lcom/reandroid/jcommand/utils/SpreadSheet$SeparatorCells;"
        }
    .end annotation

    .line 756
    new-instance p0, Lcom/reandroid/jcommand/utils/SpreadSheet$SeparatorCells;

    invoke-direct {p0, p1}, Lcom/reandroid/jcommand/utils/SpreadSheet$SeparatorCells;-><init>(Ljava/util/List;)V

    return-object p0
.end method

.method public getChar()C
    .locals 0

    .line 740
    iget-char p0, p0, Lcom/reandroid/jcommand/utils/SpreadSheet$SeparatorCells;->mChar:C

    return p0
.end method

.method public setChar(C)V
    .locals 0

    .line 744
    iput-char p1, p0, Lcom/reandroid/jcommand/utils/SpreadSheet$SeparatorCells;->mChar:C

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 3

    .line 761
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lcom/reandroid/jcommand/utils/SpreadSheet$SeparatorCells;->getBorderLeft()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Lcom/reandroid/jcommand/utils/SpreadSheet$SeparatorCells;->getChar()C

    move-result v1

    invoke-virtual {p0}, Lcom/reandroid/jcommand/utils/SpreadSheet$SeparatorCells;->getColumnWidth()I

    move-result v2

    invoke-static {v1, v2}, Lcom/reandroid/jcommand/utils/SpreadSheet;->fill(CI)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Lcom/reandroid/jcommand/utils/SpreadSheet$SeparatorCells;->getBorderRight()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
