.class public Lcom/reandroid/dex/header/Signature;
.super Lcom/reandroid/dex/header/HeaderPiece;
.source "Signature.java"


# direct methods
.method public constructor <init>()V
    .locals 1

    const/16 v0, 0x14

    .line 28
    invoke-direct {p0, v0}, Lcom/reandroid/dex/header/HeaderPiece;-><init>(I)V

    return-void
.end method


# virtual methods
.method public getHex()Ljava/lang/String;
    .locals 0

    .line 55
    invoke-virtual {p0}, Lcom/reandroid/dex/header/Signature;->getBytesInternal()[B

    move-result-object p0

    invoke-static {p0}, Lcom/reandroid/utils/HexUtil;->toHexString([B)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method protected onWriteBytes(Ljava/io/OutputStream;)I
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 48
    instance-of v0, p1, Lcom/reandroid/utils/Sha1OutputStream;

    if-eqz v0, :cond_0

    .line 49
    check-cast p1, Lcom/reandroid/utils/Sha1OutputStream;

    invoke-virtual {p1}, Lcom/reandroid/utils/Sha1OutputStream;->reset()V

    const/4 p0, 0x0

    return p0

    .line 52
    :cond_0
    invoke-super {p0, p1}, Lcom/reandroid/dex/header/HeaderPiece;->onWriteBytes(Ljava/io/OutputStream;)I

    move-result p0

    return p0
.end method

.method public toString()Ljava/lang/String;
    .locals 0

    .line 59
    invoke-virtual {p0}, Lcom/reandroid/dex/header/Signature;->getHex()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public update()V
    .locals 2

    .line 32
    const-class v0, Lcom/reandroid/dex/sections/DexLayoutBlock;

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/header/Signature;->getParentInstance(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/dex/sections/DexLayoutBlock;

    if-nez v0, :cond_0

    return-void

    .line 36
    :cond_0
    new-instance v1, Lcom/reandroid/utils/Sha1OutputStream;

    invoke-direct {v1}, Lcom/reandroid/utils/Sha1OutputStream;-><init>()V

    .line 38
    :try_start_0
    invoke-virtual {v0, v1}, Lcom/reandroid/dex/sections/DexLayoutBlock;->writeBytes(Ljava/io/OutputStream;)I
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 43
    invoke-virtual {p0}, Lcom/reandroid/dex/header/Signature;->getBytesInternal()[B

    move-result-object p0

    const/4 v0, 0x0

    invoke-virtual {v1, p0, v0}, Lcom/reandroid/utils/Sha1OutputStream;->digest([BI)V

    return-void

    :catch_0
    move-exception p0

    .line 41
    new-instance v0, Ljava/lang/RuntimeException;

    invoke-direct {v0, p0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw v0
.end method
