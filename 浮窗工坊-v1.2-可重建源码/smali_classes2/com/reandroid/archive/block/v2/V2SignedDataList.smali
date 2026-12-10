.class public Lcom/reandroid/archive/block/v2/V2SignedDataList;
.super Lcom/reandroid/archive/block/LengthPrefixedList;
.source "V2SignedDataList.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/reandroid/archive/block/LengthPrefixedList<",
        "Lcom/reandroid/archive/block/v2/V2SignedData;",
        ">;"
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 1

    const/4 v0, 0x0

    .line 27
    invoke-direct {p0, v0}, Lcom/reandroid/archive/block/LengthPrefixedList;-><init>(Z)V

    return-void
.end method


# virtual methods
.method public getCertificates()Ljava/util/Iterator;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/archive/block/CertificateBlock;",
            ">;"
        }
    .end annotation

    .line 31
    new-instance v0, Lcom/reandroid/archive/block/v2/V2SignedDataList$1;

    invoke-virtual {p0}, Lcom/reandroid/archive/block/v2/V2SignedDataList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    invoke-direct {v0, p0, v1}, Lcom/reandroid/archive/block/v2/V2SignedDataList$1;-><init>(Lcom/reandroid/archive/block/v2/V2SignedDataList;Ljava/util/Iterator;)V

    return-object v0
.end method

.method public newInstance()Lcom/reandroid/archive/block/v2/V2SignedData;
    .locals 0

    .line 40
    new-instance p0, Lcom/reandroid/archive/block/v2/V2SignedData;

    invoke-direct {p0}, Lcom/reandroid/archive/block/v2/V2SignedData;-><init>()V

    return-object p0
.end method

.method public bridge synthetic newInstance()Lcom/reandroid/arsc/base/Block;
    .locals 0

    .line 24
    invoke-virtual {p0}, Lcom/reandroid/archive/block/v2/V2SignedDataList;->newInstance()Lcom/reandroid/archive/block/v2/V2SignedData;

    move-result-object p0

    return-object p0
.end method
