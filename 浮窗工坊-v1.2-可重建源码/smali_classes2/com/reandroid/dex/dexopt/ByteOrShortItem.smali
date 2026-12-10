.class public Lcom/reandroid/dex/dexopt/ByteOrShortItem;
.super Lcom/reandroid/arsc/item/BlockItem;
.source "ByteOrShortItem.java"

# interfaces
.implements Lcom/reandroid/arsc/item/IntegerReference;


# instance fields
.field private final is_byte:Lcom/reandroid/arsc/item/BooleanReference;


# direct methods
.method public constructor <init>(Lcom/reandroid/arsc/item/BooleanReference;)V
    .locals 1

    const/4 v0, 0x2

    .line 31
    invoke-direct {p0, v0}, Lcom/reandroid/arsc/item/BlockItem;-><init>(I)V

    .line 32
    iput-object p1, p0, Lcom/reandroid/dex/dexopt/ByteOrShortItem;->is_byte:Lcom/reandroid/arsc/item/BooleanReference;

    return-void
.end method


# virtual methods
.method public get()I
    .locals 2

    .line 37
    invoke-virtual {p0}, Lcom/reandroid/dex/dexopt/ByteOrShortItem;->getBytesInternal()[B

    move-result-object v0

    .line 38
    iget-object p0, p0, Lcom/reandroid/dex/dexopt/ByteOrShortItem;->is_byte:Lcom/reandroid/arsc/item/BooleanReference;

    invoke-interface {p0}, Lcom/reandroid/arsc/item/BooleanReference;->get()Z

    move-result p0

    const/4 v1, 0x0

    if-eqz p0, :cond_0

    .line 39
    aget-byte p0, v0, v1

    and-int/lit16 p0, p0, 0xff

    return p0

    .line 41
    :cond_0
    invoke-static {v0, v1}, Lcom/reandroid/arsc/base/Block;->getShortUnsigned([BI)I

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

    .line 58
    iget-object v0, p0, Lcom/reandroid/dex/dexopt/ByteOrShortItem;->is_byte:Lcom/reandroid/arsc/item/BooleanReference;

    invoke-interface {v0}, Lcom/reandroid/arsc/item/BooleanReference;->get()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x2

    :goto_0
    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lcom/reandroid/dex/dexopt/ByteOrShortItem;->setBytesLength(IZ)V

    .line 59
    invoke-super {p0, p1}, Lcom/reandroid/arsc/item/BlockItem;->onReadBytes(Lcom/reandroid/arsc/io/BlockReader;)V

    return-void
.end method

.method public set(I)V
    .locals 3

    .line 46
    iget-object v0, p0, Lcom/reandroid/dex/dexopt/ByteOrShortItem;->is_byte:Lcom/reandroid/arsc/item/BooleanReference;

    invoke-interface {v0}, Lcom/reandroid/arsc/item/BooleanReference;->get()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    const/4 v1, 0x2

    :goto_0
    const/4 v2, 0x0

    .line 47
    invoke-virtual {p0, v1, v2}, Lcom/reandroid/dex/dexopt/ByteOrShortItem;->setBytesLength(IZ)V

    .line 48
    invoke-virtual {p0}, Lcom/reandroid/dex/dexopt/ByteOrShortItem;->getBytesInternal()[B

    move-result-object p0

    if-eqz v0, :cond_1

    int-to-byte p1, p1

    .line 50
    aput-byte p1, p0, v2

    return-void

    .line 52
    :cond_1
    invoke-static {p0, v2, p1}, Lcom/reandroid/arsc/base/Block;->putShort([BII)V

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 0

    .line 64
    invoke-virtual {p0}, Lcom/reandroid/dex/dexopt/ByteOrShortItem;->get()I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
