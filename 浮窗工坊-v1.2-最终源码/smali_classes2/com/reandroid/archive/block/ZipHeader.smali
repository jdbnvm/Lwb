.class public Lcom/reandroid/archive/block/ZipHeader;
.super Lcom/reandroid/archive/block/ZipBlock;
.source "ZipHeader.java"


# static fields
.field private static final OFFSET_signature:I


# instance fields
.field private final expectedSignature:Lcom/reandroid/archive/ZipSignature;

.field private final minByteLength:I


# direct methods
.method public constructor <init>(ILcom/reandroid/archive/ZipSignature;)V
    .locals 0

    .line 27
    invoke-direct {p0, p1}, Lcom/reandroid/archive/block/ZipBlock;-><init>(I)V

    .line 28
    iput p1, p0, Lcom/reandroid/archive/block/ZipHeader;->minByteLength:I

    .line 29
    iput-object p2, p0, Lcom/reandroid/archive/block/ZipHeader;->expectedSignature:Lcom/reandroid/archive/ZipSignature;

    return-void
.end method

.method public static isZip64Length(J)Z
    .locals 2

    const-wide/16 v0, -0x1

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

.method private readBasic(Ljava/io/InputStream;)I
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 42
    invoke-virtual {p0}, Lcom/reandroid/archive/block/ZipHeader;->getMinByteLength()I

    move-result v0

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lcom/reandroid/archive/block/ZipHeader;->setBytesLength(IZ)V

    .line 43
    invoke-virtual {p0}, Lcom/reandroid/archive/block/ZipHeader;->getBytesInternal()[B

    move-result-object v0

    .line 44
    array-length v2, v0

    .line 45
    invoke-virtual {p1, v0, v1, v2}, Ljava/io/InputStream;->read([BII)I

    move-result p1

    if-eq p1, v2, :cond_0

    .line 47
    invoke-virtual {p0, p1, v1}, Lcom/reandroid/archive/block/ZipHeader;->setBytesLength(IZ)V

    .line 48
    invoke-virtual {p0}, Lcom/reandroid/archive/block/ZipHeader;->getSignature()Lcom/reandroid/archive/ZipSignature;

    move-result-object v0

    iget-object v2, p0, Lcom/reandroid/archive/block/ZipHeader;->expectedSignature:Lcom/reandroid/archive/ZipSignature;

    if-ne v0, v2, :cond_0

    .line 49
    invoke-virtual {p0, v1}, Lcom/reandroid/archive/block/ZipHeader;->setSignature(I)V

    :cond_0
    return p1
.end method


# virtual methods
.method getExpectedSignature()Lcom/reandroid/archive/ZipSignature;
    .locals 0

    .line 62
    iget-object p0, p0, Lcom/reandroid/archive/block/ZipHeader;->expectedSignature:Lcom/reandroid/archive/ZipSignature;

    return-object p0
.end method

.method getMinByteLength()I
    .locals 0

    .line 65
    iget p0, p0, Lcom/reandroid/archive/block/ZipHeader;->minByteLength:I

    return p0
.end method

.method public getSignature()Lcom/reandroid/archive/ZipSignature;
    .locals 0

    .line 69
    invoke-virtual {p0}, Lcom/reandroid/archive/block/ZipHeader;->getSignatureValue()I

    move-result p0

    invoke-static {p0}, Lcom/reandroid/archive/ZipSignature;->valueOf(I)Lcom/reandroid/archive/ZipSignature;

    move-result-object p0

    return-object p0
.end method

.method public getSignatureValue()I
    .locals 3

    .line 72
    invoke-virtual {p0}, Lcom/reandroid/archive/block/ZipHeader;->countBytes()I

    move-result v0

    const/4 v1, 0x4

    const/4 v2, 0x0

    if-ge v0, v1, :cond_0

    return v2

    .line 75
    :cond_0
    invoke-virtual {p0, v2}, Lcom/reandroid/archive/block/ZipHeader;->getInteger(I)I

    move-result p0

    return p0
.end method

.method public isValidSignature()Z
    .locals 1

    .line 59
    invoke-virtual {p0}, Lcom/reandroid/archive/block/ZipHeader;->getSignature()Lcom/reandroid/archive/ZipSignature;

    move-result-object v0

    invoke-virtual {p0}, Lcom/reandroid/archive/block/ZipHeader;->getExpectedSignature()Lcom/reandroid/archive/ZipSignature;

    move-result-object p0

    if-ne v0, p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public readBytes(Ljava/io/InputStream;)I
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 33
    invoke-direct {p0, p1}, Lcom/reandroid/archive/block/ZipHeader;->readBasic(Ljava/io/InputStream;)I

    move-result v0

    .line 34
    invoke-virtual {p0}, Lcom/reandroid/archive/block/ZipHeader;->getSignature()Lcom/reandroid/archive/ZipSignature;

    move-result-object v1

    .line 35
    invoke-virtual {p0}, Lcom/reandroid/archive/block/ZipHeader;->getExpectedSignature()Lcom/reandroid/archive/ZipSignature;

    move-result-object v2

    if-eq v1, v2, :cond_0

    return v0

    .line 38
    :cond_0
    invoke-virtual {p0, p1}, Lcom/reandroid/archive/block/ZipHeader;->readNext(Ljava/io/InputStream;)I

    move-result p0

    add-int/2addr v0, p0

    return v0
.end method

.method readNext(Ljava/io/InputStream;)I
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 p0, 0x0

    return p0
.end method

.method public setSignature(I)V
    .locals 2

    .line 78
    invoke-virtual {p0}, Lcom/reandroid/archive/block/ZipHeader;->countBytes()I

    move-result v0

    const/4 v1, 0x4

    if-ge v0, v1, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x0

    .line 81
    invoke-virtual {p0, v0, p1}, Lcom/reandroid/archive/block/ZipHeader;->putInteger(II)V

    return-void
.end method

.method public setSignature(Lcom/reandroid/archive/ZipSignature;)V
    .locals 0

    if-nez p1, :cond_0

    const/4 p1, 0x0

    goto :goto_0

    .line 84
    :cond_0
    invoke-virtual {p1}, Lcom/reandroid/archive/ZipSignature;->getValue()I

    move-result p1

    :goto_0
    invoke-virtual {p0, p1}, Lcom/reandroid/archive/block/ZipHeader;->setSignature(I)V

    return-void
.end method
