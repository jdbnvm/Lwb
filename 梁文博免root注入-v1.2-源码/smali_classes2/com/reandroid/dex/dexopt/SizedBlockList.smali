.class public Lcom/reandroid/dex/dexopt/SizedBlockList;
.super Lcom/reandroid/arsc/container/BlockList;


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

    invoke-direct {p0, p2}, Lcom/reandroid/arsc/container/BlockList;-><init>(Lcom/reandroid/arsc/base/Creator;)V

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

    iget-object v0, p0, Lcom/reandroid/dex/dexopt/SizedBlockList;->bytesSize:Lcom/reandroid/arsc/item/IntegerReference;

    invoke-interface {v0}, Lcom/reandroid/arsc/item/IntegerReference;->get()I

    move-result v0

    invoke-virtual {p1, v0}, Lcom/reandroid/arsc/io/BlockReader;->create(I)Lcom/reandroid/arsc/io/BlockReader;

    move-result-object v1

    :goto_0
    invoke-virtual {v1}, Lcom/reandroid/arsc/io/BlockReader;->isAvailable()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-virtual {p0}, Lcom/reandroid/dex/dexopt/SizedBlockList;->createNext()Lcom/reandroid/arsc/base/Block;

    move-result-object v2

    invoke-virtual {v2, v1}, Lcom/reandroid/arsc/base/Block;->readBytes(Lcom/reandroid/arsc/io/BlockReader;)V

    goto :goto_0

    :cond_0
    invoke-virtual {p1, v0}, Lcom/reandroid/arsc/io/BlockReader;->offset(I)V

    return-void
.end method

.method protected onRefreshed()V
    .locals 1

    invoke-super {p0}, Lcom/reandroid/arsc/container/BlockList;->onRefreshed()V

    iget-object v0, p0, Lcom/reandroid/dex/dexopt/SizedBlockList;->bytesSize:Lcom/reandroid/arsc/item/IntegerReference;

    invoke-virtual {p0}, Lcom/reandroid/dex/dexopt/SizedBlockList;->countBytes()I

    move-result p0

    invoke-interface {v0, p0}, Lcom/reandroid/arsc/item/IntegerReference;->set(I)V

    return-void
.end method
