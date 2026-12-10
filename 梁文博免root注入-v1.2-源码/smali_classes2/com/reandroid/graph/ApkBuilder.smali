.class public Lcom/reandroid/graph/ApkBuilder;
.super Lcom/reandroid/graph/BaseApkModuleProcessor;


# static fields
.field private static final MAX_CYCLE:I = 0x19


# instance fields
.field private buildOption:Lcom/reandroid/graph/ApkBuildOption;

.field private vitalClassesSet:Lcom/reandroid/graph/VitalClassesSet;


# direct methods
.method public constructor <init>(Lcom/reandroid/apk/ApkModule;Lcom/reandroid/dex/model/DexClassRepository;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/reandroid/graph/BaseApkModuleProcessor;-><init>(Lcom/reandroid/apk/ApkModule;Lcom/reandroid/dex/model/DexClassRepository;)V

    return-void
.end method

.method private cleanDex()V
    .locals 4

    const/4 v0, 0x0

    const/4 v1, 0x1

    move v2, v1

    move v1, v0

    :goto_0
    const/16 v3, 0x19

    if-ge v0, v3, :cond_0

    if-lez v2, :cond_0

    add-int/lit8 v0, v0, 0x1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Stage "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2}, Lcom/reandroid/graph/ApkBuilder;->verbose(Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/reandroid/graph/ApkBuilder;->cyclicCleanDex()I

    move-result v2

    add-int/2addr v1, v2

    goto :goto_0

    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "Cleaned dex: "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/reandroid/graph/ApkBuilder;->verbose(Ljava/lang/String;)V

    return-void
.end method

.method private cleanUnusedResFiles()V
    .locals 4

    invoke-virtual {p0}, Lcom/reandroid/graph/ApkBuilder;->getBuildOption()Lcom/reandroid/graph/ApkBuildOption;

    move-result-object v0

    invoke-virtual {v0}, Lcom/reandroid/graph/ApkBuildOption;->isMinifyResources()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Lcom/reandroid/graph/ApkBuilder;->getApkModule()Lcom/reandroid/apk/ApkModule;

    move-result-object v0

    new-instance v1, Lcom/reandroid/graph/RequiredEntriesScanner;

    invoke-virtual {p0}, Lcom/reandroid/graph/ApkBuilder;->getBuildOption()Lcom/reandroid/graph/ApkBuildOption;

    move-result-object v2

    invoke-virtual {p0}, Lcom/reandroid/graph/ApkBuilder;->getClassRepository()Lcom/reandroid/dex/model/DexClassRepository;

    move-result-object p0

    invoke-direct {v1, v2, v0, p0}, Lcom/reandroid/graph/RequiredEntriesScanner;-><init>(Lcom/reandroid/graph/ApkBuildOption;Lcom/reandroid/apk/ApkModule;Lcom/reandroid/dex/model/DexClassRepository;)V

    invoke-virtual {v1}, Lcom/reandroid/graph/RequiredEntriesScanner;->apply()V

    invoke-virtual {v1}, Lcom/reandroid/graph/RequiredEntriesScanner;->getRequiredFiles()Ljava/util/Set;

    move-result-object p0

    invoke-virtual {v0}, Lcom/reandroid/apk/ApkModule;->listResFiles()Ljava/util/List;

    move-result-object v1

    invoke-virtual {v0}, Lcom/reandroid/apk/ApkModule;->getZipEntryMap()Lcom/reandroid/archive/ZipEntryMap;

    move-result-object v0

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_0
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/reandroid/apk/ResFile;

    invoke-virtual {v2}, Lcom/reandroid/apk/ResFile;->getFilePath()Ljava/lang/String;

    move-result-object v2

    invoke-interface {p0, v2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_0

    invoke-virtual {v0, v2}, Lcom/reandroid/archive/ZipEntryMap;->remove(Ljava/lang/String;)Lcom/reandroid/archive/InputSource;

    goto :goto_0

    :cond_1
    return-void
.end method

.method private cyclicCleanDex()I
    .locals 5

    new-instance v0, Lcom/reandroid/graph/cleaners/UnusedFieldsCleaner;

    invoke-virtual {p0}, Lcom/reandroid/graph/ApkBuilder;->getBuildOption()Lcom/reandroid/graph/ApkBuildOption;

    move-result-object v1

    invoke-virtual {p0}, Lcom/reandroid/graph/ApkBuilder;->getApkModule()Lcom/reandroid/apk/ApkModule;

    move-result-object v2

    invoke-virtual {p0}, Lcom/reandroid/graph/ApkBuilder;->getClassRepository()Lcom/reandroid/dex/model/DexClassRepository;

    move-result-object v3

    invoke-direct {v0, v1, v2, v3}, Lcom/reandroid/graph/cleaners/UnusedFieldsCleaner;-><init>(Lcom/reandroid/graph/ApkBuildOption;Lcom/reandroid/apk/ApkModule;Lcom/reandroid/dex/model/DexClassRepository;)V

    invoke-virtual {p0}, Lcom/reandroid/graph/ApkBuilder;->getReporter()Lcom/reandroid/common/DiagnosticsReporter;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/reandroid/graph/cleaners/UnusedFieldsCleaner;->setReporter(Lcom/reandroid/common/DiagnosticsReporter;)Lcom/reandroid/graph/GraphTask;

    invoke-virtual {v0}, Lcom/reandroid/graph/cleaners/UnusedFieldsCleaner;->apply()V

    invoke-virtual {v0}, Lcom/reandroid/graph/cleaners/UnusedFieldsCleaner;->getCount()I

    move-result v0

    new-instance v1, Lcom/reandroid/graph/cleaners/UnusedMethodsCleaner;

    invoke-virtual {p0}, Lcom/reandroid/graph/ApkBuilder;->getBuildOption()Lcom/reandroid/graph/ApkBuildOption;

    move-result-object v2

    invoke-virtual {p0}, Lcom/reandroid/graph/ApkBuilder;->getApkModule()Lcom/reandroid/apk/ApkModule;

    move-result-object v3

    invoke-virtual {p0}, Lcom/reandroid/graph/ApkBuilder;->getClassRepository()Lcom/reandroid/dex/model/DexClassRepository;

    move-result-object v4

    invoke-direct {v1, v2, v3, v4}, Lcom/reandroid/graph/cleaners/UnusedMethodsCleaner;-><init>(Lcom/reandroid/graph/ApkBuildOption;Lcom/reandroid/apk/ApkModule;Lcom/reandroid/dex/model/DexClassRepository;)V

    invoke-virtual {p0}, Lcom/reandroid/graph/ApkBuilder;->getReporter()Lcom/reandroid/common/DiagnosticsReporter;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/reandroid/graph/cleaners/UnusedMethodsCleaner;->setReporter(Lcom/reandroid/common/DiagnosticsReporter;)Lcom/reandroid/graph/GraphTask;

    invoke-virtual {v1}, Lcom/reandroid/graph/cleaners/UnusedMethodsCleaner;->apply()V

    invoke-virtual {v1}, Lcom/reandroid/graph/cleaners/UnusedMethodsCleaner;->getCount()I

    move-result v1

    add-int/2addr v0, v1

    new-instance v1, Lcom/reandroid/graph/cleaners/UnusedAnnotationCleaner;

    invoke-virtual {p0}, Lcom/reandroid/graph/ApkBuilder;->getBuildOption()Lcom/reandroid/graph/ApkBuildOption;

    move-result-object v2

    invoke-virtual {p0}, Lcom/reandroid/graph/ApkBuilder;->getApkModule()Lcom/reandroid/apk/ApkModule;

    move-result-object v3

    invoke-virtual {p0}, Lcom/reandroid/graph/ApkBuilder;->getClassRepository()Lcom/reandroid/dex/model/DexClassRepository;

    move-result-object v4

    invoke-direct {v1, v2, v3, v4}, Lcom/reandroid/graph/cleaners/UnusedAnnotationCleaner;-><init>(Lcom/reandroid/graph/ApkBuildOption;Lcom/reandroid/apk/ApkModule;Lcom/reandroid/dex/model/DexClassRepository;)V

    invoke-virtual {p0}, Lcom/reandroid/graph/ApkBuilder;->getReporter()Lcom/reandroid/common/DiagnosticsReporter;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/reandroid/graph/cleaners/UnusedAnnotationCleaner;->setReporter(Lcom/reandroid/common/DiagnosticsReporter;)Lcom/reandroid/graph/GraphTask;

    invoke-virtual {v1}, Lcom/reandroid/graph/cleaners/UnusedAnnotationCleaner;->apply()V

    invoke-virtual {v1}, Lcom/reandroid/graph/cleaners/UnusedAnnotationCleaner;->getCount()I

    move-result v1

    add-int/2addr v0, v1

    new-instance v1, Lcom/reandroid/graph/cleaners/UnusedClassesCleaner;

    invoke-virtual {p0}, Lcom/reandroid/graph/ApkBuilder;->getBuildOption()Lcom/reandroid/graph/ApkBuildOption;

    move-result-object v2

    invoke-virtual {p0}, Lcom/reandroid/graph/ApkBuilder;->getApkModule()Lcom/reandroid/apk/ApkModule;

    move-result-object v3

    invoke-virtual {p0}, Lcom/reandroid/graph/ApkBuilder;->getClassRepository()Lcom/reandroid/dex/model/DexClassRepository;

    move-result-object v4

    invoke-direct {v1, v2, v3, v4}, Lcom/reandroid/graph/cleaners/UnusedClassesCleaner;-><init>(Lcom/reandroid/graph/ApkBuildOption;Lcom/reandroid/apk/ApkModule;Lcom/reandroid/dex/model/DexClassRepository;)V

    invoke-virtual {p0}, Lcom/reandroid/graph/ApkBuilder;->getReporter()Lcom/reandroid/common/DiagnosticsReporter;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/reandroid/graph/cleaners/UnusedClassesCleaner;->setReporter(Lcom/reandroid/common/DiagnosticsReporter;)Lcom/reandroid/graph/GraphTask;

    iget-object v2, p0, Lcom/reandroid/graph/ApkBuilder;->vitalClassesSet:Lcom/reandroid/graph/VitalClassesSet;

    invoke-virtual {v1, v2}, Lcom/reandroid/graph/cleaners/UnusedClassesCleaner;->setVitalClassesSet(Lcom/reandroid/graph/VitalClassesSet;)V

    invoke-virtual {v1}, Lcom/reandroid/graph/cleaners/UnusedClassesCleaner;->apply()V

    invoke-virtual {v1}, Lcom/reandroid/graph/cleaners/UnusedClassesCleaner;->getVitalClassesSet()Lcom/reandroid/graph/VitalClassesSet;

    move-result-object v2

    iput-object v2, p0, Lcom/reandroid/graph/ApkBuilder;->vitalClassesSet:Lcom/reandroid/graph/VitalClassesSet;

    invoke-virtual {v1}, Lcom/reandroid/graph/cleaners/UnusedClassesCleaner;->getCount()I

    move-result p0

    add-int/2addr v0, p0

    return v0
.end method

.method private initializeRequiredIds()V
    .locals 5

    invoke-virtual {p0}, Lcom/reandroid/graph/ApkBuilder;->getBuildOption()Lcom/reandroid/graph/ApkBuildOption;

    move-result-object v0

    invoke-virtual {v0}, Lcom/reandroid/graph/ApkBuildOption;->getResourceMergeOption()Lcom/reandroid/arsc/refactor/ResourceMergeOption;

    move-result-object v0

    invoke-virtual {p0}, Lcom/reandroid/graph/ApkBuilder;->getBuildOption()Lcom/reandroid/graph/ApkBuildOption;

    move-result-object v1

    invoke-virtual {v1}, Lcom/reandroid/graph/ApkBuildOption;->isMinifyResources()Z

    move-result v1

    if-nez v1, :cond_0

    invoke-static {}, Lcom/reandroid/utils/collection/CollectionUtil;->getAcceptAll()Ljava/util/function/Predicate;

    move-result-object p0

    invoke-virtual {v0, p0}, Lcom/reandroid/arsc/refactor/ResourceMergeOption;->setKeepEntries(Ljava/util/function/Predicate;)V

    return-void

    :cond_0
    new-instance v1, Lcom/reandroid/graph/RequiredEntriesScanner;

    invoke-virtual {p0}, Lcom/reandroid/graph/ApkBuilder;->getBuildOption()Lcom/reandroid/graph/ApkBuildOption;

    move-result-object v2

    invoke-virtual {p0}, Lcom/reandroid/graph/ApkBuilder;->getApkModule()Lcom/reandroid/apk/ApkModule;

    move-result-object v3

    invoke-virtual {p0}, Lcom/reandroid/graph/ApkBuilder;->getClassRepository()Lcom/reandroid/dex/model/DexClassRepository;

    move-result-object v4

    invoke-direct {v1, v2, v3, v4}, Lcom/reandroid/graph/RequiredEntriesScanner;-><init>(Lcom/reandroid/graph/ApkBuildOption;Lcom/reandroid/apk/ApkModule;Lcom/reandroid/dex/model/DexClassRepository;)V

    invoke-virtual {p0}, Lcom/reandroid/graph/ApkBuilder;->getReporter()Lcom/reandroid/common/DiagnosticsReporter;

    move-result-object p0

    invoke-virtual {v1, p0}, Lcom/reandroid/graph/RequiredEntriesScanner;->setReporter(Lcom/reandroid/common/DiagnosticsReporter;)Lcom/reandroid/graph/GraphTask;

    invoke-virtual {v1}, Lcom/reandroid/graph/RequiredEntriesScanner;->apply()V

    invoke-virtual {v1}, Lcom/reandroid/graph/RequiredEntriesScanner;->getRequiredResources()Ljava/util/Set;

    move-result-object p0

    new-instance v1, Lcom/reandroid/graph/ApkBuilder$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lcom/reandroid/graph/ApkBuilder$$ExternalSyntheticLambda0;-><init>(Ljava/util/Set;)V

    invoke-virtual {v0, v1}, Lcom/reandroid/arsc/refactor/ResourceMergeOption;->setKeepEntries(Ljava/util/function/Predicate;)V

    return-void
.end method

.method static synthetic lambda$initializeRequiredIds$0(Ljava/util/Set;Lcom/reandroid/arsc/model/ResourceEntry;)Z
    .locals 0

    invoke-virtual {p1}, Lcom/reandroid/arsc/model/ResourceEntry;->toResourceName()Lcom/reandroid/arsc/model/ResourceName;

    move-result-object p1

    invoke-interface {p0, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method private removeResFiles()V
    .locals 2

    invoke-virtual {p0}, Lcom/reandroid/graph/ApkBuilder;->getBuildOption()Lcom/reandroid/graph/ApkBuildOption;

    move-result-object v0

    invoke-virtual {v0}, Lcom/reandroid/graph/ApkBuildOption;->isMinifyResources()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/reandroid/graph/ApkBuilder;->getApkModule()Lcom/reandroid/apk/ApkModule;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/apk/ApkModule;->listResFiles()Ljava/util/List;

    move-result-object v0

    invoke-virtual {p0}, Lcom/reandroid/apk/ApkModule;->getZipEntryMap()Lcom/reandroid/archive/ZipEntryMap;

    move-result-object p0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/reandroid/apk/ResFile;

    invoke-virtual {v1}, Lcom/reandroid/apk/ResFile;->getInputSource()Lcom/reandroid/archive/InputSource;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/reandroid/archive/ZipEntryMap;->remove(Lcom/reandroid/archive/InputSource;)Lcom/reandroid/archive/InputSource;

    goto :goto_0

    :cond_0
    return-void
.end method

.method private resolveInlineIntegerFieldCalls()V
    .locals 3

    invoke-virtual {p0}, Lcom/reandroid/graph/ApkBuilder;->getBuildOption()Lcom/reandroid/graph/ApkBuildOption;

    move-result-object v0

    invoke-virtual {v0}, Lcom/reandroid/graph/ApkBuildOption;->isMinifyResources()Z

    move-result v0

    if-eqz v0, :cond_0

    new-instance v0, Lcom/reandroid/graph/InlineFieldIntResolver;

    invoke-virtual {p0}, Lcom/reandroid/graph/ApkBuilder;->getClassRepository()Lcom/reandroid/dex/model/DexClassRepository;

    move-result-object v1

    invoke-virtual {p0}, Lcom/reandroid/graph/ApkBuilder;->getApkModule()Lcom/reandroid/apk/ApkModule;

    move-result-object v2

    invoke-virtual {v2}, Lcom/reandroid/apk/ApkModule;->getTableBlock()Lcom/reandroid/arsc/chunk/TableBlock;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Lcom/reandroid/graph/InlineFieldIntResolver;-><init>(Lcom/reandroid/dex/model/DexClassRepository;Lcom/reandroid/arsc/chunk/TableBlock;)V

    invoke-virtual {p0}, Lcom/reandroid/graph/ApkBuilder;->getReporter()Lcom/reandroid/common/DiagnosticsReporter;

    move-result-object p0

    invoke-virtual {v0, p0}, Lcom/reandroid/graph/InlineFieldIntResolver;->setReporter(Lcom/reandroid/common/DiagnosticsReporter;)Lcom/reandroid/graph/GraphTask;

    invoke-virtual {v0}, Lcom/reandroid/graph/InlineFieldIntResolver;->apply()V

    :cond_0
    return-void
.end method


# virtual methods
.method public apply()V
    .locals 4

    invoke-virtual {p0}, Lcom/reandroid/graph/ApkBuilder;->getApkModule()Lcom/reandroid/apk/ApkModule;

    move-result-object v0

    invoke-virtual {v0}, Lcom/reandroid/apk/ApkModule;->getZipEntryMap()Lcom/reandroid/archive/ZipEntryMap;

    move-result-object v0

    invoke-virtual {v0}, Lcom/reandroid/archive/ZipEntryMap;->size()I

    move-result v0

    invoke-direct {p0}, Lcom/reandroid/graph/ApkBuilder;->resolveInlineIntegerFieldCalls()V

    invoke-direct {p0}, Lcom/reandroid/graph/ApkBuilder;->cleanDex()V

    invoke-virtual {p0}, Lcom/reandroid/graph/ApkBuilder;->getBuildOption()Lcom/reandroid/graph/ApkBuildOption;

    move-result-object v1

    invoke-virtual {v1}, Lcom/reandroid/graph/ApkBuildOption;->getResourceMergeOption()Lcom/reandroid/arsc/refactor/ResourceMergeOption;

    move-result-object v1

    new-instance v2, Lcom/reandroid/arsc/refactor/ResourceBuilder;

    invoke-virtual {p0}, Lcom/reandroid/graph/ApkBuilder;->getApkModule()Lcom/reandroid/apk/ApkModule;

    move-result-object v3

    invoke-virtual {v3}, Lcom/reandroid/apk/ApkModule;->getTableBlock()Lcom/reandroid/arsc/chunk/TableBlock;

    move-result-object v3

    invoke-direct {v2, v1, v3}, Lcom/reandroid/arsc/refactor/ResourceBuilder;-><init>(Lcom/reandroid/arsc/refactor/ResourceMergeOption;Lcom/reandroid/arsc/chunk/TableBlock;)V

    invoke-direct {p0}, Lcom/reandroid/graph/ApkBuilder;->cleanUnusedResFiles()V

    invoke-direct {p0}, Lcom/reandroid/graph/ApkBuilder;->initializeRequiredIds()V

    invoke-virtual {v2}, Lcom/reandroid/arsc/refactor/ResourceBuilder;->rebuild()V

    invoke-virtual {p0}, Lcom/reandroid/graph/ApkBuilder;->getApkModule()Lcom/reandroid/apk/ApkModule;

    move-result-object v1

    invoke-virtual {v2, v1}, Lcom/reandroid/arsc/refactor/ResourceBuilder;->rebuildManifest(Lcom/reandroid/apk/ApkModule;)V

    invoke-virtual {p0}, Lcom/reandroid/graph/ApkBuilder;->getClassRepository()Lcom/reandroid/dex/model/DexClassRepository;

    move-result-object v3

    invoke-interface {v3}, Lcom/reandroid/dex/model/DexClassRepository;->visitIntegers()Ljava/util/Iterator;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/reandroid/arsc/refactor/ResourceBuilder;->applyIdChanges(Ljava/util/Iterator;)I

    invoke-virtual {v2}, Lcom/reandroid/arsc/refactor/ResourceBuilder;->getResultModule()Lcom/reandroid/apk/ApkModule;

    move-result-object v2

    invoke-direct {p0}, Lcom/reandroid/graph/ApkBuilder;->removeResFiles()V

    invoke-virtual {v2}, Lcom/reandroid/apk/ApkModule;->getTableBlock()Lcom/reandroid/arsc/chunk/TableBlock;

    move-result-object v3

    invoke-virtual {v1, v3}, Lcom/reandroid/apk/ApkModule;->setTableBlock(Lcom/reandroid/arsc/chunk/TableBlock;)V

    invoke-virtual {v1}, Lcom/reandroid/apk/ApkModule;->keepTableBlockChanges()V

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Lcom/reandroid/apk/ApkModule;->setTableBlock(Lcom/reandroid/arsc/chunk/TableBlock;)V

    invoke-virtual {v1}, Lcom/reandroid/apk/ApkModule;->getZipEntryMap()Lcom/reandroid/archive/ZipEntryMap;

    move-result-object v3

    invoke-virtual {v2}, Lcom/reandroid/apk/ApkModule;->getZipEntryMap()Lcom/reandroid/archive/ZipEntryMap;

    move-result-object v2

    invoke-virtual {v3, v2}, Lcom/reandroid/archive/ZipEntryMap;->addAll(Ljava/lang/Iterable;)V

    invoke-virtual {v1}, Lcom/reandroid/apk/ApkModule;->getZipEntryMap()Lcom/reandroid/archive/ZipEntryMap;

    move-result-object v1

    invoke-virtual {v1}, Lcom/reandroid/archive/ZipEntryMap;->size()I

    move-result v1

    sub-int/2addr v0, v1

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Removed files: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/reandroid/graph/ApkBuilder;->verbose(Ljava/lang/String;)V

    return-void
.end method

.method public getBuildOption()Lcom/reandroid/graph/ApkBuildOption;
    .locals 1

    iget-object v0, p0, Lcom/reandroid/graph/ApkBuilder;->buildOption:Lcom/reandroid/graph/ApkBuildOption;

    if-nez v0, :cond_0

    new-instance v0, Lcom/reandroid/graph/ApkBuildOption;

    invoke-direct {v0}, Lcom/reandroid/graph/ApkBuildOption;-><init>()V

    iput-object v0, p0, Lcom/reandroid/graph/ApkBuilder;->buildOption:Lcom/reandroid/graph/ApkBuildOption;

    :cond_0
    return-object v0
.end method

.method public setBuildOption(Lcom/reandroid/graph/ApkBuildOption;)V
    .locals 0

    iput-object p1, p0, Lcom/reandroid/graph/ApkBuilder;->buildOption:Lcom/reandroid/graph/ApkBuildOption;

    return-void
.end method
