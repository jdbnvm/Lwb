.class public Lcom/reandroid/arsc/list/OffsetReferenceList;
.super Lcom/reandroid/arsc/container/BlockList;
.source "OffsetReferenceList.java"

# interfaces
.implements Lcom/reandroid/arsc/base/DirectStreamReader;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Lcom/reandroid/arsc/item/OffsetItem;",
        ">",
        "Lcom/reandroid/arsc/container/BlockList<",
        "TT;>;",
        "Lcom/reandroid/arsc/base/DirectStreamReader;"
    }
.end annotation


# instance fields
.field private final countReference:Lcom/reandroid/arsc/item/IntegerReference;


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

    .line 33
    invoke-direct {p0, p2}, Lcom/reandroid/arsc/container/BlockList;-><init>(Lcom/reandroid/arsc/base/Creator;)V

    .line 34
    iput-object p1, p0, Lcom/reandroid/arsc/list/OffsetReferenceList;->countReference:Lcom/reandroid/arsc/item/IntegerReference;

    return-void
.end method


# virtual methods
.method public clear()V
    .locals 0

    .line 42
    invoke-virtual {p0}, Lcom/reandroid/arsc/list/OffsetReferenceList;->clearChildes()V

    return-void
.end method

.method public getCountReference()Lcom/reandroid/arsc/item/IntegerReference;
    .locals 0

    .line 38
    iget-object p0, p0, Lcom/reandroid/arsc/list/OffsetReferenceList;->countReference:Lcom/reandroid/arsc/item/IntegerReference;

    return-object p0
.end method

.method protected hasSimilarEntries()Z
    .locals 0

    const/4 p0, 0x1

    return p0
.end method

.method protected onReadBytes(Lcom/reandroid/arsc/io/BlockReader;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 61
    invoke-virtual {p0}, Lcom/reandroid/arsc/list/OffsetReferenceList;->getCountReference()Lcom/reandroid/arsc/item/IntegerReference;

    move-result-object v0

    invoke-interface {v0}, Lcom/reandroid/arsc/item/IntegerReference;->get()I

    move-result v0

    .line 62
    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/list/OffsetReferenceList;->setSize(I)V

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_0

    .line 64
    invoke-virtual {p0, v1}, Lcom/reandroid/arsc/list/OffsetReferenceList;->get(I)Lcom/reandroid/arsc/base/Block;

    move-result-object v2

    check-cast v2, Lcom/reandroid/arsc/item/OffsetItem;

    invoke-virtual {v2, p1}, Lcom/reandroid/arsc/item/OffsetItem;->readBytes(Lcom/reandroid/arsc/io/BlockReader;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public readBytes(Ljava/io/InputStream;)I
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 70
    invoke-virtual {p0}, Lcom/reandroid/arsc/list/OffsetReferenceList;->getCountReference()Lcom/reandroid/arsc/item/IntegerReference;

    move-result-object v0

    invoke-interface {v0}, Lcom/reandroid/arsc/item/IntegerReference;->get()I

    move-result v0

    .line 71
    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/list/OffsetReferenceList;->setSize(I)V

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    if-ge v1, v0, :cond_0

    .line 74
    invoke-virtual {p0, v1}, Lcom/reandroid/arsc/list/OffsetReferenceList;->get(I)Lcom/reandroid/arsc/base/Block;

    move-result-object v3

    check-cast v3, Lcom/reandroid/arsc/item/OffsetItem;

    invoke-virtual {v3, p1}, Lcom/reandroid/arsc/item/OffsetItem;->readBytes(Ljava/io/InputStream;)I

    move-result v3

    add-int/2addr v2, v3

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return v2
.end method

.method protected refreshChildes()V
    .locals 0

    return-void
.end method

.method public setSize(I)V
    .locals 0

    .line 46
    invoke-super {p0, p1}, Lcom/reandroid/arsc/container/BlockList;->setSize(I)V

    .line 47
    invoke-virtual {p0}, Lcom/reandroid/arsc/list/OffsetReferenceList;->getCountReference()Lcom/reandroid/arsc/item/IntegerReference;

    move-result-object p0

    invoke-interface {p0, p1}, Lcom/reandroid/arsc/item/IntegerReference;->set(I)V

    return-void
.end method
