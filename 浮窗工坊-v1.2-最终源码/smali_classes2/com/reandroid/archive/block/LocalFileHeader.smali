.class public Lcom/reandroid/archive/block/LocalFileHeader;
.super Lcom/reandroid/archive/block/CommonHeader;
.source "LocalFileHeader.java"


# static fields
.field private static final OFFSET_compressed_size:I = 0x12

.field private static final OFFSET_crc:I = 0xe

.field private static final OFFSET_dos_time:I = 0xa

.field private static final OFFSET_extraLength:I = 0x1c

.field private static final OFFSET_fileName:I = 0x1e

.field private static final OFFSET_fileNameLength:I = 0x1a

.field private static final OFFSET_general_purpose:I = 0x6

.field private static final OFFSET_method:I = 0x8

.field private static final OFFSET_platform:I = 0x5

.field private static final OFFSET_signature:I = 0x0

.field private static final OFFSET_size:I = 0x16

.field private static final OFFSET_versionMadeBy:I = 0x4


# instance fields
.field private centralEntryHeader:Lcom/reandroid/archive/block/CentralEntryHeader;

.field private dataDescriptor:Lcom/reandroid/archive/block/DataDescriptor;


# direct methods
.method public constructor <init>()V
    .locals 3

    .line 29
    sget-object v0, Lcom/reandroid/archive/ZipSignature;->LOCAL_FILE:Lcom/reandroid/archive/ZipSignature;

    const/4 v1, 0x6

    const/16 v2, 0x1e

    invoke-direct {p0, v2, v0, v1}, Lcom/reandroid/archive/block/CommonHeader;-><init>(ILcom/reandroid/archive/ZipSignature;I)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;)V
    .locals 0

    .line 32
    invoke-direct {p0}, Lcom/reandroid/archive/block/LocalFileHeader;-><init>()V

    .line 33
    invoke-virtual {p0, p1}, Lcom/reandroid/archive/block/LocalFileHeader;->setFileName(Ljava/lang/String;)V

    return-void
.end method

.method public static fromCentralEntryHeader(Lcom/reandroid/archive/block/CentralEntryHeader;)Lcom/reandroid/archive/block/LocalFileHeader;
    .locals 3

    .line 203
    new-instance v0, Lcom/reandroid/archive/block/LocalFileHeader;

    invoke-direct {v0}, Lcom/reandroid/archive/block/LocalFileHeader;-><init>()V

    .line 204
    sget-object v1, Lcom/reandroid/archive/ZipSignature;->LOCAL_FILE:Lcom/reandroid/archive/ZipSignature;

    invoke-virtual {v0, v1}, Lcom/reandroid/archive/block/LocalFileHeader;->setSignature(Lcom/reandroid/archive/ZipSignature;)V

    .line 205
    invoke-virtual {p0}, Lcom/reandroid/archive/block/CentralEntryHeader;->getVersionMadeBy()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/reandroid/archive/block/LocalFileHeader;->setVersionMadeBy(I)V

    .line 206
    invoke-virtual {v0}, Lcom/reandroid/archive/block/LocalFileHeader;->getGeneralPurposeFlag()Lcom/reandroid/archive/block/CommonHeader$GeneralPurposeFlag;

    move-result-object v1

    invoke-virtual {p0}, Lcom/reandroid/archive/block/CentralEntryHeader;->getGeneralPurposeFlag()Lcom/reandroid/archive/block/CommonHeader$GeneralPurposeFlag;

    move-result-object v2

    invoke-virtual {v2}, Lcom/reandroid/archive/block/CommonHeader$GeneralPurposeFlag;->getValue()I

    move-result v2

    invoke-virtual {v1, v2}, Lcom/reandroid/archive/block/CommonHeader$GeneralPurposeFlag;->setValue(I)V

    .line 207
    invoke-virtual {p0}, Lcom/reandroid/archive/block/CentralEntryHeader;->getMethod()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/reandroid/archive/block/LocalFileHeader;->setMethod(I)V

    .line 208
    invoke-virtual {p0}, Lcom/reandroid/archive/block/CentralEntryHeader;->getDosTime()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Lcom/reandroid/archive/block/LocalFileHeader;->setDosTime(J)V

    .line 209
    invoke-virtual {p0}, Lcom/reandroid/archive/block/CentralEntryHeader;->getCrc()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Lcom/reandroid/archive/block/LocalFileHeader;->setCrc(J)V

    .line 210
    invoke-virtual {p0}, Lcom/reandroid/archive/block/CentralEntryHeader;->getCompressedSize()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Lcom/reandroid/archive/block/LocalFileHeader;->setCompressedSize(J)V

    .line 211
    invoke-virtual {p0}, Lcom/reandroid/archive/block/CentralEntryHeader;->getSize()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Lcom/reandroid/archive/block/LocalFileHeader;->setSize(J)V

    .line 212
    invoke-virtual {p0}, Lcom/reandroid/archive/block/CentralEntryHeader;->getFileName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Lcom/reandroid/archive/block/LocalFileHeader;->setFileName(Ljava/lang/String;)V

    .line 213
    invoke-virtual {v0}, Lcom/reandroid/archive/block/LocalFileHeader;->updateDataDescriptor()V

    return-object v0
