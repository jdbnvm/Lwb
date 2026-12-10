.class public Lcom/reandroid/dex/dexopt/BooleanList;
.super Lcom/reandroid/arsc/container/CountedBlockList;
.source "BooleanList.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/reandroid/arsc/container/CountedBlockList<",
        "Lcom/reandroid/dex/dexopt/BooleanBit;",
        ">;"
    }
.end annotation


# direct methods
.method public constructor <init>(Lcom/reandroid/arsc/item/IntegerReference;)V
    .locals 1

    .line 30
    sget-object v0, Lcom/reandroid/dex/dexopt/BooleanBit;->CREATOR:Lcom/reandroid/arsc/base/Creator;

    invoke-direct {p0, v0, p1}, Lcom/reandroid/arsc/container/CountedBlockList;-><init>(Lcom/reandroid/arsc/base/Creator;Lcom/reandroid/arsc/item/IntegerReference;)V

    return-void
.end method


# virtual methods
.method public countBytes()I
    .locals 0

    .line 35
    invoke-virtual {p0}, Lcom/reandroid/dex/dexopt/BooleanList;->size()I

    move-result p0

    invoke-static {p0}, Lcom/reandroid/dex/dexopt/BitItem;->bitsToBytes(I)I

    move-result p0

    return p0
.end method

