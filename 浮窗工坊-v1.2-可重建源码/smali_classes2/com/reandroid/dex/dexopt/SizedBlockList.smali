.class public Lcom/reandroid/dex/dexopt/SizedBlockList;
.super Lcom/reandroid/arsc/container/BlockList;
.source "SizedBlockList.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Lcom/reandroid/arsc/base/Block;",
        ">",
        "Lcom/reandroid/arsc/container/BlockList<",
        "TT;>;"
    }
.end annotation


# instance fields
.field private final bytesSize:Lcom/reandroid/arsc/item/IntegerReference;


# direct methods
.method public constructor <init>(Lcom/reandroid/arsc/item/IntegerReference;Lcom/reandroid/arsc/base/Creator;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/arsc/item/IntegerReference;",
            "Lcom/reandroid/arsc/base/Creator<",
            "+TT;>;)V"
        }
    .end annotation

    .line 31
    invoke-direct {p0, p2}, Lcom/reandroid/arsc/container/BlockList;-><init>(Lcom/reandroid/arsc/base/Creator;)V

    .line 32
    iput-object p1, p0, Lcom/reandroid/dex/dexopt/SizedBlockList;->bytesSize:Lcom/reandroid/arsc/item/IntegerReference;

    return-void
.end method


# virtual methods
.method protected onReadBytes(Lcom/reandroid/arsc/io/BlockReader;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 43
    iget-object v0, p0, Lcom/reandroid/dex/dexopt/SizedBlockList;->bytesSize:Lcom/reandroid/arsc/item/IntegerReference;

    invoke-interface {v0}, Lcom/reandroid/arsc/item/IntegerReference;->get()I

    move-result v0

    .line 44
    invoke-virtual {p1, v0}, Lcom/reandroid/arsc/io/BlockReader;->create(I)Lcom/reandroid/arsc/io/BlockReader;

    move-result-object v1

    .line 45
    :goto_0
    invoke-virtual {v1}, Lcom/reandroid/arsc/io/BlockReader;->isAvailable()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 46
    invoke-virtual {p0}, Lcom/reandroid/dex/dexopt/SizedBlockList;->createNext()Lcom/reandroid/arsc/base/Block;

    move-result-object v2

    invoke-virtual {v2, v1}, Lcom/reandroid/arsc/base/Block;->readBytes(Lcom/reandroid/arsc/io/BlockReader;)V

    goto :goto_0

    .line 48
    :cond_0
    invoke-virtual {p1, v0}, Lcom/reandroid/arsc/io/BlockReader;->offset(I)V

    return-void
.end method

.method protected onRefreshed()V
    .locals 1

    .line 37
    invoke-super {p0}, Lcom/reandroid/arsc/container/BlockList;->onRefreshed()V

    .line 38
    iget-object v0, p0, Lcom/reandroid/dex/dexopt/SizedBlockList;->bytesSize:Lcom/reandroid/arsc/item/IntegerReference;

    invoke-virtual {p0}, Lcom/reandroid/dex/dexopt/SizedBlockList;->countBytes()I

    move-result p0

    invoke-interface {v0, p0}, Lcom/reandroid/arsc/item/IntegerReference;->set(I)V

    return-void
.end method