.end method

.method private getCompressedSizeInternal()J
    .locals 2

    .line 90
    invoke-virtual {p0}, Lcom/reandroid/archive/block/LocalFileHeader;->isZip64()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 91
    invoke-virtual {p0}, Lcom/reandroid/archive/block/LocalFileHeader;->getZip64CompressedSize()J

    move-result-wide v0

    return-wide v0

    .line 93
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/archive/block/LocalFileHeader;->getOffsetCompressedSize()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/reandroid/archive/block/LocalFileHeader;->getIntegerUnsigned(I)J

    move-result-wide v0

    return-wide v0
.end method

.method private getSizeInternal()J
    .locals 2

    .line 137
    invoke-virtual {p0}, Lcom/reandroid/archive/block/LocalFileHeader;->isZip64()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 138
    invoke-virtual {p0}, Lcom/reandroid/archive/block/LocalFileHeader;->getZip64Size()J

    move-result-wide v0

    return-wide v0

    .line 140
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/archive/block/LocalFileHeader;->getOffsetSize()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/reandroid/archive/block/LocalFileHeader;->getIntegerUnsigned(I)J

    move-result-wide v0

    return-wide v0
.end method

.method public static read(Ljava/io/InputStream;)Lcom/reandroid/archive/block/LocalFileHeader;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 218
    new-instance v0, Lcom/reandroid/archive/block/LocalFileHeader;

    invoke-direct {v0}, Lcom/reandroid/archive/block/LocalFileHeader;-><init>()V

    .line 219
    invoke-virtual {v0, p0}, Lcom/reandroid/archive/block/LocalFileHeader;->readBytes(Ljava/io/InputStream;)I

    .line 220
    invoke-virtual {v0}, Lcom/reandroid/archive/block/LocalFileHeader;->isValidSignature()Z

    move-result p0

    if-eqz p0, :cond_0

    return-object v0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method private setCompressedSizeInternal(J)V
    .locals 2

    .line 106
    invoke-virtual {p0}, Lcom/reandroid/archive/block/LocalFileHeader;->isZip64Value()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-static {p1, p2}, Lcom/reandroid/archive/block/LocalFileHeader;->isZip64Value(J)Z

    move-result v0

    if-nez v0, :cond_0

    .line 111
    invoke-virtual {p0}, Lcom/reandroid/archive/block/LocalFileHeader;->getOffsetCompressedSize()I

    move-result v0

    invoke-virtual {p0, v0, p1, p2}, Lcom/reandroid/archive/block/LocalFileHeader;->putInteger(IJ)V

    return-void

    .line 107
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/archive/block/LocalFileHeader;->ensureZip64()V

    .line 108
    invoke-virtual {p0}, Lcom/reandroid/archive/block/LocalFileHeader;->getOffsetCompressedSize()I

    move-result v0

    const/4 v1, -0x1

    invoke-virtual {p0, v0, v1}, Lcom/reandroid/archive/block/LocalFileHeader;->putInteger(II)V

    .line 109
    invoke-virtual {p0, p1, p2}, Lcom/reandroid/archive/block/LocalFileHeader;->setZip64CompressedSize(J)V

    return-void
.end method

.method private setCrcInternal(J)V
    .locals 0

    .line 125
    invoke-super {p0, p1, p2}, Lcom/reandroid/archive/block/CommonHeader;->setCrc(J)V

    return-void
