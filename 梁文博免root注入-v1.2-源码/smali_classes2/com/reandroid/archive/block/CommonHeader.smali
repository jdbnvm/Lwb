.class public abstract Lcom/reandroid/archive/block/CommonHeader;
.super Lcom/reandroid/archive/block/ZipHeader;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/reandroid/archive/block/CommonHeader$GeneralPurposeFlag;
    }
.end annotation


# static fields
.field private static final OFFSET_platform:I = 0x5

.field private static final OFFSET_versionMadeBy:I = 0x4


# instance fields
.field private final generalPurposeFlag:Lcom/reandroid/archive/block/CommonHeader$GeneralPurposeFlag;

.field private mFileName:Ljava/lang/String;

.field private mFileOffset:J

.field private final offsetFileName:I

.field private final offsetGeneralPurpose:I


# direct methods
.method public constructor <init>(ILcom/reandroid/archive/ZipSignature;I)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/reandroid/archive/block/ZipHeader;-><init>(ILcom/reandroid/archive/ZipSignature;)V

    iput p1, p0, Lcom/reandroid/archive/block/CommonHeader;->offsetFileName:I

    iput p3, p0, Lcom/reandroid/archive/block/CommonHeader;->offsetGeneralPurpose:I

    new-instance p1, Lcom/reandroid/archive/block/CommonHeader$GeneralPurposeFlag;

    invoke-direct {p1, p0, p3}, Lcom/reandroid/archive/block/CommonHeader$GeneralPurposeFlag;-><init>(Lcom/reandroid/archive/block/CommonHeader;I)V

    iput-object p1, p0, Lcom/reandroid/archive/block/CommonHeader;->generalPurposeFlag:Lcom/reandroid/archive/block/CommonHeader$GeneralPurposeFlag;

    const/4 p2, 0x1

    const/4 p3, 0x0

    invoke-static {p1, p2, p3}, Lcom/reandroid/archive/block/CommonHeader$GeneralPurposeFlag;->access$000(Lcom/reandroid/archive/block/CommonHeader$GeneralPurposeFlag;ZZ)V

    const-wide/32 p1, 0x2210821

    invoke-virtual {p0, p1, p2}, Lcom/reandroid/archive/block/CommonHeader;->setDosTime(J)V

    return-void
.end method

.method private decodeFileName()Ljava/lang/String;
    .locals 4

    invoke-virtual {p0}, Lcom/reandroid/archive/block/CommonHeader;->getFileNameLength()I

    move-result v0

    invoke-virtual {p0}, Lcom/reandroid/archive/block/CommonHeader;->getBytesInternal()[B

    move-result-object v1

    iget p0, p0, Lcom/reandroid/archive/block/CommonHeader;->offsetFileName:I

    array-length v2, v1

    sub-int/2addr v2, p0

    if-gtz v2, :cond_0

    const-string p0, ""

    return-object p0

    :cond_0
    if-le v0, v2, :cond_1

    move v0, v2

    :cond_1
    new-instance v2, Ljava/lang/String;

    sget-object v3, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v2, v1, p0, v0, v3}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V

    return-object v2
.end method

.method private getOffsetExtra()I
    .locals 1

    iget v0, p0, Lcom/reandroid/archive/block/CommonHeader;->offsetFileName:I

    invoke-virtual {p0}, Lcom/reandroid/archive/block/CommonHeader;->getFileNameLength()I

    move-result p0

    add-int/2addr v0, p0

    return v0
.end method

.method private getOffsetZip64()I
    .locals 0

    invoke-direct {p0}, Lcom/reandroid/archive/block/CommonHeader;->getOffsetExtra()I

    move-result p0

    return p0
.end method

.method private getOffsetZip64FieldHeader()I
    .locals 0

    invoke-direct {p0}, Lcom/reandroid/archive/block/CommonHeader;->getOffsetZip64()I

    move-result p0

    return p0
.end method

.method private getOffsetZip64Size()I
    .locals 0

    invoke-virtual {p0}, Lcom/reandroid/archive/block/CommonHeader;->getOffsetZip64FieldLength()I

    move-result p0

    add-int/lit8 p0, p0, 0x2

    return p0
