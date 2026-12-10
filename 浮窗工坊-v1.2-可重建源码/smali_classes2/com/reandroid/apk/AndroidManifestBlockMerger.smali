.class public Lcom/reandroid/apk/AndroidManifestBlockMerger;
.super Ljava/lang/Object;
.source "AndroidManifestBlockMerger.java"


# instance fields
.field private baseManifest:Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;

.field private final excludePaths:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Lcom/reandroid/xml/XMLPath;",
            ">;"
        }
    .end annotation
.end field

.field private mEnabled:Z

.field private mSplitSanitizer:Lcom/reandroid/apk/AndroidManifestBlockSplitSanitizer;


# direct methods
.method public constructor <init>()V
    .locals 3

    .line 37
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    .line 38
    iput-boolean v0, p0, Lcom/reandroid/apk/AndroidManifestBlockMerger;->mEnabled:Z

    .line 39
    new-instance v1, Lcom/reandroid/apk/AndroidManifestBlockSplitSanitizer;

    invoke-direct {v1}, Lcom/reandroid/apk/AndroidManifestBlockSplitSanitizer;-><init>()V

    iput-object v1, p0, Lcom/reandroid/apk/AndroidManifestBlockMerger;->mSplitSanitizer:Lcom/reandroid/apk/AndroidManifestBlockSplitSanitizer;

    .line 41
    new-array v0, v0, [Lcom/reandroid/xml/XMLPath;

    sget-object v1, Lcom/reandroid/app/AndroidManifest;->PATH_MANIFEST:Lcom/reandroid/xml/XMLPath;

    sget-object v2, Lcom/reandroid/app/AndroidManifest;->TAG_uses_split:Ljava/lang/String;

    .line 42
    invoke-virtual {v1, v2}, Lcom/reandroid/xml/XMLPath;->element(Ljava/lang/String;)Lcom/reandroid/xml/XMLPath;

    move-result-object v1

    const/4 v2, 0x0

    aput-object v1, v0, v2

    .line 41
    invoke-static {v0}, Lcom/reandroid/utils/collection/CollectionUtil;->asHashSet([Ljava/lang/Object;)Ljava/util/HashSet;

    move-result-object v0

    iput-object v0, p0, Lcom/reandroid/apk/AndroidManifestBlockMerger;->excludePaths:Ljava/util/Set;

    return-void
.end method

.method private addNamedElement(Lcom/reandroid/arsc/chunk/xml/ResXmlElement;)Z
    .locals 4

    .line 134
    invoke-direct {p0, p1}, Lcom/reandroid/apk/AndroidManifestBlockMerger;->isExcluded(Lcom/reandroid/arsc/chunk/xml/ResXmlElement;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    return v1

    .line 137
    :cond_0
    invoke-static {p1}, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->getAndroidNameValue(Lcom/reandroid/arsc/chunk/xml/ResXmlElement;)Ljava/lang/String;

    move-result-object v0

    .line 138
    invoke-static {v0}, Lcom/reandroid/utils/StringsUtil;->isEmpty(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_1

    return v1

    .line 141
    :cond_1
    invoke-static {p1}, Lcom/reandroid/xml/XMLPath;->of(Lcom/reandroid/xml/base/NamedNode;)Lcom/reandroid/xml/XMLPath;

    move-result-object v2

    .line 142
    invoke-virtual {p0}, Lcom/reandroid/apk/AndroidManifestBlockMerger;->getBaseManifestBlock()Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;

    move-result-object v3

    .line 143
    invoke-virtual {v3, v2, v0}, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->getNamedElement(Lcom/reandroid/xml/XMLPath;Ljava/lang/String;)Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    move-result-object v0

    if-eqz v0, :cond_2

    return v1

    .line 146
    :cond_2
    invoke-virtual {v3, v2}, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->newChildElement(Lcom/reandroid/xml/XMLPath;)Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    move-result-object v0

    .line 147
    invoke-virtual {v0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->merge(Lcom/reandroid/arsc/chunk/xml/ResXmlNode;)V

    .line 148
    invoke-direct {p0, v0}, Lcom/reandroid/apk/AndroidManifestBlockMerger;->moveAboveApplication(Lcom/reandroid/arsc/chunk/xml/ResXmlElement;)V

    const/4 p0, 0x1

    return p0
.end method

.method private static containsNamedManifestChild(Ljava/lang/String;)Z
    .locals 1

    .line 181
    sget-object v0, Lcom/reandroid/app/AndroidManifest;->TAG_application:Ljava/lang/String;

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    sget-object v0, Lcom/reandroid/app/AndroidManifest;->TAG_queries:Ljava/lang/String;

    .line 182
    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    const/4 p0, 0x1

    return p0
.end method

.method private isExcluded(Lcom/reandroid/arsc/chunk/xml/ResXmlElement;)Z
    .locals 1

    .line 152
    iget-object p0, p0, Lcom/reandroid/apk/AndroidManifestBlockMerger;->excludePaths:Ljava/util/Set;

    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/xml/XMLPath;

    .line 153
    invoke-virtual {v0, p1}, Lcom/reandroid/xml/XMLPath;->test(Lcom/reandroid/xml/base/NamedNode;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_1
    const/4 p0, 0x0

    return p0
.end method

.method private mergeManifestElement(Lcom/reandroid/arsc/chunk/xml/ResXmlElement;)Z
    .locals 5

    .line 111
    invoke-virtual {p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->getElements()Ljava/util/Iterator;

    move-result-object p1

    const/4 v0, 0x0

    :cond_0
    move v1, v0

    .line 112
    :cond_1
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_4

    .line 113
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    .line 114
    invoke-virtual {v2}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/reandroid/apk/AndroidManifestBlockMerger;->containsNamedManifestChild(Ljava/lang/String;)Z

    move-result v3

    const/4 v4, 0x1

    if-eqz v3, :cond_2

    .line 115
    invoke-direct {p0, v2}, Lcom/reandroid/apk/AndroidManifestBlockMerger;->mergeNamedChild(Lcom/reandroid/arsc/chunk/xml/ResXmlElement;)Z

    move-result v2

    if-nez v2, :cond_3

    if-eqz v1, :cond_0

    goto :goto_1

    .line 116
    :cond_2
    sget v3, Lcom/reandroid/app/AndroidManifest;->ID_name:I

    invoke-virtual {v2, v3}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->hasAttribute(I)Z

    move-result v3

    if-eqz v3, :cond_1

    .line 117
    invoke-direct {p0, v2}, Lcom/reandroid/apk/AndroidManifestBlockMerger;->addNamedElement(Lcom/reandroid/arsc/chunk/xml/ResXmlElement;)Z

    move-result v2

    if-nez v2, :cond_3

    if-eqz v1, :cond_0

    :cond_3
    :goto_1
    move v1, v4

    goto :goto_0

    :cond_4
    return v1
.end method

.method private mergeNamedChild(Lcom/reandroid/arsc/chunk/xml/ResXmlElement;)Z
    .locals 4

    .line 124
    invoke-virtual {p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->getElements()Ljava/util/Iterator;

    move-result-object p1

    const/4 v0, 0x0

    :cond_0
    move v1, v0

    .line 125
    :cond_1
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3

    .line 126
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    .line 127
    sget v3, Lcom/reandroid/app/AndroidManifest;->ID_name:I

    invoke-virtual {v2, v3}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->hasAttribute(I)Z

    move-result v3

    if-eqz v3, :cond_1

    .line 128
    invoke-direct {p0, v2}, Lcom/reandroid/apk/AndroidManifestBlockMerger;->addNamedElement(Lcom/reandroid/arsc/chunk/xml/ResXmlElement;)Z

    move-result v2

    if-nez v2, :cond_2

    if-eqz v1, :cond_0

    :cond_2
    const/4 v1, 0x1

    goto :goto_0

    :cond_3
    return v1
.end method

.method private moveAboveApplication(Lcom/reandroid/arsc/chunk/xml/ResXmlElement;)V
    .locals 3

    .line 160
    invoke-virtual {p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->getDepth()I

    move-result p0

    const/4 v0, 0x2

    if-ne p0, v0, :cond_0

    .line 163
    invoke-virtual {p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->getParentElement()Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    move-result-object p0

    .line 164
    sget-object v0, Lcom/reandroid/app/AndroidManifest;->TAG_manifest:Ljava/lang/String;

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 167
    sget-object v0, Lcom/reandroid/app/AndroidManifest;->TAG_application:Ljava/lang/String;

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->getElement(Ljava/lang/String;)Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 168
    invoke-virtual {v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->getIndex()I

    move-result v1

    invoke-virtual {p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->getIndex()I

    move-result v2

    if-gt v1, v2, :cond_0

    .line 171
    invoke-virtual {v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->getIndex()I

    move-result v0

    invoke-virtual {p0, p1, v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->moveTo(Lcom/reandroid/arsc/chunk/xml/ResXmlNode;I)V

    :cond_0
    return-void
.end method

.method private requireBaseManifestInitialized()Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;
    .locals 1

    .line 174
    invoke-virtual {p0}, Lcom/reandroid/apk/AndroidManifestBlockMerger;->getBaseManifestBlock()Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;

    move-result-object p0

    if-eqz p0, :cond_0

    return-object p0

    .line 176
    :cond_0
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string v0, "Base manifest not initialized"

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method


# virtual methods
.method public exclude(Lcom/reandroid/xml/XMLPath;)Lcom/reandroid/apk/AndroidManifestBlockMerger;
    .locals 1

    .line 59
    iget-object v0, p0, Lcom/reandroid/apk/AndroidManifestBlockMerger;->excludePaths:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    return-object p0
.end method

.method public getBaseManifestBlock()Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;
    .locals 0

    .line 75
    iget-object p0, p0, Lcom/reandroid/apk/AndroidManifestBlockMerger;->baseManifest:Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;

    return-object p0
.end method

.method public getSplitSanitizer()Lcom/reandroid/apk/AndroidManifestBlockSplitSanitizer;
    .locals 0

    .line 78
    iget-object p0, p0, Lcom/reandroid/apk/AndroidManifestBlockMerger;->mSplitSanitizer:Lcom/reandroid/apk/AndroidManifestBlockSplitSanitizer;

    return-object p0
.end method

.method public initializeBase(Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;)Lcom/reandroid/apk/AndroidManifestBlockMerger;
    .locals 1

    .line 47
    iget-object v0, p0, Lcom/reandroid/apk/AndroidManifestBlockMerger;->baseManifest:Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;

    if-eqz v0, :cond_0

    if-eq v0, p1, :cond_0

    .line 48
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "Base manifest already initialized"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 50
    :cond_0
    iput-object p1, p0, Lcom/reandroid/apk/AndroidManifestBlockMerger;->baseManifest:Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;

    return-object p0
.end method

.method public isEnabled()Z
    .locals 0

    .line 72
    iget-boolean p0, p0, Lcom/reandroid/apk/AndroidManifestBlockMerger;->mEnabled:Z

    return p0
.end method

.method public merge(Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;)Z
    .locals 2

    .line 82
    invoke-virtual {p0}, Lcom/reandroid/apk/AndroidManifestBlockMerger;->isEnabled()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_3

    if-eqz p1, :cond_3

    invoke-virtual {p1}, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->getManifestElement()Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    move-result-object v0

    if-eqz v0, :cond_3

    .line 85
    invoke-direct {p0}, Lcom/reandroid/apk/AndroidManifestBlockMerger;->requireBaseManifestInitialized()Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;

    move-result-object v0

    if-ne p1, v0, :cond_0

    return v1

    .line 89
    :cond_0
    invoke-virtual {p1}, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->getManifestElement()Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/reandroid/apk/AndroidManifestBlockMerger;->mergeManifestElement(Lcom/reandroid/arsc/chunk/xml/ResXmlElement;)Z

    move-result p0

    .line 90
    invoke-virtual {v0}, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->isExtractNativeLibs()Ljava/lang/Boolean;

    move-result-object v1

    if-nez v1, :cond_1

    .line 91
    invoke-virtual {p1}, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->isExtractNativeLibs()Ljava/lang/Boolean;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 93
    invoke-virtual {v0, p1}, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->setExtractNativeLibs(Ljava/lang/Boolean;)V

    const/4 p0, 0x1

    :cond_1
    if-eqz p0, :cond_2

    .line 98
    invoke-virtual {v0}, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->refresh()V

    :cond_2
    return p0

    :cond_3
    return v1
.end method

.method public reset()Lcom/reandroid/apk/AndroidManifestBlockMerger;
    .locals 1

    const/4 v0, 0x0

    .line 67
    iput-object v0, p0, Lcom/reandroid/apk/AndroidManifestBlockMerger;->baseManifest:Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;

    return-object p0
.end method

.method public sanitize(Lcom/reandroid/apk/ApkModule;)Z
    .locals 0

    .line 103
    invoke-virtual {p0}, Lcom/reandroid/apk/AndroidManifestBlockMerger;->getSplitSanitizer()Lcom/reandroid/apk/AndroidManifestBlockSplitSanitizer;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 105
    invoke-virtual {p0, p1}, Lcom/reandroid/apk/AndroidManifestBlockSplitSanitizer;->sanitize(Lcom/reandroid/apk/ApkModule;)Z

    move-result p0

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public setEnabled(Z)Lcom/reandroid/apk/AndroidManifestBlockMerger;
    .locals 0

    .line 55
    iput-boolean p1, p0, Lcom/reandroid/apk/AndroidManifestBlockMerger;->mEnabled:Z

    return-object p0
.end method

.method public setSplitSanitizer(Lcom/reandroid/apk/AndroidManifestBlockSplitSanitizer;)Lcom/reandroid/apk/AndroidManifestBlockMerger;
    .locals 0

    .line 63
    iput-object p1, p0, Lcom/reandroid/apk/AndroidManifestBlockMerger;->mSplitSanitizer:Lcom/reandroid/apk/AndroidManifestBlockSplitSanitizer;

    return-object p0
.end method
