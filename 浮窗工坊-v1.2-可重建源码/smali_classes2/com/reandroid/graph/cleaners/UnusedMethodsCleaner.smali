.class public Lcom/reandroid/graph/cleaners/UnusedMethodsCleaner;
.super Lcom/reandroid/graph/cleaners/UnusedClassComponentCleaner;
.source "UnusedMethodsCleaner.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/reandroid/graph/cleaners/UnusedClassComponentCleaner<",
        "Lcom/reandroid/dex/model/DexMethod;",
        ">;"
    }
.end annotation


# instance fields
.field private unusedInternalMethods:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Lcom/reandroid/dex/key/MethodKey;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lcom/reandroid/graph/ApkBuildOption;Lcom/reandroid/apk/ApkModule;Lcom/reandroid/dex/model/DexClassRepository;)V
    .locals 0

    .line 37
    invoke-direct {p0, p1, p2, p3}, Lcom/reandroid/graph/cleaners/UnusedClassComponentCleaner;-><init>(Lcom/reandroid/graph/ApkBuildOption;Lcom/reandroid/apk/ApkModule;Lcom/reandroid/dex/model/DexClassRepository;)V

    return-void
.end method

.method private isInternal(Lcom/reandroid/dex/model/DexMethod;)Z
    .locals 1

    .line 138
    invoke-virtual {p1}, Lcom/reandroid/dex/model/DexMethod;->isConstructor()Z

    move-result p0

    const/4 v0, 0x0

    if-eqz p0, :cond_0

    return v0

    .line 141
    :cond_0
    invoke-virtual {p1}, Lcom/reandroid/dex/model/DexMethod;->isInternal()Z

    move-result p0

    if-nez p0, :cond_1

    invoke-virtual {p1}, Lcom/reandroid/dex/model/DexMethod;->isStatic()Z

    move-result p0

    if-nez p0, :cond_1

    return v0

    .line 144
    :cond_1
    invoke-virtual {p1}, Lcom/reandroid/dex/model/DexMethod;->getSuperMethods()Ljava/util/Iterator;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p0

    if-nez p0, :cond_2

    invoke-virtual {p1}, Lcom/reandroid/dex/model/DexMethod;->getExtending()Ljava/util/Iterator;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p0

    if-nez p0, :cond_2

    const/4 p0, 0x1

    return p0

    :cond_2
    return v0
.end method

.method private isUnusedMethod(Lcom/reandroid/dex/model/DexMethod;)Z
    .locals 2

    .line 60
    invoke-virtual {p1}, Lcom/reandroid/dex/model/DexMethod;->isConstructor()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    invoke-virtual {p1}, Lcom/reandroid/dex/model/DexMethod;->isStatic()Z

    move-result v0

    if-eqz v0, :cond_0

    return v1

    .line 63
    :cond_0
    invoke-direct {p0, p1}, Lcom/reandroid/graph/cleaners/UnusedMethodsCleaner;->isUnusedPrivateMethod(Lcom/reandroid/dex/model/DexMethod;)Z

    move-result v0

    if-nez v0, :cond_1

    invoke-direct {p0, p1}, Lcom/reandroid/graph/cleaners/UnusedMethodsCleaner;->isUnusedVirtualMethod(Lcom/reandroid/dex/model/DexMethod;)Z

    move-result p0

    if-nez p0, :cond_1

    return v1

    :cond_1
    const/4 p0, 0x1

    return p0
.end method

