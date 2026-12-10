.class public Lcom/reandroid/arsc/container/SingleBlockContainer;
.super Lcom/reandroid/arsc/base/BlockContainer;
.source "SingleBlockContainer.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Lcom/reandroid/arsc/base/Block;",
        ">",
        "Lcom/reandroid/arsc/base/BlockContainer<",
        "TT;>;"
    }
.end annotation


# instance fields
.field private mItem:Lcom/reandroid/arsc/base/Block;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "TT;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 30
    invoke-direct {p0}, Lcom/reandroid/arsc/base/BlockContainer;-><init>()V

    return-void
.end method


# virtual methods
.method public countBytes()I
    .locals 0

    .line 71
    iget-object p0, p0, Lcom/reandroid/arsc/container/SingleBlockContainer;->mItem:Lcom/reandroid/arsc/base/Block;

    if-eqz p0, :cond_0

    .line 72
    invoke-virtual {p0}, Lcom/reandroid/arsc/base/Block;->countBytes()I

    move-result p0

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public getBytes()[B
    .locals 0

    .line 64
    iget-object p0, p0, Lcom/reandroid/arsc/container/SingleBlockContainer;->mItem:Lcom/reandroid/arsc/base/Block;

    if-eqz p0, :cond_0

    .line 65
    invoke-virtual {p0}, Lcom/reandroid/arsc/base/Block;->getBytes()[B

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public getChildes()[Lcom/reandroid/arsc/base/Block;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()[TT;"
        }
    .end annotation

    const/4 p0, 0x0

    return-object p0
.end method

.method public getChildesCount()I
    .locals 0

    .line 108
    iget-object p0, p0, Lcom/reandroid/arsc/container/SingleBlockContainer;->mItem:Lcom/reandroid/arsc/base/Block;

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    const/4 p0, 0x1

    return p0
.end method

.method public getItem()Lcom/reandroid/arsc/base/Block;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TT;"
        }
    .end annotation

    .line 43
    iget-object p0, p0, Lcom/reandroid/arsc/container/SingleBlockContainer;->mItem:Lcom/reandroid/arsc/base/Block;

    return-object p0
.end method

.method public hasItem()Z
    .locals 0

    .line 60
    iget-object p0, p0, Lcom/reandroid/arsc/container/SingleBlockContainer;->mItem:Lcom/reandroid/arsc/base/Block;

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public onCountUpTo(Lcom/reandroid/arsc/base/BlockCounter;)V
    .locals 1

    .line 79
    iget-boolean v0, p1, Lcom/reandroid/arsc/base/BlockCounter;->FOUND:Z

    if-nez v0, :cond_1

    .line 82
    invoke-virtual {p1, p0}, Lcom/reandroid/arsc/base/BlockCounter;->setCurrent(Lcom/reandroid/arsc/base/Block;)V

    .line 83
    iget-object v0, p1, Lcom/reandroid/arsc/base/BlockCounter;->END:Lcom/reandroid/arsc/base/Block;

    if-ne v0, p0, :cond_0

    const/4 p0, 0x1

    .line 84
    iput-boolean p0, p1, Lcom/reandroid/arsc/base/BlockCounter;->FOUND:Z

    return-void

    .line 87
    :cond_0
    iget-object p0, p0, Lcom/reandroid/arsc/container/SingleBlockContainer;->mItem:Lcom/reandroid/arsc/base/Block;

    if-eqz p0, :cond_1

    .line 88
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/base/Block;->onCountUpTo(Lcom/reandroid/arsc/base/BlockCounter;)V

    :cond_1
    return-void
.end method

.method public onReadBytes(Lcom/reandroid/arsc/io/BlockReader;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 94
    iget-object p0, p0, Lcom/reandroid/arsc/container/SingleBlockContainer;->mItem:Lcom/reandroid/arsc/base/Block;

    if-eqz p0, :cond_0

    .line 95
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/base/Block;->readBytes(Lcom/reandroid/arsc/io/BlockReader;)V

    :cond_0
    return-void
.end method

.method protected onRefreshed()V
    .locals 0

    return-void
.end method

.method public onWriteBytes(Ljava/io/OutputStream;)I
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 100
    iget-object p0, p0, Lcom/reandroid/arsc/container/SingleBlockContainer;->mItem:Lcom/reandroid/arsc/base/Block;

    if-eqz p0, :cond_0

    .line 101
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/base/Block;->writeBytes(Ljava/io/OutputStream;)I

    move-result p0

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method protected refreshChildes()V
    .locals 1

    .line 34
    iget-object p0, p0, Lcom/reandroid/arsc/container/SingleBlockContainer;->mItem:Lcom/reandroid/arsc/base/Block;

    .line 35
    instance-of v0, p0, Lcom/reandroid/arsc/base/BlockRefresh;

    if-eqz v0, :cond_0

    .line 36
    check-cast p0, Lcom/reandroid/arsc/base/BlockRefresh;

    invoke-interface {p0}, Lcom/reandroid/arsc/base/BlockRefresh;->refresh()V

    :cond_0
    return-void
.end method

.method public setItem(Lcom/reandroid/arsc/base/Block;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)V"
        }
    .end annotation

    if-nez p1, :cond_1

    .line 47
    iget-object p1, p0, Lcom/reandroid/arsc/container/SingleBlockContainer;->mItem:Lcom/reandroid/arsc/base/Block;

    const/4 v0, 0x0

    if-eqz p1, :cond_0

    const/4 v1, -0x1

    .line 49
    invoke-virtual {p1, v1}, Lcom/reandroid/arsc/base/Block;->setIndex(I)V

    .line 50
    invoke-virtual {p1, v0}, Lcom/reandroid/arsc/base/Block;->setParent(Lcom/reandroid/arsc/base/Block;)V

    .line 52
    :cond_0
    iput-object v0, p0, Lcom/reandroid/arsc/container/SingleBlockContainer;->mItem:Lcom/reandroid/arsc/base/Block;

    return-void

    .line 55
    :cond_1
    iput-object p1, p0, Lcom/reandroid/arsc/container/SingleBlockContainer;->mItem:Lcom/reandroid/arsc/base/Block;

    .line 56
    invoke-virtual {p0}, Lcom/reandroid/arsc/container/SingleBlockContainer;->getIndex()I

    move-result v0

    invoke-virtual {p1, v0}, Lcom/reandroid/arsc/base/Block;->setIndex(I)V

    .line 57
    invoke-virtual {p1, p0}, Lcom/reandroid/arsc/base/Block;->setParent(Lcom/reandroid/arsc/base/Block;)V

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 1

    .line 118
    iget-object v0, p0, Lcom/reandroid/arsc/container/SingleBlockContainer;->mItem:Lcom/reandroid/arsc/base/Block;

    if-eqz v0, :cond_0

    .line 119
    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 121
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, ": EMPTY"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
