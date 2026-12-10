.class public abstract Lcom/reandroid/arsc/base/BlockArray;
.super Lcom/reandroid/arsc/container/BlockList;
.source "BlockArray.java"

# interfaces
.implements Lcom/reandroid/arsc/base/Creator;
.implements Lcom/reandroid/common/ArraySupplier;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Lcom/reandroid/arsc/base/Block;",
        ">",
        "Lcom/reandroid/arsc/container/BlockList<",
        "TT;>;",
        "Lcom/reandroid/arsc/base/Creator<",
        "TT;>;",
        "Lcom/reandroid/common/ArraySupplier<",
        "TT;>;"
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 32
    invoke-direct {p0}, Lcom/reandroid/arsc/container/BlockList;-><init>()V

    .line 33
    invoke-virtual {p0, p0}, Lcom/reandroid/arsc/base/BlockArray;->setCreator(Lcom/reandroid/arsc/base/Creator;)V

    return-void
.end method

.method public constructor <init>(Lcom/reandroid/arsc/base/Creator;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/arsc/base/Creator<",
            "+TT;>;)V"
        }
    .end annotation

    .line 36
    invoke-direct {p0, p1}, Lcom/reandroid/arsc/container/BlockList;-><init>(Lcom/reandroid/arsc/base/Creator;)V

    return-void
.end method

.method static synthetic lambda$nonNullPredicate$1(Lcom/reandroid/arsc/base/Block;)Z
    .locals 0

    .line 119
    invoke-virtual {p0}, Lcom/reandroid/arsc/base/Block;->isNull()Z

    move-result p0

    xor-int/lit8 p0, p0, 0x1

    return p0
.end method

.method private nonNullPredicate()Ljava/util/function/Predicate;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/function/Predicate<",
            "-TT;>;"
        }
    .end annotation

    .line 119
    new-instance p0, Lcom/reandroid/arsc/base/BlockArray$$ExternalSyntheticLambda1;

    invoke-direct {p0}, Lcom/reandroid/arsc/base/BlockArray$$ExternalSyntheticLambda1;-><init>()V

    return-object p0
.end method

.method private nullPredicate()Ljava/util/function/Predicate;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/function/Predicate<",
            "-TT;>;"
        }
    .end annotation

    .line 116
    new-instance p0, Lcom/reandroid/arsc/base/BlockArray$$ExternalSyntheticLambda2;

    invoke-direct {p0}, Lcom/reandroid/arsc/base/BlockArray$$ExternalSyntheticLambda2;-><init>()V

    return-object p0
.end method


# virtual methods
.method public clear()V
    .locals 0

    .line 109
    invoke-super {p0}, Lcom/reandroid/arsc/container/BlockList;->clearChildes()V

    return-void
.end method

.method public final countNonNull()I
    .locals 1

    .line 68
    invoke-direct {p0}, Lcom/reandroid/arsc/base/BlockArray;->nonNullPredicate()Ljava/util/function/Predicate;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/base/BlockArray;->countIf(Ljava/util/function/Predicate;)I

    move-result p0

    return p0
.end method

.method public bridge synthetic get(I)Ljava/lang/Object;
    .locals 0

    .line 28
    invoke-super {p0, p1}, Lcom/reandroid/arsc/container/BlockList;->get(I)Lcom/reandroid/arsc/base/Block;

    move-result-object p0

    return-object p0
.end method

.method public indexOf(Ljava/lang/Object;)I
    .locals 2

    .line 72
    invoke-virtual {p0}, Lcom/reandroid/arsc/base/BlockArray;->iterator()Ljava/util/Iterator;

    move-result-object p0

    const/4 v0, 0x0

    .line 73
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 74
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/reandroid/arsc/base/Block;

    if-ne p1, v1, :cond_0

    return v0

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    const/4 p0, -0x1

    return p0
.end method

