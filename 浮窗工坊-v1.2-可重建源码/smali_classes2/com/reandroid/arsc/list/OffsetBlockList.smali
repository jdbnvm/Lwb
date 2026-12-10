.class public Lcom/reandroid/arsc/list/OffsetBlockList;
.super Lcom/reandroid/arsc/container/BlockList;
.source "OffsetBlockList.java"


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
.field private final offsetReferenceList:Lcom/reandroid/arsc/list/OffsetReferenceList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/arsc/list/OffsetReferenceList<",
            "*>;"
        }
    .end annotation
.end field

.field private final start:Lcom/reandroid/arsc/item/IntegerReference;


# direct methods
.method public constructor <init>(Lcom/reandroid/arsc/item/IntegerReference;Lcom/reandroid/arsc/list/OffsetReferenceList;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/arsc/item/IntegerReference;",
            "Lcom/reandroid/arsc/list/OffsetReferenceList<",
            "*>;)V"
        }
    .end annotation

    .line 39
    invoke-direct {p0}, Lcom/reandroid/arsc/container/BlockList;-><init>()V

    .line 40
    iput-object p1, p0, Lcom/reandroid/arsc/list/OffsetBlockList;->start:Lcom/reandroid/arsc/item/IntegerReference;

    .line 41
    iput-object p2, p0, Lcom/reandroid/arsc/list/OffsetBlockList;->offsetReferenceList:Lcom/reandroid/arsc/list/OffsetReferenceList;

    return-void
.end method

.method public constructor <init>(Lcom/reandroid/arsc/item/IntegerReference;Lcom/reandroid/arsc/list/OffsetReferenceList;Lcom/reandroid/arsc/base/Creator;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/arsc/item/IntegerReference;",
            "Lcom/reandroid/arsc/list/OffsetReferenceList<",
            "*>;",
            "Lcom/reandroid/arsc/base/Creator<",
            "+TT;>;)V"
        }
    .end annotation

    .line 34
    invoke-direct {p0, p3}, Lcom/reandroid/arsc/container/BlockList;-><init>(Lcom/reandroid/arsc/base/Creator;)V

    .line 35
    iput-object p1, p0, Lcom/reandroid/arsc/list/OffsetBlockList;->start:Lcom/reandroid/arsc/item/IntegerReference;

    .line 36
    iput-object p2, p0, Lcom/reandroid/arsc/list/OffsetBlockList;->offsetReferenceList:Lcom/reandroid/arsc/list/OffsetReferenceList;

    return-void
.end method

.method private updateCountReference()V
    .locals 1

    .line 64
    invoke-virtual {p0}, Lcom/reandroid/arsc/list/OffsetBlockList;->getOffsetReferenceList()Lcom/reandroid/arsc/list/OffsetReferenceList;

    move-result-object v0

    invoke-virtual {p0}, Lcom/reandroid/arsc/list/OffsetBlockList;->size()I

    move-result p0

    invoke-virtual {v0, p0}, Lcom/reandroid/arsc/list/OffsetReferenceList;->setSize(I)V

    return-void
.end method

.method private updateStartReference()V
    .locals 2

    .line 67
    invoke-direct {p0}, Lcom/reandroid/arsc/list/OffsetBlockList;->updateCountReference()V

    .line 68
    invoke-virtual {p0}, Lcom/reandroid/arsc/list/OffsetBlockList;->getParent()Lcom/reandroid/arsc/base/Block;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 70
    invoke-virtual {p0}, Lcom/reandroid/arsc/list/OffsetBlockList;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_0

    .line 71
    invoke-virtual {v0, p0}, Lcom/reandroid/arsc/base/Block;->countUpTo(Lcom/reandroid/arsc/base/Block;)I

    move-result v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 73
    :goto_0
    invoke-virtual {p0}, Lcom/reandroid/arsc/list/OffsetBlockList;->getStart()Lcom/reandroid/arsc/item/IntegerReference;

    move-result-object p0

    invoke-interface {p0, v0}, Lcom/reandroid/arsc/item/IntegerReference;->set(I)V

    return-void
.end method


