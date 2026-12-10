.class public abstract Lcom/reandroid/graph/cleaners/UnusedClassComponentCleaner;
.super Lcom/reandroid/graph/cleaners/UnusedCleaner;
.source "UnusedClassComponentCleaner.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Lcom/reandroid/dex/model/Dex;",
        ">",
        "Lcom/reandroid/graph/cleaners/UnusedCleaner<",
        "TT;>;"
    }
.end annotation


# direct methods
.method public constructor <init>(Lcom/reandroid/graph/ApkBuildOption;Lcom/reandroid/apk/ApkModule;Lcom/reandroid/dex/model/DexClassRepository;)V
    .locals 0

    .line 34
    invoke-direct {p0, p1, p2, p3}, Lcom/reandroid/graph/cleaners/UnusedCleaner;-><init>(Lcom/reandroid/graph/ApkBuildOption;Lcom/reandroid/apk/ApkModule;Lcom/reandroid/dex/model/DexClassRepository;)V

    return-void
.end method


# virtual methods
.method public apply()V
    .locals 2

    .line 39
    invoke-virtual {p0}, Lcom/reandroid/graph/cleaners/UnusedClassComponentCleaner;->isEnabled()Z

    move-result v0

    if-nez v0, :cond_0

    .line 40
    const-string v0, "Skip"

    invoke-virtual {p0, v0}, Lcom/reandroid/graph/cleaners/UnusedClassComponentCleaner;->debug(Ljava/lang/String;)V

    return-void

    .line 43
    :cond_0
    const-string v0, "Searching for unused ..."

    invoke-virtual {p0, v0}, Lcom/reandroid/graph/cleaners/UnusedClassComponentCleaner;->verbose(Ljava/lang/String;)V

    .line 44
    invoke-virtual {p0}, Lcom/reandroid/graph/cleaners/UnusedClassComponentCleaner;->cleanUnusedInCleanableClasses()V

    .line 45
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Cleaned: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/reandroid/graph/cleaners/UnusedClassComponentCleaner;->getCount()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/reandroid/graph/cleaners/UnusedClassComponentCleaner;->verbose(Ljava/lang/String;)V

    return-void
.end method

.method protected cleanUnusedInClass(Lcom/reandroid/dex/model/DexClass;)V
    .locals 3

    .line 56
    invoke-virtual {p0, p1}, Lcom/reandroid/graph/cleaners/UnusedClassComponentCleaner;->listUnusedInClass(Lcom/reandroid/dex/model/DexClass;)Ljava/util/List;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 58
    invoke-virtual {p0}, Lcom/reandroid/graph/cleaners/UnusedClassComponentCleaner;->isDebugEnabled()Z

    move-result v0

    .line 59
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/reandroid/dex/model/Dex;

    if-eqz v0, :cond_0

    .line 61
    invoke-virtual {p0, v1}, Lcom/reandroid/graph/cleaners/UnusedClassComponentCleaner;->getDebugString(Lcom/reandroid/dex/model/Dex;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2}, Lcom/reandroid/graph/cleaners/UnusedClassComponentCleaner;->debug(Ljava/lang/String;)V

    .line 63
    :cond_0
    invoke-virtual {v1}, Lcom/reandroid/dex/model/Dex;->removeSelf()V

    .line 64
    invoke-virtual {p0}, Lcom/reandroid/graph/cleaners/UnusedClassComponentCleaner;->addCount()V

    goto :goto_0

    :cond_1
    return-void
.end method

.method protected cleanUnusedInCleanableClasses()V
    .locals 2

    .line 50
    invoke-virtual {p0}, Lcom/reandroid/graph/cleaners/UnusedClassComponentCleaner;->getCleanableClasses()Ljava/util/Iterator;

    move-result-object v0

    .line 51
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 52
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/reandroid/dex/model/DexClass;

    invoke-virtual {p0, v1}, Lcom/reandroid/graph/cleaners/UnusedClassComponentCleaner;->cleanUnusedInClass(Lcom/reandroid/dex/model/DexClass;)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method protected getCleanableClasses()Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/model/DexClass;",
            ">;"
        }
    .end annotation

    .line 70
    new-instance v0, Lcom/reandroid/graph/cleaners/UnusedClassComponentCleaner$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lcom/reandroid/graph/cleaners/UnusedClassComponentCleaner$$ExternalSyntheticLambda0;-><init>(Lcom/reandroid/graph/cleaners/UnusedClassComponentCleaner;)V

    invoke-virtual {p0, v0}, Lcom/reandroid/graph/cleaners/UnusedClassComponentCleaner;->getDexClasses(Ljava/util/function/Predicate;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method protected getDebugString(Lcom/reandroid/dex/model/Dex;)Ljava/lang/String;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)",
            "Ljava/lang/String;"
        }
    .end annotation

    .line 84
    instance-of p0, p1, Lcom/reandroid/dex/model/DexDeclaration;

    if-eqz p0, :cond_0

    .line 85
    check-cast p1, Lcom/reandroid/dex/model/DexDeclaration;

    invoke-virtual {p1}, Lcom/reandroid/dex/model/DexDeclaration;->getKey()Lcom/reandroid/dex/key/ProgramKey;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 87
    :cond_0
    invoke-virtual {p1}, Lcom/reandroid/dex/model/Dex;->toSmaliString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method protected isCleanableClass(Lcom/reandroid/dex/model/DexClass;)Z
    .locals 2

    .line 73
    invoke-virtual {p1}, Lcom/reandroid/dex/model/DexClass;->usesNative()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_1

    invoke-virtual {p1}, Lcom/reandroid/dex/model/DexClass;->isEnum()Z

    move-result v0

    if-nez v0, :cond_1

    .line 76
    invoke-virtual {p0}, Lcom/reandroid/graph/cleaners/UnusedClassComponentCleaner;->getBuildOption()Lcom/reandroid/graph/ApkBuildOption;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/graph/ApkBuildOption;->getKeepClasses()Ljava/util/function/Predicate;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 77
    invoke-virtual {p1}, Lcom/reandroid/dex/model/DexClass;->getKey()Lcom/reandroid/dex/key/TypeKey;

    move-result-object p1

    invoke-interface {p0, p1}, Ljava/util/function/Predicate;->test(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    return v1

    :cond_0
    const/4 p0, 0x1

    return p0

    :cond_1
    return v1
.end method

.method protected abstract listUnusedInClass(Lcom/reandroid/dex/model/DexClass;)Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/model/DexClass;",
            ")",
            "Ljava/util/List<",
            "TT;>;"
        }
    .end annotation
.end method
