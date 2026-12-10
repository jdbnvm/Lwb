.class public Lcom/reandroid/arsc/array/SpecBlockArray;
.super Lcom/reandroid/arsc/base/BlockArray;
.source "SpecBlockArray.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/reandroid/arsc/base/BlockArray<",
        "Lcom/reandroid/arsc/chunk/SpecBlock;",
        ">;"
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 23
    invoke-direct {p0}, Lcom/reandroid/arsc/base/BlockArray;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic newInstance()Lcom/reandroid/arsc/base/Block;
    .locals 0

    .line 21
    invoke-virtual {p0}, Lcom/reandroid/arsc/array/SpecBlockArray;->newInstance()Lcom/reandroid/arsc/chunk/SpecBlock;

    move-result-object p0

    return-object p0
.end method

.method public newInstance()Lcom/reandroid/arsc/chunk/SpecBlock;
    .locals 0

    .line 27
    new-instance p0, Lcom/reandroid/arsc/chunk/SpecBlock;

    invoke-direct {p0}, Lcom/reandroid/arsc/chunk/SpecBlock;-><init>()V

    return-object p0
.end method

.method protected onRefreshed()V
    .locals 0

    return-void
.end method
