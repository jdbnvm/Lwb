.class Lcom/reandroid/archive/block/v2/V2SignedDataList$1;
.super Lcom/reandroid/utils/collection/IterableIterator;
.source "V2SignedDataList.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/reandroid/archive/block/v2/V2SignedDataList;->getCertificates()Ljava/util/Iterator;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/reandroid/utils/collection/IterableIterator<",
        "Lcom/reandroid/archive/block/v2/V2SignedData;",
        "Lcom/reandroid/archive/block/CertificateBlock;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/reandroid/archive/block/v2/V2SignedDataList;


# direct methods
.method constructor <init>(Lcom/reandroid/archive/block/v2/V2SignedDataList;Ljava/util/Iterator;)V
    .locals 0

    .line 31
    iput-object p1, p0, Lcom/reandroid/archive/block/v2/V2SignedDataList$1;->this$0:Lcom/reandroid/archive/block/v2/V2SignedDataList;

    invoke-direct {p0, p2}, Lcom/reandroid/utils/collection/IterableIterator;-><init>(Ljava/util/Iterator;)V

    return-void
.end method


# virtual methods
.method public iterator(Lcom/reandroid/archive/block/v2/V2SignedData;)Ljava/util/Iterator;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/archive/block/v2/V2SignedData;",
            ")",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/archive/block/CertificateBlock;",
            ">;"
        }
    .end annotation

    .line 34
    invoke-virtual {p1}, Lcom/reandroid/archive/block/v2/V2SignedData;->getCertificates()Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic iterator(Ljava/lang/Object;)Ljava/util/Iterator;
    .locals 0

    .line 31
    check-cast p1, Lcom/reandroid/archive/block/v2/V2SignedData;

    invoke-virtual {p0, p1}, Lcom/reandroid/archive/block/v2/V2SignedDataList$1;->iterator(Lcom/reandroid/archive/block/v2/V2SignedData;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method
