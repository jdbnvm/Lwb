.class public Lcom/reandroid/dex/common/SectionItemContainer;
.super Lcom/reandroid/dex/common/SectionItem;

# interfaces
.implements Lcom/reandroid/arsc/base/BlockRefresh;
.implements Lcom/reandroid/dex/base/PositionedItem;
.implements Lcom/reandroid/arsc/base/OffsetSupplier;
.implements Lcom/reandroid/dex/base/OffsetReceiver;


# static fields
.field private static final EMPTY:[Lcom/reandroid/arsc/base/Block;


# instance fields
.field private final mChildBlocks:[Lcom/reandroid/arsc/base/Block;

.field private mReference:Lcom/reandroid/arsc/item/IntegerReference;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const/4 v0, 0x0

    new-array v0, v0, [Lcom/reandroid/arsc/base/Block;

    sput-object v0, Lcom/reandroid/dex/common/SectionItemContainer;->EMPTY:[Lcom/reandroid/arsc/base/Block;

    return-void
.end method

.method public constructor <init>(I)V
    .locals 1

    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/reandroid/dex/common/SectionItem;-><init>(I)V

    if-nez p1, :cond_0

    sget-object p1, Lcom/reandroid/dex/common/SectionItemContainer;->EMPTY:[Lcom/reandroid/arsc/base/Block;

    goto :goto_0

    :cond_0
    new-array p1, p1, [Lcom/reandroid/arsc/base/Block;

    :goto_0
    iput-object p1, p0, Lcom/reandroid/dex/common/SectionItemContainer;->mChildBlocks:[Lcom/reandroid/arsc/base/Block;

    return-void
.end method

.method private getChildBlocks()[Lcom/reandroid/arsc/base/Block;
    .locals 0

    iget-object p0, p0, Lcom/reandroid/dex/common/SectionItemContainer;->mChildBlocks:[Lcom/reandroid/arsc/base/Block;

    return-object p0
.end method

.method private skipReading(Lcom/reandroid/arsc/base/Block;Lcom/reandroid/arsc/io/BlockReader;)Z
    .locals 2

    instance-of v0, p1, Lcom/reandroid/arsc/base/OffsetSupplier;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    :cond_0
    check-cast p1, Lcom/reandroid/arsc/base/OffsetSupplier;

    invoke-interface {p1}, Lcom/reandroid/arsc/base/OffsetSupplier;->getOffsetReference()Lcom/reandroid/arsc/item/IntegerReference;

    move-result-object p1

    if-eqz p1, :cond_2

    invoke-interface {p1}, Lcom/reandroid/arsc/item/IntegerReference;->get()I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/common/SectionItemContainer;->isValidOffset(I)Z

    move-result p0

    if-nez p0, :cond_1

    const/4 p0, 0x1

    return p0

    :cond_1
    invoke-virtual {p2, p1}, Lcom/reandroid/arsc/io/BlockReader;->seek(I)V

    :cond_2
    return v1
.end method


# virtual methods
.method protected addChildBlock(ILcom/reandroid/arsc/base/Block;)V
    .locals 1

    iget-object v0, p0, Lcom/reandroid/dex/common/SectionItemContainer;->mChildBlocks:[Lcom/reandroid/arsc/base/Block;

    aput-object p2, v0, p1

    if-eqz p2, :cond_0

    invoke-virtual {p2, p1}, Lcom/reandroid/arsc/base/Block;->setIndex(I)V

    invoke-virtual {p2, p0}, Lcom/reandroid/arsc/base/Block;->setParent(Lcom/reandroid/arsc/base/Block;)V

    :cond_0
    return-void
.end method

.method public countBytes()I
    .locals 4

    invoke-virtual {p0}, Lcom/reandroid/dex/common/SectionItemContainer;->isNull()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    return v1

    :cond_0
    invoke-direct {p0}, Lcom/reandroid/dex/common/SectionItemContainer;->getChildBlocks()[Lcom/reandroid/arsc/base/Block;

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

    invoke-virtual {p0}, Lcom/reandroid/dex/common/SectionItemContainer;->isNull()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    return-object v1

    :cond_0
    invoke-direct {p0}, Lcom/reandroid/dex/common/SectionItemContainer;->getChildBlocks()[Lcom/reandroid/arsc/base/Block;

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

    invoke-static {v1, v3}, Lcom/reandroid/dex/common/SectionItemContainer;->addBytes([B[B)[B

    move-result-object v1

    :cond_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_3
    return-object v1
.end method

.method protected final getBytesInternal()[B
    .locals 1

    new-instance p0, Ljava/lang/RuntimeException;

    const-string v0, "Not block item"

    invoke-direct {p0, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method protected getChildBlockAt(I)Lcom/reandroid/arsc/base/Block;
    .locals 0

    iget-object p0, p0, Lcom/reandroid/dex/common/SectionItemContainer;->mChildBlocks:[Lcom/reandroid/arsc/base/Block;

    aget-object p0, p0, p1

    return-object p0
.end method

.method public getIdx()I
    .locals 0

    invoke-virtual {p0}, Lcom/reandroid/dex/common/SectionItemContainer;->getOffset()I

    move-result p0

    return p0
.end method

.method public getOffset()I
    .locals 0

    invoke-virtual {p0}, Lcom/reandroid/dex/common/SectionItemContainer;->getOffsetReference()Lcom/reandroid/arsc/item/IntegerReference;

    move-result-object p0

    if-eqz p0, :cond_0

    invoke-interface {p0}, Lcom/reandroid/arsc/item/IntegerReference;->get()I

    move-result p0

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public getOffsetReference()Lcom/reandroid/arsc/item/IntegerReference;
    .locals 0

    iget-object p0, p0, Lcom/reandroid/dex/common/SectionItemContainer;->mReference:Lcom/reandroid/arsc/item/IntegerReference;

    return-object p0
.end method

.method protected isValidOffset(I)Z
    .locals 0

    if-lez p1, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method protected nonCheckRead(Lcom/reandroid/arsc/io/BlockReader;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-direct {p0}, Lcom/reandroid/dex/common/SectionItemContainer;->getChildBlocks()[Lcom/reandroid/arsc/base/Block;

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

.method protected onBytesChanged()V
    .locals 1

    new-instance p0, Ljava/lang/RuntimeException;

    const-string v0, "Not block item"

    invoke-direct {p0, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p0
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
    invoke-direct {p0}, Lcom/reandroid/dex/common/SectionItemContainer;->getChildBlocks()[Lcom/reandroid/arsc/base/Block;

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
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-direct {p0}, Lcom/reandroid/dex/common/SectionItemContainer;->getChildBlocks()[Lcom/reandroid/arsc/base/Block;

    move-result-object v0

    if-eqz v0, :cond_1

    array-length v1, v0

    invoke-direct {p0, p0, p1}, Lcom/reandroid/dex/common/SectionItemContainer;->skipReading(Lcom/reandroid/arsc/base/Block;Lcom/reandroid/arsc/io/BlockReader;)Z

    move-result v2

    if-nez v2, :cond_1

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v3, v0, v2

    if-eqz v3, :cond_0

    invoke-direct {p0, v3, p1}, Lcom/reandroid/dex/common/SectionItemContainer;->skipReading(Lcom/reandroid/arsc/base/Block;Lcom/reandroid/arsc/io/BlockReader;)Z

    move-result v4

    if-nez v4, :cond_0

    invoke-virtual {v3, p1}, Lcom/reandroid/arsc/base/Block;->readBytes(Lcom/reandroid/arsc/io/BlockReader;)V

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method protected onRefreshed()V
    .locals 0

    return-void
.end method

.method public onWriteBytes(Ljava/io/OutputStream;)I
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p0}, Lcom/reandroid/dex/common/SectionItemContainer;->isNull()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    return v1

    :cond_0
    invoke-direct {p0}, Lcom/reandroid/dex/common/SectionItemContainer;->getChildBlocks()[Lcom/reandroid/arsc/base/Block;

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

.method public readBytes(Ljava/io/InputStream;)I
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    new-instance p0, Ljava/lang/RuntimeException;

    const-string p1, "Not block item"

    invoke-direct {p0, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public refresh()V
    .locals 1

    invoke-virtual {p0}, Lcom/reandroid/dex/common/SectionItemContainer;->isNull()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/dex/common/SectionItemContainer;->onPreRefresh()V

    invoke-virtual {p0}, Lcom/reandroid/dex/common/SectionItemContainer;->refreshChildes()V

    invoke-virtual {p0}, Lcom/reandroid/dex/common/SectionItemContainer;->onRefreshed()V

    return-void
.end method

.method protected refreshChildes()V
    .locals 4

    invoke-direct {p0}, Lcom/reandroid/dex/common/SectionItemContainer;->getChildBlocks()[Lcom/reandroid/arsc/base/Block;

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

.method public removeLastAlign()V
    .locals 0

    return-void
.end method

.method public setOffsetReference(Lcom/reandroid/arsc/item/IntegerReference;)V
    .locals 0

    iput-object p1, p0, Lcom/reandroid/dex/common/SectionItemContainer;->mReference:Lcom/reandroid/arsc/item/IntegerReference;

    return-void
.end method

.method public setPosition(I)V
    .locals 1

    invoke-virtual {p0}, Lcom/reandroid/dex/common/SectionItemContainer;->getOffsetReference()Lcom/reandroid/arsc/item/IntegerReference;

    move-result-object v0

    if-nez v0, :cond_0

    new-instance v0, Lcom/reandroid/arsc/item/NumberIntegerReference;

    invoke-direct {v0, p1}, Lcom/reandroid/arsc/item/NumberIntegerReference;-><init>(I)V

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/common/SectionItemContainer;->setOffsetReference(Lcom/reandroid/arsc/item/IntegerReference;)V

    return-void

    :cond_0
    invoke-interface {v0, p1}, Lcom/reandroid/arsc/item/IntegerReference;->set(I)V

    return-void
.end method
