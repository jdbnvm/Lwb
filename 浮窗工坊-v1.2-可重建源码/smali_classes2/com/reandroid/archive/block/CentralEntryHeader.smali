.class public Lcom/reandroid/archive/block/CentralEntryHeader;
.super Lcom/reandroid/archive/block/CommonHeader;
.source "CentralEntryHeader.java"


# static fields
.field private static final OFFSET_commentLength:I = 0x20

.field private static final OFFSET_compressed_size:I = 0x14

.field private static final OFFSET_crc:I = 0x10

.field private static final OFFSET_diskStart:I = 0x22

.field private static final OFFSET_dos_date:I = 0xe

.field private static final OFFSET_dos_time:I = 0xc

.field private static final OFFSET_externalFileAttributes:I = 0x26

.field private static final OFFSET_extraLength:I = 0x1e

.field private static final OFFSET_fileName:I = 0x2e

.field private static final OFFSET_fileNameLength:I = 0x1c

.field private static final OFFSET_general_purpose:I = 0x8

.field private static final OFFSET_internalFileAttributes:I = 0x24

.field private static final OFFSET_localRelativeOffset:I = 0x2a

.field private static final OFFSET_method:I = 0xa

.field private static final OFFSET_signature:I = 0x0

.field private static final OFFSET_size:I = 0x18

.field private static final OFFSET_versionExtract:I = 0x6

.field private static final OFFSET_versionMadeBy:I = 0x4


# instance fields
.field private mComment:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 3

    .line 32
    sget-object v0, Lcom/reandroid/archive/ZipSignature;->CENTRAL_FILE:Lcom/reandroid/archive/ZipSignature;

    const/16 v1, 0x8

    const/16 v2, 0x2e

    invoke-direct {p0, v2, v0, v1}, Lcom/reandroid/archive/block/CommonHeader;-><init>(ILcom/reandroid/archive/ZipSignature;I)V

    const v0, 0x81a4

    .line 33
    invoke-virtual {p0, v0}, Lcom/reandroid/archive/block/CentralEntryHeader;->setFilePermissionsValue(I)V

    return-void
.end method

.method public static fromLocalFileHeader(Lcom/reandroid/archive/block/LocalFileHeader;)Lcom/reandroid/archive/block/CentralEntryHeader;
    .locals 5

    .line 218
    new-instance v0, Lcom/reandroid/archive/block/CentralEntryHeader;

    invoke-direct {v0}, Lcom/reandroid/archive/block/CentralEntryHeader;-><init>()V

    .line 219
    sget-object v1, Lcom/reandroid/archive/ZipSignature;->CENTRAL_FILE:Lcom/reandroid/archive/ZipSignature;

    invoke-virtual {v0, v1}, Lcom/reandroid/archive/block/CentralEntryHeader;->setSignature(Lcom/reandroid/archive/ZipSignature;)V

    .line 220
    invoke-virtual {p0}, Lcom/reandroid/archive/block/LocalFileHeader;->getVersionMadeBy()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/reandroid/archive/block/CentralEntryHeader;->setVersionMadeBy(I)V

    .line 221
    invoke-virtual {p0}, Lcom/reandroid/archive/block/LocalFileHeader;->getFileOffset()J

    move-result-wide v1

    invoke-virtual {p0}, Lcom/reandroid/archive/block/LocalFileHeader;->countBytes()I

    move-result v3

    int-to-long v3, v3

    sub-long/2addr v1, v3

    .line 222
    invoke-virtual {v0, v1, v2}, Lcom/reandroid/archive/block/CentralEntryHeader;->setLocalRelativeOffset(J)V

    .line 223
    invoke-virtual {v0}, Lcom/reandroid/archive/block/CentralEntryHeader;->getGeneralPurposeFlag()Lcom/reandroid/archive/block/CommonHeader$GeneralPurposeFlag;

    move-result-object v1

    invoke-virtual {p0}, Lcom/reandroid/archive/block/LocalFileHeader;->getGeneralPurposeFlag()Lcom/reandroid/archive/block/CommonHeader$GeneralPurposeFlag;

    move-result-object v2

    invoke-virtual {v2}, Lcom/reandroid/archive/block/CommonHeader$GeneralPurposeFlag;->getValue()I

    move-result v2

    invoke-virtual {v1, v2}, Lcom/reandroid/archive/block/CommonHeader$GeneralPurposeFlag;->setValue(I)V

    .line 224
    invoke-virtual {p0}, Lcom/reandroid/archive/block/LocalFileHeader;->getMethod()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/reandroid/archive/block/CentralEntryHeader;->setMethod(I)V

    .line 225
    invoke-virtual {p0}, Lcom/reandroid/archive/block/LocalFileHeader;->getDosTime()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Lcom/reandroid/archive/block/CentralEntryHeader;->setDosTime(J)V

    .line 226
    invoke-virtual {p0}, Lcom/reandroid/archive/block/LocalFileHeader;->getCrc()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Lcom/reandroid/archive/block/CentralEntryHeader;->setCrc(J)V

    .line 227
    invoke-virtual {p0}, Lcom/reandroid/archive/block/LocalFileHeader;->getCompressedSize()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Lcom/reandroid/archive/block/CentralEntryHeader;->setCompressedSize(J)V

    .line 228
    invoke-virtual {p0}, Lcom/reandroid/archive/block/LocalFileHeader;->getSize()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Lcom/reandroid/archive/block/CentralEntryHeader;->setSize(J)V

    .line 229
    invoke-virtual {p0}, Lcom/reandroid/archive/block/LocalFileHeader;->getFileName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Lcom/reandroid/archive/block/CentralEntryHeader;->setFileName(Ljava/lang/String;)V

    return-object v0
