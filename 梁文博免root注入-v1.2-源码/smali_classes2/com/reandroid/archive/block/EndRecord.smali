.class public Lcom/reandroid/archive/block/EndRecord;
.super Lcom/reandroid/archive/block/ZipHeader;


# static fields
.field public static final MAX_LENGTH:I = 0x10015

.field public static final MIN_LENGTH:I = 0x16

.field private static final OFFSET_centralDirectoryStartDisk:I = 0x6

.field private static final OFFSET_lastShort:I = 0x14

.field private static final OFFSET_lengthOfCentralDirectory:I = 0xc

.field private static final OFFSET_numberOfDirectories:I = 0x8

.field private static final OFFSET_numberOfDisk:I = 0x4

.field private static final OFFSET_offsetOfCentralDirectory:I = 0x10

.field private static final OFFSET_totalNumberOfDirectories:I = 0xa


# instance fields
.field private zip64Locator:Lcom/reandroid/archive/block/Zip64Locator;

.field private zip64Record:Lcom/reandroid/archive/block/Zip64Record;


# direct methods
.method public constructor <init>()V
    .locals 2

    const/16 v0, 0x16

    sget-object v1, Lcom/reandroid/archive/ZipSignature;->END_RECORD:Lcom/reandroid/archive/ZipSignature;

    invoke-direct {p0, v0, v1}, Lcom/reandroid/archive/block/ZipHeader;-><init>(ILcom/reandroid/archive/ZipSignature;)V

    return-void
.end method

.method private isZip64Value()Z
    .locals 1

    const/16 v0, 0x10

    invoke-virtual {p0, v0}, Lcom/reandroid/archive/block/EndRecord;->getInteger(I)I

    move-result p0

    const/4 v0, -0x1

    if-ne p0, v0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method


