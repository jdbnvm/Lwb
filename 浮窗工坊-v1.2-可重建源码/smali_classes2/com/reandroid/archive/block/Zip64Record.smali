.class public Lcom/reandroid/archive/block/Zip64Record;
.super Lcom/reandroid/archive/block/ZipHeader;
.source "Zip64Record.java"


# static fields
.field public static final MAX_LENGTH:I = 0x38

.field public static final MIN_LENGTH:I = 0x38

.field private static final OFFSET_diskCD:I = 0x14

.field private static final OFFSET_diskNumber:I = 0x10

.field private static final OFFSET_numberOfCDRecords:I = 0x18

.field private static final OFFSET_offsetOfCentralDirectory:I = 0x30

.field private static final OFFSET_sizeOfCD:I = 0x28

.field private static final OFFSET_sizeOfEOCDR:I = 0x4

.field private static final OFFSET_totalCDRecords:I = 0x20

.field private static final OFFSET_versionCreator:I = 0xc

.field private static final OFFSET_versionViewer:I = 0xe


# direct methods
.method public constructor <init>()V
    .locals 2

    const/16 v0, 0x38

    .line 22
    sget-object v1, Lcom/reandroid/archive/ZipSignature;->ZIP64_RECORD:Lcom/reandroid/archive/ZipSignature;

    invoke-direct {p0, v0, v1}, Lcom/reandroid/archive/block/ZipHeader;-><init>(ILcom/reandroid/archive/ZipSignature;)V

    return-void
.end method

.method public static newZip64Record()Lcom/reandroid/archive/block/Zip64Record;
    .locals 3

    .line 99
    new-instance v0, Lcom/reandroid/archive/block/Zip64Record;

    invoke-direct {v0}, Lcom/reandroid/archive/block/Zip64Record;-><init>()V

    .line 100
    sget-object v1, Lcom/reandroid/archive/ZipSignature;->ZIP64_RECORD:Lcom/reandroid/archive/ZipSignature;

    invoke-virtual {v0, v1}, Lcom/reandroid/archive/block/Zip64Record;->setSignature(Lcom/reandroid/archive/ZipSignature;)V

    const-wide/16 v1, 0x2c

    .line 101
    invoke-virtual {v0, v1, v2}, Lcom/reandroid/archive/block/Zip64Record;->setSizeOfEOCDR(J)V

    const/16 v1, 0x2d

    .line 102
    invoke-virtual {v0, v1}, Lcom/reandroid/archive/block/Zip64Record;->setVersionCreator(I)V

    .line 103
    invoke-virtual {v0, v1}, Lcom/reandroid/archive/block/Zip64Record;->setVersionViewer(I)V

    return-object v0
.end method


# virtual methods
.method public getDiskCD()I
    .locals 1

    const/16 v0, 0x14

    .line 50
    invoke-virtual {p0, v0}, Lcom/reandroid/archive/block/Zip64Record;->getInteger(I)I

    move-result p0

    return p0
.end method

.method public getDiskNumber()I
    .locals 1

    const/16 v0, 0x10

    .line 44
    invoke-virtual {p0, v0}, Lcom/reandroid/archive/block/Zip64Record;->getInteger(I)I

    move-result p0

    return p0
.end method

.method public getNumberOfCDRecords()J
    .locals 2

    const/16 v0, 0x18

    .line 56
    invoke-virtual {p0, v0}, Lcom/reandroid/archive/block/Zip64Record;->getLong(I)J

    move-result-wide v0

    return-wide v0
.end method

.method public getOffsetOfCentralDirectory()J
    .locals 2

    const/16 v0, 0x30

    .line 74
    invoke-virtual {p0, v0}, Lcom/reandroid/archive/block/Zip64Record;->getLong(I)J

    move-result-wide v0

    return-wide v0
.end method

.method public getSizeOfCD()J
    .locals 2

    const/16 v0, 0x28

    .line 68
    invoke-virtual {p0, v0}, Lcom/reandroid/archive/block/Zip64Record;->getLong(I)J

    move-result-wide v0

    return-wide v0
.end method

.method public getSizeOfEOCDR()J
    .locals 2

    const/4 v0, 0x4

    .line 26
    invoke-virtual {p0, v0}, Lcom/reandroid/archive/block/Zip64Record;->getLong(I)J

    move-result-wide v0

    return-wide v0
.end method

.method public getTotalCDRecords()J
    .locals 2

    const/16 v0, 0x20

    .line 62
    invoke-virtual {p0, v0}, Lcom/reandroid/archive/block/Zip64Record;->getLong(I)J

    move-result-wide v0

    return-wide v0
.end method

.method public getVersionCreator()I
    .locals 1

    const/16 v0, 0xc

    .line 32
    invoke-virtual {p0, v0}, Lcom/reandroid/archive/block/Zip64Record;->getShortUnsigned(I)I

    move-result p0

    return p0
