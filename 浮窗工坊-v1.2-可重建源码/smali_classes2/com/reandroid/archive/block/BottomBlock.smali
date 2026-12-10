.class public Lcom/reandroid/archive/block/BottomBlock;
.super Lcom/reandroid/arsc/container/BlockList;
.source "BottomBlock.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/reandroid/arsc/container/BlockList<",
        "Lcom/reandroid/archive/block/LengthPrefixedBytes;",
        ">;"
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 26
    invoke-direct {p0}, Lcom/reandroid/arsc/container/BlockList;-><init>()V

    return-void
.end method


# virtual methods
.method public onReadBytes(Lcom/reandroid/arsc/io/BlockReader;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 30
    :goto_0
    invoke-virtual {p1}, Lcom/reandroid/arsc/io/BlockReader;->isAvailable()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 31
    new-instance v0, Lcom/reandroid/archive/block/LengthPrefixedBytes;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/reandroid/archive/block/LengthPrefixedBytes;-><init>(Z)V

    .line 32
    invoke-virtual {v0, p1}, Lcom/reandroid/archive/block/LengthPrefixedBytes;->readBytes(Lcom/reandroid/arsc/io/BlockReader;)V

    .line 33
    invoke-virtual {p0, v0}, Lcom/reandroid/archive/block/BottomBlock;->add(Lcom/reandroid/arsc/base/Block;)Z

    goto :goto_0

    :cond_0
    return-void
.end method
