.class public Lcom/reandroid/archive/ArchiveFile;
.super Lcom/reandroid/archive/Archive;
.source "ArchiveFile.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/reandroid/archive/Archive<",
        "Lcom/reandroid/archive/io/ZipFileInput;",
        ">;"
    }
.end annotation


# direct methods
.method public constructor <init>(Lcom/reandroid/archive/io/ZipFileInput;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 29
    invoke-direct {p0, p1}, Lcom/reandroid/archive/Archive;-><init>(Lcom/reandroid/archive/io/ZipInput;)V

    return-void
.end method

.method public constructor <init>(Ljava/io/File;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 32
    new-instance v0, Lcom/reandroid/archive/io/ZipFileInput;

    invoke-direct {v0, p1}, Lcom/reandroid/archive/io/ZipFileInput;-><init>(Ljava/io/File;)V

    invoke-direct {p0, v0}, Lcom/reandroid/archive/ArchiveFile;-><init>(Lcom/reandroid/archive/io/ZipFileInput;)V

    return-void
.end method


# virtual methods
.method createInputSource(Lcom/reandroid/archive/ArchiveEntry;)Lcom/reandroid/archive/InputSource;
    .locals 1

    .line 37
    new-instance v0, Lcom/reandroid/archive/io/ArchiveFileEntrySource;

    invoke-virtual {p0}, Lcom/reandroid/archive/ArchiveFile;->getZipInput()Lcom/reandroid/archive/io/ZipInput;

    move-result-object p0

    check-cast p0, Lcom/reandroid/archive/io/ZipFileInput;

    invoke-direct {v0, p0, p1}, Lcom/reandroid/archive/io/ArchiveFileEntrySource;-><init>(Lcom/reandroid/archive/io/ZipFileInput;Lcom/reandroid/archive/ArchiveEntry;)V

    return-object v0
.end method

.method extractStored(Ljava/io/File;Lcom/reandroid/archive/ArchiveEntry;)V
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 41
    invoke-static {p1}, Lcom/reandroid/utils/io/FileUtil;->openWriteChannel(Ljava/io/File;)Ljava/nio/channels/FileChannel;

    move-result-object v0

    .line 42
    invoke-virtual {p0}, Lcom/reandroid/archive/ArchiveFile;->getZipInput()Lcom/reandroid/archive/io/ZipInput;

    move-result-object p0

    check-cast p0, Lcom/reandroid/archive/io/ZipFileInput;

    invoke-virtual {p0}, Lcom/reandroid/archive/io/ZipFileInput;->getFileChannel()Ljava/nio/channels/FileChannel;

    move-result-object v1

    .line 43
    invoke-virtual {p2}, Lcom/reandroid/archive/ArchiveEntry;->getFileOffset()J

    move-result-wide p0

    invoke-virtual {v1, p0, p1}, Ljava/nio/channels/FileChannel;->position(J)Ljava/nio/channels/FileChannel;

    .line 46
    invoke-virtual {p2}, Lcom/reandroid/archive/ArchiveEntry;->getDataSize()J

    move-result-wide p0

    const-wide/16 v6, 0x0

    move-wide v4, p0

    move-wide v2, v6

    :goto_0
    cmp-long p0, v4, v6

    if-lez p0, :cond_0

    .line 49
    invoke-virtual/range {v0 .. v5}, Ljava/nio/channels/FileChannel;->transferFrom(Ljava/nio/channels/ReadableByteChannel;JJ)J

    move-result-wide p0

    add-long/2addr v2, p0

    sub-long/2addr v4, p0

    goto :goto_0

    .line 54
    :cond_0
    invoke-virtual {v0}, Ljava/nio/channels/FileChannel;->close()V

    return-void
.end method
