.class public Lcom/reandroid/common/BytesOutputStream;
.super Ljava/io/ByteArrayOutputStream;
.source "BytesOutputStream.java"


# instance fields
.field private mLastGrow:I


# direct methods
.method public constructor <init>()V
    .locals 1

    const/16 v0, 0x20

    .line 32
    invoke-direct {p0, v0}, Lcom/reandroid/common/BytesOutputStream;-><init>(I)V

    return-void
.end method

.method public constructor <init>(I)V
    .locals 0

    .line 23
    invoke-static {p1}, Lcom/reandroid/common/BytesOutputStream;->check(I)I

    move-result p1

    invoke-direct {p0, p1}, Ljava/io/ByteArrayOutputStream;-><init>(I)V

    return-void
.end method

.method private static check(I)I
    .locals 3

    if-ltz p0, :cond_0

    return p0

    .line 27
    :cond_0
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Negative: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private ensureCapacity(I)V
    .locals 1

    .line 55
    iget-object v0, p0, Lcom/reandroid/common/BytesOutputStream;->buf:[B

    array-length v0, v0

    sub-int v0, p1, v0

    if-lez v0, :cond_0

    .line 56
    invoke-direct {p0, p1}, Lcom/reandroid/common/BytesOutputStream;->grow(I)V

    :cond_0
    return-void
.end method

.method private grow(I)V
    .locals 4

    .line 61
    iget v0, p0, Lcom/reandroid/common/BytesOutputStream;->mLastGrow:I

    const/4 v1, 0x1

    if-nez v0, :cond_0

    shl-int v0, v1, v1

    .line 63
    iput v0, p0, Lcom/reandroid/common/BytesOutputStream;->mLastGrow:I

    :cond_0
    shl-int/2addr v0, v1

    .line 65
    iput v0, p0, Lcom/reandroid/common/BytesOutputStream;->mLastGrow:I

    const v1, 0xffff

    if-le v0, v1, :cond_1

    .line 67
    iput v1, p0, Lcom/reandroid/common/BytesOutputStream;->mLastGrow:I

    .line 69
    :cond_1
    iget-object v0, p0, Lcom/reandroid/common/BytesOutputStream;->buf:[B

    .line 70
    array-length v1, v0

    .line 71
    iget v2, p0, Lcom/reandroid/common/BytesOutputStream;->mLastGrow:I

    add-int/2addr v2, p1

    sub-int v3, v2, p1

    if-ltz v3, :cond_2

    move p1, v2

    .line 75
    :cond_2
    new-array p1, p1, [B

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_3

    .line 77
    aget-byte v3, v0, v2

    aput-byte v3, p1, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 79
    :cond_3
    iput-object p1, p0, Lcom/reandroid/common/BytesOutputStream;->buf:[B

    return-void
.end method


# virtual methods
.method public close()V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 126
    invoke-super {p0}, Ljava/io/ByteArrayOutputStream;->close()V

    .line 127
    invoke-virtual {p0}, Lcom/reandroid/common/BytesOutputStream;->toByteArray()[B

    return-void
.end method

.method public position()I
    .locals 0

    .line 36
    invoke-virtual {p0}, Lcom/reandroid/common/BytesOutputStream;->size()I

    move-result p0

    return p0
.end method

.method public declared-synchronized toByteArray()[B
    .locals 5

    monitor-enter p0

    .line 106
    :try_start_0
    iget v0, p0, Lcom/reandroid/common/BytesOutputStream;->count:I

    .line 107
    iget-object v1, p0, Lcom/reandroid/common/BytesOutputStream;->buf:[B

    .line 108
    array-length v2, v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-ne v0, v2, :cond_0

    .line 109
    monitor-exit p0

    return-object v1

    :cond_0
    const/4 v2, 0x0

    if-nez v0, :cond_1

    .line 112
    :try_start_1
    new-array v0, v2, [B

    .line 113
    iput-object v0, p0, Lcom/reandroid/common/BytesOutputStream;->buf:[B
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 114
    monitor-exit p0

    return-object v0

    .line 116
    :cond_1
    :try_start_2
    new-array v3, v0, [B

    :goto_0
    if-ge v2, v0, :cond_2

    .line 118
    aget-byte v4, v1, v2

    aput-byte v4, v3, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 120
    :cond_2
    iput-object v3, p0, Lcom/reandroid/common/BytesOutputStream;->buf:[B
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 121
    monitor-exit p0

    return-object v3

    :goto_1
    :try_start_3
    monitor-exit p0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    throw v0

    :catchall_0
    move-exception v0

    goto :goto_1
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 132
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "pos = "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/reandroid/common/BytesOutputStream;->size()I

    move-result p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public write(Lcom/reandroid/common/BytesInputStream;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 100
    invoke-virtual {p1}, Lcom/reandroid/common/BytesInputStream;->toByteArray()[B

    move-result-object p1

    const/4 v0, 0x0

    .line 101
    array-length v1, p1

    invoke-virtual {p0, p1, v0, v1}, Lcom/reandroid/common/BytesOutputStream;->write([BII)V

    return-void
.end method

.method public write(Ljava/io/InputStream;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 83
    instance-of v0, p1, Lcom/reandroid/common/BytesInputStream;

    if-eqz v0, :cond_0

    .line 84
    check-cast p1, Lcom/reandroid/common/BytesInputStream;

    invoke-virtual {p0, p1}, Lcom/reandroid/common/BytesOutputStream;->write(Lcom/reandroid/common/BytesInputStream;)V

    return-void

    :cond_0
    const/16 v0, 0x800

    .line 90
    new-array v0, v0, [B

    .line 91
    :cond_1
    :goto_0
    array-length v1, v0

    const/4 v2, 0x0

    invoke-virtual {p1, v0, v2, v1}, Ljava/io/InputStream;->read([BII)I

    move-result v1

    if-ltz v1, :cond_2

    .line 92
    invoke-virtual {p0, v0, v2, v1}, Lcom/reandroid/common/BytesOutputStream;->write([BII)V

    .line 93
    array-length v1, v0

    const v2, 0x14000

    if-ge v1, v2, :cond_1

    .line 94
    array-length v0, v0

    add-int/lit16 v0, v0, 0x1f4

    new-array v0, v0, [B

    goto :goto_0

    .line 97
    :cond_2
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V

    return-void
.end method

.method public write([B)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 51
    array-length v1, p1

    invoke-virtual {p0, p1, v0, v1}, Lcom/reandroid/common/BytesOutputStream;->write([BII)V

    return-void
.end method

.method public declared-synchronized write([BII)V
    .locals 2

    monitor-enter p0

    if-nez p3, :cond_0

    .line 42
    monitor-exit p0

    return-void

    .line 44
    :cond_0
    :try_start_0
    iget v0, p0, Lcom/reandroid/common/BytesOutputStream;->count:I

    add-int/2addr v0, p3

    invoke-direct {p0, v0}, Lcom/reandroid/common/BytesOutputStream;->ensureCapacity(I)V

    .line 45
    iget-object v0, p0, Lcom/reandroid/common/BytesOutputStream;->buf:[B

    iget v1, p0, Lcom/reandroid/common/BytesOutputStream;->count:I

    invoke-static {p1, p2, v0, v1, p3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 46
    iget p1, p0, Lcom/reandroid/common/BytesOutputStream;->count:I

    add-int/2addr p1, p3

    iput p1, p0, Lcom/reandroid/common/BytesOutputStream;->count:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 47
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
