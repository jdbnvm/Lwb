.class public Lcom/reandroid/graph/VitalClassesSet;
.super Lcom/reandroid/graph/BaseApkModuleProcessor;
.source "VitalClassesSet.java"

# interfaces
.implements Ljava/util/function/Predicate;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/reandroid/graph/BaseApkModuleProcessor;",
        "Ljava/util/function/Predicate<",
        "Lcom/reandroid/dex/key/TypeKey;",
        ">;"
    }
.end annotation


# instance fields
.field private final buildOption:Lcom/reandroid/graph/ApkBuildOption;

.field private final elementNameSuffix:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final mainClasses:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Lcom/reandroid/dex/key/TypeKey;",
            ">;"
        }
    .end annotation
.end field

.field private scanned:Z

.field private final sourceStringClasses:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Lcom/reandroid/dex/key/TypeKey;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lcom/reandroid/graph/ApkBuildOption;Lcom/reandroid/apk/ApkModule;Lcom/reandroid/dex/model/DexClassRepository;)V
    .locals 0

    .line 55
    invoke-direct {p0, p2, p3}, Lcom/reandroid/graph/BaseApkModuleProcessor;-><init>(Lcom/reandroid/apk/ApkModule;Lcom/reandroid/dex/model/DexClassRepository;)V

    .line 56
    iput-object p1, p0, Lcom/reandroid/graph/VitalClassesSet;->buildOption:Lcom/reandroid/graph/ApkBuildOption;

    .line 57
    new-instance p1, Ljava/util/HashSet;

    invoke-direct {p1}, Ljava/util/HashSet;-><init>()V

    iput-object p1, p0, Lcom/reandroid/graph/VitalClassesSet;->mainClasses:Ljava/util/Set;

    .line 58
    new-instance p1, Ljava/util/HashSet;

    invoke-direct {p1}, Ljava/util/HashSet;-><init>()V

    iput-object p1, p0, Lcom/reandroid/graph/VitalClassesSet;->sourceStringClasses:Ljava/util/Set;

    .line 59
    new-instance p1, Ljava/util/HashSet;

    invoke-direct {p1}, Ljava/util/HashSet;-><init>()V

    iput-object p1, p0, Lcom/reandroid/graph/VitalClassesSet;->elementNameSuffix:Ljava/util/Set;

    return-void
.end method

