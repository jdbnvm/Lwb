.class public Lcom/reandroid/archive/ByteInputSource;
.super Lcom/reandroid/archive/InputSource;
.source "ByteInputSource.java"


# instance fields
.field private array:[B


# direct methods
.method public constructor <init>([BLjava/lang/String;)V
    .locals 0

    .line 27
    invoke-direct {p0, p2}, Lcom/reandroid/archive/InputSource;-><init>(Ljava/lang/String;)V

    .line 28
    iput-object p1, p0, Lcom/reandroid/archive/ByteInputSource;->array:[B

    return-void
.end method


# virtual methods
.method public disposeInputSource()V
    .locals 1

    const/4 v0, 0x0

    .line 45
    new-array v0, v0, [B

    iput-object v0, p0, Lcom/reandroid/archive/ByteInputSource;->array:[B

    return-void
.end method

.method public getBytes()[B
    .locals 0

    .line 41
    iget-object p0, p0, Lcom/reandroid/archive/ByteInputSource;->array:[B

    return-object p0
.end method

.method public openStream()Ljava/io/InputStream;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 38
    new-instance v0, Lcom/reandroid/common/BytesInputStream;

    invoke-virtual {p0}, Lcom/reandroid/archive/ByteInputSource;->getBytes()[B

    move-result-object p0

    invoke-direct {v0, p0}, Lcom/reandroid/common/BytesInputStream;-><init>([B)V

    return-object v0
.end method

.method public write(Ljava/io/OutputStream;)J
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 32
    invoke-virtual {p0}, Lcom/reandroid/archive/ByteInputSource;->getBytes()[B

    move-result-object p0

    .line 33
    invoke-virtual {p1, p0}, Ljava/io/OutputStream;->write([B)V

    .line 34
    array-length p0, p0

    int-to-long p0, p0

    return-wide p0
.end method
