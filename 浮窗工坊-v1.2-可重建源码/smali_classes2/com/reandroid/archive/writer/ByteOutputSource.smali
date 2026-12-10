.class Lcom/reandroid/archive/writer/ByteOutputSource;
.super Lcom/reandroid/archive/writer/OutputSource;
.source "ByteOutputSource.java"


# direct methods
.method constructor <init>(Lcom/reandroid/archive/InputSource;)V
    .locals 0

    .line 25
    invoke-direct {p0, p1}, Lcom/reandroid/archive/writer/OutputSource;-><init>(Lcom/reandroid/archive/InputSource;)V

    return-void
.end method


# virtual methods
.method writeApk(Lcom/reandroid/archive/io/ZipByteOutput;Lcom/reandroid/archive/writer/ZipAligner;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 28
    new-instance v0, Lcom/reandroid/archive/io/ZipByteOutput;

    invoke-direct {v0}, Lcom/reandroid/archive/io/ZipByteOutput;-><init>()V

    .line 29
    invoke-virtual {p0, v0}, Lcom/reandroid/archive/writer/ByteOutputSource;->writeBuffer(Lcom/reandroid/archive/io/ZipOutput;)V

    .line 30
    invoke-virtual {v0}, Lcom/reandroid/archive/io/ZipByteOutput;->close()V

    .line 31
    invoke-virtual {p0, p1, p2}, Lcom/reandroid/archive/writer/ByteOutputSource;->writeLFH(Lcom/reandroid/archive/io/ZipOutput;Lcom/reandroid/archive/writer/ZipAligner;)V

    .line 32
    invoke-virtual {p0}, Lcom/reandroid/archive/writer/ByteOutputSource;->getLocalFileHeader()Lcom/reandroid/archive/block/LocalFileHeader;

    move-result-object p2

    invoke-virtual {p1}, Lcom/reandroid/archive/io/ZipByteOutput;->position()J

    move-result-wide v1

    invoke-virtual {p2, v1, v2}, Lcom/reandroid/archive/block/LocalFileHeader;->setFileOffset(J)V

    .line 33
    invoke-virtual {v0}, Lcom/reandroid/archive/io/ZipByteOutput;->toByteArray()[B

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/reandroid/archive/io/ZipByteOutput;->write([B)V

    .line 34
    invoke-virtual {p0, p1}, Lcom/reandroid/archive/writer/ByteOutputSource;->writeDD(Lcom/reandroid/archive/io/ZipOutput;)V

    return-void
.end method