.end method

.method public getVersionViewer()I
    .locals 1

    const/16 v0, 0xc

    .line 38
    invoke-virtual {p0, v0}, Lcom/reandroid/archive/block/Zip64Record;->getShortUnsigned(I)I

    move-result p0

    return p0
.end method

.method public setDiskCD(I)V
    .locals 1

    const/16 v0, 0x14

    .line 53
    invoke-virtual {p0, v0, p1}, Lcom/reandroid/archive/block/Zip64Record;->putInteger(II)V

    return-void
.end method

.method public setDiskNumber(I)V
    .locals 1

    const/16 v0, 0x10

    .line 47
    invoke-virtual {p0, v0, p1}, Lcom/reandroid/archive/block/Zip64Record;->putInteger(II)V

    return-void
.end method

.method public setNumberOfCDRecords(J)V
    .locals 1

    const/16 v0, 0x18

    .line 59
    invoke-virtual {p0, v0, p1, p2}, Lcom/reandroid/archive/block/Zip64Record;->putLong(IJ)V

    return-void
.end method

.method public setOffsetOfCentralDirectory(J)V
    .locals 1

    const/16 v0, 0x30

    .line 77
    invoke-virtual {p0, v0, p1, p2}, Lcom/reandroid/archive/block/Zip64Record;->putLong(IJ)V

    return-void
.end method

.method public setSizeOfCD(J)V
    .locals 1

    const/16 v0, 0x28

    .line 71
    invoke-virtual {p0, v0, p1, p2}, Lcom/reandroid/archive/block/Zip64Record;->putLong(IJ)V

    return-void
.end method

.method public setSizeOfEOCDR(J)V
    .locals 1

    const/4 v0, 0x4

    .line 29
    invoke-virtual {p0, v0, p1, p2}, Lcom/reandroid/archive/block/Zip64Record;->putLong(IJ)V

    return-void
.end method

.method public setTotalCDRecords(J)V
    .locals 1

    const/16 v0, 0x20

    .line 65
    invoke-virtual {p0, v0, p1, p2}, Lcom/reandroid/archive/block/Zip64Record;->putLong(IJ)V

    return-void
.end method

.method public setVersionCreator(I)V
    .locals 1

    const/16 v0, 0xc

    .line 35
    invoke-virtual {p0, v0, p1}, Lcom/reandroid/archive/block/Zip64Record;->putShort(II)V

    return-void
.end method

.method public setVersionViewer(I)V
    .locals 1

    const/16 v0, 0xe

    .line 41
    invoke-virtual {p0, v0, p1}, Lcom/reandroid/archive/block/Zip64Record;->putShort(II)V

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 4

    .line 82
    invoke-virtual {p0}, Lcom/reandroid/archive/block/Zip64Record;->countBytes()I

    move-result v0

    invoke-virtual {p0}, Lcom/reandroid/archive/block/Zip64Record;->getMinByteLength()I

    move-result v1

    if-ge v0, v1, :cond_0

    .line 83
    const-string p0, "Invalid"

    return-object p0

    .line 85
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 86
    invoke-virtual {p0}, Lcom/reandroid/archive/block/Zip64Record;->getSignature()Lcom/reandroid/archive/ZipSignature;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 87
    const-string v1, ", EOCDR="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p0}, Lcom/reandroid/archive/block/Zip64Record;->getSizeOfEOCDR()J

    move-result-wide v2

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 88
    const-string v1, ", creator="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p0}, Lcom/reandroid/archive/block/Zip64Record;->getVersionCreator()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 89
    const-string v1, ", viewer="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p0}, Lcom/reandroid/archive/block/Zip64Record;->getVersionViewer()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 90
    const-string v1, ", disk number="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p0}, Lcom/reandroid/archive/block/Zip64Record;->getDiskNumber()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 91
    const-string v1, ", disk CD="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p0}, Lcom/reandroid/archive/block/Zip64Record;->getDiskCD()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 92
    const-string v1, ", noOf CDR="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p0}, Lcom/reandroid/archive/block/Zip64Record;->getNumberOfCDRecords()J

    move-result-wide v2

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 93
    const-string v1, ", total rec="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p0}, Lcom/reandroid/archive/block/Zip64Record;->getTotalCDRecords()J

    move-result-wide v2

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 94
    const-string v1, ", size of CD="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p0}, Lcom/reandroid/archive/block/Zip64Record;->getSizeOfCD()J

    move-result-wide v2

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 95
    const-string v1, ", offset of CD="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p0}, Lcom/reandroid/archive/block/Zip64Record;->getOffsetOfCentralDirectory()J

    move-result-wide v2

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 96
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
