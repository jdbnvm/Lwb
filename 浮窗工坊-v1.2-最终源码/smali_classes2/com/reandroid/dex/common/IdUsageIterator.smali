.class public interface abstract Lcom/reandroid/dex/common/IdUsageIterator;
.super Ljava/lang/Object;
.source "IdUsageIterator.java"


# virtual methods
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

.method public usedKeys()Ljava/util/Iterator;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/key/Key;",
            ">;"
        }
    .end annotation

    .line 29
    new-instance v0, Lcom/reandroid/dex/common/IdUsageIterator$1;

    invoke-interface {p0}, Lcom/reandroid/dex/common/IdUsageIterator;->usedIds()Ljava/util/Iterator;

    move-result-object v1

    invoke-direct {v0, p0, v1}, Lcom/reandroid/dex/common/IdUsageIterator$1;-><init>(Lcom/reandroid/dex/common/IdUsageIterator;Ljava/util/Iterator;)V

    return-object v0
.end method

.method public uses(Lcom/reandroid/dex/id/IdItem;)Z
    .locals 0

    .line 38
    invoke-interface {p0}, Lcom/reandroid/dex/common/IdUsageIterator;->usedIds()Ljava/util/Iterator;

    move-result-object p0

    invoke-static {p0, p1}, Lcom/reandroid/utils/collection/CollectionUtil;->contains(Ljava/util/Iterator;Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public uses(Lcom/reandroid/dex/key/Key;)Z
    .locals 0

    .line 41
    invoke-interface {p0}, Lcom/reandroid/dex/common/IdUsageIterator;->usedKeys()Ljava/util/Iterator;

    move-result-object p0

    invoke-static {p0, p1}, Lcom/reandroid/utils/collection/CollectionUtil;->contains(Ljava/util/Iterator;Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method
