.class public Lcom/reandroid/apk/ApkSplitInfoCleaner;
.super Ljava/lang/Object;
.source "ApkSplitInfoCleaner.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 33
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static cleanActivities(Lcom/reandroid/apk/ApkModule;)V
    .locals 2

    .line 43
    invoke-virtual {p0}, Lcom/reandroid/apk/ApkModule;->getAndroidManifest()Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;

    move-result-object v0

    .line 44
    invoke-virtual {v0}, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->getManifestElement()Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    move-result-object v0

    .line 46
    invoke-virtual {v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->recursiveElements()Ljava/util/Iterator;

    move-result-object v0

    new-instance v1, Lcom/reandroid/apk/ApkSplitInfoCleaner$$ExternalSyntheticLambda2;

    invoke-direct {v1}, Lcom/reandroid/apk/ApkSplitInfoCleaner$$ExternalSyntheticLambda2;-><init>()V

    invoke-static {v0, v1}, Lcom/reandroid/utils/collection/FilterIterator;->of(Ljava/util/Iterator;Ljava/util/function/Predicate;)Ljava/util/Iterator;

    move-result-object v0

    .line 45
    invoke-static {v0}, Lcom/reandroid/utils/collection/CollectionUtil;->toList(Ljava/util/Iterator;)Ljava/util/List;

    move-result-object v0

    .line 47
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    .line 48
    invoke-static {p0, v1}, Lcom/reandroid/apk/ApkSplitInfoCleaner;->cleanElement(Lcom/reandroid/apk/ApkModule;Lcom/reandroid/arsc/chunk/xml/ResXmlElement;)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method private static cleanElement(Lcom/reandroid/apk/ApkModule;I)V
    .locals 3

    if-eqz p1, :cond_1

    .line 78
    invoke-virtual {p0}, Lcom/reandroid/apk/ApkModule;->getTableBlock()Lcom/reandroid/arsc/chunk/TableBlock;

    move-result-object v0

    .line 79
    invoke-virtual {v0, p1}, Lcom/reandroid/arsc/chunk/TableBlock;->resolveReference(I)Ljava/util/List;

    move-result-object p1

    .line 80
    invoke-virtual {p0}, Lcom/reandroid/apk/ApkModule;->getZipEntryMap()Lcom/reandroid/archive/ZipEntryMap;

    move-result-object p0

    .line 81
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/arsc/value/Entry;

    .line 82
    invoke-virtual {v0}, Lcom/reandroid/arsc/value/Entry;->getResValue()Lcom/reandroid/arsc/value/ResValue;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 84
    invoke-virtual {v1}, Lcom/reandroid/arsc/value/ResValue;->getValueAsString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2}, Lcom/reandroid/archive/ZipEntryMap;->remove(Ljava/lang/String;)Lcom/reandroid/archive/InputSource;

    const/4 v2, 0x0

    .line 85
    invoke-virtual {v1, v2}, Lcom/reandroid/arsc/value/ResValue;->setValueAsBoolean(Z)V

    :cond_0
    const/4 v1, 0x1

    .line 87
    invoke-virtual {v0, v1}, Lcom/reandroid/arsc/value/Entry;->setNull(Z)V

    .line 88
    invoke-virtual {v0}, Lcom/reandroid/arsc/value/Entry;->getTypeBlock()Lcom/reandroid/arsc/chunk/TypeBlock;

    move-result-object v1

    invoke-virtual {v1}, Lcom/reandroid/arsc/chunk/TypeBlock;->getParentSpecTypePair()Lcom/reandroid/arsc/container/SpecTypePair;

    move-result-object v1

    .line 89
    invoke-virtual {v0}, Lcom/reandroid/arsc/value/Entry;->getId()I

    move-result v0

    invoke-virtual {v1, v0}, Lcom/reandroid/arsc/container/SpecTypePair;->removeNullEntries(I)Z

    goto :goto_0

    :cond_1
    return-void
