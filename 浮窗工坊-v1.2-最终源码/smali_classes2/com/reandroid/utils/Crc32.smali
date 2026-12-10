.class public Lcom/reandroid/utils/Crc32;
.super Lcom/reandroid/utils/Checksum;
.source "Crc32.java"


# static fields
.field private static final CRC_TABLE:[J


# instance fields
.field private mCrc:J

.field private mLength:J


# direct methods
.method static constructor <clinit>()V
    .locals 11

    const/16 v0, 0x100

    .line 32
    new-array v1, v0, [J

    .line 33
    sput-object v1, Lcom/reandroid/utils/Crc32;->CRC_TABLE:[J

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-ge v3, v0, :cond_2

    int-to-long v4, v3

    move v6, v2

    :goto_1
    const/16 v7, 0x8

    if-ge v6, v7, :cond_1

    const-wide/16 v7, 0x1

    and-long v9, v4, v7

    cmp-long v7, v9, v7

    const/4 v8, 0x1

    if-nez v7, :cond_0

    const-wide v9, 0xedb88320L

    shr-long/2addr v4, v8

    xor-long/2addr v4, v9

    goto :goto_2

    :cond_0
    shr-long/2addr v4, v8

    :goto_2
    add-int/lit8 v6, v6, 0x1

    goto :goto_1

    .line 43
    :cond_1
    aput-wide v4, v1, v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_2
    return-void
.end method

.method public constructor <init>()V
    .locals 2

    .line 51
    invoke-direct {p0}, Lcom/reandroid/utils/Checksum;-><init>()V

    const-wide v0, 0xffffffffL

    .line 52
    iput-wide v0, p0, Lcom/reandroid/utils/Crc32;->mCrc:J

    return-void
.end method

.method public static of(ILjava/io/InputStream;)J
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/high16 v0, -0x1000000

    and-int/2addr v0, p0

    if-eqz v0, :cond_0

    const/high16 p0, 0x400000

    .line 109
    :cond_0
    new-array v0, p0, [B

    .line 111
    new-instance v1, Lcom/reandroid/utils/Crc32;

    invoke-direct {v1}, Lcom/reandroid/utils/Crc32;-><init>()V

    :goto_0
    const/4 v2, 0x0

    .line 112
    invoke-virtual {p1, v0, v2, p0}, Ljava/io/InputStream;->read([BII)I

    move-result v3

    const/4 v4, -0x1

    if-eq v3, v4, :cond_1

    .line 113
    invoke-virtual {v1, v0, v2, v3}, Lcom/reandroid/utils/Crc32;->update([BII)V

    goto :goto_0

    .line 115
    :cond_1
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V

    .line 116
    invoke-virtual {v1}, Lcom/reandroid/utils/Crc32;->getValue()J

    move-result-wide p0

    return-wide p0
.end method

.method public static of(Ljava/io/File;)J
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 92
    invoke-virtual {p0}, Ljava/io/File;->isFile()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 95
    invoke-virtual {p0}, Ljava/io/File;->length()J

    move-result-wide v0

    const-wide/32 v2, 0x3200000

    cmp-long v2, v0, v2

    if-lez v2, :cond_0

    const-wide/16 v0, -0x1

    :cond_0
    long-to-int v0, v0

    .line 100
    invoke-static {p0}, Lcom/reandroid/utils/io/FileUtil;->inputStream(Ljava/io/File;)Ljava/io/InputStream;

    move-result-object p0

    invoke-static {v0, p0}, Lcom/reandroid/utils/Crc32;->of(ILjava/io/InputStream;)J

    move-result-wide v0

    return-wide v0

    .line 93
    :cond_1
    new-instance v0, Ljava/io/FileNotFoundException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "No such file: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/io/FileNotFoundException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static of(Ljava/io/InputStream;)J
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, -0x1

    .line 103
    invoke-static {v0, p0}, Lcom/reandroid/utils/Crc32;->of(ILjava/io/InputStream;)J

    move-result-wide v0

    return-wide v0
.end method

.method public static of([B)J
    .locals 2

    const/4 v0, 0x0

    .line 84
    array-length v1, p0

    invoke-static {p0, v0, v1}, Lcom/reandroid/utils/Crc32;->of([BII)J

    move-result-wide v0

    return-wide v0
.end method

.method public static of([BII)J
    .locals 1

    .line 87
    new-instance v0, Lcom/reandroid/utils/Crc32;

    invoke-direct {v0}, Lcom/reandroid/utils/Crc32;-><init>()V

    .line 88
    invoke-virtual {v0, p0, p1, p2}, Lcom/reandroid/utils/Crc32;->update([BII)V

    .line 89
    invoke-virtual {v0}, Lcom/reandroid/utils/Crc32;->getValue()J

    move-result-wide p0

    return-wide p0
.end method


# virtual methods
.method public getLength()J
    .locals 2

    .line 61
    iget-wide v0, p0, Lcom/reandroid/utils/Crc32;->mLength:J

    return-wide v0
.end method

.method public getValue()J
    .locals 4

    .line 57
    iget-wide v0, p0, Lcom/reandroid/utils/Crc32;->mCrc:J

    const-wide v2, 0xffffffffL

    xor-long/2addr v0, v2

    return-wide v0
.end method

.method public reset()V
    .locals 2

    const-wide v0, 0xffffffffL

    .line 66
    iput-wide v0, p0, Lcom/reandroid/utils/Crc32;->mCrc:J

    const-wide/16 v0, 0x0

    .line 67
    iput-wide v0, p0, Lcom/reandroid/utils/Crc32;->mLength:J

    return-void
.end method

.method public update([BII)V
    .locals 8

    .line 72
    iget-wide v0, p0, Lcom/reandroid/utils/Crc32;->mCrc:J

    add-int v2, p2, p3

    .line 74
    sget-object v3, Lcom/reandroid/utils/Crc32;->CRC_TABLE:[J

    :goto_0
    if-ge p2, v2, :cond_0

    .line 76
    aget-byte v4, p1, p2

    and-int/lit16 v4, v4, 0xff

    int-to-long v4, v4

    xor-long/2addr v4, v0

    const-wide/16 v6, 0xff

    and-long/2addr v4, v6

    long-to-int v4, v4

    .line 77
    aget-wide v4, v3, v4

    const/16 v6, 0x8

    shr-long/2addr v0, v6

    xor-long/2addr v0, v4

    add-int/lit8 p2, p2, 0x1

    goto :goto_0

    .line 79
    :cond_0
    iput-wide v0, p0, Lcom/reandroid/utils/Crc32;->mCrc:J

    .line 80
    iget-wide p1, p0, Lcom/reandroid/utils/Crc32;->mLength:J

    int-to-long v0, p3

    add-long/2addr p1, v0

    iput-wide p1, p0, Lcom/reandroid/utils/Crc32;->mLength:J

    return-void
.end method
