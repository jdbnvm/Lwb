.class public Lcom/reandroid/archive/io/ArchiveFileEntrySource;
.super Lcom/reandroid/archive/io/ArchiveEntrySource;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/reandroid/archive/io/ArchiveEntrySource<",
        "Lcom/reandroid/archive/io/ZipFileInput;",
        ">;"
    }
.end annotation


# direct methods
.method public constructor <init>(Lcom/reandroid/archive/io/ZipFileInput;Lcom/reandroid/archive/ArchiveEntry;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/reandroid/archive/io/ArchiveEntrySource;-><init>(Lcom/reandroid/archive/io/ZipInput;Lcom/reandroid/archive/ArchiveEntry;)V

    invoke-virtual {p2}, Lcom/reandroid/archive/ArchiveEntry;->getIndex()I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/reandroid/archive/io/ArchiveFileEntrySource;->setSort(I)V

    return-void
.end method


# virtual methods
.method public getBytes(I)[B
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p0}, Lcom/reandroid/archive/io/ArchiveFileEntrySource;->getFileChannel()Ljava/nio/channels/FileChannel;

    move-result-object v0

    invoke-virtual {p0}, Lcom/reandroid/archive/io/ArchiveFileEntrySource;->getMethod()I

    move-result v1

    sget v2, Lcom/reandroid/archive/Archive;->STORED:I

    if-ne v1, v2, :cond_0

    if-eqz v0, :cond_0

    new-array p0, p1, [B

    invoke-static {p0}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/nio/channels/FileChannel;->read(Ljava/nio/ByteBuffer;)I

    return-object p0

    :cond_0
    invoke-super {p0, p1}, Lcom/reandroid/archive/io/ArchiveEntrySource;->getBytes(I)[B

    move-result-object p0

    return-object p0
.end method

.method getFileChannel()Ljava/nio/channels/FileChannel;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p0}, Lcom/reandroid/archive/io/ArchiveFileEntrySource;->getZipSource()Lcom/reandroid/archive/io/ZipInput;

    move-result-object v0

    check-cast v0, Lcom/reandroid/archive/io/ZipFileInput;

    invoke-virtual {v0}, Lcom/reandroid/archive/io/ZipFileInput;->getFileChannel()Ljava/nio/channels/FileChannel;

    move-result-object v0

    invoke-virtual {p0}, Lcom/reandroid/archive/io/ArchiveFileEntrySource;->getArchiveEntry()Lcom/reandroid/archive/ArchiveEntry;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/archive/ArchiveEntry;->getFileOffset()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Ljava/nio/channels/FileChannel;->position(J)Ljava/nio/channels/FileChannel;

    return-object v0
.end method

.method public write(Ljava/io/File;)V
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p0}, Lcom/reandroid/archive/io/ArchiveFileEntrySource;->getFileChannel()Ljava/nio/channels/FileChannel;

    move-result-object v1

    invoke-virtual {p0}, Lcom/reandroid/archive/io/ArchiveFileEntrySource;->getMethod()I

    move-result v0

    sget v2, Lcom/reandroid/archive/Archive;->STORED:I

    if-ne v0, v2, :cond_1

    if-eqz v1, :cond_1

    invoke-static {p1}, Lcom/reandroid/utils/io/FileUtil;->openWriteChannel(Ljava/io/File;)Ljava/nio/channels/FileChannel;

    move-result-object v0

    invoke-virtual {p0}, Lcom/reandroid/archive/io/ArchiveFileEntrySource;->getLength()J

    move-result-wide p0

    const-wide/16 v6, 0x0

    move-wide v4, p0

    move-wide v2, v6

    :goto_0
    cmp-long p0, v4, v6

    if-lez p0, :cond_0

    invoke-virtual/range {v0 .. v5}, Ljava/nio/channels/FileChannel;->transferFrom(Ljava/nio/channels/ReadableByteChannel;JJ)J

    move-result-wide p0

    add-long/2addr v2, p0

    sub-long/2addr v4, p0

    goto :goto_0

    :cond_0
    invoke-virtual {v0}, Ljava/nio/channels/FileChannel;->close()V

    return-void

    :cond_1
    invoke-super {p0, p1}, Lcom/reandroid/archive/io/ArchiveEntrySource;->write(Ljava/io/File;)V

    return-void
.end method
