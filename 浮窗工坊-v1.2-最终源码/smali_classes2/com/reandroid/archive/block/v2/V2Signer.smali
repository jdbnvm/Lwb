.class public Lcom/reandroid/archive/block/v2/V2Signer;
.super Lcom/reandroid/archive/block/LengthPrefixedBlock;
.source "V2Signer.java"


# instance fields
.field private final certificateBlockList:Lcom/reandroid/archive/block/CertificateBlockList;

.field private final unknown:Lcom/reandroid/archive/block/BottomBlock;

.field private final v2Signature:Lcom/reandroid/archive/block/v2/V2Signature;


# direct methods
.method public constructor <init>()V
    .locals 3

    const/4 v0, 0x3

    const/4 v1, 0x0

    .line 29
    invoke-direct {p0, v0, v1}, Lcom/reandroid/archive/block/LengthPrefixedBlock;-><init>(IZ)V

    .line 30
    new-instance v0, Lcom/reandroid/archive/block/v2/V2Signature;

    invoke-direct {v0}, Lcom/reandroid/archive/block/v2/V2Signature;-><init>()V

    iput-object v0, p0, Lcom/reandroid/archive/block/v2/V2Signer;->v2Signature:Lcom/reandroid/archive/block/v2/V2Signature;

    .line 31
    new-instance v1, Lcom/reandroid/archive/block/CertificateBlockList;

    invoke-direct {v1}, Lcom/reandroid/archive/block/CertificateBlockList;-><init>()V

    iput-object v1, p0, Lcom/reandroid/archive/block/v2/V2Signer;->certificateBlockList:Lcom/reandroid/archive/block/CertificateBlockList;

    .line 32
    new-instance v2, Lcom/reandroid/archive/block/BottomBlock;

    invoke-direct {v2}, Lcom/reandroid/archive/block/BottomBlock;-><init>()V

    iput-object v2, p0, Lcom/reandroid/archive/block/v2/V2Signer;->unknown:Lcom/reandroid/archive/block/BottomBlock;

    .line 33
    invoke-virtual {p0, v0}, Lcom/reandroid/archive/block/v2/V2Signer;->addChild(Lcom/reandroid/arsc/base/Block;)V

    .line 34
    invoke-virtual {p0, v1}, Lcom/reandroid/archive/block/v2/V2Signer;->addChild(Lcom/reandroid/arsc/base/Block;)V

    .line 35
    invoke-virtual {p0, v2}, Lcom/reandroid/archive/block/v2/V2Signer;->addChild(Lcom/reandroid/arsc/base/Block;)V

    return-void
.end method


# virtual methods
.method public addCertificateBlock(Lcom/reandroid/archive/block/CertificateBlockV2;)V
    .locals 0

    .line 41
    iget-object p0, p0, Lcom/reandroid/archive/block/v2/V2Signer;->certificateBlockList:Lcom/reandroid/archive/block/CertificateBlockList;

    invoke-virtual {p0, p1}, Lcom/reandroid/archive/block/CertificateBlockList;->add(Lcom/reandroid/arsc/base/Block;)Lcom/reandroid/arsc/base/Block;

    return-void
.end method

.method public getCertificates()Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/archive/block/CertificateBlock;",
            ">;"
        }
    .end annotation

    .line 38
    iget-object p0, p0, Lcom/reandroid/archive/block/v2/V2Signer;->certificateBlockList:Lcom/reandroid/archive/block/CertificateBlockList;

    invoke-virtual {p0}, Lcom/reandroid/archive/block/CertificateBlockList;->iterator()Ljava/util/Iterator;

    move-result-object p0

    const-class v0, Lcom/reandroid/archive/block/CertificateBlock;

    invoke-static {p0, v0}, Lcom/reandroid/utils/collection/InstanceIterator;->of(Ljava/util/Iterator;Ljava/lang/Class;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public removeCertificateBlock(Lcom/reandroid/archive/block/CertificateBlockV2;)V
    .locals 0

    .line 44
    iget-object p0, p0, Lcom/reandroid/archive/block/v2/V2Signer;->certificateBlockList:Lcom/reandroid/archive/block/CertificateBlockList;

    invoke-virtual {p0, p1}, Lcom/reandroid/archive/block/CertificateBlockList;->remove(Lcom/reandroid/arsc/base/Block;)Z

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 48
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-super {p0}, Lcom/reandroid/archive/block/LengthPrefixedBlock;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", sig="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/reandroid/archive/block/v2/V2Signer;->v2Signature:Lcom/reandroid/archive/block/v2/V2Signature;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", certs="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object p0, p0, Lcom/reandroid/archive/block/v2/V2Signer;->certificateBlockList:Lcom/reandroid/archive/block/CertificateBlockList;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