.method private addType(Lcom/reandroid/dex/key/TypeKey;)V
    .locals 2

    if-eqz p1, :cond_0

    .line 249
    invoke-virtual {p1}, Lcom/reandroid/dex/key/TypeKey;->getDeclaring()Lcom/reandroid/dex/key/TypeKey;

    move-result-object p1

    .line 250
    iget-object v0, p0, Lcom/reandroid/graph/VitalClassesSet;->mainClasses:Ljava/util/Set;

    .line 251
    invoke-interface {v0, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 252
    invoke-virtual {p0}, Lcom/reandroid/graph/VitalClassesSet;->getClassRepository()Lcom/reandroid/dex/model/DexClassRepository;

    move-result-object p0

    invoke-interface {p0, p1}, Lcom/reandroid/dex/model/DexClassRepository;->containsClass(Lcom/reandroid/dex/key/TypeKey;)Z

    move-result p0

    if-eqz p0, :cond_0

    .line 253
    invoke-interface {v0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    :cond_0
    return-void
.end method

.method private getBuildOption()Lcom/reandroid/graph/ApkBuildOption;
    .locals 0

    .line 259
    iget-object p0, p0, Lcom/reandroid/graph/VitalClassesSet;->buildOption:Lcom/reandroid/graph/ApkBuildOption;

    return-object p0
.end method

.method private isValidSimpleName(C)Z
    .locals 0

    const/16 p0, 0x9

    if-eq p1, p0, :cond_0

    const/16 p0, 0xa

    if-eq p1, p0, :cond_0

    const/16 p0, 0xd

    if-eq p1, p0, :cond_0

    const/16 p0, 0x2f

    if-eq p1, p0, :cond_0

    const/16 p0, 0x7c

    if-eq p1, p0, :cond_0

    packed-switch p1, :pswitch_data_0

    packed-switch p1, :pswitch_data_1

    packed-switch p1, :pswitch_data_2

    packed-switch p1, :pswitch_data_3

    const/4 p0, 0x1

    return p0

    :cond_0
    :pswitch_0
    const/4 p0, 0x0

    return p0

    :pswitch_data_0
    .packed-switch 0x20
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
    .end packed-switch

    :pswitch_data_1
    .packed-switch 0x25
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
    .end packed-switch

    :pswitch_data_2
    .packed-switch 0x3a
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
    .end packed-switch

    :pswitch_data_3
    .packed-switch 0x5b
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
    .end packed-switch
.end method

.method static synthetic lambda$scanElementSuffix$0(Ljava/util/Set;Lcom/reandroid/dex/key/TypeKey;)Z
    .locals 0

    .line 156
    invoke-virtual {p1}, Lcom/reandroid/dex/key/TypeKey;->getSimpleName()Ljava/lang/String;

    move-result-object p1

    invoke-interface {p0, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method static synthetic lambda$scanImplSuffix$2(Lcom/reandroid/dex/key/TypeKey;)Z
    .locals 1

    .line 231
    invoke-virtual {p0}, Lcom/reandroid/dex/key/TypeKey;->getTypeName()Ljava/lang/String;

    move-result-object p0

    const-string v0, "_Impl;"

    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method static synthetic lambda$scanUsedByNative$1(Ljava/util/Set;Lcom/reandroid/dex/key/TypeKey;)Z
    .locals 0

    .line 193
    invoke-interface {p0, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p0

    xor-int/lit8 p0, p0, 0x1

    return p0
.end method

.method private loadElementNames(Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;)V
    .locals 2

    if-eqz p1, :cond_0

    .line 181
    iget-object p0, p0, Lcom/reandroid/graph/VitalClassesSet;->elementNameSuffix:Ljava/util/Set;

    .line 182
    invoke-virtual {p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;->recursiveElements()Ljava/util/Iterator;

    move-result-object p1

    .line 183
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 184
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    const/4 v1, 0x0

    .line 185
    invoke-virtual {v0, v1}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->getName(Z)Ljava/lang/String;

    move-result-object v0

    invoke-interface {p0, v0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_0
    return-void
.end method

.method private maybeValidSourceType(Ljava/lang/String;)Z
    .locals 4

    .line 263
    invoke-static {p1}, Lcom/reandroid/utils/StringsUtil;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    return v1

    .line 266
    :cond_0
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v2, 0x3

    if-lt v0, v2, :cond_3

    const/16 v2, 0x2e

    .line 267
    invoke-virtual {p1, v2}, Ljava/lang/String;->indexOf(I)I

    move-result v2

    if-ltz v2, :cond_3

    move v2, v1

    :goto_0
    if-ge v2, v0, :cond_2

    .line 271
    invoke-virtual {p1, v2}, Ljava/lang/String;->charAt(I)C

    move-result v3

    invoke-direct {p0, v3}, Lcom/reandroid/graph/VitalClassesSet;->isValidSimpleName(C)Z

    move-result v3

    if-nez v3, :cond_1

    return v1

    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_2
    const/4 p0, 0x1

    return p0

    :cond_3
    return v1
.end method

.method private scanElementSuffix()V
    .locals 3

    .line 154
    iget-object v0, p0, Lcom/reandroid/graph/VitalClassesSet;->elementNameSuffix:Ljava/util/Set;

    .line 155
    invoke-virtual {p0}, Lcom/reandroid/graph/VitalClassesSet;->getClassRepository()Lcom/reandroid/dex/model/DexClassRepository;

    move-result-object v1

    new-instance v2, Lcom/reandroid/graph/VitalClassesSet$$ExternalSyntheticLambda2;

    invoke-direct {v2, v0}, Lcom/reandroid/graph/VitalClassesSet$$ExternalSyntheticLambda2;-><init>(Ljava/util/Set;)V

    invoke-interface {v1, v2}, Lcom/reandroid/dex/model/DexClassRepository;->getDexClasses(Ljava/util/function/Predicate;)Ljava/util/Iterator;

    move-result-object v1

    .line 157
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 158
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/reandroid/dex/model/DexClass;

    invoke-virtual {v2}, Lcom/reandroid/dex/model/DexClass;->getKey()Lcom/reandroid/dex/key/TypeKey;

    move-result-object v2

    invoke-direct {p0, v2}, Lcom/reandroid/graph/VitalClassesSet;->addType(Lcom/reandroid/dex/key/TypeKey;)V

    goto :goto_0

    .line 160
    :cond_0
    invoke-interface {v0}, Ljava/util/Set;->clear()V

    return-void
.end method

.method private scanImplSuffix()V
    .locals 1

    .line 231
    new-instance v0, Lcom/reandroid/graph/VitalClassesSet$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lcom/reandroid/graph/VitalClassesSet$$ExternalSyntheticLambda0;-><init>()V

    invoke-virtual {p0, v0}, Lcom/reandroid/graph/VitalClassesSet;->keepClasses(Ljava/util/function/Predicate;)V

    return-void
.end method

.method private scanOnDexStrings()V
    .locals 5

    .line 126
    invoke-direct {p0}, Lcom/reandroid/graph/VitalClassesSet;->getBuildOption()Lcom/reandroid/graph/ApkBuildOption;

    move-result-object v0

    invoke-virtual {v0}, Lcom/reandroid/graph/ApkBuildOption;->isProcessClassNamesOnStrings()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 129
    const-string v0, "Searching on dex strings ..."

    invoke-virtual {p0, v0}, Lcom/reandroid/graph/VitalClassesSet;->debug(Ljava/lang/String;)V

    .line 130
    iget-object v0, p0, Lcom/reandroid/graph/VitalClassesSet;->sourceStringClasses:Ljava/util/Set;

    .line 131
    invoke-virtual {p0}, Lcom/reandroid/graph/VitalClassesSet;->getClassRepository()Lcom/reandroid/dex/model/DexClassRepository;

    move-result-object v1

    .line 132
    sget-object v2, Lcom/reandroid/dex/sections/SectionType;->STRING_ID:Lcom/reandroid/dex/sections/SectionType;

    invoke-interface {v1, v2}, Lcom/reandroid/dex/model/DexClassRepository;->getItems(Lcom/reandroid/dex/sections/SectionType;)Ljava/util/Iterator;

    move-result-object v2

    .line 133
    :cond_0
    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2

    .line 134
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/reandroid/dex/id/StringId;

    .line 135
    sget v4, Lcom/reandroid/dex/base/UsageMarker;->USAGE_INSTRUCTION:I

    invoke-virtual {v3, v4}, Lcom/reandroid/dex/id/StringId;->containsUsage(I)Z

    move-result v4

    if-nez v4, :cond_1

    sget v4, Lcom/reandroid/dex/base/UsageMarker;->USAGE_STATIC_VALUES:I

    .line 136
    invoke-virtual {v3, v4}, Lcom/reandroid/dex/id/StringId;->containsUsage(I)Z

    move-result v4

    if-eqz v4, :cond_0

    .line 137
    :cond_1
    invoke-virtual {v3}, Lcom/reandroid/dex/id/StringId;->getString()Ljava/lang/String;

    move-result-object v3

    .line 138
    invoke-direct {p0, v3}, Lcom/reandroid/graph/VitalClassesSet;->maybeValidSourceType(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_0

    .line 139
    invoke-static {v3}, Lcom/reandroid/dex/key/TypeKey;->parse(Ljava/lang/String;)Lcom/reandroid/dex/key/TypeKey;

    move-result-object v3

    .line 140
    invoke-interface {v1, v3}, Lcom/reandroid/dex/model/DexClassRepository;->containsClass(Lcom/reandroid/dex/key/TypeKey;)Z

    move-result v4

    if-eqz v4, :cond_0

    .line 141
    invoke-interface {v0, v3}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_2
    return-void
.end method

.method private scanOnResourceStrings()V
    .locals 4

    .line 110
    const-string v0, "Searching on resource strings ..."

    invoke-virtual {p0, v0}, Lcom/reandroid/graph/VitalClassesSet;->debug(Ljava/lang/String;)V

    .line 111
    invoke-virtual {p0}, Lcom/reandroid/graph/VitalClassesSet;->getApkModule()Lcom/reandroid/apk/ApkModule;

    move-result-object v0

    invoke-virtual {v0}, Lcom/reandroid/apk/ApkModule;->getTableBlock()Lcom/reandroid/arsc/chunk/TableBlock;

    move-result-object v0

    .line 112
    const-string v1, "string"

    invoke-virtual {v0, v1}, Lcom/reandroid/arsc/chunk/TableBlock;->getLocalResources(Ljava/lang/String;)Ljava/util/Iterator;

    move-result-object v0

    .line 113
    invoke-static {}, Lcom/reandroid/arsc/value/ResConfig;->getDefault()Lcom/reandroid/arsc/value/ResConfig;

    move-result-object v1

    .line 114
    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    .line 115
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/reandroid/arsc/model/ResourceEntry;

    .line 116
    invoke-virtual {v2, v1}, Lcom/reandroid/arsc/model/ResourceEntry;->get(Lcom/reandroid/arsc/value/ResConfig;)Lcom/reandroid/arsc/value/Entry;

    move-result-object v2

    if-eqz v2, :cond_0

    .line 118
    invoke-virtual {v2}, Lcom/reandroid/arsc/value/Entry;->getValueAsString()Ljava/lang/String;

    move-result-object v2

    .line 119
    invoke-direct {p0, v2}, Lcom/reandroid/graph/VitalClassesSet;->maybeValidSourceType(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 120
    invoke-static {v2}, Lcom/reandroid/dex/key/TypeKey;->parse(Ljava/lang/String;)Lcom/reandroid/dex/key/TypeKey;

    move-result-object v2

    invoke-direct {p0, v2}, Lcom/reandroid/graph/VitalClassesSet;->addType(Lcom/reandroid/dex/key/TypeKey;)V

    goto :goto_0

    :cond_1
    return-void
.end method

.method private scanOnResourceXmlFiles()V
    .locals 3

    .line 163
    invoke-virtual {p0}, Lcom/reandroid/graph/VitalClassesSet;->getApkModule()Lcom/reandroid/apk/ApkModule;

    move-result-object v0

    invoke-virtual {v0}, Lcom/reandroid/apk/ApkModule;->listResFiles()Ljava/util/List;

    move-result-object v0

    .line 164
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Searching required classes on res files: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/reandroid/graph/VitalClassesSet;->debug(Ljava/lang/String;)V

    .line 165
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/reandroid/apk/ResFile;

    .line 166
    invoke-virtual {v1}, Lcom/reandroid/apk/ResFile;->getResXmlDocument()Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/reandroid/graph/VitalClassesSet;->scanOnXml(Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method private scanOnXml()V
    .locals 1

    .line 148
    const-string v0, "Scanning xml ..."

    invoke-virtual {p0, v0}, Lcom/reandroid/graph/VitalClassesSet;->debug(Ljava/lang/String;)V

    .line 149
    invoke-virtual {p0}, Lcom/reandroid/graph/VitalClassesSet;->getApkModule()Lcom/reandroid/apk/ApkModule;

    move-result-object v0

    invoke-virtual {v0}, Lcom/reandroid/apk/ApkModule;->getAndroidManifest()Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/reandroid/graph/VitalClassesSet;->scanOnXml(Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;)V

    .line 150
    invoke-direct {p0}, Lcom/reandroid/graph/VitalClassesSet;->scanOnResourceXmlFiles()V

    .line 151
    invoke-direct {p0}, Lcom/reandroid/graph/VitalClassesSet;->scanElementSuffix()V

    return-void
.end method

.method private scanOnXml(Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;)V
    .locals 2

    if-nez p1, :cond_0

    return-void

    .line 173
    :cond_0
    invoke-virtual {p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;->getStringPool()Lcom/reandroid/arsc/pool/ResXmlStringPool;

    move-result-object v0

    invoke-virtual {v0}, Lcom/reandroid/arsc/pool/ResXmlStringPool;->getStrings()Ljava/util/Iterator;

    move-result-object v0

    .line 174
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 175
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-static {v1}, Lcom/reandroid/dex/key/TypeKey;->parse(Ljava/lang/String;)Lcom/reandroid/dex/key/TypeKey;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/reandroid/graph/VitalClassesSet;->addType(Lcom/reandroid/dex/key/TypeKey;)V

    goto :goto_0

    .line 177
    :cond_1
    invoke-direct {p0, p1}, Lcom/reandroid/graph/VitalClassesSet;->loadElementNames(Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;)V

    return-void
.end method

.method private scanOthers()V
    .locals 0

    .line 226
    invoke-direct {p0}, Lcom/reandroid/graph/VitalClassesSet;->scanImplSuffix()V

    return-void
.end method

.method private scanRequiredByUser()V
    .locals 1

    .line 234
    invoke-direct {p0}, Lcom/reandroid/graph/VitalClassesSet;->getBuildOption()Lcom/reandroid/graph/ApkBuildOption;

    move-result-object v0

    invoke-virtual {v0}, Lcom/reandroid/graph/ApkBuildOption;->getKeepClasses()Ljava/util/function/Predicate;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/reandroid/graph/VitalClassesSet;->keepClasses(Ljava/util/function/Predicate;)V

    return-void
.end method

.method private scanUsedByMetaInfServices()V
    .locals 2

    .line 202
    const-string v0, "Searching classes on META-INF/services/ ..."

    invoke-virtual {p0, v0}, Lcom/reandroid/graph/VitalClassesSet;->debug(Ljava/lang/String;)V

    .line 203
    invoke-virtual {p0}, Lcom/reandroid/graph/VitalClassesSet;->getZipEntryMap()Lcom/reandroid/archive/ZipEntryMap;

    move-result-object v0

    const-string v1, "META-INF/services/"

    .line 204
    invoke-virtual {v0, v1}, Lcom/reandroid/archive/ZipEntryMap;->withinDirectory(Ljava/lang/String;)Ljava/util/Iterator;

    move-result-object v0

    .line 205
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 206
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/reandroid/archive/InputSource;

    invoke-direct {p0, v1}, Lcom/reandroid/graph/VitalClassesSet;->scanUsedByMetaInfServices(Lcom/reandroid/archive/InputSource;)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method private scanUsedByMetaInfServices(Lcom/reandroid/archive/InputSource;)V
    .locals 3

    .line 210
    invoke-virtual {p1}, Lcom/reandroid/archive/InputSource;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/reandroid/dex/key/TypeKey;->parse(Ljava/lang/String;)Lcom/reandroid/dex/key/TypeKey;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/reandroid/graph/VitalClassesSet;->addType(Lcom/reandroid/dex/key/TypeKey;)V

    .line 213
    :try_start_0
    invoke-virtual {p1}, Lcom/reandroid/archive/InputSource;->openStream()Ljava/io/InputStream;

    move-result-object v0

    invoke-static {v0}, Lcom/reandroid/utils/io/IOUtil;->readUtf8(Ljava/io/InputStream;)Ljava/lang/String;

    move-result-object p1
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    const/16 v0, 0xa

    const/4 v1, 0x1

    .line 219
    invoke-static {p1, v0, v1}, Lcom/reandroid/utils/StringsUtil;->split(Ljava/lang/String;CZ)[Ljava/lang/String;

    move-result-object p1

    .line 220
    array-length v0, p1

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_0

    aget-object v2, p1, v1

    .line 221
    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    .line 222
    invoke-static {v2}, Lcom/reandroid/dex/key/TypeKey;->parse(Ljava/lang/String;)Lcom/reandroid/dex/key/TypeKey;

    move-result-object v2

    invoke-direct {p0, v2}, Lcom/reandroid/graph/VitalClassesSet;->addType(Lcom/reandroid/dex/key/TypeKey;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-void

    :catch_0
    move-exception v0

    .line 215
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Failed to process \'"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/reandroid/archive/InputSource;->getAlias()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, "\', error = "

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    .line 216
    invoke-virtual {v0}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 215
    invoke-virtual {p0, p1}, Lcom/reandroid/graph/VitalClassesSet;->warn(Ljava/lang/String;)V

    return-void
.end method

.method private scanUsedByNative()V
    .locals 3

    .line 190
    const-string v0, "Searching used by native ..."

    invoke-virtual {p0, v0}, Lcom/reandroid/graph/VitalClassesSet;->debug(Ljava/lang/String;)V

    .line 191
    iget-object v0, p0, Lcom/reandroid/graph/VitalClassesSet;->mainClasses:Ljava/util/Set;

    .line 192
    invoke-virtual {p0}, Lcom/reandroid/graph/VitalClassesSet;->getClassRepository()Lcom/reandroid/dex/model/DexClassRepository;

    move-result-object p0

    new-instance v1, Lcom/reandroid/graph/VitalClassesSet$$ExternalSyntheticLambda1;

    invoke-direct {v1, v0}, Lcom/reandroid/graph/VitalClassesSet$$ExternalSyntheticLambda1;-><init>(Ljava/util/Set;)V

    invoke-interface {p0, v1}, Lcom/reandroid/dex/model/DexClassRepository;->getDexClasses(Ljava/util/function/Predicate;)Ljava/util/Iterator;

    move-result-object p0

    .line 194
    :cond_0
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 195
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/reandroid/dex/model/DexClass;

    .line 196
    invoke-virtual {v1}, Lcom/reandroid/dex/model/DexClass;->usesNative()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 197
    invoke-virtual {v1}, Lcom/reandroid/dex/model/DexClass;->getKey()Lcom/reandroid/dex/key/TypeKey;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_1
    return-void
.end method


# virtual methods
.method public apply()V
    .locals 2

    .line 94
    iget-boolean v0, p0, Lcom/reandroid/graph/VitalClassesSet;->scanned:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x1

    .line 97
    iput-boolean v0, p0, Lcom/reandroid/graph/VitalClassesSet;->scanned:Z

    .line 98
    const-string v0, "Scanning ..."

    invoke-virtual {p0, v0}, Lcom/reandroid/graph/VitalClassesSet;->debug(Ljava/lang/String;)V

    .line 99
    invoke-direct {p0}, Lcom/reandroid/graph/VitalClassesSet;->scanOnXml()V

    .line 100
    invoke-direct {p0}, Lcom/reandroid/graph/VitalClassesSet;->scanUsedByNative()V

    .line 101
    invoke-direct {p0}, Lcom/reandroid/graph/VitalClassesSet;->scanUsedByMetaInfServices()V

    .line 102
    invoke-direct {p0}, Lcom/reandroid/graph/VitalClassesSet;->scanRequiredByUser()V

    .line 103
    invoke-direct {p0}, Lcom/reandroid/graph/VitalClassesSet;->scanOthers()V

    .line 104
    invoke-direct {p0}, Lcom/reandroid/graph/VitalClassesSet;->scanOnResourceStrings()V

    .line 105
    invoke-direct {p0}, Lcom/reandroid/graph/VitalClassesSet;->scanOnDexStrings()V

    .line 106
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Classes: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/reandroid/graph/VitalClassesSet;->mainClasses:Ljava/util/Set;

    invoke-interface {v1}, Ljava/util/Set;->size()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/reandroid/graph/VitalClassesSet;->verbose(Ljava/lang/String;)V

    return-void
.end method

.method public containsSourceString(Lcom/reandroid/dex/key/TypeKey;)Z
    .locals 0

    .line 73
    iget-object p0, p0, Lcom/reandroid/graph/VitalClassesSet;->sourceStringClasses:Ljava/util/Set;

    invoke-interface {p0, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public getDexSourceStringClasses()Ljava/util/Iterator;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/key/TypeKey;",
            ">;"
        }
    .end annotation

    .line 66
    iget-object p0, p0, Lcom/reandroid/graph/VitalClassesSet;->sourceStringClasses:Ljava/util/Set;

    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public getMainClasses()Ljava/util/Iterator;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/key/TypeKey;",
            ">;"
        }
    .end annotation

    .line 63
    iget-object p0, p0, Lcom/reandroid/graph/VitalClassesSet;->mainClasses:Ljava/util/Set;

    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public keepClasses(Ljava/util/function/Predicate;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/function/Predicate<",
            "-",
            "Lcom/reandroid/dex/key/TypeKey;",
            ">;)V"
        }
    .end annotation

    if-eqz p1, :cond_0

    .line 240
    invoke-virtual {p0}, Lcom/reandroid/graph/VitalClassesSet;->getClassRepository()Lcom/reandroid/dex/model/DexClassRepository;

    move-result-object v0

    invoke-interface {v0, p1}, Lcom/reandroid/dex/model/DexClassRepository;->getDexClasses(Ljava/util/function/Predicate;)Ljava/util/Iterator;

    move-result-object p1

    .line 241
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 242
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/dex/model/DexClass;

    invoke-virtual {v0}, Lcom/reandroid/dex/model/DexClass;->getKey()Lcom/reandroid/dex/key/TypeKey;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/reandroid/graph/VitalClassesSet;->addType(Lcom/reandroid/dex/key/TypeKey;)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public test(Lcom/reandroid/dex/key/TypeKey;)Z
    .locals 0

    .line 70
    iget-object p0, p0, Lcom/reandroid/graph/VitalClassesSet;->mainClasses:Ljava/util/Set;

    invoke-interface {p0, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public bridge synthetic test(Ljava/lang/Object;)Z
    .locals 0

    .line 45
    check-cast p1, Lcom/reandroid/dex/key/TypeKey;

    invoke-virtual {p0, p1}, Lcom/reandroid/graph/VitalClassesSet;->test(Lcom/reandroid/dex/key/TypeKey;)Z

    move-result p0

    return p0
.end method

.method public updateSourceStrings()V
    .locals 6

    .line 76
    iget-object v0, p0, Lcom/reandroid/graph/VitalClassesSet;->sourceStringClasses:Ljava/util/Set;

    .line 77
    invoke-interface {v0}, Ljava/util/Set;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_1

    .line 80
    invoke-virtual {p0}, Lcom/reandroid/graph/VitalClassesSet;->getClassRepository()Lcom/reandroid/dex/model/DexClassRepository;

    move-result-object p0

    .line 81
    invoke-interface {v0}, Ljava/util/Set;->toArray()[Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, Lcom/reandroid/utils/collection/ArrayIterator;->of([Ljava/lang/Object;)Ljava/util/Iterator;

    move-result-object v1

    .line 82
    sget-object v2, Lcom/reandroid/dex/sections/SectionType;->STRING_ID:Lcom/reandroid/dex/sections/SectionType;

    .line 83
    :cond_0
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1

    .line 84
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/reandroid/dex/key/TypeKey;

    .line 85
    new-instance v4, Lcom/reandroid/dex/key/StringKey;

    invoke-virtual {v3}, Lcom/reandroid/dex/key/TypeKey;->getSourceName()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v4, v5}, Lcom/reandroid/dex/key/StringKey;-><init>(Ljava/lang/String;)V

    .line 86
    invoke-interface {p0, v2, v4}, Lcom/reandroid/dex/model/DexClassRepository;->contains(Lcom/reandroid/dex/sections/SectionType;Lcom/reandroid/dex/key/Key;)Z

    move-result v4

    if-nez v4, :cond_0

    .line 87
    invoke-interface {v0, v3}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_1
    return-void
.end method
