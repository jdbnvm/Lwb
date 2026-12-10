.class public Lcom/reandroid/archive/writer/ApkFileWriter;
.super Lcom/reandroid/archive/writer/ApkWriter;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/reandroid/archive/writer/ApkWriter<",
        "Lcom/reandroid/archive/io/ZipFileOutput;",
        "Lcom/reandroid/archive/writer/FileOutputSource;",
        ">;"
    }
.end annotation


# instance fields
.field private buffer:Lcom/reandroid/archive/writer/BufferFileInput;


# direct methods
.method public constructor <init>(Ljava/io/File;[Lcom/reandroid/archive/InputSource;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    new-instance v0, Lcom/reandroid/archive/io/ZipFileOutput;

    invoke-direct {v0, p1}, Lcom/reandroid/archive/io/ZipFileOutput;-><init>(Ljava/io/File;)V

    invoke-direct {p0, v0, p2}, Lcom/reandroid/archive/writer/ApkWriter;-><init>(Lcom/reandroid/archive/io/ZipOutput;[Lcom/reandroid/archive/InputSource;)V

    return-void
.end method

.method private getBufferFile()Ljava/io/File;
    .locals 3

    invoke-virtual {p0}, Lcom/reandroid/archive/writer/ApkFileWriter;->getZipOutput()Lcom/reandroid/archive/io/ZipOutput;

    move-result-object p0

    check-cast p0, Lcom/reandroid/archive/io/ZipFileOutput;

    invoke-virtual {p0}, Lcom/reandroid/archive/io/ZipFileOutput;->getFile()Ljava/io/File;

    move-result-object p0

    invoke-virtual {p0}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v0

    invoke-virtual {p0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "tmp"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    if-eqz v0, :cond_0

    new-instance v1, Ljava/io/File;

    invoke-direct {v1, v0, p0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    new-instance v1, Ljava/io/File;

    invoke-direct {v1, p0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    :goto_0
    invoke-virtual {v1}, Ljava/io/File;->deleteOnExit()V

    return-object v1
.end method

.method private writeBuffer([Lcom/reandroid/archive/writer/FileOutputSource;)Lcom/reandroid/archive/writer/BufferFileInput;
    .locals 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-direct {p0}, Lcom/reandroid/archive/writer/ApkFileWriter;->getBufferFile()Ljava/io/File;

    move-result-object v0

    new-instance v1, Lcom/reandroid/archive/writer/BufferFileOutput;

    invoke-direct {v1, v0}, Lcom/reandroid/archive/writer/BufferFileOutput;-><init>(Ljava/io/File;)V

    new-instance v2, Lcom/reandroid/archive/writer/BufferFileInput;

    invoke-direct {v2, v0}, Lcom/reandroid/archive/writer/BufferFileInput;-><init>(Ljava/io/File;)V

    array-length v0, p1

    const/4 v3, 0x0

    const/4 v4, 0x0

    :goto_0
    if-ge v4, v0, :cond_1

    aget-object v5, p1, v4

    invoke-virtual {v5}, Lcom/reandroid/archive/writer/FileOutputSource;->getInputSource()Lcom/reandroid/archive/InputSource;

    move-result-object v6

    if-nez v3, :cond_0

    sget-object v7, Lcom/reandroid/arsc/chunk/TableBlock;->FILE_NAME:Ljava/lang/String;

    invoke-virtual {v6}, Lcom/reandroid/archive/InputSource;->getAlias()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_0

    move-object v3, v5

    goto :goto_1

    :cond_0
    invoke-virtual {v6}, Lcom/reandroid/archive/InputSource;->getAlias()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6}, Lcom/reandroid/archive/InputSource;->getMethod()I

    move-result v6

    invoke-virtual {v1}, Lcom/reandroid/archive/writer/BufferFileOutput;->position()J

    move-result-wide v8

    invoke-virtual {p0, v7, v6, v8, v9}, Lcom/reandroid/archive/writer/ApkFileWriter;->onCompressFileProgress(Ljava/lang/String;IJ)V

    invoke-virtual {v5, v2, v1}, Lcom/reandroid/archive/writer/FileOutputSource;->makeBuffer(Lcom/reandroid/archive/writer/BufferFileInput;Lcom/reandroid/archive/writer/BufferFileOutput;)V

    :goto_1
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_1
    if-eqz v3, :cond_2

    invoke-virtual {v3, v2, v1}, Lcom/reandroid/archive/writer/FileOutputSource;->makeBuffer(Lcom/reandroid/archive/writer/BufferFileInput;Lcom/reandroid/archive/writer/BufferFileOutput;)V

    :cond_2
    invoke-virtual {v1}, Lcom/reandroid/archive/writer/BufferFileOutput;->close()V

    return-object v2
.end method


# virtual methods
.method closeBuffer()V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object p0, p0, Lcom/reandroid/archive/writer/ApkFileWriter;->buffer:Lcom/reandroid/archive/writer/BufferFileInput;

    invoke-virtual {p0}, Lcom/reandroid/archive/writer/BufferFileInput;->close()V

    return-void
.end method

.method createOutArray(I)[Lcom/reandroid/archive/writer/FileOutputSource;
    .locals 0

    new-array p0, p1, [Lcom/reandroid/archive/writer/FileOutputSource;

    return-object p0
.end method

.method bridge synthetic createOutArray(I)[Lcom/reandroid/archive/writer/OutputSource;
    .locals 0

    invoke-virtual {p0, p1}, Lcom/reandroid/archive/writer/ApkFileWriter;->createOutArray(I)[Lcom/reandroid/archive/writer/FileOutputSource;

    move-result-object p0

    return-object p0
.end method

.method prepareOutputs([Lcom/reandroid/archive/writer/FileOutputSource;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const-string v0, "Buffering compress changed files ..."

    invoke-virtual {p0, v0}, Lcom/reandroid/archive/writer/ApkFileWriter;->logMessage(Ljava/lang/String;)V

    invoke-direct {p0, p1}, Lcom/reandroid/archive/writer/ApkFileWriter;->writeBuffer([Lcom/reandroid/archive/writer/FileOutputSource;)Lcom/reandroid/archive/writer/BufferFileInput;

    move-result-object p1

    invoke-virtual {p1}, Lcom/reandroid/archive/writer/BufferFileInput;->unlock()V

    iput-object p1, p0, Lcom/reandroid/archive/writer/ApkFileWriter;->buffer:Lcom/reandroid/archive/writer/BufferFileInput;

    return-void
.end method

.method bridge synthetic prepareOutputs([Lcom/reandroid/archive/writer/OutputSource;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    check-cast p1, [Lcom/reandroid/archive/writer/FileOutputSource;

    invoke-virtual {p0, p1}, Lcom/reandroid/archive/writer/ApkFileWriter;->prepareOutputs([Lcom/reandroid/archive/writer/FileOutputSource;)V

    return-void
.end method

.method toOutputSource(Lcom/reandroid/archive/InputSource;)Lcom/reandroid/archive/writer/FileOutputSource;
    .locals 1

    instance-of p0, p1, Lcom/reandroid/archive/io/ArchiveFileEntrySource;

    if-eqz p0, :cond_0

    new-instance p0, Lcom/reandroid/archive/writer/ArchiveOutputSource;

    invoke-direct {p0, p1}, Lcom/reandroid/archive/writer/ArchiveOutputSource;-><init>(Lcom/reandroid/archive/InputSource;)V

    return-object p0

    :cond_0
    instance-of p0, p1, Lcom/reandroid/archive/RenamedInputSource;

    if-eqz p0, :cond_1

    move-object p0, p1

    check-cast p0, Lcom/reandroid/archive/RenamedInputSource;

    const-class v0, Lcom/reandroid/archive/io/ArchiveFileEntrySource;

    invoke-virtual {p0, v0}, Lcom/reandroid/archive/RenamedInputSource;->getParentInputSource(Ljava/lang/Class;)Lcom/reandroid/archive/InputSource;

    move-result-object v0

    if-eqz v0, :cond_1

    new-instance p1, Lcom/reandroid/archive/writer/RenamedArchiveSource;

    invoke-direct {p1, p0}, Lcom/reandroid/archive/writer/RenamedArchiveSource;-><init>(Lcom/reandroid/archive/RenamedInputSource;)V

    return-object p1

    :cond_1
    new-instance p0, Lcom/reandroid/archive/writer/FileOutputSource;

    invoke-direct {p0, p1}, Lcom/reandroid/archive/writer/FileOutputSource;-><init>(Lcom/reandroid/archive/InputSource;)V

    return-object p0
.end method

.method bridge synthetic toOutputSource(Lcom/reandroid/archive/InputSource;)Lcom/reandroid/archive/writer/OutputSource;
    .locals 0

    invoke-virtual {p0, p1}, Lcom/reandroid/archive/writer/ApkFileWriter;->toOutputSource(Lcom/reandroid/archive/InputSource;)Lcom/reandroid/archive/writer/FileOutputSource;

    move-result-object p0

    return-object p0
.end method

.method writeApk(Lcom/reandroid/archive/writer/FileOutputSource;Lcom/reandroid/archive/writer/ZipAligner;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p0}, Lcom/reandroid/archive/writer/ApkFileWriter;->getZipOutput()Lcom/reandroid/archive/io/ZipOutput;

    move-result-object p0

    check-cast p0, Lcom/reandroid/archive/io/ZipFileOutput;

    invoke-virtual {p1, p0, p2}, Lcom/reandroid/archive/writer/FileOutputSource;->writeApk(Lcom/reandroid/archive/io/ZipFileOutput;Lcom/reandroid/archive/writer/ZipAligner;)V

    return-void
.end method

.method bridge synthetic writeApk(Lcom/reandroid/archive/writer/OutputSource;Lcom/reandroid/archive/writer/ZipAligner;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    check-cast p1, Lcom/reandroid/archive/writer/FileOutputSource;

    invoke-virtual {p0, p1, p2}, Lcom/reandroid/archive/writer/ApkFileWriter;->writeApk(Lcom/reandroid/archive/writer/FileOutputSource;Lcom/reandroid/archive/writer/ZipAligner;)V

    return-void
.end method
