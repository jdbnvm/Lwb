.class public Lcom/reandroid/graph/cleaners/UnusedClassesCleaner;
.super Lcom/reandroid/graph/cleaners/UnusedCleaner;
.source "UnusedClassesCleaner.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/reandroid/graph/cleaners/UnusedCleaner<",
        "Lcom/reandroid/dex/model/DexClass;",
        ">;"
    }
.end annotation


# static fields
.field private static final MAXIMUM_CYCLE:I = 0x19


# instance fields
.field private vitalClassesSet:Lcom/reandroid/graph/VitalClassesSet;


# direct methods
.method public constructor <init>(Lcom/reandroid/graph/ApkBuildOption;Lcom/reandroid/apk/ApkModule;Lcom/reandroid/dex/model/DexClassRepository;)V
    .locals 0

    .line 35
    invoke-direct {p0, p1, p2, p3}, Lcom/reandroid/graph/cleaners/UnusedCleaner;-><init>(Lcom/reandroid/graph/ApkBuildOption;Lcom/reandroid/apk/ApkModule;Lcom/reandroid/dex/model/DexClassRepository;)V

    return-void
.end method

.method private cleanCyclic()V
    .locals 5

    const/4 v0, 0x0

    const/4 v1, 0x1

    move v2, v1

    move v1, v0

    :goto_0
    const/16 v3, 0x19

    if-ge v0, v3, :cond_0

    if-lez v2, :cond_0

    add-int/lit8 v0, v0, 0x1

    .line 67
    invoke-direct {p0}, Lcom/reandroid/graph/cleaners/UnusedClassesCleaner;->scanRequiredClasses()Ljava/util/Set;

    move-result-object v2

    .line 68
    invoke-direct {p0, v2}, Lcom/reandroid/graph/cleaners/UnusedClassesCleaner;->debugReportClassesToRemove(Ljava/util/Set;)V

    .line 69
    invoke-direct {p0, v2}, Lcom/reandroid/graph/cleaners/UnusedClassesCleaner;->cleanUnusedClasses(Ljava/util/Set;)I

    move-result v2

    add-int/2addr v1, v2

    .line 71
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "Cycle: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ", removed: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ", total: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p0, v3}, Lcom/reandroid/graph/cleaners/UnusedClassesCleaner;->verbose(Ljava/lang/String;)V

    goto :goto_0

    .line 73
    :cond_0
    invoke-virtual {p0, v1}, Lcom/reandroid/graph/cleaners/UnusedClassesCleaner;->setCount(I)V

    return-void
.end method

.method private cleanUnusedClasses(Ljava/util/Set;)I
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "Lcom/reandroid/dex/key/TypeKey;",
            ">;)I"
        }
    .end annotation

    .line 76
    invoke-virtual {p0}, Lcom/reandroid/graph/cleaners/UnusedClassesCleaner;->getClassRepository()Lcom/reandroid/dex/model/DexClassRepository;

    move-result-object v0

    .line 77
    invoke-interface {v0}, Lcom/reandroid/dex/model/DexClassRepository;->getDexClassesCount()I

    move-result v1

    .line 78
    new-instance v2, Lcom/reandroid/graph/cleaners/UnusedClassesCleaner$$ExternalSyntheticLambda1;

    invoke-direct {v2, p1}, Lcom/reandroid/graph/cleaners/UnusedClassesCleaner$$ExternalSyntheticLambda1;-><init>(Ljava/util/Set;)V

    invoke-interface {v0, v2}, Lcom/reandroid/dex/model/DexClassRepository;->removeClassesWithKeys(Ljava/util/function/Predicate;)Z

    .line 79
    invoke-interface {v0}, Lcom/reandroid/dex/model/DexClassRepository;->getDexClassesCount()I

    move-result p1

    sub-int/2addr v1, p1

    .line 80
    invoke-virtual {p0, v1}, Lcom/reandroid/graph/cleaners/UnusedClassesCleaner;->setCount(I)V

    if-eqz v1, :cond_0

    .line 82
    invoke-interface {v0}, Lcom/reandroid/dex/model/DexClassRepository;->shrink()I

    :cond_0
    return v1
