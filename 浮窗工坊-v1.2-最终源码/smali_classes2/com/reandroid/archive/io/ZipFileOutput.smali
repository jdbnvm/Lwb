.class public Lcom/reandroid/archive/io/ZipFileOutput;
.super Lcom/reandroid/archive/io/ZipOutput;
.source "ZipFileOutput.java"


# instance fields
.field private final file:Ljava/io/File;

.field private fileChannel:Ljava/nio/channels/FileChannel;

.field private outputStream:Lcom/reandroid/archive/io/FileChannelOutputStream;


# direct methods
.method public constructor <init>(Ljava/io/File;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 30
    invoke-direct {p0}, Lcom/reandroid/archive/io/ZipOutput;-><init>()V

    .line 31
    invoke-static {p1}, Lcom/reandroid/archive/io/ZipFileOutput;->initFile(Ljava/io/File;)V

    .line 32
    iput-object p1, p0, Lcom/reandroid/archive/io/ZipFileOutput;->file:Ljava/io/File;

    return-void
.end method

.method private getFileChannel()Ljava/nio/channels/FileChannel;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 77
    iget-object v0, p0, Lcom/reandroid/archive/io/ZipFileOutput;->fileChannel:Ljava/nio/channels/FileChannel;

    if-eqz v0, :cond_0

    return-object v0

    .line 81
    :cond_0
    monitor-enter p0

    .line 82
    :try_start_0
    iget-object v0, p0, Lcom/reandroid/archive/io/ZipFileOutput;->file:Ljava/io/File;

    invoke-static {v0}, Lcom/reandroid/utils/io/FileUtil;->openWriteChannel(Ljava/io/File;)Ljava/nio/channels/FileChannel;

    move-result-object v0

    .line 83
    iput-object v0, p0, Lcom/reandroid/archive/io/ZipFileOutput;->fileChannel:Ljava/nio/channels/FileChannel;

    .line 84
    monitor-exit p0

    return-object v0

    .line 85
    :goto_0
    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0

    :catchall_0
    move-exception v0

    goto :goto_0
.end method

.method private static initFile(Ljava/io/File;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 116
    invoke-virtual {p0}, Ljava/io/File;->isDirectory()Z

    move-result v0

    if-nez v0, :cond_2

    .line 119
    invoke-virtual {p0}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 120
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    if-nez v1, :cond_0

    .line 121
    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    .line 123
    :cond_0
    invoke-virtual {p0}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 124
    invoke-virtual {p0}, Ljava/io/File;->delete()Z

    .line 126
    :cond_1
    invoke-virtual {p0}, Ljava/io/File;->createNewFile()Z

    return-void

    .line 117
    :cond_2
    new-instance v0, Ljava/io/IOException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Not file: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
.end method


# virtual methods
.method public close()V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 63
    iget-object p0, p0, Lcom/reandroid/archive/io/ZipFileOutput;->fileChannel:Ljava/nio/channels/FileChannel;

    if-eqz p0, :cond_0

    .line 65
    invoke-virtual {p0}, Ljava/nio/channels/FileChannel;->close()V

    :cond_0
    return-void
.end method

.method public getFile()Ljava/io/File;
    .locals 0

    .line 35
    iget-object p0, p0, Lcom/reandroid/archive/io/ZipFileOutput;->file:Ljava/io/File;

    return-object p0
.end method

.method public getOutputStream()Lcom/reandroid/archive/io/FileChannelOutputStream;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 106
    iget-object v0, p0, Lcom/reandroid/archive/io/ZipFileOutput;->outputStream:Lcom/reandroid/archive/io/FileChannelOutputStream;

    if-nez v0, :cond_0

    .line 108
    new-instance v0, Lcom/reandroid/archive/io/FileChannelOutputStream;

    invoke-direct {p0}, Lcom/reandroid/archive/io/ZipFileOutput;->getFileChannel()Ljava/nio/channels/FileChannel;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/reandroid/archive/io/FileChannelOutputStream;-><init>(Ljava/nio/channels/FileChannel;)V

    .line 109
    iput-object v0, p0, Lcom/reandroid/archive/io/ZipFileOutput;->outputStream:Lcom/reandroid/archive/io/FileChannelOutputStream;

    :cond_0
    return-object v0
.end method

.method public bridge synthetic getOutputStream()Ljava/io/OutputStream;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 26
    invoke-virtual {p0}, Lcom/reandroid/archive/io/ZipFileOutput;->getOutputStream()Lcom/reandroid/archive/io/FileChannelOutputStream;

    move-result-object p0

    return-object p0
.end method

.method public isOpen()Z
    .locals 0

    .line 70
    iget-object p0, p0, Lcom/reandroid/archive/io/ZipFileOutput;->fileChannel:Ljava/nio/channels/FileChannel;

    if-eqz p0, :cond_0

    .line 72
    invoke-virtual {p0}, Ljava/nio/channels/FileChannel;->isOpen()Z

    move-result p0

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public position()J
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 55
    invoke-direct {p0}, Lcom/reandroid/archive/io/ZipFileOutput;->getFileChannel()Ljava/nio/channels/FileChannel;

    move-result-object p0

    invoke-virtual {p0}, Ljava/nio/channels/FileChannel;->position()J

    move-result-wide v0

    return-wide v0
.end method

.method public position(J)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 59
    invoke-direct {p0}, Lcom/reandroid/archive/io/ZipFileOutput;->getFileChannel()Ljava/nio/channels/FileChannel;

    move-result-object p0

    invoke-virtual {p0, p1, p2}, Ljava/nio/channels/FileChannel;->position(J)Ljava/nio/channels/FileChannel;

    return-void
.end method

.method public write(Ljava/io/InputStream;)V
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 90
    invoke-direct {p0}, Lcom/reandroid/archive/io/ZipFileOutput;->getFileChannel()Ljava/nio/channels/FileChannel;

    move-result-object p0

    .line 91
    invoke-virtual {p0}, Ljava/nio/channels/FileChannel;->position()J

    move-result-wide v0

    const v2, 0x9c4000

    .line 93
    new-array v3, v2, [B

    const-wide/16 v4, 0x0

    :goto_0
    const/4 v6, 0x0

    .line 96
    invoke-virtual {p1, v3, v6, v2}, Ljava/io/InputStream;->read([BII)I

    move-result v7

    if-lez v7, :cond_0

    .line 97
    invoke-static {v3, v6, v7}, Ljava/nio/ByteBuffer;->wrap([BII)Ljava/nio/ByteBuffer;

    move-result-object v6

    .line 98
    invoke-virtual {p0, v6}, Ljava/nio/channels/FileChannel;->write(Ljava/nio/ByteBuffer;)I

    int-to-long v6, v7

    add-long/2addr v4, v6

    goto :goto_0

    .line 101
    :cond_0
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V

    add-long/2addr v0, v4

    .line 102
    invoke-virtual {p0, v0, v1}, Ljava/nio/channels/FileChannel;->position(J)Ljava/nio/channels/FileChannel;

    return-void
.end method

.method public write(Ljava/nio/channels/FileChannel;J)V
    .locals 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 38
    invoke-direct {p0}, Lcom/reandroid/archive/io/ZipFileOutput;->getFileChannel()Ljava/nio/channels/FileChannel;

    move-result-object v0

    .line 39
    invoke-virtual {v0}, Ljava/nio/channels/FileChannel;->position()J

    move-result-wide v6

    const-wide/16 v8, 0x0

    move-wide v4, p2

    move-wide p2, v8

    :goto_0
    cmp-long p0, v4, v8

    if-lez p0, :cond_0

    add-long v2, v6, p2

    move-object v1, p1

    .line 45
    invoke-virtual/range {v0 .. v5}, Ljava/nio/channels/FileChannel;->transferFrom(Ljava/nio/channels/ReadableByteChannel;JJ)J

    move-result-wide p0

    add-long/2addr p2, p0

    sub-long/2addr v4, p0

    move-object p1, v1

    goto :goto_0

    :cond_0
    add-long/2addr v6, p2

    .line 50
    invoke-virtual {v0, v6, v7}, Ljava/nio/channels/FileChannel;->position(J)Ljava/nio/channels/FileChannel;

    return-void
.end method
