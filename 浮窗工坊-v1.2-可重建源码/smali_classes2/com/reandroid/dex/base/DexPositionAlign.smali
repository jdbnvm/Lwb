.class public Lcom/reandroid/dex/base/DexPositionAlign;
.super Lcom/reandroid/arsc/item/AlignItem;
.source "DexPositionAlign.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 26
    invoke-direct {p0}, Lcom/reandroid/arsc/item/AlignItem;-><init>()V

    return-void
.end method

.method public constructor <init>(I)V
    .locals 0

    .line 30
    invoke-direct {p0, p1}, Lcom/reandroid/arsc/item/AlignItem;-><init>(I)V

    return-void
.end method


# virtual methods
.method public onReadBytes(Lcom/reandroid/arsc/io/BlockReader;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 35
    invoke-virtual {p1}, Lcom/reandroid/arsc/io/BlockReader;->getPosition()I

    move-result v0

    invoke-super {p0, v0}, Lcom/reandroid/arsc/item/AlignItem;->align(I)I

    .line 36
    invoke-super {p0, p1}, Lcom/reandroid/arsc/item/AlignItem;->onReadBytes(Lcom/reandroid/arsc/io/BlockReader;)V

    return-void
.end method
