.class public Lcom/reandroid/graph/cleaners/UnusedAnnotationCleaner;
.super Lcom/reandroid/graph/cleaners/UnusedCleaner;
.source "UnusedAnnotationCleaner.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/reandroid/graph/cleaners/UnusedCleaner<",
        "Lcom/reandroid/dex/model/DexClass;",
        ">;"
    }
.end annotation


# direct methods
.method public constructor <init>(Lcom/reandroid/graph/ApkBuildOption;Lcom/reandroid/apk/ApkModule;Lcom/reandroid/dex/model/DexClassRepository;)V
    .locals 0

    .line 35
    invoke-direct {p0, p1, p2, p3}, Lcom/reandroid/graph/cleaners/UnusedCleaner;-><init>(Lcom/reandroid/graph/ApkBuildOption;Lcom/reandroid/apk/ApkModule;Lcom/reandroid/dex/model/DexClassRepository;)V

    return-void
.end method

.method private cleanAnnotations(Ljava/util/Set;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "Lcom/reandroid/dex/key/TypeKey;",
            ">;)V"
        }
    .end annotation

    .line 48
    invoke-virtual {p0}, Lcom/reandroid/graph/cleaners/UnusedAnnotationCleaner;->getClassRepository()Lcom/reandroid/dex/model/DexClassRepository;

    move-result-object v0

    .line 49
    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_0
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/reandroid/dex/key/TypeKey;

    .line 50
    invoke-interface {v0, v1}, Lcom/reandroid/dex/model/DexClassRepository;->removeAnnotations(Lcom/reandroid/dex/key/TypeKey;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 51
    invoke-virtual {p0}, Lcom/reandroid/graph/cleaners/UnusedAnnotationCleaner;->addCount()V

    goto :goto_0

    :cond_1
    return-void
.end method

.method private findUnusedAnnotations()Ljava/util/Set;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Lcom/reandroid/dex/key/TypeKey;",
            ">;"
        }
    .end annotation

    .line 56
    const-string v0, "Searching ..."

    invoke-virtual {p0, v0}, Lcom/reandroid/graph/cleaners/UnusedAnnotationCleaner;->verbose(Ljava/lang/String;)V

    .line 57
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    .line 58
    invoke-direct {p0}, Lcom/reandroid/graph/cleaners/UnusedAnnotationCleaner;->getTargetAnnotations()Ljava/util/Iterator;

    move-result-object v1

    .line 59
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 60
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/reandroid/dex/model/DexClass;

    invoke-virtual {v2}, Lcom/reandroid/dex/model/DexClass;->getKey()Lcom/reandroid/dex/key/TypeKey;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 62
    :cond_0
    invoke-direct {p0, v0}, Lcom/reandroid/graph/cleaners/UnusedAnnotationCleaner;->subtractUnused(Ljava/util/Set;)V

    .line 63
    invoke-direct {p0, v0}, Lcom/reandroid/graph/cleaners/UnusedAnnotationCleaner;->logUnused(Ljava/util/Set;)V

    .line 64
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Unused annotations: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-interface {v0}, Ljava/util/Set;->size()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/reandroid/graph/cleaners/UnusedAnnotationCleaner;->verbose(Ljava/lang/String;)V

    return-object v0
.end method