.end method

.method static isZip64Value(I)Z
    .locals 1

    const/4 v0, -0x1

    if-ne p0, v0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method static isZip64Value(J)Z
    .locals 2

    const-wide v0, 0xffffffffL

    cmp-long v0, p0, v0

    if-eqz v0, :cond_0

    const-wide v0, -0x100000000L

    and-long/2addr p0, v0

    const-wide/16 v0, 0x0

    cmp-long p0, p0, v0

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    const/4 p0, 0x1

    return p0
.end method

.method private readExtra(Ljava/io/InputStream;)I
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p0}, Lcom/reandroid/archive/block/CommonHeader;->getExtraLength()I

    move-result v0

    if-nez v0, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    invoke-virtual {p0, v0}, Lcom/reandroid/archive/block/CommonHeader;->setExtraLength(I)V

    invoke-virtual {p0}, Lcom/reandroid/archive/block/CommonHeader;->getBytesInternal()[B

    move-result-object v1

    invoke-direct {p0}, Lcom/reandroid/archive/block/CommonHeader;->getOffsetExtra()I

    move-result p0

    invoke-virtual {p1, v1, p0, v0}, Ljava/io/InputStream;->read([BII)I

    move-result p0

    if-ne p0, v0, :cond_1

    return v0

    :cond_1
    new-instance p1, Ljava/io/IOException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Stream ended before reading extra bytes: read="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v1, ", extra length="

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private readFileName(Ljava/io/InputStream;)I
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p0}, Lcom/reandroid/archive/block/CommonHeader;->getFileNameLength()I

    move-result v0

    if-nez v0, :cond_0

    const-string p1, ""

    iput-object p1, p0, Lcom/reandroid/archive/block/CommonHeader;->mFileName:Ljava/lang/String;

    const/4 p0, 0x0

    return p0

    :cond_0
    invoke-direct {p0, v0}, Lcom/reandroid/archive/block/CommonHeader;->setFileNameLength(I)V

    invoke-virtual {p0}, Lcom/reandroid/archive/block/CommonHeader;->getBytesInternal()[B

    move-result-object v1

    iget v2, p0, Lcom/reandroid/archive/block/CommonHeader;->offsetFileName:I

    invoke-virtual {p1, v1, v2, v0}, Ljava/io/InputStream;->read([BII)I

    move-result p1

    if-ne p1, v0, :cond_1

    const/4 p1, 0x0

    iput-object p1, p0, Lcom/reandroid/archive/block/CommonHeader;->mFileName:Ljava/lang/String;

    return v0

    :cond_1
    new-instance p0, Ljava/io/IOException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Stream ended before reading file name: read="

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

.method private setFileNameLength(I)V
    .locals 2

    iget v0, p0, Lcom/reandroid/archive/block/CommonHeader;->offsetFileName:I

    add-int/2addr v0, p1

    invoke-virtual {p0}, Lcom/reandroid/archive/block/CommonHeader;->getExtraLength()I

    move-result v1

    add-int/2addr v0, v1

    invoke-virtual {p0}, Lcom/reandroid/archive/block/CommonHeader;->getCommentLength()I

    move-result v1

    add-int/2addr v0, v1

    const/4 v1, 0x0

    invoke-super {p0, v0, v1}, Lcom/reandroid/archive/block/ZipHeader;->setBytesLength(IZ)V

    iget v0, p0, Lcom/reandroid/archive/block/CommonHeader;->offsetGeneralPurpose:I

    add-int/lit8 v0, v0, 0x14

    invoke-virtual {p0, v0, p1}, Lcom/reandroid/archive/block/CommonHeader;->putShort(II)V

    return-void
.end method


# virtual methods
.method public decodeComment()Ljava/lang/String;
    .locals 4

    invoke-virtual {p0}, Lcom/reandroid/archive/block/CommonHeader;->getExtraLength()I

    move-result v0

    invoke-virtual {p0}, Lcom/reandroid/archive/block/CommonHeader;->getBytesInternal()[B

    move-result-object v1

    invoke-direct {p0}, Lcom/reandroid/archive/block/CommonHeader;->getOffsetExtra()I

    move-result p0

    array-length v2, v1

    sub-int/2addr v2, p0

    if-gtz v2, :cond_0

    const-string p0, ""

    return-object p0

    :cond_0
    if-le v0, v2, :cond_1

    move v0, v2

    :cond_1
    new-instance v2, Ljava/lang/String;

    sget-object v3, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v2, v1, p0, v0, v3}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V

    return-object v2
.end method

.method ensureZip64()V
    .locals 2

    invoke-virtual {p0}, Lcom/reandroid/archive/block/CommonHeader;->getExtraLength()I

    move-result v0

    invoke-virtual {p0}, Lcom/reandroid/archive/block/CommonHeader;->getZip64BytesLength()I

    move-result v1

    if-lt v0, v1, :cond_0

    return-void

    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/archive/block/CommonHeader;->getZip64BytesLength()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/reandroid/archive/block/CommonHeader;->setExtraLength(I)V

    return-void
.end method

.method public getCommentLength()I
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method public getCompressedSize()J
    .locals 2

    invoke-virtual {p0}, Lcom/reandroid/archive/block/CommonHeader;->getOffsetCompressedSize()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/reandroid/archive/block/CommonHeader;->getIntegerUnsigned(I)J

    move-result-wide v0

    return-wide v0
.end method

.method public getCrc()J
    .locals 2

    iget v0, p0, Lcom/reandroid/archive/block/CommonHeader;->offsetGeneralPurpose:I

    add-int/lit8 v0, v0, 0x8

    invoke-virtual {p0, v0}, Lcom/reandroid/archive/block/CommonHeader;->getIntegerUnsigned(I)J

    move-result-wide v0

    return-wide v0
.end method

.method public getDataSize()J
    .locals 2

    invoke-virtual {p0}, Lcom/reandroid/archive/block/CommonHeader;->getMethod()I

    move-result v0

    sget v1, Lcom/reandroid/archive/Archive;->STORED:I

    if-ne v0, v1, :cond_0

    invoke-virtual {p0}, Lcom/reandroid/archive/block/CommonHeader;->getSize()J

    move-result-wide v0

    return-wide v0

    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/archive/block/CommonHeader;->getCompressedSize()J

    move-result-wide v0

    return-wide v0
.end method

.method public getDate()Ljava/util/Date;
    .locals 2

    invoke-virtual {p0}, Lcom/reandroid/archive/block/CommonHeader;->getDosTime()J

    move-result-wide v0

    invoke-static {v0, v1}, Lcom/reandroid/archive/Archive;->dosToJavaDate(J)Ljava/util/Date;

    move-result-object p0

    return-object p0
.end method

.method public getDosTime()J
    .locals 2

    iget v0, p0, Lcom/reandroid/archive/block/CommonHeader;->offsetGeneralPurpose:I

    add-int/lit8 v0, v0, 0x4

    invoke-virtual {p0, v0}, Lcom/reandroid/archive/block/CommonHeader;->getIntegerUnsigned(I)J

    move-result-wide v0

    return-wide v0
.end method

.method public getExtra()[B
    .locals 4

    invoke-virtual {p0}, Lcom/reandroid/archive/block/CommonHeader;->getExtraLength()I

    move-result v0

    new-array v1, v0, [B

    if-nez v0, :cond_0

    return-object v1

    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/archive/block/CommonHeader;->getBytesInternal()[B

    move-result-object v2

    invoke-direct {p0}, Lcom/reandroid/archive/block/CommonHeader;->getOffsetExtra()I

    move-result p0

    const/4 v3, 0x0

    invoke-static {v2, p0, v1, v3, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object v1
.end method

.method public getExtraLength()I
    .locals 1

    iget v0, p0, Lcom/reandroid/archive/block/CommonHeader;->offsetGeneralPurpose:I

    add-int/lit8 v0, v0, 0x16

    invoke-virtual {p0, v0}, Lcom/reandroid/archive/block/CommonHeader;->getShortUnsigned(I)I

    move-result p0

    return p0
.end method

.method public getFileName()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/reandroid/archive/block/CommonHeader;->mFileName:Ljava/lang/String;

    if-nez v0, :cond_0

    invoke-direct {p0}, Lcom/reandroid/archive/block/CommonHeader;->decodeFileName()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/reandroid/archive/block/CommonHeader;->mFileName:Ljava/lang/String;

    :cond_0
    return-object v0
.end method

.method public getFileNameLength()I
    .locals 1

    iget v0, p0, Lcom/reandroid/archive/block/CommonHeader;->offsetGeneralPurpose:I

    add-int/lit8 v0, v0, 0x14

    invoke-virtual {p0, v0}, Lcom/reandroid/archive/block/CommonHeader;->getShortUnsigned(I)I

    move-result p0

    return p0
.end method

.method public getFileOffset()J
    .locals 2

    iget-wide v0, p0, Lcom/reandroid/archive/block/CommonHeader;->mFileOffset:J

    return-wide v0
.end method

.method public getGeneralPurposeFlag()Lcom/reandroid/archive/block/CommonHeader$GeneralPurposeFlag;
    .locals 0

    iget-object p0, p0, Lcom/reandroid/archive/block/CommonHeader;->generalPurposeFlag:Lcom/reandroid/archive/block/CommonHeader$GeneralPurposeFlag;

    return-object p0
.end method

.method public getMethod()I
    .locals 1

    iget v0, p0, Lcom/reandroid/archive/block/CommonHeader;->offsetGeneralPurpose:I

    add-int/lit8 v0, v0, 0x2

    invoke-virtual {p0, v0}, Lcom/reandroid/archive/block/CommonHeader;->getShortUnsigned(I)I

    move-result p0

    return p0
.end method

.method getOffsetComment()I
    .locals 1

    invoke-direct {p0}, Lcom/reandroid/archive/block/CommonHeader;->getOffsetExtra()I

    move-result v0

    invoke-virtual {p0}, Lcom/reandroid/archive/block/CommonHeader;->getExtraLength()I

    move-result p0

    add-int/2addr v0, p0

    return v0
.end method

.method getOffsetCompressedSize()I
    .locals 0

    iget p0, p0, Lcom/reandroid/archive/block/CommonHeader;->offsetGeneralPurpose:I

    add-int/lit8 p0, p0, 0xc

    return p0
.end method

.method getOffsetSize()I
    .locals 0

    iget p0, p0, Lcom/reandroid/archive/block/CommonHeader;->offsetGeneralPurpose:I

    add-int/lit8 p0, p0, 0x10

    return p0
.end method

.method getOffsetZip64CompressedSize()I
    .locals 0

    invoke-direct {p0}, Lcom/reandroid/archive/block/CommonHeader;->getOffsetExtra()I

    move-result p0

    add-int/lit8 p0, p0, 0x8

    return p0
.end method

.method getOffsetZip64FieldLength()I
    .locals 0

    invoke-direct {p0}, Lcom/reandroid/archive/block/CommonHeader;->getOffsetZip64FieldHeader()I

    move-result p0

    add-int/lit8 p0, p0, 0x2

    return p0
.end method

.method public getPlatform()I
    .locals 1

    const/4 v0, 0x5

    invoke-virtual {p0, v0}, Lcom/reandroid/archive/block/CommonHeader;->getByteUnsigned(I)I

    move-result p0

    return p0
.end method

.method public getSize()J
    .locals 2

    invoke-virtual {p0}, Lcom/reandroid/archive/block/CommonHeader;->getOffsetSize()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/reandroid/archive/block/CommonHeader;->getIntegerUnsigned(I)J

    move-result-wide v0

    return-wide v0
.end method

.method public getVersionMadeBy()I
    .locals 1

    const/4 v0, 0x4

    invoke-virtual {p0, v0}, Lcom/reandroid/archive/block/CommonHeader;->getShortUnsigned(I)I

    move-result p0

    return p0
.end method

.method getZip64BytesLength()I
    .locals 0

    const/16 p0, 0x14

    return p0
.end method

.method public getZip64CompressedSize()J
    .locals 2

    invoke-virtual {p0}, Lcom/reandroid/archive/block/CommonHeader;->getOffsetZip64CompressedSize()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/reandroid/archive/block/CommonHeader;->getLong(I)J

    move-result-wide v0

    return-wide v0
.end method

.method getZip64FieldHeader()I
    .locals 1

    invoke-direct {p0}, Lcom/reandroid/archive/block/CommonHeader;->getOffsetZip64FieldHeader()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/reandroid/archive/block/CommonHeader;->getShortUnsigned(I)I

    move-result p0

    return p0
.end method

.method getZip64FieldLength()I
    .locals 1

    invoke-virtual {p0}, Lcom/reandroid/archive/block/CommonHeader;->getOffsetZip64FieldLength()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/reandroid/archive/block/CommonHeader;->getShortUnsigned(I)I

    move-result p0

    return p0
.end method

.method public getZip64Size()J
    .locals 2

    invoke-direct {p0}, Lcom/reandroid/archive/block/CommonHeader;->getOffsetZip64Size()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/reandroid/archive/block/CommonHeader;->getLong(I)J

    move-result-wide v0

    return-wide v0
.end method

.method public hasDataDescriptor()Z
    .locals 0

    invoke-virtual {p0}, Lcom/reandroid/archive/block/CommonHeader;->getGeneralPurposeFlag()Lcom/reandroid/archive/block/CommonHeader$GeneralPurposeFlag;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/archive/block/CommonHeader$GeneralPurposeFlag;->hasDataDescriptor()Z

    move-result p0

    return p0
.end method

.method public isUtf8()Z
    .locals 0

    invoke-virtual {p0}, Lcom/reandroid/archive/block/CommonHeader;->getGeneralPurposeFlag()Lcom/reandroid/archive/block/CommonHeader$GeneralPurposeFlag;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/archive/block/CommonHeader$GeneralPurposeFlag;->getUtf8()Z

    move-result p0

    return p0
.end method

.method isZip64()Z
    .locals 1

    invoke-virtual {p0}, Lcom/reandroid/archive/block/CommonHeader;->isZip64Value()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/reandroid/archive/block/CommonHeader;->getExtraLength()I

    move-result v0

    invoke-virtual {p0}, Lcom/reandroid/archive/block/CommonHeader;->getZip64BytesLength()I

    move-result p0

    if-lt v0, p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method isZip64Value()Z
    .locals 1

    invoke-virtual {p0}, Lcom/reandroid/archive/block/CommonHeader;->getOffsetCompressedSize()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/reandroid/archive/block/CommonHeader;->getInteger(I)I

    move-result v0

    invoke-static {v0}, Lcom/reandroid/archive/block/CommonHeader;->isZip64Value(I)Z

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {p0}, Lcom/reandroid/archive/block/CommonHeader;->getOffsetCompressedSize()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/reandroid/archive/block/CommonHeader;->getInteger(I)I

    move-result p0

    invoke-static {p0}, Lcom/reandroid/archive/block/CommonHeader;->isZip64Value(I)Z

    move-result p0

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    const/4 p0, 0x1

    return p0
.end method

.method onUtf8Changed(Z)V
    .locals 0

    iget-object p1, p0, Lcom/reandroid/archive/block/CommonHeader;->mFileName:Ljava/lang/String;

    if-eqz p1, :cond_0

    invoke-virtual {p0, p1}, Lcom/reandroid/archive/block/CommonHeader;->setFileName(Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method readComment(Ljava/io/InputStream;)I
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 p0, 0x0

    return p0
.end method

.method readNext(Ljava/io/InputStream;)I
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-direct {p0, p1}, Lcom/reandroid/archive/block/CommonHeader;->readFileName(Ljava/io/InputStream;)I

    move-result v0

    invoke-direct {p0, p1}, Lcom/reandroid/archive/block/CommonHeader;->readExtra(Ljava/io/InputStream;)I

    move-result v1

    add-int/2addr v0, v1

    invoke-virtual {p0, p1}, Lcom/reandroid/archive/block/CommonHeader;->readComment(Ljava/io/InputStream;)I

    move-result p1

    add-int/2addr v0, p1

    const/4 p1, 0x0

    iput-object p1, p0, Lcom/reandroid/archive/block/CommonHeader;->mFileName:Ljava/lang/String;

    return v0
.end method

.method public setCompressedSize(J)V
    .locals 1

    invoke-virtual {p0}, Lcom/reandroid/archive/block/CommonHeader;->getOffsetCompressedSize()I

    move-result v0

    invoke-virtual {p0, v0, p1, p2}, Lcom/reandroid/archive/block/CommonHeader;->putInteger(IJ)V

    return-void
.end method

.method public setCrc(J)V
    .locals 1

    iget v0, p0, Lcom/reandroid/archive/block/CommonHeader;->offsetGeneralPurpose:I

    add-int/lit8 v0, v0, 0x8

    invoke-virtual {p0, v0, p1, p2}, Lcom/reandroid/archive/block/CommonHeader;->putInteger(IJ)V

    return-void
.end method

.method public setDataSize(J)V
    .locals 2

    invoke-virtual {p0}, Lcom/reandroid/archive/block/CommonHeader;->getMethod()I

    move-result v0

    sget v1, Lcom/reandroid/archive/Archive;->STORED:I

    if-ne v0, v1, :cond_0

    invoke-virtual {p0, p1, p2}, Lcom/reandroid/archive/block/CommonHeader;->setSize(J)V

    :cond_0
    invoke-virtual {p0, p1, p2}, Lcom/reandroid/archive/block/CommonHeader;->setCompressedSize(J)V

    return-void
.end method

.method public setDate(J)V
    .locals 0

    invoke-static {p1, p2}, Lcom/reandroid/archive/Archive;->javaToDosTime(J)J

    move-result-wide p1

    invoke-virtual {p0, p1, p2}, Lcom/reandroid/archive/block/CommonHeader;->setDosTime(J)V

    return-void
.end method

.method public setDate(Ljava/util/Date;)V
    .locals 2

    invoke-static {p1}, Lcom/reandroid/archive/Archive;->javaToDosTime(Ljava/util/Date;)J

    move-result-wide v0

    invoke-virtual {p0, v0, v1}, Lcom/reandroid/archive/block/CommonHeader;->setDosTime(J)V

    return-void
.end method

.method public setDosTime(J)V
    .locals 2

    const-wide/16 v0, -0x1

    cmp-long v0, p1, v0

    if-eqz v0, :cond_0

    iget v0, p0, Lcom/reandroid/archive/block/CommonHeader;->offsetGeneralPurpose:I

    add-int/lit8 v0, v0, 0x4

    invoke-virtual {p0, v0, p1, p2}, Lcom/reandroid/archive/block/CommonHeader;->putInteger(IJ)V

    :cond_0
    return-void
.end method

.method public setExtra([B)V
    .locals 3

    const/4 v0, 0x0

    if-nez p1, :cond_0

    new-array p1, v0, [B

    :cond_0
    array-length v1, p1

    invoke-virtual {p0, v1}, Lcom/reandroid/archive/block/CommonHeader;->setExtraLength(I)V

    if-nez v1, :cond_1

    return-void

    :cond_1
    invoke-direct {p0}, Lcom/reandroid/archive/block/CommonHeader;->getOffsetExtra()I

    move-result v2

    invoke-virtual {p0, p1, v0, v2, v1}, Lcom/reandroid/archive/block/CommonHeader;->putBytes([BIII)V

    return-void
.end method

.method public setExtraLength(I)V
    .locals 2

    iget v0, p0, Lcom/reandroid/archive/block/CommonHeader;->offsetFileName:I

    invoke-virtual {p0}, Lcom/reandroid/archive/block/CommonHeader;->getFileNameLength()I

    move-result v1

    add-int/2addr v0, v1

    add-int/2addr v0, p1

    invoke-virtual {p0}, Lcom/reandroid/archive/block/CommonHeader;->getCommentLength()I

    move-result v1

    add-int/2addr v0, v1

    const/4 v1, 0x0

    invoke-super {p0, v0, v1}, Lcom/reandroid/archive/block/ZipHeader;->setBytesLength(IZ)V

    iget v0, p0, Lcom/reandroid/archive/block/CommonHeader;->offsetGeneralPurpose:I

    add-int/lit8 v0, v0, 0x16

    invoke-virtual {p0, v0, p1}, Lcom/reandroid/archive/block/CommonHeader;->putShort(II)V

    return-void
.end method

.method public setFileName(Ljava/lang/String;)V
    .locals 5

    if-nez p1, :cond_0

    const-string p1, ""

    :cond_0
    sget-object v0, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p1, v0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v0

    invoke-virtual {p0}, Lcom/reandroid/archive/block/CommonHeader;->getGeneralPurposeFlag()Lcom/reandroid/archive/block/CommonHeader$GeneralPurposeFlag;

    move-result-object v1

    const/4 v2, 0x1

    const/4 v3, 0x0

    invoke-static {v1, v2, v3}, Lcom/reandroid/archive/block/CommonHeader$GeneralPurposeFlag;->access$000(Lcom/reandroid/archive/block/CommonHeader$GeneralPurposeFlag;ZZ)V

    array-length v1, v0

    invoke-direct {p0, v1}, Lcom/reandroid/archive/block/CommonHeader;->setFileNameLength(I)V

    if-nez v1, :cond_1

    iput-object p1, p0, Lcom/reandroid/archive/block/CommonHeader;->mFileName:Ljava/lang/String;

    return-void

    :cond_1
    invoke-virtual {p0}, Lcom/reandroid/archive/block/CommonHeader;->getBytesInternal()[B

    move-result-object v2

    iget v4, p0, Lcom/reandroid/archive/block/CommonHeader;->offsetFileName:I

    invoke-static {v0, v3, v2, v4, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iput-object p1, p0, Lcom/reandroid/archive/block/CommonHeader;->mFileName:Ljava/lang/String;

    return-void
.end method

.method public setFileOffset(J)V
    .locals 0

    iput-wide p1, p0, Lcom/reandroid/archive/block/CommonHeader;->mFileOffset:J

    return-void
.end method

.method public setHasDataDescriptor(Z)V
    .locals 0

    invoke-virtual {p0}, Lcom/reandroid/archive/block/CommonHeader;->getGeneralPurposeFlag()Lcom/reandroid/archive/block/CommonHeader$GeneralPurposeFlag;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/archive/block/CommonHeader$GeneralPurposeFlag;->setHasDataDescriptor(Z)V

    return-void
.end method

.method public setMethod(I)V
    .locals 1

    iget v0, p0, Lcom/reandroid/archive/block/CommonHeader;->offsetGeneralPurpose:I

    add-int/lit8 v0, v0, 0x2

    invoke-virtual {p0, v0, p1}, Lcom/reandroid/archive/block/CommonHeader;->putShort(II)V

    return-void
.end method

.method public setPlatform(I)V
    .locals 1

    invoke-virtual {p0}, Lcom/reandroid/archive/block/CommonHeader;->getBytesInternal()[B

    move-result-object p0

    const/4 v0, 0x5

    int-to-byte p1, p1

    aput-byte p1, p0, v0

    return-void
.end method

.method public setSize(J)V
    .locals 1

    invoke-virtual {p0}, Lcom/reandroid/archive/block/CommonHeader;->getOffsetSize()I

    move-result v0

    invoke-virtual {p0, v0, p1, p2}, Lcom/reandroid/archive/block/CommonHeader;->putInteger(IJ)V

    return-void
.end method

.method public setVersionExtract(I)V
    .locals 0

    return-void
.end method

.method public setVersionMadeBy(I)V
    .locals 1

    const/4 v0, 0x4

    invoke-virtual {p0, v0, p1}, Lcom/reandroid/archive/block/CommonHeader;->putShort(II)V

    return-void
.end method

.method public setZip64CompressedSize(J)V
    .locals 1

    invoke-virtual {p0}, Lcom/reandroid/archive/block/CommonHeader;->getOffsetZip64CompressedSize()I

    move-result v0

    invoke-virtual {p0, v0, p1, p2}, Lcom/reandroid/archive/block/CommonHeader;->putLong(IJ)V

    return-void
.end method

.method setZip64FieldHeader(I)V
    .locals 1

    invoke-direct {p0}, Lcom/reandroid/archive/block/CommonHeader;->getOffsetZip64FieldHeader()I

    move-result v0

    invoke-virtual {p0, v0, p1}, Lcom/reandroid/archive/block/CommonHeader;->putShort(II)V

    return-void
.end method

.method setZip64FieldLength(I)V
    .locals 1

    invoke-virtual {p0}, Lcom/reandroid/archive/block/CommonHeader;->getOffsetZip64FieldLength()I

    move-result v0

    invoke-virtual {p0, v0, p1}, Lcom/reandroid/archive/block/CommonHeader;->putShort(II)V

    return-void
.end method

.method setZip64Size(J)V
    .locals 1

    invoke-direct {p0}, Lcom/reandroid/archive/block/CommonHeader;->getOffsetZip64Size()I

    move-result v0

    invoke-virtual {p0, v0, p1, p2}, Lcom/reandroid/archive/block/CommonHeader;->putLong(IJ)V

    return-void
.end method

.method public setZipAlign(I)V
    .locals 1

    invoke-virtual {p0}, Lcom/reandroid/archive/block/CommonHeader;->isZip64()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/reandroid/archive/block/CommonHeader;->getZip64BytesLength()I

    move-result v0

    add-int/2addr p1, v0

    :cond_0
    invoke-virtual {p0, p1}, Lcom/reandroid/archive/block/CommonHeader;->setExtraLength(I)V

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 5

    invoke-virtual {p0}, Lcom/reandroid/archive/block/CommonHeader;->countBytes()I

    move-result v0

    invoke-virtual {p0}, Lcom/reandroid/archive/block/CommonHeader;->getMinByteLength()I

    move-result v1

    if-ge v0, v1, :cond_0

    const-string p0, "Invalid"

    return-object p0

    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "["

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/reandroid/archive/block/CommonHeader;->getFileOffset()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "] "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lcom/reandroid/archive/block/CommonHeader;->getFileName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v2

    if-lez v2, :cond_1

    const-string v2, "name="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_1
    const-string v1, "SIG="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p0}, Lcom/reandroid/archive/block/CommonHeader;->getSignature()Lcom/reandroid/archive/ZipSignature;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", versionMadeBy="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p0}, Lcom/reandroid/archive/block/CommonHeader;->getVersionMadeBy()I

    move-result v2

    int-to-short v2, v2

    invoke-static {v2}, Lcom/reandroid/utils/HexUtil;->toHex4(S)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", platform="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p0}, Lcom/reandroid/archive/block/CommonHeader;->getPlatform()I

    move-result v2

    int-to-byte v2, v2

    invoke-static {v2}, Lcom/reandroid/utils/HexUtil;->toHex2(B)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", GP={"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p0}, Lcom/reandroid/archive/block/CommonHeader;->getGeneralPurposeFlag()Lcom/reandroid/archive/block/CommonHeader$GeneralPurposeFlag;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "}, method="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lcom/reandroid/archive/block/CommonHeader;->getMethod()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", date="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p0}, Lcom/reandroid/archive/block/CommonHeader;->getDosTime()J

    move-result-wide v2

    const/4 v4, 0x1

    invoke-static {v2, v3, v4}, Lcom/reandroid/utils/HexUtil;->toHex(JI)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", crc="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p0}, Lcom/reandroid/archive/block/CommonHeader;->getCrc()J

    move-result-wide v2

    invoke-static {v2, v3}, Lcom/reandroid/utils/HexUtil;->toHex8(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", cSize="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p0}, Lcom/reandroid/archive/block/CommonHeader;->getCompressedSize()J

    move-result-wide v2

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ", size="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p0}, Lcom/reandroid/archive/block/CommonHeader;->getSize()J

    move-result-wide v2

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ", fileNameLength="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p0}, Lcom/reandroid/archive/block/CommonHeader;->getFileNameLength()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", extraLength="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p0}, Lcom/reandroid/archive/block/CommonHeader;->getExtraLength()I

    move-result p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
