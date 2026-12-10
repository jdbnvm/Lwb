.class public Lcom/reandroid/archive/block/LengthPrefixedBytes;
.super Lcom/reandroid/archive/block/LengthPrefixedBlock;
.source "LengthPrefixedBytes.java"


# instance fields
.field private final byteArray:Lcom/reandroid/arsc/item/ByteArray;


# direct methods
.method public constructor <init>(Z)V
    .locals 1

    const/4 v0, 0x1

    .line 23
    invoke-direct {p0, v0, p1}, Lcom/reandroid/archive/block/LengthPrefixedBlock;-><init>(IZ)V

    .line 24
    new-instance p1, Lcom/reandroid/arsc/item/ByteArray;

    invoke-direct {p1}, Lcom/reandroid/arsc/item/ByteArray;-><init>()V

    iput-object p1, p0, Lcom/reandroid/archive/block/LengthPrefixedBytes;->byteArray:Lcom/reandroid/arsc/item/ByteArray;

    .line 25
    invoke-virtual {p0, p1}, Lcom/reandroid/archive/block/LengthPrefixedBytes;->addChild(Lcom/reandroid/arsc/base/Block;)V

    return-void
.end method


# virtual methods
.method public getByteArray()Lcom/reandroid/arsc/item/ByteArray;
    .locals 0

    .line 29
    iget-object p0, p0, Lcom/reandroid/archive/block/LengthPrefixedBytes;->byteArray:Lcom/reandroid/arsc/item/ByteArray;

    return-object p0
.end method

.method protected onSizeLoaded(I)V
    .locals 0

    .line 33
    iget-object p0, p0, Lcom/reandroid/archive/block/LengthPrefixedBytes;->byteArray:Lcom/reandroid/arsc/item/ByteArray;

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/item/ByteArray;->setSize(I)V

    return-void
.end method
