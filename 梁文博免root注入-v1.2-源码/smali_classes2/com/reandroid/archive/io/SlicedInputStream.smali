.class public Lcom/reandroid/archive/io/SlicedInputStream;
.super Ljava/io/InputStream;


# instance fields
.field private final inputStream:Ljava/io/InputStream;

.field private mCount:J

.field private mFinished:Z

.field private final mLength:J

.field private final mOffset:J

.field private mStarted:Z


# direct methods
.method public constructor <init>(Ljava/io/InputStream;JJ)V
    .locals 0

    invoke-direct {p0}, Ljava/io/InputStream;-><init>()V

    iput-object p1, p0, Lcom/reandroid/archive/io/SlicedInputStream;->inputStream:Ljava/io/InputStream;

    iput-wide p2, p0, Lcom/reandroid/archive/io/SlicedInputStream;->mOffset:J

    iput-wide p4, p0, Lcom/reandroid/archive/io/SlicedInputStream;->mLength:J

    return-void
.end method

.method private checkStarted()V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-boolean v0, p0, Lcom/reandroid/archive/io/SlicedInputStream;->mStarted:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/reandroid/archive/io/SlicedInputStream;->mStarted:Z

    iget-object v0, p0, Lcom/reandroid/archive/io/SlicedInputStream;->inputStream:Ljava/io/InputStream;

    iget-wide v1, p0, Lcom/reandroid/archive/io/SlicedInputStream;->mOffset:J

    invoke-virtual {v0, v1, v2}, Ljava/io/InputStream;->skip(J)J

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/reandroid/archive/io/SlicedInputStream;->mCount:J

    return-void
.end method

.method private onFinished()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/reandroid/archive/io/SlicedInputStream;->mFinished:Z

    iget-object p0, p0, Lcom/reandroid/archive/io/SlicedInputStream;->inputStream:Ljava/io/InputStream;

    invoke-virtual {p0}, Ljava/io/InputStream;->close()V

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

    invoke-direct {p0}, Lcom/reandroid/archive/io/SlicedInputStream;->onFinished()V

    return-void
.end method

.method public read()I
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-boolean v0, p0, Lcom/reandroid/archive/io/SlicedInputStream;->mFinished:Z

    const/4 v1, -0x1

    if-eqz v0, :cond_0

    return v1

    :cond_0
    invoke-direct {p0}, Lcom/reandroid/archive/io/SlicedInputStream;->checkStarted()V

    iget-wide v2, p0, Lcom/reandroid/archive/io/SlicedInputStream;->mLength:J

    iget-wide v4, p0, Lcom/reandroid/archive/io/SlicedInputStream;->mCount:J

    sub-long/2addr v2, v4

    const-wide/16 v4, 0x0

    cmp-long v0, v2, v4

    if-gtz v0, :cond_1

    invoke-direct {p0}, Lcom/reandroid/archive/io/SlicedInputStream;->onFinished()V

    return v1

    :cond_1
    iget-object v0, p0, Lcom/reandroid/archive/io/SlicedInputStream;->inputStream:Ljava/io/InputStream;

    invoke-virtual {v0}, Ljava/io/InputStream;->read()I

    move-result v0

    iget-wide v4, p0, Lcom/reandroid/archive/io/SlicedInputStream;->mCount:J

    const-wide/16 v6, 0x1

    add-long/2addr v4, v6

    iput-wide v4, p0, Lcom/reandroid/archive/io/SlicedInputStream;->mCount:J

    cmp-long v1, v2, v6

    if-nez v1, :cond_2

    invoke-direct {p0}, Lcom/reandroid/archive/io/SlicedInputStream;->onFinished()V

    :cond_2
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

    array-length v1, p1

    invoke-virtual {p0, p1, v0, v1}, Lcom/reandroid/archive/io/SlicedInputStream;->read([BII)I

    move-result p0

    return p0
.end method

.method public read([BII)I
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-boolean v0, p0, Lcom/reandroid/archive/io/SlicedInputStream;->mFinished:Z

    const/4 v1, -0x1

    if-eqz v0, :cond_0

    return v1

    :cond_0
    invoke-direct {p0}, Lcom/reandroid/archive/io/SlicedInputStream;->checkStarted()V

    iget-wide v2, p0, Lcom/reandroid/archive/io/SlicedInputStream;->mLength:J

    iget-wide v4, p0, Lcom/reandroid/archive/io/SlicedInputStream;->mCount:J

    sub-long/2addr v2, v4

    const-wide/16 v4, 0x0

    cmp-long v0, v2, v4

    if-gtz v0, :cond_1

    invoke-direct {p0}, Lcom/reandroid/archive/io/SlicedInputStream;->onFinished()V

    return v1

    :cond_1
    int-to-long v0, p3

    cmp-long v0, v0, v2

    if-lez v0, :cond_2

    long-to-int p3, v2

    const/4 v0, 0x1

    goto :goto_0

    :cond_2
    const/4 v0, 0x0

    :goto_0
    iget-object v1, p0, Lcom/reandroid/archive/io/SlicedInputStream;->inputStream:Ljava/io/InputStream;

    invoke-virtual {v1, p1, p2, p3}, Ljava/io/InputStream;->read([BII)I

    move-result p1

    iget-wide p2, p0, Lcom/reandroid/archive/io/SlicedInputStream;->mCount:J

    int-to-long v1, p1

    add-long/2addr p2, v1

    iput-wide p2, p0, Lcom/reandroid/archive/io/SlicedInputStream;->mCount:J

    if-eqz v0, :cond_3

    invoke-direct {p0}, Lcom/reandroid/archive/io/SlicedInputStream;->onFinished()V

    :cond_3
    return p1
.end method

.method public skip(J)J
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-direct {p0}, Lcom/reandroid/archive/io/SlicedInputStream;->checkStarted()V

    iget-object v0, p0, Lcom/reandroid/archive/io/SlicedInputStream;->inputStream:Ljava/io/InputStream;

    invoke-virtual {v0, p1, p2}, Ljava/io/InputStream;->skip(J)J

    move-result-wide p1

    const-wide/16 v0, 0x0

    cmp-long v0, p1, v0

    if-lez v0, :cond_0

    iget-wide v0, p0, Lcom/reandroid/archive/io/SlicedInputStream;->mCount:J

    add-long/2addr v0, p1

    iput-wide v0, p0, Lcom/reandroid/archive/io/SlicedInputStream;->mCount:J

    :cond_0
    return-wide p1
.end method

.method public toString()Ljava/lang/String;
    .locals 3

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "["

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-wide v1, p0, Lcom/reandroid/archive/io/SlicedInputStream;->mOffset:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ","

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-wide v1, p0, Lcom/reandroid/archive/io/SlicedInputStream;->mLength:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "] "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-wide v1, p0, Lcom/reandroid/archive/io/SlicedInputStream;->mCount:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
