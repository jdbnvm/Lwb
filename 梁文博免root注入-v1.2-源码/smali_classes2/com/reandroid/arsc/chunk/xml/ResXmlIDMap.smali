.class public Lcom/reandroid/arsc/chunk/xml/ResXmlIDMap;
.super Lcom/reandroid/arsc/chunk/Chunk;

# interfaces
.implements Ljava/lang/Iterable;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/reandroid/arsc/chunk/Chunk<",
        "Lcom/reandroid/arsc/header/XmlIDMapHeader;",
        ">;",
        "Ljava/lang/Iterable<",
        "Lcom/reandroid/arsc/item/ResXmlID;",
        ">;"
    }
.end annotation


# instance fields
.field private final mResXmlIDArray:Lcom/reandroid/arsc/list/ResXmlIDList;


# direct methods
.method public constructor <init>()V
    .locals 2

    new-instance v0, Lcom/reandroid/arsc/header/XmlIDMapHeader;

    invoke-direct {v0}, Lcom/reandroid/arsc/header/XmlIDMapHeader;-><init>()V

    const/4 v1, 0x1

    invoke-direct {p0, v0, v1}, Lcom/reandroid/arsc/chunk/Chunk;-><init>(Lcom/reandroid/arsc/header/HeaderBlock;I)V

    new-instance v0, Lcom/reandroid/arsc/list/ResXmlIDList;

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlIDMap;->getHeaderBlock()Lcom/reandroid/arsc/header/HeaderBlock;

    move-result-object v1

    check-cast v1, Lcom/reandroid/arsc/header/XmlIDMapHeader;

    invoke-virtual {v1}, Lcom/reandroid/arsc/header/XmlIDMapHeader;->getIdsCount()Lcom/reandroid/arsc/item/IntegerReference;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/reandroid/arsc/list/ResXmlIDList;-><init>(Lcom/reandroid/arsc/item/IntegerReference;)V

    iput-object v0, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlIDMap;->mResXmlIDArray:Lcom/reandroid/arsc/list/ResXmlIDList;

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlIDMap;->addChild(Lcom/reandroid/arsc/base/Block;)V

    return-void
.end method

.method private getXmlStringPool()Lcom/reandroid/arsc/pool/ResXmlStringPool;
    .locals 1

    const-class v0, Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlIDMap;->getParentInstance(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;->getStringPool()Lcom/reandroid/arsc/pool/ResXmlStringPool;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method


# virtual methods
.method public destroy()V
    .locals 0

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlIDMap;->getResXmlIDArray()Lcom/reandroid/arsc/list/ResXmlIDList;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/arsc/list/ResXmlIDList;->clear()V

    return-void
.end method

.method public get(I)Lcom/reandroid/arsc/item/ResXmlID;
    .locals 0

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlIDMap;->getResXmlIDArray()Lcom/reandroid/arsc/list/ResXmlIDList;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/list/ResXmlIDList;->get(I)Lcom/reandroid/arsc/base/Block;

    move-result-object p0

    check-cast p0, Lcom/reandroid/arsc/item/ResXmlID;

    return-object p0
.end method

.method public getOrCreate(I)Lcom/reandroid/arsc/item/ResXmlID;
    .locals 0

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlIDMap;->getResXmlIDArray()Lcom/reandroid/arsc/list/ResXmlIDList;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/list/ResXmlIDList;->getOrCreate(I)Lcom/reandroid/arsc/item/ResXmlID;

    move-result-object p0

    return-object p0
.end method

.method public getResXmlIDArray()Lcom/reandroid/arsc/list/ResXmlIDList;
    .locals 0

    iget-object p0, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlIDMap;->mResXmlIDArray:Lcom/reandroid/arsc/list/ResXmlIDList;

    return-object p0
.end method

.method public iterator()Ljava/util/Iterator;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/arsc/item/ResXmlID;",
            ">;"
        }
    .end annotation

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlIDMap;->getResXmlIDArray()Lcom/reandroid/arsc/list/ResXmlIDList;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/arsc/list/ResXmlIDList;->iterator()Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public onChunkLoaded()V
    .locals 1

    invoke-super {p0}, Lcom/reandroid/arsc/chunk/Chunk;->onChunkLoaded()V

    invoke-direct {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlIDMap;->getXmlStringPool()Lcom/reandroid/arsc/pool/ResXmlStringPool;

    move-result-object p0

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Lcom/reandroid/arsc/pool/ResXmlStringPool;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {p0}, Lcom/reandroid/arsc/pool/ResXmlStringPool;->linkResXmlIDMapInternal()V

    :cond_0
    return-void
.end method

.method protected onChunkRefreshed()V
    .locals 0

    return-void
.end method

.method removeSafely(Lcom/reandroid/arsc/item/ResXmlID;)V
    .locals 3

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Lcom/reandroid/arsc/item/ResXmlID;->getParent()Lcom/reandroid/arsc/base/Block;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {p1}, Lcom/reandroid/arsc/item/ResXmlID;->getIndex()I

    move-result v0

    if-ltz v0, :cond_0

    invoke-virtual {p1}, Lcom/reandroid/arsc/item/ResXmlID;->hasReference()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {p1}, Lcom/reandroid/arsc/item/ResXmlID;->getResXmlString()Lcom/reandroid/arsc/item/ResXmlString;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/reandroid/arsc/item/ResXmlString;->getParent()Lcom/reandroid/arsc/base/Block;

    move-result-object v1

    if-eqz v1, :cond_0

    invoke-virtual {v0}, Lcom/reandroid/arsc/item/ResXmlString;->getIndex()I

    move-result v1

    if-ltz v1, :cond_0

    invoke-virtual {v0}, Lcom/reandroid/arsc/item/ResXmlString;->hasReference()Z

    move-result v1

    if-nez v1, :cond_0

    invoke-direct {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlIDMap;->getXmlStringPool()Lcom/reandroid/arsc/pool/ResXmlStringPool;

    move-result-object v1

    if-eqz v1, :cond_0

    const/4 v2, 0x0

    invoke-virtual {p1, v2}, Lcom/reandroid/arsc/item/ResXmlID;->set(I)V

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlIDMap;->getResXmlIDArray()Lcom/reandroid/arsc/list/ResXmlIDList;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/list/ResXmlIDList;->remove(Lcom/reandroid/arsc/base/Block;)Z

    invoke-virtual {v1, v0}, Lcom/reandroid/arsc/pool/ResXmlStringPool;->removeString(Lcom/reandroid/arsc/item/StringItem;)V

    :cond_0
    return-void
.end method

.method public size()I
    .locals 0

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlIDMap;->getResXmlIDArray()Lcom/reandroid/arsc/list/ResXmlIDList;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/arsc/list/ResXmlIDList;->size()I

    move-result p0

    return p0
.end method