# virtual methods
.method public buildOffsetList()I
    .locals 6

    .line 76
    invoke-direct {p0}, Lcom/reandroid/arsc/list/OffsetBlockList;->updateStartReference()V

    .line 77
    invoke-virtual {p0}, Lcom/reandroid/arsc/list/OffsetBlockList;->getOffsetReferenceList()Lcom/reandroid/arsc/list/OffsetReferenceList;

    move-result-object v0

    .line 78
    invoke-virtual {p0}, Lcom/reandroid/arsc/list/OffsetBlockList;->size()I

    move-result v1

    .line 79
    invoke-virtual {v0, v1}, Lcom/reandroid/arsc/list/OffsetReferenceList;->setSize(I)V

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-ge v2, v1, :cond_0

    .line 82
    invoke-virtual {v0, v2}, Lcom/reandroid/arsc/list/OffsetReferenceList;->get(I)Lcom/reandroid/arsc/base/Block;

    move-result-object v4

    check-cast v4, Lcom/reandroid/arsc/item/OffsetItem;

    invoke-virtual {p0, v2}, Lcom/reandroid/arsc/list/OffsetBlockList;->get(I)Lcom/reandroid/arsc/base/Block;

    move-result-object v5

    invoke-virtual {v4, v5, v3}, Lcom/reandroid/arsc/item/OffsetItem;->updateOffset(Lcom/reandroid/arsc/base/Block;I)I

    move-result v3

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 84
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/arsc/list/OffsetBlockList;->getAlignment()Lcom/reandroid/arsc/item/AlignItem;

    move-result-object p0

    if-eqz p0, :cond_1

    .line 86
    invoke-virtual {p0, v3}, Lcom/reandroid/arsc/item/AlignItem;->align(I)I

    move-result p0

    add-int/2addr v3, p0

    :cond_1
    return v3
.end method

.method public clear()V
    .locals 0

    .line 57
    invoke-virtual {p0}, Lcom/reandroid/arsc/list/OffsetBlockList;->clearChildes()V

    return-void
.end method

.method public getAlignment()Lcom/reandroid/arsc/item/AlignItem;
    .locals 0

    const/4 p0, 0x0

    return-object p0
.end method

.method public getCountReference()Lcom/reandroid/arsc/item/IntegerReference;
    .locals 0

    .line 48
    invoke-virtual {p0}, Lcom/reandroid/arsc/list/OffsetBlockList;->getOffsetReferenceList()Lcom/reandroid/arsc/list/OffsetReferenceList;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/arsc/list/OffsetReferenceList;->getCountReference()Lcom/reandroid/arsc/item/IntegerReference;

    move-result-object p0

    return-object p0
.end method

.method public getOffsetReferenceList()Lcom/reandroid/arsc/list/OffsetReferenceList;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/reandroid/arsc/list/OffsetReferenceList<",
            "*>;"
        }
    .end annotation

    .line 51
    iget-object p0, p0, Lcom/reandroid/arsc/list/OffsetBlockList;->offsetReferenceList:Lcom/reandroid/arsc/list/OffsetReferenceList;

    return-object p0
.end method

.method public getStart()Lcom/reandroid/arsc/item/IntegerReference;
    .locals 0

    .line 45
    iget-object p0, p0, Lcom/reandroid/arsc/list/OffsetBlockList;->start:Lcom/reandroid/arsc/item/IntegerReference;

    return-object p0
.end method

.method public isEmpty()Z
    .locals 0

    .line 54
    invoke-virtual {p0}, Lcom/reandroid/arsc/list/OffsetBlockList;->size()I

    move-result p0

    if-nez p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method protected onPreRefresh()V
    .locals 0

    .line 98
    invoke-super {p0}, Lcom/reandroid/arsc/container/BlockList;->onPreRefresh()V

    .line 99
    invoke-direct {p0}, Lcom/reandroid/arsc/list/OffsetBlockList;->updateCountReference()V

    return-void
.end method

