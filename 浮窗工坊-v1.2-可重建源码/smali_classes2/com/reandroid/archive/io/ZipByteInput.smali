.class public Lcom/reandroid/archive/io/ZipByteInput;
.super Lcom/reandroid/archive/io/ZipInput;
.source "ZipByteInput.java"


# instance fields
.field private final array:[B

.field private final length:I

.field private final offset:I

.field private position:I


# direct methods
.method public constructor <init>([B)V
    .locals 2

    const/4 v0, 0x0

    .line 29
    array-length v1, p1

    invoke-direct {p0, p1, v0, v1}, Lcom/reandroid/archive/io/ZipByteInput;-><init>([BII)V

    return-void
.end method

.method public constructor <init>([BII)V
    .locals 1

    .line 31
    invoke-direct {p0}, Lcom/reandroid/archive/io/ZipInput;-><init>()V

    .line 32
    array-length v0, p1

    if-lt p2, v0, :cond_0

    .line 33
    array-length p2, p1

    add-int/lit8 p2, p2, -0x1

    :cond_0
    if-gez p2, :cond_1

    const/4 p2, 0x0

    .line 38
    :cond_1
    array-length v0, p1

    sub-int/2addr v0, p2

    if-le p3, v0, :cond_2

    move p3, v0

    .line 42
    :cond_2
    iput-object p1, p0, Lcom/reandroid/archive/io/ZipByteInput;->array:[B

    .line 43
    iput p2, p0, Lcom/reandroid/archive/io/ZipByteInput;->offset:I

    .line 44
    iput p3, p0, Lcom/reandroid/archive/io/ZipByteInput;->length:I

    return-void
.end method


# virtual methods
.method public close()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 64
    iget v0, p0, Lcom/reandroid/archive/io/ZipByteInput;->length:I

    iput v0, p0, Lcom/reandroid/archive/io/ZipByteInput;->position:I

    return-void
.end method

.method public getFooter(I)[B
    .locals 4

    const/4 v0, 0x0

    if-gtz p1, :cond_0

    .line 81
    new-array p0, v0, [B

    return-object p0

    .line 83
    :cond_0
    iget v1, p0, Lcom/reandroid/archive/io/ZipByteInput;->length:I

    if-le p1, v1, :cond_2

    .line 84
    iget p1, p0, Lcom/reandroid/archive/io/ZipByteInput;->offset:I

    if-nez p1, :cond_1

    .line 85
    iget-object p0, p0, Lcom/reandroid/archive/io/ZipByteInput;->array:[B

    invoke-virtual {p0}, [B->clone()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [B

    return-object p0

    :cond_1
    move p1, v1

    .line 89
    :cond_2
    new-array v1, p1, [B

    .line 90
    iget-object v2, p0, Lcom/reandroid/archive/io/ZipByteInput;->array:[B

    array-length v3, v2

    iget p0, p0, Lcom/reandroid/archive/io/ZipByteInput;->offset:I

    sub-int/2addr v3, p0

    sub-int/2addr v3, p1

    .line 91
    invoke-static {v2, v3, v1, v0, p1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object v1
.end method

.method public getInputStream(JJ)Ljava/io/InputStream;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 76
    new-instance v0, Lcom/reandroid/common/BytesInputStream;

    iget-object v1, p0, Lcom/reandroid/archive/io/ZipByteInput;->array:[B

    iget p0, p0, Lcom/reandroid/archive/io/ZipByteInput;->offset:I

    int-to-long v2, p0

    add-long/2addr p1, v2

    long-to-int p0, p1

    long-to-int p1, p3

    invoke-direct {v0, v1, p0, p1}, Lcom/reandroid/common/BytesInputStream;-><init>([BII)V

    return-object v0
.end method

.method public getLength()J
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 72
    iget p0, p0, Lcom/reandroid/archive/io/ZipByteInput;->length:I

    int-to-long v0, p0

    return-wide v0
.end method

.method public isOpen()Z
    .locals 0

    const/4 p0, 0x1

    return p0
.end method

.method public position()J
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 48
    iget p0, p0, Lcom/reandroid/archive/io/ZipByteInput;->position:I

    int-to-long v0, p0

    return-wide v0
.end method

.method public position(J)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 53
    invoke-virtual {p0}, Lcom/reandroid/archive/io/ZipByteInput;->getLength()J

    move-result-wide v0

    cmp-long v0, p1, v0

    if-lez v0, :cond_0

    .line 54
    invoke-virtual {p0}, Lcom/reandroid/archive/io/ZipByteInput;->getLength()J

    move-result-wide p1

    const-wide/16 v0, 0x1

    sub-long/2addr p1, v0

    :cond_0
    const-wide/16 v0, 0x0

    cmp-long v2, p1, v0

    if-gez v2, :cond_1

    move-wide p1, v0

    :cond_1
    long-to-int p1, p1

    .line 59
    iput p1, p0, Lcom/reandroid/archive/io/ZipByteInput;->position:I

    return-void
.end method
