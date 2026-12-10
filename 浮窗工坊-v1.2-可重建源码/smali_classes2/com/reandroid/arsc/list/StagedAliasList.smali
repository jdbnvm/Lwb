.class public Lcom/reandroid/arsc/list/StagedAliasList;
.super Lcom/reandroid/arsc/container/BlockList;
.source "StagedAliasList.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/reandroid/arsc/container/BlockList<",
        "Lcom/reandroid/arsc/chunk/StagedAlias;",
        ">;"
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 23
    invoke-direct {p0}, Lcom/reandroid/arsc/container/BlockList;-><init>()V

    return-void
.end method

.method private pickOne()Lcom/reandroid/arsc/chunk/StagedAlias;
    .locals 1

    .line 26
    invoke-virtual {p0}, Lcom/reandroid/arsc/list/StagedAliasList;->getChildes()Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/arsc/chunk/StagedAlias;

    if-eqz v0, :cond_0

    return-object v0

    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method


# virtual methods
.method public merge(Lcom/reandroid/arsc/list/StagedAliasList;)V
    .locals 1

    if-eqz p1, :cond_1

    if-eq p1, p0, :cond_1

    .line 34
    invoke-virtual {p1}, Lcom/reandroid/arsc/list/StagedAliasList;->size()I

    move-result v0

    if-eqz v0, :cond_1

    .line 37
    invoke-direct {p0}, Lcom/reandroid/arsc/list/StagedAliasList;->pickOne()Lcom/reandroid/arsc/chunk/StagedAlias;

    move-result-object v0

    if-nez v0, :cond_0

    .line 39
    new-instance v0, Lcom/reandroid/arsc/chunk/StagedAlias;

    invoke-direct {v0}, Lcom/reandroid/arsc/chunk/StagedAlias;-><init>()V

    .line 40
    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/list/StagedAliasList;->add(Lcom/reandroid/arsc/base/Block;)Z

    .line 42
    :cond_0
    invoke-virtual {p1}, Lcom/reandroid/arsc/list/StagedAliasList;->getChildes()Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/reandroid/arsc/chunk/StagedAlias;

    .line 43
    invoke-virtual {v0, p1}, Lcom/reandroid/arsc/chunk/StagedAlias;->merge(Lcom/reandroid/arsc/chunk/StagedAlias;)V

    goto :goto_0

    :cond_1
    return-void
.end method