.method protected onReadBytes(Lcom/reandroid/arsc/io/BlockReader;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 120
    invoke-virtual {p0}, Lcom/reandroid/arsc/list/OffsetBlockList;->getOffsetReferenceList()Lcom/reandroid/arsc/list/OffsetReferenceList;

    move-result-object v0

    invoke-virtual {v0}, Lcom/reandroid/arsc/list/OffsetReferenceList;->size()I

    move-result v0

    if-eqz v0, :cond_0

    .line 121
    invoke-virtual {p0}, Lcom/reandroid/arsc/list/OffsetBlockList;->getStart()Lcom/reandroid/arsc/item/IntegerReference;

    move-result-object v0

    invoke-interface {v0}, Lcom/reandroid/arsc/item/IntegerReference;->get()I

    move-result v0

    .line 122
    invoke-virtual {p1, v0}, Lcom/reandroid/arsc/io/BlockReader;->seek(I)V

    .line 123
    invoke-virtual {p1}, Lcom/reandroid/arsc/io/BlockReader;->available()I

    move-result v1

    invoke-virtual {p1, v1}, Lcom/reandroid/arsc/io/BlockReader;->create(I)Lcom/reandroid/arsc/io/BlockReader;

    move-result-object v1

    .line 124
    invoke-virtual {p0, v1}, Lcom/reandroid/arsc/list/OffsetBlockList;->readChildes(Lcom/reandroid/arsc/io/BlockReader;)V

    .line 125
    invoke-virtual {v1}, Lcom/reandroid/arsc/io/BlockReader;->getPosition()I

    move-result p0

    add-int/2addr v0, p0

    .line 126
    invoke-virtual {v1}, Lcom/reandroid/arsc/io/BlockReader;->close()V

    .line 127
    invoke-virtual {p1, v0}, Lcom/reandroid/arsc/io/BlockReader;->seek(I)V

    :cond_0
    return-void
.end method

.method protected onRefreshed()V
    .locals 0

    .line 114
    invoke-super {p0}, Lcom/reandroid/arsc/container/BlockList;->onRefreshed()V

    .line 115
    invoke-virtual {p0}, Lcom/reandroid/arsc/list/OffsetBlockList;->buildOffsetList()I

    return-void
.end method

.method public readChildes(Lcom/reandroid/arsc/io/BlockReader;)V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 133
    invoke-virtual {p0}, Lcom/reandroid/arsc/list/OffsetBlockList;->getOffsetReferenceList()Lcom/reandroid/arsc/list/OffsetReferenceList;

    move-result-object v0

    .line 134
    invoke-virtual {v0}, Lcom/reandroid/arsc/list/OffsetReferenceList;->size()I

    move-result v1

    .line 135
    invoke-virtual {p0, v1}, Lcom/reandroid/arsc/list/OffsetBlockList;->setSize(I)V

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_0

    .line 137
    invoke-virtual {v0, v2}, Lcom/reandroid/arsc/list/OffsetReferenceList;->get(I)Lcom/reandroid/arsc/base/Block;

    move-result-object v3

    check-cast v3, Lcom/reandroid/arsc/item/OffsetItem;

    invoke-virtual {p0, v2}, Lcom/reandroid/arsc/list/OffsetBlockList;->get(I)Lcom/reandroid/arsc/base/Block;

    move-result-object v4

    invoke-virtual {v3, p1, v4}, Lcom/reandroid/arsc/item/OffsetItem;->readTarget(Lcom/reandroid/arsc/io/BlockReader;Lcom/reandroid/arsc/base/Block;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method protected refreshChildes()V
    .locals 3

    .line 104
    invoke-virtual {p0}, Lcom/reandroid/arsc/list/OffsetBlockList;->size()I

    move-result v0

    if-eqz v0, :cond_0

    const/4 v1, 0x0

    .line 105
    invoke-virtual {p0, v1}, Lcom/reandroid/arsc/list/OffsetBlockList;->get(I)Lcom/reandroid/arsc/base/Block;

    move-result-object v2

    instance-of v2, v2, Lcom/reandroid/arsc/base/BlockRefresh;

    if-eqz v2, :cond_0

    :goto_0
    if-ge v1, v0, :cond_0

    .line 107
    invoke-virtual {p0, v1}, Lcom/reandroid/arsc/list/OffsetBlockList;->get(I)Lcom/reandroid/arsc/base/Block;

    move-result-object v2

    check-cast v2, Lcom/reandroid/arsc/base/BlockRefresh;

    invoke-interface {v2}, Lcom/reandroid/arsc/base/BlockRefresh;->refresh()V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public setSize(IZ)V
    .locals 0

    const/4 p2, 0x1

    .line 93
    invoke-super {p0, p1, p2}, Lcom/reandroid/arsc/container/BlockList;->setSize(IZ)V

    return-void
.end method
