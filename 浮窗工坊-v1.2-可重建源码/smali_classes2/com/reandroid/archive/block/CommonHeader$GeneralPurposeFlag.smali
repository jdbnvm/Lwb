.class public Lcom/reandroid/archive/block/CommonHeader$GeneralPurposeFlag;
.super Ljava/lang/Object;
.source "CommonHeader.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/reandroid/archive/block/CommonHeader;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "GeneralPurposeFlag"
.end annotation


# instance fields
.field private final localFileHeader:Lcom/reandroid/archive/block/CommonHeader;

.field private final offset:I


# direct methods
.method public constructor <init>(Lcom/reandroid/archive/block/CommonHeader;I)V
    .locals 0

    .line 390
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 391
    iput-object p1, p0, Lcom/reandroid/archive/block/CommonHeader$GeneralPurposeFlag;->localFileHeader:Lcom/reandroid/archive/block/CommonHeader;

    .line 392
    iput p2, p0, Lcom/reandroid/archive/block/CommonHeader$GeneralPurposeFlag;->offset:I

    return-void
.end method

.method static synthetic access$000(Lcom/reandroid/archive/block/CommonHeader$GeneralPurposeFlag;ZZ)V
    .locals 0

    .line 387
    invoke-direct {p0, p1, p2}, Lcom/reandroid/archive/block/CommonHeader$GeneralPurposeFlag;->setUtf8(ZZ)V

    return-void
.end method

.method private setUtf8(ZZ)V
    .locals 4

    .line 420
    invoke-virtual {p0}, Lcom/reandroid/archive/block/CommonHeader$GeneralPurposeFlag;->getUtf8()Z

    move-result v0

    if-eq v0, p1, :cond_0

    .line 424
    iget-object v1, p0, Lcom/reandroid/archive/block/CommonHeader$GeneralPurposeFlag;->localFileHeader:Lcom/reandroid/archive/block/CommonHeader;

    iget v2, p0, Lcom/reandroid/archive/block/CommonHeader$GeneralPurposeFlag;->offset:I

    add-int/lit8 v2, v2, 0x1

    const/4 v3, 0x3

    invoke-virtual {v1, v2, v3, p1}, Lcom/reandroid/archive/block/CommonHeader;->putBit(IIZ)V

    if-eqz p2, :cond_0

    .line 426
    iget-object p0, p0, Lcom/reandroid/archive/block/CommonHeader$GeneralPurposeFlag;->localFileHeader:Lcom/reandroid/archive/block/CommonHeader;

    invoke-virtual {p0, v0}, Lcom/reandroid/archive/block/CommonHeader;->onUtf8Changed(Z)V

    :cond_0
    return-void
.end method


# virtual methods
.method public getEncryption()Z
    .locals 2

    .line 396
    iget-object v0, p0, Lcom/reandroid/archive/block/CommonHeader$GeneralPurposeFlag;->localFileHeader:Lcom/reandroid/archive/block/CommonHeader;

    iget p0, p0, Lcom/reandroid/archive/block/CommonHeader$GeneralPurposeFlag;->offset:I

    const/4 v1, 0x0

    invoke-virtual {v0, p0, v1}, Lcom/reandroid/archive/block/CommonHeader;->getBit(II)Z

    move-result p0

    return p0
.end method

.method public getStrongEncryption()Z
    .locals 2

    .line 408
    iget-object v0, p0, Lcom/reandroid/archive/block/CommonHeader$GeneralPurposeFlag;->localFileHeader:Lcom/reandroid/archive/block/CommonHeader;

    iget p0, p0, Lcom/reandroid/archive/block/CommonHeader$GeneralPurposeFlag;->offset:I

    const/4 v1, 0x6

    invoke-virtual {v0, p0, v1}, Lcom/reandroid/archive/block/CommonHeader;->getBit(II)Z

    move-result p0

    return p0
.end method

.method public getUtf8()Z
    .locals 2

    .line 414
    iget-object v0, p0, Lcom/reandroid/archive/block/CommonHeader$GeneralPurposeFlag;->localFileHeader:Lcom/reandroid/archive/block/CommonHeader;

    iget p0, p0, Lcom/reandroid/archive/block/CommonHeader$GeneralPurposeFlag;->offset:I

    add-int/lit8 p0, p0, 0x1

    const/4 v1, 0x3

    invoke-virtual {v0, p0, v1}, Lcom/reandroid/archive/block/CommonHeader;->getBit(II)Z

    move-result p0

    return p0
.end method

.method public getValue()I
    .locals 1

    .line 431
    iget-object v0, p0, Lcom/reandroid/archive/block/CommonHeader$GeneralPurposeFlag;->localFileHeader:Lcom/reandroid/archive/block/CommonHeader;

    iget p0, p0, Lcom/reandroid/archive/block/CommonHeader$GeneralPurposeFlag;->offset:I

    invoke-virtual {v0, p0}, Lcom/reandroid/archive/block/CommonHeader;->getShortUnsigned(I)I

    move-result p0

    return p0
.end method

