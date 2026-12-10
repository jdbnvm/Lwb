.class public Lcom/reandroid/archive/io/ArchiveEntrySource;
.super Lcom/reandroid/archive/InputSource;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Lcom/reandroid/archive/io/ZipInput;",
        ">",
        "Lcom/reandroid/archive/InputSource;"
    }
.end annotation


# instance fields
.field private final archiveEntry:Lcom/reandroid/archive/ArchiveEntry;

.field private final zipInput:Lcom/reandroid/archive/io/ZipInput;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "TT;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lcom/reandroid/archive/io/ZipInput;Lcom/reandroid/archive/ArchiveEntry;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;",
            "Lcom/reandroid/archive/ArchiveEntry;",
            ")V"
        }
    .end annotation

    invoke-virtual {p2}, Lcom/reandroid/archive/ArchiveEntry;->getSanitizedName()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/reandroid/archive/InputSource;-><init>(Ljava/lang/String;)V

    iput-object p1, p0, Lcom/reandroid/archive/io/ArchiveEntrySource;->zipInput:Lcom/reandroid/archive/io/ZipInput;

    iput-object p2, p0, Lcom/reandroid/archive/io/ArchiveEntrySource;->archiveEntry:Lcom/reandroid/archive/ArchiveEntry;

    invoke-virtual {p2}, Lcom/reandroid/archive/ArchiveEntry;->getMethod()I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/reandroid/archive/io/ArchiveEntrySource;->setMethod(I)V

    return-void
.end method

.method private isCompressed()Z
    .locals 6

    invoke-virtual {p0}, Lcom/reandroid/archive/io/ArchiveEntrySource;->getArchiveEntry()Lcom/reandroid/archive/ArchiveEntry;

    move-result-object v0

    invoke-virtual {v0}, Lcom/reandroid/archive/ArchiveEntry;->getMethod()I

    move-result v1

    sget v2, Lcom/reandroid/archive/Archive;->STORED:I

    const/4 v3, 0x0

    if-ne v1, v2, :cond_0

    return v3

    :cond_0
    sget v2, Lcom/reandroid/archive/Archive;->DEFLATED:I

    const/4 v4, 0x1

    if-ne v1, v2, :cond_1

    return v4

    :cond_1
    const/16 v1, 0x400

    :try_start_0
    new-array v2, v1, [B

    invoke-direct {p0}, Lcom/reandroid/archive/io/ArchiveEntrySource;->openInflaterInputStream()Ljava/io/InputStream;

    move-result-object v5

    invoke-virtual {v5, v2, v3, v1}, Ljava/io/InputStream;->read([BII)I

    sget v1, Lcom/reandroid/archive/Archive;->DEFLATED:I

    invoke-virtual {v0, v1}, Lcom/reandroid/archive/ArchiveEntry;->setMethod(I)V

    sget v1, Lcom/reandroid/archive/Archive;->DEFLATED:I

    invoke-virtual {p0, v1}, Lcom/reandroid/archive/io/ArchiveEntrySource;->setMethod(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return v4

    :catchall_0
    sget v1, Lcom/reandroid/archive/Archive;->STORED:I

    invoke-virtual {v0, v1}, Lcom/reandroid/archive/ArchiveEntry;->setMethod(I)V

    sget v1, Lcom/reandroid/archive/Archive;->STORED:I

    invoke-virtual {p0, v1}, Lcom/reandroid/archive/io/ArchiveEntrySource;->setMethod(I)V

    invoke-virtual {v0}, Lcom/reandroid/archive/ArchiveEntry;->getSize()J

    move-result-wide v1

    invoke-virtual {v0}, Lcom/reandroid/archive/ArchiveEntry;->getCompressedSize()J

    move-result-wide v4

    cmp-long p0, v1, v4

    if-lez p0, :cond_2

    invoke-virtual {v0, v1, v2}, Lcom/reandroid/archive/ArchiveEntry;->setCompressedSize(J)V

    goto :goto_0

    :cond_2
    cmp-long p0, v4, v1

    if-lez p0, :cond_3

    invoke-virtual {v0, v4, v5}, Lcom/reandroid/archive/ArchiveEntry;->setSize(J)V

    :cond_3
    :goto_0
    return v3
.end method

.method private openInflaterInputStream()Ljava/io/InputStream;
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p0}, Lcom/reandroid/archive/io/ArchiveEntrySource;->getArchiveEntry()Lcom/reandroid/archive/ArchiveEntry;

    move-result-object v0

    invoke-virtual {p0}, Lcom/reandroid/archive/io/ArchiveEntrySource;->getZipSource()Lcom/reandroid/archive/io/ZipInput;

    move-result-object p0

    invoke-virtual {v0}, Lcom/reandroid/archive/ArchiveEntry;->getFileOffset()J

    move-result-wide v1

    invoke-virtual {v0}, Lcom/reandroid/archive/ArchiveEntry;->getDataSize()J

    move-result-wide v3

    invoke-virtual {p0, v1, v2, v3, v4}, Lcom/reandroid/archive/io/ZipInput;->getInputStream(JJ)Ljava/io/InputStream;

    move-result-object p0

    new-instance v0, Ljava/util/zip/InflaterInputStream;

    new-instance v1, Ljava/util/zip/Inflater;

    const/4 v2, 0x1

    invoke-direct {v1, v2}, Ljava/util/zip/Inflater;-><init>(Z)V

    const/16 v2, 0x200

    invoke-direct {v0, p0, v1, v2}, Ljava/util/zip/InflaterInputStream;-><init>(Ljava/io/InputStream;Ljava/util/zip/Inflater;I)V

    return-object v0
.end method


# virtual methods
.method public getArchiveEntry()Lcom/reandroid/archive/ArchiveEntry;
    .locals 0

    iget-object p0, p0, Lcom/reandroid/archive/io/ArchiveEntrySource;->archiveEntry:Lcom/reandroid/archive/ArchiveEntry;

    return-object p0
.end method

.method public getCrc()J
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p0}, Lcom/reandroid/archive/io/ArchiveEntrySource;->getArchiveEntry()Lcom/reandroid/archive/ArchiveEntry;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/archive/ArchiveEntry;->getCrc()J

    move-result-wide v0

    return-wide v0
.end method

.method public getLength()J
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p0}, Lcom/reandroid/archive/io/ArchiveEntrySource;->getArchiveEntry()Lcom/reandroid/archive/ArchiveEntry;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/archive/ArchiveEntry;->getDataSize()J

    move-result-wide v0

    return-wide v0
