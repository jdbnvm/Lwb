.class public Lcom/reandroid/archive/block/v2/V2SignedData;
.super Lcom/reandroid/archive/block/LengthPrefixedBlock;
.source "V2SignedData.java"


# instance fields
.field private final signer:Lcom/reandroid/archive/block/v2/V2Signer;

.field private final unknown:Lcom/reandroid/archive/block/BottomBlock;


# direct methods
.method public constructor <init>()V
    .locals 2

    const/4 v0, 0x2

    const/4 v1, 0x0

    .line 30
    invoke-direct {p0, v0, v1}, Lcom/reandroid/archive/block/LengthPrefixedBlock;-><init>(IZ)V

    .line 31
    new-instance v0, Lcom/reandroid/archive/block/v2/V2Signer;

    invoke-direct {v0}, Lcom/reandroid/archive/block/v2/V2Signer;-><init>()V

    iput-object v0, p0, Lcom/reandroid/archive/block/v2/V2SignedData;->signer:Lcom/reandroid/archive/block/v2/V2Signer;

    .line 32
    new-instance v1, Lcom/reandroid/archive/block/BottomBlock;

    invoke-direct {v1}, Lcom/reandroid/archive/block/BottomBlock;-><init>()V

    iput-object v1, p0, Lcom/reandroid/archive/block/v2/V2SignedData;->unknown:Lcom/reandroid/archive/block/BottomBlock;

    .line 33
    invoke-virtual {p0, v0}, Lcom/reandroid/archive/block/v2/V2SignedData;->addChild(Lcom/reandroid/arsc/base/Block;)V

    .line 34
    invoke-virtual {p0, v1}, Lcom/reandroid/archive/block/v2/V2SignedData;->addChild(Lcom/reandroid/arsc/base/Block;)V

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

    .line 38
    invoke-virtual {p0}, Lcom/reandroid/archive/block/v2/V2SignedData;->getSigner()Lcom/reandroid/archive/block/v2/V2Signer;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/archive/block/v2/V2Signer;->getCertificates()Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public getSigner()Lcom/reandroid/archive/block/v2/V2Signer;
    .locals 0

    .line 41
    iget-object p0, p0, Lcom/reandroid/archive/block/v2/V2SignedData;->signer:Lcom/reandroid/archive/block/v2/V2Signer;

    return-object p0
.end method
