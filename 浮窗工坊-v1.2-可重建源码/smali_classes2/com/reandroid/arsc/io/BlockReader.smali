.class public Lcom/reandroid/arsc/io/BlockReader;
.super Ljava/io/InputStream;
.source "BlockReader.java"


# instance fields
.field private BUFFER:[B

.field private mIsClosed:Z

.field private final mLength:I

.field private final mLock:Ljava/lang/Object;

.field private mMark:I

.field private mPosition:I

.field private final mStart:I


# direct methods
.method public constructor <init>(Ljava/io/File;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 50
    invoke-static {p1}, Lcom/reandroid/arsc/io/BlockReader;->loadBuffer(Ljava/io/File;)[B

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/reandroid/arsc/io/BlockReader;-><init>([B)V

    return-void
.end method

.method public constructor <init>(Ljava/io/InputStream;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 44
    invoke-static {p1}, Lcom/reandroid/arsc/io/BlockReader;->loadBuffer(Ljava/io/InputStream;)[B

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/reandroid/arsc/io/BlockReader;-><init>([B)V

    return-void
.end method

.method public constructor <init>(Ljava/io/InputStream;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 47
    invoke-static {p1, p2}, Lcom/reandroid/arsc/io/BlockReader;->loadBuffer(Ljava/io/InputStream;I)[B

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/reandroid/arsc/io/BlockReader;-><init>([B)V

    return-void
.end method

.method public constructor <init>([B)V
    .locals 2

    const/4 v0, 0x0

    .line 41
    array-length v1, p1

    invoke-direct {p0, p1, v0, v1}, Lcom/reandroid/arsc/io/BlockReader;-><init>([BII)V

    return-void
.end method

.method public constructor <init>([BII)V
    .locals 1

    .line 34
    invoke-direct {p0}, Ljava/io/InputStream;-><init>()V

    .line 25
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/reandroid/arsc/io/BlockReader;->mLock:Ljava/lang/Object;

    .line 35
    iput-object p1, p0, Lcom/reandroid/arsc/io/BlockReader;->BUFFER:[B

    .line 36
    iput p2, p0, Lcom/reandroid/arsc/io/BlockReader;->mStart:I

    .line 37
    iput p3, p0, Lcom/reandroid/arsc/io/BlockReader;->mLength:I

    const/4 p1, 0x0

    .line 38
    iput p1, p0, Lcom/reandroid/arsc/io/BlockReader;->mPosition:I

    return-void
.end method

.method private static loadBuffer(Ljava/io/File;)[B
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 279
    new-instance v0, Ljava/io/FileInputStream;

    invoke-direct {v0, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    .line 280
    invoke-static {v0}, Lcom/reandroid/arsc/io/BlockReader;->loadBuffer(Ljava/io/InputStream;)[B

    move-result-object p0

    .line 281
    invoke-virtual {v0}, Ljava/io/FileInputStream;->close()V

    return-object p0
.end method

.method private static loadBuffer(Ljava/io/InputStream;)[B
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 285
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    const v1, 0xa000

    .line 286
    new-array v1, v1, [B

    .line 288
    :goto_0
    invoke-virtual {p0, v1}, Ljava/io/InputStream;->read([B)I

    move-result v2

    if-lez v2, :cond_0

    const/4 v3, 0x0

    .line 289
    invoke-virtual {v0, v1, v3, v2}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_0

    .line 291
    :cond_0
    instance-of v1, p0, Ljava/io/FileInputStream;

    if-eqz v1, :cond_1

    .line 292
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V

    .line 294
    :cond_1
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->close()V

    .line 295
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p0

    return-object p0
.end method

.method private static loadBuffer(Ljava/io/InputStream;I)[B
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 298
    new-array v0, p1, [B

    if-eqz p1, :cond_0

    const/4 v1, 0x0

    .line 302
    invoke-virtual {p0, v0, v1, p1}, Ljava/io/InputStream;->read([BII)I

    move-result p0

    if-lt p0, p1, :cond_1

    :cond_0
    return-object v0

    .line 304
    :cond_1
    new-instance v0, Ljava/io/IOException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Read length is less than expected: length="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, ", read="

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static readHeaderBlock(Ljava/io/File;)Lcom/reandroid/arsc/header/InfoHeader;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 310
    invoke-static {p0}, Lcom/reandroid/arsc/header/InfoHeader;->readHeaderBlock(Ljava/io/File;)Lcom/reandroid/arsc/header/InfoHeader;

    move-result-object p0

    return-object p0
.end method

.method public static readHeaderBlock(Ljava/io/InputStream;)Lcom/reandroid/arsc/header/InfoHeader;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 313
    invoke-static {p0}, Lcom/reandroid/arsc/header/InfoHeader;->readHeaderBlock(Ljava/io/InputStream;)Lcom/reandroid/arsc/header/InfoHeader;

    move-result-object p0

    return-object p0
.end method

.method public static readHeaderBlock([B)Lcom/reandroid/arsc/header/InfoHeader;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 316
    invoke-static {p0}, Lcom/reandroid/arsc/header/InfoHeader;->readHeaderBlock([B)Lcom/reandroid/arsc/header/InfoHeader;

    move-result-object p0

    return-object p0
.end method

.method private setPosition(I)V
    .locals 1

    .line 141
    iget-object v0, p0, Lcom/reandroid/arsc/io/BlockReader;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 142
    :try_start_0
    iput p1, p0, Lcom/reandroid/arsc/io/BlockReader;->mPosition:I

    .line 143
    monitor-exit v0

    return-void

    :goto_0
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0

    :catchall_0
    move-exception p0

    goto :goto_0
.end method

.method private toInt([B)I
    .locals 1

    const/4 p0, 0x0

    .line 87
    aget-byte p0, p1, p0

    and-int/lit16 p0, p0, 0xff

    const/4 v0, 0x1

    aget-byte v0, p1, v0

    and-int/lit16 v0, v0, 0xff

    shl-int/lit8 v0, v0, 0x8

    or-int/2addr p0, v0

    const/4 v0, 0x2

    aget-byte v0, p1, v0

    and-int/lit16 v0, v0, 0xff

    shl-int/lit8 v0, v0, 0x10

    or-int/2addr p0, v0

    const/4 v0, 0x3

    aget-byte p1, p1, v0

    and-int/lit16 p1, p1, 0xff

    shl-int/lit8 p1, p1, 0x18

    or-int/2addr p0, p1

    return p0
.end method

.method private toShort([B)S
    .locals 1

    const/4 p0, 0x0

    .line 93
    aget-byte p0, p1, p0

    and-int/lit16 p0, p0, 0xff

    const/4 v0, 0x1

    aget-byte p1, p1, v0

    and-int/lit16 p1, p1, 0xff

    shl-int/lit8 p1, p1, 0x8

    or-int/2addr p0, p1

    int-to-short p0, p0

    return p0
.end method


# virtual methods
.method public available()I
    .locals 1

    .line 233
    iget v0, p0, Lcom/reandroid/arsc/io/BlockReader;->mLength:I

    iget p0, p0, Lcom/reandroid/arsc/io/BlockReader;->mPosition:I

    sub-int/2addr v0, p0

    return v0
.end method

.method public close()V
    .locals 1

    const/4 v0, 0x1

    .line 244
    iput-boolean v0, p0, Lcom/reandroid/arsc/io/BlockReader;->mIsClosed:Z

    const/4 v0, 0x0

    .line 245
    iput-object v0, p0, Lcom/reandroid/arsc/io/BlockReader;->BUFFER:[B

    const/4 v0, 0x0

    .line 246
    iput v0, p0, Lcom/reandroid/arsc/io/BlockReader;->mMark:I

    return-void
.end method

.method public create(I)Lcom/reandroid/arsc/io/BlockReader;
    .locals 1

    .line 112
    invoke-virtual {p0}, Lcom/reandroid/arsc/io/BlockReader;->getPosition()I

    move-result v0

    invoke-virtual {p0, v0, p1}, Lcom/reandroid/arsc/io/BlockReader;->create(II)Lcom/reandroid/arsc/io/BlockReader;

    move-result-object p0

    return-object p0
.end method

.method public create(II)Lcom/reandroid/arsc/io/BlockReader;
    .locals 2

    add-int v0, p1, p2

    if-ltz p2, :cond_0

    .line 116
    iget v1, p0, Lcom/reandroid/arsc/io/BlockReader;->mLength:I

    if-le v0, v1, :cond_1

    .line 117
    :cond_0
    iget p2, p0, Lcom/reandroid/arsc/io/BlockReader;->mLength:I

    sub-int/2addr p2, p1

    .line 119
    :cond_1
    iget v0, p0, Lcom/reandroid/arsc/io/BlockReader;->mStart:I

    add-int/2addr p1, v0

    .line 120
    new-instance v0, Lcom/reandroid/arsc/io/BlockReader;

    iget-object p0, p0, Lcom/reandroid/arsc/io/BlockReader;->BUFFER:[B

    invoke-direct {v0, p0, p1, p2}, Lcom/reandroid/arsc/io/BlockReader;-><init>([BII)V

    return-object v0
.end method

.method public getActualPosition()I
    .locals 1

    .line 204
    iget v0, p0, Lcom/reandroid/arsc/io/BlockReader;->mStart:I

    iget p0, p0, Lcom/reandroid/arsc/io/BlockReader;->mPosition:I

    add-int/2addr v0, p0

    return v0
.end method

.method public getBuffer()[B
    .locals 0

    .line 97
    iget-object p0, p0, Lcom/reandroid/arsc/io/BlockReader;->BUFFER:[B

    return-object p0
.end method

.method public getBytes()[B
    .locals 4

    .line 100
    invoke-virtual {p0}, Lcom/reandroid/arsc/io/BlockReader;->length()I

    move-result v0

    .line 101
    iget-object v1, p0, Lcom/reandroid/arsc/io/BlockReader;->BUFFER:[B

    array-length v2, v1

    if-ne v2, v0, :cond_0

    return-object v1

    .line 104
    :cond_0
    new-array v2, v0, [B

    if-nez v0, :cond_1

    return-object v2

    .line 108
    :cond_1
    iget p0, p0, Lcom/reandroid/arsc/io/BlockReader;->mStart:I

    const/4 v3, 0x0

    invoke-static {v1, p0, v2, v3, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object v2
.end method

.method public getPosition()I
    .locals 0

    .line 201
    iget p0, p0, Lcom/reandroid/arsc/io/BlockReader;->mPosition:I

    return p0
.end method

.method public isAvailable()Z
    .locals 2

    .line 123
    iget-boolean v0, p0, Lcom/reandroid/arsc/io/BlockReader;->mIsClosed:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    return v1

    .line 126
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/arsc/io/BlockReader;->available()I

    move-result p0

    if-lez p0, :cond_1

    const/4 p0, 0x1

    return p0

    :cond_1
    return v1
.end method

.method public length()I
    .locals 0

    .line 146
    iget p0, p0, Lcom/reandroid/arsc/io/BlockReader;->mLength:I

    return p0
.end method

.method public mark(I)V
    .locals 0

    .line 224
    iput p1, p0, Lcom/reandroid/arsc/io/BlockReader;->mMark:I

    return-void
.end method

.method public markSupported()Z
    .locals 0

    const/4 p0, 0x1

    return p0
.end method

.method public offset(I)V
    .locals 1

    .line 129
    invoke-virtual {p0}, Lcom/reandroid/arsc/io/BlockReader;->getPosition()I

    move-result v0

    add-int/2addr v0, p1

    .line 130
    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/io/BlockReader;->seek(I)V

    return-void
.end method

.method public read()I
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 208
    iget-boolean v0, p0, Lcom/reandroid/arsc/io/BlockReader;->mIsClosed:Z

    if-nez v0, :cond_1

    .line 211
    iget v0, p0, Lcom/reandroid/arsc/io/BlockReader;->mPosition:I

    .line 212
    iget v1, p0, Lcom/reandroid/arsc/io/BlockReader;->mLength:I

    if-ge v0, v1, :cond_0

    .line 215
    iget-object v1, p0, Lcom/reandroid/arsc/io/BlockReader;->mLock:Ljava/lang/Object;

    monitor-enter v1

    .line 216
    :try_start_0
    iget v2, p0, Lcom/reandroid/arsc/io/BlockReader;->mStart:I

    add-int/2addr v2, v0

    .line 217
    iget-object v0, p0, Lcom/reandroid/arsc/io/BlockReader;->BUFFER:[B

    aget-byte v0, v0, v2

    and-int/lit16 v0, v0, 0xff

    .line 218
    iget v2, p0, Lcom/reandroid/arsc/io/BlockReader;->mPosition:I

    add-int/lit8 v2, v2, 0x1

    iput v2, p0, Lcom/reandroid/arsc/io/BlockReader;->mPosition:I

    .line 219
    monitor-exit v1

    return v0

    .line 220
    :goto_0
    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0

    :catchall_0
    move-exception p0

    goto :goto_0

    .line 213
    :cond_0
    new-instance p0, Ljava/io/EOFException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Finished reading: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Ljava/io/EOFException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 209
    :cond_1
    new-instance p0, Ljava/io/IOException;

    const-string v0, "Stream is closed"

    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public readBytes(I)[B
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 149
    new-array v0, p1, [B

    if-eqz p1, :cond_0

    .line 153
    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/io/BlockReader;->read([B)I

    move-result v1

    if-ltz v1, :cond_2

    if-ne p1, v1, :cond_1

    :cond_0
    return-object v0

    .line 160
    :cond_1
    new-array p0, v1, [B

    const/4 p1, 0x0

    .line 161
    invoke-static {v0, p1, p0, p1, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object p0

    .line 155
    :cond_2
    new-instance p1, Ljava/io/EOFException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Finished reading: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget p0, p0, Lcom/reandroid/arsc/io/BlockReader;->mPosition:I

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/io/EOFException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public readFully([B)I
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 165
    array-length v1, p1

    invoke-virtual {p0, p1, v0, v1}, Lcom/reandroid/arsc/io/BlockReader;->readFully([BII)I

    move-result p0

    return p0
.end method

.method public readFully([BI)I
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    if-nez p2, :cond_0

    return v0

    .line 171
    :cond_0
    invoke-virtual {p0, p1, v0, p2}, Lcom/reandroid/arsc/io/BlockReader;->readFully([BII)I

    move-result p0

    return p0
.end method

.method public readFully([BII)I
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    if-nez p3, :cond_0

    return v0

    .line 177
    :cond_0
    iget-boolean v1, p0, Lcom/reandroid/arsc/io/BlockReader;->mIsClosed:Z

    if-nez v1, :cond_5

    .line 180
    iget v1, p0, Lcom/reandroid/arsc/io/BlockReader;->mPosition:I

    iget v2, p0, Lcom/reandroid/arsc/io/BlockReader;->mLength:I

    if-ge v1, v2, :cond_4

    .line 183
    array-length v1, p1

    if-le p3, v1, :cond_1

    .line 184
    array-length p3, p1

    .line 186
    :cond_1
    iget-object v1, p0, Lcom/reandroid/arsc/io/BlockReader;->mLock:Ljava/lang/Object;

    monitor-enter v1

    .line 187
    :try_start_0
    iget v2, p0, Lcom/reandroid/arsc/io/BlockReader;->mStart:I

    iget v3, p0, Lcom/reandroid/arsc/io/BlockReader;->mPosition:I

    add-int/2addr v2, v3

    :cond_2
    if-ge v0, p3, :cond_3

    add-int v3, p2, v0

    .line 190
    iget-object v4, p0, Lcom/reandroid/arsc/io/BlockReader;->BUFFER:[B

    add-int v5, v2, v0

    aget-byte v4, v4, v5

    aput-byte v4, p1, v3

    .line 191
    iget v3, p0, Lcom/reandroid/arsc/io/BlockReader;->mPosition:I

    add-int/lit8 v3, v3, 0x1

    iput v3, p0, Lcom/reandroid/arsc/io/BlockReader;->mPosition:I

    .line 192
    iget v4, p0, Lcom/reandroid/arsc/io/BlockReader;->mLength:I

    add-int/lit8 v0, v0, 0x1

    if-lt v3, v4, :cond_2

    .line 197
    :cond_3
    monitor-exit v1

    return v0

    .line 198
    :goto_0
    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0

    :catchall_0
    move-exception p0

    goto :goto_0

    .line 181
    :cond_4
    new-instance p1, Ljava/io/EOFException;

    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "Finished reading: "

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget p0, p0, Lcom/reandroid/arsc/io/BlockReader;->mPosition:I

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/io/EOFException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 178
    :cond_5
    new-instance p0, Ljava/io/IOException;

    const-string p1, "Stream is closed"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public readHeaderBlock()Lcom/reandroid/arsc/header/InfoHeader;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 84
    invoke-static {p0}, Lcom/reandroid/arsc/header/InfoHeader;->read(Lcom/reandroid/arsc/io/BlockReader;)Lcom/reandroid/arsc/header/InfoHeader;

    move-result-object p0

    return-object p0
.end method

.method public readInteger()I
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 63
    invoke-virtual {p0}, Lcom/reandroid/arsc/io/BlockReader;->getPosition()I

    move-result v0

    const/4 v1, 0x4

    .line 64
    new-array v1, v1, [B

    .line 65
    invoke-virtual {p0, v1}, Lcom/reandroid/arsc/io/BlockReader;->readFully([B)I

    .line 66
    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/io/BlockReader;->seek(I)V

    .line 67
    invoke-direct {p0, v1}, Lcom/reandroid/arsc/io/BlockReader;->toInt([B)I

    move-result p0

    return p0
.end method

.method public readShort()S
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 56
    invoke-virtual {p0}, Lcom/reandroid/arsc/io/BlockReader;->getPosition()I

    move-result v0

    const/4 v1, 0x2

    .line 57
    new-array v1, v1, [B

    .line 58
    invoke-virtual {p0, v1}, Lcom/reandroid/arsc/io/BlockReader;->readFully([B)I

    .line 59
    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/io/BlockReader;->seek(I)V

    .line 60
    invoke-direct {p0, v1}, Lcom/reandroid/arsc/io/BlockReader;->toShort([B)S

    move-result p0

    return p0
.end method

.method public readSpecHeader()Lcom/reandroid/arsc/header/SpecHeader;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 74
    invoke-static {p0}, Lcom/reandroid/arsc/header/SpecHeader;->read(Lcom/reandroid/arsc/io/BlockReader;)Lcom/reandroid/arsc/header/SpecHeader;

    move-result-object p0

    return-object p0
.end method

.method public readTypeHeader()Lcom/reandroid/arsc/header/TypeHeader;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 81
    invoke-static {p0}, Lcom/reandroid/arsc/header/TypeHeader;->read(Lcom/reandroid/arsc/io/BlockReader;)Lcom/reandroid/arsc/header/TypeHeader;

    move-result-object p0

    return-object p0
.end method

.method public readUnsignedShort()I
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const v0, 0xffff

    .line 53
    invoke-virtual {p0}, Lcom/reandroid/arsc/io/BlockReader;->readShort()S

    move-result p0

    and-int/2addr p0, v0

    return p0
.end method

.method public reset()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 237
    iget-boolean v0, p0, Lcom/reandroid/arsc/io/BlockReader;->mIsClosed:Z

    if-nez v0, :cond_0

    .line 240
    iget v0, p0, Lcom/reandroid/arsc/io/BlockReader;->mMark:I

    iput v0, p0, Lcom/reandroid/arsc/io/BlockReader;->mPosition:I

    return-void

    .line 238
    :cond_0
    new-instance p0, Ljava/io/IOException;

    const-string v0, "Can not reset stream is closed"

    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public seek(I)V
    .locals 1

    if-gez p1, :cond_0

    const/4 p1, 0x0

    goto :goto_0

    .line 135
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/arsc/io/BlockReader;->length()I

    move-result v0

    if-le p1, v0, :cond_1

    .line 136
    invoke-virtual {p0}, Lcom/reandroid/arsc/io/BlockReader;->length()I

    move-result p1

    .line 138
    :cond_1
    :goto_0
    invoke-direct {p0, p1}, Lcom/reandroid/arsc/io/BlockReader;->setPosition(I)V

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 3

    .line 250
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 251
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 252
    const-string v1, ": "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 253
    iget-boolean v1, p0, Lcom/reandroid/arsc/io/BlockReader;->mIsClosed:Z

    if-eqz v1, :cond_0

    .line 254
    const-string p0, "Closed"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 256
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/arsc/io/BlockReader;->available()I

    move-result v1

    if-nez v1, :cond_1

    .line 258
    const-string v1, "Finished: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 259
    invoke-virtual {p0}, Lcom/reandroid/arsc/io/BlockReader;->getPosition()I

    move-result p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 261
    :cond_1
    iget v2, p0, Lcom/reandroid/arsc/io/BlockReader;->mStart:I

    if-lez v2, :cond_2

    .line 262
    const-string v2, "START="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 263
    iget v2, p0, Lcom/reandroid/arsc/io/BlockReader;->mStart:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 264
    const-string v2, ", ACTUAL="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 265
    invoke-virtual {p0}, Lcom/reandroid/arsc/io/BlockReader;->getActualPosition()I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 266
    const-string v2, ", "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 268
    :cond_2
    const-string v2, "POS="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 269
    invoke-virtual {p0}, Lcom/reandroid/arsc/io/BlockReader;->getPosition()I

    move-result p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 270
    const-string p0, ", available="

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 271
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 274
    :goto_0
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
