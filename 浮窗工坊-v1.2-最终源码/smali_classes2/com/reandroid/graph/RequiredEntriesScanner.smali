.class public Lcom/reandroid/graph/RequiredEntriesScanner;
.super Lcom/reandroid/graph/BaseApkModuleProcessor;
.source "RequiredEntriesScanner.java"


# instance fields
.field private final buildOption:Lcom/reandroid/graph/ApkBuildOption;

.field private final processedFiles:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final processedNumbers:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private final requiredFiles:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final requiredResources:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Lcom/reandroid/arsc/model/ResourceName;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lcom/reandroid/graph/ApkBuildOption;Lcom/reandroid/apk/ApkModule;Lcom/reandroid/dex/model/DexClassRepository;)V
    .locals 0

    .line 45
    invoke-direct {p0, p2, p3}, Lcom/reandroid/graph/BaseApkModuleProcessor;-><init>(Lcom/reandroid/apk/ApkModule;Lcom/reandroid/dex/model/DexClassRepository;)V

    .line 47
    iput-object p1, p0, Lcom/reandroid/graph/RequiredEntriesScanner;->buildOption:Lcom/reandroid/graph/ApkBuildOption;

    .line 48
    new-instance p1, Ljava/util/HashSet;

    invoke-direct {p1}, Ljava/util/HashSet;-><init>()V

    iput-object p1, p0, Lcom/reandroid/graph/RequiredEntriesScanner;->requiredResources:Ljava/util/Set;

    .line 49
    new-instance p1, Ljava/util/HashSet;

    invoke-direct {p1}, Ljava/util/HashSet;-><init>()V

    iput-object p1, p0, Lcom/reandroid/graph/RequiredEntriesScanner;->requiredFiles:Ljava/util/Set;

    .line 50
    new-instance p1, Ljava/util/HashSet;

    invoke-direct {p1}, Ljava/util/HashSet;-><init>()V

    iput-object p1, p0, Lcom/reandroid/graph/RequiredEntriesScanner;->processedFiles:Ljava/util/Set;

    .line 51
    new-instance p1, Ljava/util/HashSet;

    invoke-direct {p1}, Ljava/util/HashSet;-><init>()V

    iput-object p1, p0, Lcom/reandroid/graph/RequiredEntriesScanner;->processedNumbers:Ljava/util/Set;

    return-void
.end method

