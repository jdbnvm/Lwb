.class public Lcom/reandroid/arsc/header/PackageHeader;
.super Lcom/reandroid/arsc/header/HeaderBlock;
.source "PackageHeader.java"


# instance fields
.field private final packageId:Lcom/reandroid/arsc/item/IntegerItem;

.field private final packageName:Lcom/reandroid/arsc/item/FixedLengthString;

.field private final specStringPoolCount:Lcom/reandroid/arsc/item/IntegerItem;

.field private final specStringPoolOffset:Lcom/reandroid/arsc/item/IntegerItem;

.field private final typeIdOffset:Lcom/reandroid/arsc/item/IntegerItem;

.field private final typeIdOffsetContainer:Lcom/reandroid/arsc/container/SingleBlockContainer;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/arsc/container/SingleBlockContainer<",
            "Lcom/reandroid/arsc/item/IntegerItem;",
            ">;"
        }
    .end annotation
.end field

.field private final typeStringPoolCount:Lcom/reandroid/arsc/item/IntegerItem;

.field private final typeStringPoolOffset:Lcom/reandroid/arsc/item/IntegerItem;


# direct methods
.method public constructor <init>()V
    .locals 8

    .line 36
    sget-object v0, Lcom/reandroid/arsc/chunk/ChunkType;->PACKAGE:Lcom/reandroid/arsc/chunk/ChunkType;

    iget-short v0, v0, Lcom/reandroid/arsc/chunk/ChunkType;->ID:S

    invoke-direct {p0, v0}, Lcom/reandroid/arsc/header/HeaderBlock;-><init>(S)V

    .line 37
    new-instance v0, Lcom/reandroid/arsc/item/IntegerItem;

    invoke-direct {v0}, Lcom/reandroid/arsc/item/IntegerItem;-><init>()V

    iput-object v0, p0, Lcom/reandroid/arsc/header/PackageHeader;->packageId:Lcom/reandroid/arsc/item/IntegerItem;

    .line 38
    new-instance v1, Lcom/reandroid/arsc/item/FixedLengthString;

    const/16 v2, 0x100

    invoke-direct {v1, v2}, Lcom/reandroid/arsc/item/FixedLengthString;-><init>(I)V

    iput-object v1, p0, Lcom/reandroid/arsc/header/PackageHeader;->packageName:Lcom/reandroid/arsc/item/FixedLengthString;

    .line 40
    new-instance v2, Lcom/reandroid/arsc/item/IntegerItem;

    invoke-direct {v2}, Lcom/reandroid/arsc/item/IntegerItem;-><init>()V

    iput-object v2, p0, Lcom/reandroid/arsc/header/PackageHeader;->typeStringPoolOffset:Lcom/reandroid/arsc/item/IntegerItem;

    .line 41
    new-instance v3, Lcom/reandroid/arsc/item/IntegerItem;

    invoke-direct {v3}, Lcom/reandroid/arsc/item/IntegerItem;-><init>()V

    iput-object v3, p0, Lcom/reandroid/arsc/header/PackageHeader;->typeStringPoolCount:Lcom/reandroid/arsc/item/IntegerItem;

    .line 42
    new-instance v4, Lcom/reandroid/arsc/item/IntegerItem;

    invoke-direct {v4}, Lcom/reandroid/arsc/item/IntegerItem;-><init>()V

    iput-object v4, p0, Lcom/reandroid/arsc/header/PackageHeader;->specStringPoolOffset:Lcom/reandroid/arsc/item/IntegerItem;

    .line 43
    new-instance v5, Lcom/reandroid/arsc/item/IntegerItem;

    invoke-direct {v5}, Lcom/reandroid/arsc/item/IntegerItem;-><init>()V

    iput-object v5, p0, Lcom/reandroid/arsc/header/PackageHeader;->specStringPoolCount:Lcom/reandroid/arsc/item/IntegerItem;

    .line 45
    new-instance v6, Lcom/reandroid/arsc/container/SingleBlockContainer;

    invoke-direct {v6}, Lcom/reandroid/arsc/container/SingleBlockContainer;-><init>()V

    iput-object v6, p0, Lcom/reandroid/arsc/header/PackageHeader;->typeIdOffsetContainer:Lcom/reandroid/arsc/container/SingleBlockContainer;

    .line 46
    new-instance v7, Lcom/reandroid/arsc/item/IntegerItem;

    invoke-direct {v7}, Lcom/reandroid/arsc/item/IntegerItem;-><init>()V

    iput-object v7, p0, Lcom/reandroid/arsc/header/PackageHeader;->typeIdOffset:Lcom/reandroid/arsc/item/IntegerItem;

    .line 47
    invoke-virtual {v6, v7}, Lcom/reandroid/arsc/container/SingleBlockContainer;->setItem(Lcom/reandroid/arsc/base/Block;)V

    .line 49
    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/header/PackageHeader;->addChild(Lcom/reandroid/arsc/base/Block;)V

    .line 50
    invoke-virtual {p0, v1}, Lcom/reandroid/arsc/header/PackageHeader;->addChild(Lcom/reandroid/arsc/base/Block;)V

    .line 51
    invoke-virtual {p0, v2}, Lcom/reandroid/arsc/header/PackageHeader;->addChild(Lcom/reandroid/arsc/base/Block;)V

    .line 52
    invoke-virtual {p0, v3}, Lcom/reandroid/arsc/header/PackageHeader;->addChild(Lcom/reandroid/arsc/base/Block;)V

    .line 53
    invoke-virtual {p0, v4}, Lcom/reandroid/arsc/header/PackageHeader;->addChild(Lcom/reandroid/arsc/base/Block;)V

    .line 54
    invoke-virtual {p0, v5}, Lcom/reandroid/arsc/header/PackageHeader;->addChild(Lcom/reandroid/arsc/base/Block;)V

    .line 55
    invoke-virtual {p0, v6}, Lcom/reandroid/arsc/header/PackageHeader;->addChild(Lcom/reandroid/arsc/base/Block;)V

    return-void
