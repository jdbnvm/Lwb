.class public Lcom/reandroid/archive/block/v2/SchemeV2;
.super Lcom/reandroid/archive/block/SignatureScheme;
.source "SchemeV2.java"


# instance fields
.field private final signedDataList:Lcom/reandroid/archive/block/v2/V2SignedDataList;


# direct methods
.method public constructor <init>()V
    .locals 2

    const/4 v0, 0x1

    .line 30
    sget-object v1, Lcom/reandroid/archive/block/SignatureId;->V2:Lcom/reandroid/archive/block/SignatureId;

    invoke-direct {p0, v0, v1}, Lcom/reandroid/archive/block/SignatureScheme;-><init>(ILcom/reandroid/archive/block/SignatureId;)V

    .line 31
    new-instance v0, Lcom/reandroid/archive/block/v2/V2SignedDataList;

    invoke-direct {v0}, Lcom/reandroid/archive/block/v2/V2SignedDataList;-><init>()V

    iput-object v0, p0, Lcom/reandroid/archive/block/v2/SchemeV2;->signedDataList:Lcom/reandroid/archive/block/v2/V2SignedDataList;

    .line 32
    invoke-virtual {p0, v0}, Lcom/reandroid/archive/block/v2/SchemeV2;->addChild(Lcom/reandroid/arsc/base/Block;)V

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

    .line 37
    invoke-virtual {p0}, Lcom/reandroid/archive/block/v2/SchemeV2;->getSignedDataList()Lcom/reandroid/archive/block/v2/V2SignedDataList;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/archive/block/v2/V2SignedDataList;->getCertificates()Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public getSignedDataList()Lcom/reandroid/archive/block/v2/V2SignedDataList;
    .locals 0

    .line 41
    iget-object p0, p0, Lcom/reandroid/archive/block/v2/SchemeV2;->signedDataList:Lcom/reandroid/archive/block/v2/V2SignedDataList;

    return-object p0
.end method
