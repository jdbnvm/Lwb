.class public Lcom/reandroid/archive/block/UnknownScheme;
.super Lcom/reandroid/archive/block/SignatureScheme;
.source "UnknownScheme.java"


# instance fields
.field private final byteArray:Lcom/reandroid/arsc/item/ByteArray;


# direct methods
.method public constructor <init>(Lcom/reandroid/archive/block/SignatureId;)V
    .locals 1

    const/4 v0, 0x1

    .line 30
    invoke-direct {p0, v0, p1}, Lcom/reandroid/archive/block/SignatureScheme;-><init>(ILcom/reandroid/archive/block/SignatureId;)V

    .line 31
    new-instance p1, Lcom/reandroid/arsc/item/ByteArray;

    invoke-direct {p1}, Lcom/reandroid/arsc/item/ByteArray;-><init>()V

    iput-object p1, p0, Lcom/reandroid/archive/block/UnknownScheme;->byteArray:Lcom/reandroid/arsc/item/ByteArray;

    .line 32
    invoke-virtual {p0, p1}, Lcom/reandroid/archive/block/UnknownScheme;->addChild(Lcom/reandroid/arsc/base/Block;)V

    return-void
.end method


# virtual methods
.method public getCertificates()Ljava/util/Iterator;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/archive/block/CertificateBlock;",
            ">;"
        }
    .end annotation

    .line 44
    invoke-static {}, Lcom/reandroid/utils/collection/EmptyIterator;->of()Lcom/reandroid/utils/collection/EmptyIterator;

    move-result-object p0

    return-object p0
.end method

.method public onReadBytes(Lcom/reandroid/arsc/io/BlockReader;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 36
    invoke-virtual {p0}, Lcom/reandroid/archive/block/UnknownScheme;->getSignatureInfo()Lcom/reandroid/archive/block/SignatureInfo;

    move-result-object v0

    .line 37
    invoke-virtual {v0}, Lcom/reandroid/archive/block/SignatureInfo;->getDataSize()J

    move-result-wide v0

    long-to-int v0, v0

    add-int/lit8 v0, v0, -0x4

    .line 38
    iget-object v1, p0, Lcom/reandroid/archive/block/UnknownScheme;->byteArray:Lcom/reandroid/arsc/item/ByteArray;

    invoke-virtual {v1, v0}, Lcom/reandroid/arsc/item/ByteArray;->setSize(I)V

    .line 39
    invoke-super {p0, p1}, Lcom/reandroid/archive/block/SignatureScheme;->onReadBytes(Lcom/reandroid/arsc/io/BlockReader;)V

    return-void
.end method
