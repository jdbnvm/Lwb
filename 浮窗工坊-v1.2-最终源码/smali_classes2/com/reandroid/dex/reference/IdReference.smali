.class public interface abstract Lcom/reandroid/dex/reference/IdReference;
.super Ljava/lang/Object;
.source "IdReference.java"

# interfaces
.implements Lcom/reandroid/dex/reference/DexReference;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Lcom/reandroid/dex/id/IdItem;",
        ">",
        "Ljava/lang/Object;",
        "Lcom/reandroid/dex/reference/DexReference<",
        "TT;>;"
    }
.end annotation


# virtual methods
.method public checkNonNullItem(Lcom/reandroid/dex/id/IdItem;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)V"
        }
    .end annotation

    if-eqz p1, :cond_0

    return-void

    .line 32
    :cond_0
    new-instance p1, Ljava/lang/NullPointerException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Null item for: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-interface {p0}, Lcom/reandroid/dex/reference/IdReference;->getSectionType()Lcom/reandroid/dex/sections/SectionType;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/sections/SectionType;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public checkNonNullItem(Lcom/reandroid/dex/id/IdItem;I)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;I)V"
        }
    .end annotation

    if-eqz p1, :cond_0

    return-void

    .line 37
    :cond_0
    new-instance p1, Ljava/lang/NullPointerException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Null item ("

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v0, ")"

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-interface {p0}, Lcom/reandroid/dex/reference/IdReference;->getSectionType()Lcom/reandroid/dex/sections/SectionType;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/sections/SectionType;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public editInternal(Lcom/reandroid/arsc/base/Block;)V
    .locals 0

    .line 25
    invoke-interface {p0}, Lcom/reandroid/dex/reference/IdReference;->getItem()Lcom/reandroid/dex/common/SectionItem;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/id/IdItem;

    if-eqz p0, :cond_0

    .line 27
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/id/IdItem;->editInternal(Lcom/reandroid/arsc/base/Block;)V

    :cond_0
    return-void
.end method
