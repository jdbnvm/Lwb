.class public Lcom/reandroid/graph/RequiredClassesScanner;
.super Lcom/reandroid/graph/BaseApkModuleProcessor;
.source "RequiredClassesScanner.java"


# instance fields
.field private lookInStrings:Z

.field private final requiredTypes:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Lcom/reandroid/dex/key/TypeKey;",
            ">;"
        }
    .end annotation
.end field

.field private final vitalClassesSet:Lcom/reandroid/graph/VitalClassesSet;


# direct methods
.method public constructor <init>(Lcom/reandroid/graph/VitalClassesSet;Lcom/reandroid/apk/ApkModule;Lcom/reandroid/dex/model/DexClassRepository;)V
    .locals 0

    .line 35
    invoke-direct {p0, p2, p3}, Lcom/reandroid/graph/BaseApkModuleProcessor;-><init>(Lcom/reandroid/apk/ApkModule;Lcom/reandroid/dex/model/DexClassRepository;)V

    const/4 p2, 0x1

    .line 32
    iput-boolean p2, p0, Lcom/reandroid/graph/RequiredClassesScanner;->lookInStrings:Z

    .line 36
    iput-object p1, p0, Lcom/reandroid/graph/RequiredClassesScanner;->vitalClassesSet:Lcom/reandroid/graph/VitalClassesSet;

    .line 37
    new-instance p1, Ljava/util/HashSet;

    invoke-direct {p1}, Ljava/util/HashSet;-><init>()V

    iput-object p1, p0, Lcom/reandroid/graph/RequiredClassesScanner;->requiredTypes:Ljava/util/Set;

    return-void
.end method

