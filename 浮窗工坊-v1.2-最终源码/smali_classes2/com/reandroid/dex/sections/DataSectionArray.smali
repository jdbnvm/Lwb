.class public Lcom/reandroid/dex/sections/DataSectionArray;
.super Lcom/reandroid/dex/sections/SectionArray;
.source "DataSectionArray.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Lcom/reandroid/dex/data/DataItem;",
        ">",
        "Lcom/reandroid/dex/sections/SectionArray<",
        "TT;>;"
    }
.end annotation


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

    .line 29
    invoke-direct {p0, p1, p2}, Lcom/reandroid/dex/sections/SectionArray;-><init>(Lcom/reandroid/dex/base/IntegerPair;Lcom/reandroid/arsc/base/Creator;)V

    return-void
.end method

.method private binaryOffsetSearch(I)Lcom/reandroid/dex/data/DataItem;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)TT;"
        }
    .end annotation

    .line 48
    invoke-virtual {p0}, Lcom/reandroid/dex/sections/DataSectionArray;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    const/4 v1, 0x0

    :goto_0
    if-lt v0, v1, :cond_2

    sub-int v2, v0, v1

    .line 50
    div-int/lit8 v2, v2, 0x2

    add-int/2addr v2, v1

    .line 51
    invoke-virtual {p0, v2}, Lcom/reandroid/dex/sections/DataSectionArray;->get(I)Lcom/reandroid/arsc/base/Block;

    move-result-object v3

    check-cast v3, Lcom/reandroid/dex/data/DataItem;

    .line 52
    invoke-virtual {v3}, Lcom/reandroid/dex/data/DataItem;->getOffset()I

    move-result v4

    if-ne v4, p1, :cond_0

    return-object v3

    :cond_0
    if-ge v4, p1, :cond_1

    add-int/lit8 v2, v2, 0x1

    move v1, v2

    goto :goto_0

    :cond_1
    add-int/lit8 v2, v2, -0x1

    move v0, v2

    goto :goto_0

    :cond_2
    const/4 p0, 0x0

    return-object p0
.end method

.method private lazyOffsetSearch(I)Lcom/reandroid/dex/data/DataItem;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)TT;"
        }
    .end annotation

    .line 65
    invoke-virtual {p0}, Lcom/reandroid/dex/sections/DataSectionArray;->size()I

    move-result v0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_1

    .line 67
    invoke-virtual {p0, v1}, Lcom/reandroid/dex/sections/DataSectionArray;->get(I)Lcom/reandroid/arsc/base/Block;

    move-result-object v2

    check-cast v2, Lcom/reandroid/dex/data/DataItem;

    .line 68
    invoke-virtual {v2}, Lcom/reandroid/dex/data/DataItem;->getOffset()I

    move-result v3

    if-ne p1, v3, :cond_0

    return-object v2

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method


# virtual methods
.method public getAt(I)Lcom/reandroid/dex/data/DataItem;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)TT;"
        }
    .end annotation

    if-gtz p1, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 36
    :cond_0
    invoke-direct {p0, p1}, Lcom/reandroid/dex/sections/DataSectionArray;->binaryOffsetSearch(I)Lcom/reandroid/dex/data/DataItem;

    move-result-object v0

    if-nez v0, :cond_1

    .line 40
    invoke-direct {p0, p1}, Lcom/reandroid/dex/sections/DataSectionArray;->lazyOffsetSearch(I)Lcom/reandroid/dex/data/DataItem;

    move-result-object p0

    return-object p0

    :cond_1
    return-object v0
.end method

.method public bridge synthetic onPreRemove(Lcom/reandroid/arsc/base/Block;)V
    .locals 0

    .line 26
    check-cast p1, Lcom/reandroid/dex/data/DataItem;

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/sections/DataSectionArray;->onPreRemove(Lcom/reandroid/dex/data/DataItem;)V

    return-void
.end method

.method public bridge synthetic onPreRemove(Lcom/reandroid/dex/common/SectionItem;)V
    .locals 0

    .line 26
    check-cast p1, Lcom/reandroid/dex/data/DataItem;

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/sections/DataSectionArray;->onPreRemove(Lcom/reandroid/dex/data/DataItem;)V

    return-void
.end method

.method public onPreRemove(Lcom/reandroid/dex/data/DataItem;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)V"
        }
    .end annotation

    .line 84
    invoke-super {p0, p1}, Lcom/reandroid/dex/sections/SectionArray;->onPreRemove(Lcom/reandroid/dex/common/SectionItem;)V

    .line 85
    invoke-virtual {p1}, Lcom/reandroid/dex/data/DataItem;->getOffsetReference()Lcom/reandroid/arsc/item/IntegerReference;

    move-result-object p0

    if-eqz p0, :cond_0

    const/4 p1, 0x0

    .line 87
    invoke-interface {p0, p1}, Lcom/reandroid/arsc/item/IntegerReference;->set(I)V

    :cond_0
    return-void
.end method

.method public bridge synthetic readChild(Lcom/reandroid/arsc/io/BlockReader;Lcom/reandroid/arsc/base/Block;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 26
    check-cast p2, Lcom/reandroid/dex/data/DataItem;

    invoke-virtual {p0, p1, p2}, Lcom/reandroid/dex/sections/DataSectionArray;->readChild(Lcom/reandroid/arsc/io/BlockReader;Lcom/reandroid/dex/data/DataItem;)V

    return-void
.end method

.method public readChild(Lcom/reandroid/arsc/io/BlockReader;Lcom/reandroid/dex/data/DataItem;)V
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

    .line 77
    invoke-virtual {p1}, Lcom/reandroid/arsc/io/BlockReader;->getPosition()I

    move-result p0

    .line 78
    invoke-virtual {p2, p0}, Lcom/reandroid/dex/data/DataItem;->setPosition(I)V

    .line 79
    invoke-virtual {p2, p1}, Lcom/reandroid/dex/data/DataItem;->onReadBytes(Lcom/reandroid/arsc/io/BlockReader;)V

    return-void
.end method
