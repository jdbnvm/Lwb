.class public abstract Lcom/reandroid/archive/block/SignatureScheme;
.super Lcom/reandroid/arsc/container/ExpandableBlockContainer;
.source "SignatureScheme.java"


# instance fields
.field private final signatureId:Lcom/reandroid/archive/block/SignatureId;


# direct methods
.method public constructor <init>(ILcom/reandroid/archive/block/SignatureId;)V
    .locals 0

    .line 27
    invoke-direct {p0, p1}, Lcom/reandroid/arsc/container/ExpandableBlockContainer;-><init>(I)V

    .line 28
    iput-object p2, p0, Lcom/reandroid/archive/block/SignatureScheme;->signatureId:Lcom/reandroid/archive/block/SignatureId;

    return-void
.end method


# virtual methods
.method public abstract getCertificates()Ljava/util/Iterator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/archive/block/CertificateBlock;",
            ">;"
        }
    .end annotation
.end method

.method public getSignatureId()Lcom/reandroid/archive/block/SignatureId;
    .locals 0

    .line 33
    iget-object p0, p0, Lcom/reandroid/archive/block/SignatureScheme;->signatureId:Lcom/reandroid/archive/block/SignatureId;

    return-object p0
.end method

.method public getSignatureInfo()Lcom/reandroid/archive/block/SignatureInfo;
    .locals 1

    .line 37
    const-class v0, Lcom/reandroid/archive/block/SignatureInfo;

    invoke-virtual {p0, v0}, Lcom/reandroid/archive/block/SignatureScheme;->getParent(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/reandroid/archive/block/SignatureInfo;

    return-object p0
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 41
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "id="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/reandroid/archive/block/SignatureScheme;->getSignatureId()Lcom/reandroid/archive/block/SignatureId;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
