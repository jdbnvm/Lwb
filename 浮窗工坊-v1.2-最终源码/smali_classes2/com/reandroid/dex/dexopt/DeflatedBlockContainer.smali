.class public Lcom/reandroid/dex/dexopt/DeflatedBlockContainer;
.super Lcom/reandroid/arsc/container/FixedBlockContainer;
.source "DeflatedBlockContainer.java"


# instance fields
.field private final is_deflated:Lcom/reandroid/arsc/item/BooleanReference;

.field private final sizeCompressed:Lcom/reandroid/arsc/item/IntegerReference;

.field private final sizeUncompressed:Lcom/reandroid/arsc/item/IntegerReference;


# direct methods
.method public constructor <init>(ILcom/reandroid/arsc/item/BooleanReference;Lcom/reandroid/arsc/item/IntegerReference;Lcom/reandroid/arsc/item/IntegerReference;)V
    .locals 0

    .line 42
    invoke-direct {p0, p1}, Lcom/reandroid/arsc/container/FixedBlockContainer;-><init>(I)V

    .line 43
    iput-object p2, p0, Lcom/reandroid/dex/dexopt/DeflatedBlockContainer;->is_deflated:Lcom/reandroid/arsc/item/BooleanReference;

    .line 44
    iput-object p3, p0, Lcom/reandroid/dex/dexopt/DeflatedBlockContainer;->sizeUncompressed:Lcom/reandroid/arsc/item/IntegerReference;

    .line 45
    iput-object p4, p0, Lcom/reandroid/dex/dexopt/DeflatedBlockContainer;->sizeCompressed:Lcom/reandroid/arsc/item/IntegerReference;

    return-void
.end method

