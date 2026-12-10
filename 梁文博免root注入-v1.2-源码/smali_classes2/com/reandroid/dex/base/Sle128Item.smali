.class public Lcom/reandroid/dex/base/Sle128Item;
.super Lcom/reandroid/dex/base/Le128;


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Lcom/reandroid/dex/base/Le128;-><init>()V

    return-void
.end method


# virtual methods
.method protected readLe128(Lcom/reandroid/arsc/io/BlockReader;)I
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p1}, Lcom/reandroid/arsc/io/BlockReader;->getPosition()I

    move-result v0

    invoke-static {p1}, Lcom/reandroid/dex/io/StreamUtil;->createByteReader(Ljava/io/InputStream;)Lcom/reandroid/dex/io/ByteReader;

    move-result-object v1

    invoke-static {v1}, Lcom/reandroid/dex/base/Sle128Item;->readSleb128(Lcom/reandroid/dex/io/ByteReader;)I

    move-result v1

    invoke-virtual {p1}, Lcom/reandroid/arsc/io/BlockReader;->getPosition()I

    move-result v2

    sub-int/2addr v2, v0

    invoke-virtual {p1, v0}, Lcom/reandroid/arsc/io/BlockReader;->seek(I)V

    const/4 v0, 0x0

    invoke-virtual {p0, v2, v0}, Lcom/reandroid/dex/base/Sle128Item;->setBytesLength(IZ)V

    invoke-virtual {p0}, Lcom/reandroid/dex/base/Sle128Item;->getBytesInternal()[B

    move-result-object p0

    invoke-virtual {p1, p0}, Lcom/reandroid/arsc/io/BlockReader;->readFully([B)I

    return v1
.end method

.method protected writeValue(I)V
    .locals 2

    const/4 v0, 0x5

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lcom/reandroid/dex/base/Sle128Item;->setBytesLength(IZ)V

    invoke-virtual {p0}, Lcom/reandroid/dex/base/Sle128Item;->getBytesInternal()[B

    move-result-object v0

    invoke-static {v0, v1, p1}, Lcom/reandroid/dex/base/Sle128Item;->writeSleb128([BII)I

    move-result p1

    invoke-virtual {p0, p1, v1}, Lcom/reandroid/dex/base/Sle128Item;->setBytesLength(IZ)V

    return-void
.end method
