.class public Lcom/reandroid/archive/ArchiveEntry;
.super Ljava/lang/Object;
.source "ArchiveEntry.java"


# instance fields
.field private final localFileHeader:Lcom/reandroid/archive/block/LocalFileHeader;


# direct methods
.method public constructor <init>(Lcom/reandroid/archive/block/LocalFileHeader;)V
    .locals 0

    .line 25
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 26
    iput-object p1, p0, Lcom/reandroid/archive/ArchiveEntry;->localFileHeader:Lcom/reandroid/archive/block/LocalFileHeader;

    return-void
.end method


# virtual methods
.method public getCentralEntryHeader()Lcom/reandroid/archive/block/CentralEntryHeader;
    .locals 1

    .line 99
    iget-object v0, p0, Lcom/reandroid/archive/ArchiveEntry;->localFileHeader:Lcom/reandroid/archive/block/LocalFileHeader;

    invoke-virtual {v0}, Lcom/reandroid/archive/block/LocalFileHeader;->getCentralEntryHeader()Lcom/reandroid/archive/block/CentralEntryHeader;

    move-result-object v0

    if-nez v0, :cond_0

    .line 101
    iget-object v0, p0, Lcom/reandroid/archive/ArchiveEntry;->localFileHeader:Lcom/reandroid/archive/block/LocalFileHeader;

    invoke-static {v0}, Lcom/reandroid/archive/block/CentralEntryHeader;->fromLocalFileHeader(Lcom/reandroid/archive/block/LocalFileHeader;)Lcom/reandroid/archive/block/CentralEntryHeader;

    move-result-object v0

    .line 102
    iget-object p0, p0, Lcom/reandroid/archive/ArchiveEntry;->localFileHeader:Lcom/reandroid/archive/block/LocalFileHeader;

    invoke-virtual {p0, v0}, Lcom/reandroid/archive/block/LocalFileHeader;->setCentralEntryHeader(Lcom/reandroid/archive/block/CentralEntryHeader;)V

    :cond_0
    return-object v0
.end method

.method public getComment()Ljava/lang/String;
    .locals 0

    .line 84
    invoke-virtual {p0}, Lcom/reandroid/archive/ArchiveEntry;->getCentralEntryHeader()Lcom/reandroid/archive/block/CentralEntryHeader;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/archive/block/CentralEntryHeader;->getComment()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getCompressedSize()J
    .locals 2

    .line 60
    iget-object p0, p0, Lcom/reandroid/archive/ArchiveEntry;->localFileHeader:Lcom/reandroid/archive/block/LocalFileHeader;

    invoke-virtual {p0}, Lcom/reandroid/archive/block/LocalFileHeader;->getCompressedSize()J

    move-result-wide v0

    return-wide v0
.end method

.method public getCrc()J
    .locals 2

    .line 53
    iget-object p0, p0, Lcom/reandroid/archive/ArchiveEntry;->localFileHeader:Lcom/reandroid/archive/block/LocalFileHeader;

    invoke-virtual {p0}, Lcom/reandroid/archive/block/LocalFileHeader;->getCrc()J

    move-result-wide v0

    return-wide v0
.end method

.method public getDataSize()J
    .locals 2

    .line 29
    invoke-virtual {p0}, Lcom/reandroid/archive/ArchiveEntry;->getMethod()I

    move-result v0

    sget v1, Lcom/reandroid/archive/Archive;->DEFLATED:I

    if-eq v0, v1, :cond_0

    .line 30
    invoke-virtual {p0}, Lcom/reandroid/archive/ArchiveEntry;->getSize()J

    move-result-wide v0

    return-wide v0

    .line 32
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/archive/ArchiveEntry;->getCompressedSize()J

    move-result-wide v0

    return-wide v0
.end method

.method public getDosTime()J
    .locals 2

    .line 110
    invoke-virtual {p0}, Lcom/reandroid/archive/ArchiveEntry;->getCentralEntryHeader()Lcom/reandroid/archive/block/CentralEntryHeader;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/archive/block/CentralEntryHeader;->getDosTime()J

    move-result-wide v0

    return-wide v0
.end method

.method public getFileOffset()J
    .locals 2

    .line 67
    iget-object p0, p0, Lcom/reandroid/archive/ArchiveEntry;->localFileHeader:Lcom/reandroid/archive/block/LocalFileHeader;

    invoke-virtual {p0}, Lcom/reandroid/archive/block/LocalFileHeader;->getFileOffset()J

    move-result-wide v0

    return-wide v0
.end method

