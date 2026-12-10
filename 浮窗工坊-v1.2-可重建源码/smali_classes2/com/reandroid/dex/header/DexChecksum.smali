.class public Lcom/reandroid/dex/header/DexChecksum;
.super Lcom/reandroid/dex/header/HeaderPiece;
.source "DexChecksum.java"


# direct methods
.method public constructor <init>()V
    .locals 1

    const/4 v0, 0x4

    .line 28
    invoke-direct {p0, v0}, Lcom/reandroid/dex/header/HeaderPiece;-><init>(I)V

    return-void
.end method


# virtual methods
.method public getValue()I
    .locals 1

    const/4 v0, 0x0

    .line 32
    invoke-virtual {p0, v0}, Lcom/reandroid/dex/header/DexChecksum;->getInteger(I)I

    move-result p0

    return p0
.end method

.method protected onWriteBytes(Ljava/io/OutputStream;)I
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 57
    instance-of v0, p1, Lcom/reandroid/utils/Alder32OutputStream;

    if-eqz v0, :cond_0

    .line 58
    check-cast p1, Lcom/reandroid/utils/Alder32OutputStream;

    invoke-virtual {p1}, Lcom/reandroid/utils/Alder32OutputStream;->reset()V

    const/4 p0, 0x0

    return p0

    .line 61
    :cond_0
    invoke-super {p0, p1}, Lcom/reandroid/dex/header/HeaderPiece;->onWriteBytes(Ljava/io/OutputStream;)I

    move-result p0

    return p0
.end method

.method public setValue(J)V
    .locals 1

    const/4 v0, 0x4

    .line 35
    invoke-virtual {p0, v0}, Lcom/reandroid/dex/header/DexChecksum;->setSize(I)V

    const/4 v0, 0x0

    long-to-int p1, p1

    .line 36
    invoke-virtual {p0, v0, p1}, Lcom/reandroid/dex/header/DexChecksum;->putInteger(II)V

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 0

    .line 66
    invoke-virtual {p0}, Lcom/reandroid/dex/header/DexChecksum;->getValue()I

    move-result p0

    invoke-static {p0}, Lcom/reandroid/utils/HexUtil;->toHex8(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public update()Z
    .locals 5

    .line 39
    const-class v0, Lcom/reandroid/dex/sections/DexLayoutBlock;

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/header/DexChecksum;->getParentInstance(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/dex/sections/DexLayoutBlock;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 43
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/dex/header/DexChecksum;->getValue()I

    move-result v2

    .line 44
    new-instance v3, Lcom/reandroid/utils/Alder32OutputStream;

    invoke-direct {v3}, Lcom/reandroid/utils/Alder32OutputStream;-><init>()V

    .line 46
    :try_start_0
    invoke-virtual {v0, v3}, Lcom/reandroid/dex/sections/DexLayoutBlock;->writeBytes(Ljava/io/OutputStream;)I
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 51
    invoke-virtual {v3}, Lcom/reandroid/utils/Alder32OutputStream;->getValue()J

    move-result-wide v3

    invoke-virtual {p0, v3, v4}, Lcom/reandroid/dex/header/DexChecksum;->setValue(J)V

    .line 52
    invoke-virtual {p0}, Lcom/reandroid/dex/header/DexChecksum;->getValue()I

    move-result p0

    if-eq v2, p0, :cond_1

    const/4 p0, 0x1

    return p0

    :cond_1
    return v1

    :catch_0
    move-exception p0

    .line 49
    new-instance v0, Ljava/lang/RuntimeException;

    invoke-direct {v0, p0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw v0
.end method
