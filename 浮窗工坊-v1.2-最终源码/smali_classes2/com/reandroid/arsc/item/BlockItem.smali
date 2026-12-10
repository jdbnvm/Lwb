.class public abstract Lcom/reandroid/arsc/item/BlockItem;
.super Lcom/reandroid/arsc/base/Block;
.source "BlockItem.java"


# static fields
.field private static final EMPTY:[B


# instance fields
.field private mBytes:[B


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const/4 v0, 0x0

    .line 164
    new-array v0, v0, [B

    sput-object v0, Lcom/reandroid/arsc/item/BlockItem;->EMPTY:[B

    return-void
.end method

.method public constructor <init>(I)V
    .locals 0

    .line 31
    invoke-direct {p0}, Lcom/reandroid/arsc/base/Block;-><init>()V

    if-nez p1, :cond_0

    .line 33
    sget-object p1, Lcom/reandroid/arsc/item/BlockItem;->EMPTY:[B

    iput-object p1, p0, Lcom/reandroid/arsc/item/BlockItem;->mBytes:[B

    return-void

    .line 35
    :cond_0
    new-array p1, p1, [B

    iput-object p1, p0, Lcom/reandroid/arsc/item/BlockItem;->mBytes:[B

    return-void
.end method


# virtual methods
.method public countBytes()I
    .locals 1

    .line 92
    invoke-virtual {p0}, Lcom/reandroid/arsc/item/BlockItem;->isNull()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p0, 0x0

    return p0

    .line 95
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/arsc/item/BlockItem;->getBytesInternal()[B

    move-result-object p0

    array-length p0, p0

    return p0
.end method

.method public getBytes()[B
    .locals 1

    .line 99
    invoke-virtual {p0}, Lcom/reandroid/arsc/item/BlockItem;->isNull()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 102
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/arsc/item/BlockItem;->getBytesInternal()[B

    move-result-object p0

    return-object p0
.end method

.method protected getBytesInternal()[B
    .locals 0

    .line 41
    iget-object p0, p0, Lcom/reandroid/arsc/item/BlockItem;->mBytes:[B

    return-object p0
.end method

.method getBytesLength()I
    .locals 0

    .line 87
    iget-object p0, p0, Lcom/reandroid/arsc/item/BlockItem;->mBytes:[B

    array-length p0, p0

    return p0
.end method

.method protected onBytesChanged()V
    .locals 0

    return-void
.end method

.method public onCountUpTo(Lcom/reandroid/arsc/base/BlockCounter;)V
    .locals 1

    .line 106
    iget-boolean v0, p1, Lcom/reandroid/arsc/base/BlockCounter;->FOUND:Z

    if-eqz v0, :cond_0

    return-void

    .line 109
    :cond_0
    iget-object v0, p1, Lcom/reandroid/arsc/base/BlockCounter;->END:Lcom/reandroid/arsc/base/Block;

    if-ne v0, p0, :cond_1

    const/4 p0, 0x1

    .line 110
    iput-boolean p0, p1, Lcom/reandroid/arsc/base/BlockCounter;->FOUND:Z

    return-void

    .line 113
    :cond_1
    invoke-virtual {p1, p0}, Lcom/reandroid/arsc/base/BlockCounter;->setCurrent(Lcom/reandroid/arsc/base/Block;)V

    .line 114
    invoke-virtual {p0}, Lcom/reandroid/arsc/item/BlockItem;->countBytes()I

    move-result p0

    invoke-virtual {p1, p0}, Lcom/reandroid/arsc/base/BlockCounter;->addCount(I)V

    return-void
.end method

.method public onReadBytes(Lcom/reandroid/arsc/io/BlockReader;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 118
    invoke-virtual {p0}, Lcom/reandroid/arsc/item/BlockItem;->getBytesInternal()[B

    move-result-object v0

    .line 119
    array-length v1, v0

    if-nez v1, :cond_0

    return-void

    .line 123
    :cond_0
    invoke-virtual {p1, v0}, Lcom/reandroid/arsc/io/BlockReader;->readFully([B)I

    .line 124
    invoke-virtual {p0}, Lcom/reandroid/arsc/item/BlockItem;->onBytesChanged()V

    return-void
.end method

.method protected onWriteBytes(Ljava/io/OutputStream;)I
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 128
    invoke-virtual {p0}, Lcom/reandroid/arsc/item/BlockItem;->isNull()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    return v1

    .line 131
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/arsc/item/BlockItem;->getBytesInternal()[B

    move-result-object p0

    .line 132
    array-length v0, p0

    if-nez v0, :cond_1

    return v1

    .line 136
    :cond_1
    invoke-virtual {p1, p0, v1, v0}, Ljava/io/OutputStream;->write([BII)V

    return v0
.end method

.method public readBytes(Ljava/io/InputStream;)I
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 141
    invoke-virtual {p0}, Lcom/reandroid/arsc/item/BlockItem;->getBytesInternal()[B

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    .line 142
    array-length v2, v0

    if-eqz v2, :cond_1

    .line 145
    array-length v2, v0

    move v3, v2

    :goto_0
    if-lez v2, :cond_0

    if-lez v3, :cond_0

    .line 149
    invoke-virtual {p1, v0, v1, v2}, Ljava/io/InputStream;->read([BII)I

    move-result v3

    sub-int/2addr v2, v3

    add-int/2addr v1, v3

    goto :goto_0

    .line 153
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/arsc/item/BlockItem;->onBytesChanged()V

    .line 154
    invoke-super {p0}, Lcom/reandroid/arsc/base/Block;->notifyBlockLoad()V

    :cond_1
    return v1
.end method

.method public setBytes(Lcom/reandroid/arsc/item/BlockItem;)V
    .locals 0

    if-eq p1, p0, :cond_0

    .line 159
    invoke-virtual {p1}, Lcom/reandroid/arsc/item/BlockItem;->getBytesInternal()[B

    move-result-object p1

    .line 160
    invoke-virtual {p1}, [B->clone()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [B

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/item/BlockItem;->setBytesInternal([B)V

    :cond_0
    return-void
.end method

.method setBytesInternal([B)V
    .locals 1

    const/4 v0, 0x1

    .line 44
    invoke-virtual {p0, p1, v0}, Lcom/reandroid/arsc/item/BlockItem;->setBytesInternal([BZ)V

    return-void
.end method

.method setBytesInternal([BZ)V
    .locals 1

    if-eqz p1, :cond_0

    .line 47
    array-length v0, p1

    if-nez v0, :cond_1

    .line 48
    :cond_0
    sget-object p1, Lcom/reandroid/arsc/item/BlockItem;->EMPTY:[B

    .line 50
    :cond_1
    iget-object v0, p0, Lcom/reandroid/arsc/item/BlockItem;->mBytes:[B

    if-eq p1, v0, :cond_2

    .line 53
    iput-object p1, p0, Lcom/reandroid/arsc/item/BlockItem;->mBytes:[B

    if-eqz p2, :cond_2

    .line 55
    invoke-virtual {p0}, Lcom/reandroid/arsc/item/BlockItem;->onBytesChanged()V

    :cond_2
    return-void
.end method

.method final setBytesLength(I)V
    .locals 1

    const/4 v0, 0x1

    .line 59
    invoke-virtual {p0, p1, v0}, Lcom/reandroid/arsc/item/BlockItem;->setBytesLength(IZ)V

    return-void
.end method

.method protected final setBytesLength(IZ)V
    .locals 4

    const/4 v0, 0x0

    if-gez p1, :cond_0

    move p1, v0

    :cond_0
    if-nez p1, :cond_1

    .line 66
    sget-object p1, Lcom/reandroid/arsc/item/BlockItem;->EMPTY:[B

    iput-object p1, p0, Lcom/reandroid/arsc/item/BlockItem;->mBytes:[B

    if-eqz p2, :cond_3

    .line 68
    invoke-virtual {p0}, Lcom/reandroid/arsc/item/BlockItem;->onBytesChanged()V

    return-void

    .line 72
    :cond_1
    iget-object v1, p0, Lcom/reandroid/arsc/item/BlockItem;->mBytes:[B

    array-length v2, v1

    if-eq p1, v2, :cond_3

    .line 76
    new-array v3, p1, [B

    if-lt p1, v2, :cond_2

    move p1, v2

    .line 80
    :cond_2
    invoke-static {v1, v0, v3, v0, p1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 81
    iput-object v3, p0, Lcom/reandroid/arsc/item/BlockItem;->mBytes:[B

    if-eqz p2, :cond_3

    .line 83
    invoke-virtual {p0}, Lcom/reandroid/arsc/item/BlockItem;->onBytesChanged()V

    :cond_3
    return-void
.end method