.method public getBytes()[B
    .locals 4

    .line 40
    invoke-virtual {p0}, Lcom/reandroid/dex/dexopt/BooleanList;->size()I

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 42
    new-array p0, v1, [B

    return-object p0

    .line 44
    :cond_0
    new-instance v2, Lcom/reandroid/dex/dexopt/BitItem;

    invoke-direct {v2, v0}, Lcom/reandroid/dex/dexopt/BitItem;-><init>(I)V

    :goto_0
    if-ge v1, v0, :cond_1

    .line 46
    invoke-virtual {p0, v1}, Lcom/reandroid/dex/dexopt/BooleanList;->get(I)Lcom/reandroid/arsc/base/Block;

    move-result-object v3

    check-cast v3, Lcom/reandroid/dex/dexopt/BooleanBit;

    invoke-virtual {v3}, Lcom/reandroid/dex/dexopt/BooleanBit;->get()Z

    move-result v3

    invoke-virtual {v2, v1, v3}, Lcom/reandroid/dex/dexopt/BitItem;->set(IZ)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 48
    :cond_1
    invoke-virtual {v2}, Lcom/reandroid/dex/dexopt/BitItem;->getBytes()[B

    move-result-object p0

    return-object p0
.end method

.method public onCountUpTo(Lcom/reandroid/arsc/base/BlockCounter;)V
    .locals 3

    .line 89
    iget-boolean v0, p1, Lcom/reandroid/arsc/base/BlockCounter;->FOUND:Z

    if-eqz v0, :cond_0

    return-void

    .line 92
    :cond_0
    invoke-virtual {p1, p0}, Lcom/reandroid/arsc/base/BlockCounter;->setCurrent(Lcom/reandroid/arsc/base/Block;)V

    .line 93
    iget-object v0, p1, Lcom/reandroid/arsc/base/BlockCounter;->END:Lcom/reandroid/arsc/base/Block;

    const/4 v1, 0x1

    if-ne v0, p0, :cond_1

    .line 94
    iput-boolean v1, p1, Lcom/reandroid/arsc/base/BlockCounter;->FOUND:Z

    return-void

    .line 97
    :cond_1
    iget-object v0, p1, Lcom/reandroid/arsc/base/BlockCounter;->END:Lcom/reandroid/arsc/base/Block;

    if-eqz v0, :cond_2

    .line 98
    invoke-virtual {v0}, Lcom/reandroid/arsc/base/Block;->getIndex()I

    move-result v2

    invoke-virtual {p0, v2}, Lcom/reandroid/dex/dexopt/BooleanList;->get(I)Lcom/reandroid/arsc/base/Block;

    move-result-object v2

    if-ne v2, v0, :cond_2

    .line 99
    invoke-virtual {v0}, Lcom/reandroid/arsc/base/Block;->getIndex()I

    move-result p0

    invoke-static {p0}, Lcom/reandroid/dex/dexopt/BitItem;->bitsToBytes(I)I

    move-result p0

    invoke-virtual {p1, p0}, Lcom/reandroid/arsc/base/BlockCounter;->addCount(I)V

    .line 100
    invoke-virtual {p1, v0}, Lcom/reandroid/arsc/base/BlockCounter;->setCurrent(Lcom/reandroid/arsc/base/Block;)V

    .line 101
    iput-boolean v1, p1, Lcom/reandroid/arsc/base/BlockCounter;->FOUND:Z

    return-void

    .line 104
    :cond_2
    invoke-virtual {p0}, Lcom/reandroid/dex/dexopt/BooleanList;->countBytes()I

    move-result p0

    invoke-virtual {p1, p0}, Lcom/reandroid/arsc/base/BlockCounter;->addCount(I)V

    return-void
.end method

.method protected onReadBytes(Lcom/reandroid/arsc/io/BlockReader;)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 70
    invoke-virtual {p0}, Lcom/reandroid/dex/dexopt/BooleanList;->getCountReference()Lcom/reandroid/arsc/item/IntegerReference;

    move-result-object v0

    invoke-interface {v0}, Lcom/reandroid/arsc/item/IntegerReference;->get()I

    move-result v0

    .line 71
    invoke-virtual {p0, v0}, Lcom/reandroid/dex/dexopt/BooleanList;->setSize(I)V

    .line 72
    new-instance v1, Lcom/reandroid/dex/dexopt/BitItem;

    invoke-direct {v1, v0}, Lcom/reandroid/dex/dexopt/BitItem;-><init>(I)V

    .line 73
    invoke-virtual {v1, p1}, Lcom/reandroid/dex/dexopt/BitItem;->onReadBytes(Lcom/reandroid/arsc/io/BlockReader;)V

    const/4 p1, 0x0

    :goto_0
    if-ge p1, v0, :cond_0

    .line 75
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/dexopt/BooleanList;->get(I)Lcom/reandroid/arsc/base/Block;

    move-result-object v2

    check-cast v2, Lcom/reandroid/dex/dexopt/BooleanBit;

    invoke-virtual {v1, p1}, Lcom/reandroid/dex/dexopt/BitItem;->get(I)Z

    move-result v3

    invoke-virtual {v2, v3}, Lcom/reandroid/dex/dexopt/BooleanBit;->set(Z)V

    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method protected onWriteBytes(Ljava/io/OutputStream;)I
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 81
    invoke-virtual {p0}, Lcom/reandroid/dex/dexopt/BooleanList;->getBytes()[B

    move-result-object p0

    .line 82
    array-length v0, p0

    const/4 v1, 0x0

    .line 83
    invoke-virtual {p1, p0, v1, v0}, Ljava/io/OutputStream;->write([BII)V

    return v0
.end method

.method public readFrom(Lcom/reandroid/dex/dexopt/BitItem;I)I
    .locals 4

    .line 52
    invoke-virtual {p0}, Lcom/reandroid/dex/dexopt/BooleanList;->size()I

    move-result v0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_0

    .line 54
    invoke-virtual {p0, v1}, Lcom/reandroid/dex/dexopt/BooleanList;->get(I)Lcom/reandroid/arsc/base/Block;

    move-result-object v2

    check-cast v2, Lcom/reandroid/dex/dexopt/BooleanBit;

    invoke-virtual {p1, p2}, Lcom/reandroid/dex/dexopt/BitItem;->get(I)Z

    move-result v3

    invoke-virtual {v2, v3}, Lcom/reandroid/dex/dexopt/BooleanBit;->set(Z)V

    add-int/lit8 p2, p2, 0x1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return p2
.end method

.method public writeTo(Lcom/reandroid/dex/dexopt/BitItem;I)I
    .locals 3

    .line 60
    invoke-virtual {p0}, Lcom/reandroid/dex/dexopt/BooleanList;->size()I

    move-result v0

    add-int v1, p2, v0

    .line 61
    invoke-virtual {p1, v1}, Lcom/reandroid/dex/dexopt/BitItem;->ensureBitsLength(I)V

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_0

    .line 63
    invoke-virtual {p0, v1}, Lcom/reandroid/dex/dexopt/BooleanList;->get(I)Lcom/reandroid/arsc/base/Block;

    move-result-object v2

    check-cast v2, Lcom/reandroid/dex/dexopt/BooleanBit;

    invoke-virtual {v2}, Lcom/reandroid/dex/dexopt/BooleanBit;->get()Z

    move-result v2

    invoke-virtual {p1, p2, v2}, Lcom/reandroid/dex/dexopt/BitItem;->set(IZ)V

    add-int/lit8 p2, p2, 0x1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return p2
.end method
