.class public Lcom/reandroid/apk/AndroidManifestBlockSplitSanitizer;
.super Ljava/lang/Object;
.source "AndroidManifestBlockSplitSanitizer.java"


# instance fields
.field private mEnabled:Z

.field private final removeAttributeList:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Lcom/reandroid/xml/XMLPath;",
            ">;"
        }
    .end annotation
.end field

.field private final removeElementList:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Lcom/reandroid/xml/XMLPath;",
            ">;"
        }
    .end annotation
.end field

.field private final splitsPath:Lcom/reandroid/xml/XMLPath;


# direct methods
.method public constructor <init>()V
    .locals 6

    .line 39
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    .line 40
    iput-boolean v0, p0, Lcom/reandroid/apk/AndroidManifestBlockSplitSanitizer;->mEnabled:Z

    .line 42
    new-array v1, v0, [Lcom/reandroid/xml/XMLPath;

    sget-object v2, Lcom/reandroid/xml/XMLPath;->ANY_ELEMENT_PATH:Ljava/lang/String;

    .line 43
    invoke-static {v2}, Lcom/reandroid/xml/XMLPath;->newElement(Ljava/lang/String;)Lcom/reandroid/xml/XMLPath;

    move-result-object v2

    sget v3, Lcom/reandroid/app/AndroidManifest;->ID_isFeatureSplit:I

    .line 44
    invoke-virtual {v2, v3}, Lcom/reandroid/xml/XMLPath;->attribute(I)Lcom/reandroid/xml/XMLPath;

    move-result-object v2

    sget v3, Lcom/reandroid/app/AndroidManifest;->ID_splitTypes:I

    .line 45
    invoke-virtual {v2, v3}, Lcom/reandroid/xml/XMLPath;->alternate(I)Lcom/reandroid/xml/XMLPath;

    move-result-object v2

    sget v3, Lcom/reandroid/app/AndroidManifest;->ID_requiredSplitTypes:I

    .line 46
    invoke-virtual {v2, v3}, Lcom/reandroid/xml/XMLPath;->alternate(I)Lcom/reandroid/xml/XMLPath;

    move-result-object v2

    sget v3, Lcom/reandroid/app/AndroidManifest;->ID_isSplitRequired:I

    .line 47
    invoke-virtual {v2, v3}, Lcom/reandroid/xml/XMLPath;->alternate(I)Lcom/reandroid/xml/XMLPath;

    move-result-object v2

    sget v3, Lcom/reandroid/app/AndroidManifest;->ID_isolatedSplits:I

    .line 48
    invoke-virtual {v2, v3}, Lcom/reandroid/xml/XMLPath;->alternate(I)Lcom/reandroid/xml/XMLPath;

    move-result-object v2

    sget-object v3, Lcom/reandroid/app/AndroidManifest;->NAME_split:Ljava/lang/String;

    .line 49
    invoke-virtual {v2, v3}, Lcom/reandroid/xml/XMLPath;->alternate(Ljava/lang/String;)Lcom/reandroid/xml/XMLPath;

    move-result-object v2

    sget-object v3, Lcom/reandroid/app/AndroidManifest;->NAME_isFeatureSplit:Ljava/lang/String;

    .line 50
    invoke-virtual {v2, v3}, Lcom/reandroid/xml/XMLPath;->alternate(Ljava/lang/String;)Lcom/reandroid/xml/XMLPath;

    move-result-object v2

    sget-object v3, Lcom/reandroid/app/AndroidManifest;->NAME_splitTypes:Ljava/lang/String;

    .line 51
    invoke-virtual {v2, v3}, Lcom/reandroid/xml/XMLPath;->alternate(Ljava/lang/String;)Lcom/reandroid/xml/XMLPath;

    move-result-object v2

    sget-object v3, Lcom/reandroid/app/AndroidManifest;->NAME_requiredSplitTypes:Ljava/lang/String;

    .line 52
    invoke-virtual {v2, v3}, Lcom/reandroid/xml/XMLPath;->alternate(Ljava/lang/String;)Lcom/reandroid/xml/XMLPath;

    move-result-object v2

    sget-object v3, Lcom/reandroid/app/AndroidManifest;->NAME_isolatedSplits:Ljava/lang/String;

    .line 53
    invoke-virtual {v2, v3}, Lcom/reandroid/xml/XMLPath;->alternate(Ljava/lang/String;)Lcom/reandroid/xml/XMLPath;

    move-result-object v2

    sget-object v3, Lcom/reandroid/app/AndroidManifest;->NAME_isSplitRequired:Ljava/lang/String;

    .line 54
    invoke-virtual {v2, v3}, Lcom/reandroid/xml/XMLPath;->alternate(Ljava/lang/String;)Lcom/reandroid/xml/XMLPath;

    move-result-object v2

    const/4 v3, 0x0

    aput-object v2, v1, v3

    .line 42
    invoke-static {v1}, Lcom/reandroid/utils/collection/CollectionUtil;->asHashSet([Ljava/lang/Object;)Ljava/util/HashSet;

    move-result-object v1

    iput-object v1, p0, Lcom/reandroid/apk/AndroidManifestBlockSplitSanitizer;->removeAttributeList:Ljava/util/Set;

    .line 57
    sget-object v1, Lcom/reandroid/app/AndroidManifest;->PATH_APPLICATION_META_DATA_NAME:Lcom/reandroid/xml/XMLPath;

    .line 59
    const-string v2, "com.android.vending.splits"

    invoke-virtual {v1, v2}, Lcom/reandroid/xml/XMLPath;->value(Ljava/lang/Object;)Lcom/reandroid/xml/XMLPath;

    move-result-object v2

    iput-object v2, p0, Lcom/reandroid/apk/AndroidManifestBlockSplitSanitizer;->splitsPath:Lcom/reandroid/xml/XMLPath;

    const/4 v2, 0x5

    .line 61
    new-array v2, v2, [Lcom/reandroid/xml/XMLPath;

    sget-object v4, Lcom/reandroid/app/AndroidManifest;->PATH_MANIFEST:Lcom/reandroid/xml/XMLPath;

    sget-object v5, Lcom/reandroid/app/AndroidManifest;->TAG_uses_split:Ljava/lang/String;

    .line 62
    invoke-virtual {v4, v5}, Lcom/reandroid/xml/XMLPath;->element(Ljava/lang/String;)Lcom/reandroid/xml/XMLPath;

    move-result-object v4

    aput-object v4, v2, v3

    const-string v3, "com.android.vending.splits.required"

    .line 63
    invoke-virtual {v1, v3}, Lcom/reandroid/xml/XMLPath;->alternateValue(Ljava/lang/Object;)Lcom/reandroid/xml/XMLPath;

    move-result-object v3

    aput-object v3, v2, v0

    const-string v0, "com.android.stamp.source"

    .line 64
    invoke-virtual {v1, v0}, Lcom/reandroid/xml/XMLPath;->alternateValue(Ljava/lang/Object;)Lcom/reandroid/xml/XMLPath;

    move-result-object v0

    const/4 v3, 0x2

    aput-object v0, v2, v3

    const-string v0, "com.android.stamp.type"

    .line 65
    invoke-virtual {v1, v0}, Lcom/reandroid/xml/XMLPath;->alternateValue(Ljava/lang/Object;)Lcom/reandroid/xml/XMLPath;

    move-result-object v0

    const/4 v3, 0x3

    aput-object v0, v2, v3

    const-string v0, "com.android.vending.derived.apk.id"

    .line 66
    invoke-virtual {v1, v0}, Lcom/reandroid/xml/XMLPath;->alternateValue(Ljava/lang/Object;)Lcom/reandroid/xml/XMLPath;

    move-result-object v0

    const/4 v1, 0x4

    aput-object v0, v2, v1

    .line 61
    invoke-static {v2}, Lcom/reandroid/utils/collection/CollectionUtil;->asHashSet([Ljava/lang/Object;)Ljava/util/HashSet;

    move-result-object v0

    iput-object v0, p0, Lcom/reandroid/apk/AndroidManifestBlockSplitSanitizer;->removeElementList:Ljava/util/Set;

    return-void
.end method

.method private deleteSplitsXml(Lcom/reandroid/apk/ApkModule;Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;)Z
    .locals 3

    .line 113
    sget-object p0, Lcom/reandroid/app/AndroidManifest;->PATH_APPLICATION_META_DATA:Lcom/reandroid/xml/XMLPath;

    const-string v0, "com.android.vending.splits"

    invoke-virtual {p2, p0, v0}, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->getNamedElement(Lcom/reandroid/xml/XMLPath;Ljava/lang/String;)Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    move-result-object p0

    const/4 p2, 0x0

    if-nez p0, :cond_0

    return p2

    .line 118
    :cond_0
    sget v0, Lcom/reandroid/app/AndroidManifest;->ID_resource:I

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->searchAttributeByResourceId(I)Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;

    move-result-object v0

    if-nez v0, :cond_1

    .line 120
    sget v0, Lcom/reandroid/app/AndroidManifest;->ID_value:I

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->searchAttributeByResourceId(I)Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;

    move-result-object v0

    :cond_1
    if-eqz v0, :cond_5

    .line 122
    invoke-virtual {v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getValueType()Lcom/reandroid/arsc/value/ValueType;

    move-result-object v1

    sget-object v2, Lcom/reandroid/arsc/value/ValueType;->REFERENCE:Lcom/reandroid/arsc/value/ValueType;

    if-ne v1, v2, :cond_5

    .line 125
    invoke-virtual {p1}, Lcom/reandroid/apk/ApkModule;->getTableBlock()Lcom/reandroid/arsc/chunk/TableBlock;

    move-result-object v1

    if-nez v1, :cond_2

    return p2

    .line 129
    :cond_2
    invoke-virtual {v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getData()I

    move-result v0

    invoke-virtual {v1, v0}, Lcom/reandroid/arsc/chunk/TableBlock;->getResource(I)Lcom/reandroid/arsc/model/ResourceEntry;

    move-result-object v0

    if-nez v0, :cond_3

    return p2

    .line 133
    :cond_3
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->removeSelf()Z

    const/4 p0, 0x1

    .line 135
    invoke-virtual {v0, p0}, Lcom/reandroid/arsc/model/ResourceEntry;->iterator(Z)Ljava/util/Iterator;

    move-result-object v0

    new-instance v1, Lcom/reandroid/apk/AndroidManifestBlockSplitSanitizer$$ExternalSyntheticLambda0;

    invoke-direct {v1}, Lcom/reandroid/apk/AndroidManifestBlockSplitSanitizer$$ExternalSyntheticLambda0;-><init>()V

    .line 134
    invoke-static {v0, v1}, Lcom/reandroid/utils/collection/ComputeIterator;->of(Ljava/util/Iterator;Ljava/util/function/Function;)Ljava/util/Iterator;

    move-result-object v0

    invoke-static {v0}, Lcom/reandroid/utils/collection/CollectionUtil;->getFirst(Ljava/util/Iterator;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    if-eqz v0, :cond_4

    .line 137
    invoke-virtual {p1, v0, p2}, Lcom/reandroid/apk/ApkModule;->removeResFile(Ljava/lang/String;Z)Z

    move-result p0

    :cond_4
    return p0

    :cond_5
    return p2
.end method

.method private removeAttributes(Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;)Z
    .locals 3

    .line 143
    iget-object p0, p0, Lcom/reandroid/apk/AndroidManifestBlockSplitSanitizer;->removeAttributeList:Ljava/util/Set;

    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    const/4 v0, 0x0

    :cond_0
    move v1, v0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/reandroid/xml/XMLPath;

    .line 144
    invoke-virtual {p1, v2}, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->removeAttributes(Lcom/reandroid/xml/XMLPath;)Z

    move-result v2

    if-nez v2, :cond_1

    if-eqz v1, :cond_0

    :cond_1
    const/4 v1, 0x1

    goto :goto_0

    :cond_2
    return v1
.end method

.method private removeElements(Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;)Z
    .locals 3

    .line 150
    iget-object p0, p0, Lcom/reandroid/apk/AndroidManifestBlockSplitSanitizer;->removeElementList:Ljava/util/Set;

    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    const/4 v0, 0x0

    :cond_0
    move v1, v0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/reandroid/xml/XMLPath;

    .line 151
    invoke-virtual {p1, v2}, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->removeElements(Lcom/reandroid/xml/XMLPath;)Z

    move-result v2

    if-nez v2, :cond_1

    if-eqz v1, :cond_0

    :cond_1
    const/4 v1, 0x1

    goto :goto_0

    :cond_2
    return v1
.end method


# virtual methods
.method public addAttribute(Lcom/reandroid/xml/XMLPath;)Lcom/reandroid/apk/AndroidManifestBlockSplitSanitizer;
    .locals 1

    .line 75
    iget-object v0, p0, Lcom/reandroid/apk/AndroidManifestBlockSplitSanitizer;->removeAttributeList:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    return-object p0
.end method

.method public addElement(Lcom/reandroid/xml/XMLPath;)Lcom/reandroid/apk/AndroidManifestBlockSplitSanitizer;
    .locals 1

    .line 79
    iget-object v0, p0, Lcom/reandroid/apk/AndroidManifestBlockSplitSanitizer;->removeAttributeList:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    return-object p0
.end method

.method public isEnabled()Z
    .locals 0

    .line 84
    iget-boolean p0, p0, Lcom/reandroid/apk/AndroidManifestBlockSplitSanitizer;->mEnabled:Z

    return p0
.end method

.method public sanitize(Lcom/reandroid/apk/ApkModule;)Z
    .locals 3

    .line 88
    invoke-virtual {p0}, Lcom/reandroid/apk/AndroidManifestBlockSplitSanitizer;->isEnabled()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 91
    :cond_0
    invoke-virtual {p1}, Lcom/reandroid/apk/ApkModule;->getAndroidManifest()Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;

    move-result-object v0

    if-nez v0, :cond_1

    return v1

    .line 95
    :cond_1
    invoke-virtual {p0, v0}, Lcom/reandroid/apk/AndroidManifestBlockSplitSanitizer;->sanitize(Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;)Z

    move-result v2

    .line 96
    invoke-direct {p0, p1, v0}, Lcom/reandroid/apk/AndroidManifestBlockSplitSanitizer;->deleteSplitsXml(Lcom/reandroid/apk/ApkModule;Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;)Z

    move-result p0

    if-nez p0, :cond_2

    if-eqz v2, :cond_3

    :cond_2
    const/4 v1, 0x1

    .line 97
    :cond_3
    invoke-virtual {v0}, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->isExtractNativeLibs()Ljava/lang/Boolean;

    move-result-object p0

    invoke-virtual {p1, p0}, Lcom/reandroid/apk/ApkModule;->setExtractNativeLibs(Ljava/lang/Boolean;)V

    return v1
.end method

.method public sanitize(Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;)Z
    .locals 2

    .line 101
    invoke-virtual {p0}, Lcom/reandroid/apk/AndroidManifestBlockSplitSanitizer;->isEnabled()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    :cond_0
    if-eqz p1, :cond_2

    .line 104
    invoke-virtual {p1}, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->getManifestElement()Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 108
    invoke-direct {p0, p1}, Lcom/reandroid/apk/AndroidManifestBlockSplitSanitizer;->removeAttributes(Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;)Z

    move-result v0

    .line 109
    invoke-direct {p0, p1}, Lcom/reandroid/apk/AndroidManifestBlockSplitSanitizer;->removeElements(Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;)Z

    move-result p0

    if-nez p0, :cond_1

    if-nez v0, :cond_1

    return v1

    :cond_1
    const/4 p0, 0x1

    return p0

    :cond_2
    return v1
.end method

.method public setEnabled(Z)V
    .locals 0

    .line 71
    iput-boolean p1, p0, Lcom/reandroid/apk/AndroidManifestBlockSplitSanitizer;->mEnabled:Z

    return-void
.end method