.method public getFilePermissions()Lcom/reandroid/utils/io/FilePermissions;
    .locals 0

    .line 96
    invoke-virtual {p0}, Lcom/reandroid/archive/ArchiveEntry;->getCentralEntryHeader()Lcom/reandroid/archive/block/CentralEntryHeader;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/archive/block/CentralEntryHeader;->getFilePermissions()Lcom/reandroid/utils/io/FilePermissions;

    move-result-object p0

    return-object p0
.end method

.method public getIndex()I
    .locals 0

    .line 117
    invoke-virtual {p0}, Lcom/reandroid/archive/ArchiveEntry;->getCentralEntryHeader()Lcom/reandroid/archive/block/CentralEntryHeader;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/archive/block/CentralEntryHeader;->getIndex()I

    move-result p0

    return p0
.end method

.method public getLocalFileHeader()Lcom/reandroid/archive/block/LocalFileHeader;
    .locals 0

    .line 107
    iget-object p0, p0, Lcom/reandroid/archive/ArchiveEntry;->localFileHeader:Lcom/reandroid/archive/block/LocalFileHeader;

    return-object p0
.end method

.method public getMethod()I
    .locals 0

    .line 39
    iget-object p0, p0, Lcom/reandroid/archive/ArchiveEntry;->localFileHeader:Lcom/reandroid/archive/block/LocalFileHeader;

    invoke-virtual {p0}, Lcom/reandroid/archive/block/LocalFileHeader;->getMethod()I

    move-result p0

    return p0
.end method

.method public getName()Ljava/lang/String;
    .locals 0

    .line 70
    iget-object p0, p0, Lcom/reandroid/archive/ArchiveEntry;->localFileHeader:Lcom/reandroid/archive/block/LocalFileHeader;

    invoke-virtual {p0}, Lcom/reandroid/archive/block/LocalFileHeader;->getFileName()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getSanitizedName()Ljava/lang/String;
    .locals 2

    .line 73
    iget-object v0, p0, Lcom/reandroid/archive/ArchiveEntry;->localFileHeader:Lcom/reandroid/archive/block/LocalFileHeader;

    invoke-virtual {v0}, Lcom/reandroid/archive/block/LocalFileHeader;->getFileName()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/reandroid/archive/ArchiveUtil;->sanitizePath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_0

    .line 75
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, ".error_file_path_"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p0, p0, Lcom/reandroid/archive/ArchiveEntry;->localFileHeader:Lcom/reandroid/archive/block/LocalFileHeader;

    invoke-virtual {p0}, Lcom/reandroid/archive/block/LocalFileHeader;->getIndex()I

    move-result p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_0
    return-object v0
.end method

.method public getSize()J
    .locals 2

    .line 46
    iget-object p0, p0, Lcom/reandroid/archive/ArchiveEntry;->localFileHeader:Lcom/reandroid/archive/block/LocalFileHeader;

    invoke-virtual {p0}, Lcom/reandroid/archive/block/LocalFileHeader;->getSize()J

    move-result-wide v0

    return-wide v0
.end method

.method public isCompressed()Z
    .locals 1

    .line 36
    invoke-virtual {p0}, Lcom/reandroid/archive/ArchiveEntry;->getMethod()I

    move-result p0

    sget v0, Lcom/reandroid/archive/Archive;->DEFLATED:I

    if-ne p0, v0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public isDirectory()Z
    .locals 4

    .line 93
    invoke-virtual {p0}, Lcom/reandroid/archive/ArchiveEntry;->getDataSize()J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-nez v0, :cond_0

    invoke-virtual {p0}, Lcom/reandroid/archive/ArchiveEntry;->getName()Ljava/lang/String;

    move-result-object p0

    const-string v0, "/"

    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public isFile()Z
    .locals 0

    .line 90
    invoke-virtual {p0}, Lcom/reandroid/archive/ArchiveEntry;->isDirectory()Z

    move-result p0

    xor-int/lit8 p0, p0, 0x1

    return p0
.end method

.method public setComment(Ljava/lang/String;)V
    .locals 0

    .line 87
    invoke-virtual {p0}, Lcom/reandroid/archive/ArchiveEntry;->getCentralEntryHeader()Lcom/reandroid/archive/block/CentralEntryHeader;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/archive/block/CentralEntryHeader;->setComment(Ljava/lang/String;)V

    return-void
.end method

