.class public Lcom/reandroid/common/BytesInputStream;
.super Ljava/io/InputStream;
.source "BytesInputStream.java"


# instance fields
.field private final array:[B

.field private final length:I

.field private mark:I

.field private final offset:I

.field private position:I


# direct methods
.method public constructor <init>([B)V
    .locals 2

    const/4 v0, 0x0

    .line 43
    array-length v1, p1

    invoke-direct {p0, p1, v0, v1}, Lcom/reandroid/common/BytesInputStream;-><init>([BII)V

    return-void
.end method

.method public constructor <init>([BII)V
    .locals 1

    .line 27
    invoke-direct {p0}, Ljava/io/InputStream;-><init>()V

    .line 28
    array-length v0, p1

    if-lt p2, v0, :cond_0

    .line 29
    array-length p2, p1

    add-int/lit8 p2, p2, -0x1

    :cond_0
    if-gez p2, :cond_1

    const/4 p2, 0x0

    .line 34
    :cond_1
    array-length v0, p1

    sub-int/2addr v0, p2

    if-le p3, v0, :cond_2

    move p3, v0

    .line 38
    :cond_2
    iput-object p1, p0, Lcom/reandroid/common/BytesInputStream;->array:[B

    .line 39
    iput p2, p0, Lcom/reandroid/common/BytesInputStream;->offset:I

    .line 40
    iput p3, p0, Lcom/reandroid/common/BytesInputStream;->length:I

    return-void
.end method


# virtual methods
.method public available()I
    .locals 1

    .line 124
    iget v0, p0, Lcom/reandroid/common/BytesInputStream;->length:I

    iget p0, p0, Lcom/reandroid/common/BytesInputStream;->position:I

    sub-int/2addr v0, p0

    return v0
.end method

.method public close()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 74
    iget v0, p0, Lcom/reandroid/common/BytesInputStream;->length:I

    iput v0, p0, Lcom/reandroid/common/BytesInputStream;->position:I

    return-void
.end method

.method public getArray()[B
    .locals 0

    .line 61
    iget-object p0, p0, Lcom/reandroid/common/BytesInputStream;->array:[B

    return-object p0
.end method

.method public getLength()I
    .locals 0

    .line 49
    iget p0, p0, Lcom/reandroid/common/BytesInputStream;->length:I

    return p0
.end method

.method public getOffset()I
    .locals 0

    .line 46
    iget p0, p0, Lcom/reandroid/common/BytesInputStream;->offset:I

    return p0
.end method

.method public declared-synchronized mark(I)V
    .locals 0

    monitor-enter p0

    .line 70
    :try_start_0
    iput p1, p0, Lcom/reandroid/common/BytesInputStream;->mark:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 71
    monitor-exit p0

    return-void

    :goto_0
    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1

    :catchall_0
    move-exception p1

    goto :goto_0
.end method

.method public markSupported()Z
    .locals 0

    const/4 p0, 0x1

    return p0
.end method

.method public read()I
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 115
    invoke-virtual {p0}, Lcom/reandroid/common/BytesInputStream;->available()I

    move-result v0

    if-gtz v0, :cond_0

    const/4 p0, -0x1

    return p0

    .line 118
    :cond_0
    iget-object v0, p0, Lcom/reandroid/common/BytesInputStream;->array:[B

    iget v1, p0, Lcom/reandroid/common/BytesInputStream;->offset:I

    iget v2, p0, Lcom/reandroid/common/BytesInputStream;->position:I

    add-int/2addr v1, v2

    aget-byte v0, v0, v1

    add-int/lit8 v2, v2, 0x1

    .line 119
    iput v2, p0, Lcom/reandroid/common/BytesInputStream;->position:I

    and-int/lit16 v0, v0, 0xff

    return v0
.end method

.method public read([B)I
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 95
    array-length v1, p1

    invoke-virtual {p0, p1, v0, v1}, Lcom/reandroid/common/BytesInputStream;->read([BII)I

    move-result p0

    return p0
.end method

.method public read([BII)I
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    if-nez p3, :cond_0

    const/4 p0, 0x0

    return p0

    .line 102
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/common/BytesInputStream;->available()I

    move-result v0

    if-gtz v0, :cond_1

    const/4 p0, -0x1

    return p0

    :cond_1
    if-le p3, v0, :cond_2

    move p3, v0

    .line 109
    :cond_2
    iget-object v0, p0, Lcom/reandroid/common/BytesInputStream;->array:[B

    iget v1, p0, Lcom/reandroid/common/BytesInputStream;->offset:I

    iget v2, p0, Lcom/reandroid/common/BytesInputStream;->position:I

    add-int/2addr v1, v2

    invoke-static {v0, v1, p1, p2, p3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 110
    iget p1, p0, Lcom/reandroid/common/BytesInputStream;->position:I

    add-int/2addr p1, p3

    iput p1, p0, Lcom/reandroid/common/BytesInputStream;->position:I

    return p3
.end method

.method public reset()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 78
    iget v0, p0, Lcom/reandroid/common/BytesInputStream;->mark:I

    iput v0, p0, Lcom/reandroid/common/BytesInputStream;->position:I

    return-void
.end method

.method public skip(J)J
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const-wide/16 v0, 0x0

    cmp-long v0, p1, v0

    if-gtz v0, :cond_0

    return-wide p1

    :cond_0
    long-to-int p1, p1

    .line 86
    invoke-virtual {p0}, Lcom/reandroid/common/BytesInputStream;->available()I

    move-result p2

    if-le p1, p2, :cond_1

    move p1, p2

    .line 90
    :cond_1
    iget p2, p0, Lcom/reandroid/common/BytesInputStream;->position:I

    add-int/2addr p2, p1

    iput p2, p0, Lcom/reandroid/common/BytesInputStream;->position:I

    int-to-long p0, p1

    return-wide p0
.end method

.method public toByteArray()[B
    .locals 4

    .line 52
    iget v0, p0, Lcom/reandroid/common/BytesInputStream;->offset:I

    if-nez v0, :cond_0

    iget v1, p0, Lcom/reandroid/common/BytesInputStream;->position:I

    if-nez v1, :cond_0

    iget v1, p0, Lcom/reandroid/common/BytesInputStream;->length:I

    iget-object v2, p0, Lcom/reandroid/common/BytesInputStream;->array:[B

    array-length v3, v2

    if-ne v1, v3, :cond_0

    return-object v2

    .line 55
    :cond_0
    iget v1, p0, Lcom/reandroid/common/BytesInputStream;->length:I

    iget v2, p0, Lcom/reandroid/common/BytesInputStream;->position:I

    sub-int/2addr v1, v2

    .line 56
    new-array v3, v1, [B

    .line 57
    iget-object p0, p0, Lcom/reandroid/common/BytesInputStream;->array:[B

    add-int/2addr v0, v2

    const/4 v2, 0x0

    invoke-static {p0, v0, v3, v2, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object v3
.end method
