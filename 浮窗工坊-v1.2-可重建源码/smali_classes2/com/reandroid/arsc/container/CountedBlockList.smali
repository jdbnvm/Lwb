.class public Lcom/reandroid/arsc/container/CountedBlockList;
.super Lcom/reandroid/arsc/container/BlockList;
.source "CountedBlockList.java"

# interfaces
.implements Lcom/reandroid/arsc/base/DirectStreamReader;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Lcom/reandroid/arsc/base/Block;",
        ">",
        "Lcom/reandroid/arsc/container/BlockList<",
        "TT;>;",
        "Lcom/reandroid/arsc/base/DirectStreamReader;"
    }
.end annotation


# instance fields
.field private final countReference:Lcom/reandroid/arsc/item/IntegerReference;


# direct methods
.method public constructor <init>(Lcom/reandroid/arsc/base/Creator;Lcom/reandroid/arsc/item/IntegerReference;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/arsc/base/Creator<",
            "+TT;>;",
            "Lcom/reandroid/arsc/item/IntegerReference;",
            ")V"
        }
    .end annotation

    .line 33
    invoke-direct {p0, p1}, Lcom/reandroid/arsc/container/BlockList;-><init>(Lcom/reandroid/arsc/base/Creator;)V

    .line 34
    iput-object p2, p0, Lcom/reandroid/arsc/container/CountedBlockList;->countReference:Lcom/reandroid/arsc/item/IntegerReference;

    return-void
.end method


# virtual methods
.method public getCountReference()Lcom/reandroid/arsc/item/IntegerReference;
    .locals 0

    .line 38
    iget-object p0, p0, Lcom/reandroid/arsc/container/CountedBlockList;->countReference:Lcom/reandroid/arsc/item/IntegerReference;

    return-object p0
.end method

.method protected onReadBytes(Lcom/reandroid/arsc/io/BlockReader;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 53
    invoke-virtual {p0}, Lcom/reandroid/arsc/container/CountedBlockList;->getCountReference()Lcom/reandroid/arsc/item/IntegerReference;

    move-result-object v0

    invoke-interface {v0}, Lcom/reandroid/arsc/item/IntegerReference;->get()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/container/CountedBlockList;->setSize(I)V

    .line 54
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/container/CountedBlockList;->readChildes(Lcom/reandroid/arsc/io/BlockReader;)V

    return-void
.end method

.method protected onRefreshed()V
    .locals 0

    .line 43
    invoke-virtual {p0}, Lcom/reandroid/arsc/container/CountedBlockList;->updateCountReference()V

    .line 44
    invoke-super {p0}, Lcom/reandroid/arsc/container/BlockList;->onRefreshed()V

    return-void
.end method

.method public readBytes(Ljava/io/InputStream;)I
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/ClassCastException;
        }
    .end annotation

    .line 59
    invoke-virtual {p0}, Lcom/reandroid/arsc/container/CountedBlockList;->getCountReference()Lcom/reandroid/arsc/item/IntegerReference;

    move-result-object v0

    invoke-interface {v0}, Lcom/reandroid/arsc/item/IntegerReference;->get()I

    move-result v0

    .line 60
    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/container/CountedBlockList;->setSize(I)V

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    if-ge v1, v0, :cond_0

    .line 63
    invoke-virtual {p0, v1}, Lcom/reandroid/arsc/container/CountedBlockList;->get(I)Lcom/reandroid/arsc/base/Block;

    move-result-object v3

    check-cast v3, Lcom/reandroid/arsc/base/DirectStreamReader;

    invoke-interface {v3, p1}, Lcom/reandroid/arsc/base/DirectStreamReader;->readBytes(Ljava/io/InputStream;)I

    move-result v3

    add-int/2addr v2, v3

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return v2
.end method

.method protected updateCountReference()V
    .locals 1

    .line 48
    invoke-virtual {p0}, Lcom/reandroid/arsc/container/CountedBlockList;->getCountReference()Lcom/reandroid/arsc/item/IntegerReference;

    move-result-object v0

    invoke-virtual {p0}, Lcom/reandroid/arsc/container/CountedBlockList;->size()I

    move-result p0

    invoke-interface {v0, p0}, Lcom/reandroid/arsc/item/IntegerReference;->set(I)V

    return-void
.end method
