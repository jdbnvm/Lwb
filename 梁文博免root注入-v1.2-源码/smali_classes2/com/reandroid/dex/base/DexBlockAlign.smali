.class public Lcom/reandroid/dex/base/DexBlockAlign;
.super Lcom/reandroid/arsc/item/AlignItem;


# instance fields
.field private final block:Lcom/reandroid/arsc/base/Block;


# direct methods
.method public constructor <init>(Lcom/reandroid/arsc/base/Block;)V
    .locals 0

    invoke-direct {p0}, Lcom/reandroid/arsc/item/AlignItem;-><init>()V

    iput-object p1, p0, Lcom/reandroid/dex/base/DexBlockAlign;->block:Lcom/reandroid/arsc/base/Block;

    return-void
.end method


# virtual methods
.method public align()V
    .locals 1

    iget-object v0, p0, Lcom/reandroid/dex/base/DexBlockAlign;->block:Lcom/reandroid/arsc/base/Block;

    invoke-super {p0, v0}, Lcom/reandroid/arsc/item/AlignItem;->align(Lcom/reandroid/arsc/base/Block;)I

    return-void
.end method

.method public onReadBytes(Lcom/reandroid/arsc/io/BlockReader;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lcom/reandroid/dex/base/DexBlockAlign;->block:Lcom/reandroid/arsc/base/Block;

    invoke-super {p0, v0}, Lcom/reandroid/arsc/item/AlignItem;->align(Lcom/reandroid/arsc/base/Block;)I

    invoke-super {p0, p1}, Lcom/reandroid/arsc/item/AlignItem;->onReadBytes(Lcom/reandroid/arsc/io/BlockReader;)V

    return-void
.end method
