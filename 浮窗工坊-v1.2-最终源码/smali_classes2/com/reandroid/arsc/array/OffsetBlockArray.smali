.class public abstract Lcom/reandroid/arsc/array/OffsetBlockArray;
.super Lcom/reandroid/arsc/base/BlockArray;
.source "OffsetBlockArray.java"

# interfaces
.implements Lcom/reandroid/arsc/io/BlockLoad;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Lcom/reandroid/arsc/base/Block;",
        ">",
        "Lcom/reandroid/arsc/base/BlockArray<",
        "TT;>;",
        "Lcom/reandroid/arsc/io/BlockLoad;"
    }
.end annotation


# instance fields
.field private final alignItem:Lcom/reandroid/arsc/item/AlignItem;

.field private final countReference:Lcom/reandroid/arsc/item/IntegerReference;

.field private final mOffsetArray:Lcom/reandroid/arsc/array/OffsetArray;

.field private final startReference:Lcom/reandroid/arsc/item/IntegerReference;


# direct methods
.method public constructor <init>(Lcom/reandroid/arsc/array/OffsetArray;Lcom/reandroid/arsc/item/IntegerReference;Lcom/reandroid/arsc/item/IntegerReference;)V
    .locals 0

    .line 38
    invoke-direct {p0}, Lcom/reandroid/arsc/base/BlockArray;-><init>()V

    .line 39
    iput-object p1, p0, Lcom/reandroid/arsc/array/OffsetBlockArray;->mOffsetArray:Lcom/reandroid/arsc/array/OffsetArray;

    .line 40
    iput-object p2, p0, Lcom/reandroid/arsc/array/OffsetBlockArray;->countReference:Lcom/reandroid/arsc/item/IntegerReference;

    .line 41
    iput-object p3, p0, Lcom/reandroid/arsc/array/OffsetBlockArray;->startReference:Lcom/reandroid/arsc/item/IntegerReference;

    .line 42
    new-instance p1, Lcom/reandroid/arsc/item/AlignItem;

    invoke-direct {p1}, Lcom/reandroid/arsc/item/AlignItem;-><init>()V

    iput-object p1, p0, Lcom/reandroid/arsc/array/OffsetBlockArray;->alignItem:Lcom/reandroid/arsc/item/AlignItem;

    .line 43
    instance-of p1, p2, Lcom/reandroid/arsc/base/Block;

    if-eqz p1, :cond_0

    .line 44
    check-cast p2, Lcom/reandroid/arsc/base/Block;

    invoke-virtual {p2, p0}, Lcom/reandroid/arsc/base/Block;->setBlockLoad(Lcom/reandroid/arsc/io/BlockLoad;)V

    :cond_0
    return-void
.end method

.method private calculateOffsets()V
    .locals 7

    .line 105
    invoke-virtual {p0}, Lcom/reandroid/arsc/array/OffsetBlockArray;->size()I

    move-result v0

    .line 106
    invoke-virtual {p0}, Lcom/reandroid/arsc/array/OffsetBlockArray;->getOffsetArray()Lcom/reandroid/arsc/array/OffsetArray;

    move-result-object v1

    .line 107
    invoke-interface {v1, v0}, Lcom/reandroid/arsc/array/OffsetArray;->setSize(I)V

    if-eqz v0, :cond_1

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-ge v2, v0, :cond_1

    .line 113
    invoke-virtual {p0, v2}, Lcom/reandroid/arsc/array/OffsetBlockArray;->get(I)Lcom/reandroid/arsc/base/Block;

    move-result-object v4

    if-eqz v4, :cond_0

    .line 115
    invoke-virtual {v4}, Lcom/reandroid/arsc/base/Block;->isNull()Z

    move-result v5

    if-nez v5, :cond_0

    .line 119
    invoke-virtual {v4}, Lcom/reandroid/arsc/base/Block;->countBytes()I

    move-result v4

    add-int/2addr v4, v3

    goto :goto_1

    :cond_0
    const/4 v4, -0x1

    move v6, v4

    move v4, v3

    move v3, v6

    .line 121
    :goto_1
    invoke-interface {v1, v2, v3}, Lcom/reandroid/arsc/array/OffsetArray;->setOffset(II)V

    add-int/lit8 v2, v2, 0x1

    move v3, v4

    goto :goto_0

    :cond_1
    return-void
.end method

.method private getZeroPosition()I
    .locals 0

    .line 188
    iget-object p0, p0, Lcom/reandroid/arsc/array/OffsetBlockArray;->startReference:Lcom/reandroid/arsc/item/IntegerReference;

    invoke-interface {p0}, Lcom/reandroid/arsc/item/IntegerReference;->get()I

    move-result p0

    if-gez p0, :cond_0

    const/4 p0, 0x0

    :cond_0
    return p0