.end method


# virtual methods
.method public getPackageId()Lcom/reandroid/arsc/item/IntegerItem;
    .locals 0

    .line 59
    iget-object p0, p0, Lcom/reandroid/arsc/header/PackageHeader;->packageId:Lcom/reandroid/arsc/item/IntegerItem;

    return-object p0
.end method

.method public getPackageName()Lcom/reandroid/arsc/item/FixedLengthString;
    .locals 0

    .line 62
    iget-object p0, p0, Lcom/reandroid/arsc/header/PackageHeader;->packageName:Lcom/reandroid/arsc/item/FixedLengthString;

    return-object p0
.end method

.method public getSpecStringPoolCount()Lcom/reandroid/arsc/item/IntegerItem;
    .locals 0

    .line 74
    iget-object p0, p0, Lcom/reandroid/arsc/header/PackageHeader;->specStringPoolCount:Lcom/reandroid/arsc/item/IntegerItem;

    return-object p0
.end method

.method public getSpecStringPoolOffset()Lcom/reandroid/arsc/item/IntegerItem;
    .locals 0

    .line 71
    iget-object p0, p0, Lcom/reandroid/arsc/header/PackageHeader;->specStringPoolOffset:Lcom/reandroid/arsc/item/IntegerItem;

    return-object p0
.end method

.method public getTypeIdOffset()I
    .locals 2

    .line 84
    iget-object v0, p0, Lcom/reandroid/arsc/header/PackageHeader;->typeIdOffset:Lcom/reandroid/arsc/item/IntegerItem;

    invoke-virtual {v0}, Lcom/reandroid/arsc/item/IntegerItem;->getParent()Lcom/reandroid/arsc/base/Block;

    move-result-object v0

    if-nez v0, :cond_0

    .line 85
    iget-object v0, p0, Lcom/reandroid/arsc/header/PackageHeader;->typeIdOffset:Lcom/reandroid/arsc/item/IntegerItem;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/reandroid/arsc/item/IntegerItem;->set(I)V

    .line 87
    :cond_0
    iget-object p0, p0, Lcom/reandroid/arsc/header/PackageHeader;->typeIdOffset:Lcom/reandroid/arsc/item/IntegerItem;

    invoke-virtual {p0}, Lcom/reandroid/arsc/item/IntegerItem;->get()I

    move-result p0

    return p0
.end method

.method public getTypeIdOffsetItem()Lcom/reandroid/arsc/item/IntegerItem;
    .locals 0

    .line 77
    iget-object p0, p0, Lcom/reandroid/arsc/header/PackageHeader;->typeIdOffset:Lcom/reandroid/arsc/item/IntegerItem;

    return-object p0
.end method

.method public getTypeStringPoolCount()Lcom/reandroid/arsc/item/IntegerItem;
    .locals 0

    .line 68
    iget-object p0, p0, Lcom/reandroid/arsc/header/PackageHeader;->typeStringPoolCount:Lcom/reandroid/arsc/item/IntegerItem;

    return-object p0
.end method

.method public getTypeStringPoolOffset()Lcom/reandroid/arsc/item/IntegerItem;
    .locals 0

    .line 65
    iget-object p0, p0, Lcom/reandroid/arsc/header/PackageHeader;->typeStringPoolOffset:Lcom/reandroid/arsc/item/IntegerItem;

    return-object p0
.end method

.method onHeaderSizeLoaded(I)V
    .locals 1

    .line 91
    invoke-super {p0, p1}, Lcom/reandroid/arsc/header/HeaderBlock;->onHeaderSizeLoaded(I)V

    const/16 v0, 0x120

    if-ge p1, v0, :cond_0

    .line 93
    iget-object p1, p0, Lcom/reandroid/arsc/header/PackageHeader;->typeIdOffset:Lcom/reandroid/arsc/item/IntegerItem;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Lcom/reandroid/arsc/item/IntegerItem;->set(I)V

    .line 94
    iget-object p0, p0, Lcom/reandroid/arsc/header/PackageHeader;->typeIdOffsetContainer:Lcom/reandroid/arsc/container/SingleBlockContainer;

    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/container/SingleBlockContainer;->setItem(Lcom/reandroid/arsc/base/Block;)V

    :cond_0
    return-void
.end method

.method public setTypeIdOffset(I)V
    .locals 1

    .line 80
    iget-object v0, p0, Lcom/reandroid/arsc/header/PackageHeader;->typeIdOffset:Lcom/reandroid/arsc/item/IntegerItem;

    invoke-virtual {v0, p1}, Lcom/reandroid/arsc/item/IntegerItem;->set(I)V

    .line 81
    iget-object p1, p0, Lcom/reandroid/arsc/header/PackageHeader;->typeIdOffsetContainer:Lcom/reandroid/arsc/container/SingleBlockContainer;

    iget-object p0, p0, Lcom/reandroid/arsc/header/PackageHeader;->typeIdOffset:Lcom/reandroid/arsc/item/IntegerItem;

    invoke-virtual {p1, p0}, Lcom/reandroid/arsc/container/SingleBlockContainer;->setItem(Lcom/reandroid/arsc/base/Block;)V

    return-void
.end method
