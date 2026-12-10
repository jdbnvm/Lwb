.class public Lcom/reandroid/arsc/container/WrappedBlock;
.super Lcom/reandroid/arsc/base/Block;
.source "WrappedBlock.java"

# interfaces
.implements Lcom/reandroid/arsc/base/BlockRefresh;


# instance fields
.field private final baseBlock:Lcom/reandroid/arsc/base/Block;


# direct methods
.method public constructor <init>(Lcom/reandroid/arsc/base/Block;)V
    .locals 0

    .line 30
    invoke-direct {p0}, Lcom/reandroid/arsc/base/Block;-><init>()V

    .line 32
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 34
    iput-object p1, p0, Lcom/reandroid/arsc/container/WrappedBlock;->baseBlock:Lcom/reandroid/arsc/base/Block;

    .line 35
    invoke-virtual {p1, p0}, Lcom/reandroid/arsc/base/Block;->setParent(Lcom/reandroid/arsc/base/Block;)V

    const/4 p0, 0x0

    .line 36
    invoke-virtual {p1, p0}, Lcom/reandroid/arsc/base/Block;->setIndex(I)V

    return-void
.end method


# virtual methods
.method public countBytes()I
    .locals 0

    .line 59
    invoke-virtual {p0}, Lcom/reandroid/arsc/container/WrappedBlock;->getBaseBlock()Lcom/reandroid/arsc/base/Block;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/arsc/base/Block;->countBytes()I

    move-result p0

    return p0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 1

    if-ne p1, p0, :cond_0

    const/4 p0, 0x1

    return p0

    .line 93
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/arsc/container/WrappedBlock;->getBaseBlock()Lcom/reandroid/arsc/base/Block;

    move-result-object p0

    .line 94
    instance-of v0, p1, Lcom/reandroid/arsc/container/WrappedBlock;

    if-eqz v0, :cond_1

    .line 95
    check-cast p1, Lcom/reandroid/arsc/container/WrappedBlock;

    .line 96
    invoke-virtual {p1}, Lcom/reandroid/arsc/container/WrappedBlock;->getBaseBlock()Lcom/reandroid/arsc/base/Block;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0

    .line 98
    :cond_1
    invoke-virtual {p0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public final getBaseBlock()Lcom/reandroid/arsc/base/Block;
    .locals 0

    .line 40
    iget-object p0, p0, Lcom/reandroid/arsc/container/WrappedBlock;->baseBlock:Lcom/reandroid/arsc/base/Block;

    return-object p0
.end method

.method public getBytes()[B
    .locals 0

    .line 55
    invoke-virtual {p0}, Lcom/reandroid/arsc/container/WrappedBlock;->getBaseBlock()Lcom/reandroid/arsc/base/Block;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/arsc/base/Block;->getBytes()[B

    move-result-object p0

    return-object p0
.end method

.method public hashCode()I
    .locals 0

    .line 102
    invoke-virtual {p0}, Lcom/reandroid/arsc/container/WrappedBlock;->getBaseBlock()Lcom/reandroid/arsc/base/Block;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    move-result p0

    return p0
.end method

.method public isNull()Z
    .locals 0

    .line 45
    invoke-virtual {p0}, Lcom/reandroid/arsc/container/WrappedBlock;->getBaseBlock()Lcom/reandroid/arsc/base/Block;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/arsc/base/Block;->isNull()Z

    move-result p0

    return p0
.end method

.method public onCountUpTo(Lcom/reandroid/arsc/base/BlockCounter;)V
    .locals 0

    .line 63
    invoke-virtual {p0}, Lcom/reandroid/arsc/container/WrappedBlock;->getBaseBlock()Lcom/reandroid/arsc/base/Block;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/base/Block;->onCountUpTo(Lcom/reandroid/arsc/base/BlockCounter;)V

    return-void
.end method

.method protected onPreRefresh()V
    .locals 0

    return-void
.end method

.method protected onReadBytes(Lcom/reandroid/arsc/io/BlockReader;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 67
    invoke-virtual {p0}, Lcom/reandroid/arsc/container/WrappedBlock;->getBaseBlock()Lcom/reandroid/arsc/base/Block;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/base/Block;->readBytes(Lcom/reandroid/arsc/io/BlockReader;)V

    return-void
.end method

.method protected onRefreshed()V
    .locals 0

    return-void
.end method

.method protected onWriteBytes(Ljava/io/OutputStream;)I
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 71
    invoke-virtual {p0}, Lcom/reandroid/arsc/container/WrappedBlock;->getBaseBlock()Lcom/reandroid/arsc/base/Block;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/base/Block;->writeBytes(Ljava/io/OutputStream;)I

    move-result p0

    return p0
.end method

.method public final refresh()V
    .locals 2

    .line 76
    invoke-virtual {p0}, Lcom/reandroid/arsc/container/WrappedBlock;->getBaseBlock()Lcom/reandroid/arsc/base/Block;

    move-result-object v0

    .line 77
    instance-of v1, v0, Lcom/reandroid/arsc/base/BlockRefresh;

    if-eqz v1, :cond_0

    .line 78
    invoke-virtual {p0}, Lcom/reandroid/arsc/container/WrappedBlock;->onPreRefresh()V

    .line 79
    check-cast v0, Lcom/reandroid/arsc/base/BlockRefresh;

    invoke-interface {v0}, Lcom/reandroid/arsc/base/BlockRefresh;->refresh()V

    .line 80
    invoke-virtual {p0}, Lcom/reandroid/arsc/container/WrappedBlock;->onRefreshed()V

    :cond_0
    return-void
.end method

.method public setNull(Z)V
    .locals 0

    .line 50
    invoke-virtual {p0}, Lcom/reandroid/arsc/container/WrappedBlock;->getBaseBlock()Lcom/reandroid/arsc/base/Block;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/base/Block;->setNull(Z)V

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 0

    .line 106
    invoke-virtual {p0}, Lcom/reandroid/arsc/container/WrappedBlock;->getBaseBlock()Lcom/reandroid/arsc/base/Block;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
