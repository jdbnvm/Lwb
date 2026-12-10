.class public abstract Lcom/reandroid/graph/BaseApkModuleProcessor;
.super Lcom/reandroid/graph/BaseDexClassProcessor;
.source "BaseApkModuleProcessor.java"


# instance fields
.field private final apkModule:Lcom/reandroid/apk/ApkModule;


# direct methods
.method public constructor <init>(Lcom/reandroid/apk/ApkModule;Lcom/reandroid/dex/model/DexClassRepository;)V
    .locals 0

    .line 27
    invoke-direct {p0, p2}, Lcom/reandroid/graph/BaseDexClassProcessor;-><init>(Lcom/reandroid/dex/model/DexClassRepository;)V

    .line 28
    iput-object p1, p0, Lcom/reandroid/graph/BaseApkModuleProcessor;->apkModule:Lcom/reandroid/apk/ApkModule;

    return-void
.end method


# virtual methods
.method public getApkModule()Lcom/reandroid/apk/ApkModule;
    .locals 0

    .line 35
    iget-object p0, p0, Lcom/reandroid/graph/BaseApkModuleProcessor;->apkModule:Lcom/reandroid/apk/ApkModule;

    return-object p0
.end method

.method public getZipEntryMap()Lcom/reandroid/archive/ZipEntryMap;
    .locals 0

    .line 32
    invoke-virtual {p0}, Lcom/reandroid/graph/BaseApkModuleProcessor;->getApkModule()Lcom/reandroid/apk/ApkModule;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/apk/ApkModule;->getZipEntryMap()Lcom/reandroid/archive/ZipEntryMap;

    move-result-object p0

    return-object p0
.end method