.method private getTargetAnnotations()Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/model/DexClass;",
            ">;"
        }
    .end annotation

    .line 96
    invoke-virtual {p0}, Lcom/reandroid/graph/cleaners/UnusedAnnotationCleaner;->getClassRepository()Lcom/reandroid/dex/model/DexClassRepository;

    move-result-object p0

    invoke-interface {p0}, Lcom/reandroid/dex/model/DexClassRepository;->getDexClasses()Ljava/util/Iterator;

    move-result-object p0

    new-instance v0, Lcom/reandroid/graph/cleaners/UnusedAnnotationCleaner$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lcom/reandroid/graph/cleaners/UnusedAnnotationCleaner$$ExternalSyntheticLambda0;-><init>()V

    invoke-static {p0, v0}, Lcom/reandroid/utils/collection/FilterIterator;->of(Ljava/util/Iterator;Ljava/util/function/Predicate;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method private logUnused(Ljava/util/Set;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "Lcom/reandroid/dex/key/TypeKey;",
            ">;)V"
        }
    .end annotation

    .line 69
    invoke-virtual {p0}, Lcom/reandroid/graph/cleaners/UnusedAnnotationCleaner;->isDebugEnabled()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 70
    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/dex/key/TypeKey;

    .line 71
    invoke-virtual {v0}, Lcom/reandroid/dex/key/TypeKey;->getTypeName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/reandroid/graph/cleaners/UnusedAnnotationCleaner;->debug(Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method private subtractUnused(Ljava/util/Set;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "Lcom/reandroid/dex/key/TypeKey;",
            ">;)V"
        }
    .end annotation

    .line 76
    invoke-virtual {p0}, Lcom/reandroid/graph/cleaners/UnusedAnnotationCleaner;->getClassRepository()Lcom/reandroid/dex/model/DexClassRepository;

    move-result-object v0

    invoke-interface {v0}, Lcom/reandroid/dex/model/DexClassRepository;->getDexClasses()Ljava/util/Iterator;

    move-result-object v0

    .line 77
    :cond_0
    invoke-interface {p1}, Ljava/util/Set;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 78
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/reandroid/dex/model/DexClass;

    .line 79
    invoke-virtual {v1}, Lcom/reandroid/dex/model/DexClass;->getDexInstructions()Ljava/util/Iterator;

    move-result-object v1

    .line 80
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 81
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/reandroid/dex/model/DexInstruction;

    invoke-direct {p0, p1, v2}, Lcom/reandroid/graph/cleaners/UnusedAnnotationCleaner;->subtractUnused(Ljava/util/Set;Lcom/reandroid/dex/model/DexInstruction;)V

    goto :goto_0

    :cond_1
    return-void
.end method

.method private subtractUnused(Ljava/util/Set;Lcom/reandroid/dex/model/DexInstruction;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "Lcom/reandroid/dex/key/TypeKey;",
            ">;",
            "Lcom/reandroid/dex/model/DexInstruction;",
            ")V"
        }
    .end annotation

    .line 86
    invoke-virtual {p2}, Lcom/reandroid/dex/model/DexInstruction;->getKey()Lcom/reandroid/dex/key/Key;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 88
    invoke-interface {p0}, Lcom/reandroid/dex/key/Key;->contents()Ljava/util/Iterator;

    move-result-object p0

    .line 89
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_0

    .line 90
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/reandroid/dex/key/Key;

    invoke-interface {p2}, Lcom/reandroid/dex/key/Key;->getDeclaring()Lcom/reandroid/dex/key/TypeKey;

    move-result-object p2

    .line 91
    invoke-interface {p1, p2}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_0
    return-void
.end method


# virtual methods
.method public apply()V
    .locals 1

    .line 40
    invoke-virtual {p0}, Lcom/reandroid/graph/cleaners/UnusedAnnotationCleaner;->isEnabled()Z

    move-result v0

    if-nez v0, :cond_0

    .line 41
    const-string v0, "Skip"

    invoke-virtual {p0, v0}, Lcom/reandroid/graph/cleaners/UnusedAnnotationCleaner;->debug(Ljava/lang/String;)V

    return-void

    .line 44
    :cond_0
    invoke-direct {p0}, Lcom/reandroid/graph/cleaners/UnusedAnnotationCleaner;->findUnusedAnnotations()Ljava/util/Set;

    move-result-object v0

    .line 45
    invoke-direct {p0, v0}, Lcom/reandroid/graph/cleaners/UnusedAnnotationCleaner;->cleanAnnotations(Ljava/util/Set;)V

    return-void
.end method

.method protected isEnabled()Z
    .locals 0

    .line 102
    invoke-virtual {p0}, Lcom/reandroid/graph/cleaners/UnusedAnnotationCleaner;->getBuildOption()Lcom/reandroid/graph/ApkBuildOption;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/graph/ApkBuildOption;->isCleanAnnotations()Z

    move-result p0

    return p0
.end method
