.class public Lcom/reandroid/dex/base/FixedDexContainer;
.super Lcom/reandroid/arsc/container/FixedBlockContainer;
.source "FixedDexContainer.java"


# direct methods
.method public constructor <init>(I)V
    .locals 0

    .line 28
    invoke-direct {p0, p1}, Lcom/reandroid/arsc/container/FixedBlockContainer;-><init>(I)V

    return-void
.end method

.method private skipReading(Lcom/reandroid/arsc/base/Block;Lcom/reandroid/arsc/io/BlockReader;)Z
    .locals 2

    .line 65
    instance-of v0, p1, Lcom/reandroid/arsc/base/OffsetSupplier;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 68
    :cond_0
    check-cast p1, Lcom/reandroid/arsc/base/OffsetSupplier;

    .line 69
    invoke-interface {p1}, Lcom/reandroid/arsc/base/OffsetSupplier;->getOffsetReference()Lcom/reandroid/arsc/item/IntegerReference;

    move-result-object p1

    if-eqz p1, :cond_2

    .line 71
    invoke-interface {p1}, Lcom/reandroid/arsc/item/IntegerReference;->get()I

    move-result p1

    .line 72
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/base/FixedDexContainer;->isValidOffset(I)Z

    move-result p0

    if-nez p0, :cond_1

    const/4 p0, 0x1

    return p0

    .line 75
    :cond_1
    invoke-virtual {p2, p1}, Lcom/reandroid/arsc/io/BlockReader;->seek(I)V

    :cond_2
    return v1
.end method


# virtual methods
.method protected isValidOffset(I)Z
    .locals 0

    if-lez p1, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method protected nonCheckRead(Lcom/reandroid/arsc/io/BlockReader;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 52
    invoke-virtual {p0}, Lcom/reandroid/dex/base/FixedDexContainer;->getChildes()[Lcom/reandroid/arsc/base/Block;

    move-result-object p0

    if-eqz p0, :cond_1

    .line 56
    array-length v0, p0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_1

    .line 58
    aget-object v2, p0, v1

    if-eqz v2, :cond_0

    .line 60
    invoke-virtual {v2, p1}, Lcom/reandroid/arsc/base/Block;->readBytes(Lcom/reandroid/arsc/io/BlockReader;)V

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method public onReadBytes(Lcom/reandroid/arsc/io/BlockReader;)V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 32
    invoke-virtual {p0}, Lcom/reandroid/dex/base/FixedDexContainer;->getChildes()[Lcom/reandroid/arsc/base/Block;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 36
    array-length v1, v0

    .line 37
    invoke-direct {p0, p0, p1}, Lcom/reandroid/dex/base/FixedDexContainer;->skipReading(Lcom/reandroid/arsc/base/Block;Lcom/reandroid/arsc/io/BlockReader;)Z

    move-result v2

    if-nez v2, :cond_1

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    .line 41
    aget-object v3, v0, v2

    if-eqz v3, :cond_0

    .line 45
    invoke-direct {p0, v3, p1}, Lcom/reandroid/dex/base/FixedDexContainer;->skipReading(Lcom/reandroid/arsc/base/Block;Lcom/reandroid/arsc/io/BlockReader;)Z

    move-result v4

    if-nez v4, :cond_0

    .line 48
    invoke-virtual {v3, p1}, Lcom/reandroid/arsc/base/Block;->readBytes(Lcom/reandroid/arsc/io/BlockReader;)V

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method