.method public iterator(Z)Ljava/util/Iterator;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(Z)",
            "Ljava/util/Iterator<",
            "TT;>;"
        }
    .end annotation

    if-eqz p1, :cond_0

    .line 97
    invoke-direct {p0}, Lcom/reandroid/arsc/base/BlockArray;->nonNullPredicate()Ljava/util/function/Predicate;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/base/BlockArray;->iterator(Ljava/util/function/Predicate;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0

    .line 99
    :cond_0
    invoke-super {p0}, Lcom/reandroid/arsc/container/BlockList;->iterator()Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public iterator(ZII)Ljava/util/Iterator;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(ZII)",
            "Ljava/util/Iterator<",
            "TT;>;"
        }
    .end annotation

    .line 102
    invoke-super {p0, p2, p3}, Lcom/reandroid/arsc/container/BlockList;->iterator(II)Ljava/util/Iterator;

    move-result-object p2

    if-eqz p1, :cond_0

    .line 104
    invoke-direct {p0}, Lcom/reandroid/arsc/base/BlockArray;->nonNullPredicate()Ljava/util/function/Predicate;

    move-result-object p0

    invoke-static {p2, p0}, Lcom/reandroid/utils/collection/FilterIterator;->of(Ljava/util/Iterator;Ljava/util/function/Predicate;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0

    :cond_0
    return-object p2
.end method

.method synthetic lambda$listItems$0$com-reandroid-arsc-base-BlockArray(Z)Ljava/util/Iterator;
    .locals 0

    .line 65
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/base/BlockArray;->iterator(Z)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public lastIndexOf(Ljava/lang/Object;)I
    .locals 3

    .line 85
    invoke-virtual {p0}, Lcom/reandroid/arsc/base/BlockArray;->iterator()Ljava/util/Iterator;

    move-result-object p0

    const/4 v0, -0x1

    const/4 v1, 0x0

    .line 86
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    .line 87
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/reandroid/arsc/base/Block;

    if-ne p1, v2, :cond_0

    move v0, v1

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return v0
.end method

.method public listItems()Ljava/lang/Iterable;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/lang/Iterable<",
            "TT;>;"
        }
    .end annotation

    const/4 v0, 0x0

    .line 62
    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/base/BlockArray;->listItems(Z)Ljava/lang/Iterable;

    move-result-object p0

    return-object p0
.end method

.method public listItems(Z)Ljava/lang/Iterable;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(Z)",
            "Ljava/lang/Iterable<",
            "TT;>;"
        }
    .end annotation

    .line 65
    new-instance v0, Lcom/reandroid/arsc/base/BlockArray$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0, p1}, Lcom/reandroid/arsc/base/BlockArray$$ExternalSyntheticLambda0;-><init>(Lcom/reandroid/arsc/base/BlockArray;Z)V

    return-object v0
.end method

.method public onPreRemove(Lcom/reandroid/arsc/base/Block;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)V"
        }
    .end annotation

    const/4 p0, 0x0

    .line 112
    invoke-virtual {p1, p0}, Lcom/reandroid/arsc/base/Block;->setParent(Lcom/reandroid/arsc/base/Block;)V

    const/4 p0, -0x1

    .line 113
    invoke-virtual {p1, p0}, Lcom/reandroid/arsc/base/Block;->setIndex(I)V

    return-void
.end method

.method protected onReadBytes(Lcom/reandroid/arsc/io/BlockReader;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 41
    invoke-super {p0, p1}, Lcom/reandroid/arsc/container/BlockList;->readChildes(Lcom/reandroid/arsc/io/BlockReader;)V

    return-void
.end method

.method public removeAllNull(I)V
    .locals 1

    .line 54
    invoke-virtual {p0}, Lcom/reandroid/arsc/base/BlockArray;->size()I

    move-result v0

    sub-int/2addr v0, p1

    if-gtz v0, :cond_0

    return-void

    .line 58
    :cond_0
    invoke-direct {p0}, Lcom/reandroid/arsc/base/BlockArray;->nullPredicate()Ljava/util/function/Predicate;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/base/BlockArray;->countFromLast(Ljava/util/function/Predicate;)I

    move-result p1

    invoke-static {v0, p1}, Lcom/reandroid/utils/NumbersUtil;->min(II)I

    move-result p1

    .line 59
    invoke-virtual {p0}, Lcom/reandroid/arsc/base/BlockArray;->size()I

    move-result v0

    sub-int/2addr v0, p1

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/base/BlockArray;->setSize(I)V

    return-void
.end method

.method public setSize(I)V
    .locals 3

    .line 46
    invoke-virtual {p0}, Lcom/reandroid/arsc/base/BlockArray;->size()I

    move-result v0

    move v1, p1

    :goto_0
    if-ge v1, v0, :cond_0

    .line 48
    invoke-virtual {p0, v1}, Lcom/reandroid/arsc/base/BlockArray;->get(I)Lcom/reandroid/arsc/base/Block;

    move-result-object v2

    invoke-virtual {p0, v2}, Lcom/reandroid/arsc/base/BlockArray;->onPreRemove(Lcom/reandroid/arsc/base/Block;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 50
    :cond_0
    invoke-super {p0, p1}, Lcom/reandroid/arsc/container/BlockList;->setSize(I)V

    return-void
.end method
