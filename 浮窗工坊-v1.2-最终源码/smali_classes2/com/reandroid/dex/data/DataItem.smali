.class public Lcom/reandroid/dex/data/DataItem;
.super Lcom/reandroid/dex/common/SectionItemContainer;
.source "DataItem.java"

# interfaces
.implements Lcom/reandroid/dex/base/PositionedItem;
.implements Lcom/reandroid/arsc/base/OffsetSupplier;
.implements Lcom/reandroid/dex/base/OffsetReceiver;
.implements Lcom/reandroid/dex/key/KeyItem;
.implements Lcom/reandroid/dex/common/IdUsageIterator;


# instance fields
.field private mShared:Z

.field private mUniqueUser:Lcom/reandroid/arsc/base/Block;


# direct methods
.method public constructor <init>(I)V
    .locals 0

    .line 43
    invoke-direct {p0, p1}, Lcom/reandroid/dex/common/SectionItemContainer;-><init>(I)V

    return-void
.end method


# virtual methods
.method public addUniqueUser(Lcom/reandroid/arsc/base/Block;)V
    .locals 1

    if-eqz p1, :cond_1

    .line 86
    iget-boolean v0, p0, Lcom/reandroid/dex/data/DataItem;->mShared:Z

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/reandroid/dex/data/DataItem;->mUniqueUser:Lcom/reandroid/arsc/base/Block;

    if-eq p1, v0, :cond_1

    if-eq p1, p0, :cond_1

    if-eqz v0, :cond_0

    const/4 p1, 0x1

    .line 90
    iput-boolean p1, p0, Lcom/reandroid/dex/data/DataItem;->mShared:Z

    return-void

    .line 92
    :cond_0
    iput-object p1, p0, Lcom/reandroid/dex/data/DataItem;->mUniqueUser:Lcom/reandroid/arsc/base/Block;

    :cond_1
    return-void
.end method

.method public copyFrom(Lcom/reandroid/dex/data/DataItem;)V
    .locals 1

    if-nez p1, :cond_0

    return-void

    .line 63
    :cond_0
    instance-of v0, p0, Lcom/reandroid/dex/key/KeyReference;

    if-eqz v0, :cond_1

    .line 64
    check-cast p0, Lcom/reandroid/dex/key/KeyReference;

    .line 65
    check-cast p1, Lcom/reandroid/dex/key/KeyReference;

    invoke-interface {p1}, Lcom/reandroid/dex/key/KeyReference;->getKey()Lcom/reandroid/dex/key/Key;

    move-result-object p1

    invoke-interface {p0, p1}, Lcom/reandroid/dex/key/KeyReference;->setKey(Lcom/reandroid/dex/key/Key;)V

    return-void

    .line 68
    :cond_1
    new-instance v0, Lcom/reandroid/arsc/io/BlockReader;

    invoke-virtual {p1}, Lcom/reandroid/dex/data/DataItem;->getBytes()[B

    move-result-object p1

    invoke-direct {v0, p1}, Lcom/reandroid/arsc/io/BlockReader;-><init>([B)V

    .line 70
    :try_start_0
    invoke-virtual {p0, v0}, Lcom/reandroid/dex/data/DataItem;->readBytes(Lcom/reandroid/arsc/io/BlockReader;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p0

    .line 72
    new-instance p1, Ljava/lang/RuntimeException;

    invoke-direct {p1, p0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw p1
.end method

.method public getKey()Lcom/reandroid/dex/key/Key;
    .locals 0

    const/4 p0, 0x0

    return-object p0
.end method

.method public isSharedItem()Z
    .locals 0

    .line 76
    iget-boolean p0, p0, Lcom/reandroid/dex/data/DataItem;->mShared:Z

    return p0
.end method

.method public isSharedItem(Lcom/reandroid/arsc/base/Block;)Z
    .locals 2

    .line 79
    invoke-virtual {p0}, Lcom/reandroid/dex/data/DataItem;->isSharedItem()Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    return v1

    .line 82
    :cond_0
    iget-object p0, p0, Lcom/reandroid/dex/data/DataItem;->mUniqueUser:Lcom/reandroid/arsc/base/Block;

    if-eqz p0, :cond_1

    if-eqz p1, :cond_1

    if-eq p0, p1, :cond_1

    return v1

    :cond_1
    const/4 p0, 0x0

    return p0
.end method

.method protected onRefreshed()V
    .locals 1

    .line 118
    invoke-super {p0}, Lcom/reandroid/dex/common/SectionItemContainer;->onRefreshed()V

    .line 119
    iget-object v0, p0, Lcom/reandroid/dex/data/DataItem;->mUniqueUser:Lcom/reandroid/arsc/base/Block;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/reandroid/arsc/base/Block;->getParent()Lcom/reandroid/arsc/base/Block;

    move-result-object v0

    if-nez v0, :cond_0

    const/4 v0, 0x0

    .line 120
    iput-object v0, p0, Lcom/reandroid/dex/data/DataItem;->mUniqueUser:Lcom/reandroid/arsc/base/Block;

    :cond_0
    return-void
.end method

.method public removeLastAlign()V
    .locals 0

    return-void
.end method

.method public removeSelf()V
    .locals 1

    .line 98
    invoke-virtual {p0}, Lcom/reandroid/dex/data/DataItem;->getParent()Lcom/reandroid/arsc/base/Block;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    .line 102
    :cond_0
    check-cast v0, Lcom/reandroid/arsc/container/BlockList;

    .line 103
    invoke-virtual {v0, p0}, Lcom/reandroid/arsc/container/BlockList;->remove(Lcom/reandroid/arsc/base/Block;)Z

    const/4 v0, 0x0

    .line 104
    invoke-virtual {p0, v0}, Lcom/reandroid/dex/data/DataItem;->setPosition(I)V

    const/4 v0, 0x0

    .line 105
    iput-object v0, p0, Lcom/reandroid/dex/data/DataItem;->mUniqueUser:Lcom/reandroid/arsc/base/Block;

    return-void
.end method

.method public setReplace(Lcom/reandroid/dex/common/SectionItem;)V
    .locals 0

    .line 53
    invoke-super {p0, p1}, Lcom/reandroid/dex/common/SectionItemContainer;->setReplace(Lcom/reandroid/dex/common/SectionItem;)V

    .line 54
    invoke-virtual {p0}, Lcom/reandroid/dex/data/DataItem;->getReplace()Lcom/reandroid/dex/common/SectionItem;

    move-result-object p1

    if-eqz p1, :cond_0

    if-eq p1, p0, :cond_0

    .line 56
    check-cast p1, Lcom/reandroid/dex/data/DataItem;

    iget-object p0, p0, Lcom/reandroid/dex/data/DataItem;->mUniqueUser:Lcom/reandroid/arsc/base/Block;

    invoke-virtual {p1, p0}, Lcom/reandroid/dex/data/DataItem;->addUniqueUser(Lcom/reandroid/arsc/base/Block;)V

    :cond_0
    return-void
.end method

.method public usedIds()Ljava/util/Iterator;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/id/IdItem;",
            ">;"
        }
    .end annotation

    .line 48
    invoke-static {}, Lcom/reandroid/utils/collection/EmptyIterator;->of()Lcom/reandroid/utils/collection/EmptyIterator;

    move-result-object p0

    return-object p0
.end method