# virtual methods
.method public findEndRecord(Lcom/reandroid/archive/io/ZipInput;)V
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const v0, 0x1002d

    invoke-virtual {p1, v0}, Lcom/reandroid/archive/io/ZipInput;->getFooter(I)[B

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/reandroid/archive/block/EndRecord;->findEndRecord([B)V

    invoke-virtual {p0}, Lcom/reandroid/archive/block/EndRecord;->getZip64Locator()Lcom/reandroid/archive/block/Zip64Locator;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    new-instance v1, Lcom/reandroid/archive/block/Zip64Record;

    invoke-direct {v1}, Lcom/reandroid/archive/block/Zip64Record;-><init>()V

    invoke-virtual {v0}, Lcom/reandroid/archive/block/Zip64Locator;->getOffsetZip64Record()J

    move-result-wide v2

    const-wide/16 v4, 0x38

    invoke-virtual {p1, v2, v3, v4, v5}, Lcom/reandroid/archive/io/ZipInput;->getInputStream(JJ)Ljava/io/InputStream;

    move-result-object p1

    invoke-virtual {v1, p1}, Lcom/reandroid/archive/block/Zip64Record;->readBytes(Ljava/io/InputStream;)I

    invoke-virtual {v1}, Lcom/reandroid/archive/block/Zip64Record;->isValidSignature()Z

    move-result p1

    if-eqz p1, :cond_1

    invoke-virtual {p0, v1}, Lcom/reandroid/archive/block/EndRecord;->setZip64Record(Lcom/reandroid/archive/block/Zip64Record;)V

    return-void

    :cond_1
    new-instance p0, Ljava/io/IOException;

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "Invalid "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v0, Lcom/reandroid/archive/ZipSignature;->ZIP64_RECORD:Lcom/reandroid/archive/ZipSignature;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, ": "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {v1}, Lcom/reandroid/archive/block/Zip64Record;->getSignatureValue()I

    move-result v0

    invoke-static {v0}, Lcom/reandroid/utils/HexUtil;->toHex8(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public findEndRecord([B)V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    array-length v0, p1

    const/16 v1, 0x16

    sub-int/2addr v0, v1

    :goto_0
    const/4 v2, 0x0

    if-ltz v0, :cond_0

    invoke-virtual {p0, p1, v0, v2, v1}, Lcom/reandroid/archive/block/EndRecord;->putBytes([BIII)V

    invoke-virtual {p0}, Lcom/reandroid/archive/block/EndRecord;->isValidSignature()Z

    move-result v3

    if-nez v3, :cond_0

    add-int/lit8 v0, v0, -0x1

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/archive/block/EndRecord;->isValidSignature()Z

    move-result v1

    if-eqz v1, :cond_4

    invoke-direct {p0}, Lcom/reandroid/archive/block/EndRecord;->isZip64Value()Z

    move-result v1

    if-nez v1, :cond_1

    return-void

    :cond_1
    new-instance v1, Lcom/reandroid/archive/block/Zip64Locator;

    invoke-direct {v1}, Lcom/reandroid/archive/block/Zip64Locator;-><init>()V

    const/16 v3, 0x14

    sub-int/2addr v0, v3

    :goto_1
    if-ltz v0, :cond_2

    invoke-virtual {v1, p1, v0, v2, v3}, Lcom/reandroid/archive/block/Zip64Locator;->putBytes([BIII)V

    invoke-virtual {v1}, Lcom/reandroid/archive/block/Zip64Locator;->isValidSignature()Z

    move-result v4

    if-nez v4, :cond_2

    add-int/lit8 v0, v0, -0x1

    goto :goto_1

    :cond_2
    invoke-virtual {v1}, Lcom/reandroid/archive/block/Zip64Locator;->isValidSignature()Z

    move-result p1

    if-eqz p1, :cond_3

    invoke-virtual {p0, v1}, Lcom/reandroid/archive/block/EndRecord;->setZip64Locator(Lcom/reandroid/archive/block/Zip64Locator;)V

    return-void

    :cond_3
    new-instance p0, Lcom/reandroid/archive/ArchiveException;

    const-string p1, "Failed to find zip64 locator"

    invoke-direct {p0, p1}, Lcom/reandroid/archive/ArchiveException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_4
    new-instance p0, Lcom/reandroid/archive/ArchiveException;

    const-string p1, "Failed to find end record"

    invoke-direct {p0, p1}, Lcom/reandroid/archive/ArchiveException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public getCentralDirectoryStartDisk()I
    .locals 1

    const/4 v0, 0x6

    invoke-virtual {p0, v0}, Lcom/reandroid/archive/block/EndRecord;->getShortUnsigned(I)I

    move-result p0

    return p0
.end method

.method public getLastShort()I
    .locals 1

    const/16 v0, 0x14

    invoke-virtual {p0, v0}, Lcom/reandroid/archive/block/EndRecord;->getShortUnsigned(I)I

    move-result p0

    return p0
.end method

.method public getLastShort(I)V
    .locals 1

    const/16 v0, 0x14

    invoke-virtual {p0, v0, p1}, Lcom/reandroid/archive/block/EndRecord;->putShort(II)V

    return-void
.end method

.method public getLengthOfCentralDirectory()J
    .locals 2

    const/16 v0, 0xc

    invoke-virtual {p0, v0}, Lcom/reandroid/archive/block/EndRecord;->getIntegerUnsigned(I)J

    move-result-wide v0

    return-wide v0
.end method

.method public getNumberOfDirectories()I
    .locals 1

    const/16 v0, 0x8

    invoke-virtual {p0, v0}, Lcom/reandroid/archive/block/EndRecord;->getShortUnsigned(I)I

    move-result p0

    return p0
.end method

.method public getNumberOfDisk()I
    .locals 1

    const/4 v0, 0x4

    invoke-virtual {p0, v0}, Lcom/reandroid/archive/block/EndRecord;->getShortUnsigned(I)I

    move-result p0

    return p0
.end method

.method public getOffsetOfCentralDirectory()J
    .locals 2

    invoke-virtual {p0}, Lcom/reandroid/archive/block/EndRecord;->getZip64Record()Lcom/reandroid/archive/block/Zip64Record;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/reandroid/archive/block/Zip64Record;->getOffsetOfCentralDirectory()J

    move-result-wide v0

    return-wide v0

    :cond_0
    const/16 v0, 0x10

    invoke-virtual {p0, v0}, Lcom/reandroid/archive/block/EndRecord;->getIntegerUnsigned(I)J

    move-result-wide v0

    return-wide v0
.end method

.method public getTotalBytesCount()I
    .locals 2

    invoke-virtual {p0}, Lcom/reandroid/archive/block/EndRecord;->countBytes()I

    move-result v0

    invoke-virtual {p0}, Lcom/reandroid/archive/block/EndRecord;->getZip64Locator()Lcom/reandroid/archive/block/Zip64Locator;

    move-result-object v1

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/reandroid/archive/block/EndRecord;->zip64Locator:Lcom/reandroid/archive/block/Zip64Locator;

    invoke-virtual {v1}, Lcom/reandroid/archive/block/Zip64Locator;->countBytes()I

    move-result v1

    add-int/2addr v0, v1

    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/archive/block/EndRecord;->getZip64Record()Lcom/reandroid/archive/block/Zip64Record;

    move-result-object v1

    if-eqz v1, :cond_1

    iget-object p0, p0, Lcom/reandroid/archive/block/EndRecord;->zip64Locator:Lcom/reandroid/archive/block/Zip64Locator;

    invoke-virtual {p0}, Lcom/reandroid/archive/block/Zip64Locator;->countBytes()I

    move-result p0

    add-int/2addr v0, p0

    :cond_1
    return v0
.end method

.method public getTotalNumberOfDirectories()I
    .locals 1

    const/16 v0, 0xa

    invoke-virtual {p0, v0}, Lcom/reandroid/archive/block/EndRecord;->getShortUnsigned(I)I

    move-result p0

    return p0
.end method

.method public getZip64Locator()Lcom/reandroid/archive/block/Zip64Locator;
    .locals 0

    iget-object p0, p0, Lcom/reandroid/archive/block/EndRecord;->zip64Locator:Lcom/reandroid/archive/block/Zip64Locator;

    return-object p0
.end method

.method public getZip64Record()Lcom/reandroid/archive/block/Zip64Record;
    .locals 0

    iget-object p0, p0, Lcom/reandroid/archive/block/EndRecord;->zip64Record:Lcom/reandroid/archive/block/Zip64Record;

    return-object p0
.end method

.method public setCentralDirectoryStartDisk(I)V
    .locals 1

    const/4 v0, 0x6

    invoke-virtual {p0, v0, p1}, Lcom/reandroid/archive/block/EndRecord;->putShort(II)V

    return-void
.end method

.method public setLengthOfCentralDirectory(J)V
    .locals 1

    const/16 v0, 0xc

    invoke-virtual {p0, v0, p1, p2}, Lcom/reandroid/archive/block/EndRecord;->putInteger(IJ)V

    invoke-virtual {p0}, Lcom/reandroid/archive/block/EndRecord;->getZip64Record()Lcom/reandroid/archive/block/Zip64Record;

    move-result-object p0

    if-eqz p0, :cond_0

    invoke-virtual {p0, p1, p2}, Lcom/reandroid/archive/block/Zip64Record;->setSizeOfCD(J)V

    :cond_0
    return-void
.end method

.method public setNumberOfDirectories(I)V
    .locals 2

    const/16 v0, 0x8

    invoke-virtual {p0, v0, p1}, Lcom/reandroid/archive/block/EndRecord;->putShort(II)V

    invoke-virtual {p0}, Lcom/reandroid/archive/block/EndRecord;->getZip64Record()Lcom/reandroid/archive/block/Zip64Record;

    move-result-object p0

    if-eqz p0, :cond_0

    int-to-long v0, p1

    invoke-virtual {p0, v0, v1}, Lcom/reandroid/archive/block/Zip64Record;->setNumberOfCDRecords(J)V

    :cond_0
    return-void
.end method

.method public setNumberOfDisk(I)V
    .locals 1

    const/4 v0, 0x4

    invoke-virtual {p0, v0, p1}, Lcom/reandroid/archive/block/EndRecord;->putShort(II)V

    return-void
.end method

.method public setOffsetOfCentralDirectory(J)V
    .locals 4

    const-wide v0, -0x100000000L

    and-long/2addr v0, p1

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    const/16 v1, 0x10

    if-nez v0, :cond_0

    invoke-virtual {p0, v1, p1, p2}, Lcom/reandroid/archive/block/EndRecord;->putInteger(IJ)V

    const/4 p1, 0x0

    iput-object p1, p0, Lcom/reandroid/archive/block/EndRecord;->zip64Locator:Lcom/reandroid/archive/block/Zip64Locator;

    iput-object p1, p0, Lcom/reandroid/archive/block/EndRecord;->zip64Record:Lcom/reandroid/archive/block/Zip64Record;

    return-void

    :cond_0
    iget-object v0, p0, Lcom/reandroid/archive/block/EndRecord;->zip64Record:Lcom/reandroid/archive/block/Zip64Record;

    if-nez v0, :cond_1

    invoke-static {}, Lcom/reandroid/archive/block/Zip64Record;->newZip64Record()Lcom/reandroid/archive/block/Zip64Record;

    move-result-object v0

    iput-object v0, p0, Lcom/reandroid/archive/block/EndRecord;->zip64Record:Lcom/reandroid/archive/block/Zip64Record;

    :cond_1
    const/4 v2, -0x1

    invoke-virtual {p0, v1, v2}, Lcom/reandroid/archive/block/EndRecord;->putInteger(II)V

    invoke-virtual {v0, p1, p2}, Lcom/reandroid/archive/block/Zip64Record;->setOffsetOfCentralDirectory(J)V

    iget-object p1, p0, Lcom/reandroid/archive/block/EndRecord;->zip64Locator:Lcom/reandroid/archive/block/Zip64Locator;

    if-nez p1, :cond_2

    invoke-static {}, Lcom/reandroid/archive/block/Zip64Locator;->newZip64Locator()Lcom/reandroid/archive/block/Zip64Locator;

    move-result-object p1

    iput-object p1, p0, Lcom/reandroid/archive/block/EndRecord;->zip64Locator:Lcom/reandroid/archive/block/Zip64Locator;

    :cond_2
    return-void
.end method

.method public setTotalNumberOfDirectories(I)V
    .locals 2

    const/16 v0, 0xa

    invoke-virtual {p0, v0, p1}, Lcom/reandroid/archive/block/EndRecord;->putShort(II)V

    invoke-virtual {p0}, Lcom/reandroid/archive/block/EndRecord;->getZip64Record()Lcom/reandroid/archive/block/Zip64Record;

    move-result-object p0

    if-eqz p0, :cond_0

    int-to-long v0, p1

    invoke-virtual {p0, v0, v1}, Lcom/reandroid/archive/block/Zip64Record;->setTotalCDRecords(J)V

    :cond_0
    return-void
.end method

.method public setZip64Locator(Lcom/reandroid/archive/block/Zip64Locator;)V
    .locals 0

    iput-object p1, p0, Lcom/reandroid/archive/block/EndRecord;->zip64Locator:Lcom/reandroid/archive/block/Zip64Locator;

    return-void
.end method

.method public setZip64Record(Lcom/reandroid/archive/block/Zip64Record;)V
    .locals 0

    iput-object p1, p0, Lcom/reandroid/archive/block/EndRecord;->zip64Record:Lcom/reandroid/archive/block/Zip64Record;

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 4

    invoke-virtual {p0}, Lcom/reandroid/archive/block/EndRecord;->countBytes()I

    move-result v0

    invoke-virtual {p0}, Lcom/reandroid/archive/block/EndRecord;->getMinByteLength()I

    move-result v1

    if-ge v0, v1, :cond_0

    const-string p0, "Invalid"

    return-object p0

    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lcom/reandroid/archive/block/EndRecord;->getSignature()Lcom/reandroid/archive/ZipSignature;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-direct {p0}, Lcom/reandroid/archive/block/EndRecord;->isZip64Value()Z

    move-result v1

    if-eqz v1, :cond_1

    const-string v1, ", ZIP64"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_1
    const-string v1, ", disks="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p0}, Lcom/reandroid/archive/block/EndRecord;->getNumberOfDisk()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", start disk="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p0}, Lcom/reandroid/archive/block/EndRecord;->getCentralDirectoryStartDisk()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", dirs="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p0}, Lcom/reandroid/archive/block/EndRecord;->getNumberOfDirectories()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", total dirs="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p0}, Lcom/reandroid/archive/block/EndRecord;->getTotalNumberOfDirectories()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", length="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p0}, Lcom/reandroid/archive/block/EndRecord;->getLengthOfCentralDirectory()J

    move-result-wide v2

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ", offset="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p0}, Lcom/reandroid/archive/block/EndRecord;->getOffsetOfCentralDirectory()J

    move-result-wide v2

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ", last="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p0}, Lcom/reandroid/archive/block/EndRecord;->getLastShort()I

    move-result p0

    invoke-static {p0}, Lcom/reandroid/utils/HexUtil;->toHex8(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
