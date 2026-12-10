.class public abstract Lcom/reandroid/arsc/base/BlockContainer;
.super Lcom/reandroid/arsc/base/Block;

# interfaces
.implements Lcom/reandroid/arsc/base/BlockRefresh;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Lcom/reandroid/arsc/base/Block;",
        ">",
        "Lcom/reandroid/arsc/base/Block;",
        "Lcom/reandroid/arsc/base/BlockRefresh;"
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Lcom/reandroid/arsc/base/Block;-><init>()V

    return-void
.end method


# virtual methods
.method public countBytes()I
    .locals 4

    invoke-virtual {p0}, Lcom/reandroid/arsc/base/BlockContainer;->isNull()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    return v1

    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/arsc/base/BlockContainer;->getChildes()[Lcom/reandroid/arsc/base/Block;

    move-result-object p0

    if-nez p0, :cond_1

    return v1

    :cond_1
    array-length v0, p0

    move v2, v1

    :goto_0
    if-ge v1, v0, :cond_3

    aget-object v3, p0, v1

    if-eqz v3, :cond_2

    invoke-virtual {v3}, Lcom/reandroid/arsc/base/Block;->countBytes()I

    move-result v3

    add-int/2addr v2, v3

    :cond_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_3
    return v2
.end method

.method public getBytes()[B
    .locals 4

    invoke-virtual {p0}, Lcom/reandroid/arsc/base/BlockContainer;->isNull()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    return-object v1

    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/arsc/base/BlockContainer;->getChildes()[Lcom/reandroid/arsc/base/Block;

    move-result-object p0

    if-nez p0, :cond_1

    return-object v1

    :cond_1
    array-length v0, p0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_3

    aget-object v3, p0, v2

    if-eqz v3, :cond_2

    invoke-virtual {v3}, Lcom/reandroid/arsc/base/Block;->getBytes()[B

    move-result-object v3

    invoke-static {v1, v3}, Lcom/reandroid/arsc/base/BlockContainer;->addBytes([B[B)[B

    move-result-object v1

    :cond_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_3
    return-object v1
.end method

.method public abstract getChildes()[Lcom/reandroid/arsc/base/Block;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()[TT;"
        }
    .end annotation
.end method

.method public abstract getChildesCount()I
.end method

.method public onCountUpTo(Lcom/reandroid/arsc/base/BlockCounter;)V
    .locals 3

    iget-boolean v0, p1, Lcom/reandroid/arsc/base/BlockCounter;->FOUND:Z

    if-nez v0, :cond_2

    invoke-virtual {p1, p0}, Lcom/reandroid/arsc/base/BlockCounter;->setCurrent(Lcom/reandroid/arsc/base/Block;)V

    iget-object v0, p1, Lcom/reandroid/arsc/base/BlockCounter;->END:Lcom/reandroid/arsc/base/Block;

    if-ne v0, p0, :cond_0

    const/4 p0, 0x1

    iput-boolean p0, p1, Lcom/reandroid/arsc/base/BlockCounter;->FOUND:Z

    return-void

    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/arsc/base/BlockContainer;->getChildes()[Lcom/reandroid/arsc/base/Block;

    move-result-object p0

    if-eqz p0, :cond_2

    array-length v0, p0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_2

    iget-boolean v2, p1, Lcom/reandroid/arsc/base/BlockCounter;->FOUND:Z

    if-nez v2, :cond_2

    aget-object v2, p0, v1

    if-eqz v2, :cond_1

    invoke-virtual {v2, p1}, Lcom/reandroid/arsc/base/Block;->onCountUpTo(Lcom/reandroid/arsc/base/BlockCounter;)V

    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_2
    return-void
.end method

.method protected onPreRefresh()V
    .locals 0

    return-void
.end method

.method public onReadBytes(Lcom/reandroid/arsc/io/BlockReader;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p0}, Lcom/reandroid/arsc/base/BlockContainer;->getChildes()[Lcom/reandroid/arsc/base/Block;

    move-result-object p0

    if-eqz p0, :cond_1

    array-length v0, p0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_1

    aget-object v2, p0, v1

    if-eqz v2, :cond_0

    invoke-virtual {v2, p1}, Lcom/reandroid/arsc/base/Block;->readBytes(Lcom/reandroid/arsc/io/BlockReader;)V

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method protected abstract onRefreshed()V
.end method

.method public onWriteBytes(Ljava/io/OutputStream;)I
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p0}, Lcom/reandroid/arsc/base/BlockContainer;->isNull()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    return v1

    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/arsc/base/BlockContainer;->getChildes()[Lcom/reandroid/arsc/base/Block;

    move-result-object p0

    if-nez p0, :cond_1

    return v1

    :cond_1
    array-length v0, p0

    move v2, v1

    :goto_0
    if-ge v1, v0, :cond_3

    aget-object v3, p0, v1

    if-eqz v3, :cond_2

    invoke-virtual {v3, p1}, Lcom/reandroid/arsc/base/Block;->writeBytes(Ljava/io/OutputStream;)I

    move-result v3

    add-int/2addr v2, v3

    :cond_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_3
    return v2
.end method

.method public final refresh()V
    .locals 1

    invoke-virtual {p0}, Lcom/reandroid/arsc/base/BlockContainer;->isNull()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/arsc/base/BlockContainer;->onPreRefresh()V

    invoke-virtual {p0}, Lcom/reandroid/arsc/base/BlockContainer;->refreshChildes()V

    invoke-virtual {p0}, Lcom/reandroid/arsc/base/BlockContainer;->onRefreshed()V

    return-void
.end method

.method protected refreshChildes()V
    .locals 4

    invoke-virtual {p0}, Lcom/reandroid/arsc/base/BlockContainer;->getChildes()[Lcom/reandroid/arsc/base/Block;

    move-result-object p0

    if-eqz p0, :cond_1

    array-length v0, p0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_1

    aget-object v2, p0, v1

    instance-of v3, v2, Lcom/reandroid/arsc/base/BlockRefresh;

    if-eqz v3, :cond_0

    check-cast v2, Lcom/reandroid/arsc/base/BlockRefresh;

    invoke-interface {v2}, Lcom/reandroid/arsc/base/BlockRefresh;->refresh()V

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method