.method public setCompressedSize(J)V
    .locals 1

    .line 63
    iget-object v0, p0, Lcom/reandroid/archive/ArchiveEntry;->localFileHeader:Lcom/reandroid/archive/block/LocalFileHeader;

    invoke-virtual {v0, p1, p2}, Lcom/reandroid/archive/block/LocalFileHeader;->setCompressedSize(J)V

    .line 64
    invoke-virtual {p0}, Lcom/reandroid/archive/ArchiveEntry;->getCentralEntryHeader()Lcom/reandroid/archive/block/CentralEntryHeader;

    move-result-object p0

    invoke-virtual {p0, p1, p2}, Lcom/reandroid/archive/block/CentralEntryHeader;->setCompressedSize(J)V

    return-void
.end method

.method public setCrc(J)V
    .locals 1

    .line 56
    iget-object v0, p0, Lcom/reandroid/archive/ArchiveEntry;->localFileHeader:Lcom/reandroid/archive/block/LocalFileHeader;

    invoke-virtual {v0, p1, p2}, Lcom/reandroid/archive/block/LocalFileHeader;->setCrc(J)V

    .line 57
    invoke-virtual {p0}, Lcom/reandroid/archive/ArchiveEntry;->getCentralEntryHeader()Lcom/reandroid/archive/block/CentralEntryHeader;

    move-result-object p0

    invoke-virtual {p0, p1, p2}, Lcom/reandroid/archive/block/CentralEntryHeader;->setCrc(J)V

    return-void
.end method

.method public setDosTime(J)V
    .locals 1

    .line 113
    invoke-virtual {p0}, Lcom/reandroid/archive/ArchiveEntry;->getCentralEntryHeader()Lcom/reandroid/archive/block/CentralEntryHeader;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lcom/reandroid/archive/block/CentralEntryHeader;->setDosTime(J)V

    .line 114
    invoke-virtual {p0}, Lcom/reandroid/archive/ArchiveEntry;->getLocalFileHeader()Lcom/reandroid/archive/block/LocalFileHeader;

    move-result-object p0

    invoke-virtual {p0, p1, p2}, Lcom/reandroid/archive/block/LocalFileHeader;->setDosTime(J)V

    return-void
.end method

.method public setMethod(I)V
    .locals 1

    .line 42
    iget-object v0, p0, Lcom/reandroid/archive/ArchiveEntry;->localFileHeader:Lcom/reandroid/archive/block/LocalFileHeader;

    invoke-virtual {v0, p1}, Lcom/reandroid/archive/block/LocalFileHeader;->setMethod(I)V

    .line 43
    invoke-virtual {p0}, Lcom/reandroid/archive/ArchiveEntry;->getCentralEntryHeader()Lcom/reandroid/archive/block/CentralEntryHeader;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/archive/block/CentralEntryHeader;->setMethod(I)V

    return-void
.end method

.method public setName(Ljava/lang/String;)V
    .locals 1

    .line 80
    iget-object v0, p0, Lcom/reandroid/archive/ArchiveEntry;->localFileHeader:Lcom/reandroid/archive/block/LocalFileHeader;

    invoke-virtual {v0, p1}, Lcom/reandroid/archive/block/LocalFileHeader;->setFileName(Ljava/lang/String;)V

    .line 81
    invoke-virtual {p0}, Lcom/reandroid/archive/ArchiveEntry;->getCentralEntryHeader()Lcom/reandroid/archive/block/CentralEntryHeader;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/archive/block/CentralEntryHeader;->setFileName(Ljava/lang/String;)V

    return-void
.end method

.method public setSize(J)V
    .locals 1

    .line 49
    iget-object v0, p0, Lcom/reandroid/archive/ArchiveEntry;->localFileHeader:Lcom/reandroid/archive/block/LocalFileHeader;

    invoke-virtual {v0, p1, p2}, Lcom/reandroid/archive/block/LocalFileHeader;->setSize(J)V

    .line 50
    invoke-virtual {p0}, Lcom/reandroid/archive/ArchiveEntry;->getCentralEntryHeader()Lcom/reandroid/archive/block/CentralEntryHeader;

    move-result-object p0

    invoke-virtual {p0, p1, p2}, Lcom/reandroid/archive/block/CentralEntryHeader;->setSize(J)V

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 4

    .line 121
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "["

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/reandroid/archive/ArchiveEntry;->getFileOffset()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "] "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Lcom/reandroid/archive/ArchiveEntry;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Lcom/reandroid/archive/ArchiveEntry;->getComment()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 122
    invoke-virtual {p0}, Lcom/reandroid/archive/ArchiveEntry;->getCrc()J

    move-result-wide v1

    const/16 p0, 0x8

    const-string v3, " 0x"

    invoke-static {v3, v1, v2, p0}, Lcom/reandroid/utils/HexUtil;->toHex(Ljava/lang/String;JI)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
