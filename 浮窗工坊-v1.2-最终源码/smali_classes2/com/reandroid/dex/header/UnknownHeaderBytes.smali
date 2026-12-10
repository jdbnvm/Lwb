.class public Lcom/reandroid/dex/header/UnknownHeaderBytes;
.super Lcom/reandroid/arsc/item/ByteArray;
.source "UnknownHeaderBytes.java"

# interfaces
.implements Lcom/reandroid/arsc/base/DirectStreamReader;
.implements Lcom/reandroid/arsc/base/BlockRefresh;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 15
    invoke-direct {p0}, Lcom/reandroid/arsc/item/ByteArray;-><init>()V

    return-void
.end method

.method private computeUnknownSize()I
    .locals 3

    .line 39
    const-class v0, Lcom/reandroid/dex/header/DexHeader;

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/header/UnknownHeaderBytes;->getParentInstance(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/dex/header/DexHeader;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 43
    :cond_0
    iget-object v2, v0, Lcom/reandroid/dex/header/DexHeader;->headerSize:Lcom/reandroid/arsc/item/IntegerReference;

    invoke-interface {v2}, Lcom/reandroid/arsc/item/IntegerReference;->get()I

    move-result v2

    invoke-virtual {v0}, Lcom/reandroid/dex/header/DexHeader;->countBytes()I

    move-result v0

    sub-int/2addr v2, v0

    invoke-virtual {p0}, Lcom/reandroid/dex/header/UnknownHeaderBytes;->size()I

    move-result p0

    sub-int/2addr v2, p0

    if-ltz v2, :cond_1

    const/16 p0, 0xff

    if-gt v2, p0, :cond_1

    return v2

    :cond_1
    return v1
.end method

.method private updateSize()V
    .locals 1

    .line 36
    invoke-direct {p0}, Lcom/reandroid/dex/header/UnknownHeaderBytes;->computeUnknownSize()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/header/UnknownHeaderBytes;->setSize(I)V

    return-void
.end method


# virtual methods
.method public onReadBytes(Lcom/reandroid/arsc/io/BlockReader;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 20
    invoke-direct {p0}, Lcom/reandroid/dex/header/UnknownHeaderBytes;->updateSize()V

    .line 21
    invoke-super {p0, p1}, Lcom/reandroid/arsc/item/ByteArray;->onReadBytes(Lcom/reandroid/arsc/io/BlockReader;)V

    return-void
.end method

.method public readBytes(Ljava/io/InputStream;)I
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 26
    invoke-direct {p0}, Lcom/reandroid/dex/header/UnknownHeaderBytes;->updateSize()V

    .line 27
    invoke-super {p0, p1}, Lcom/reandroid/arsc/item/ByteArray;->readBytes(Ljava/io/InputStream;)I

    move-result p0

    return p0
.end method

.method public refresh()V
    .locals 0

    .line 32
    invoke-direct {p0}, Lcom/reandroid/dex/header/UnknownHeaderBytes;->updateSize()V

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 3

    .line 52
    invoke-virtual {p0}, Lcom/reandroid/dex/header/UnknownHeaderBytes;->size()I

    move-result v0

    if-lez v0, :cond_0

    const/16 v1, 0x20

    if-gt v0, v1, :cond_0

    .line 54
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "size = "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " ["

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Lcom/reandroid/dex/header/UnknownHeaderBytes;->getBytesInternal()[B

    move-result-object p0

    invoke-static {p0}, Lcom/reandroid/utils/HexUtil;->toHexString([B)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, "]"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 56
    :cond_0
    invoke-super {p0}, Lcom/reandroid/arsc/item/ByteArray;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
