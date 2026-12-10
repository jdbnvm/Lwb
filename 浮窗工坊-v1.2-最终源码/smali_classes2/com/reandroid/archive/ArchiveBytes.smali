.class public Lcom/reandroid/archive/ArchiveBytes;
.super Lcom/reandroid/archive/Archive;
.source "ArchiveBytes.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/reandroid/archive/Archive<",
        "Lcom/reandroid/archive/io/ZipByteInput;",
        ">;"
    }
.end annotation


# direct methods
.method public constructor <init>(Lcom/reandroid/archive/io/ZipByteInput;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 30
    invoke-direct {p0, p1}, Lcom/reandroid/archive/Archive;-><init>(Lcom/reandroid/archive/io/ZipInput;)V

    return-void
.end method

.method public constructor <init>(Ljava/io/InputStream;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 36
    invoke-static {p1}, Lcom/reandroid/utils/io/IOUtil;->readFully(Ljava/io/InputStream;)[B

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/reandroid/archive/ArchiveBytes;-><init>([B)V

    return-void
.end method

.method public constructor <init>([B)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 33
    new-instance v0, Lcom/reandroid/archive/io/ZipByteInput;

    invoke-direct {v0, p1}, Lcom/reandroid/archive/io/ZipByteInput;-><init>([B)V

    invoke-direct {p0, v0}, Lcom/reandroid/archive/Archive;-><init>(Lcom/reandroid/archive/io/ZipInput;)V

    return-void
.end method


# virtual methods
.method createInputSource(Lcom/reandroid/archive/ArchiveEntry;)Lcom/reandroid/archive/InputSource;
    .locals 1

    .line 40
    new-instance v0, Lcom/reandroid/archive/io/ArchiveByteEntrySource;

    invoke-virtual {p0}, Lcom/reandroid/archive/ArchiveBytes;->getZipInput()Lcom/reandroid/archive/io/ZipInput;

    move-result-object p0

    check-cast p0, Lcom/reandroid/archive/io/ZipByteInput;

    invoke-direct {v0, p0, p1}, Lcom/reandroid/archive/io/ArchiveByteEntrySource;-><init>(Lcom/reandroid/archive/io/ZipByteInput;Lcom/reandroid/archive/ArchiveEntry;)V

    return-object v0
.end method

.method extractStored(Ljava/io/File;Lcom/reandroid/archive/ArchiveEntry;)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 44
    invoke-virtual {p0}, Lcom/reandroid/archive/ArchiveBytes;->getZipInput()Lcom/reandroid/archive/io/ZipInput;

    move-result-object p0

    check-cast p0, Lcom/reandroid/archive/io/ZipByteInput;

    invoke-virtual {p2}, Lcom/reandroid/archive/ArchiveEntry;->getFileOffset()J

    move-result-wide v0

    .line 45
    invoke-virtual {p2}, Lcom/reandroid/archive/ArchiveEntry;->getDataSize()J

    move-result-wide v2

    .line 44
    invoke-virtual {p0, v0, v1, v2, v3}, Lcom/reandroid/archive/io/ZipByteInput;->getInputStream(JJ)Ljava/io/InputStream;

    move-result-object p0

    .line 46
    invoke-static {p0, p1}, Lcom/reandroid/utils/io/IOUtil;->writeAll(Ljava/io/InputStream;Ljava/io/File;)V

    return-void
.end method
