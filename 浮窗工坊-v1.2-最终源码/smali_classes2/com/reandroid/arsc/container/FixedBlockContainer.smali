.class public Lcom/reandroid/arsc/container/FixedBlockContainer;
.super Lcom/reandroid/arsc/base/BlockContainer;
.source "FixedBlockContainer.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/reandroid/arsc/base/BlockContainer<",
        "Lcom/reandroid/arsc/base/Block;",
        ">;"
    }
.end annotation


# static fields
.field private static final EMPTY:[Lcom/reandroid/arsc/base/Block;


# instance fields
.field private final mChildes:[Lcom/reandroid/arsc/base/Block;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const/4 v0, 0x0

    .line 54
    new-array v0, v0, [Lcom/reandroid/arsc/base/Block;

    sput-object v0, Lcom/reandroid/arsc/container/FixedBlockContainer;->EMPTY:[Lcom/reandroid/arsc/base/Block;

    return-void
.end method

.method public constructor <init>(I)V
    .locals 0

    .line 26
    invoke-direct {p0}, Lcom/reandroid/arsc/base/BlockContainer;-><init>()V

    if-nez p1, :cond_0

    .line 29
    sget-object p1, Lcom/reandroid/arsc/container/FixedBlockContainer;->EMPTY:[Lcom/reandroid/arsc/base/Block;

    goto :goto_0

    .line 31
    :cond_0
    new-array p1, p1, [Lcom/reandroid/arsc/base/Block;

    .line 33
    :goto_0
    iput-object p1, p0, Lcom/reandroid/arsc/container/FixedBlockContainer;->mChildes:[Lcom/reandroid/arsc/base/Block;

    return-void
.end method


# virtual methods
.method public addChild(ILcom/reandroid/arsc/base/Block;)V
    .locals 1

    .line 36
    iget-object v0, p0, Lcom/reandroid/arsc/container/FixedBlockContainer;->mChildes:[Lcom/reandroid/arsc/base/Block;

    aput-object p2, v0, p1

    if-eqz p2, :cond_0

    .line 38
    invoke-virtual {p2, p1}, Lcom/reandroid/arsc/base/Block;->setIndex(I)V

    .line 39
    invoke-virtual {p2, p0}, Lcom/reandroid/arsc/base/Block;->setParent(Lcom/reandroid/arsc/base/Block;)V

    :cond_0
    return-void
.end method

.method public getChildes()[Lcom/reandroid/arsc/base/Block;
    .locals 0

    .line 51
    iget-object p0, p0, Lcom/reandroid/arsc/container/FixedBlockContainer;->mChildes:[Lcom/reandroid/arsc/base/Block;

    return-object p0
.end method

.method public getChildesCount()I
    .locals 0

    .line 47
    iget-object p0, p0, Lcom/reandroid/arsc/container/FixedBlockContainer;->mChildes:[Lcom/reandroid/arsc/base/Block;

    array-length p0, p0

    return p0
.end method

.method protected onRefreshed()V
    .locals 0

    return-void
.end method