.end method

.method private static cleanElement(Lcom/reandroid/apk/ApkModule;Lcom/reandroid/arsc/chunk/xml/ResXmlElement;)V
    .locals 4

    .line 61
    invoke-virtual {p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->getAttributeCount()I

    move-result v0

    const/4 v1, 0x2

    if-ge v0, v1, :cond_0

    .line 62
    invoke-virtual {p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->removeSelf()Z

    return-void

    .line 65
    :cond_0
    invoke-virtual {p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->getAttributes()Ljava/util/Iterator;

    move-result-object v0

    .line 66
    :cond_1
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    .line 67
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;

    .line 68
    invoke-virtual {v1}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getValueType()Lcom/reandroid/arsc/value/ValueType;

    move-result-object v2

    sget-object v3, Lcom/reandroid/arsc/value/ValueType;->REFERENCE:Lcom/reandroid/arsc/value/ValueType;

    if-ne v2, v3, :cond_1

    .line 69
    invoke-virtual {v1}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getData()I

    move-result v1

    invoke-static {p0, v1}, Lcom/reandroid/apk/ApkSplitInfoCleaner;->cleanElement(Lcom/reandroid/apk/ApkModule;I)V

    goto :goto_0

    .line 72
    :cond_2
    invoke-virtual {p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->removeSelf()Z

    return-void
.end method

.method public static cleanSplitInfo(Lcom/reandroid/apk/ApkModule;)V
    .locals 1

    .line 36
    invoke-virtual {p0}, Lcom/reandroid/apk/ApkModule;->getAndroidManifest()Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;

    move-result-object v0

    .line 37
    invoke-virtual {v0}, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->getManifestElement()Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    move-result-object v0

    invoke-static {v0}, Lcom/reandroid/apk/ApkSplitInfoCleaner;->cleanSplitInfoAttributes(Lcom/reandroid/arsc/chunk/xml/ResXmlElement;)V

    .line 38
    invoke-static {p0}, Lcom/reandroid/apk/ApkSplitInfoCleaner;->cleanSplitInfoMeta(Lcom/reandroid/apk/ApkModule;)V

    .line 39
    invoke-static {p0}, Lcom/reandroid/apk/ApkSplitInfoCleaner;->cleanActivities(Lcom/reandroid/apk/ApkModule;)V

    return-void
.end method

.method private static cleanSplitInfoAttributes(Lcom/reandroid/arsc/chunk/xml/ResXmlElement;)V
    .locals 1

    .line 94
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->recursiveAttributes()Ljava/util/Iterator;

    move-result-object p0

    new-instance v0, Lcom/reandroid/apk/ApkSplitInfoCleaner$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lcom/reandroid/apk/ApkSplitInfoCleaner$$ExternalSyntheticLambda0;-><init>()V

    invoke-static {p0, v0}, Lcom/reandroid/utils/collection/FilterIterator;->of(Ljava/util/Iterator;Ljava/util/function/Predicate;)Ljava/util/Iterator;

    move-result-object p0

    .line 93
    invoke-static {p0}, Lcom/reandroid/utils/collection/CollectionUtil;->toList(Ljava/util/Iterator;)Ljava/util/List;

    move-result-object p0

    .line 105
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;

    .line 106
    invoke-virtual {v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->removeSelf()Z

    goto :goto_0

    :cond_0
    return-void
.end method

.method private static cleanSplitInfoMeta(Lcom/reandroid/apk/ApkModule;)V
    .locals 2

    .line 52
    invoke-virtual {p0}, Lcom/reandroid/apk/ApkModule;->getAndroidManifest()Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;

    move-result-object v0

    .line 53
    invoke-virtual {v0}, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->getManifestElement()Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    move-result-object v0

    .line 55
    invoke-virtual {v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->recursiveElements()Ljava/util/Iterator;

    move-result-object v0

    new-instance v1, Lcom/reandroid/apk/ApkSplitInfoCleaner$$ExternalSyntheticLambda1;

    invoke-direct {v1}, Lcom/reandroid/apk/ApkSplitInfoCleaner$$ExternalSyntheticLambda1;-><init>()V

    invoke-static {v0, v1}, Lcom/reandroid/utils/collection/FilterIterator;->of(Ljava/util/Iterator;Ljava/util/function/Predicate;)Ljava/util/Iterator;

    move-result-object v0

    .line 54
    invoke-static {v0}, Lcom/reandroid/utils/collection/CollectionUtil;->toList(Ljava/util/Iterator;)Ljava/util/List;

    move-result-object v0

    .line 56
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    .line 57
    invoke-static {p0, v1}, Lcom/reandroid/apk/ApkSplitInfoCleaner;->cleanElement(Lcom/reandroid/apk/ApkModule;Lcom/reandroid/arsc/chunk/xml/ResXmlElement;)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method static isSplitElement(Lcom/reandroid/arsc/chunk/xml/ResXmlElement;)Z
    .locals 1

    if-eqz p0, :cond_1

    .line 110
    sget-object v0, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->TAG_activity:Ljava/lang/String;

    .line 112
    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->equalsName(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    sget-object v0, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->TAG_service:Ljava/lang/String;

    .line 113
    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->equalsName(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 115
    :cond_0
    invoke-static {p0}, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->getAndroidNameValue(Lcom/reandroid/arsc/chunk/xml/ResXmlElement;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/reandroid/apk/ApkSplitInfoCleaner;->isSplitElement(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_1

    const/4 p0, 0x1

    return p0

    :cond_1
    const/4 p0, 0x0

    return p0
.end method

.method private static isSplitElement(Ljava/lang/String;)Z
    .locals 2

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    .line 121
    :cond_0
    const-string v1, "com.google.android.play.core.missingsplits."

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_1

    const-string v1, "com.google.android.play.core.assetpacks."

    .line 122
    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p0

    if-nez p0, :cond_1

    return v0

    :cond_1
    const/4 p0, 0x1

    return p0
.end method

.method static isSplitMetaElement(Lcom/reandroid/arsc/chunk/xml/ResXmlElement;)Z
    .locals 1

    if-eqz p0, :cond_0

    .line 125
    sget-object v0, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->TAG_meta_data:Ljava/lang/String;

    .line 126
    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->equalsName(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 127
    invoke-static {p0}, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->getAndroidNameValue(Lcom/reandroid/arsc/chunk/xml/ResXmlElement;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/reandroid/apk/ApkSplitInfoCleaner;->isSplitMetaNamePrefix(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method private static isSplitMetaNamePrefix(Ljava/lang/String;)Z
    .locals 2

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    .line 133
    :cond_0
    const-string v1, "com.android.vending."

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_1

    const-string v1, "com.android.stamp."

    .line 134
    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_1

    const-string v1, "com.android.dynamic.apk."

    .line 135
    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p0

    if-nez p0, :cond_1

    return v0

    :cond_1
    const/4 p0, 0x1

    return p0
.end method

.method static synthetic lambda$cleanSplitInfoAttributes$0(Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;)Z
    .locals 3

    .line 95
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getNameId()I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_1

    .line 97
    sget p0, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->ID_isSplitRequired:I

    if-eq v0, p0, :cond_0

    sget p0, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->ID_isFeatureSplit:I

    if-eq v0, p0, :cond_0

    sget p0, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->ID_extractNativeLibs:I

    if-eq v0, p0, :cond_0

    return v1

    :cond_0
    return v2

    .line 101
    :cond_1
    sget-object v0, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->NAME_requiredSplitTypes:Ljava/lang/String;

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->equalsName(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_2

    sget-object v0, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->NAME_splitTypes:Ljava/lang/String;

    .line 102
    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->equalsName(Ljava/lang/String;)Z

    move-result p0

    if-nez p0, :cond_2

    return v1

    :cond_2
    return v2
.end method
