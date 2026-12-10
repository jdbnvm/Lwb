.class public Lcom/reandroid/dex/base/BlockListArray;
.super Lcom/reandroid/arsc/base/BlockArray;
.source "BlockListArray.java"

# interfaces
.implements Lcom/reandroid/arsc/base/OffsetSupplier;
.implements Lcom/reandroid/dex/base/DexArraySupplier;
.implements Lcom/reandroid/arsc/base/Creator;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Lcom/reandroid/arsc/base/Block;",
        ">",
        "Lcom/reandroid/arsc/base/BlockArray<",
        "TT;>;",
        "Lcom/reandroid/arsc/base/OffsetSupplier;",
        "Lcom/reandroid/dex/base/DexArraySupplier<",
        "TT;>;",
        "Lcom/reandroid/arsc/base/Creator<",
        "TT;>;"
    }
.end annotation


# instance fields
.field private countAndOffset:Lcom/reandroid/dex/base/IntegerPair;


# direct methods
.method public constructor <init>(Lcom/reandroid/dex/base/IntegerPair;Lcom/reandroid/arsc/base/Creator;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/base/IntegerPair;",
            "Lcom/reandroid/arsc/base/Creator<",
            "TT;>;)V"
        }
    .end annotation

    .line 35
    invoke-direct {p0, p2}, Lcom/reandroid/arsc/base/BlockArray;-><init>(Lcom/reandroid/arsc/base/Creator;)V

    .line 36
    iput-object p1, p0, Lcom/reandroid/dex/base/BlockListArray;->countAndOffset:Lcom/reandroid/dex/base/IntegerPair;

    return-void
.end method

.method private isDexHeaderArray()Z
    .locals 1

    const/4 v0, 0x0

    .line 107
    invoke-virtual {p0, v0}, Lcom/reandroid/dex/base/BlockListArray;->get(I)Lcom/reandroid/arsc/base/Block;

    move-result-object p0

    instance-of p0, p0, Lcom/reandroid/dex/header/DexHeader;

    return p0
.end method

.method private positionItem(Lcom/reandroid/arsc/base/Block;Lcom/reandroid/arsc/io/BlockReader;)V
    .locals 0

    .line 94
    instance-of p0, p1, Lcom/reandroid/dex/base/PositionedItem;

    if-nez p0, :cond_0

    return-void

    .line 97
    :cond_0
    check-cast p1, Lcom/reandroid/dex/base/PositionedItem;

    .line 98
    invoke-virtual {p2}, Lcom/reandroid/arsc/io/BlockReader;->getPosition()I

    move-result p0

    invoke-interface {p1, p0}, Lcom/reandroid/dex/base/PositionedItem;->setPosition(I)V

    return-void
.end method

.method private skipReading(Lcom/reandroid/dex/base/IntegerPair;Lcom/reandroid/arsc/io/BlockReader;)Z
    .locals 1

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return v0

    .line 73
    :cond_0
    invoke-interface {p1}, Lcom/reandroid/dex/base/IntegerPair;->getSecond()Lcom/reandroid/arsc/item/IntegerReference;

    move-result-object p1

    if-eqz p1, :cond_2

    .line 75
    invoke-interface {p1}, Lcom/reandroid/arsc/item/IntegerReference;->get()I

    move-result p1

    .line 76
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/base/BlockListArray;->isValidOffset(I)Z

    move-result p0

    if-nez p0, :cond_1

    const/4 p0, 0x1

    return p0

    .line 79
    :cond_1
    invoke-virtual {p2, p1}, Lcom/reandroid/arsc/io/BlockReader;->seek(I)V

    :cond_2
    return v0
.end method


# virtual methods
.method public addCountAndOffset(Lcom/reandroid/dex/base/IntegerPair;)V
    .locals 1

    .line 54
    iget-object v0, p0, Lcom/reandroid/dex/base/BlockListArray;->countAndOffset:Lcom/reandroid/dex/base/IntegerPair;

    invoke-static {v0, p1}, Lcom/reandroid/dex/base/ParallelIntegerPair;->combine(Lcom/reandroid/dex/base/IntegerPair;Lcom/reandroid/dex/base/IntegerPair;)Lcom/reandroid/dex/base/IntegerPair;

    move-result-object p1

    iput-object p1, p0, Lcom/reandroid/dex/base/BlockListArray;->countAndOffset:Lcom/reandroid/dex/base/IntegerPair;

    return-void
.end method

.method public countBytes()I
    .locals 2

    .line 40
    invoke-virtual {p0}, Lcom/reandroid/dex/base/BlockListArray;->getFirst()Lcom/reandroid/arsc/base/Block;

    move-result-object v0

    .line 41
    instance-of v1, v0, Lcom/reandroid/dex/base/FixedSizeBlock;

    if-eqz v1, :cond_0

    .line 42
    invoke-virtual {v0}, Lcom/reandroid/arsc/base/Block;->countBytes()I

    move-result v0

    invoke-virtual {p0}, Lcom/reandroid/dex/base/BlockListArray;->getCount()I

    move-result p0

    mul-int/2addr v0, p0

    return v0

    .line 44
    :cond_0
    invoke-super {p0}, Lcom/reandroid/arsc/base/BlockArray;->countBytes()I

    move-result p0

    return p0
.end method

