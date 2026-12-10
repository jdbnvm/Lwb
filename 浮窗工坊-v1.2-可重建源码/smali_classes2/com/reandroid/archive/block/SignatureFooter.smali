.class public Lcom/reandroid/archive/block/SignatureFooter;
.super Lcom/reandroid/archive/block/ZipBlock;
.source "SignatureFooter.java"


# static fields
.field private static final APK_SIG_BLOCK_MAGIC:[B

.field public static final MIN_SIZE:I = 0x18

.field private static final OFFSET_magic:I = 0x8

.field private static final OFFSET_size:I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const/16 v0, 0x10

    .line 72
    new-array v0, v0, [B

    fill-array-data v0, :array_0

    sput-object v0, Lcom/reandroid/archive/block/SignatureFooter;->APK_SIG_BLOCK_MAGIC:[B

    return-void

    :array_0
    .array-data 1
        0x41t
        0x50t
        0x4bt
        0x20t
        0x53t
        0x69t
        0x67t
        0x20t
        0x42t
        0x6ct
        0x6ft
        0x63t
        0x6bt
        0x20t
        0x34t
        0x32t
    .end array-data
.end method

.method public constructor <init>()V
    .locals 1

    const/16 v0, 0x18

    .line 25
    invoke-direct {p0, v0}, Lcom/reandroid/archive/block/ZipBlock;-><init>(I)V

    .line 26
    sget-object v0, Lcom/reandroid/archive/block/SignatureFooter;->APK_SIG_BLOCK_MAGIC:[B

    invoke-virtual {p0, v0}, Lcom/reandroid/archive/block/SignatureFooter;->setMagic([B)V

    return-void
.end method


# virtual methods
.method public getMagic()[B
    .locals 3

    .line 45
    sget-object v0, Lcom/reandroid/archive/block/SignatureFooter;->APK_SIG_BLOCK_MAGIC:[B

    array-length v0, v0

    const/4 v1, 0x0

    const/16 v2, 0x8

    invoke-virtual {p0, v2, v0, v1}, Lcom/reandroid/archive/block/SignatureFooter;->getBytes(IIZ)[B

    move-result-object p0

    return-object p0
.end method

.method public getSignatureSize()J
    .locals 2

    const/4 v0, 0x0

    .line 35
    invoke-virtual {p0, v0}, Lcom/reandroid/archive/block/SignatureFooter;->getLong(I)J

    move-result-wide v0

    return-wide v0
.end method

.method public isValid()Z
    .locals 4

    .line 56
    invoke-virtual {p0}, Lcom/reandroid/archive/block/SignatureFooter;->getSignatureSize()J

    move-result-wide v0

    const-wide/16 v2, 0x18

    cmp-long v0, v0, v2

    if-lez v0, :cond_0

    sget-object v0, Lcom/reandroid/archive/block/SignatureFooter;->APK_SIG_BLOCK_MAGIC:[B

    .line 57
    invoke-virtual {p0}, Lcom/reandroid/archive/block/SignatureFooter;->getMagic()[B

    move-result-object p0

    invoke-static {v0, p0}, Lcom/reandroid/arsc/item/ByteArray;->equals([B[B)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public readBytes(Ljava/io/InputStream;)I
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/16 v0, 0x18

    const/4 v1, 0x0

    .line 30
    invoke-virtual {p0, v0, v1}, Lcom/reandroid/archive/block/SignatureFooter;->setBytesLength(IZ)V

    .line 31
    invoke-virtual {p0}, Lcom/reandroid/archive/block/SignatureFooter;->getBytesInternal()[B

    move-result-object p0

    .line 32
    array-length v0, p0

    invoke-virtual {p1, p0, v1, v0}, Ljava/io/InputStream;->read([BII)I

    move-result p0

    return p0
.end method

.method public setMagic([B)V
    .locals 3

    const/4 v0, 0x0

    if-nez p1, :cond_0

    .line 49
    new-array p1, v0, [B

    .line 51
    :cond_0
    array-length v1, p1

    const/16 v2, 0x8

    add-int/2addr v1, v2

    .line 52
    invoke-virtual {p0, v1, v0}, Lcom/reandroid/archive/block/SignatureFooter;->setBytesLength(IZ)V

    .line 53
    array-length v1, p1

    invoke-virtual {p0, p1, v0, v2, v1}, Lcom/reandroid/archive/block/SignatureFooter;->putBytes([BIII)V

    return-void
.end method

.method public setSignatureSize(J)V
    .locals 3

    .line 39
    invoke-virtual {p0}, Lcom/reandroid/archive/block/SignatureFooter;->countBytes()I

    move-result v0

    const/4 v1, 0x0

    const/16 v2, 0x18

    if-ge v0, v2, :cond_0

    .line 40
    invoke-virtual {p0, v2, v1}, Lcom/reandroid/archive/block/SignatureFooter;->setBytesLength(IZ)V

    .line 42
    :cond_0
    invoke-virtual {p0, v1, p1, p2}, Lcom/reandroid/archive/block/SignatureFooter;->putLong(IJ)V

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 3

    .line 64
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lcom/reandroid/archive/block/SignatureFooter;->getSignatureSize()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " ["

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    new-instance v1, Ljava/lang/String;

    invoke-virtual {p0}, Lcom/reandroid/archive/block/SignatureFooter;->getMagic()[B

    move-result-object p0

    invoke-direct {v1, p0}, Ljava/lang/String;-><init>([B)V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, "]"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public updateMagic()V
    .locals 1

    .line 60
    sget-object v0, Lcom/reandroid/archive/block/SignatureFooter;->APK_SIG_BLOCK_MAGIC:[B

    invoke-virtual {p0, v0}, Lcom/reandroid/archive/block/SignatureFooter;->setMagic([B)V

    return-void
.end method
