.class public Lcom/reandroid/dex/base/IndirectShort;
.super Lcom/reandroid/arsc/item/IndirectItem;
.source "IndirectShort.java"

# interfaces
.implements Lcom/reandroid/arsc/item/IntegerReference;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/reandroid/arsc/item/IndirectItem<",
        "Lcom/reandroid/arsc/item/BlockItem;",
        ">;",
        "Lcom/reandroid/arsc/item/IntegerReference;"
    }
.end annotation


# direct methods
.method public constructor <init>(Lcom/reandroid/arsc/item/BlockItem;I)V
    .locals 0

    .line 25
    invoke-direct {p0, p1, p2}, Lcom/reandroid/arsc/item/IndirectItem;-><init>(Lcom/reandroid/arsc/item/BlockItem;I)V

    return-void
.end method


# virtual methods
.method public get()I
    .locals 1

    .line 29
    invoke-virtual {p0}, Lcom/reandroid/dex/base/IndirectShort;->getBytesInternal()[B

    move-result-object v0

    invoke-virtual {p0}, Lcom/reandroid/dex/base/IndirectShort;->getOffset()I

    move-result p0

    invoke-static {v0, p0}, Lcom/reandroid/arsc/base/Block;->getShortUnsigned([BI)I

    move-result p0

    return p0
.end method

.method public isNull()Z
    .locals 1

    .line 36
    invoke-virtual {p0}, Lcom/reandroid/dex/base/IndirectShort;->getBytesInternal()[B

    move-result-object v0

    array-length v0, v0

    invoke-virtual {p0}, Lcom/reandroid/dex/base/IndirectShort;->getOffset()I

    move-result p0

    sub-int/2addr v0, p0

    const/4 p0, 0x2

    if-ge v0, p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public set(I)V
    .locals 1

    .line 33
    invoke-virtual {p0}, Lcom/reandroid/dex/base/IndirectShort;->getBytesInternal()[B

    move-result-object v0

    invoke-virtual {p0}, Lcom/reandroid/dex/base/IndirectShort;->getOffset()I

    move-result p0

    invoke-static {v0, p0, p1}, Lcom/reandroid/arsc/base/Block;->putShort([BII)V

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 1

    .line 40
    invoke-virtual {p0}, Lcom/reandroid/dex/base/IndirectShort;->isNull()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 41
    const-string p0, "NULL"

    return-object p0

    .line 43
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/dex/base/IndirectShort;->get()I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
