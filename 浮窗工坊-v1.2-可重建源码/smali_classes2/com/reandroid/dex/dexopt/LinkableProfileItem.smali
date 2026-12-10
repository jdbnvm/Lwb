.class public interface abstract Lcom/reandroid/dex/dexopt/LinkableProfileItem;
.super Ljava/lang/Object;
.source "LinkableProfileItem.java"


# direct methods
.method public static linkAll(Lcom/reandroid/dex/model/DexFile;Ljava/util/Iterator;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/model/DexFile;",
            "Ljava/util/Iterator<",
            "+",
            "Lcom/reandroid/dex/dexopt/LinkableProfileItem;",
            ">;)V"
        }
    .end annotation

    .line 27
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 28
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/dex/dexopt/LinkableProfileItem;

    invoke-interface {v0, p0}, Lcom/reandroid/dex/dexopt/LinkableProfileItem;->link(Lcom/reandroid/dex/model/DexFile;)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public static updateAll(Lcom/reandroid/dex/model/DexFile;Ljava/util/Iterator;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/model/DexFile;",
            "Ljava/util/Iterator<",
            "+",
            "Lcom/reandroid/dex/dexopt/LinkableProfileItem;",
            ">;)V"
        }
    .end annotation

    .line 32
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 33
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/dex/dexopt/LinkableProfileItem;

    invoke-interface {v0, p0}, Lcom/reandroid/dex/dexopt/LinkableProfileItem;->update(Lcom/reandroid/dex/model/DexFile;)V

    goto :goto_0

    :cond_0
    return-void
.end method


# virtual methods
.method public abstract link(Lcom/reandroid/dex/model/DexFile;)V
.end method

.method public abstract update(Lcom/reandroid/dex/model/DexFile;)V
.end method
