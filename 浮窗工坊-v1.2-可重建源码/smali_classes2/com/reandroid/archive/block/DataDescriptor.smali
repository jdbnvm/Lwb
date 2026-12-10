.class public Lcom/reandroid/archive/block/DataDescriptor;
.super Lcom/reandroid/archive/block/ZipHeader;
.source "DataDescriptor.java"


# static fields
.field public static final MIN_LENGTH:I = 0x10

.field private static final OFFSET_compressed_size:I = 0x8

.field private static final OFFSET_crc:I = 0x4

.field private static final OFFSET_size:I = 0xc


# direct methods
.method public constructor <init>()V
    .locals 2

    const/16 v0, 0x10

    .line 23
    sget-object v1, Lcom/reandroid/archive/ZipSignature;->DATA_DESCRIPTOR:Lcom/reandroid/archive/ZipSignature;

    invoke-direct {p0, v0, v1}, Lcom/reandroid/archive/block/ZipHeader;-><init>(ILcom/reandroid/archive/ZipSignature;)V

    return-void
.end method

.method public static fromLocalFile(Lcom/reandroid/archive/block/LocalFileHeader;)Lcom/reandroid/archive/block/DataDescriptor;
    .locals 3

    .line 64
    new-instance v0, Lcom/reandroid/archive/block/DataDescriptor;

    invoke-direct {v0}, Lcom/reandroid/archive/block/DataDescriptor;-><init>()V

    .line 65
    sget-object v1, Lcom/reandroid/archive/ZipSignature;->DATA_DESCRIPTOR:Lcom/reandroid/archive/ZipSignature;

    invoke-virtual {v0, v1}, Lcom/reandroid/archive/block/DataDescriptor;->setSignature(Lcom/reandroid/archive/ZipSignature;)V

    .line 66
    invoke-virtual {p0}, Lcom/reandroid/archive/block/LocalFileHeader;->getSize()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Lcom/reandroid/archive/block/DataDescriptor;->setSize(J)V

    .line 67
    invoke-virtual {p0}, Lcom/reandroid/archive/block/LocalFileHeader;->getCompressedSize()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Lcom/reandroid/archive/block/DataDescriptor;->setCompressedSize(J)V

    .line 68
    invoke-virtual {p0}, Lcom/reandroid/archive/block/LocalFileHeader;->getCrc()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Lcom/reandroid/archive/block/DataDescriptor;->setCrc(J)V

    return-object v0
.end method


# virtual methods
.method public copy()Lcom/reandroid/archive/block/DataDescriptor;
    .locals 3

    .line 27
    new-instance v0, Lcom/reandroid/archive/block/DataDescriptor;

    invoke-direct {v0}, Lcom/reandroid/archive/block/DataDescriptor;-><init>()V

    .line 28
    sget-object v1, Lcom/reandroid/archive/ZipSignature;->DATA_DESCRIPTOR:Lcom/reandroid/archive/ZipSignature;

    invoke-virtual {v0, v1}, Lcom/reandroid/archive/block/DataDescriptor;->setSignature(Lcom/reandroid/archive/ZipSignature;)V

    .line 29
    invoke-virtual {p0}, Lcom/reandroid/archive/block/DataDescriptor;->getCrc()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Lcom/reandroid/archive/block/DataDescriptor;->setCrc(J)V

    .line 30
    invoke-virtual {p0}, Lcom/reandroid/archive/block/DataDescriptor;->getCompressedSize()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Lcom/reandroid/archive/block/DataDescriptor;->setCompressedSize(J)V

    .line 31
    invoke-virtual {p0}, Lcom/reandroid/archive/block/DataDescriptor;->getSize()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Lcom/reandroid/archive/block/DataDescriptor;->setSize(J)V

    return-object v0
.end method

.method public getCompressedSize()J
    .locals 2

    const/16 v0, 0x8

    .line 42
    invoke-virtual {p0, v0}, Lcom/reandroid/archive/block/DataDescriptor;->getIntegerUnsigned(I)J

    move-result-wide v0

    return-wide v0
.end method

.method public getCrc()J
    .locals 2

    const/4 v0, 0x4

    .line 36
    invoke-virtual {p0, v0}, Lcom/reandroid/archive/block/DataDescriptor;->getIntegerUnsigned(I)J

    move-result-wide v0

    return-wide v0
.end method

.method public getSize()J
    .locals 2

    const/16 v0, 0xc

    .line 48
    invoke-virtual {p0, v0}, Lcom/reandroid/archive/block/DataDescriptor;->getIntegerUnsigned(I)J

    move-result-wide v0

    return-wide v0
.end method

.method public setCompressedSize(J)V
    .locals 1

    const/16 v0, 0x8

    .line 45
    invoke-virtual {p0, v0, p1, p2}, Lcom/reandroid/archive/block/DataDescriptor;->putInteger(IJ)V

    return-void
.end method

.method public setCrc(J)V
    .locals 1

    const/4 v0, 0x4

    .line 39
    invoke-virtual {p0, v0, p1, p2}, Lcom/reandroid/archive/block/DataDescriptor;->putInteger(IJ)V

    return-void
.end method

.method public setSize(J)V
    .locals 1

    const/16 v0, 0xc

    .line 51
    invoke-virtual {p0, v0, p1, p2}, Lcom/reandroid/archive/block/DataDescriptor;->putInteger(IJ)V

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 4

    .line 56
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 57
    invoke-virtual {p0}, Lcom/reandroid/archive/block/DataDescriptor;->getSignature()Lcom/reandroid/archive/ZipSignature;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 58
    const-string v1, ", crc="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p0}, Lcom/reandroid/archive/block/DataDescriptor;->getCrc()J

    move-result-wide v2

    invoke-static {v2, v3}, Lcom/reandroid/utils/HexUtil;->toHex8(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 59
    const-string v1, ", compressed="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p0}, Lcom/reandroid/archive/block/DataDescriptor;->getCompressedSize()J

    move-result-wide v2

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 60
    const-string v1, ", size="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p0}, Lcom/reandroid/archive/block/DataDescriptor;->getSize()J

    move-result-wide v2

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 61
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
