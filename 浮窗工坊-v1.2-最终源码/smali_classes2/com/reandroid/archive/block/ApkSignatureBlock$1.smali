.class Lcom/reandroid/archive/block/ApkSignatureBlock$1;
.super Lcom/reandroid/utils/collection/IterableIterator;
.source "ApkSignatureBlock.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/reandroid/archive/block/ApkSignatureBlock;->getCertificates()Ljava/util/Iterator;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/reandroid/utils/collection/IterableIterator<",
        "Lcom/reandroid/archive/block/SignatureInfo;",
        "Lcom/reandroid/archive/block/CertificateBlock;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/reandroid/archive/block/ApkSignatureBlock;


# direct methods
.method constructor <init>(Lcom/reandroid/archive/block/ApkSignatureBlock;Ljava/util/Iterator;)V
    .locals 0

    .line 41
    iput-object p1, p0, Lcom/reandroid/archive/block/ApkSignatureBlock$1;->this$0:Lcom/reandroid/archive/block/ApkSignatureBlock;

    invoke-direct {p0, p2}, Lcom/reandroid/utils/collection/IterableIterator;-><init>(Ljava/util/Iterator;)V

    return-void
.end method


# virtual methods
.method public iterator(Lcom/reandroid/archive/block/SignatureInfo;)Ljava/util/Iterator;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/archive/block/SignatureInfo;",
            ")",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/archive/block/CertificateBlock;",
            ">;"
        }
    .end annotation

    .line 44
    invoke-virtual {p1}, Lcom/reandroid/archive/block/SignatureInfo;->getCertificates()Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic iterator(Ljava/lang/Object;)Ljava/util/Iterator;
    .locals 0

    .line 41
    check-cast p1, Lcom/reandroid/archive/block/SignatureInfo;

    invoke-virtual {p0, p1}, Lcom/reandroid/archive/block/ApkSignatureBlock$1;->iterator(Lcom/reandroid/archive/block/SignatureInfo;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method
