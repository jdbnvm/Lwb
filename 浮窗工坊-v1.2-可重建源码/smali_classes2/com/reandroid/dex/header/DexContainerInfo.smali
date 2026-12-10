.class public Lcom/reandroid/dex/header/DexContainerInfo;
.super Lcom/reandroid/dex/header/CountAndOffsetV41;
.source "DexContainerInfo.java"

# interfaces
.implements Lcom/reandroid/arsc/base/BlockRefresh;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 25
    invoke-direct {p0}, Lcom/reandroid/dex/header/CountAndOffsetV41;-><init>()V

    return-void
.end method


# virtual methods
.method public getFileSize()I
    .locals 0

    .line 29
    invoke-virtual {p0}, Lcom/reandroid/dex/header/DexContainerInfo;->getCount()I

    move-result p0

    return p0
.end method

.method public getOffsetReference()Lcom/reandroid/arsc/item/IntegerReference;
    .locals 0

    .line 36
    invoke-virtual {p0}, Lcom/reandroid/dex/header/DexContainerInfo;->getSecond()Lcom/reandroid/arsc/item/IntegerReference;

    move-result-object p0

    return-object p0
.end method

.method public refresh()V
    .locals 1

    .line 41
    invoke-virtual {p0}, Lcom/reandroid/dex/header/DexContainerInfo;->isNull()Z

    move-result v0

    if-nez v0, :cond_0

    .line 44
    const-class v0, Lcom/reandroid/dex/sections/DexContainerBlock;

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/header/DexContainerInfo;->getParentInstance(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/dex/sections/DexContainerBlock;

    if-nez v0, :cond_1

    :cond_0
    return-void

    .line 48
    :cond_1
    invoke-virtual {v0}, Lcom/reandroid/dex/sections/DexContainerBlock;->getFileSize()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/header/DexContainerInfo;->setFileSize(I)V

    .line 50
    const-class v0, Lcom/reandroid/dex/header/DexHeader;

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/header/DexContainerInfo;->getParentInstance(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/dex/header/DexHeader;

    invoke-virtual {v0}, Lcom/reandroid/dex/header/DexHeader;->getOffset()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/header/DexContainerInfo;->setOffset(I)V

    return-void
.end method

.method public setFileSize(I)V
    .locals 0

    .line 32
    invoke-super {p0, p1}, Lcom/reandroid/dex/header/CountAndOffsetV41;->setCount(I)V

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 1

    .line 54
    invoke-virtual {p0}, Lcom/reandroid/dex/header/DexContainerInfo;->isNull()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 55
    const-string p0, "(--, --)"

    return-object p0

    .line 57
    :cond_0
    invoke-super {p0}, Lcom/reandroid/dex/header/CountAndOffsetV41;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