.end method

.method private debugReportClassesToRemove(Ljava/util/Set;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "Lcom/reandroid/dex/key/TypeKey;",
            ">;)V"
        }
    .end annotation

    .line 87
    invoke-virtual {p0}, Lcom/reandroid/graph/cleaners/UnusedClassesCleaner;->isDebugEnabled()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 90
    invoke-virtual {p0}, Lcom/reandroid/graph/cleaners/UnusedClassesCleaner;->getClassRepository()Lcom/reandroid/dex/model/DexClassRepository;

    move-result-object v0

    .line 91
    new-instance v1, Lcom/reandroid/graph/cleaners/UnusedClassesCleaner$$ExternalSyntheticLambda0;

    invoke-direct {v1, p1}, Lcom/reandroid/graph/cleaners/UnusedClassesCleaner$$ExternalSyntheticLambda0;-><init>(Ljava/util/Set;)V

    invoke-interface {v0, v1}, Lcom/reandroid/dex/model/DexClassRepository;->getDexClasses(Ljava/util/function/Predicate;)Ljava/util/Iterator;

    move-result-object p1

    .line 92
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 93
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/dex/model/DexClass;

    invoke-virtual {v0}, Lcom/reandroid/dex/model/DexClass;->getKey()Lcom/reandroid/dex/key/TypeKey;

    move-result-object v0

    invoke-virtual {v0}, Lcom/reandroid/dex/key/TypeKey;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/reandroid/graph/cleaners/UnusedClassesCleaner;->debug(Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method static synthetic lambda$cleanUnusedClasses$0(Ljava/util/Set;Lcom/reandroid/dex/key/TypeKey;)Z
    .locals 0

    .line 78
    invoke-interface {p0, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p0

    xor-int/lit8 p0, p0, 0x1

    return p0
.end method

.method static synthetic lambda$debugReportClassesToRemove$1(Ljava/util/Set;Lcom/reandroid/dex/key/TypeKey;)Z
    .locals 0

    .line 91
    invoke-interface {p0, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p0

    xor-int/lit8 p0, p0, 0x1

    return p0
.end method

.method private scanRequiredClasses()Ljava/util/Set;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Lcom/reandroid/dex/key/TypeKey;",
            ">;"
        }
    .end annotation

    .line 97
    new-instance v0, Lcom/reandroid/graph/RequiredClassesScanner;

    iget-object v1, p0, Lcom/reandroid/graph/cleaners/UnusedClassesCleaner;->vitalClassesSet:Lcom/reandroid/graph/VitalClassesSet;

    .line 99
    invoke-virtual {p0}, Lcom/reandroid/graph/cleaners/UnusedClassesCleaner;->getApkModule()Lcom/reandroid/apk/ApkModule;

    move-result-object v2

    .line 100
    invoke-virtual {p0}, Lcom/reandroid/graph/cleaners/UnusedClassesCleaner;->getClassRepository()Lcom/reandroid/dex/model/DexClassRepository;

    move-result-object v3

    invoke-direct {v0, v1, v2, v3}, Lcom/reandroid/graph/RequiredClassesScanner;-><init>(Lcom/reandroid/graph/VitalClassesSet;Lcom/reandroid/apk/ApkModule;Lcom/reandroid/dex/model/DexClassRepository;)V

    .line 101
    invoke-virtual {p0}, Lcom/reandroid/graph/cleaners/UnusedClassesCleaner;->getReporter()Lcom/reandroid/common/DiagnosticsReporter;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/reandroid/graph/RequiredClassesScanner;->setReporter(Lcom/reandroid/common/DiagnosticsReporter;)Lcom/reandroid/graph/GraphTask;

    .line 102
    invoke-virtual {p0}, Lcom/reandroid/graph/cleaners/UnusedClassesCleaner;->getBuildOption()Lcom/reandroid/graph/ApkBuildOption;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/graph/ApkBuildOption;->isProcessClassNamesOnStrings()Z

    move-result p0

    invoke-virtual {v0, p0}, Lcom/reandroid/graph/RequiredClassesScanner;->setLookInStrings(Z)V

    .line 103
    invoke-virtual {v0}, Lcom/reandroid/graph/RequiredClassesScanner;->apply()V

    .line 104
    invoke-virtual {v0}, Lcom/reandroid/graph/RequiredClassesScanner;->getResults()Ljava/util/Set;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public apply()V
    .locals 2

    .line 40
    invoke-virtual {p0}, Lcom/reandroid/graph/cleaners/UnusedClassesCleaner;->isEnabled()Z

    move-result v0

    if-nez v0, :cond_0

    .line 41
    const-string v0, "Skip"

    invoke-virtual {p0, v0}, Lcom/reandroid/graph/cleaners/UnusedClassesCleaner;->debug(Ljava/lang/String;)V

    return-void

    .line 44
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/graph/cleaners/UnusedClassesCleaner;->getVitalClassesSet()Lcom/reandroid/graph/VitalClassesSet;

    move-result-object v0

    invoke-virtual {p0}, Lcom/reandroid/graph/cleaners/UnusedClassesCleaner;->getReporter()Lcom/reandroid/common/DiagnosticsReporter;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/reandroid/graph/VitalClassesSet;->setReporter(Lcom/reandroid/common/DiagnosticsReporter;)Lcom/reandroid/graph/GraphTask;

    move-result-object v0

    invoke-virtual {v0}, Lcom/reandroid/graph/GraphTask;->apply()V

    .line 45
    invoke-direct {p0}, Lcom/reandroid/graph/cleaners/UnusedClassesCleaner;->cleanCyclic()V

    return-void
.end method

.method public getVitalClassesSet()Lcom/reandroid/graph/VitalClassesSet;
    .locals 4

    .line 49
    iget-object v0, p0, Lcom/reandroid/graph/cleaners/UnusedClassesCleaner;->vitalClassesSet:Lcom/reandroid/graph/VitalClassesSet;

    if-nez v0, :cond_0

    .line 51
    new-instance v0, Lcom/reandroid/graph/VitalClassesSet;

    invoke-virtual {p0}, Lcom/reandroid/graph/cleaners/UnusedClassesCleaner;->getBuildOption()Lcom/reandroid/graph/ApkBuildOption;

    move-result-object v1

    .line 52
    invoke-virtual {p0}, Lcom/reandroid/graph/cleaners/UnusedClassesCleaner;->getApkModule()Lcom/reandroid/apk/ApkModule;

    move-result-object v2

    invoke-virtual {p0}, Lcom/reandroid/graph/cleaners/UnusedClassesCleaner;->getClassRepository()Lcom/reandroid/dex/model/DexClassRepository;

    move-result-object v3

    invoke-direct {v0, v1, v2, v3}, Lcom/reandroid/graph/VitalClassesSet;-><init>(Lcom/reandroid/graph/ApkBuildOption;Lcom/reandroid/apk/ApkModule;Lcom/reandroid/dex/model/DexClassRepository;)V

    .line 53
    iput-object v0, p0, Lcom/reandroid/graph/cleaners/UnusedClassesCleaner;->vitalClassesSet:Lcom/reandroid/graph/VitalClassesSet;

    :cond_0
    return-object v0
.end method

.method protected isEnabled()Z
    .locals 0

    .line 108
    invoke-virtual {p0}, Lcom/reandroid/graph/cleaners/UnusedClassesCleaner;->getBuildOption()Lcom/reandroid/graph/ApkBuildOption;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/graph/ApkBuildOption;->isMinifyClasses()Z

    move-result p0

    return p0
.end method

.method public setVitalClassesSet(Lcom/reandroid/graph/VitalClassesSet;)V
    .locals 0

    .line 58
    iput-object p1, p0, Lcom/reandroid/graph/cleaners/UnusedClassesCleaner;->vitalClassesSet:Lcom/reandroid/graph/VitalClassesSet;

    return-void
.end method
