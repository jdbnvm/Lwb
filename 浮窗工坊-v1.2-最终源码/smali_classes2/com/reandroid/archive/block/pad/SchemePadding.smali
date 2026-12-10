.class public Lcom/reandroid/archive/block/pad/SchemePadding;
.super Lcom/reandroid/archive/block/SignatureScheme;
.source "SchemePadding.java"


# instance fields
.field private final byteArray:Lcom/reandroid/arsc/item/ByteArray;


# direct methods
.method public constructor <init>()V
    .locals 2

    const/4 v0, 0x1

    .line 32
    sget-object v1, Lcom/reandroid/archive/block/SignatureId;->PADDING:Lcom/reandroid/archive/block/SignatureId;

    invoke-direct {p0, v0, v1}, Lcom/reandroid/archive/block/SignatureScheme;-><init>(ILcom/reandroid/archive/block/SignatureId;)V

    .line 33
    new-instance v0, Lcom/reandroid/arsc/item/ByteArray;

    invoke-direct {v0}, Lcom/reandroid/arsc/item/ByteArray;-><init>()V

    iput-object v0, p0, Lcom/reandroid/archive/block/pad/SchemePadding;->byteArray:Lcom/reandroid/arsc/item/ByteArray;

    .line 34
    invoke-virtual {p0, v0}, Lcom/reandroid/archive/block/pad/SchemePadding;->addChild(Lcom/reandroid/arsc/base/Block;)V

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

    .line 52
    invoke-static {}, Lcom/reandroid/utils/collection/EmptyIterator;->of()Lcom/reandroid/utils/collection/EmptyIterator;

    move-result-object p0

    return-object p0
.end method

.method public getPadding()I
    .locals 0

    .line 37
    iget-object p0, p0, Lcom/reandroid/archive/block/pad/SchemePadding;->byteArray:Lcom/reandroid/arsc/item/ByteArray;

    invoke-virtual {p0}, Lcom/reandroid/arsc/item/ByteArray;->size()I

    move-result p0

    return p0
.end method

.method public getPaddingBytes()[B
    .locals 0

    .line 43
    iget-object p0, p0, Lcom/reandroid/archive/block/pad/SchemePadding;->byteArray:Lcom/reandroid/arsc/item/ByteArray;

    invoke-virtual {p0}, Lcom/reandroid/arsc/item/ByteArray;->getBytes()[B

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

    .line 57
    invoke-virtual {p0}, Lcom/reandroid/archive/block/pad/SchemePadding;->getSignatureInfo()Lcom/reandroid/archive/block/SignatureInfo;

    move-result-object v0

    .line 58
    invoke-virtual {v0}, Lcom/reandroid/archive/block/SignatureInfo;->getDataSize()J

    move-result-wide v0

    long-to-int v0, v0

    add-int/lit8 v0, v0, -0x4

    .line 59
    iget-object v1, p0, Lcom/reandroid/archive/block/pad/SchemePadding;->byteArray:Lcom/reandroid/arsc/item/ByteArray;

    invoke-virtual {v1, v0}, Lcom/reandroid/arsc/item/ByteArray;->setSize(I)V

    .line 60
    invoke-super {p0, p1}, Lcom/reandroid/archive/block/SignatureScheme;->onReadBytes(Lcom/reandroid/arsc/io/BlockReader;)V

    return-void
.end method

.method public setPadding(I)V
    .locals 0

    .line 40
    iget-object p0, p0, Lcom/reandroid/archive/block/pad/SchemePadding;->byteArray:Lcom/reandroid/arsc/item/ByteArray;

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/item/ByteArray;->setSize(I)V

    return-void
.end method

.method public setPadding([B)V
    .locals 0

    .line 46
    iget-object p0, p0, Lcom/reandroid/archive/block/pad/SchemePadding;->byteArray:Lcom/reandroid/arsc/item/ByteArray;

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/item/ByteArray;->set([B)V

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 64
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "padding = "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/reandroid/archive/block/pad/SchemePadding;->getPadding()I

    move-result p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