.method private isUnusedPrivateMethod(Lcom/reandroid/dex/model/DexMethod;)Z
    .locals 2

    .line 66
    invoke-virtual {p1}, Lcom/reandroid/dex/model/DexMethod;->isPrivate()Z

    move-result p0

    const/4 v0, 0x0

    if-eqz p0, :cond_2

    invoke-virtual {p1}, Lcom/reandroid/dex/model/DexMethod;->isConstructor()Z

    move-result p0

    if-nez p0, :cond_2

    .line 69
    invoke-virtual {p1}, Lcom/reandroid/dex/model/DexMethod;->getKey()Lcom/reandroid/dex/key/MethodKey;

    move-result-object p0

    .line 70
    invoke-virtual {p1}, Lcom/reandroid/dex/model/DexMethod;->getDexClass()Lcom/reandroid/dex/model/DexClass;

    move-result-object p1

    invoke-virtual {p1}, Lcom/reandroid/dex/model/DexClass;->getDexInstructions()Ljava/util/Iterator;

    move-result-object p1

    .line 71
    :cond_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 72
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/reandroid/dex/model/DexInstruction;

    .line 73
    invoke-virtual {v1}, Lcom/reandroid/dex/model/DexInstruction;->getKeyAsMethod()Lcom/reandroid/dex/key/MethodKey;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/reandroid/dex/key/MethodKey;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    return v0

    :cond_1
    const/4 p0, 0x1

    return p0

    :cond_2
    return v0
.end method

.method private isUnusedVirtualMethod(Lcom/reandroid/dex/model/DexMethod;)Z
    .locals 0

    .line 81
    invoke-virtual {p0}, Lcom/reandroid/graph/cleaners/UnusedMethodsCleaner;->getUnusedInternalMethods()Ljava/util/Set;

    move-result-object p0

    invoke-virtual {p1}, Lcom/reandroid/dex/model/DexMethod;->getKey()Lcom/reandroid/dex/key/MethodKey;

    move-result-object p1

    invoke-interface {p0, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method private loadUnusedInternalMethods()V
    .locals 5

    .line 93
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    .line 94
    invoke-virtual {p0}, Lcom/reandroid/graph/cleaners/UnusedMethodsCleaner;->getClassRepository()Lcom/reandroid/dex/model/DexClassRepository;

    move-result-object v1

    invoke-interface {v1}, Lcom/reandroid/dex/model/DexClassRepository;->getDexClasses()Ljava/util/Iterator;

    move-result-object v1

    .line 95
    :cond_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    .line 96
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/reandroid/dex/model/DexClass;

    .line 97
    invoke-virtual {v2}, Lcom/reandroid/dex/model/DexClass;->usesNative()Z

    move-result v3

    if-nez v3, :cond_0

    .line 100
    invoke-virtual {v2}, Lcom/reandroid/dex/model/DexClass;->declaredMethods()Ljava/util/Iterator;

    move-result-object v2

    .line 101
    :cond_1
    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_0

    .line 102
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/reandroid/dex/model/DexMethod;

    .line 103
    invoke-direct {p0, v3}, Lcom/reandroid/graph/cleaners/UnusedMethodsCleaner;->isInternal(Lcom/reandroid/dex/model/DexMethod;)Z

    move-result v4

    if-eqz v4, :cond_1

    .line 104
    invoke-virtual {v3}, Lcom/reandroid/dex/model/DexMethod;->getKey()Lcom/reandroid/dex/key/MethodKey;

    move-result-object v3

    invoke-interface {v0, v3}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 108
    :cond_2
    invoke-direct {p0, v0}, Lcom/reandroid/graph/cleaners/UnusedMethodsCleaner;->subtractUnused(Ljava/util/Set;)V

    .line 109
    iput-object v0, p0, Lcom/reandroid/graph/cleaners/UnusedMethodsCleaner;->unusedInternalMethods:Ljava/util/Set;

    .line 110
    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/reandroid/dex/key/MethodKey;

    .line 111
    invoke-virtual {v2}, Lcom/reandroid/dex/key/MethodKey;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2}, Lcom/reandroid/graph/cleaners/UnusedMethodsCleaner;->debug(Ljava/lang/String;)V

    goto :goto_1

    .line 113
    :cond_3
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Internal methods: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-interface {v0}, Ljava/util/Set;->size()I

    move-result v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/reandroid/graph/cleaners/UnusedMethodsCleaner;->debug(Ljava/lang/String;)V

    return-void
.end method