.method private add(Lcom/reandroid/arsc/model/ResourceEntry;)V
    .locals 2

    if-eqz p1, :cond_0

    .line 111
    invoke-direct {p0}, Lcom/reandroid/graph/RequiredEntriesScanner;->getTableBlock()Lcom/reandroid/arsc/chunk/TableBlock;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/reandroid/arsc/model/ResourceEntry;->isContext(Lcom/reandroid/arsc/base/Block;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 114
    invoke-virtual {p1}, Lcom/reandroid/arsc/model/ResourceEntry;->toResourceName()Lcom/reandroid/arsc/model/ResourceName;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 115
    iget-object v1, p0, Lcom/reandroid/graph/RequiredEntriesScanner;->requiredResources:Ljava/util/Set;

    invoke-interface {v1, v0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    .line 118
    invoke-virtual {p1, v0}, Lcom/reandroid/arsc/model/ResourceEntry;->iterator(Z)Ljava/util/Iterator;

    move-result-object p1

    .line 119
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 120
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/arsc/value/Entry;

    invoke-direct {p0, v0}, Lcom/reandroid/graph/RequiredEntriesScanner;->addEntry(Lcom/reandroid/arsc/value/Entry;)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method private addAttribute(Lcom/reandroid/arsc/value/AttributeValue;)V
    .locals 1

    if-nez p1, :cond_0

    return-void

    .line 146
    :cond_0
    invoke-virtual {p1}, Lcom/reandroid/arsc/value/AttributeValue;->resolveName()Lcom/reandroid/arsc/model/ResourceEntry;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/reandroid/graph/RequiredEntriesScanner;->add(Lcom/reandroid/arsc/model/ResourceEntry;)V

    .line 147
    invoke-direct {p0, p1}, Lcom/reandroid/graph/RequiredEntriesScanner;->addValue(Lcom/reandroid/arsc/value/Value;)V

    return-void
.end method

.method private addComplex(Lcom/reandroid/arsc/value/ResTableMapEntry;)V
    .locals 1

    if-eqz p1, :cond_0

    .line 137
    invoke-virtual {p1}, Lcom/reandroid/arsc/value/ResTableMapEntry;->getParentId()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/reandroid/graph/RequiredEntriesScanner;->getLocalResource(I)Lcom/reandroid/arsc/model/ResourceEntry;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/reandroid/graph/RequiredEntriesScanner;->add(Lcom/reandroid/arsc/model/ResourceEntry;)V

    .line 138
    invoke-virtual {p1}, Lcom/reandroid/arsc/value/ResTableMapEntry;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/arsc/value/ResValueMap;

    .line 139
    invoke-direct {p0, v0}, Lcom/reandroid/graph/RequiredEntriesScanner;->addAttribute(Lcom/reandroid/arsc/value/AttributeValue;)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method private addEntry(Lcom/reandroid/arsc/value/Entry;)V
    .locals 1

    if-eqz p1, :cond_1

    .line 124
    invoke-virtual {p1}, Lcom/reandroid/arsc/value/Entry;->isNull()Z

    move-result v0

    if-nez v0, :cond_1

    .line 127
    invoke-virtual {p1}, Lcom/reandroid/arsc/value/Entry;->isScalar()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 128
    invoke-virtual {p1}, Lcom/reandroid/arsc/value/Entry;->getResValue()Lcom/reandroid/arsc/value/ResValue;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/reandroid/graph/RequiredEntriesScanner;->addValue(Lcom/reandroid/arsc/value/Value;)V

    return-void

    .line 129
    :cond_0
    invoke-virtual {p1}, Lcom/reandroid/arsc/value/Entry;->isComplex()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 130
    invoke-virtual {p1}, Lcom/reandroid/arsc/value/Entry;->getResTableMapEntry()Lcom/reandroid/arsc/value/ResTableMapEntry;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/reandroid/graph/RequiredEntriesScanner;->addComplex(Lcom/reandroid/arsc/value/ResTableMapEntry;)V

    :cond_1
    return-void
.end method

.method private addValue(Lcom/reandroid/arsc/value/Value;)V
    .locals 1

    if-nez p1, :cond_0

    return-void

    .line 153
    :cond_0
    invoke-interface {p1}, Lcom/reandroid/arsc/value/Value;->getValueAsString()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 155
    invoke-direct {p0, v0}, Lcom/reandroid/graph/RequiredEntriesScanner;->scanIdOnResXml(Ljava/lang/String;)V

    return-void

    .line 157
    :cond_1
    invoke-interface {p1}, Lcom/reandroid/arsc/value/Value;->getValueAsReference()Lcom/reandroid/arsc/model/ResourceEntry;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/reandroid/graph/RequiredEntriesScanner;->add(Lcom/reandroid/arsc/model/ResourceEntry;)V

    return-void
.end method

.method private getTableBlock()Lcom/reandroid/arsc/chunk/TableBlock;
    .locals 0

    .line 171
    invoke-virtual {p0}, Lcom/reandroid/graph/RequiredEntriesScanner;->getApkModule()Lcom/reandroid/apk/ApkModule;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/apk/ApkModule;->getTableBlock()Lcom/reandroid/arsc/chunk/TableBlock;

    move-result-object p0

    return-object p0
.end method

.method static synthetic lambda$scanUserConfigs$0(Ljava/util/function/Predicate;Lcom/reandroid/arsc/model/ResourceEntry;)Z
    .locals 0

    .line 77
    invoke-virtual {p1}, Lcom/reandroid/arsc/model/ResourceEntry;->toResourceName()Lcom/reandroid/arsc/model/ResourceName;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 78
    invoke-interface {p0, p1}, Ljava/util/function/Predicate;->test(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method private scanIdOnDexClasses()V
    .locals 2

    .line 103
    invoke-virtual {p0}, Lcom/reandroid/graph/RequiredEntriesScanner;->getClassRepository()Lcom/reandroid/dex/model/DexClassRepository;

    move-result-object v0

    invoke-interface {v0}, Lcom/reandroid/dex/model/DexClassRepository;->visitIntegers()Ljava/util/Iterator;

    move-result-object v0

    new-instance v1, Lcom/reandroid/graph/RequiredEntriesScanner$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0}, Lcom/reandroid/graph/RequiredEntriesScanner$$ExternalSyntheticLambda1;-><init>(Lcom/reandroid/graph/RequiredEntriesScanner;)V

    invoke-static {v0, v1}, Lcom/reandroid/utils/collection/ComputeIterator;->of(Ljava/util/Iterator;Ljava/util/function/Function;)Ljava/util/Iterator;

    move-result-object v0

    .line 105
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 106
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/reandroid/arsc/model/ResourceEntry;

    .line 107
    invoke-direct {p0, v1}, Lcom/reandroid/graph/RequiredEntriesScanner;->add(Lcom/reandroid/arsc/model/ResourceEntry;)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method private scanIdOnResXml(Ljava/lang/String;)V
    .locals 2

    if-eqz p1, :cond_0

    .line 85
    iget-object v0, p0, Lcom/reandroid/graph/RequiredEntriesScanner;->processedFiles:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 88
    invoke-virtual {p0}, Lcom/reandroid/graph/RequiredEntriesScanner;->getApkModule()Lcom/reandroid/apk/ApkModule;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/reandroid/apk/ApkModule;->getResFile(Ljava/lang/String;)Lcom/reandroid/apk/ResFile;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 90
    iget-object v1, p0, Lcom/reandroid/graph/RequiredEntriesScanner;->requiredFiles:Ljava/util/Set;

    invoke-interface {v1, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 91
    invoke-virtual {v0}, Lcom/reandroid/apk/ResFile;->getResXmlDocument()Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/reandroid/graph/RequiredEntriesScanner;->scanIdOnXml(Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;)V

    :cond_0
    return-void
.end method

.method private scanIdOnXml(Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;)V
    .locals 1

    if-eqz p1, :cond_0

    .line 96
    invoke-virtual {p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;->recursiveAttributes()Ljava/util/Iterator;

    move-result-object p1

    .line 97
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 98
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/arsc/value/AttributeValue;

    invoke-direct {p0, v0}, Lcom/reandroid/graph/RequiredEntriesScanner;->addAttribute(Lcom/reandroid/arsc/value/AttributeValue;)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method private scanUserConfigs()V
    .locals 3

    .line 70
    iget-object v0, p0, Lcom/reandroid/graph/RequiredEntriesScanner;->buildOption:Lcom/reandroid/graph/ApkBuildOption;

    invoke-virtual {v0}, Lcom/reandroid/graph/ApkBuildOption;->getResourceMergeOption()Lcom/reandroid/arsc/refactor/ResourceMergeOption;

    move-result-object v0

    .line 71
    invoke-virtual {v0}, Lcom/reandroid/arsc/refactor/ResourceMergeOption;->getKeepResourceName()Ljava/util/function/Predicate;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 75
    invoke-direct {p0}, Lcom/reandroid/graph/RequiredEntriesScanner;->getTableBlock()Lcom/reandroid/arsc/chunk/TableBlock;

    move-result-object v1

    invoke-virtual {v1}, Lcom/reandroid/arsc/chunk/TableBlock;->getResources()Ljava/util/Iterator;

    move-result-object v1

    new-instance v2, Lcom/reandroid/graph/RequiredEntriesScanner$$ExternalSyntheticLambda0;

    invoke-direct {v2, v0}, Lcom/reandroid/graph/RequiredEntriesScanner$$ExternalSyntheticLambda0;-><init>(Ljava/util/function/Predicate;)V

    invoke-static {v1, v2}, Lcom/reandroid/utils/collection/FilterIterator;->of(Ljava/util/Iterator;Ljava/util/function/Predicate;)Ljava/util/Iterator;

    move-result-object v0

    .line 80
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 81
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/reandroid/arsc/model/ResourceEntry;

    invoke-direct {p0, v1}, Lcom/reandroid/graph/RequiredEntriesScanner;->add(Lcom/reandroid/arsc/model/ResourceEntry;)V

    goto :goto_0

    :cond_0
    return-void
.end method


# virtual methods
.method public apply()V
    .locals 1

    .line 56
    invoke-direct {p0}, Lcom/reandroid/graph/RequiredEntriesScanner;->scanUserConfigs()V

    .line 57
    invoke-virtual {p0}, Lcom/reandroid/graph/RequiredEntriesScanner;->getApkModule()Lcom/reandroid/apk/ApkModule;

    move-result-object v0

    invoke-virtual {v0}, Lcom/reandroid/apk/ApkModule;->getAndroidManifest()Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/reandroid/graph/RequiredEntriesScanner;->scanIdOnXml(Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;)V

    .line 58
    invoke-direct {p0}, Lcom/reandroid/graph/RequiredEntriesScanner;->scanIdOnDexClasses()V

    .line 59
    invoke-virtual {p0}, Lcom/reandroid/graph/RequiredEntriesScanner;->reset()V

    return-void
.end method

.method getLocalResource(I)Lcom/reandroid/arsc/model/ResourceEntry;
    .locals 2

    .line 161
    invoke-static {p1}, Lcom/reandroid/arsc/chunk/PackageBlock;->isResourceId(I)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/reandroid/graph/RequiredEntriesScanner;->processedNumbers:Ljava/util/Set;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 162
    invoke-direct {p0}, Lcom/reandroid/graph/RequiredEntriesScanner;->getTableBlock()Lcom/reandroid/arsc/chunk/TableBlock;

    move-result-object p0

    .line 163
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/chunk/TableBlock;->getLocalResource(I)Lcom/reandroid/arsc/model/ResourceEntry;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 164
    invoke-virtual {p1, p0}, Lcom/reandroid/arsc/model/ResourceEntry;->isContext(Lcom/reandroid/arsc/base/Block;)Z

    move-result p0

    if-eqz p0, :cond_0

    return-object p1

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public getRequiredFiles()Ljava/util/Set;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 66
    iget-object p0, p0, Lcom/reandroid/graph/RequiredEntriesScanner;->requiredFiles:Ljava/util/Set;

    return-object p0
.end method

.method public getRequiredResources()Ljava/util/Set;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Lcom/reandroid/arsc/model/ResourceName;",
            ">;"
        }
    .end annotation

    .line 63
    iget-object p0, p0, Lcom/reandroid/graph/RequiredEntriesScanner;->requiredResources:Ljava/util/Set;

    return-object p0
.end method

.method synthetic lambda$scanIdOnDexClasses$1$com-reandroid-graph-RequiredEntriesScanner(Lcom/reandroid/arsc/item/IntegerReference;)Lcom/reandroid/arsc/model/ResourceEntry;
    .locals 0

    .line 104
    invoke-interface {p1}, Lcom/reandroid/arsc/item/IntegerReference;->get()I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/reandroid/graph/RequiredEntriesScanner;->getLocalResource(I)Lcom/reandroid/arsc/model/ResourceEntry;

    move-result-object p0

    return-object p0
.end method

.method public reset()V
    .locals 1

    .line 174
    iget-object v0, p0, Lcom/reandroid/graph/RequiredEntriesScanner;->processedFiles:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->clear()V

    .line 175
    iget-object p0, p0, Lcom/reandroid/graph/RequiredEntriesScanner;->processedNumbers:Ljava/util/Set;

    invoke-interface {p0}, Ljava/util/Set;->clear()V

    return-void
.end method
