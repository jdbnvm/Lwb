.class public abstract Lcom/reandroid/dex/model/DexCode;
.super Lcom/reandroid/dex/model/Dex;
.source "DexCode.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 20
    invoke-direct {p0}, Lcom/reandroid/dex/model/Dex;-><init>()V

    return-void
.end method


# virtual methods
.method public getClassRepository()Lcom/reandroid/dex/model/DexClassRepository;
    .locals 0

    .line 30
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexCode;->getDexMethod()Lcom/reandroid/dex/model/DexMethod;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexMethod;->getClassRepository()Lcom/reandroid/dex/model/DexClassRepository;

    move-result-object p0

    return-object p0
.end method

.method public getDexClass()Lcom/reandroid/dex/model/DexClass;
    .locals 0

    .line 26
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexCode;->getDexMethod()Lcom/reandroid/dex/model/DexMethod;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexMethod;->getDexClass()Lcom/reandroid/dex/model/DexClass;

    move-result-object p0

    return-object p0
.end method

.method public abstract getDexMethod()Lcom/reandroid/dex/model/DexMethod;
.end method