.method private subtractUnused(Ljava/util/Set;)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "Lcom/reandroid/dex/key/MethodKey;",
            ">;)V"
        }
    .end annotation

    .line 116
    invoke-interface {p1}, Ljava/util/Set;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_2

    .line 119
    invoke-virtual {p0}, Lcom/reandroid/graph/cleaners/UnusedMethodsCleaner;->getClassRepository()Lcom/reandroid/dex/model/DexClassRepository;

    move-result-object p0

    .line 120
    invoke-interface {p0}, Lcom/reandroid/dex/model/DexClassRepository;->getDexClasses()Ljava/util/Iterator;

    move-result-object v0

    .line 121
    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    .line 122
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/reandroid/dex/model/DexClass;

    .line 123
    invoke-virtual {v1}, Lcom/reandroid/dex/model/DexClass;->getDexInstructions()Ljava/util/Iterator;

    move-result-object v1

    .line 124
    :cond_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 125
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/reandroid/dex/model/DexInstruction;

    .line 126
    invoke-virtual {v2}, Lcom/reandroid/dex/model/DexInstruction;->getKeyAsMethod()Lcom/reandroid/dex/key/MethodKey;

    move-result-object v2

    if-eqz v2, :cond_1

    .line 128
    invoke-interface {p1, v2}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    .line 129
    invoke-interface {p0, v2}, Lcom/reandroid/dex/model/DexClassRepository;->findEquivalentMethods(Lcom/reandroid/dex/key/MethodKey;)Ljava/util/Iterator;

    move-result-object v2

    .line 130
    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1

    .line 131
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    invoke-interface {p1, v3}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_2
    return-void
.end method


# virtual methods
.method public getUnusedInternalMethods()Ljava/util/Set;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Lcom/reandroid/dex/key/MethodKey;",
            ">;"
        }
    .end annotation

    .line 85
    iget-object v0, p0, Lcom/reandroid/graph/cleaners/UnusedMethodsCleaner;->unusedInternalMethods:Ljava/util/Set;

    if-nez v0, :cond_0

    .line 87
    invoke-direct {p0}, Lcom/reandroid/graph/cleaners/UnusedMethodsCleaner;->loadUnusedInternalMethods()V

    .line 88
    iget-object p0, p0, Lcom/reandroid/graph/cleaners/UnusedMethodsCleaner;->unusedInternalMethods:Ljava/util/Set;

    return-object p0

    :cond_0
    return-object v0
.end method

.method protected isEnabled()Z
    .locals 0

    .line 42
    invoke-virtual {p0}, Lcom/reandroid/graph/cleaners/UnusedMethodsCleaner;->getBuildOption()Lcom/reandroid/graph/ApkBuildOption;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/graph/ApkBuildOption;->isMinifyMethods()Z

    move-result p0

    return p0
.end method

.method protected listUnusedInClass(Lcom/reandroid/dex/model/DexClass;)Ljava/util/List;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/model/DexClass;",
            ")",
            "Ljava/util/List<",
            "Lcom/reandroid/dex/model/DexMethod;",
            ">;"
        }
    .end annotation

    .line 46
    invoke-virtual {p1}, Lcom/reandroid/dex/model/DexClass;->declaredMethods()Ljava/util/Iterator;

    move-result-object p1

    const/4 v0, 0x0

    .line 48
    :cond_0
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    .line 49
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/reandroid/dex/model/DexMethod;

    .line 50
    invoke-direct {p0, v1}, Lcom/reandroid/graph/cleaners/UnusedMethodsCleaner;->isUnusedMethod(Lcom/reandroid/dex/model/DexMethod;)Z

    move-result v2

    if-eqz v2, :cond_0

    if-nez v0, :cond_1

    .line 52
    new-instance v0, Lcom/reandroid/utils/collection/ArrayCollection;

    invoke-direct {v0}, Lcom/reandroid/utils/collection/ArrayCollection;-><init>()V

    .line 54
    :cond_1
    invoke-virtual {v0, v1}, Lcom/reandroid/utils/collection/ArrayCollection;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_2
    return-object v0
.end method
