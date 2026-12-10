.class public Lcom/reandroid/dex/header/CountAndOffsetV41;
.super Lcom/reandroid/dex/header/CountAndOffset;
.source "CountAndOffsetV41.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 26
    invoke-direct {p0}, Lcom/reandroid/dex/header/CountAndOffset;-><init>()V

    return-void
.end method


# virtual methods
.method public isNull()Z
    .locals 1

    .line 45
    const-class v0, Lcom/reandroid/dex/header/DexHeader;

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/header/CountAndOffsetV41;->getParentInstance(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/header/DexHeader;

    if-eqz p0, :cond_0

    .line 46
    invoke-virtual {p0}, Lcom/reandroid/dex/header/DexHeader;->isMultiLayoutVersion()Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    const/4 p0, 0x1

    return p0
.end method

.method public onReadBytes(Lcom/reandroid/arsc/io/BlockReader;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 31
    invoke-virtual {p0}, Lcom/reandroid/dex/header/CountAndOffsetV41;->isNull()Z

    move-result v0

    if-nez v0, :cond_0

    .line 32
    invoke-super {p0, p1}, Lcom/reandroid/dex/header/CountAndOffset;->onReadBytes(Lcom/reandroid/arsc/io/BlockReader;)V

    :cond_0
    return-void
.end method

.method public readBytes(Ljava/io/InputStream;)I
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 37
    invoke-virtual {p0}, Lcom/reandroid/dex/header/CountAndOffsetV41;->isNull()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p0, 0x0

    return p0

    .line 40
    :cond_0
    invoke-super {p0, p1}, Lcom/reandroid/dex/header/CountAndOffset;->readBytes(Ljava/io/InputStream;)I

    move-result p0

    return p0
.end method