.end method

.method private setSizeInternal(J)V
    .locals 2

    .line 153
    invoke-virtual {p0}, Lcom/reandroid/archive/block/LocalFileHeader;->isZip64Value()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-static {p1, p2}, Lcom/reandroid/archive/block/LocalFileHeader;->isZip64Value(J)Z

    move-result v0

    if-nez v0, :cond_0

    .line 158
    invoke-virtual {p0}, Lcom/reandroid/archive/block/LocalFileHeader;->getOffsetSize()I

    move-result v0

    invoke-virtual {p0, v0, p1, p2}, Lcom/reandroid/archive/block/LocalFileHeader;->putInteger(IJ)V

    return-void

    .line 154
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/archive/block/LocalFileHeader;->ensureZip64()V

    .line 155
    invoke-virtual {p0}, Lcom/reandroid/archive/block/LocalFileHeader;->getOffsetSize()I

    move-result v0

    const/4 v1, -0x1

    invoke-virtual {p0, v0, v1}, Lcom/reandroid/archive/block/LocalFileHeader;->putInteger(II)V

    .line 156
    invoke-virtual {p0, p1, p2}, Lcom/reandroid/archive/block/LocalFileHeader;->setZip64CompressedSize(J)V

    return-void
.end method


# virtual methods
.method public copy()Lcom/reandroid/archive/block/LocalFileHeader;
    .locals 3

    .line 48
    new-instance v0, Lcom/reandroid/archive/block/LocalFileHeader;

    invoke-direct {v0}, Lcom/reandroid/archive/block/LocalFileHeader;-><init>()V

    .line 49
    sget-object v1, Lcom/reandroid/archive/ZipSignature;->LOCAL_FILE:Lcom/reandroid/archive/ZipSignature;

    invoke-virtual {v0, v1}, Lcom/reandroid/archive/block/LocalFileHeader;->setSignature(Lcom/reandroid/archive/ZipSignature;)V

    .line 50
    invoke-virtual {p0}, Lcom/reandroid/archive/block/LocalFileHeader;->getFileName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/reandroid/archive/block/LocalFileHeader;->setFileName(Ljava/lang/String;)V

    .line 51
    invoke-virtual {v0}, Lcom/reandroid/archive/block/LocalFileHeader;->getGeneralPurposeFlag()Lcom/reandroid/archive/block/CommonHeader$GeneralPurposeFlag;

    move-result-object v1

    invoke-virtual {p0}, Lcom/reandroid/archive/block/LocalFileHeader;->getGeneralPurposeFlag()Lcom/reandroid/archive/block/CommonHeader$GeneralPurposeFlag;

    move-result-object v2

    invoke-virtual {v2}, Lcom/reandroid/archive/block/CommonHeader$GeneralPurposeFlag;->getValue()I

    move-result v2

    invoke-virtual {v1, v2}, Lcom/reandroid/archive/block/CommonHeader$GeneralPurposeFlag;->setValue(I)V

    .line 52
    invoke-virtual {p0}, Lcom/reandroid/archive/block/LocalFileHeader;->getCompressedSize()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Lcom/reandroid/archive/block/LocalFileHeader;->setCompressedSize(J)V

    .line 53
    invoke-virtual {p0}, Lcom/reandroid/archive/block/LocalFileHeader;->getSize()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Lcom/reandroid/archive/block/LocalFileHeader;->setSize(J)V

    .line 54
    invoke-virtual {p0}, Lcom/reandroid/archive/block/LocalFileHeader;->getCrc()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Lcom/reandroid/archive/block/LocalFileHeader;->setCrc(J)V

    .line 55
    invoke-virtual {p0}, Lcom/reandroid/archive/block/LocalFileHeader;->getDosTime()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Lcom/reandroid/archive/block/LocalFileHeader;->setDosTime(J)V

    .line 56
    invoke-virtual {p0}, Lcom/reandroid/archive/block/LocalFileHeader;->getPlatform()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/reandroid/archive/block/LocalFileHeader;->setPlatform(I)V

    .line 57
    invoke-virtual {p0}, Lcom/reandroid/archive/block/LocalFileHeader;->getVersionMadeBy()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/reandroid/archive/block/LocalFileHeader;->setVersionMadeBy(I)V

    .line 58
    invoke-virtual {p0}, Lcom/reandroid/archive/block/LocalFileHeader;->getMethod()I

    move-result p0

    invoke-virtual {v0, p0}, Lcom/reandroid/archive/block/LocalFileHeader;->setMethod(I)V

    .line 59
    invoke-virtual {v0}, Lcom/reandroid/archive/block/LocalFileHeader;->updateDataDescriptor()V

    return-object v0
