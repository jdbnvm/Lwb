.class public Lcom/reandroid/archive/BlockInputSource;
.super Lcom/reandroid/archive/ByteInputSource;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Lcom/reandroid/arsc/base/Block;",
        ">",
        "Lcom/reandroid/archive/ByteInputSource;"
    }
.end annotation


# instance fields
.field private final mBlock:Lcom/reandroid/arsc/base/Block;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "TT;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lcom/reandroid/archive/InputSource;Lcom/reandroid/arsc/base/Block;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/archive/InputSource;",
            "TT;)V"
        }
    .end annotation

    invoke-virtual {p1}, Lcom/reandroid/archive/InputSource;->getAlias()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0, p2}, Lcom/reandroid/archive/BlockInputSource;-><init>(Ljava/lang/String;Lcom/reandroid/arsc/base/Block;)V

    invoke-virtual {p1}, Lcom/reandroid/archive/InputSource;->getMethod()I

    move-result p2

    invoke-virtual {p0, p2}, Lcom/reandroid/archive/BlockInputSource;->setMethod(I)V

    invoke-virtual {p1}, Lcom/reandroid/archive/InputSource;->getSort()I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/reandroid/archive/BlockInputSource;->setSort(I)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Lcom/reandroid/arsc/base/Block;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "TT;)V"
        }
    .end annotation

    const/4 v0, 0x0

    new-array v0, v0, [B

    invoke-direct {p0, v0, p1}, Lcom/reandroid/archive/ByteInputSource;-><init>([BLjava/lang/String;)V

    iput-object p2, p0, Lcom/reandroid/archive/BlockInputSource;->mBlock:Lcom/reandroid/arsc/base/Block;

    return-void
.end method


# virtual methods
.method public getBlock()Lcom/reandroid/arsc/base/Block;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TT;"
        }
    .end annotation

    iget-object p0, p0, Lcom/reandroid/archive/BlockInputSource;->mBlock:Lcom/reandroid/arsc/base/Block;

    instance-of v0, p0, Lcom/reandroid/arsc/base/BlockRefresh;

    if-eqz v0, :cond_0

    move-object v0, p0

    check-cast v0, Lcom/reandroid/arsc/base/BlockRefresh;

    invoke-interface {v0}, Lcom/reandroid/arsc/base/BlockRefresh;->refresh()V

    :cond_0
    return-object p0
.end method

.method public getBytes()[B
    .locals 0

    invoke-virtual {p0}, Lcom/reandroid/archive/BlockInputSource;->getBlock()Lcom/reandroid/arsc/base/Block;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/arsc/base/Block;->getBytes()[B

    move-result-object p0

    return-object p0
.end method

.method public getCrc()J
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p0}, Lcom/reandroid/archive/BlockInputSource;->getBlock()Lcom/reandroid/arsc/base/Block;

    move-result-object p0

    new-instance v0, Lcom/reandroid/utils/Crc32OutputStream;

    invoke-direct {v0}, Lcom/reandroid/utils/Crc32OutputStream;-><init>()V

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/base/Block;->writeBytes(Ljava/io/OutputStream;)I

    invoke-virtual {v0}, Lcom/reandroid/utils/Crc32OutputStream;->getValue()J

    move-result-wide v0

    return-wide v0
.end method

.method public getLength()J
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p0}, Lcom/reandroid/archive/BlockInputSource;->getBlock()Lcom/reandroid/arsc/base/Block;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/arsc/base/Block;->countBytes()I

    move-result p0

    int-to-long v0, p0

    return-wide v0
.end method

.method public write(Ljava/io/OutputStream;)J
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p0}, Lcom/reandroid/archive/BlockInputSource;->getBlock()Lcom/reandroid/arsc/base/Block;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/base/Block;->writeBytes(Ljava/io/OutputStream;)I

    move-result p0

    int-to-long p0, p0

    return-wide p0
.end method
