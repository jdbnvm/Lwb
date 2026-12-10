.class Lcom/reandroid/archive/writer/FileOutputSource;
.super Lcom/reandroid/archive/writer/OutputSource;
.source "FileOutputSource.java"


# instance fields
.field private entryBuffer:Lcom/reandroid/archive/writer/EntryBuffer;


# direct methods
.method constructor <init>(Lcom/reandroid/archive/InputSource;)V
    .locals 0

    .line 30
    invoke-direct {p0, p1}, Lcom/reandroid/archive/writer/OutputSource;-><init>(Lcom/reandroid/archive/InputSource;)V

    return-void
.end method

.method private writeBuffer(Lcom/reandroid/archive/writer/BufferFileInput;Lcom/reandroid/archive/io/ZipOutput;)Lcom/reandroid/archive/writer/EntryBuffer;
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 45
    invoke-virtual {p2}, Lcom/reandroid/archive/io/ZipOutput;->position()J

    move-result-wide v2

    .line 46
    invoke-virtual {p0, p2}, Lcom/reandroid/archive/writer/FileOutputSource;->writeBuffer(Lcom/reandroid/archive/io/ZipOutput;)V

    .line 47
    invoke-virtual {p2}, Lcom/reandroid/archive/io/ZipOutput;->position()J

    move-result-wide v0

    sub-long v4, v0, v2

    .line 48
    new-instance v0, Lcom/reandroid/archive/writer/EntryBuffer;

    move-object v1, p1

    invoke-direct/range {v0 .. v5}, Lcom/reandroid/archive/writer/EntryBuffer;-><init>(Lcom/reandroid/archive/io/ZipFileInput;JJ)V

    return-object v0
.end method

.method private writeData(Ljava/nio/channels/FileChannel;JLcom/reandroid/archive/io/ZipFileOutput;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 63
    invoke-virtual {p4}, Lcom/reandroid/archive/io/ZipFileOutput;->position()J

    move-result-wide v0

    .line 64
    invoke-virtual {p0}, Lcom/reandroid/archive/writer/FileOutputSource;->getLocalFileHeader()Lcom/reandroid/archive/block/LocalFileHeader;

    move-result-object p0

    .line 65
    invoke-virtual {p0, v0, v1}, Lcom/reandroid/archive/block/LocalFileHeader;->setFileOffset(J)V

    .line 66
    invoke-virtual {p4, p1, p2, p3}, Lcom/reandroid/archive/io/ZipFileOutput;->write(Ljava/nio/channels/FileChannel;J)V

    return-void
.end method


# virtual methods
.method makeBuffer(Lcom/reandroid/archive/writer/BufferFileInput;Lcom/reandroid/archive/writer/BufferFileOutput;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 33
    iget-object v0, p0, Lcom/reandroid/archive/writer/FileOutputSource;->entryBuffer:Lcom/reandroid/archive/writer/EntryBuffer;

    if-eqz v0, :cond_0

    return-void

    .line 37
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/archive/writer/FileOutputSource;->makeFromEntry()Lcom/reandroid/archive/writer/EntryBuffer;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 39
    iput-object v0, p0, Lcom/reandroid/archive/writer/FileOutputSource;->entryBuffer:Lcom/reandroid/archive/writer/EntryBuffer;

    return-void

    .line 42
    :cond_1
    invoke-direct {p0, p1, p2}, Lcom/reandroid/archive/writer/FileOutputSource;->writeBuffer(Lcom/reandroid/archive/writer/BufferFileInput;Lcom/reandroid/archive/io/ZipOutput;)Lcom/reandroid/archive/writer/EntryBuffer;

    move-result-object p1

    iput-object p1, p0, Lcom/reandroid/archive/writer/FileOutputSource;->entryBuffer:Lcom/reandroid/archive/writer/EntryBuffer;

    return-void
.end method

.method makeFromEntry()Lcom/reandroid/archive/writer/EntryBuffer;
    .locals 0

    const/4 p0, 0x0

    return-object p0
.end method

.method writeApk(Lcom/reandroid/archive/io/ZipFileOutput;Lcom/reandroid/archive/writer/ZipAligner;)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 54
    invoke-virtual {p0}, Lcom/reandroid/archive/writer/FileOutputSource;->logLargeFileWrite()V

    .line 55
    iget-object v0, p0, Lcom/reandroid/archive/writer/FileOutputSource;->entryBuffer:Lcom/reandroid/archive/writer/EntryBuffer;

    .line 56
    invoke-virtual {v0}, Lcom/reandroid/archive/writer/EntryBuffer;->getZipFileInput()Lcom/reandroid/archive/io/ZipFileInput;

    move-result-object v1

    invoke-virtual {v1}, Lcom/reandroid/archive/io/ZipFileInput;->getFileChannel()Ljava/nio/channels/FileChannel;

    move-result-object v1

    .line 57
    invoke-virtual {v0}, Lcom/reandroid/archive/writer/EntryBuffer;->getOffset()J

    move-result-wide v2

    invoke-virtual {v1, v2, v3}, Ljava/nio/channels/FileChannel;->position(J)Ljava/nio/channels/FileChannel;

    .line 58
    invoke-virtual {p0, p1, p2}, Lcom/reandroid/archive/writer/FileOutputSource;->writeLFH(Lcom/reandroid/archive/io/ZipOutput;Lcom/reandroid/archive/writer/ZipAligner;)V

    .line 59
    invoke-virtual {v0}, Lcom/reandroid/archive/writer/EntryBuffer;->getLength()J

    move-result-wide v2

    invoke-direct {p0, v1, v2, v3, p1}, Lcom/reandroid/archive/writer/FileOutputSource;->writeData(Ljava/nio/channels/FileChannel;JLcom/reandroid/archive/io/ZipFileOutput;)V

    .line 60
    invoke-virtual {p0, p1}, Lcom/reandroid/archive/writer/FileOutputSource;->writeDD(Lcom/reandroid/archive/io/ZipOutput;)V

    return-void
.end method
