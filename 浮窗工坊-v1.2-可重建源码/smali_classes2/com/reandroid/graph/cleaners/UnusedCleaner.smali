.class public abstract Lcom/reandroid/graph/cleaners/UnusedCleaner;
.super Lcom/reandroid/graph/BaseApkModuleProcessor;
.source "UnusedCleaner.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Lcom/reandroid/dex/model/Dex;",
        ">",
        "Lcom/reandroid/graph/BaseApkModuleProcessor;"
    }
.end annotation


# instance fields
.field private final buildOption:Lcom/reandroid/graph/ApkBuildOption;

.field private mCount:I


# direct methods
.method public constructor <init>(Lcom/reandroid/graph/ApkBuildOption;Lcom/reandroid/apk/ApkModule;Lcom/reandroid/dex/model/DexClassRepository;)V
    .locals 0

    .line 31
    invoke-direct {p0, p2, p3}, Lcom/reandroid/graph/BaseApkModuleProcessor;-><init>(Lcom/reandroid/apk/ApkModule;Lcom/reandroid/dex/model/DexClassRepository;)V

    .line 32
    iput-object p1, p0, Lcom/reandroid/graph/cleaners/UnusedCleaner;->buildOption:Lcom/reandroid/graph/ApkBuildOption;

    return-void
.end method


# virtual methods
.method public addCount()V
    .locals 1

    .line 44
    iget v0, p0, Lcom/reandroid/graph/cleaners/UnusedCleaner;->mCount:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/reandroid/graph/cleaners/UnusedCleaner;->mCount:I

    return-void
.end method

.method public getBuildOption()Lcom/reandroid/graph/ApkBuildOption;
    .locals 0

    .line 37
    iget-object p0, p0, Lcom/reandroid/graph/cleaners/UnusedCleaner;->buildOption:Lcom/reandroid/graph/ApkBuildOption;

    return-object p0
.end method

.method public getCount()I
    .locals 0

    .line 41
    iget p0, p0, Lcom/reandroid/graph/cleaners/UnusedCleaner;->mCount:I

    return p0
.end method

.method protected abstract isEnabled()Z
.end method

.method protected setCount(I)V
    .locals 0

    .line 47
    iput p1, p0, Lcom/reandroid/graph/cleaners/UnusedCleaner;->mCount:I

    return-void
.end method
