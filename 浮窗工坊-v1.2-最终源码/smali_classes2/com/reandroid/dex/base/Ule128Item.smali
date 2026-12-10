.class public Lcom/reandroid/dex/base/Ule128Item;
.super Lcom/reandroid/dex/base/Le128;
.source "Ule128Item.java"

# interfaces
.implements Lcom/reandroid/arsc/item/IntegerReference;


# instance fields
.field private final large:Z


# direct methods
.method public constructor <init>()V
    .locals 1

    const/4 v0, 0x0

    .line 33
    invoke-direct {p0, v0}, Lcom/reandroid/dex/base/Ule128Item;-><init>(Z)V

    return-void
.end method

.method public constructor <init>(Z)V
    .locals 0

    .line 29
    invoke-direct {p0}, Lcom/reandroid/dex/base/Le128;-><init>()V

    .line 30
    iput-boolean p1, p0, Lcom/reandroid/dex/base/Ule128Item;->large:Z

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

    .line 45
    invoke-virtual {p1}, Lcom/reandroid/arsc/io/BlockReader;->getPosition()I

    move-result v0

    .line 46
    invoke-static {p1}, Lcom/reandroid/dex/io/StreamUtil;->createByteReader(Ljava/io/InputStream;)Lcom/reandroid/dex/io/ByteReader;

    move-result-object v1

    iget-boolean v2, p0, Lcom/reandroid/dex/base/Ule128Item;->large:Z

    if-eqz v2, :cond_0

    const/4 v2, 0x5

    goto :goto_0

    :cond_0
    const/4 v2, 0x4

    :goto_0
    invoke-static {v1, v2}, Lcom/reandroid/dex/base/Ule128Item;->readUleb128(Lcom/reandroid/dex/io/ByteReader;I)I

    move-result v1

    .line 47
    invoke-virtual {p1}, Lcom/reandroid/arsc/io/BlockReader;->getPosition()I

    move-result v2

    sub-int/2addr v2, v0

    .line 48
    invoke-virtual {p1, v0}, Lcom/reandroid/arsc/io/BlockReader;->seek(I)V

    const/4 v0, 0x0

    .line 49
    invoke-virtual {p0, v2, v0}, Lcom/reandroid/dex/base/Ule128Item;->setBytesLength(IZ)V

    .line 50
    invoke-virtual {p0}, Lcom/reandroid/dex/base/Ule128Item;->getBytesInternal()[B

    move-result-object p0

    invoke-virtual {p1, p0}, Lcom/reandroid/arsc/io/BlockReader;->readFully([B)I

    return v1
.end method

.method protected writeValue(I)V
    .locals 2

    .line 38
    iget-boolean v0, p0, Lcom/reandroid/dex/base/Ule128Item;->large:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x5

    goto :goto_0

    :cond_0
    const/4 v0, 0x4

    :goto_0
    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lcom/reandroid/dex/base/Ule128Item;->setBytesLength(IZ)V

    .line 39
    invoke-virtual {p0}, Lcom/reandroid/dex/base/Ule128Item;->getBytesInternal()[B

    move-result-object v0

    invoke-static {v0, v1, p1}, Lcom/reandroid/dex/base/Ule128Item;->writeUleb128([BII)I

    move-result p1

    .line 40
    invoke-virtual {p0, p1, v1}, Lcom/reandroid/dex/base/Ule128Item;->setBytesLength(IZ)V

    return-void
.end method