.method private deflate(Lcom/reandroid/arsc/item/IntegerReference;)[B
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 102
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 103
    new-instance v1, Ljava/util/zip/DeflaterOutputStream;

    new-instance v2, Ljava/util/zip/Deflater;

    const/4 v3, 0x1

    invoke-direct {v2, v3}, Ljava/util/zip/Deflater;-><init>(I)V

    invoke-direct {v1, v0, v2}, Ljava/util/zip/DeflaterOutputStream;-><init>(Ljava/io/OutputStream;Ljava/util/zip/Deflater;)V

    .line 105
    invoke-super {p0, v1}, Lcom/reandroid/arsc/container/FixedBlockContainer;->onWriteBytes(Ljava/io/OutputStream;)I

    move-result p0

    if-eqz p1, :cond_0

    .line 107
    invoke-interface {p1, p0}, Lcom/reandroid/arsc/item/IntegerReference;->set(I)V

    .line 109
    :cond_0
    invoke-virtual {v1}, Ljava/util/zip/DeflaterOutputStream;->close()V

    .line 110
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->close()V

    .line 111
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p0

    return-object p0
.end method

.method private static readCompressed(Ljava/io/InputStream;II)[B
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 115
    new-instance v0, Ljava/util/zip/Inflater;

    invoke-direct {v0}, Ljava/util/zip/Inflater;-><init>()V

    .line 117
    :try_start_0
    new-array v1, p2, [B

    const/16 v2, 0x800

    .line 120
    new-array v2, v2, [B

    const/4 v3, 0x0

    move v4, v3

    move v5, v4

    .line 122
    :goto_0
    invoke-virtual {v0}, Ljava/util/zip/Inflater;->finished()Z

    move-result v6

    if-nez v6, :cond_1

    .line 123
    invoke-virtual {v0}, Ljava/util/zip/Inflater;->needsDictionary()Z

    move-result v6

    if-nez v6, :cond_1

    if-ge v4, p1, :cond_1

    .line 126
    invoke-virtual {p0, v2}, Ljava/io/InputStream;->read([B)I

    move-result v6

    if-ltz v6, :cond_0

    .line 133
    invoke-virtual {v0, v2, v3, v6}, Ljava/util/zip/Inflater;->setInput([BII)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    sub-int v7, p2, v5

    .line 135
    :try_start_1
    invoke-virtual {v0, v1, v5, v7}, Ljava/util/zip/Inflater;->inflate([BII)I

    move-result v7
    :try_end_1
    .catch Ljava/util/zip/DataFormatException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    add-int/2addr v5, v7

    add-int/2addr v4, v6

    goto :goto_0

    :catch_0
    move-exception p0

    .line 141
    :try_start_2
    new-instance p1, Ljava/io/IOException;

    invoke-virtual {p0}, Ljava/util/zip/DataFormatException;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 128
    :cond_0
    new-instance p0, Ljava/io/IOException;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Invalid zip data. Stream ended after $totalBytesRead bytes. Expected "

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " bytes"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_1
    if-ne v4, p1, :cond_3

    .line 152
    invoke-virtual {v0}, Ljava/util/zip/Inflater;->finished()Z

    move-result p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    if-eqz p0, :cond_2

    .line 157
    invoke-virtual {v0}, Ljava/util/zip/Inflater;->end()V

    return-object v1

    .line 153
    :cond_2
    :try_start_3
    new-instance p0, Ljava/io/IOException;

    const-string p1, "Inflater did not finish"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 146
    :cond_3
    new-instance p0, Ljava/io/IOException;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Didn\'t read enough bytes during decompression. expected="

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " actual="

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    :catchall_0
    move-exception p0

    .line 157
    invoke-virtual {v0}, Ljava/util/zip/Inflater;->end()V

    .line 158
    throw p0
.end method

.method private updateDeflatedBytesCount()V
    .locals 1

    .line 59
    invoke-virtual {p0}, Lcom/reandroid/dex/dexopt/DeflatedBlockContainer;->isDeflated()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 61
    :try_start_0
    iget-object v0, p0, Lcom/reandroid/dex/dexopt/DeflatedBlockContainer;->sizeUncompressed:Lcom/reandroid/arsc/item/IntegerReference;

    invoke-direct {p0, v0}, Lcom/reandroid/dex/dexopt/DeflatedBlockContainer;->deflate(Lcom/reandroid/arsc/item/IntegerReference;)[B

    move-result-object v0

    .line 62
    iget-object p0, p0, Lcom/reandroid/dex/dexopt/DeflatedBlockContainer;->sizeCompressed:Lcom/reandroid/arsc/item/IntegerReference;

    array-length v0, v0

    invoke-interface {p0, v0}, Lcom/reandroid/arsc/item/IntegerReference;->set(I)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p0

    .line 64
    new-instance v0, Ljava/lang/RuntimeException;

    invoke-direct {v0, p0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw v0

    :cond_0
    return-void
.end method


# virtual methods
.method public countBytes()I
    .locals 1

    .line 53
    invoke-virtual {p0}, Lcom/reandroid/dex/dexopt/DeflatedBlockContainer;->isDeflated()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 54
    iget-object p0, p0, Lcom/reandroid/dex/dexopt/DeflatedBlockContainer;->sizeCompressed:Lcom/reandroid/arsc/item/IntegerReference;

    invoke-interface {p0}, Lcom/reandroid/arsc/item/IntegerReference;->get()I

    move-result p0

    return p0

    .line 56
    :cond_0
    invoke-super {p0}, Lcom/reandroid/arsc/container/FixedBlockContainer;->countBytes()I

    move-result p0

    return p0
.end method

.method public isDeflated()Z
    .locals 0

    .line 49
    iget-object p0, p0, Lcom/reandroid/dex/dexopt/DeflatedBlockContainer;->is_deflated:Lcom/reandroid/arsc/item/BooleanReference;

    invoke-interface {p0}, Lcom/reandroid/arsc/item/BooleanReference;->get()Z

    move-result p0

    return p0
.end method

.method public onReadBytes(Lcom/reandroid/arsc/io/BlockReader;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 78
    invoke-virtual {p0}, Lcom/reandroid/dex/dexopt/DeflatedBlockContainer;->isDeflated()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 79
    iget-object v0, p0, Lcom/reandroid/dex/dexopt/DeflatedBlockContainer;->sizeCompressed:Lcom/reandroid/arsc/item/IntegerReference;

    .line 81
    invoke-interface {v0}, Lcom/reandroid/arsc/item/IntegerReference;->get()I

    move-result v0

    iget-object v1, p0, Lcom/reandroid/dex/dexopt/DeflatedBlockContainer;->sizeUncompressed:Lcom/reandroid/arsc/item/IntegerReference;

    .line 82
    invoke-interface {v1}, Lcom/reandroid/arsc/item/IntegerReference;->get()I

    move-result v1

    .line 79
    invoke-static {p1, v0, v1}, Lcom/reandroid/dex/dexopt/DeflatedBlockContainer;->readCompressed(Ljava/io/InputStream;II)[B

    move-result-object p1

    .line 83
    new-instance v0, Lcom/reandroid/arsc/io/BlockReader;

    invoke-direct {v0, p1}, Lcom/reandroid/arsc/io/BlockReader;-><init>([B)V

    move-object p1, v0

    .line 87
    :cond_0
    invoke-super {p0, p1}, Lcom/reandroid/arsc/container/FixedBlockContainer;->onReadBytes(Lcom/reandroid/arsc/io/BlockReader;)V

    return-void
.end method

.method protected onRefreshed()V
    .locals 0

    .line 71
    invoke-super {p0}, Lcom/reandroid/arsc/container/FixedBlockContainer;->onRefreshed()V

    .line 72
    invoke-direct {p0}, Lcom/reandroid/dex/dexopt/DeflatedBlockContainer;->updateDeflatedBytesCount()V

    return-void
.end method

.method public onWriteBytes(Ljava/io/OutputStream;)I
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 92
    invoke-virtual {p0}, Lcom/reandroid/dex/dexopt/DeflatedBlockContainer;->isDeflated()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    .line 93
    invoke-direct {p0, v0}, Lcom/reandroid/dex/dexopt/DeflatedBlockContainer;->deflate(Lcom/reandroid/arsc/item/IntegerReference;)[B

    move-result-object p0

    .line 94
    array-length v0, p0

    const/4 v1, 0x0

    .line 95
    invoke-virtual {p1, p0, v1, v0}, Ljava/io/OutputStream;->write([BII)V

    return v0

    .line 98
    :cond_0
    invoke-super {p0, p1}, Lcom/reandroid/arsc/container/FixedBlockContainer;->onWriteBytes(Ljava/io/OutputStream;)I

    move-result p0

    return p0
.end method
