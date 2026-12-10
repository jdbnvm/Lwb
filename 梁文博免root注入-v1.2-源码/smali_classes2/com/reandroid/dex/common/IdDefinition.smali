.class public interface abstract Lcom/reandroid/dex/common/IdDefinition;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/reandroid/dex/program/AccessibleProgram;
.implements Lcom/reandroid/dex/common/IdUsageIterator;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Lcom/reandroid/dex/id/IdItem;",
        ">",
        "Ljava/lang/Object;",
        "Lcom/reandroid/dex/program/AccessibleProgram;",
        "Lcom/reandroid/dex/common/IdUsageIterator;"
    }
.end annotation


# virtual methods
.method public abstract getId()Lcom/reandroid/dex/id/IdItem;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TT;"
        }
    .end annotation
.end method

.method public abstract isRemoved()Z
.end method

.method public uses(Lcom/reandroid/dex/key/Key;)Z
    .locals 4

    invoke-interface {p0}, Lcom/reandroid/dex/common/IdDefinition;->getKey()Lcom/reandroid/dex/key/ProgramKey;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    return v1

    :cond_0
    invoke-interface {p0}, Lcom/reandroid/dex/common/IdDefinition;->getId()Lcom/reandroid/dex/id/IdItem;

    move-result-object v0

    invoke-interface {p0}, Lcom/reandroid/dex/common/IdDefinition;->usedIds()Ljava/util/Iterator;

    move-result-object p0

    :cond_1
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/reandroid/dex/id/IdItem;

    invoke-virtual {v2}, Lcom/reandroid/dex/id/IdItem;->getKey()Lcom/reandroid/dex/key/Key;

    move-result-object v3

    if-eqz v3, :cond_1

    invoke-virtual {v0, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_1

    invoke-interface {v3, p1}, Lcom/reandroid/dex/key/Key;->uses(Lcom/reandroid/dex/key/Key;)Z

    move-result v2

    if-eqz v2, :cond_1

    const/4 p0, 0x1

    return p0

    :cond_2
    return v1
.end method