.end method

.method public getZipSource()Lcom/reandroid/archive/io/ZipInput;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TT;"
        }
    .end annotation

    iget-object p0, p0, Lcom/reandroid/archive/io/ArchiveEntrySource;->zipInput:Lcom/reandroid/archive/io/ZipInput;

    return-object p0
.end method

.method public openStream()Ljava/io/InputStream;
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-direct {p0}, Lcom/reandroid/archive/io/ArchiveEntrySource;->isCompressed()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-direct {p0}, Lcom/reandroid/archive/io/ArchiveEntrySource;->openInflaterInputStream()Ljava/io/InputStream;

    move-result-object p0

    return-object p0

    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/archive/io/ArchiveEntrySource;->getArchiveEntry()Lcom/reandroid/archive/ArchiveEntry;

    move-result-object v0

    invoke-virtual {p0}, Lcom/reandroid/archive/io/ArchiveEntrySource;->getZipSource()Lcom/reandroid/archive/io/ZipInput;

    move-result-object p0

    invoke-virtual {v0}, Lcom/reandroid/archive/ArchiveEntry;->getFileOffset()J

    move-result-wide v1

    invoke-virtual {v0}, Lcom/reandroid/archive/ArchiveEntry;->getDataSize()J

    move-result-wide v3

    invoke-virtual {p0, v1, v2, v3, v4}, Lcom/reandroid/archive/io/ZipInput;->getInputStream(JJ)Ljava/io/InputStream;

    move-result-object p0

    return-object p0
.end method
