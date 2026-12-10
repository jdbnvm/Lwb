.class public Lcom/reandroid/graphics/AndroidColor$ColorIterator;
.super Ljava/lang/Object;
.source "AndroidColor.java"

# interfaces
.implements Ljava/util/Iterator;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/reandroid/graphics/AndroidColor;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "ColorIterator"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Iterator<",
        "Lcom/reandroid/graphics/AndroidColor;",
        ">;"
    }
.end annotation


# instance fields
.field private current:Lcom/reandroid/graphics/AndroidColor;

.field private index:I

.field private lastColor:Ljava/lang/String;

.field private lastIndex:I

.field private text:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .locals 0

    .line 570
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 571
    iput-object p1, p0, Lcom/reandroid/graphics/AndroidColor$ColorIterator;->text:Ljava/lang/String;

    const/4 p1, -0x1

    .line 572
    iput p1, p0, Lcom/reandroid/graphics/AndroidColor$ColorIterator;->lastIndex:I

    return-void
.end method

.method private getNext()Lcom/reandroid/graphics/AndroidColor;
    .locals 2

    .line 633
    :goto_0
    iget-object v0, p0, Lcom/reandroid/graphics/AndroidColor$ColorIterator;->current:Lcom/reandroid/graphics/AndroidColor;

    if-nez v0, :cond_1

    invoke-direct {p0}, Lcom/reandroid/graphics/AndroidColor$ColorIterator;->nextIndex()I

    move-result v0

    const/4 v1, -0x1

    if-eq v0, v1, :cond_1

    .line 634
    iget-object v0, p0, Lcom/reandroid/graphics/AndroidColor$ColorIterator;->text:Ljava/lang/String;

    iget v1, p0, Lcom/reandroid/graphics/AndroidColor$ColorIterator;->index:I

    invoke-virtual {v0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/reandroid/graphics/AndroidColor;->decode(Ljava/lang/String;)Lcom/reandroid/graphics/AndroidColor;

    move-result-object v0

    iput-object v0, p0, Lcom/reandroid/graphics/AndroidColor$ColorIterator;->current:Lcom/reandroid/graphics/AndroidColor;

    if-eqz v0, :cond_0

    .line 636
    iget v0, p0, Lcom/reandroid/graphics/AndroidColor$ColorIterator;->index:I

    iput v0, p0, Lcom/reandroid/graphics/AndroidColor$ColorIterator;->lastIndex:I

    .line 638
    :cond_0
    iget v0, p0, Lcom/reandroid/graphics/AndroidColor$ColorIterator;->index:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/reandroid/graphics/AndroidColor$ColorIterator;->index:I

    goto :goto_0

    .line 640
    :cond_1
    iget-object p0, p0, Lcom/reandroid/graphics/AndroidColor$ColorIterator;->current:Lcom/reandroid/graphics/AndroidColor;

    return-object p0
.end method

.method private nextIndex()I
    .locals 5

    .line 620
    iget-object v0, p0, Lcom/reandroid/graphics/AndroidColor$ColorIterator;->text:Ljava/lang/String;

    const/4 v1, -0x1

    if-nez v0, :cond_0

    return v1

    .line 623
    :cond_0
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    .line 624
    :goto_0
    iget v2, p0, Lcom/reandroid/graphics/AndroidColor$ColorIterator;->index:I

    if-ge v2, v0, :cond_2

    .line 625
    iget-object v3, p0, Lcom/reandroid/graphics/AndroidColor$ColorIterator;->text:Ljava/lang/String;

    invoke-virtual {v3, v2}, Ljava/lang/String;->charAt(I)C

    move-result v2

    .line 628
    iget v3, p0, Lcom/reandroid/graphics/AndroidColor$ColorIterator;->index:I

    const/16 v4, 0x23

    if-ne v2, v4, :cond_1

    return v3

    :cond_1
    add-int/lit8 v3, v3, 0x1

    iput v3, p0, Lcom/reandroid/graphics/AndroidColor$ColorIterator;->index:I

    goto :goto_0

    :cond_2
    return v1
.end method


# virtual methods
.method public getText()Ljava/lang/String;
    .locals 0

    .line 576
    iget-object p0, p0, Lcom/reandroid/graphics/AndroidColor$ColorIterator;->text:Ljava/lang/String;

    return-object p0
.end method

.method public hasNext()Z
    .locals 0

    .line 606
    invoke-direct {p0}, Lcom/reandroid/graphics/AndroidColor$ColorIterator;->getNext()Lcom/reandroid/graphics/AndroidColor;

    move-result-object p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public next()Lcom/reandroid/graphics/AndroidColor;
    .locals 2

    .line 611
    invoke-direct {p0}, Lcom/reandroid/graphics/AndroidColor$ColorIterator;->getNext()Lcom/reandroid/graphics/AndroidColor;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 615
    invoke-virtual {v0}, Lcom/reandroid/graphics/AndroidColor;->toHexString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/reandroid/graphics/AndroidColor$ColorIterator;->lastColor:Ljava/lang/String;

    const/4 v1, 0x0

    .line 616
    iput-object v1, p0, Lcom/reandroid/graphics/AndroidColor$ColorIterator;->current:Lcom/reandroid/graphics/AndroidColor;

    return-object v0

    .line 613
    :cond_0
    new-instance p0, Ljava/util/NoSuchElementException;

    invoke-direct {p0}, Ljava/util/NoSuchElementException;-><init>()V

    throw p0
.end method

.method public bridge synthetic next()Ljava/lang/Object;
    .locals 0

    .line 562
    invoke-virtual {p0}, Lcom/reandroid/graphics/AndroidColor$ColorIterator;->next()Lcom/reandroid/graphics/AndroidColor;

    move-result-object p0

    return-object p0
.end method

.method public remove()V
    .locals 4

    .line 593
    iget-object v0, p0, Lcom/reandroid/graphics/AndroidColor$ColorIterator;->lastColor:Ljava/lang/String;

    if-nez v0, :cond_0

    return-void

    .line 597
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/graphics/AndroidColor$ColorIterator;->getText()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    .line 598
    iput-object v2, p0, Lcom/reandroid/graphics/AndroidColor$ColorIterator;->lastColor:Ljava/lang/String;

    const/4 v2, 0x0

    .line 599
    iget v3, p0, Lcom/reandroid/graphics/AndroidColor$ColorIterator;->lastIndex:I

    invoke-virtual {v1, v2, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    .line 600
    iget v3, p0, Lcom/reandroid/graphics/AndroidColor$ColorIterator;->lastIndex:I

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    add-int/2addr v3, v0

    invoke-virtual {v1, v3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    .line 601
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/reandroid/graphics/AndroidColor$ColorIterator;->text:Ljava/lang/String;

    return-void
.end method

.method public replace(Lcom/reandroid/graphics/AndroidColor;)Ljava/lang/String;
    .locals 4

    .line 579
    invoke-virtual {p0}, Lcom/reandroid/graphics/AndroidColor$ColorIterator;->getText()Ljava/lang/String;

    move-result-object v0

    if-eqz p1, :cond_0

    .line 580
    iget-object v1, p0, Lcom/reandroid/graphics/AndroidColor$ColorIterator;->lastColor:Ljava/lang/String;

    if-eqz v1, :cond_0

    const/4 v1, 0x0

    .line 583
    iget v2, p0, Lcom/reandroid/graphics/AndroidColor$ColorIterator;->lastIndex:I

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    .line 584
    iget v2, p0, Lcom/reandroid/graphics/AndroidColor$ColorIterator;->lastIndex:I

    iget-object v3, p0, Lcom/reandroid/graphics/AndroidColor$ColorIterator;->lastColor:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    add-int/2addr v2, v3

    invoke-virtual {v0, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    .line 585
    invoke-virtual {p1}, Lcom/reandroid/graphics/AndroidColor;->toHexString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/reandroid/graphics/AndroidColor$ColorIterator;->lastColor:Ljava/lang/String;

    .line 586
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget-object v1, p0, Lcom/reandroid/graphics/AndroidColor$ColorIterator;->lastColor:Ljava/lang/String;

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 587
    iput-object p1, p0, Lcom/reandroid/graphics/AndroidColor$ColorIterator;->text:Ljava/lang/String;

    return-object p1

    :cond_0
    return-object v0
.end method