.end method

.method private refreshStart()V
    .locals 2

    .line 132
    invoke-virtual {p0}, Lcom/reandroid/arsc/array/OffsetBlockArray;->size()I

    move-result v0

    if-nez v0, :cond_0

    .line 134
    iget-object v0, p0, Lcom/reandroid/arsc/array/OffsetBlockArray;->startReference:Lcom/reandroid/arsc/item/IntegerReference;

    const/4 v1, 0x0

    invoke-interface {v0, v1}, Lcom/reandroid/arsc/item/IntegerReference;->set(I)V

    .line 135
    iget-object p0, p0, Lcom/reandroid/arsc/array/OffsetBlockArray;->alignItem:Lcom/reandroid/arsc/item/AlignItem;

    invoke-virtual {p0}, Lcom/reandroid/arsc/item/AlignItem;->clear()V

    return-void

    .line 138
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/arsc/array/OffsetBlockArray;->getParent()Lcom/reandroid/arsc/base/Block;

    move-result-object v0

    if-nez v0, :cond_1

    return-void

    .line 142
    :cond_1
    invoke-virtual {v0, p0}, Lcom/reandroid/arsc/base/Block;->countUpTo(Lcom/reandroid/arsc/base/Block;)I

    move-result v0

    .line 143
    iget-object p0, p0, Lcom/reandroid/arsc/array/OffsetBlockArray;->startReference:Lcom/reandroid/arsc/item/IntegerReference;

    invoke-interface {p0, v0}, Lcom/reandroid/arsc/item/IntegerReference;->set(I)V

    return-void
.end method


# virtual methods
.method public clear()V
    .locals 2

    .line 52
    invoke-super {p0}, Lcom/reandroid/arsc/base/BlockArray;->clear()V

    .line 53
    iget-object v0, p0, Lcom/reandroid/arsc/array/OffsetBlockArray;->mOffsetArray:Lcom/reandroid/arsc/array/OffsetArray;

    invoke-interface {v0}, Lcom/reandroid/arsc/array/OffsetArray;->clear()V

    .line 54
    iget-object v0, p0, Lcom/reandroid/arsc/array/OffsetBlockArray;->startReference:Lcom/reandroid/arsc/item/IntegerReference;

    const/4 v1, 0x0

    invoke-interface {v0, v1}, Lcom/reandroid/arsc/item/IntegerReference;->set(I)V

    .line 55
    iget-object v0, p0, Lcom/reandroid/arsc/array/OffsetBlockArray;->countReference:Lcom/reandroid/arsc/item/IntegerReference;

    invoke-interface {v0, v1}, Lcom/reandroid/arsc/item/IntegerReference;->set(I)V

    .line 56
    iget-object p0, p0, Lcom/reandroid/arsc/array/OffsetBlockArray;->alignItem:Lcom/reandroid/arsc/item/AlignItem;

    invoke-virtual {p0}, Lcom/reandroid/arsc/item/AlignItem;->clear()V

    return-void
.end method

.method public countBytes()I
    .locals 1

    .line 66
    invoke-super {p0}, Lcom/reandroid/arsc/base/BlockArray;->countBytes()I

    move-result v0

    .line 67
    invoke-virtual {p0}, Lcom/reandroid/arsc/array/OffsetBlockArray;->getAlignItem()Lcom/reandroid/arsc/item/AlignItem;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/arsc/item/AlignItem;->countBytes()I

    move-result p0

    add-int/2addr v0, p0

    return v0
.end method

.method protected getAlignItem()Lcom/reandroid/arsc/item/AlignItem;
    .locals 0

    .line 62
    iget-object p0, p0, Lcom/reandroid/arsc/array/OffsetBlockArray;->alignItem:Lcom/reandroid/arsc/item/AlignItem;

    return-object p0
.end method

