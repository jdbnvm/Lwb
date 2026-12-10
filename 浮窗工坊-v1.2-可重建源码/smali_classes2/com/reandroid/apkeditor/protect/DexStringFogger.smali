.class public Lcom/reandroid/apkeditor/protect/DexStringFogger;
.super Lcom/reandroid/apkeditor/protect/DexConfuseTask;
.source "DexStringFogger.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 24
    invoke-direct {p0}, Lcom/reandroid/apkeditor/protect/DexConfuseTask;-><init>()V

    return-void
.end method


# virtual methods
.method public apply(Lcom/reandroid/dex/model/DexMethod;)Z
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method public confuseLevel()I
    .locals 0

    const p0, 0x7fffffff

    return p0
.end method

.method public isEnabled(I)Z
    .locals 0

    const/4 p0, 0x0

    return p0
.end method