.method public getCountAndOffset()Lcom/reandroid/dex/base/IntegerPair;
    .locals 0

    .line 51
    iget-object p0, p0, Lcom/reandroid/dex/base/BlockListArray;->countAndOffset:Lcom/reandroid/dex/base/IntegerPair;

    return-object p0
.end method

.method public getOffsetReference()Lcom/reandroid/arsc/item/IntegerReference;
    .locals 0

    .line 48
    invoke-virtual {p0}, Lcom/reandroid/dex/base/BlockListArray;->getCountAndOffset()Lcom/reandroid/dex/base/IntegerPair;

    move-result-object p0

    invoke-interface {p0}, Lcom/reandroid/dex/base/IntegerPair;->getSecond()Lcom/reandroid/arsc/item/IntegerReference;

    move-result-object p0

    return-object p0
.end method

.method protected isValidOffset(I)Z
    .locals 0

    if-nez p1, :cond_0

    .line 102
    invoke-direct {p0}, Lcom/reandroid/dex/base/BlockListArray;->isDexHeaderArray()Z

    move-result p0

    return p0

    :cond_0
    if-lez p1, :cond_1

    const/4 p0, 0x1

    return p0

    :cond_1
    const/4 p0, 0x0

    return p0
.end method

.method public newInstance()Lcom/reandroid/arsc/base/Block;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TT;"
        }
    .end annotation

    .line 121
    invoke-virtual {p0}, Lcom/reandroid/dex/base/BlockListArray;->getCreator()Lcom/reandroid/arsc/base/Creator;

    move-result-object p0

    invoke-interface {p0}, Lcom/reandroid/arsc/base/Creator;->newInstance()Lcom/reandroid/arsc/base/Block;

    move-result-object p0

    return-object p0
.end method

.method public onReadBytes(Lcom/reandroid/arsc/io/BlockReader;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 58
    invoke-virtual {p0}, Lcom/reandroid/dex/base/BlockListArray;->getCountAndOffset()Lcom/reandroid/dex/base/IntegerPair;

    move-result-object v0

    .line 59
    invoke-direct {p0, v0, p1}, Lcom/reandroid/dex/base/BlockListArray;->skipReading(Lcom/reandroid/dex/base/IntegerPair;Lcom/reandroid/arsc/io/BlockReader;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 62
    :cond_0
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/base/BlockListArray;->readChildes(Lcom/reandroid/arsc/io/BlockReader;)V

    .line 63
    invoke-virtual {p0}, Lcom/reandroid/dex/base/BlockListArray;->trimToSize()V

    return-void
.end method

.method protected onRefreshed()V
    .locals 0

    .line 111
    invoke-virtual {p0}, Lcom/reandroid/dex/base/BlockListArray;->updateCount()V

    .line 112
    invoke-super {p0}, Lcom/reandroid/arsc/base/BlockArray;->onRefreshed()V

    return-void
.end method

.method public readChild(Lcom/reandroid/arsc/io/BlockReader;Lcom/reandroid/arsc/base/Block;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/arsc/io/BlockReader;",
            "TT;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 66
    invoke-direct {p0, p2, p1}, Lcom/reandroid/dex/base/BlockListArray;->positionItem(Lcom/reandroid/arsc/base/Block;Lcom/reandroid/arsc/io/BlockReader;)V

    .line 67
    invoke-virtual {p2, p1}, Lcom/reandroid/arsc/base/Block;->readBytes(Lcom/reandroid/arsc/io/BlockReader;)V

    return-void
.end method

.method public readChildes(Lcom/reandroid/arsc/io/BlockReader;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 85
    iget-object v0, p0, Lcom/reandroid/dex/base/BlockListArray;->countAndOffset:Lcom/reandroid/dex/base/IntegerPair;

    invoke-interface {v0}, Lcom/reandroid/dex/base/IntegerPair;->getFirst()Lcom/reandroid/arsc/item/IntegerReference;

    move-result-object v0

    invoke-interface {v0}, Lcom/reandroid/arsc/item/IntegerReference;->get()I

    move-result v0

    .line 86
    invoke-virtual {p0, v0}, Lcom/reandroid/dex/base/BlockListArray;->setSize(I)V

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_0

    .line 88
    invoke-virtual {p0, v1}, Lcom/reandroid/dex/base/BlockListArray;->get(I)Lcom/reandroid/arsc/base/Block;

    move-result-object v2

    .line 89
    invoke-virtual {p0, p1, v2}, Lcom/reandroid/dex/base/BlockListArray;->readChild(Lcom/reandroid/arsc/io/BlockReader;Lcom/reandroid/arsc/base/Block;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 91
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/dex/base/BlockListArray;->onChanged()V

    return-void
.end method

.method protected updateCount()V
    .locals 1

    .line 115
    invoke-virtual {p0}, Lcom/reandroid/dex/base/BlockListArray;->getCountAndOffset()Lcom/reandroid/dex/base/IntegerPair;

    move-result-object v0

    invoke-interface {v0}, Lcom/reandroid/dex/base/IntegerPair;->getFirst()Lcom/reandroid/arsc/item/IntegerReference;

    move-result-object v0

    .line 116
    invoke-virtual {p0}, Lcom/reandroid/dex/base/BlockListArray;->size()I

    move-result p0

    invoke-interface {v0, p0}, Lcom/reandroid/arsc/item/IntegerReference;->set(I)V

    return-void
.end method
