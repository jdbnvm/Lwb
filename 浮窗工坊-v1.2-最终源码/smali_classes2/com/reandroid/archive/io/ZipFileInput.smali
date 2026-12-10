.class public Lcom/reandroid/archive/io/ZipFileInput;
.super Lcom/reandroid/archive/io/ZipInput;
.source "ZipFileInput.java"


# instance fields
.field private final file:Ljava/io/File;

.field private fileChannel:Ljava/nio/channels/FileChannel;

.field private mCurrentInputStream:Ljava/io/InputStream;


# direct methods
.method public constructor <init>(Ljava/io/File;)V
    .locals 0

    .line 29
    invoke-direct {p0}, Lcom/reandroid/archive/io/ZipInput;-><init>()V

    .line 30
    iput-object p1, p0, Lcom/reandroid/archive/io/ZipFileInput;->file:Ljava/io/File;

    return-void
.end method

.method private closeChannel()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 102
    iget-object v0, p0, Lcom/reandroid/archive/io/ZipFileInput;->fileChannel:Ljava/nio/channels/FileChannel;

    if-nez v0, :cond_0

    return-void

    .line 106
    :cond_0
    monitor-enter p0

    .line 107
    :try_start_0
    invoke-virtual {v0}, Ljava/nio/channels/FileChannel;->close()V

    const/4 v0, 0x0

    .line 108
    iput-object v0, p0, Lcom/reandroid/archive/io/ZipFileInput;->fileChannel:Ljava/nio/channels/FileChannel;

    .line 109
    monitor-exit p0

    return-void

    :goto_0
    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0

    :catchall_0
    move-exception v0

    goto :goto_0
.end method

.method private closeCurrentInputStream()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 112
    iget-object v0, p0, Lcom/reandroid/archive/io/ZipFileInput;->mCurrentInputStream:Ljava/io/InputStream;

    if-nez v0, :cond_0

    return-void

    .line 116
    :cond_0
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V

    const/4 v0, 0x0

    .line 117
    iput-object v0, p0, Lcom/reandroid/archive/io/ZipFileInput;->mCurrentInputStream:Ljava/io/InputStream;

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

    .line 88
    invoke-direct {p0}, Lcom/reandroid/archive/io/ZipFileInput;->closeCurrentInputStream()V

    .line 89
    invoke-direct {p0}, Lcom/reandroid/archive/io/ZipFileInput;->closeChannel()V

    return-void
.end method

.method public getFile()Ljava/io/File;
    .locals 0

    .line 34
    iget-object p0, p0, Lcom/reandroid/archive/io/ZipFileInput;->file:Ljava/io/File;

    return-object p0
.end method

.method public getFileChannel()Ljava/nio/channels/FileChannel;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 76
    iget-object v0, p0, Lcom/reandroid/archive/io/ZipFileInput;->fileChannel:Ljava/nio/channels/FileChannel;

    if-eqz v0, :cond_0

    return-object v0

    .line 80
    :cond_0
    monitor-enter p0

    .line 81
    :try_start_0
    iget-object v0, p0, Lcom/reandroid/archive/io/ZipFileInput;->file:Ljava/io/File;

    invoke-static {v0}, Lcom/reandroid/utils/io/FileUtil;->openReadChannel(Ljava/io/File;)Ljava/nio/channels/FileChannel;

    move-result-object v0

    .line 82
    iput-object v0, p0, Lcom/reandroid/archive/io/ZipFileInput;->fileChannel:Ljava/nio/channels/FileChannel;

    .line 83
    monitor-exit p0

    return-object v0

    .line 84
    :goto_0
    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0

    :catchall_0
    move-exception v0

    goto :goto_0
.end method

.method public getFooter(I)[B
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 64
    invoke-virtual {p0}, Lcom/reandroid/archive/io/ZipFileInput;->getLength()J

    move-result-wide v0

    int-to-long v2, p1

    cmp-long v2, v2, v0

    if-lez v2, :cond_0

    long-to-int p1, v0

    :cond_0
    int-to-long v2, p1

    sub-long/2addr v0, v2

    .line 69
    invoke-virtual {p0}, Lcom/reandroid/archive/io/ZipFileInput;->getFileChannel()Ljava/nio/channels/FileChannel;

    move-result-object p0

    .line 70
    invoke-virtual {p0, v0, v1}, Ljava/nio/channels/FileChannel;->position(J)Ljava/nio/channels/FileChannel;

    .line 71
    invoke-static {p1}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object p1

    .line 72
    invoke-virtual {p0, p1}, Ljava/nio/channels/FileChannel;->read(Ljava/nio/ByteBuffer;)I

    .line 73
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object p0

    return-object p0
.end method

.method public getInputStream(JJ)Ljava/io/InputStream;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 55
    invoke-direct {p0}, Lcom/reandroid/archive/io/ZipFileInput;->closeCurrentInputStream()V

    .line 56
    invoke-virtual {p0}, Lcom/reandroid/archive/io/ZipFileInput;->getFileChannel()Ljava/nio/channels/FileChannel;

    move-result-object v0

    .line 57
    invoke-virtual {v0, p1, p2}, Ljava/nio/channels/FileChannel;->position(J)Ljava/nio/channels/FileChannel;

    .line 58
    new-instance p1, Lcom/reandroid/common/FileChannelInputStream;

    invoke-direct {p1, v0, p3, p4}, Lcom/reandroid/common/FileChannelInputStream;-><init>(Ljava/nio/channels/FileChannel;J)V

    iput-object p1, p0, Lcom/reandroid/archive/io/ZipFileInput;->mCurrentInputStream:Ljava/io/InputStream;

    return-object p1
.end method

.method public getLength()J
    .locals 2

    .line 51
    iget-object p0, p0, Lcom/reandroid/archive/io/ZipFileInput;->file:Ljava/io/File;

    invoke-virtual {p0}, Ljava/io/File;->length()J

    move-result-wide v0

    return-wide v0
.end method

.method public isOpen()Z
    .locals 1

    .line 93
    iget-object v0, p0, Lcom/reandroid/archive/io/ZipFileInput;->fileChannel:Ljava/nio/channels/FileChannel;

    if-nez v0, :cond_0

    const/4 p0, 0x0

    return p0

    .line 97
    :cond_0
    monitor-enter p0

    .line 98
    :try_start_0
    invoke-virtual {v0}, Ljava/nio/channels/FileChannel;->isOpen()Z

    move-result v0

    monitor-exit p0

    return v0

    .line 99
    :goto_0
    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0

    :catchall_0
    move-exception v0

    goto :goto_0
.end method

.method public position()J
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 39
    iget-object p0, p0, Lcom/reandroid/archive/io/ZipFileInput;->fileChannel:Ljava/nio/channels/FileChannel;

    if-eqz p0, :cond_0

    .line 41
    invoke-virtual {p0}, Ljava/nio/channels/FileChannel;->position()J

    move-result-wide v0

    return-wide v0

    :cond_0
    const-wide/16 v0, 0x0

    return-wide v0
.end method

.method public position(J)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 47
    invoke-virtual {p0}, Lcom/reandroid/archive/io/ZipFileInput;->getFileChannel()Ljava/nio/channels/FileChannel;

    move-result-object p0

    invoke-virtual {p0, p1, p2}, Ljava/nio/channels/FileChannel;->position(J)Ljava/nio/channels/FileChannel;

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 121
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "File: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p0, p0, Lcom/reandroid/archive/io/ZipFileInput;->file:Ljava/io/File;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
