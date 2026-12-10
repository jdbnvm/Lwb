.class public abstract Lcom/reandroid/dex/id/IdItem;
.super Lcom/reandroid/dex/common/SectionItem;
.source "IdItem.java"

# interfaces
.implements Lcom/reandroid/dex/smali/SmaliFormat;
.implements Lcom/reandroid/arsc/base/BlockRefresh;
.implements Lcom/reandroid/dex/common/EditableItem;
.implements Lcom/reandroid/dex/key/KeyReference;
.implements Lcom/reandroid/dex/base/FixedSizeBlock;
.implements Lcom/reandroid/dex/common/IdUsageIterator;


# direct methods
.method constructor <init>(I)V
    .locals 0

    .line 37
    invoke-direct {p0, p1}, Lcom/reandroid/dex/common/SectionItem;-><init>(I)V

    return-void
.end method


# virtual methods
.method abstract cacheItems()V
.end method

.method public getIdx()I
    .locals 0

    .line 61
    invoke-virtual {p0}, Lcom/reandroid/dex/id/IdItem;->getIndex()I

    move-result p0

    return p0
.end method

.method public abstract getKey()Lcom/reandroid/dex/key/Key;
.end method

.method public abstract getSectionType()Lcom/reandroid/dex/sections/SectionType;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/reandroid/dex/sections/SectionType<",
            "+",
            "Lcom/reandroid/dex/id/IdItem;",
            ">;"
        }
    .end annotation
.end method

.method public onReadBytes(Lcom/reandroid/arsc/io/BlockReader;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 65
    invoke-super {p0, p1}, Lcom/reandroid/dex/common/SectionItem;->onReadBytes(Lcom/reandroid/arsc/io/BlockReader;)V

    .line 66
    invoke-virtual {p0}, Lcom/reandroid/dex/id/IdItem;->cacheItems()V

    return-void
.end method

.method public removeSelf()V
    .locals 1

    .line 50
    const-class v0, Lcom/reandroid/dex/base/BlockListArray;

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/id/IdItem;->getParentInstance(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/dex/base/BlockListArray;

    if-eqz v0, :cond_0

    .line 52
    invoke-virtual {v0, p0}, Lcom/reandroid/dex/base/BlockListArray;->remove(Lcom/reandroid/arsc/base/Block;)Z

    const/4 v0, 0x0

    .line 53
    invoke-virtual {p0, v0}, Lcom/reandroid/dex/id/IdItem;->setParent(Lcom/reandroid/arsc/base/Block;)V

    const/4 v0, -0x1

    .line 54
    invoke-virtual {p0, v0}, Lcom/reandroid/dex/id/IdItem;->setIndex(I)V

    :cond_0
    return-void
.end method

.method public abstract setKey(Lcom/reandroid/dex/key/Key;)V
.end method

.method public abstract usedIds()Ljava/util/Iterator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/id/IdItem;",
            ">;"
        }
    .end annotation
.end method
