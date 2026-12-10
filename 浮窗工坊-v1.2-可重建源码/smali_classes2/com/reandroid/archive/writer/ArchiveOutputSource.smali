.class public Lcom/reandroid/archive/writer/ArchiveOutputSource;
.super Lcom/reandroid/archive/writer/FileOutputSource;
.source "ArchiveOutputSource.java"


# direct methods
.method public constructor <init>(Lcom/reandroid/archive/InputSource;)V
    .locals 0

    .line 26
    invoke-direct {p0, p1}, Lcom/reandroid/archive/writer/FileOutputSource;-><init>(Lcom/reandroid/archive/InputSource;)V

    return-void
.end method


# virtual methods
.method createLocalFileHeader()Lcom/reandroid/archive/block/LocalFileHeader;
    .locals 0

    .line 46
    invoke-virtual {p0}, Lcom/reandroid/archive/writer/ArchiveOutputSource;->getArchiveSource()Lcom/reandroid/archive/io/ArchiveFileEntrySource;

    move-result-object p0

    .line 47
    invoke-virtual {p0}, Lcom/reandroid/archive/io/ArchiveFileEntrySource;->getArchiveEntry()Lcom/reandroid/archive/ArchiveEntry;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/archive/ArchiveEntry;->getLocalFileHeader()Lcom/reandroid/archive/block/LocalFileHeader;

    move-result-object p0

    .line 48
    invoke-virtual {p0}, Lcom/reandroid/archive/block/LocalFileHeader;->copy()Lcom/reandroid/archive/block/LocalFileHeader;

    move-result-object p0

    return-object p0
.end method

.method getArchiveSource()Lcom/reandroid/archive/io/ArchiveFileEntrySource;
    .locals 0

    .line 30
    invoke-super {p0}, Lcom/reandroid/archive/writer/FileOutputSource;->getInputSource()Lcom/reandroid/archive/InputSource;

    move-result-object p0

    check-cast p0, Lcom/reandroid/archive/io/ArchiveFileEntrySource;

    return-object p0
.end method

.method makeFromEntry()Lcom/reandroid/archive/writer/EntryBuffer;
    .locals 8

    .line 34
    invoke-virtual {p0}, Lcom/reandroid/archive/writer/ArchiveOutputSource;->getArchiveSource()Lcom/reandroid/archive/io/ArchiveFileEntrySource;

    move-result-object v0

    .line 35
    invoke-virtual {v0}, Lcom/reandroid/archive/io/ArchiveFileEntrySource;->getZipSource()Lcom/reandroid/archive/io/ZipInput;

    move-result-object v1

    move-object v3, v1

    check-cast v3, Lcom/reandroid/archive/io/ZipFileInput;

    .line 36
    invoke-virtual {v0}, Lcom/reandroid/archive/io/ArchiveFileEntrySource;->getArchiveEntry()Lcom/reandroid/archive/ArchiveEntry;

    move-result-object v0

    invoke-virtual {v0}, Lcom/reandroid/archive/ArchiveEntry;->getLocalFileHeader()Lcom/reandroid/archive/block/LocalFileHeader;

    move-result-object v0

    .line 37
    invoke-virtual {v0}, Lcom/reandroid/archive/block/LocalFileHeader;->getMethod()I

    move-result v1

    invoke-virtual {p0}, Lcom/reandroid/archive/writer/ArchiveOutputSource;->getInputSource()Lcom/reandroid/archive/InputSource;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/archive/InputSource;->getMethod()I

    move-result p0

    if-eq v1, p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 40
    :cond_0
    new-instance v2, Lcom/reandroid/archive/writer/EntryBuffer;

    .line 41
    invoke-virtual {v0}, Lcom/reandroid/archive/block/LocalFileHeader;->getFileOffset()J

    move-result-wide v4

    .line 42
    invoke-virtual {v0}, Lcom/reandroid/archive/block/LocalFileHeader;->getDataSize()J

    move-result-wide v6

    invoke-direct/range {v2 .. v7}, Lcom/reandroid/archive/writer/EntryBuffer;-><init>(Lcom/reandroid/archive/io/ZipFileInput;JJ)V

    return-object v2
.end method

.method public bridge synthetic setHeaderInterceptor(Lcom/reandroid/archive/writer/HeaderInterceptor;)V
    .locals 0

    .line 24
    invoke-super {p0, p1}, Lcom/reandroid/archive/writer/FileOutputSource;->setHeaderInterceptor(Lcom/reandroid/archive/writer/HeaderInterceptor;)V

    return-void
.end method