.method public getBytes()[B
    .locals 1

    .line 80
    invoke-super {p0}, Lcom/reandroid/arsc/base/BlockArray;->getBytes()[B

    move-result-object v0

    if-nez v0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 84
    :cond_0
    iget-object p0, p0, Lcom/reandroid/arsc/array/OffsetBlockArray;->alignItem:Lcom/reandroid/arsc/item/AlignItem;

    invoke-virtual {p0}, Lcom/reandroid/arsc/item/AlignItem;->getBytes()[B

    move-result-object p0

    .line 85
    invoke-static {v0, p0}, Lcom/reandroid/arsc/array/OffsetBlockArray;->addBytes([B[B)[B

    move-result-object p0

    return-object p0
.end method

.method getOffsetArray()Lcom/reandroid/arsc/array/OffsetArray;
    .locals 0

    .line 59
    iget-object p0, p0, Lcom/reandroid/arsc/array/OffsetBlockArray;->mOffsetArray:Lcom/reandroid/arsc/array/OffsetArray;

    return-object p0
.end method

.method public isEmpty()Z
    .locals 0

    .line 48
    invoke-virtual {p0}, Lcom/reandroid/arsc/array/OffsetBlockArray;->size()I

    move-result p0

    if-nez p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public onBlockLoaded(Lcom/reandroid/arsc/io/BlockReader;Lcom/reandroid/arsc/base/Block;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 196
    iget-object p1, p0, Lcom/reandroid/arsc/array/OffsetBlockArray;->countReference:Lcom/reandroid/arsc/item/IntegerReference;

    if-ne p2, p1, :cond_0

    .line 197
    invoke-interface {p1}, Lcom/reandroid/arsc/item/IntegerReference;->get()I

    move-result p1

    .line 198
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/array/OffsetBlockArray;->setSize(I)V

    .line 199
    invoke-virtual {p0}, Lcom/reandroid/arsc/array/OffsetBlockArray;->getOffsetArray()Lcom/reandroid/arsc/array/OffsetArray;

    move-result-object p0

    invoke-interface {p0, p1}, Lcom/reandroid/arsc/array/OffsetArray;->setSize(I)V

    :cond_0
    return-void
.end method

.method public onCountUpTo(Lcom/reandroid/arsc/base/BlockCounter;)V
    .locals 1

    .line 72
    invoke-super {p0, p1}, Lcom/reandroid/arsc/base/BlockArray;->onCountUpTo(Lcom/reandroid/arsc/base/BlockCounter;)V

    .line 73
    iget-boolean v0, p1, Lcom/reandroid/arsc/base/BlockCounter;->FOUND:Z

    if-eqz v0, :cond_0

    return-void

    .line 76
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/arsc/array/OffsetBlockArray;->getAlignItem()Lcom/reandroid/arsc/item/AlignItem;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/item/AlignItem;->onCountUpTo(Lcom/reandroid/arsc/base/BlockCounter;)V

    return-void
.end method

.method public onReadBytes(Lcom/reandroid/arsc/io/BlockReader;)V
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 158
    invoke-virtual {p0}, Lcom/reandroid/arsc/array/OffsetBlockArray;->size()I

    move-result v0

    if-eqz v0, :cond_3

    .line 163
    iget-object v1, p0, Lcom/reandroid/arsc/array/OffsetBlockArray;->mOffsetArray:Lcom/reandroid/arsc/array/OffsetArray;

    invoke-interface {v1}, Lcom/reandroid/arsc/array/OffsetArray;->getOffsets()[I

    move-result-object v1

    .line 164
    invoke-direct {p0}, Lcom/reandroid/arsc/array/OffsetBlockArray;->getZeroPosition()I

    move-result v2

    .line 165
    invoke-virtual {p1, v2}, Lcom/reandroid/arsc/io/BlockReader;->seek(I)V

    const/4 v3, 0x0

    move v4, v2

    :goto_0
    if-ge v3, v0, :cond_2

    .line 168
    invoke-virtual {p0, v3}, Lcom/reandroid/arsc/array/OffsetBlockArray;->get(I)Lcom/reandroid/arsc/base/Block;

    move-result-object v5

    .line 169
    aget v6, v1, v3

    const/4 v7, -0x1

    if-ne v6, v7, :cond_0

    const/4 v6, 0x1

    .line 171
    invoke-virtual {v5, v6}, Lcom/reandroid/arsc/base/Block;->setNull(Z)V

    goto :goto_1

    :cond_0
    add-int/2addr v6, v2

    .line 175
    invoke-virtual {p1, v6}, Lcom/reandroid/arsc/io/BlockReader;->seek(I)V

    .line 176
    invoke-virtual {v5, p1}, Lcom/reandroid/arsc/base/Block;->readBytes(Lcom/reandroid/arsc/io/BlockReader;)V

    .line 177
    invoke-virtual {p1}, Lcom/reandroid/arsc/io/BlockReader;->getPosition()I

    move-result v5

    if-le v5, v4, :cond_1

    move v4, v5

    :cond_1
    :goto_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_2
    if-lez v4, :cond_3

    .line 183
    invoke-virtual {p1, v4}, Lcom/reandroid/arsc/io/BlockReader;->seek(I)V

    .line 184
    invoke-virtual {p0}, Lcom/reandroid/arsc/array/OffsetBlockArray;->getAlignItem()Lcom/reandroid/arsc/item/AlignItem;

    move-result-object v0

    invoke-virtual {p0, p1, v0}, Lcom/reandroid/arsc/array/OffsetBlockArray;->refreshAlignment(Lcom/reandroid/arsc/io/BlockReader;Lcom/reandroid/arsc/item/AlignItem;)V

    :cond_3
    return-void
.end method

.method protected onRefreshed()V
    .locals 1

    .line 99
    invoke-direct {p0}, Lcom/reandroid/arsc/array/OffsetBlockArray;->calculateOffsets()V

    .line 100
    invoke-virtual {p0}, Lcom/reandroid/arsc/array/OffsetBlockArray;->refreshCount()V

    .line 101
    invoke-direct {p0}, Lcom/reandroid/arsc/array/OffsetBlockArray;->refreshStart()V

    .line 102
    invoke-virtual {p0}, Lcom/reandroid/arsc/array/OffsetBlockArray;->getAlignItem()Lcom/reandroid/arsc/item/AlignItem;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/array/OffsetBlockArray;->refreshAlignment(Lcom/reandroid/arsc/item/AlignItem;)V

    return-void
.end method

.method public onWriteBytes(Ljava/io/OutputStream;)I
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 90
    invoke-super {p0, p1}, Lcom/reandroid/arsc/base/BlockArray;->onWriteBytes(Ljava/io/OutputStream;)I

    move-result v0

    if-nez v0, :cond_0

    const/4 p0, 0x0

    return p0

    .line 94
    :cond_0
    iget-object p0, p0, Lcom/reandroid/arsc/array/OffsetBlockArray;->alignItem:Lcom/reandroid/arsc/item/AlignItem;

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/item/AlignItem;->writeBytes(Ljava/io/OutputStream;)I

    move-result p0

    add-int/2addr v0, p0

    return v0
.end method

.method refreshAlignment(Lcom/reandroid/arsc/io/BlockReader;Lcom/reandroid/arsc/item/AlignItem;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 146
    invoke-virtual {p0, p2}, Lcom/reandroid/arsc/array/OffsetBlockArray;->refreshAlignment(Lcom/reandroid/arsc/item/AlignItem;)V

    return-void
.end method

.method refreshAlignment(Lcom/reandroid/arsc/item/AlignItem;)V
    .locals 1

    .line 149
    invoke-virtual {p0}, Lcom/reandroid/arsc/array/OffsetBlockArray;->size()I

    move-result v0

    if-nez v0, :cond_0

    .line 150
    invoke-virtual {p1}, Lcom/reandroid/arsc/item/AlignItem;->clear()V

    return-void

    .line 152
    :cond_0
    invoke-virtual {p1, p0}, Lcom/reandroid/arsc/item/AlignItem;->align(Lcom/reandroid/arsc/base/Block;)I

    return-void
.end method

.method public refreshCount()V
    .locals 1

    .line 129
    iget-object v0, p0, Lcom/reandroid/arsc/array/OffsetBlockArray;->countReference:Lcom/reandroid/arsc/item/IntegerReference;

    invoke-virtual {p0}, Lcom/reandroid/arsc/array/OffsetBlockArray;->size()I

    move-result p0

    invoke-interface {v0, p0}, Lcom/reandroid/arsc/item/IntegerReference;->set(I)V

    return-void
.end method

.method public refreshCountAndStart()V
    .locals 0

    .line 125
    invoke-virtual {p0}, Lcom/reandroid/arsc/array/OffsetBlockArray;->refreshCount()V

    .line 126
    invoke-direct {p0}, Lcom/reandroid/arsc/array/OffsetBlockArray;->refreshStart()V

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 3

    .line 205
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 206
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 207
    const-string v1, ": size = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 208
    invoke-virtual {p0}, Lcom/reandroid/arsc/array/OffsetBlockArray;->size()I

    move-result v1

    .line 209
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 210
    iget-object v2, p0, Lcom/reandroid/arsc/array/OffsetBlockArray;->countReference:Lcom/reandroid/arsc/item/IntegerReference;

    invoke-interface {v2}, Lcom/reandroid/arsc/item/IntegerReference;->get()I

    move-result v2

    if-eq v1, v2, :cond_0

    .line 212
    const-string v1, ", sizeValue = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 213
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 215
    :cond_0
    const-string v1, ", start = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 216
    iget-object p0, p0, Lcom/reandroid/arsc/array/OffsetBlockArray;->startReference:Lcom/reandroid/arsc/item/IntegerReference;

    invoke-interface {p0}, Lcom/reandroid/arsc/item/IntegerReference;->get()I

    move-result p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 217
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