.end method

.method private getOffsetZip64LocalRelativeOffset()I
    .locals 0

    .line 45
    invoke-virtual {p0}, Lcom/reandroid/archive/block/CentralEntryHeader;->getOffsetZip64FieldLength()I

    move-result p0

    add-int/lit8 p0, p0, 0x2

    return p0
.end method


# virtual methods
.method public getComment()Ljava/lang/String;
    .locals 1

    .line 73
    iget-object v0, p0, Lcom/reandroid/archive/block/CentralEntryHeader;->mComment:Ljava/lang/String;

    if-nez v0, :cond_0

    .line 74
    invoke-virtual {p0}, Lcom/reandroid/archive/block/CentralEntryHeader;->decodeComment()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/reandroid/archive/block/CentralEntryHeader;->mComment:Ljava/lang/String;

    :cond_0
    return-object v0
.end method

.method public getCommentLength()I
    .locals 1

    const/16 v0, 0x20

    .line 97
    invoke-virtual {p0, v0}, Lcom/reandroid/archive/block/CentralEntryHeader;->getShortUnsigned(I)I

    move-result p0

    return p0
.end method

.method public getExternalFileAttributes()I
    .locals 1

    const/16 v0, 0x26

    .line 127
    invoke-virtual {p0, v0}, Lcom/reandroid/archive/block/CentralEntryHeader;->getInteger(I)I

    move-result p0

    return p0
.end method

.method public getFileAttributesId()I
    .locals 1

    const/16 v0, 0x26

    .line 133
    invoke-virtual {p0, v0}, Lcom/reandroid/archive/block/CentralEntryHeader;->getShortUnsigned(I)I

    move-result p0

    return p0
.end method

.method public getFilePermissions()Lcom/reandroid/utils/io/FilePermissions;
    .locals 1

    .line 145
    new-instance v0, Lcom/reandroid/archive/block/CentralEntryHeader$1;

    invoke-direct {v0, p0}, Lcom/reandroid/archive/block/CentralEntryHeader$1;-><init>(Lcom/reandroid/archive/block/CentralEntryHeader;)V

    return-object v0
.end method

.method public getFilePermissionsValue()I
    .locals 1

    const/16 v0, 0x28

    .line 139
    invoke-virtual {p0, v0}, Lcom/reandroid/archive/block/CentralEntryHeader;->getShortUnsigned(I)I

    move-result p0

    return p0
.end method

.method public getInternalFileAttributes()I
    .locals 1

    const/16 v0, 0x24

    .line 121
    invoke-virtual {p0, v0}, Lcom/reandroid/archive/block/CentralEntryHeader;->getShortUnsigned(I)I

    move-result p0

    return p0
.end method

