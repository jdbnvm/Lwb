.class public Lcom/reandroid/utils/io/FileByteSource;
.super Ljava/lang/Object;
.source "FileByteSource.java"

# interfaces
.implements Lcom/reandroid/common/ByteSource;


# instance fields
.field private array:[B

.field private file:Ljava/io/File;

.field private length:I


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 30
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getFile()Ljava/io/File;
    .locals 0

    .line 34
    iget-object p0, p0, Lcom/reandroid/utils/io/FileByteSource;->file:Ljava/io/File;

    return-object p0
.end method

.method public length()I
    .locals 0

    .line 67
    iget p0, p0, Lcom/reandroid/utils/io/FileByteSource;->length:I

    return p0
.end method

.method public read(I)B
    .locals 3

    .line 50
    iget v0, p0, Lcom/reandroid/utils/io/FileByteSource;->length:I

    if-gt p1, v0, :cond_0

    .line 53
    iget-object p0, p0, Lcom/reandroid/utils/io/FileByteSource;->array:[B

    aget-byte p0, p0, p1

    return p0

    .line 51
    :cond_0
    new-instance v0, Ljava/lang/IndexOutOfBoundsException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Out of range: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, ", max = "

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget p0, p0, Lcom/reandroid/utils/io/FileByteSource;->length:I

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/IndexOutOfBoundsException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public read(I[BII)V
    .locals 2

    add-int v0, p1, p4

    .line 58
    iget v1, p0, Lcom/reandroid/utils/io/FileByteSource;->length:I

    if-gt v0, v1, :cond_0

    .line 62
    iget-object p0, p0, Lcom/reandroid/utils/io/FileByteSource;->array:[B

    invoke-static {p0, p1, p2, p3, p4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-void

    .line 60
    :cond_0
    new-instance p1, Ljava/lang/IndexOutOfBoundsException;

    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "Out of range: "

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string p3, ", max = "

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    iget p0, p0, Lcom/reandroid/utils/io/FileByteSource;->length:I

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/lang/IndexOutOfBoundsException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public setFile(Ljava/io/File;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 37
    iput-object p1, p0, Lcom/reandroid/utils/io/FileByteSource;->file:Ljava/io/File;

    .line 38
    invoke-virtual {p1}, Ljava/io/File;->length()J

    move-result-wide v0

    long-to-int v0, v0

    .line 39
    iget-object v1, p0, Lcom/reandroid/utils/io/FileByteSource;->array:[B

    if-eqz v1, :cond_0

    .line 40
    array-length v2, v1

    if-le v0, v2, :cond_1

    :cond_0
    shl-int/lit8 v1, v0, 0x2

    .line 41
    new-array v1, v1, [B

    .line 42
    iput-object v1, p0, Lcom/reandroid/utils/io/FileByteSource;->array:[B

    .line 44
    :cond_1
    iput v0, p0, Lcom/reandroid/utils/io/FileByteSource;->length:I

    .line 45
    invoke-static {p1, v1, v0}, Lcom/reandroid/common/FileChannelInputStream;->read(Ljava/io/File;[BI)V

    return-void
.end method
