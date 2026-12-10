.class public Lcom/reandroid/dex/reference/TypeListReference;
.super Lcom/reandroid/dex/reference/DataItemIndirectReference;
.source "TypeListReference.java"

# interfaces
.implements Ljava/lang/Iterable;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/reandroid/dex/reference/DataItemIndirectReference<",
        "Lcom/reandroid/dex/data/TypeList;",
        ">;",
        "Ljava/lang/Iterable<",
        "Lcom/reandroid/dex/id/TypeId;",
        ">;"
    }
.end annotation


# direct methods
.method public constructor <init>(Lcom/reandroid/dex/common/SectionItem;II)V
    .locals 1

    .line 32
    sget-object v0, Lcom/reandroid/dex/sections/SectionType;->TYPE_LIST:Lcom/reandroid/dex/sections/SectionType;

    invoke-direct {p0, v0, p1, p2, p3}, Lcom/reandroid/dex/reference/DataItemIndirectReference;-><init>(Lcom/reandroid/dex/sections/SectionType;Lcom/reandroid/dex/common/SectionItem;II)V

    return-void
.end method


# virtual methods
.method public add(Lcom/reandroid/dex/key/TypeKey;)V
    .locals 2

    .line 65
    invoke-virtual {p0}, Lcom/reandroid/dex/reference/TypeListReference;->getKey()Lcom/reandroid/dex/key/TypeListKey;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 67
    invoke-virtual {v0, p1}, Lcom/reandroid/dex/key/TypeListKey;->add(Lcom/reandroid/dex/key/TypeKey;)Lcom/reandroid/dex/key/TypeListKey;

    move-result-object p1

    goto :goto_0

    :cond_0
    const/4 v0, 0x1

    .line 69
    new-array v0, v0, [Lcom/reandroid/dex/key/Key;

    const/4 v1, 0x0

    aput-object p1, v0, v1

    invoke-static {v0}, Lcom/reandroid/dex/key/TypeListKey;->create([Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/TypeListKey;

    move-result-object p1

    .line 71
    :goto_0
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/reference/TypeListReference;->setKey(Lcom/reandroid/dex/key/Key;)V

    return-void
.end method

.method public get(I)Lcom/reandroid/dex/id/TypeId;
    .locals 0

    .line 97
    invoke-virtual {p0}, Lcom/reandroid/dex/reference/TypeListReference;->getItem()Lcom/reandroid/dex/data/DataItem;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/data/TypeList;

    if-eqz p0, :cond_0

    .line 99
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/data/TypeList;->getItem(I)Lcom/reandroid/dex/id/IdItem;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/id/TypeId;

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public getForRegister(I)Lcom/reandroid/dex/id/TypeId;
    .locals 0

    .line 104
    invoke-virtual {p0}, Lcom/reandroid/dex/reference/TypeListReference;->getItem()Lcom/reandroid/dex/data/DataItem;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/data/TypeList;

    if-eqz p0, :cond_0

    .line 106
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/data/TypeList;->getTypeIdForRegister(I)Lcom/reandroid/dex/id/TypeId;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public bridge synthetic getKey()Lcom/reandroid/dex/key/Key;
    .locals 0

    .line 29
    invoke-virtual {p0}, Lcom/reandroid/dex/reference/TypeListReference;->getKey()Lcom/reandroid/dex/key/TypeListKey;

    move-result-object p0

    return-object p0
.end method

.method public getKey()Lcom/reandroid/dex/key/TypeListKey;
    .locals 0

    .line 52
    invoke-super {p0}, Lcom/reandroid/dex/reference/DataItemIndirectReference;->getKey()Lcom/reandroid/dex/key/Key;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/key/TypeListKey;

    return-object p0
.end method

.method public getType(I)Lcom/reandroid/dex/key/TypeKey;
    .locals 0

    .line 90
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/reference/TypeListReference;->get(I)Lcom/reandroid/dex/id/TypeId;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 92
    invoke-virtual {p0}, Lcom/reandroid/dex/id/TypeId;->getKey()Lcom/reandroid/dex/key/TypeKey;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public getTypeKeys()Ljava/util/Iterator;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/key/TypeKey;",
            ">;"
        }
    .end annotation

    .line 44
    invoke-virtual {p0}, Lcom/reandroid/dex/reference/TypeListReference;->getItem()Lcom/reandroid/dex/data/DataItem;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/data/TypeList;

    if-eqz p0, :cond_0

    .line 46
    invoke-virtual {p0}, Lcom/reandroid/dex/data/TypeList;->getTypeKeys()Ljava/util/Iterator;

    move-result-object p0

    return-object p0

    .line 48
    :cond_0
    invoke-static {}, Lcom/reandroid/utils/collection/EmptyIterator;->of()Lcom/reandroid/utils/collection/EmptyIterator;

    move-result-object p0

    return-object p0
.end method

.method public iterator()Ljava/util/Iterator;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/id/TypeId;",
            ">;"
        }
    .end annotation

    .line 37
    invoke-virtual {p0}, Lcom/reandroid/dex/reference/TypeListReference;->getItem()Lcom/reandroid/dex/data/DataItem;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/data/TypeList;

    if-eqz p0, :cond_0

    .line 39
    invoke-virtual {p0}, Lcom/reandroid/dex/data/TypeList;->iterator()Ljava/util/Iterator;

    move-result-object p0

    return-object p0

    .line 41
    :cond_0
    invoke-static {}, Lcom/reandroid/utils/collection/EmptyIterator;->of()Lcom/reandroid/utils/collection/EmptyIterator;

    move-result-object p0

    return-object p0
.end method

.method public remove(I)V
    .locals 1

    .line 82
    invoke-virtual {p0}, Lcom/reandroid/dex/reference/TypeListReference;->getKey()Lcom/reandroid/dex/key/TypeListKey;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    .line 86
    :cond_0
    invoke-virtual {v0, p1}, Lcom/reandroid/dex/key/TypeListKey;->remove(I)Lcom/reandroid/dex/key/TypeListKey;

    move-result-object p1

    .line 87
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/reference/TypeListReference;->setKey(Lcom/reandroid/dex/key/Key;)V

    return-void
.end method

.method public remove(Lcom/reandroid/dex/key/TypeKey;)V
    .locals 1

    .line 74
    invoke-virtual {p0}, Lcom/reandroid/dex/reference/TypeListReference;->getKey()Lcom/reandroid/dex/key/TypeListKey;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    .line 78
    :cond_0
    invoke-virtual {v0, p1}, Lcom/reandroid/dex/key/TypeListKey;->remove(Lcom/reandroid/dex/key/TypeKey;)Lcom/reandroid/dex/key/TypeListKey;

    move-result-object p1

    .line 79
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/reference/TypeListReference;->setKey(Lcom/reandroid/dex/key/Key;)V

    return-void
.end method

.method public setKey(Lcom/reandroid/dex/key/Key;)V
    .locals 1

    .line 57
    move-object v0, p1

    check-cast v0, Lcom/reandroid/dex/key/TypeListKey;

    if-eqz v0, :cond_0

    .line 58
    invoke-virtual {v0}, Lcom/reandroid/dex/key/TypeListKey;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p1, 0x0

    .line 61
    :cond_0
    invoke-super {p0, p1}, Lcom/reandroid/dex/reference/DataItemIndirectReference;->setKey(Lcom/reandroid/dex/key/Key;)V

    return-void
.end method

.method public size()I
    .locals 0

    .line 111
    invoke-virtual {p0}, Lcom/reandroid/dex/reference/TypeListReference;->getItem()Lcom/reandroid/dex/data/DataItem;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/data/TypeList;

    if-eqz p0, :cond_0

    .line 113
    invoke-virtual {p0}, Lcom/reandroid/dex/data/TypeList;->size()I

    move-result p0

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method
