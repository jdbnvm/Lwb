.class public Lcom/reandroid/arsc/container/ExpandableBlockContainer;
.super Lcom/reandroid/arsc/base/BlockContainer;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/reandroid/arsc/base/BlockContainer<",
        "Lcom/reandroid/arsc/base/Block;",
        ">;"
    }
.end annotation


# instance fields
.field private mChildes:[Lcom/reandroid/arsc/base/Block;

.field private mCursor:I


# direct methods
.method public constructor <init>(I)V
    .locals 0

    invoke-direct {p0}, Lcom/reandroid/arsc/base/BlockContainer;-><init>()V

    new-array p1, p1, [Lcom/reandroid/arsc/base/Block;

    iput-object p1, p0, Lcom/reandroid/arsc/container/ExpandableBlockContainer;->mChildes:[Lcom/reandroid/arsc/base/Block;

    return-void
.end method

.method private ensureCount(I)V
    .locals 3

    invoke-virtual {p0}, Lcom/reandroid/arsc/container/ExpandableBlockContainer;->getChildesCount()I

    move-result v0

    if-le p1, v0, :cond_0

    iget-object v0, p0, Lcom/reandroid/arsc/container/ExpandableBlockContainer;->mChildes:[Lcom/reandroid/arsc/base/Block;

    new-array p1, p1, [Lcom/reandroid/arsc/base/Block;

    iput-object p1, p0, Lcom/reandroid/arsc/container/ExpandableBlockContainer;->mChildes:[Lcom/reandroid/arsc/base/Block;

    const/4 p1, 0x0

    :goto_0
    array-length v1, v0

    if-ge p1, v1, :cond_0

    iget-object v1, p0, Lcom/reandroid/arsc/container/ExpandableBlockContainer;->mChildes:[Lcom/reandroid/arsc/base/Block;

    aget-object v2, v0, p1

    aput-object v2, v1, p1

    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method


# virtual methods
.method public final addChild(Lcom/reandroid/arsc/base/Block;)V
    .locals 2

    if-nez p1, :cond_0

    return-void

    :cond_0
    iget v0, p0, Lcom/reandroid/arsc/container/ExpandableBlockContainer;->mCursor:I

    add-int/lit8 v1, v0, 0x1

    invoke-direct {p0, v1}, Lcom/reandroid/arsc/container/ExpandableBlockContainer;->ensureCount(I)V

    iget-object v1, p0, Lcom/reandroid/arsc/container/ExpandableBlockContainer;->mChildes:[Lcom/reandroid/arsc/base/Block;

    aput-object p1, v1, v0

    invoke-virtual {p1, v0}, Lcom/reandroid/arsc/base/Block;->setIndex(I)V

    invoke-virtual {p1, p0}, Lcom/reandroid/arsc/base/Block;->setParent(Lcom/reandroid/arsc/base/Block;)V

    iget p1, p0, Lcom/reandroid/arsc/container/ExpandableBlockContainer;->mCursor:I

    add-int/lit8 p1, p1, 0x1

    iput p1, p0, Lcom/reandroid/arsc/container/ExpandableBlockContainer;->mCursor:I

    return-void
.end method

.method public final getChildes()[Lcom/reandroid/arsc/base/Block;
    .locals 0

    iget-object p0, p0, Lcom/reandroid/arsc/container/ExpandableBlockContainer;->mChildes:[Lcom/reandroid/arsc/base/Block;

    return-object p0
.end method

.method public final getChildesCount()I
    .locals 0

    iget-object p0, p0, Lcom/reandroid/arsc/container/ExpandableBlockContainer;->mChildes:[Lcom/reandroid/arsc/base/Block;

    array-length p0, p0

    return p0
.end method

.method protected onRefreshed()V
    .locals 0

    return-void
.end method