.method public getLocalRelativeOffset()J
    .locals 2

    .line 105
    invoke-virtual {p0}, Lcom/reandroid/archive/block/CentralEntryHeader;->isZip64()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 106
    invoke-direct {p0}, Lcom/reandroid/archive/block/CentralEntryHeader;->getOffsetZip64LocalRelativeOffset()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/reandroid/archive/block/CentralEntryHeader;->getLong(I)J

    move-result-wide v0

    return-wide v0

    :cond_0
    const/16 v0, 0x2a

    .line 108
    invoke-virtual {p0, v0}, Lcom/reandroid/archive/block/CentralEntryHeader;->getIntegerUnsigned(I)J

    move-result-wide v0

    return-wide v0
.end method

.method public getVersionExtract()I
    .locals 1

    const/4 v0, 0x6

    .line 66
    invoke-virtual {p0, v0}, Lcom/reandroid/archive/block/CentralEntryHeader;->getShortUnsigned(I)I

    move-result p0

    return p0
.end method

.method getZip64BytesLength()I
    .locals 0

    const/16 p0, 0xc

    return p0
.end method

.method isZip64Value()Z
    .locals 1

    const/16 v0, 0x2a

    .line 38
    invoke-virtual {p0, v0}, Lcom/reandroid/archive/block/CentralEntryHeader;->getInteger(I)I

    move-result p0

    invoke-static {p0}, Lcom/reandroid/archive/block/CentralEntryHeader;->isZip64Value(I)Z

    move-result p0

    return p0
.end method

.method public matches(Lcom/reandroid/archive/block/LocalFileHeader;)Z
    .locals 5

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return v0

    .line 168
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/archive/block/CentralEntryHeader;->getCrc()J

    move-result-wide v1

    invoke-virtual {p1}, Lcom/reandroid/archive/block/LocalFileHeader;->getCrc()J

    move-result-wide v3

    cmp-long v1, v1, v3

    if-nez v1, :cond_1

    .line 169
    invoke-virtual {p0}, Lcom/reandroid/archive/block/CentralEntryHeader;->getFileName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1}, Lcom/reandroid/archive/block/LocalFileHeader;->getFileName()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    const/4 p0, 0x1

    return p0

    :cond_1
    return v0
.end method

