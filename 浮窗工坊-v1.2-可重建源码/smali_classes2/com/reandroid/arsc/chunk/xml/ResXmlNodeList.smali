.class public Lcom/reandroid/arsc/chunk/xml/ResXmlNodeList;
.super Lcom/reandroid/arsc/container/BlockList;
.source "ResXmlNodeList.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/reandroid/arsc/container/BlockList<",
        "Lcom/reandroid/arsc/chunk/xml/ResXmlNode;",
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


# virtual methods
.method public bridge synthetic onPreRemove(Lcom/reandroid/arsc/base/Block;)V
    .locals 0

    .line 20
    check-cast p1, Lcom/reandroid/arsc/chunk/xml/ResXmlNode;

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlNodeList;->onPreRemove(Lcom/reandroid/arsc/chunk/xml/ResXmlNode;)V

    return-void
.end method

.method public onPreRemove(Lcom/reandroid/arsc/chunk/xml/ResXmlNode;)V
    .locals 0

    .line 28
    invoke-super {p0, p1}, Lcom/reandroid/arsc/container/BlockList;->onPreRemove(Lcom/reandroid/arsc/base/Block;)V

    .line 29
    invoke-virtual {p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlNode;->onPreRemove()V

    return-void
.end method
