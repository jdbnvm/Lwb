.class Lcom/reandroid/dex/model/DexFileLayoutController;
.super Ljava/lang/Object;
.source "DexFileLayoutController.java"

# interfaces
.implements Lcom/reandroid/dex/sections/DexContainerBlock$LayoutBlockChangedListener;
.implements Lcom/reandroid/common/ArraySupplier;
.implements Ljava/lang/Iterable;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/reandroid/dex/sections/DexContainerBlock$LayoutBlockChangedListener;",
        "Lcom/reandroid/common/ArraySupplier<",
        "Lcom/reandroid/dex/model/DexLayout;",
        ">;",
        "Ljava/lang/Iterable<",
        "Lcom/reandroid/dex/model/DexLayout;",
        ">;"
    }
.end annotation


# instance fields
.field private final dexFile:Lcom/reandroid/dex/model/DexFile;

.field private final dexLayoutList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/reandroid/dex/model/DexLayout;",
            ">;"
        }
    .end annotation
.end field

.field private sortRequired:Z


# direct methods
.method public constructor <init>(Lcom/reandroid/dex/model/DexFile;)V
    .locals 0

    .line 35
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 36
    iput-object p1, p0, Lcom/reandroid/dex/model/DexFileLayoutController;->dexFile:Lcom/reandroid/dex/model/DexFile;

    .line 37
    new-instance p1, Lcom/reandroid/utils/collection/ArrayCollection;

    invoke-direct {p1}, Lcom/reandroid/utils/collection/ArrayCollection;-><init>()V

    iput-object p1, p0, Lcom/reandroid/dex/model/DexFileLayoutController;->dexLayoutList:Ljava/util/List;

    return-void
.end method

.method private get(Lcom/reandroid/dex/sections/DexLayoutBlock;)Lcom/reandroid/dex/model/DexLayout;
    .locals 4

    if-nez p1, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 57
    :cond_0
    invoke-virtual {p1}, Lcom/reandroid/dex/sections/DexLayoutBlock;->getIndex()I

    move-result v0

    .line 58
    iget-object v1, p0, Lcom/reandroid/dex/model/DexFileLayoutController;->dexLayoutList:Ljava/util/List;

    if-lez v0, :cond_1

    .line 59
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v2

    if-ge v0, v2, :cond_1

    .line 60
    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/dex/model/DexLayout;

    if-eqz v0, :cond_1

    .line 61
    invoke-virtual {v0}, Lcom/reandroid/dex/model/DexLayout;->getDexLayoutBlock()Lcom/reandroid/dex/sections/DexLayoutBlock;

    move-result-object v2

    if-ne v2, p1, :cond_1

    return-object v0

    .line 65
    :cond_1
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_2
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/reandroid/dex/model/DexLayout;

    .line 66
    invoke-virtual {v2}, Lcom/reandroid/dex/model/DexLayout;->getDexLayoutBlock()Lcom/reandroid/dex/sections/DexLayoutBlock;

    move-result-object v3

    if-ne p1, v3, :cond_2

    const/4 p1, 0x1

    .line 67
    iput-boolean p1, p0, Lcom/reandroid/dex/model/DexFileLayoutController;->sortRequired:Z

    return-object v2

    .line 71
    :cond_3
    new-instance v0, Lcom/reandroid/dex/model/DexLayout;

    iget-object p0, p0, Lcom/reandroid/dex/model/DexFileLayoutController;->dexFile:Lcom/reandroid/dex/model/DexFile;

    invoke-direct {v0, p0, p1}, Lcom/reandroid/dex/model/DexLayout;-><init>(Lcom/reandroid/dex/model/DexFile;Lcom/reandroid/dex/sections/DexLayoutBlock;)V

    .line 72
    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-object v0
.end method

.method private getContainerBlock()Lcom/reandroid/dex/sections/DexContainerBlock;
    .locals 0

    .line 76
    iget-object p0, p0, Lcom/reandroid/dex/model/DexFileLayoutController;->dexFile:Lcom/reandroid/dex/model/DexFile;

    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexFile;->getContainerBlock()Lcom/reandroid/dex/sections/DexContainerBlock;

    move-result-object p0

    return-object p0
.end method

.method static synthetic lambda$refreshController$0(Lcom/reandroid/dex/model/DexLayout;Lcom/reandroid/dex/model/DexLayout;)I
    .locals 0

    .line 91
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexLayout;->getIndex()I

    move-result p0

    .line 92
    invoke-virtual {p1}, Lcom/reandroid/dex/model/DexLayout;->getIndex()I

    move-result p1

    .line 91
    invoke-static {p0, p1}, Lcom/reandroid/utils/CompareUtil;->compare(II)I

    move-result p0

    return p0