.method private addUsed(Lcom/reandroid/dex/model/DexClass;)V
    .locals 2

    if-eqz p1, :cond_0

    .line 87
    invoke-virtual {p1}, Lcom/reandroid/dex/model/DexClass;->getKey()Lcom/reandroid/dex/key/TypeKey;

    move-result-object v0

    .line 88
    iget-object p0, p0, Lcom/reandroid/graph/RequiredClassesScanner;->requiredTypes:Ljava/util/Set;

    .line 89
    invoke-interface {p0, v0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 92
    new-instance v1, Lcom/reandroid/graph/RequiredClassesScanner$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lcom/reandroid/graph/RequiredClassesScanner$$ExternalSyntheticLambda0;-><init>(Ljava/util/Set;)V

    invoke-virtual {p1, v1}, Lcom/reandroid/dex/model/DexClass;->getRequired(Ljava/util/function/Predicate;)Ljava/util/Set;

    move-result-object p1

    .line 93
    invoke-interface {p0, v0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 94
    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/dex/model/DexClass;

    .line 95
    invoke-virtual {v0}, Lcom/reandroid/dex/model/DexClass;->getKey()Lcom/reandroid/dex/key/TypeKey;

    move-result-object v0

    invoke-interface {p0, v0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_0
    return-void
.end method

.method private addVitalClasses()V
    .locals 3

    .line 54
    iget-object v0, p0, Lcom/reandroid/graph/RequiredClassesScanner;->vitalClassesSet:Lcom/reandroid/graph/VitalClassesSet;

    .line 55
    invoke-virtual {v0}, Lcom/reandroid/graph/VitalClassesSet;->apply()V

    .line 56
    invoke-virtual {p0}, Lcom/reandroid/graph/RequiredClassesScanner;->getClassRepository()Lcom/reandroid/dex/model/DexClassRepository;

    move-result-object v1

    .line 57
    invoke-virtual {v0}, Lcom/reandroid/graph/VitalClassesSet;->getMainClasses()Ljava/util/Iterator;

    move-result-object v0

    .line 58
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 59
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/reandroid/dex/key/TypeKey;

    invoke-interface {v1, v2}, Lcom/reandroid/dex/model/DexClassRepository;->getDexClass(Lcom/reandroid/dex/key/TypeKey;)Lcom/reandroid/dex/model/DexClass;

    move-result-object v2

    invoke-direct {p0, v2}, Lcom/reandroid/graph/RequiredClassesScanner;->addUsed(Lcom/reandroid/dex/model/DexClass;)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method private keptAll()Z
    .locals 1

    .line 100
    iget-object v0, p0, Lcom/reandroid/graph/RequiredClassesScanner;->requiredTypes:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->size()I

    move-result v0

    invoke-virtual {p0}, Lcom/reandroid/graph/RequiredClassesScanner;->getClassRepository()Lcom/reandroid/dex/model/DexClassRepository;

    move-result-object p0

    invoke-interface {p0}, Lcom/reandroid/dex/model/DexClassRepository;->getDexClassesCount()I

    move-result p0

    if-ne v0, p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method static synthetic lambda$addUsed$0(Ljava/util/Set;Lcom/reandroid/dex/key/TypeKey;)Z
    .locals 0

    .line 92
    invoke-interface {p0, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p0

    xor-int/lit8 p0, p0, 0x1

    return p0
.end method

.method private scanOnDexStrings()V
    .locals 3

    .line 69
    invoke-direct {p0}, Lcom/reandroid/graph/RequiredClassesScanner;->keptAll()Z

    move-result v0

    if-nez v0, :cond_0

    .line 72
    const-string v0, "Searching on dex strings ..."

    invoke-virtual {p0, v0}, Lcom/reandroid/graph/RequiredClassesScanner;->debug(Ljava/lang/String;)V

    .line 73
    iget-object v0, p0, Lcom/reandroid/graph/RequiredClassesScanner;->vitalClassesSet:Lcom/reandroid/graph/VitalClassesSet;

    .line 74
    invoke-virtual {v0}, Lcom/reandroid/graph/VitalClassesSet;->updateSourceStrings()V

    .line 75
    invoke-virtual {p0}, Lcom/reandroid/graph/RequiredClassesScanner;->getClassRepository()Lcom/reandroid/dex/model/DexClassRepository;

    move-result-object v1

    .line 76
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v2, Lcom/reandroid/graph/RequiredClassesScanner$$ExternalSyntheticLambda1;

    invoke-direct {v2, v0}, Lcom/reandroid/graph/RequiredClassesScanner$$ExternalSyntheticLambda1;-><init>(Lcom/reandroid/graph/VitalClassesSet;)V

    invoke-interface {v1, v2}, Lcom/reandroid/dex/model/DexClassRepository;->getDexClasses(Ljava/util/function/Predicate;)Ljava/util/Iterator;

    move-result-object v0

    .line 77
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 78
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/reandroid/dex/model/DexClass;

    .line 79
    invoke-direct {p0, v1}, Lcom/reandroid/graph/RequiredClassesScanner;->addUsed(Lcom/reandroid/dex/model/DexClass;)V

    .line 80
    invoke-virtual {v1}, Lcom/reandroid/dex/model/DexClass;->getKey()Lcom/reandroid/dex/key/TypeKey;

    move-result-object v1

    invoke-virtual {v1}, Lcom/reandroid/dex/key/TypeKey;->getSourceName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/reandroid/graph/RequiredClassesScanner;->debug(Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method private scanOnStrings()V
    .locals 1

    .line 63
    iget-boolean v0, p0, Lcom/reandroid/graph/RequiredClassesScanner;->lookInStrings:Z

    if-nez v0, :cond_0

    return-void

    .line 66
    :cond_0
    invoke-direct {p0}, Lcom/reandroid/graph/RequiredClassesScanner;->scanOnDexStrings()V

    return-void
.end method


# virtual methods
.method public apply()V
    .locals 1

    .line 45
    const-string v0, "Scanning required classes ..."

    invoke-virtual {p0, v0}, Lcom/reandroid/graph/RequiredClassesScanner;->debug(Ljava/lang/String;)V

    .line 46
    invoke-direct {p0}, Lcom/reandroid/graph/RequiredClassesScanner;->addVitalClasses()V

    .line 47
    invoke-direct {p0}, Lcom/reandroid/graph/RequiredClassesScanner;->scanOnStrings()V

    return-void
.end method

.method public getResults()Ljava/util/Set;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Lcom/reandroid/dex/key/TypeKey;",
            ">;"
        }
    .end annotation

    .line 50
    iget-object p0, p0, Lcom/reandroid/graph/RequiredClassesScanner;->requiredTypes:Ljava/util/Set;

    return-object p0
.end method

.method public reset()V
    .locals 0

    .line 103
    iget-object p0, p0, Lcom/reandroid/graph/RequiredClassesScanner;->requiredTypes:Ljava/util/Set;

    invoke-interface {p0}, Ljava/util/Set;->clear()V

    return-void
.end method

.method public setLookInStrings(Z)V
    .locals 0

    .line 41
    iput-boolean p1, p0, Lcom/reandroid/graph/RequiredClassesScanner;->lookInStrings:Z

    return-void
.end method