.method public hasDataDescriptor()Z
    .locals 2

    .line 402
    iget-object v0, p0, Lcom/reandroid/archive/block/CommonHeader$GeneralPurposeFlag;->localFileHeader:Lcom/reandroid/archive/block/CommonHeader;

    iget p0, p0, Lcom/reandroid/archive/block/CommonHeader$GeneralPurposeFlag;->offset:I

    const/4 v1, 0x3

    invoke-virtual {v0, p0, v1}, Lcom/reandroid/archive/block/CommonHeader;->getBit(II)Z

    move-result p0

    return p0
.end method

.method public initDefault()V
    .locals 1

    const/4 v0, 0x0

    .line 444
    invoke-direct {p0, v0, v0}, Lcom/reandroid/archive/block/CommonHeader$GeneralPurposeFlag;->setUtf8(ZZ)V

    return-void
.end method

.method public setEncryption(Z)V
    .locals 2

    .line 399
    iget-object v0, p0, Lcom/reandroid/archive/block/CommonHeader$GeneralPurposeFlag;->localFileHeader:Lcom/reandroid/archive/block/CommonHeader;

    iget p0, p0, Lcom/reandroid/archive/block/CommonHeader$GeneralPurposeFlag;->offset:I

    const/4 v1, 0x0

    invoke-virtual {v0, p0, v1, p1}, Lcom/reandroid/archive/block/CommonHeader;->putBit(IIZ)V

    return-void
.end method

.method public setHasDataDescriptor(Z)V
    .locals 2

    .line 405
    iget-object v0, p0, Lcom/reandroid/archive/block/CommonHeader$GeneralPurposeFlag;->localFileHeader:Lcom/reandroid/archive/block/CommonHeader;

    iget p0, p0, Lcom/reandroid/archive/block/CommonHeader$GeneralPurposeFlag;->offset:I

    const/4 v1, 0x3

    invoke-virtual {v0, p0, v1, p1}, Lcom/reandroid/archive/block/CommonHeader;->putBit(IIZ)V

    return-void
.end method

.method public setStrongEncryption(Z)V
    .locals 2

    .line 411
    iget-object v0, p0, Lcom/reandroid/archive/block/CommonHeader$GeneralPurposeFlag;->localFileHeader:Lcom/reandroid/archive/block/CommonHeader;

    iget p0, p0, Lcom/reandroid/archive/block/CommonHeader$GeneralPurposeFlag;->offset:I

    const/4 v1, 0x6

    invoke-virtual {v0, p0, v1, p1}, Lcom/reandroid/archive/block/CommonHeader;->putBit(IIZ)V

    return-void
.end method

.method public setUtf8(Z)V
    .locals 1

    const/4 v0, 0x1

    .line 417
    invoke-direct {p0, p1, v0}, Lcom/reandroid/archive/block/CommonHeader$GeneralPurposeFlag;->setUtf8(ZZ)V

    return-void
.end method

.method public setValue(I)V
    .locals 3

    .line 434
    invoke-virtual {p0}, Lcom/reandroid/archive/block/CommonHeader$GeneralPurposeFlag;->getValue()I

    move-result v0

    if-eq p1, v0, :cond_0

    .line 437
    invoke-virtual {p0}, Lcom/reandroid/archive/block/CommonHeader$GeneralPurposeFlag;->getUtf8()Z

    move-result v0

    .line 438
    iget-object v1, p0, Lcom/reandroid/archive/block/CommonHeader$GeneralPurposeFlag;->localFileHeader:Lcom/reandroid/archive/block/CommonHeader;

    iget v2, p0, Lcom/reandroid/archive/block/CommonHeader$GeneralPurposeFlag;->offset:I

    invoke-virtual {v1, v2, p1}, Lcom/reandroid/archive/block/CommonHeader;->putShort(II)V

    .line 439
    invoke-virtual {p0}, Lcom/reandroid/archive/block/CommonHeader$GeneralPurposeFlag;->getUtf8()Z

    move-result p1

    if-eq v0, p1, :cond_0

    .line 440
    iget-object p0, p0, Lcom/reandroid/archive/block/CommonHeader$GeneralPurposeFlag;->localFileHeader:Lcom/reandroid/archive/block/CommonHeader;

    invoke-virtual {p0, v0}, Lcom/reandroid/archive/block/CommonHeader;->onUtf8Changed(Z)V

    :cond_0
    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 449
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Enc="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/reandroid/archive/block/CommonHeader$GeneralPurposeFlag;->getEncryption()Z

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", Descriptor="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 450
    invoke-virtual {p0}, Lcom/reandroid/archive/block/CommonHeader$GeneralPurposeFlag;->hasDataDescriptor()Z

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", StrongEnc="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 451
    invoke-virtual {p0}, Lcom/reandroid/archive/block/CommonHeader$GeneralPurposeFlag;->getStrongEncryption()Z

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", UTF8="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 452
    invoke-virtual {p0}, Lcom/reandroid/archive/block/CommonHeader$GeneralPurposeFlag;->getUtf8()Z

    move-result p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
