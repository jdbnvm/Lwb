.class public Lcom/reandroid/dex/ins/HandlerOffset;
.super Lcom/reandroid/arsc/item/BlockItem;
.source "HandlerOffset.java"

# interfaces
.implements Ljava/lang/Comparable;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/reandroid/arsc/item/BlockItem;",
        "Ljava/lang/Comparable<",
        "Lcom/reandroid/dex/ins/HandlerOffset;",
        ">;"
    }
.end annotation


# instance fields
.field private mTryItem:Lcom/reandroid/dex/ins/TryItem;


# direct methods
.method constructor <init>()V
    .locals 1

    const/16 v0, 0x8

    .line 27
    invoke-direct {p0, v0}, Lcom/reandroid/arsc/item/BlockItem;-><init>(I)V

    return-void
.end method


# virtual methods
.method public compareTo(Lcom/reandroid/dex/ins/HandlerOffset;)I
    .locals 2

    if-nez p1, :cond_0

    const/4 p0, 0x0

    return p0

    .line 75
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/HandlerOffset;->getTryItem()Lcom/reandroid/dex/ins/TryItem;

    move-result-object v0

    .line 76
    const-string v1, "Unlinked handler offset: "

    if-eqz v0, :cond_2

    .line 79
    invoke-virtual {p1}, Lcom/reandroid/dex/ins/HandlerOffset;->getTryItem()Lcom/reandroid/dex/ins/TryItem;

    move-result-object p0

    if-eqz p0, :cond_1

    .line 83
    invoke-virtual {v0}, Lcom/reandroid/dex/ins/TryItem;->getIndex()I

    move-result p1

    invoke-virtual {p0}, Lcom/reandroid/dex/ins/TryItem;->getIndex()I

    move-result p0

    invoke-static {p1, p0}, Lcom/reandroid/utils/CompareUtil;->compare(II)I

    move-result p0

    return p0

    .line 81
    :cond_1
    new-instance p0, Ljava/lang/NullPointerException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/reandroid/dex/ins/HandlerOffset;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 77
    :cond_2
    new-instance p1, Ljava/lang/NullPointerException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/reandroid/dex/ins/HandlerOffset;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public bridge synthetic compareTo(Ljava/lang/Object;)I
    .locals 0

    .line 22
    check-cast p1, Lcom/reandroid/dex/ins/HandlerOffset;

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/ins/HandlerOffset;->compareTo(Lcom/reandroid/dex/ins/HandlerOffset;)I

    move-result p0

    return p0
.end method

.method public getCatchCodeUnit()I
    .locals 1

    .line 44
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/HandlerOffset;->getBytesInternal()[B

    move-result-object p0

    const/4 v0, 0x4

    invoke-static {p0, v0}, Lcom/reandroid/arsc/base/Block;->getShortUnsigned([BI)I

    move-result p0

    return p0
.end method

.method public getIdx()I
    .locals 1

    .line 31
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/HandlerOffset;->getTryItem()Lcom/reandroid/dex/ins/TryItem;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 33
    invoke-virtual {v0}, Lcom/reandroid/dex/ins/TryItem;->getIndex()I

    move-result p0

    return p0

    .line 35
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/HandlerOffset;->getIndex()I

    move-result p0

    return p0
.end method

.method public getOffset()I
    .locals 1

    .line 50
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/HandlerOffset;->getBytesInternal()[B

    move-result-object p0

    const/4 v0, 0x6

    invoke-static {p0, v0}, Lcom/reandroid/arsc/base/Block;->getShortUnsigned([BI)I

    move-result p0

    return p0
.end method

.method public getStartAddress()I
    .locals 1

    .line 38
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/HandlerOffset;->getBytesInternal()[B

    move-result-object p0

    const/4 v0, 0x0

    invoke-static {p0, v0}, Lcom/reandroid/arsc/base/Block;->getInteger([BI)I

    move-result p0

    return p0
.end method

.method getTryItem()Lcom/reandroid/dex/ins/TryItem;
    .locals 0

    .line 57
    iget-object p0, p0, Lcom/reandroid/dex/ins/HandlerOffset;->mTryItem:Lcom/reandroid/dex/ins/TryItem;

    return-object p0
.end method

.method public merge(Lcom/reandroid/dex/ins/HandlerOffset;)V
    .locals 0

    .line 86
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/ins/HandlerOffset;->setBytes(Lcom/reandroid/arsc/item/BlockItem;)V

    return-void
.end method

.method removeSelf()V
    .locals 1

    const/4 v0, 0x0

    .line 64
    iput-object v0, p0, Lcom/reandroid/dex/ins/HandlerOffset;->mTryItem:Lcom/reandroid/dex/ins/TryItem;

    .line 65
    const-class v0, Lcom/reandroid/dex/ins/HandlerOffsetArray;

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/ins/HandlerOffset;->getParentInstance(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/dex/ins/HandlerOffsetArray;

    if-eqz v0, :cond_0

    .line 67
    invoke-virtual {v0, p0}, Lcom/reandroid/dex/ins/HandlerOffsetArray;->remove(Lcom/reandroid/arsc/base/Block;)Z

    :cond_0
    return-void
.end method

.method public setCatchCodeUnit(I)V
    .locals 1

    .line 47
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/HandlerOffset;->getBytesInternal()[B

    move-result-object p0

    const/4 v0, 0x4

    invoke-static {p0, v0, p1}, Lcom/reandroid/arsc/base/Block;->putShort([BII)V

    return-void
.end method

.method public setOffset(I)V
    .locals 1

    .line 53
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/HandlerOffset;->getBytesInternal()[B

    move-result-object p0

    const/4 v0, 0x6

    invoke-static {p0, v0, p1}, Lcom/reandroid/arsc/base/Block;->putShort([BII)V

    return-void
.end method

.method public setStartAddress(I)V
    .locals 1

    .line 41
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/HandlerOffset;->getBytesInternal()[B

    move-result-object p0

    const/4 v0, 0x0

    invoke-static {p0, v0, p1}, Lcom/reandroid/arsc/base/Block;->putInteger([BII)V

    return-void
.end method

.method setTryItem(Lcom/reandroid/dex/ins/TryItem;)V
    .locals 0

    .line 60
    iput-object p1, p0, Lcom/reandroid/dex/ins/HandlerOffset;->mTryItem:Lcom/reandroid/dex/ins/TryItem;

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 91
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "("

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/reandroid/dex/ins/HandlerOffset;->getIndex()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " : start="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Lcom/reandroid/dex/ins/HandlerOffset;->getStartAddress()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", catch="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 92
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/HandlerOffset;->getCatchCodeUnit()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", offset="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 93
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/HandlerOffset;->getOffset()I

    move-result p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, ")"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
