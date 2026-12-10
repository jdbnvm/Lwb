.class public Lcom/reandroid/archive/block/CertificateBlockV2;
.super Lcom/reandroid/archive/block/LengthPrefixedBytes;
.source "CertificateBlockV2.java"

# interfaces
.implements Lcom/reandroid/archive/block/CertificateBlock;


# direct methods
.method public constructor <init>()V
    .locals 1

    const/4 v0, 0x0

    .line 21
    invoke-direct {p0, v0}, Lcom/reandroid/archive/block/LengthPrefixedBytes;-><init>(Z)V

    return-void
.end method


# virtual methods
.method public getCertificateBytes()[B
    .locals 0

    .line 25
    invoke-virtual {p0}, Lcom/reandroid/archive/block/CertificateBlockV2;->getByteArray()Lcom/reandroid/arsc/item/ByteArray;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/arsc/item/ByteArray;->toArray()[B

    move-result-object p0

    invoke-virtual {p0}, [B->clone()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [B

    return-object p0
.end method

.method public setCertificate([B)V
    .locals 0

    .line 29
    invoke-virtual {p0}, Lcom/reandroid/archive/block/CertificateBlockV2;->getByteArray()Lcom/reandroid/arsc/item/ByteArray;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/item/ByteArray;->set([B)V

    return-void
.end method
