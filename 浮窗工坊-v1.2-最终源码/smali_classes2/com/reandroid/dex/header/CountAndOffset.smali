.class public Lcom/reandroid/dex/header/CountAndOffset;
.super Lcom/reandroid/dex/base/BlockIntegerPair;
.source "CountAndOffset.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 22
    invoke-direct {p0}, Lcom/reandroid/dex/base/BlockIntegerPair;-><init>()V

    return-void
.end method


# virtual methods
.method public getCount()I
    .locals 0

    .line 25
    invoke-virtual {p0}, Lcom/reandroid/dex/header/CountAndOffset;->getFirst()Lcom/reandroid/arsc/item/IntegerReference;

    move-result-object p0

    invoke-interface {p0}, Lcom/reandroid/arsc/item/IntegerReference;->get()I

    move-result p0

    return p0
.end method

.method public getOffset()I
    .locals 0

    .line 31
    invoke-virtual {p0}, Lcom/reandroid/dex/header/CountAndOffset;->getSecond()Lcom/reandroid/arsc/item/IntegerReference;

    move-result-object p0

    invoke-interface {p0}, Lcom/reandroid/arsc/item/IntegerReference;->get()I

    move-result p0

    return p0
.end method

.method public setCount(I)V
    .locals 0

    .line 28
    invoke-virtual {p0}, Lcom/reandroid/dex/header/CountAndOffset;->getFirst()Lcom/reandroid/arsc/item/IntegerReference;

    move-result-object p0

    invoke-interface {p0, p1}, Lcom/reandroid/arsc/item/IntegerReference;->set(I)V

    return-void
.end method

.method public setOffset(I)V
    .locals 0

    .line 34
    invoke-virtual {p0}, Lcom/reandroid/dex/header/CountAndOffset;->getSecond()Lcom/reandroid/arsc/item/IntegerReference;

    move-result-object p0

    invoke-interface {p0, p1}, Lcom/reandroid/arsc/item/IntegerReference;->set(I)V

    return-void
.end method
