.class public Lcom/reandroid/arsc/list/StyleItemListEnd;
.super Lcom/reandroid/arsc/item/BlockItem;
.source "StyleItemListEnd.java"

# interfaces
.implements Lcom/reandroid/arsc/base/BlockRefresh;


# instance fields
.field private final stylesCount:Lcom/reandroid/arsc/item/IntegerReference;


# direct methods
.method public constructor <init>(Lcom/reandroid/arsc/item/IntegerReference;)V
    .locals 1

    const/4 v0, 0x0

    .line 31
    invoke-direct {p0, v0}, Lcom/reandroid/arsc/item/BlockItem;-><init>(I)V

    .line 32
    iput-object p1, p0, Lcom/reandroid/arsc/list/StyleItemListEnd;->stylesCount:Lcom/reandroid/arsc/item/IntegerReference;

    return-void
.end method

.method private updateSize()Z
    .locals 3

    .line 37
    iget-object v0, p0, Lcom/reandroid/arsc/list/StyleItemListEnd;->stylesCount:Lcom/reandroid/arsc/item/IntegerReference;

    invoke-interface {v0}, Lcom/reandroid/arsc/item/IntegerReference;->get()I

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    const/16 v0, 0x8

    goto :goto_0

    :cond_0
    move v0, v1

    .line 42
    :goto_0
    invoke-virtual {p0, v0, v1}, Lcom/reandroid/arsc/list/StyleItemListEnd;->setBytesLength(IZ)V

    if-eqz v0, :cond_2

    .line 45
    invoke-virtual {p0}, Lcom/reandroid/arsc/list/StyleItemListEnd;->getBytesInternal()[B

    move-result-object p0

    :goto_1
    if-ge v1, v0, :cond_1

    const/4 v2, -0x1

    .line 47
    aput-byte v2, p0, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    :cond_1
    const/4 p0, 0x1

    return p0

    :cond_2
    return v1
.end method


# virtual methods
.method public onReadBytes(Lcom/reandroid/arsc/io/BlockReader;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 59
    invoke-direct {p0}, Lcom/reandroid/arsc/list/StyleItemListEnd;->updateSize()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 60
    invoke-super {p0, p1}, Lcom/reandroid/arsc/item/BlockItem;->onReadBytes(Lcom/reandroid/arsc/io/BlockReader;)V

    :cond_0
    return-void
.end method

.method public refresh()V
    .locals 0

    .line 55
    invoke-direct {p0}, Lcom/reandroid/arsc/list/StyleItemListEnd;->updateSize()Z

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 0

    .line 66
    invoke-virtual {p0}, Lcom/reandroid/arsc/list/StyleItemListEnd;->getBytesInternal()[B

    move-result-object p0

    invoke-static {p0}, Lcom/reandroid/utils/HexUtil;->toHexString([B)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
