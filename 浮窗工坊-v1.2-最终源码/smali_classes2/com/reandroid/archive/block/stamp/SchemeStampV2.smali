.class public Lcom/reandroid/archive/block/stamp/SchemeStampV2;
.super Lcom/reandroid/archive/block/UnknownScheme;
.source "SchemeStampV2.java"


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 24
    sget-object v0, Lcom/reandroid/archive/block/SignatureId;->STAMP_V2:Lcom/reandroid/archive/block/SignatureId;

    invoke-direct {p0, v0}, Lcom/reandroid/archive/block/UnknownScheme;-><init>(Lcom/reandroid/archive/block/SignatureId;)V

    return-void
.end method
