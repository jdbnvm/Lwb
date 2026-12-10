.class public Lcom/reandroid/dex/sections/SectionArray;
.super Lcom/reandroid/dex/base/BlockListArray;
.source "SectionArray.java"

# interfaces
.implements Lcom/reandroid/dex/common/FullRefresh;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Lcom/reandroid/dex/common/SectionItem;",
        ">",
        "Lcom/reandroid/dex/base/BlockListArray<",
        "TT;>;",
        "Lcom/reandroid/dex/common/FullRefresh;"
    }
.end annotation


# direct methods
.method public constructor <init>(Lcom/reandroid/dex/base/IntegerPair;Lcom/reandroid/arsc/base/Creator;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/base/IntegerPair;",
            "Lcom/reandroid/arsc/base/Creator<",
            "TT;>;)V"
        }
    .end annotation

    .line 28
    invoke-direct {p0, p1, p2}, Lcom/reandroid/dex/base/BlockListArray;-><init>(Lcom/reandroid/dex/base/IntegerPair;Lcom/reandroid/arsc/base/Creator;)V

    return-void
.end method

.method private notifyBeforeRemoved(Lcom/reandroid/dex/common/SectionItem;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)V"
        }
    .end annotation

    .line 82
    invoke-virtual {p0}, Lcom/reandroid/dex/sections/SectionArray;->getParentSection()Lcom/reandroid/dex/sections/Section;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 84
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/sections/Section;->onRemoving(Lcom/reandroid/dex/common/SectionItem;)V

    .line 86
    :cond_0
    invoke-virtual {p1}, Lcom/reandroid/dex/common/SectionItem;->onRemovedInternal()V

    return-void
.end method


# virtual methods
.method public clear()V
    .locals 0

    .line 94
    invoke-virtual {p0}, Lcom/reandroid/dex/sections/SectionArray;->clearChildes()V

    .line 95
    invoke-virtual {p0}, Lcom/reandroid/dex/sections/SectionArray;->destroy()V

    return-void
.end method

.method getParentSection()Lcom/reandroid/dex/sections/Section;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/reandroid/dex/sections/Section<",
            "TT;>;"
        }
    .end annotation

    .line 90
    const-class v0, Lcom/reandroid/dex/sections/Section;

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/sections/SectionArray;->getParentInstance(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/sections/Section;

    return-object p0
.end method

.method public bridge synthetic onPreRemove(Lcom/reandroid/arsc/base/Block;)V
    .locals 0

    .line 25
    check-cast p1, Lcom/reandroid/dex/common/SectionItem;

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/sections/SectionArray;->onPreRemove(Lcom/reandroid/dex/common/SectionItem;)V

    return-void
.end method

.method public onPreRemove(Lcom/reandroid/dex/common/SectionItem;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)V"
        }
    .end annotation

    .line 78
    invoke-direct {p0, p1}, Lcom/reandroid/dex/sections/SectionArray;->notifyBeforeRemoved(Lcom/reandroid/dex/common/SectionItem;)V

    .line 79
    invoke-super {p0, p1}, Lcom/reandroid/dex/base/BlockListArray;->onPreRemove(Lcom/reandroid/arsc/base/Block;)V

    return-void
.end method

.method public refreshFull()V
    .locals 1

    .line 33
    invoke-virtual {p0}, Lcom/reandroid/dex/sections/SectionArray;->getFirst()Lcom/reandroid/arsc/base/Block;

    move-result-object v0

    instance-of v0, v0, Lcom/reandroid/dex/common/FullRefresh;

    if-eqz v0, :cond_0

    .line 36
    invoke-virtual {p0}, Lcom/reandroid/dex/sections/SectionArray;->iterator()Ljava/util/Iterator;

    move-result-object p0

    .line 37
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 38
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/dex/common/FullRefresh;

    .line 39
    invoke-interface {v0}, Lcom/reandroid/dex/common/FullRefresh;->refreshFull()V

    goto :goto_0

    :cond_0
    return-void
.end method

.method updatePositionedItemOffsets(I)I
    .locals 7

    .line 44
    invoke-virtual {p0}, Lcom/reandroid/dex/sections/SectionArray;->getCount()I

    move-result v0

    .line 45
    invoke-virtual {p0}, Lcom/reandroid/dex/sections/SectionArray;->getCountAndOffset()Lcom/reandroid/dex/base/IntegerPair;

    move-result-object v1

    invoke-interface {v1}, Lcom/reandroid/dex/base/IntegerPair;->getFirst()Lcom/reandroid/arsc/item/IntegerReference;

    move-result-object v1

    invoke-interface {v1, v0}, Lcom/reandroid/arsc/item/IntegerReference;->set(I)V

    .line 46
    invoke-virtual {p0}, Lcom/reandroid/dex/sections/SectionArray;->getFirst()Lcom/reandroid/arsc/base/Block;

    move-result-object v1

    instance-of v1, v1, Lcom/reandroid/dex/base/PositionedItem;

    if-nez v1, :cond_0

    return p1

    :cond_0
    const/4 v1, 0x0

    const/4 v2, 0x0

    move v3, v1

    move-object v4, v2

    :goto_0
    if-ge v3, v0, :cond_6

    .line 51
    invoke-virtual {p0, v3}, Lcom/reandroid/dex/sections/SectionArray;->get(I)Lcom/reandroid/arsc/base/Block;

    move-result-object v5

    check-cast v5, Lcom/reandroid/dex/common/SectionItem;

    if-nez v5, :cond_1

    move-object v4, v2

    goto :goto_2

    .line 57
    :cond_1
    instance-of v6, v5, Lcom/reandroid/dex/base/PositionAlignedItem;

    if-eqz v6, :cond_3

    .line 58
    move-object v6, v5

    check-cast v6, Lcom/reandroid/dex/base/PositionAlignedItem;

    invoke-interface {v6}, Lcom/reandroid/dex/base/PositionAlignedItem;->getPositionAlign()Lcom/reandroid/dex/base/DexPositionAlign;

    move-result-object v6

    if-eqz v6, :cond_2

    .line 60
    invoke-virtual {v6, v1}, Lcom/reandroid/dex/base/DexPositionAlign;->setSize(I)V

    :cond_2
    if-eqz v4, :cond_4

    .line 63
    invoke-virtual {v4, p1}, Lcom/reandroid/dex/base/DexPositionAlign;->align(I)I

    .line 64
    invoke-virtual {v4}, Lcom/reandroid/dex/base/DexPositionAlign;->size()I

    move-result v4

    add-int/2addr p1, v4

    goto :goto_1

    :cond_3
    move-object v6, v2

    :cond_4
    :goto_1
    add-int/lit8 v4, v0, -0x1

    if-ne v3, v4, :cond_5

    .line 68
    move-object v4, v5

    check-cast v4, Lcom/reandroid/dex/base/PositionedItem;

    invoke-interface {v4}, Lcom/reandroid/dex/base/PositionedItem;->removeLastAlign()V

    .line 70
    :cond_5
    move-object v4, v5

    check-cast v4, Lcom/reandroid/dex/base/PositionedItem;

    invoke-interface {v4, p1}, Lcom/reandroid/dex/base/PositionedItem;->setPosition(I)V

    .line 71
    invoke-virtual {v5}, Lcom/reandroid/dex/common/SectionItem;->countBytes()I

    move-result v4

    add-int/2addr p1, v4

    move-object v4, v6

    :goto_2
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_6
    return p1
.end method