.end method

.method public getCentralEntryHeader()Lcom/reandroid/archive/block/CentralEntryHeader;
    .locals 0

    .line 37
    iget-object p0, p0, Lcom/reandroid/archive/block/LocalFileHeader;->centralEntryHeader:Lcom/reandroid/archive/block/CentralEntryHeader;

    return-object p0
.end method

.method public getCompressedSize()J
    .locals 2

    .line 83
    invoke-virtual {p0}, Lcom/reandroid/archive/block/LocalFileHeader;->getDataDescriptor()Lcom/reandroid/archive/block/DataDescriptor;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 85
    invoke-virtual {v0}, Lcom/reandroid/archive/block/DataDescriptor;->getCompressedSize()J

    move-result-wide v0

    return-wide v0

    .line 87
    :cond_0
    invoke-direct {p0}, Lcom/reandroid/archive/block/LocalFileHeader;->getCompressedSizeInternal()J

    move-result-wide v0

    return-wide v0
.end method

.method public getCrc()J
    .locals 2

    .line 163
    invoke-virtual {p0}, Lcom/reandroid/archive/block/LocalFileHeader;->getDataDescriptor()Lcom/reandroid/archive/block/DataDescriptor;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 165
    invoke-virtual {v0}, Lcom/reandroid/archive/block/DataDescriptor;->getCrc()J

    move-result-wide v0

    return-wide v0

    .line 167
    :cond_0
    invoke-super {p0}, Lcom/reandroid/archive/block/CommonHeader;->getCrc()J

    move-result-wide v0

    return-wide v0
.end method

.method public getDataDescriptor()Lcom/reandroid/archive/block/DataDescriptor;
    .locals 0

    .line 171
    iget-object p0, p0, Lcom/reandroid/archive/block/LocalFileHeader;->dataDescriptor:Lcom/reandroid/archive/block/DataDescriptor;

    return-object p0
.end method

.method public getSize()J
    .locals 2

    .line 130
    invoke-virtual {p0}, Lcom/reandroid/archive/block/LocalFileHeader;->getDataDescriptor()Lcom/reandroid/archive/block/DataDescriptor;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 132
    invoke-virtual {v0}, Lcom/reandroid/archive/block/DataDescriptor;->getSize()J

    move-result-wide v0

    return-wide v0

    .line 134
    :cond_0
    invoke-direct {p0}, Lcom/reandroid/archive/block/LocalFileHeader;->getSizeInternal()J

    move-result-wide v0

    return-wide v0
.end method