.end method


# virtual methods
.method public get(I)Lcom/reandroid/dex/model/DexLayout;
    .locals 1

    .line 46
    invoke-direct {p0}, Lcom/reandroid/dex/model/DexFileLayoutController;->getContainerBlock()Lcom/reandroid/dex/sections/DexContainerBlock;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/reandroid/dex/sections/DexContainerBlock;->get(I)Lcom/reandroid/arsc/base/Block;

    move-result-object p1

    check-cast p1, Lcom/reandroid/dex/sections/DexLayoutBlock;

    invoke-direct {p0, p1}, Lcom/reandroid/dex/model/DexFileLayoutController;->get(Lcom/reandroid/dex/sections/DexLayoutBlock;)Lcom/reandroid/dex/model/DexLayout;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic get(I)Ljava/lang/Object;
    .locals 0

    .line 28
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/model/DexFileLayoutController;->get(I)Lcom/reandroid/dex/model/DexLayout;

    move-result-object p0

    return-object p0
.end method

.method public getCount()I
    .locals 0

    .line 50
    invoke-direct {p0}, Lcom/reandroid/dex/model/DexFileLayoutController;->getContainerBlock()Lcom/reandroid/dex/sections/DexContainerBlock;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/sections/DexContainerBlock;->size()I

    move-result p0

    return p0
.end method

.method public iterator()Ljava/util/Iterator;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/model/DexLayout;",
            ">;"
        }
    .end annotation

    .line 42
    invoke-static {p0}, Lcom/reandroid/utils/collection/ArraySupplierIterator;->of(Lcom/reandroid/common/ArraySupplier;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public onLayoutAdded(Lcom/reandroid/dex/sections/DexLayoutBlock;)V
    .locals 0

    .line 109
    invoke-direct {p0, p1}, Lcom/reandroid/dex/model/DexFileLayoutController;->get(Lcom/reandroid/dex/sections/DexLayoutBlock;)Lcom/reandroid/dex/model/DexLayout;

    return-void
.end method

.method public onLayoutRemoved(Lcom/reandroid/dex/sections/DexLayoutBlock;)V
    .locals 3

    .line 97
    iget-object p0, p0, Lcom/reandroid/dex/model/DexFileLayoutController;->dexLayoutList:Ljava/util/List;

    .line 98
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_1

    .line 100
    invoke-interface {p0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/reandroid/dex/model/DexLayout;

    .line 101
    invoke-virtual {v2}, Lcom/reandroid/dex/model/DexLayout;->getDexLayoutBlock()Lcom/reandroid/dex/sections/DexLayoutBlock;

    move-result-object v2

    if-ne v2, p1, :cond_0

    .line 102
    invoke-interface {p0, v1}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    return-void

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method public onLayoutsCleared()V
    .locals 0

    .line 113
    iget-object p0, p0, Lcom/reandroid/dex/model/DexFileLayoutController;->dexLayoutList:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->clear()V

    return-void
.end method

.method public refreshController()V
    .locals 3

    .line 79
    iget-boolean v0, p0, Lcom/reandroid/dex/model/DexFileLayoutController;->sortRequired:Z

    if-nez v0, :cond_0

    return-void

    .line 82
    :cond_0
    invoke-direct {p0}, Lcom/reandroid/dex/model/DexFileLayoutController;->getContainerBlock()Lcom/reandroid/dex/sections/DexContainerBlock;

    move-result-object v0

    .line 83
    iget-object p0, p0, Lcom/reandroid/dex/model/DexFileLayoutController;->dexLayoutList:Ljava/util/List;

    const/4 v1, 0x0

    .line 84
    :goto_0
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_2

    .line 85
    invoke-interface {p0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/reandroid/dex/model/DexLayout;

    .line 86
    invoke-virtual {v2}, Lcom/reandroid/dex/model/DexLayout;->getDexLayoutBlock()Lcom/reandroid/dex/sections/DexLayoutBlock;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/reandroid/dex/sections/DexContainerBlock;->containsExact(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_1

    .line 87
    invoke-interface {p0, v1}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    add-int/lit8 v1, v1, -0x1

    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 91
    :cond_2
    new-instance v0, Lcom/reandroid/dex/model/DexFileLayoutController$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lcom/reandroid/dex/model/DexFileLayoutController$$ExternalSyntheticLambda0;-><init>()V

    invoke-interface {p0, v0}, Ljava/util/List;->sort(Ljava/util/Comparator;)V

    return-void
.end method
