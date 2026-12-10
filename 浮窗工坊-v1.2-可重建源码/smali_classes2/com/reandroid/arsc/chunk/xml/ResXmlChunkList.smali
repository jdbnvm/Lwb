.class Lcom/reandroid/arsc/chunk/xml/ResXmlChunkList;
.super Lcom/reandroid/arsc/container/BlockList;
.source "ResXmlChunkList.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Lcom/reandroid/arsc/chunk/xml/BaseXmlChunk;",
        ">",
        "Lcom/reandroid/arsc/container/BlockList<",
        "TT;>;"
    }
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 23
    invoke-direct {p0}, Lcom/reandroid/arsc/container/BlockList;-><init>()V

    return-void
.end method


# virtual methods
.method public clear()V
    .locals 0

    .line 27
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlChunkList;->clearChildes()V

    return-void
.end method

.method public bridge synthetic onPreRemove(Lcom/reandroid/arsc/base/Block;)V
    .locals 0

    .line 20
    check-cast p1, Lcom/reandroid/arsc/chunk/xml/BaseXmlChunk;

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlChunkList;->onPreRemove(Lcom/reandroid/arsc/chunk/xml/BaseXmlChunk;)V

    return-void
.end method

.method public onPreRemove(Lcom/reandroid/arsc/chunk/xml/BaseXmlChunk;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)V"
        }
    .end annotation

    .line 31
    invoke-super {p0, p1}, Lcom/reandroid/arsc/container/BlockList;->onPreRemove(Lcom/reandroid/arsc/base/Block;)V

    .line 32
    invoke-virtual {p1}, Lcom/reandroid/arsc/chunk/xml/BaseXmlChunk;->onPreRemove()V

    return-void
.end method