.method public mergeZeroValues(Lcom/reandroid/archive/block/CentralEntryHeader;)V
    .locals 4

    .line 64
    invoke-virtual {p0}, Lcom/reandroid/archive/block/LocalFileHeader;->getFileOffset()J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-nez v0, :cond_0

    .line 65
    invoke-virtual {p1}, Lcom/reandroid/archive/block/CentralEntryHeader;->getFileOffset()J

    move-result-wide v0

    invoke-virtual {p0, v0, v1}, Lcom/reandroid/archive/block/LocalFileHeader;->setFileOffset(J)V

    .line 67
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/archive/block/LocalFileHeader;->getCrc()J

    move-result-wide v0

    cmp-long v0, v0, v2

    if-nez v0, :cond_1

    .line 68
    invoke-virtual {p1}, Lcom/reandroid/archive/block/CentralEntryHeader;->getCrc()J

    move-result-wide v0

    invoke-virtual {p0, v0, v1}, Lcom/reandroid/archive/block/LocalFileHeader;->setCrc(J)V

    .line 70
    :cond_1
    invoke-virtual {p0}, Lcom/reandroid/archive/block/LocalFileHeader;->getSize()J

    move-result-wide v0

    cmp-long v0, v0, v2

    if-nez v0, :cond_2

    .line 71
    invoke-virtual {p1}, Lcom/reandroid/archive/block/CentralEntryHeader;->getSize()J

    move-result-wide v0

    invoke-virtual {p0, v0, v1}, Lcom/reandroid/archive/block/LocalFileHeader;->setSize(J)V

    .line 73
    :cond_2
    invoke-virtual {p0}, Lcom/reandroid/archive/block/LocalFileHeader;->getCompressedSize()J

    move-result-wide v0

    cmp-long v0, v0, v2

    if-nez v0, :cond_3

    .line 74
    invoke-virtual {p1}, Lcom/reandroid/archive/block/CentralEntryHeader;->getCompressedSize()J

    move-result-wide v0

    invoke-virtual {p0, v0, v1}, Lcom/reandroid/archive/block/LocalFileHeader;->setCompressedSize(J)V

    .line 76
    :cond_3
    invoke-virtual {p0}, Lcom/reandroid/archive/block/LocalFileHeader;->getGeneralPurposeFlag()Lcom/reandroid/archive/block/CommonHeader$GeneralPurposeFlag;

    move-result-object v0

    invoke-virtual {v0}, Lcom/reandroid/archive/block/CommonHeader$GeneralPurposeFlag;->getValue()I

    move-result v0

    if-nez v0, :cond_4

    .line 77
    invoke-virtual {p0}, Lcom/reandroid/archive/block/LocalFileHeader;->getGeneralPurposeFlag()Lcom/reandroid/archive/block/CommonHeader$GeneralPurposeFlag;

    move-result-object p0

    invoke-virtual {p1}, Lcom/reandroid/archive/block/CentralEntryHeader;->getGeneralPurposeFlag()Lcom/reandroid/archive/block/CommonHeader$GeneralPurposeFlag;

    move-result-object p1

    invoke-virtual {p1}, Lcom/reandroid/archive/block/CommonHeader$GeneralPurposeFlag;->getValue()I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/reandroid/archive/block/CommonHeader$GeneralPurposeFlag;->setValue(I)V

    :cond_4
    return-void
.end method

.method public setCentralEntryHeader(Lcom/reandroid/archive/block/CentralEntryHeader;)V
    .locals 0

    .line 40
    iput-object p1, p0, Lcom/reandroid/archive/block/LocalFileHeader;->centralEntryHeader:Lcom/reandroid/archive/block/CentralEntryHeader;

    if-nez p1, :cond_0

    return-void

    .line 44
    :cond_0
    invoke-virtual {p0, p1}, Lcom/reandroid/archive/block/LocalFileHeader;->mergeZeroValues(Lcom/reandroid/archive/block/CentralEntryHeader;)V

    return-void
.end method

.method public setCompressedSize(J)V
    .locals 1

    .line 97
    invoke-virtual {p0}, Lcom/reandroid/archive/block/LocalFileHeader;->getDataDescriptor()Lcom/reandroid/archive/block/DataDescriptor;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 99
    invoke-virtual {v0, p1, p2}, Lcom/reandroid/archive/block/DataDescriptor;->setCompressedSize(J)V

    const-wide/16 p1, 0x0

    .line 100
    invoke-direct {p0, p1, p2}, Lcom/reandroid/archive/block/LocalFileHeader;->setCompressedSizeInternal(J)V

    return-void

    .line 102
    :cond_0
    invoke-direct {p0, p1, p2}, Lcom/reandroid/archive/block/LocalFileHeader;->setCompressedSizeInternal(J)V

    return-void
.end method

.method public setCrc(J)V
    .locals 1

    .line 116
    invoke-virtual {p0}, Lcom/reandroid/archive/block/LocalFileHeader;->getDataDescriptor()Lcom/reandroid/archive/block/DataDescriptor;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 118
    invoke-virtual {v0, p1, p2}, Lcom/reandroid/archive/block/DataDescriptor;->setCrc(J)V

    const-wide/16 p1, 0x0

    .line 119
    invoke-direct {p0, p1, p2}, Lcom/reandroid/archive/block/LocalFileHeader;->setCrcInternal(J)V

    return-void

    .line 121
    :cond_0
    invoke-direct {p0, p1, p2}, Lcom/reandroid/archive/block/LocalFileHeader;->setCrcInternal(J)V

    return-void
.end method

