.class public Lcom/reandroid/common/FileChannelInputStream;
.super Ljava/io/InputStream;
.source "FileChannelInputStream.java"


# static fields
.field private static final DEFAULT_BUFFER_SIZE:I = 0x19000


# instance fields
.field private final buffer:[B

.field private bufferLength:I

.field private bufferPosition:I

.field private final fileChannel:Ljava/nio/channels/FileChannel;

.field private mAutoClosable:Z

.field private mIsClosed:Z

.field private position:J

.field private startOffset:J

.field private final totalLength:J


# direct methods
.method public constructor <init>(Ljava/io/File;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 73
    invoke-static {p1}, Lcom/reandroid/utils/io/FileUtil;->openReadChannel(Ljava/io/File;)Ljava/nio/channels/FileChannel;

    move-result-object v0

    invoke-virtual {p1}, Ljava/io/File;->length()J

    move-result-wide v1

    invoke-direct {p0, v0, v1, v2}, Lcom/reandroid/common/FileChannelInputStream;-><init>(Ljava/nio/channels/FileChannel;J)V

    const/4 p1, 0x1

    .line 74
    iput-boolean p1, p0, Lcom/reandroid/common/FileChannelInputStream;->mAutoClosable:Z

    return-void
.end method

.method public constructor <init>(Ljava/io/File;JI)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 65
    invoke-static {p1}, Lcom/reandroid/utils/io/FileUtil;->openReadChannel(Ljava/io/File;)Ljava/nio/channels/FileChannel;

    move-result-object p1

    invoke-direct {p0, p1, p2, p3, p4}, Lcom/reandroid/common/FileChannelInputStream;-><init>(Ljava/nio/channels/FileChannel;JI)V

    const/4 p1, 0x1

    .line 66
    iput-boolean p1, p0, Lcom/reandroid/common/FileChannelInputStream;->mAutoClosable:Z

    return-void
.end method

.method public constructor <init>(Ljava/io/File;[BI)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 69
    invoke-static {p1}, Lcom/reandroid/utils/io/FileUtil;->openReadChannel(Ljava/io/File;)Ljava/nio/channels/FileChannel;

    move-result-object p1

    int-to-long v0, p3

    invoke-direct {p0, p1, p2, v0, v1}, Lcom/reandroid/common/FileChannelInputStream;-><init>(Ljava/nio/channels/FileChannel;[BJ)V

    const/4 p1, 0x1

    .line 70
    iput-boolean p1, p0, Lcom/reandroid/common/FileChannelInputStream;->mAutoClosable:Z

    return-void
.end method

.method public constructor <init>(Ljava/nio/channels/FileChannel;J)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const v0, 0x19000

    .line 62
    invoke-direct {p0, p1, p2, p3, v0}, Lcom/reandroid/common/FileChannelInputStream;-><init>(Ljava/nio/channels/FileChannel;JI)V

    return-void
.end method

.method public constructor <init>(Ljava/nio/channels/FileChannel;JI)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 47
    invoke-direct {p0}, Ljava/io/InputStream;-><init>()V

    .line 48
    iput-object p1, p0, Lcom/reandroid/common/FileChannelInputStream;->fileChannel:Ljava/nio/channels/FileChannel;

    .line 49
    iput-wide p2, p0, Lcom/reandroid/common/FileChannelInputStream;->totalLength:J

    if-gtz p4, :cond_0

    const/16 p4, 0x8

    :cond_0
    int-to-long v0, p4

    cmp-long v0, p2, v0

    if-gez v0, :cond_1

    long-to-int p4, p2

    .line 56
    :cond_1
    new-array p2, p4, [B

    iput-object p2, p0, Lcom/reandroid/common/FileChannelInputStream;->buffer:[B

    .line 57
    iput p4, p0, Lcom/reandroid/common/FileChannelInputStream;->bufferLength:I

    .line 58
    iput p4, p0, Lcom/reandroid/common/FileChannelInputStream;->bufferPosition:I

    .line 59
    invoke-virtual {p1}, Ljava/nio/channels/FileChannel;->position()J

    move-result-wide p1

    iput-wide p1, p0, Lcom/reandroid/common/FileChannelInputStream;->startOffset:J

    return-void
.end method

.method public constructor <init>(Ljava/nio/channels/FileChannel;[BJ)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 38
    invoke-direct {p0}, Ljava/io/InputStream;-><init>()V

    .line 39
    iput-object p1, p0, Lcom/reandroid/common/FileChannelInputStream;->fileChannel:Ljava/nio/channels/FileChannel;

    .line 40
    iput-wide p3, p0, Lcom/reandroid/common/FileChannelInputStream;->totalLength:J

    .line 41
    array-length p3, p2

    .line 42
    iput-object p2, p0, Lcom/reandroid/common/FileChannelInputStream;->buffer:[B

    .line 43
    iput p3, p0, Lcom/reandroid/common/FileChannelInputStream;->bufferLength:I

    .line 44
    iput p3, p0, Lcom/reandroid/common/FileChannelInputStream;->bufferPosition:I

    .line 45
    invoke-virtual {p1}, Ljava/nio/channels/FileChannel;->position()J

    move-result-wide p1

    iput-wide p1, p0, Lcom/reandroid/common/FileChannelInputStream;->startOffset:J

    return-void
.end method

.method private closeAuto()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 215
    iget-boolean v0, p0, Lcom/reandroid/common/FileChannelInputStream;->mAutoClosable:Z

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Lcom/reandroid/common/FileChannelInputStream;->mIsClosed:Z

    if-nez v0, :cond_0

    const/4 v0, 0x1

    .line 216
    iput-boolean v0, p0, Lcom/reandroid/common/FileChannelInputStream;->mIsClosed:Z

    .line 217
    iget-object p0, p0, Lcom/reandroid/common/FileChannelInputStream;->fileChannel:Ljava/nio/channels/FileChannel;

    invoke-virtual {p0}, Ljava/nio/channels/FileChannel;->close()V

    :cond_0
    return-void
.end method

.method private isFinished()Z
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 144
    iget-wide v0, p0, Lcom/reandroid/common/FileChannelInputStream;->position:J

    iget-wide v2, p0, Lcom/reandroid/common/FileChannelInputStream;->totalLength:J

    cmp-long v0, v0, v2

    if-ltz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    if-eqz v0, :cond_1

    .line 146
    invoke-direct {p0}, Lcom/reandroid/common/FileChannelInputStream;->closeAuto()V

    :cond_1
    return v0
.end method

.method private loadBuffer()V
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 119
    iget-object v0, p0, Lcom/reandroid/common/FileChannelInputStream;->buffer:[B

    .line 120
    iget v1, p0, Lcom/reandroid/common/FileChannelInputStream;->bufferPosition:I

    iget v2, p0, Lcom/reandroid/common/FileChannelInputStream;->bufferLength:I

    if-lt v1, v2, :cond_2

    .line 123
    array-length v1, v0

    .line 124
    iget-wide v2, p0, Lcom/reandroid/common/FileChannelInputStream;->totalLength:J

    iget-wide v4, p0, Lcom/reandroid/common/FileChannelInputStream;->position:J

    sub-long/2addr v2, v4

    int-to-long v4, v1

    cmp-long v4, v4, v2

    const/4 v5, 0x0

    if-lez v4, :cond_0

    long-to-int v1, v2

    const/4 v2, 0x1

    goto :goto_0

    :cond_0
    move v2, v5

    .line 130
    :goto_0
    invoke-static {v0, v5, v1}, Ljava/nio/ByteBuffer;->wrap([BII)Ljava/nio/ByteBuffer;

    move-result-object v0

    .line 131
    iget-object v3, p0, Lcom/reandroid/common/FileChannelInputStream;->fileChannel:Ljava/nio/channels/FileChannel;

    move v4, v5

    :goto_1
    if-ge v4, v1, :cond_1

    .line 134
    invoke-virtual {v3, v0}, Ljava/nio/channels/FileChannel;->read(Ljava/nio/ByteBuffer;)I

    move-result v6

    if-ltz v6, :cond_1

    add-int/2addr v4, v6

    goto :goto_1

    .line 137
    :cond_1
    iput v4, p0, Lcom/reandroid/common/FileChannelInputStream;->bufferLength:I

    .line 138
    iput v5, p0, Lcom/reandroid/common/FileChannelInputStream;->bufferPosition:I

    if-eqz v2, :cond_2

    .line 140
    invoke-direct {p0}, Lcom/reandroid/common/FileChannelInputStream;->closeAuto()V

    :cond_2
    return-void
.end method

.method public static read(Ljava/io/File;[BI)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 258
    new-instance v0, Lcom/reandroid/common/FileChannelInputStream;

    invoke-direct {v0, p0, p1, p2}, Lcom/reandroid/common/FileChannelInputStream;-><init>(Ljava/io/File;[BI)V

    .line 259
    invoke-direct {v0}, Lcom/reandroid/common/FileChannelInputStream;->loadBuffer()V

    .line 260
    invoke-direct {v0}, Lcom/reandroid/common/FileChannelInputStream;->closeAuto()V

    return-void
.end method

.method public static read(Ljava/io/File;I)[B
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 252
    new-instance v0, Lcom/reandroid/common/FileChannelInputStream;

    int-to-long v1, p1

    invoke-direct {v0, p0, v1, v2, p1}, Lcom/reandroid/common/FileChannelInputStream;-><init>(Ljava/io/File;JI)V

    .line 253
    invoke-direct {v0}, Lcom/reandroid/common/FileChannelInputStream;->loadBuffer()V

    .line 254
    invoke-direct {v0}, Lcom/reandroid/common/FileChannelInputStream;->closeAuto()V

    .line 255
    iget-object p0, v0, Lcom/reandroid/common/FileChannelInputStream;->buffer:[B

    return-object p0
.end method

.method private readBuffer([BII)I
    .locals 2

    .line 105
    iget v0, p0, Lcom/reandroid/common/FileChannelInputStream;->bufferLength:I

    iget v1, p0, Lcom/reandroid/common/FileChannelInputStream;->bufferPosition:I

    sub-int/2addr v0, v1

    if-nez v0, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    if-le p3, v0, :cond_1

    move p3, v0

    .line 113
    :cond_1
    iget-object v0, p0, Lcom/reandroid/common/FileChannelInputStream;->buffer:[B

    invoke-static {v0, v1, p1, p2, p3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 114
    iget p1, p0, Lcom/reandroid/common/FileChannelInputStream;->bufferPosition:I

    add-int/2addr p1, p3

    iput p1, p0, Lcom/reandroid/common/FileChannelInputStream;->bufferPosition:I

    .line 115
    iget-wide p1, p0, Lcom/reandroid/common/FileChannelInputStream;->position:J

    int-to-long v0, p3

    add-long/2addr p1, v0

    iput-wide p1, p0, Lcom/reandroid/common/FileChannelInputStream;->position:J

    return p3
.end method

.method private skipBuffer(J)I
    .locals 4

    .line 199
    iget v0, p0, Lcom/reandroid/common/FileChannelInputStream;->bufferLength:I

    iget v1, p0, Lcom/reandroid/common/FileChannelInputStream;->bufferPosition:I

    sub-int/2addr v0, v1

    int-to-long v2, v0

    cmp-long v2, v2, p1

    if-lez v2, :cond_0

    long-to-int v0, p1

    :cond_0
    add-int/2addr v1, v0

    .line 203
    iput v1, p0, Lcom/reandroid/common/FileChannelInputStream;->bufferPosition:I

    .line 204
    iget-wide p1, p0, Lcom/reandroid/common/FileChannelInputStream;->position:J

    int-to-long v1, v0

    add-long/2addr p1, v1

    iput-wide p1, p0, Lcom/reandroid/common/FileChannelInputStream;->position:J

    return v0
.end method


# virtual methods
.method public available()I
    .locals 4

    .line 233
    iget-wide v0, p0, Lcom/reandroid/common/FileChannelInputStream;->totalLength:J

    iget-wide v2, p0, Lcom/reandroid/common/FileChannelInputStream;->position:J

    sub-long/2addr v0, v2

    long-to-int p0, v0

    return p0
.end method

.method public close()V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 223
    invoke-direct {p0}, Lcom/reandroid/common/FileChannelInputStream;->closeAuto()V

    return-void
.end method

.method public getFileChannel()Ljava/nio/channels/FileChannel;
    .locals 0

    .line 208
    iget-object p0, p0, Lcom/reandroid/common/FileChannelInputStream;->fileChannel:Ljava/nio/channels/FileChannel;

    return-object p0
.end method

.method public declared-synchronized mark(I)V
    .locals 2

    monitor-enter p0

    if-gez p1, :cond_0

    const/4 p1, 0x0

    :cond_0
    int-to-long v0, p1

    .line 244
    :try_start_0
    iput-wide v0, p0, Lcom/reandroid/common/FileChannelInputStream;->startOffset:J
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 245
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
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x1

    .line 152
    new-array v0, v0, [B

    .line 153
    invoke-virtual {p0, v0}, Lcom/reandroid/common/FileChannelInputStream;->read([B)I

    move-result p0

    if-gez p0, :cond_0

    return p0

    :cond_0
    const/4 p0, 0x0

    .line 157
    aget-byte p0, v0, p0

    and-int/lit16 p0, p0, 0xff

    return p0
.end method

.method public read([B)I
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 79
    array-length v1, p1

    invoke-virtual {p0, p1, v0, v1}, Lcom/reandroid/common/FileChannelInputStream;->read([BII)I

    move-result p0

    return p0
.end method

.method public read([BII)I
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 83
    invoke-direct {p0}, Lcom/reandroid/common/FileChannelInputStream;->isFinished()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p0, -0x1

    return p0

    :cond_0
    if-nez p3, :cond_1

    const/4 p0, 0x0

    return p0

    .line 89
    :cond_1
    invoke-direct {p0}, Lcom/reandroid/common/FileChannelInputStream;->loadBuffer()V

    .line 91
    invoke-direct {p0, p1, p2, p3}, Lcom/reandroid/common/FileChannelInputStream;->readBuffer([BII)I

    move-result v0

    sub-int/2addr p3, v0

    add-int/2addr p2, v0

    :goto_0
    if-lez p3, :cond_2

    .line 95
    invoke-direct {p0}, Lcom/reandroid/common/FileChannelInputStream;->isFinished()Z

    move-result v1

    if-nez v1, :cond_2

    .line 96
    invoke-direct {p0}, Lcom/reandroid/common/FileChannelInputStream;->loadBuffer()V

    .line 97
    invoke-direct {p0, p1, p2, p3}, Lcom/reandroid/common/FileChannelInputStream;->readBuffer([BII)I

    move-result v1

    add-int/2addr v0, v1

    sub-int/2addr p3, v1

    add-int/2addr p2, v1

    goto :goto_0

    :cond_2
    return v0
.end method

.method public reset()V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const-wide/16 v0, 0x0

    .line 227
    iput-wide v0, p0, Lcom/reandroid/common/FileChannelInputStream;->position:J

    .line 228
    iget v0, p0, Lcom/reandroid/common/FileChannelInputStream;->bufferLength:I

    iput v0, p0, Lcom/reandroid/common/FileChannelInputStream;->bufferPosition:I

    .line 229
    iget-object v0, p0, Lcom/reandroid/common/FileChannelInputStream;->fileChannel:Ljava/nio/channels/FileChannel;

    iget-wide v1, p0, Lcom/reandroid/common/FileChannelInputStream;->startOffset:J

    invoke-virtual {v0, v1, v2}, Ljava/nio/channels/FileChannel;->position(J)Ljava/nio/channels/FileChannel;

    return-void
.end method

.method public setAutoClosable(Z)V
    .locals 0

    .line 212
    iput-boolean p1, p0, Lcom/reandroid/common/FileChannelInputStream;->mAutoClosable:Z

    return-void
.end method

.method public skip(J)J
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const-wide/16 v0, 0x0

    cmp-long v2, p1, v0

    if-lez v2, :cond_0

    .line 184
    invoke-direct {p0, p1, p2}, Lcom/reandroid/common/FileChannelInputStream;->skipBuffer(J)I

    move-result v2

    int-to-long v2, v2

    sub-long v2, p1, v2

    cmp-long v0, v2, v0

    if-nez v0, :cond_1

    :cond_0
    return-wide p1

    .line 188
    :cond_1
    iget-wide v0, p0, Lcom/reandroid/common/FileChannelInputStream;->totalLength:J

    iget-wide v4, p0, Lcom/reandroid/common/FileChannelInputStream;->position:J

    sub-long/2addr v0, v4

    cmp-long v6, v0, v2

    if-lez v6, :cond_2

    move-wide v0, v2

    :cond_2
    add-long/2addr v4, v0

    .line 192
    iput-wide v4, p0, Lcom/reandroid/common/FileChannelInputStream;->position:J

    sub-long/2addr v2, v0

    sub-long/2addr p1, v2

    .line 195
    iget-object p0, p0, Lcom/reandroid/common/FileChannelInputStream;->fileChannel:Ljava/nio/channels/FileChannel;

    invoke-virtual {p0}, Ljava/nio/channels/FileChannel;->position()J

    move-result-wide v2

    add-long/2addr v2, v0

    invoke-virtual {p0, v2, v3}, Ljava/nio/channels/FileChannel;->position(J)Ljava/nio/channels/FileChannel;

    return-wide p1
.end method

.method public toString()Ljava/lang/String;
    .locals 3

    .line 248
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-wide v1, p0, Lcom/reandroid/common/FileChannelInputStream;->position:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " / "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-wide v1, p0, Lcom/reandroid/common/FileChannelInputStream;->totalLength:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public transferTo(Ljava/io/OutputStream;)J
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 161
    invoke-direct {p0}, Lcom/reandroid/common/FileChannelInputStream;->isFinished()Z

    move-result v0

    const-wide/16 v1, 0x0

    if-eqz v0, :cond_0

    return-wide v1

    .line 164
    :cond_0
    :goto_0
    invoke-direct {p0}, Lcom/reandroid/common/FileChannelInputStream;->isFinished()Z

    move-result v0

    if-nez v0, :cond_1

    .line 165
    invoke-direct {p0}, Lcom/reandroid/common/FileChannelInputStream;->loadBuffer()V

    .line 166
    iget v0, p0, Lcom/reandroid/common/FileChannelInputStream;->bufferPosition:I

    .line 167
    iget v3, p0, Lcom/reandroid/common/FileChannelInputStream;->bufferLength:I

    sub-int/2addr v3, v0

    if-lez v3, :cond_1

    .line 171
    iget-object v4, p0, Lcom/reandroid/common/FileChannelInputStream;->buffer:[B

    invoke-virtual {p1, v4, v0, v3}, Ljava/io/OutputStream;->write([BII)V

    .line 172
    iget v0, p0, Lcom/reandroid/common/FileChannelInputStream;->bufferPosition:I

    add-int/2addr v0, v3

    iput v0, p0, Lcom/reandroid/common/FileChannelInputStream;->bufferPosition:I

    .line 173
    iget-wide v4, p0, Lcom/reandroid/common/FileChannelInputStream;->position:J

    int-to-long v6, v3

    add-long/2addr v4, v6

    iput-wide v4, p0, Lcom/reandroid/common/FileChannelInputStream;->position:J

    add-long/2addr v1, v6

    goto :goto_0

    :cond_1
    return-wide v1
.end method
