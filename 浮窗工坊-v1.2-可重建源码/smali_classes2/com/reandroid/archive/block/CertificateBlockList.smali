.class public Lcom/reandroid/archive/block/CertificateBlockList;
.super Lcom/reandroid/archive/block/LengthPrefixedList;
.source "CertificateBlockList.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/reandroid/archive/block/LengthPrefixedList<",
        "Lcom/reandroid/archive/block/CertificateBlockV2;",
        ">;"
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 1

    const/4 v0, 0x0

    .line 21
    invoke-direct {p0, v0}, Lcom/reandroid/archive/block/LengthPrefixedList;-><init>(Z)V

    return-void
.end method


# virtual methods
.method public newInstance()Lcom/reandroid/archive/block/CertificateBlockV2;
    .locals 0

    .line 25
    new-instance p0, Lcom/reandroid/archive/block/CertificateBlockV2;

    invoke-direct {p0}, Lcom/reandroid/archive/block/CertificateBlockV2;-><init>()V

    return-object p0
.end method

.method public bridge synthetic newInstance()Lcom/reandroid/arsc/base/Block;
    .locals 0

    .line 19
    invoke-virtual {p0}, Lcom/reandroid/archive/block/CertificateBlockList;->newInstance()Lcom/reandroid/archive/block/CertificateBlockV2;

    move-result-object p0

    return-object p0
.end method