.method public setHasDataDescriptor(Z)V
    .locals 1

    .line 176
    invoke-virtual {p0}, Lcom/reandroid/archive/block/LocalFileHeader;->hasDataDescriptor()Z

    move-result v0

    if-ne p1, v0, :cond_1

    .line 177
    invoke-virtual {p0}, Lcom/reandroid/archive/block/LocalFileHeader;->getDataDescriptor()Lcom/reandroid/archive/block/DataDescriptor;

    move-result-object v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    if-eq p1, v0, :cond_1

    return-void

    .line 178
    :cond_1
    invoke-super {p0, p1}, Lcom/reandroid/archive/block/CommonHeader;->setHasDataDescriptor(Z)V

    .line 179
    invoke-virtual {p0}, Lcom/reandroid/archive/block/LocalFileHeader;->updateDataDescriptor()V

    return-void
.end method

.method public setSize(J)V
    .locals 1

    .line 144
    invoke-virtual {p0}, Lcom/reandroid/archive/block/LocalFileHeader;->getDataDescriptor()Lcom/reandroid/archive/block/DataDescriptor;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 146
    invoke-virtual {v0, p1, p2}, Lcom/reandroid/archive/block/DataDescriptor;->setSize(J)V

    const-wide/16 p1, 0x0

    .line 147
    invoke-direct {p0, p1, p2}, Lcom/reandroid/archive/block/LocalFileHeader;->setSizeInternal(J)V

    return-void

    .line 149
    :cond_0
    invoke-direct {p0, p1, p2}, Lcom/reandroid/archive/block/LocalFileHeader;->setSizeInternal(J)V

    return-void
.end method

.method public updateDataDescriptor()V
    .locals 3

    .line 184
    iget-object v0, p0, Lcom/reandroid/archive/block/LocalFileHeader;->dataDescriptor:Lcom/reandroid/archive/block/DataDescriptor;

    .line 185
    invoke-virtual {p0}, Lcom/reandroid/archive/block/LocalFileHeader;->hasDataDescriptor()Z

    move-result v1

    if-eqz v1, :cond_0

    if-nez v0, :cond_1

    .line 187
    invoke-static {p0}, Lcom/reandroid/archive/block/DataDescriptor;->fromLocalFile(Lcom/reandroid/archive/block/LocalFileHeader;)Lcom/reandroid/archive/block/DataDescriptor;

    move-result-object v0

    iput-object v0, p0, Lcom/reandroid/archive/block/LocalFileHeader;->dataDescriptor:Lcom/reandroid/archive/block/DataDescriptor;

    const-wide/16 v0, 0x0

    .line 188
    invoke-direct {p0, v0, v1}, Lcom/reandroid/archive/block/LocalFileHeader;->setCrcInternal(J)V

    .line 189
    invoke-direct {p0, v0, v1}, Lcom/reandroid/archive/block/LocalFileHeader;->setCompressedSizeInternal(J)V

    .line 190
    invoke-direct {p0, v0, v1}, Lcom/reandroid/archive/block/LocalFileHeader;->setSizeInternal(J)V

    return-void

    :cond_0
    const/4 v1, 0x0

    .line 193
    iput-object v1, p0, Lcom/reandroid/archive/block/LocalFileHeader;->dataDescriptor:Lcom/reandroid/archive/block/DataDescriptor;

    if-eqz v0, :cond_1

    .line 195
    invoke-virtual {v0}, Lcom/reandroid/archive/block/DataDescriptor;->getCrc()J

    move-result-wide v1

    invoke-direct {p0, v1, v2}, Lcom/reandroid/archive/block/LocalFileHeader;->setCrcInternal(J)V

    .line 196
    invoke-virtual {v0}, Lcom/reandroid/archive/block/DataDescriptor;->getSize()J

    move-result-wide v1

    invoke-direct {p0, v1, v2}, Lcom/reandroid/archive/block/LocalFileHeader;->setSizeInternal(J)V

    .line 197
    invoke-virtual {v0}, Lcom/reandroid/archive/block/DataDescriptor;->getCompressedSize()J

    move-result-wide v0

    invoke-direct {p0, v0, v1}, Lcom/reandroid/archive/block/LocalFileHeader;->setCompressedSizeInternal(J)V

    :cond_1
    return-void
.end method