.method onUtf8Changed(Z)V
    .locals 0

    .line 158
    iget-object p1, p0, Lcom/reandroid/archive/block/CentralEntryHeader;->mComment:Ljava/lang/String;

    if-eqz p1, :cond_0

    .line 160
    invoke-virtual {p0, p1}, Lcom/reandroid/archive/block/CentralEntryHeader;->setComment(Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method readComment(Ljava/io/InputStream;)I
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 49
    invoke-virtual {p0}, Lcom/reandroid/archive/block/CentralEntryHeader;->getCommentLength()I

    move-result v0

    if-nez v0, :cond_0

    .line 51
    const-string p1, ""

    iput-object p1, p0, Lcom/reandroid/archive/block/CentralEntryHeader;->mComment:Ljava/lang/String;

    const/4 p0, 0x0

    return p0

    .line 54
    :cond_0
    invoke-virtual {p0, v0}, Lcom/reandroid/archive/block/CentralEntryHeader;->setCommentLength(I)V

    .line 55
    invoke-virtual {p0}, Lcom/reandroid/archive/block/CentralEntryHeader;->getBytesInternal()[B

    move-result-object v1

    .line 56
    invoke-virtual {p0}, Lcom/reandroid/archive/block/CentralEntryHeader;->getOffsetComment()I

    move-result v2

    invoke-virtual {p1, v1, v2, v0}, Ljava/io/InputStream;->read([BII)I

    move-result p1

    if-ne p1, v0, :cond_1

    const/4 p1, 0x0

    .line 61
    iput-object p1, p0, Lcom/reandroid/archive/block/CentralEntryHeader;->mComment:Ljava/lang/String;

    return v0

    .line 58
    :cond_1
    new-instance p0, Ljava/io/IOException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Stream ended before reading comment: read="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, ", name length="

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public setComment(Ljava/lang/String;)V
    .locals 5

    if-nez p1, :cond_0

    .line 80
    const-string p1, ""

    .line 82
    :cond_0
    sget-object v0, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p1, v0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v0

    .line 83
    array-length v1, v0

    .line 84
    invoke-virtual {p0, v1}, Lcom/reandroid/archive/block/CentralEntryHeader;->setCommentLength(I)V

    if-nez v1, :cond_1

    .line 86
    iput-object p1, p0, Lcom/reandroid/archive/block/CentralEntryHeader;->mComment:Ljava/lang/String;

    return-void

    .line 89
    :cond_1
    invoke-virtual {p0}, Lcom/reandroid/archive/block/CentralEntryHeader;->getBytesInternal()[B

    move-result-object v2

    const/4 v3, 0x0

    .line 90
    invoke-virtual {p0}, Lcom/reandroid/archive/block/CentralEntryHeader;->getOffsetComment()I

    move-result v4

    invoke-static {v0, v3, v2, v4, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 91
    iput-object p1, p0, Lcom/reandroid/archive/block/CentralEntryHeader;->mComment:Ljava/lang/String;

    return-void
.end method

.method public setCommentLength(I)V
    .locals 2

    .line 100
    invoke-virtual {p0}, Lcom/reandroid/archive/block/CentralEntryHeader;->getOffsetComment()I

    move-result v0

    add-int/2addr v0, p1

    const/4 v1, 0x0

    .line 101
    invoke-virtual {p0, v0, v1}, Lcom/reandroid/archive/block/CentralEntryHeader;->setBytesLength(IZ)V

    const/16 v0, 0x20

    .line 102
    invoke-virtual {p0, v0, p1}, Lcom/reandroid/archive/block/CentralEntryHeader;->putShort(II)V

    return-void
.end method

.method public setExternalFileAttributes(I)V
    .locals 1

    const/16 v0, 0x26

    .line 130
    invoke-virtual {p0, v0, p1}, Lcom/reandroid/archive/block/CentralEntryHeader;->putInteger(II)V

    return-void
.end method

.method public setFileAttributesId(I)V
    .locals 1

    const/16 v0, 0x26

    .line 136
    invoke-virtual {p0, v0, p1}, Lcom/reandroid/archive/block/CentralEntryHeader;->putShort(II)V

    return-void
.end method

.method public setFilePermissionsValue(I)V
    .locals 1

    const/16 v0, 0x28

    .line 142
    invoke-virtual {p0, v0, p1}, Lcom/reandroid/archive/block/CentralEntryHeader;->putShort(II)V

    return-void
.end method

.method public setInternalFileAttributes(I)V
    .locals 1

    const/16 v0, 0x24

    .line 124
    invoke-virtual {p0, v0, p1}, Lcom/reandroid/archive/block/CentralEntryHeader;->putShort(II)V

    return-void
.end method

.method public setLocalRelativeOffset(J)V
    .locals 2

    .line 111
    invoke-virtual {p0}, Lcom/reandroid/archive/block/CentralEntryHeader;->isZip64Value()Z

    move-result v0

    const/16 v1, 0x2a

    if-nez v0, :cond_0

    invoke-static {p1, p2}, Lcom/reandroid/archive/block/CentralEntryHeader;->isZip64Value(J)Z

    move-result v0

    if-nez v0, :cond_0

    .line 116
    invoke-virtual {p0, v1, p1, p2}, Lcom/reandroid/archive/block/CentralEntryHeader;->putInteger(IJ)V

    return-void

    .line 112
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/archive/block/CentralEntryHeader;->ensureZip64()V

    const/4 v0, -0x1

    .line 113
    invoke-virtual {p0, v1, v0}, Lcom/reandroid/archive/block/CentralEntryHeader;->putInteger(II)V

    .line 114
    invoke-direct {p0}, Lcom/reandroid/archive/block/CentralEntryHeader;->getOffsetZip64LocalRelativeOffset()I

    move-result v0

    invoke-virtual {p0, v0, p1, p2}, Lcom/reandroid/archive/block/CentralEntryHeader;->putLong(IJ)V

    return-void
.end method

.method public setVersionExtract(I)V
    .locals 1

    const/4 v0, 0x6

    .line 70
    invoke-virtual {p0, v0, p1}, Lcom/reandroid/archive/block/CentralEntryHeader;->putShort(II)V

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 6

    .line 174
    invoke-virtual {p0}, Lcom/reandroid/archive/block/CentralEntryHeader;->countBytes()I

    move-result v0

    invoke-virtual {p0}, Lcom/reandroid/archive/block/CentralEntryHeader;->getMinByteLength()I

    move-result v1

    if-ge v0, v1, :cond_0

    .line 175
    const-string p0, "Invalid"

    return-object p0

    .line 177
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "["

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 178
    invoke-virtual {p0}, Lcom/reandroid/archive/block/CentralEntryHeader;->getFileOffset()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    const/16 v2, 0x5d

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 179
    invoke-virtual {p0}, Lcom/reandroid/archive/block/CentralEntryHeader;->getFileName()Ljava/lang/String;

    move-result-object v1

    .line 181
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v2

    const/4 v3, 0x1

    if-lez v2, :cond_1

    .line 182
    const-string v2, "name="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move v1, v3

    goto :goto_0

    :cond_1
    const/4 v1, 0x0

    .line 185
    :goto_0
    invoke-virtual {p0}, Lcom/reandroid/archive/block/CentralEntryHeader;->getComment()Ljava/lang/String;

    move-result-object v2

    .line 186
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v4

    const-string v5, ", "

    if-lez v4, :cond_3

    if-eqz v1, :cond_2

    .line 188
    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 190
    :cond_2
    const-string v1, "comment="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move v1, v3

    :cond_3
    if-eqz v1, :cond_4

    .line 194
    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 196
    :cond_4
    const-string v1, "SIG="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p0}, Lcom/reandroid/archive/block/CentralEntryHeader;->getSignature()Lcom/reandroid/archive/ZipSignature;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 197
    const-string v1, ", versionMadeBy="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p0}, Lcom/reandroid/archive/block/CentralEntryHeader;->getVersionMadeBy()I

    move-result v2

    int-to-short v2, v2

    invoke-static {v2}, Lcom/reandroid/utils/HexUtil;->toHex4(S)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 198
    const-string v1, ", versionExtract="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p0}, Lcom/reandroid/archive/block/CentralEntryHeader;->getVersionExtract()I

    move-result v2

    int-to-short v2, v2

    invoke-static {v2}, Lcom/reandroid/utils/HexUtil;->toHex4(S)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 199
    const-string v1, ", GP={"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p0}, Lcom/reandroid/archive/block/CentralEntryHeader;->getGeneralPurposeFlag()Lcom/reandroid/archive/block/CommonHeader$GeneralPurposeFlag;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "}, method="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 200
    invoke-virtual {p0}, Lcom/reandroid/archive/block/CentralEntryHeader;->getMethod()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 201
    const-string v1, ", date="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p0}, Lcom/reandroid/archive/block/CentralEntryHeader;->getDosTime()J

    move-result-wide v4

    invoke-static {v4, v5, v3}, Lcom/reandroid/utils/HexUtil;->toHex(JI)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 202
    const-string v1, ", crc="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p0}, Lcom/reandroid/archive/block/CentralEntryHeader;->getCrc()J

    move-result-wide v2

    invoke-static {v2, v3}, Lcom/reandroid/utils/HexUtil;->toHex8(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 203
    const-string v1, ", cSize="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p0}, Lcom/reandroid/archive/block/CentralEntryHeader;->getCompressedSize()J

    move-result-wide v2

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 204
    const-string v1, ", size="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p0}, Lcom/reandroid/archive/block/CentralEntryHeader;->getSize()J

    move-result-wide v2

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 205
    const-string v1, ", fileNameLength="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p0}, Lcom/reandroid/archive/block/CentralEntryHeader;->getFileNameLength()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 206
    const-string v1, ", extraLength="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p0}, Lcom/reandroid/archive/block/CentralEntryHeader;->getExtraLength()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 207
    const-string v1, ", commentLength="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p0}, Lcom/reandroid/archive/block/CentralEntryHeader;->getCommentLength()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 208
    const-string v1, ", offset="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p0}, Lcom/reandroid/archive/block/CentralEntryHeader;->getLocalRelativeOffset()J

    move-result-wide v2

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 209
    const-string v1, ", internalAttr="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p0}, Lcom/reandroid/archive/block/CentralEntryHeader;->getInternalFileAttributes()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 210
    const-string v1, ", externalAttr="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p0}, Lcom/reandroid/archive/block/CentralEntryHeader;->getExternalFileAttributes()I

    move-result v2

    invoke-static {v2}, Lcom/reandroid/utils/HexUtil;->toHex8(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 211
    const-string v1, ", attrId="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p0}, Lcom/reandroid/archive/block/CentralEntryHeader;->getFileAttributesId()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 212
    const-string v1, ", permissions="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p0}, Lcom/reandroid/archive/block/CentralEntryHeader;->getFilePermissions()Lcom/reandroid/utils/io/FilePermissions;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 213
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
