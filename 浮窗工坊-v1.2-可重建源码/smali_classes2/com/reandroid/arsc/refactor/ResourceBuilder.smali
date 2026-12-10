.class public Lcom/reandroid/arsc/refactor/ResourceBuilder;
.super Ljava/lang/Object;
.source "ResourceBuilder.java"


# instance fields
.field private mMergeOption:Lcom/reandroid/arsc/refactor/ResourceMergeOption;

.field private mRebuilt:Z

.field private final resourceIdMap:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private resultModule:Lcom/reandroid/apk/ApkModule;

.field private final sourceTable:Lcom/reandroid/arsc/chunk/TableBlock;


# direct methods
.method public constructor <init>(Lcom/reandroid/arsc/chunk/TableBlock;)V
    .locals 1

    .line 54
    new-instance v0, Lcom/reandroid/arsc/refactor/ResourceMergeOption;

    invoke-direct {v0}, Lcom/reandroid/arsc/refactor/ResourceMergeOption;-><init>()V

    invoke-direct {p0, v0, p1}, Lcom/reandroid/arsc/refactor/ResourceBuilder;-><init>(Lcom/reandroid/arsc/refactor/ResourceMergeOption;Lcom/reandroid/arsc/chunk/TableBlock;)V

    return-void
.end method

.method public constructor <init>(Lcom/reandroid/arsc/refactor/ResourceMergeOption;Lcom/reandroid/arsc/chunk/TableBlock;)V
    .locals 0

    .line 48
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 49
    iput-object p1, p0, Lcom/reandroid/arsc/refactor/ResourceBuilder;->mMergeOption:Lcom/reandroid/arsc/refactor/ResourceMergeOption;

    .line 50
    iput-object p2, p0, Lcom/reandroid/arsc/refactor/ResourceBuilder;->sourceTable:Lcom/reandroid/arsc/chunk/TableBlock;

    .line 51
    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    iput-object p1, p0, Lcom/reandroid/arsc/refactor/ResourceBuilder;->resourceIdMap:Ljava/util/Map;

    return-void
.end method

.method private addIdMap(II)V
    .locals 1

    if-eq p1, p2, :cond_0

    if-eqz p1, :cond_0

    if-eqz p2, :cond_0

    const/4 v0, -0x1

    if-eq p1, v0, :cond_0

    if-eq p2, v0, :cond_0

    .line 99
    iget-object p0, p0, Lcom/reandroid/arsc/refactor/ResourceBuilder;->resourceIdMap:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-interface {p0, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_0
    return-void
.end method

.method private initializeEntries(Lcom/reandroid/arsc/chunk/PackageBlock;Lcom/reandroid/arsc/chunk/PackageBlock;)V
    .locals 2

    .line 246
    invoke-virtual {p2}, Lcom/reandroid/arsc/chunk/PackageBlock;->getTypeStringPool()Lcom/reandroid/arsc/pool/TypeStringPool;

    move-result-object v0

    .line 247
    invoke-virtual {v0}, Lcom/reandroid/arsc/pool/TypeStringPool;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/reandroid/arsc/item/TypeString;

    .line 248
    invoke-virtual {v1}, Lcom/reandroid/arsc/item/TypeString;->get()Ljava/lang/String;

    move-result-object v1

    .line 249
    invoke-direct {p0, v1, p1, p2}, Lcom/reandroid/arsc/refactor/ResourceBuilder;->initializeEntries(Ljava/lang/String;Lcom/reandroid/arsc/chunk/PackageBlock;Lcom/reandroid/arsc/chunk/PackageBlock;)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method private initializeEntries(Ljava/lang/String;Lcom/reandroid/arsc/chunk/PackageBlock;Lcom/reandroid/arsc/chunk/PackageBlock;)V
    .locals 3

    .line 253
    invoke-virtual {p0}, Lcom/reandroid/arsc/refactor/ResourceBuilder;->getMergeOption()Lcom/reandroid/arsc/refactor/ResourceMergeOption;

    move-result-object v0

    invoke-virtual {v0}, Lcom/reandroid/arsc/refactor/ResourceMergeOption;->getKeepEntries()Ljava/util/function/Predicate;

    move-result-object v0

    .line 254
    new-instance v1, Lcom/reandroid/utils/collection/ArrayCollection;

    invoke-direct {v1}, Lcom/reandroid/utils/collection/ArrayCollection;-><init>()V

    .line 256
    invoke-virtual {p2, p1}, Lcom/reandroid/arsc/chunk/PackageBlock;->getResources(Ljava/lang/String;)Ljava/util/Iterator;

    move-result-object p2

    new-instance v2, Lcom/reandroid/arsc/refactor/ResourceBuilder$$ExternalSyntheticLambda0;

    invoke-direct {v2, v0}, Lcom/reandroid/arsc/refactor/ResourceBuilder$$ExternalSyntheticLambda0;-><init>(Ljava/util/function/Predicate;)V

    .line 255
    invoke-static {p2, v2}, Lcom/reandroid/utils/collection/FilterIterator;->of(Ljava/util/Iterator;Ljava/util/function/Predicate;)Ljava/util/Iterator;

    move-result-object p2

    .line 259
    invoke-virtual {v1, p2}, Lcom/reandroid/utils/collection/ArrayCollection;->addAll(Ljava/util/Iterator;)V

    .line 261
    new-instance p2, Lcom/reandroid/arsc/refactor/ResourceBuilder$$ExternalSyntheticLambda1;

    invoke-direct {p2, p0}, Lcom/reandroid/arsc/refactor/ResourceBuilder$$ExternalSyntheticLambda1;-><init>(Lcom/reandroid/arsc/refactor/ResourceBuilder;)V

    invoke-virtual {v1, p2}, Lcom/reandroid/utils/collection/ArrayCollection;->sort(Ljava/util/Comparator;)V

    .line 263
    invoke-static {}, Lcom/reandroid/arsc/value/ResConfig;->getDefault()Lcom/reandroid/arsc/value/ResConfig;

    move-result-object p0

    invoke-virtual {p3, p0, p1}, Lcom/reandroid/arsc/chunk/PackageBlock;->getOrCreateTypeBlock(Lcom/reandroid/arsc/value/ResConfig;Ljava/lang/String;)Lcom/reandroid/arsc/chunk/TypeBlock;

    move-result-object p0

    .line 264
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/TypeBlock;->getEntryArray()Lcom/reandroid/arsc/list/EntryItemList;

    move-result-object p0

    .line 265
    invoke-virtual {v1}, Lcom/reandroid/utils/collection/ArrayCollection;->size()I

    move-result p1

    .line 266
    invoke-virtual {v1}, Lcom/reandroid/utils/collection/ArrayCollection;->size()I

    move-result p2

    invoke-virtual {p0, p2}, Lcom/reandroid/arsc/list/EntryItemList;->setSize(I)V

    const/4 p2, 0x0

    :goto_0
    if-ge p2, p1, :cond_0

    .line 269
    invoke-virtual {v1, p2}, Lcom/reandroid/utils/collection/ArrayCollection;->get(I)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lcom/reandroid/arsc/model/ResourceEntry;

    .line 270
    invoke-virtual {p0, p2}, Lcom/reandroid/arsc/list/EntryItemList;->get(I)Lcom/reandroid/arsc/base/Block;

    move-result-object v0

    check-cast v0, Lcom/reandroid/arsc/value/Entry;

    .line 271
    invoke-virtual {p3}, Lcom/reandroid/arsc/model/ResourceEntry;->getName()Ljava/lang/String;

    move-result-object p3

    const/4 v2, 0x1

    invoke-virtual {v0, p3, v2}, Lcom/reandroid/arsc/value/Entry;->setName(Ljava/lang/String;Z)Lcom/reandroid/arsc/item/SpecString;

    add-int/lit8 p2, p2, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method private initializePackage(Lcom/reandroid/arsc/chunk/PackageBlock;Lcom/reandroid/arsc/chunk/PackageBlock;)V
    .locals 0

    .line 222
    invoke-direct {p0, p1, p2}, Lcom/reandroid/arsc/refactor/ResourceBuilder;->initializeTypeString(Lcom/reandroid/arsc/chunk/PackageBlock;Lcom/reandroid/arsc/chunk/PackageBlock;)V

    .line 223
    invoke-direct {p0, p1, p2}, Lcom/reandroid/arsc/refactor/ResourceBuilder;->initializeSpecString(Lcom/reandroid/arsc/chunk/PackageBlock;Lcom/reandroid/arsc/chunk/PackageBlock;)V

    .line 224
    invoke-direct {p0, p1, p2}, Lcom/reandroid/arsc/refactor/ResourceBuilder;->initializeEntries(Lcom/reandroid/arsc/chunk/PackageBlock;Lcom/reandroid/arsc/chunk/PackageBlock;)V

    return-void
.end method

.method private initializePackages()V
    .locals 6

    .line 212
    invoke-virtual {p0}, Lcom/reandroid/arsc/refactor/ResourceBuilder;->getSourceTable()Lcom/reandroid/arsc/chunk/TableBlock;

    move-result-object v0

    .line 213
    invoke-virtual {p0}, Lcom/reandroid/arsc/refactor/ResourceBuilder;->getResultTable()Lcom/reandroid/arsc/chunk/TableBlock;

    move-result-object v1

    .line 214
    invoke-virtual {v0}, Lcom/reandroid/arsc/chunk/TableBlock;->size()I

    move-result v2

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v2, :cond_0

    .line 216
    invoke-virtual {v0, v3}, Lcom/reandroid/arsc/chunk/TableBlock;->get(I)Lcom/reandroid/arsc/chunk/PackageBlock;

    move-result-object v4

    .line 217
    invoke-virtual {v1, v3}, Lcom/reandroid/arsc/chunk/TableBlock;->get(I)Lcom/reandroid/arsc/chunk/PackageBlock;

    move-result-object v5

    .line 218
    invoke-direct {p0, v4, v5}, Lcom/reandroid/arsc/refactor/ResourceBuilder;->initializePackage(Lcom/reandroid/arsc/chunk/PackageBlock;Lcom/reandroid/arsc/chunk/PackageBlock;)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method private initializeSpecString(Lcom/reandroid/arsc/chunk/PackageBlock;Lcom/reandroid/arsc/chunk/PackageBlock;)V
    .locals 0

    .line 243
    invoke-virtual {p2}, Lcom/reandroid/arsc/chunk/PackageBlock;->getSpecStringPool()Lcom/reandroid/arsc/pool/SpecStringPool;

    move-result-object p0

    invoke-virtual {p1}, Lcom/reandroid/arsc/chunk/PackageBlock;->getSpecStringPool()Lcom/reandroid/arsc/pool/SpecStringPool;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/pool/SpecStringPool;->merge(Lcom/reandroid/arsc/pool/StringPool;)V

    return-void
.end method

.method private initializeTable()V
    .locals 5

    .line 198
    invoke-virtual {p0}, Lcom/reandroid/arsc/refactor/ResourceBuilder;->getSourceTable()Lcom/reandroid/arsc/chunk/TableBlock;

    move-result-object v0

    .line 199
    invoke-virtual {v0}, Lcom/reandroid/arsc/chunk/TableBlock;->refresh()V

    .line 200
    invoke-virtual {p0}, Lcom/reandroid/arsc/refactor/ResourceBuilder;->getResultTable()Lcom/reandroid/arsc/chunk/TableBlock;

    move-result-object v1

    .line 202
    invoke-virtual {v0}, Lcom/reandroid/arsc/chunk/TableBlock;->frameworks()Ljava/util/Iterator;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/reandroid/arsc/chunk/TableBlock;->addFrameworks(Ljava/util/Iterator;)V

    .line 204
    invoke-virtual {v0}, Lcom/reandroid/arsc/chunk/TableBlock;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/reandroid/arsc/chunk/PackageBlock;

    .line 205
    invoke-virtual {v3}, Lcom/reandroid/arsc/chunk/PackageBlock;->getId()I

    move-result v4

    invoke-virtual {v3}, Lcom/reandroid/arsc/chunk/PackageBlock;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v4, v3}, Lcom/reandroid/arsc/chunk/TableBlock;->newPackage(ILjava/lang/String;)Lcom/reandroid/arsc/chunk/PackageBlock;

    goto :goto_0

    .line 208
    :cond_0
    invoke-virtual {v1}, Lcom/reandroid/arsc/chunk/TableBlock;->getStringPool()Lcom/reandroid/arsc/pool/TableStringPool;

    move-result-object v1

    invoke-virtual {v0}, Lcom/reandroid/arsc/chunk/TableBlock;->getStringPool()Lcom/reandroid/arsc/pool/TableStringPool;

    move-result-object v0

    invoke-virtual {v1, v0}, Lcom/reandroid/arsc/pool/TableStringPool;->merge(Lcom/reandroid/arsc/pool/StringPool;)V

    .line 209
    invoke-direct {p0}, Lcom/reandroid/arsc/refactor/ResourceBuilder;->initializePackages()V

    return-void
.end method

.method private initializeTypeString(Lcom/reandroid/arsc/chunk/PackageBlock;Lcom/reandroid/arsc/chunk/PackageBlock;)V
    .locals 4

    .line 227
    invoke-virtual {p0}, Lcom/reandroid/arsc/refactor/ResourceBuilder;->getMergeOption()Lcom/reandroid/arsc/refactor/ResourceMergeOption;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/arsc/refactor/ResourceMergeOption;->getKeepEntries()Ljava/util/function/Predicate;

    move-result-object p0

    .line 228
    invoke-virtual {p1}, Lcom/reandroid/arsc/chunk/PackageBlock;->getTypeStringPool()Lcom/reandroid/arsc/pool/TypeStringPool;

    move-result-object v0

    .line 229
    new-instance v1, Ljava/util/HashSet;

    invoke-virtual {v0}, Lcom/reandroid/arsc/pool/TypeStringPool;->size()I

    move-result v2

    invoke-direct {v1, v2}, Ljava/util/HashSet;-><init>(I)V

    .line 230
    invoke-virtual {v0}, Lcom/reandroid/arsc/pool/TypeStringPool;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/reandroid/arsc/item/TypeString;

    .line 231
    invoke-virtual {v2}, Lcom/reandroid/arsc/item/TypeString;->get()Ljava/lang/String;

    move-result-object v2

    .line 232
    invoke-virtual {p1, v2}, Lcom/reandroid/arsc/chunk/PackageBlock;->getResources(Ljava/lang/String;)Ljava/util/Iterator;

    move-result-object v3

    invoke-static {v3, p0}, Lcom/reandroid/utils/collection/FilterIterator;->of(Ljava/util/Iterator;Ljava/util/function/Predicate;)Ljava/util/Iterator;

    move-result-object v3

    .line 234
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_0

    .line 235
    invoke-interface {v1, v2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 238
    :cond_1
    new-instance p0, Lcom/reandroid/utils/collection/ArrayCollection;

    invoke-direct {p0, v1}, Lcom/reandroid/utils/collection/ArrayCollection;-><init>(Ljava/util/Collection;)V

    .line 239
    invoke-static {}, Lcom/reandroid/utils/CompareUtil;->getComparableComparator()Ljava/util/Comparator;

    move-result-object p1

    invoke-interface {p0, p1}, Ljava/util/List;->sort(Ljava/util/Comparator;)V

    .line 240
    invoke-virtual {p2}, Lcom/reandroid/arsc/chunk/PackageBlock;->getTypeStringPool()Lcom/reandroid/arsc/pool/TypeStringPool;

    move-result-object p1

    invoke-virtual {p1, p0}, Lcom/reandroid/arsc/pool/TypeStringPool;->addStrings(Ljava/util/Collection;)V

    return-void
.end method

.method static synthetic lambda$initializeEntries$0(Ljava/util/function/Predicate;Lcom/reandroid/arsc/model/ResourceEntry;)Z
    .locals 1

    .line 257
    invoke-virtual {p1}, Lcom/reandroid/arsc/model/ResourceEntry;->isDefined()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 258
    invoke-interface {p0, p1}, Ljava/util/function/Predicate;->test(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method private mergePackage(Lcom/reandroid/arsc/chunk/PackageBlock;Lcom/reandroid/arsc/chunk/PackageBlock;)V
    .locals 3

    .line 184
    invoke-virtual {p0}, Lcom/reandroid/arsc/refactor/ResourceBuilder;->getMergeOption()Lcom/reandroid/arsc/refactor/ResourceMergeOption;

    move-result-object v0

    .line 185
    invoke-virtual {v0}, Lcom/reandroid/arsc/refactor/ResourceMergeOption;->getKeepEntries()Ljava/util/function/Predicate;

    move-result-object v1

    .line 186
    invoke-virtual {p1}, Lcom/reandroid/arsc/chunk/PackageBlock;->getResources()Ljava/util/Iterator;

    move-result-object p1

    invoke-static {p1, v1}, Lcom/reandroid/utils/collection/FilterIterator;->of(Ljava/util/Iterator;Ljava/util/function/Predicate;)Ljava/util/Iterator;

    move-result-object p1

    .line 187
    :cond_0
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 188
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/reandroid/arsc/model/ResourceEntry;

    .line 189
    invoke-virtual {v1}, Lcom/reandroid/arsc/model/ResourceEntry;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_0

    .line 193
    invoke-virtual {p2, v0, v1}, Lcom/reandroid/arsc/chunk/PackageBlock;->mergeWithName(Lcom/reandroid/arsc/refactor/ResourceMergeOption;Lcom/reandroid/arsc/model/ResourceEntry;)Lcom/reandroid/arsc/model/ResourceEntry;

    move-result-object v2

    .line 194
    invoke-virtual {v1}, Lcom/reandroid/arsc/model/ResourceEntry;->getResourceId()I

    move-result v1

    invoke-virtual {v2}, Lcom/reandroid/arsc/model/ResourceEntry;->getResourceId()I

    move-result v2

    invoke-direct {p0, v1, v2}, Lcom/reandroid/arsc/refactor/ResourceBuilder;->addIdMap(II)V

    goto :goto_0

    :cond_1
    return-void
.end method

.method private mergePackages()V
    .locals 6

    .line 174
    iget-object v0, p0, Lcom/reandroid/arsc/refactor/ResourceBuilder;->sourceTable:Lcom/reandroid/arsc/chunk/TableBlock;

    .line 175
    invoke-virtual {p0}, Lcom/reandroid/arsc/refactor/ResourceBuilder;->getResultTable()Lcom/reandroid/arsc/chunk/TableBlock;

    move-result-object v1

    .line 176
    invoke-virtual {v0}, Lcom/reandroid/arsc/chunk/TableBlock;->size()I

    move-result v2

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v2, :cond_0

    .line 178
    invoke-virtual {v0, v3}, Lcom/reandroid/arsc/chunk/TableBlock;->get(I)Lcom/reandroid/arsc/chunk/PackageBlock;

    move-result-object v4

    .line 179
    invoke-virtual {v1, v3}, Lcom/reandroid/arsc/chunk/TableBlock;->get(I)Lcom/reandroid/arsc/chunk/PackageBlock;

    move-result-object v5

    .line 180
    invoke-direct {p0, v4, v5}, Lcom/reandroid/arsc/refactor/ResourceBuilder;->mergePackage(Lcom/reandroid/arsc/chunk/PackageBlock;Lcom/reandroid/arsc/chunk/PackageBlock;)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method private transferResFiles(Lcom/reandroid/apk/ApkModule;)V
    .locals 5

    .line 134
    invoke-virtual {p0}, Lcom/reandroid/arsc/refactor/ResourceBuilder;->getResultModule()Lcom/reandroid/apk/ApkModule;

    move-result-object p0

    .line 135
    invoke-virtual {p0}, Lcom/reandroid/apk/ApkModule;->listResFiles()Ljava/util/List;

    move-result-object v0

    .line 136
    new-instance v1, Ljava/util/HashSet;

    invoke-direct {v1}, Ljava/util/HashSet;-><init>()V

    .line 137
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/reandroid/apk/ResFile;

    .line 138
    invoke-virtual {v2}, Lcom/reandroid/apk/ResFile;->getInputSource()Lcom/reandroid/archive/InputSource;

    move-result-object v2

    .line 139
    invoke-virtual {v2}, Lcom/reandroid/archive/InputSource;->getAlias()Ljava/lang/String;

    move-result-object v3

    .line 140
    invoke-interface {v1, v3}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_0

    .line 141
    invoke-virtual {p1, v2}, Lcom/reandroid/apk/ApkModule;->add(Lcom/reandroid/archive/InputSource;)V

    .line 142
    invoke-interface {v1, v3}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 145
    :cond_1
    invoke-virtual {p0}, Lcom/reandroid/apk/ApkModule;->getZipEntryMap()Lcom/reandroid/archive/ZipEntryMap;

    move-result-object p0

    .line 146
    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_1
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 147
    invoke-virtual {p0, v0}, Lcom/reandroid/archive/ZipEntryMap;->remove(Ljava/lang/String;)Lcom/reandroid/archive/InputSource;

    goto :goto_1

    :cond_2
    return-void
.end method

.method private transferTableBlock(Lcom/reandroid/apk/ApkModule;)V
    .locals 1

    .line 125
    invoke-virtual {p0}, Lcom/reandroid/arsc/refactor/ResourceBuilder;->getResultModule()Lcom/reandroid/apk/ApkModule;

    move-result-object p0

    .line 126
    invoke-virtual {p0}, Lcom/reandroid/apk/ApkModule;->getTableBlock()Lcom/reandroid/arsc/chunk/TableBlock;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    .line 130
    :cond_0
    invoke-virtual {p1, v0}, Lcom/reandroid/apk/ApkModule;->setTableBlock(Lcom/reandroid/arsc/chunk/TableBlock;)V

    const/4 p1, 0x0

    .line 131
    invoke-virtual {p0, p1}, Lcom/reandroid/apk/ApkModule;->setTableBlock(Lcom/reandroid/arsc/chunk/TableBlock;)V

    return-void
.end method


# virtual methods
.method public applyIdChanges(Ljava/util/Iterator;)I
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/arsc/item/IntegerReference;",
            ">;)I"
        }
    .end annotation

    .line 79
    invoke-virtual {p0}, Lcom/reandroid/arsc/refactor/ResourceBuilder;->getResourceIdMap()Ljava/util/Map;

    move-result-object p0

    const/4 v0, 0x0

    .line 80
    :cond_0
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 81
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/reandroid/arsc/item/IntegerReference;

    .line 82
    invoke-interface {v1}, Lcom/reandroid/arsc/item/IntegerReference;->get()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {p0, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    if-eqz v2, :cond_0

    .line 84
    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    invoke-interface {v1, v2}, Lcom/reandroid/arsc/item/IntegerReference;->set(I)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    return v0
.end method

.method compareEntryNames(Lcom/reandroid/arsc/model/ResourceEntry;Lcom/reandroid/arsc/model/ResourceEntry;)I
    .locals 3

    .line 275
    invoke-virtual {p1}, Lcom/reandroid/arsc/model/ResourceEntry;->getName()Ljava/lang/String;

    move-result-object p0

    .line 276
    invoke-virtual {p2}, Lcom/reandroid/arsc/model/ResourceEntry;->getName()Ljava/lang/String;

    move-result-object p1

    const/4 p2, 0x0

    const/4 v0, 0x1

    if-nez p0, :cond_1

    if-eqz p1, :cond_0

    return v0

    :cond_0
    return p2

    :cond_1
    if-nez p1, :cond_2

    const/4 p0, -0x1

    return p0

    .line 286
    :cond_2
    const-string v1, "$"

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_3

    .line 287
    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    .line 289
    :cond_3
    invoke-virtual {p1, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_4

    .line 290
    invoke-virtual {p1, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    .line 292
    :cond_4
    invoke-virtual {p0, p1}, Ljava/lang/String;->compareTo(Ljava/lang/String;)I

    move-result p0

    .line 293
    invoke-static {p0, p2}, Lcom/reandroid/utils/CompareUtil;->compare(II)I

    move-result p0

    return p0
.end method

.method public getMergeOption()Lcom/reandroid/arsc/refactor/ResourceMergeOption;
    .locals 1

    .line 112
    iget-object v0, p0, Lcom/reandroid/arsc/refactor/ResourceBuilder;->mMergeOption:Lcom/reandroid/arsc/refactor/ResourceMergeOption;

    if-nez v0, :cond_0

    .line 114
    new-instance v0, Lcom/reandroid/arsc/refactor/ResourceMergeOption;

    invoke-direct {v0}, Lcom/reandroid/arsc/refactor/ResourceMergeOption;-><init>()V

    .line 115
    iput-object v0, p0, Lcom/reandroid/arsc/refactor/ResourceBuilder;->mMergeOption:Lcom/reandroid/arsc/refactor/ResourceMergeOption;

    :cond_0
    return-object v0
.end method

.method public getResourceIdMap()Ljava/util/Map;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 91
    iget-object p0, p0, Lcom/reandroid/arsc/refactor/ResourceBuilder;->resourceIdMap:Ljava/util/Map;

    return-object p0
.end method

.method public getResultModule()Lcom/reandroid/apk/ApkModule;
    .locals 0

    .line 105
    iget-object p0, p0, Lcom/reandroid/arsc/refactor/ResourceBuilder;->resultModule:Lcom/reandroid/apk/ApkModule;

    return-object p0
.end method

.method public getResultTable()Lcom/reandroid/arsc/chunk/TableBlock;
    .locals 0

    .line 102
    invoke-virtual {p0}, Lcom/reandroid/arsc/refactor/ResourceBuilder;->getResultModule()Lcom/reandroid/apk/ApkModule;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/apk/ApkModule;->getTableBlock()Lcom/reandroid/arsc/chunk/TableBlock;

    move-result-object p0

    return-object p0
.end method

.method public getSourceTable()Lcom/reandroid/arsc/chunk/TableBlock;
    .locals 0

    .line 108
    iget-object p0, p0, Lcom/reandroid/arsc/refactor/ResourceBuilder;->sourceTable:Lcom/reandroid/arsc/chunk/TableBlock;

    return-object p0
.end method

.method public rebuild()V
    .locals 2

    .line 65
    iget-boolean v0, p0, Lcom/reandroid/arsc/refactor/ResourceBuilder;->mRebuilt:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x1

    .line 68
    iput-boolean v0, p0, Lcom/reandroid/arsc/refactor/ResourceBuilder;->mRebuilt:Z

    .line 69
    new-instance v0, Lcom/reandroid/apk/ApkModule;

    invoke-direct {v0}, Lcom/reandroid/apk/ApkModule;-><init>()V

    iput-object v0, p0, Lcom/reandroid/arsc/refactor/ResourceBuilder;->resultModule:Lcom/reandroid/apk/ApkModule;

    .line 70
    new-instance v0, Lcom/reandroid/arsc/chunk/TableBlock;

    invoke-direct {v0}, Lcom/reandroid/arsc/chunk/TableBlock;-><init>()V

    .line 71
    iget-object v1, p0, Lcom/reandroid/arsc/refactor/ResourceBuilder;->resultModule:Lcom/reandroid/apk/ApkModule;

    invoke-virtual {v1, v0}, Lcom/reandroid/apk/ApkModule;->setTableBlock(Lcom/reandroid/arsc/chunk/TableBlock;)V

    .line 72
    invoke-direct {p0}, Lcom/reandroid/arsc/refactor/ResourceBuilder;->initializeTable()V

    .line 73
    invoke-direct {p0}, Lcom/reandroid/arsc/refactor/ResourceBuilder;->mergePackages()V

    .line 74
    invoke-virtual {v0}, Lcom/reandroid/arsc/chunk/TableBlock;->refreshFull()Ljava/lang/String;

    return-void
.end method

.method public rebuildManifest(Lcom/reandroid/apk/ApkModule;)V
    .locals 4

    .line 151
    invoke-virtual {p1}, Lcom/reandroid/apk/ApkModule;->getAndroidManifest()Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 155
    invoke-virtual {p0}, Lcom/reandroid/arsc/refactor/ResourceBuilder;->getResultTable()Lcom/reandroid/arsc/chunk/TableBlock;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 159
    invoke-virtual {v0}, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->getPackageBlock()Lcom/reandroid/arsc/chunk/PackageBlock;

    move-result-object v2

    .line 160
    invoke-virtual {v2}, Lcom/reandroid/arsc/chunk/PackageBlock;->getTableBlock()Lcom/reandroid/arsc/chunk/TableBlock;

    move-result-object v3

    if-ne v3, v1, :cond_1

    :cond_0
    return-void

    .line 164
    :cond_1
    new-instance v3, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;

    invoke-direct {v3}, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;-><init>()V

    .line 165
    invoke-virtual {v2}, Lcom/reandroid/arsc/chunk/PackageBlock;->getId()I

    move-result v2

    invoke-virtual {v1, v2}, Lcom/reandroid/arsc/chunk/TableBlock;->pickOne(I)Lcom/reandroid/arsc/chunk/PackageBlock;

    move-result-object v1

    invoke-virtual {v3, v1}, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->setPackageBlock(Lcom/reandroid/arsc/chunk/PackageBlock;)V

    .line 167
    invoke-virtual {p0}, Lcom/reandroid/arsc/refactor/ResourceBuilder;->getMergeOption()Lcom/reandroid/arsc/refactor/ResourceMergeOption;

    move-result-object p0

    invoke-virtual {v3, p0, v0}, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->mergeWithName(Lcom/reandroid/arsc/refactor/ResourceMergeOption;Lcom/reandroid/arsc/chunk/xml/ResXmlNode;)V

    .line 169
    invoke-virtual {p1, v3}, Lcom/reandroid/apk/ApkModule;->setManifest(Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;)V

    .line 170
    invoke-virtual {p1}, Lcom/reandroid/apk/ApkModule;->keepManifestChanges()V

    return-void
.end method

.method public rebuildTo(Lcom/reandroid/apk/ApkModule;)V
    .locals 0

    .line 58
    invoke-virtual {p0}, Lcom/reandroid/arsc/refactor/ResourceBuilder;->rebuild()V

    .line 59
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/refactor/ResourceBuilder;->rebuildManifest(Lcom/reandroid/apk/ApkModule;)V

    .line 60
    invoke-direct {p0, p1}, Lcom/reandroid/arsc/refactor/ResourceBuilder;->transferResFiles(Lcom/reandroid/apk/ApkModule;)V

    .line 61
    invoke-direct {p0, p1}, Lcom/reandroid/arsc/refactor/ResourceBuilder;->transferTableBlock(Lcom/reandroid/apk/ApkModule;)V

    return-void
.end method

.method public setMergeOption(Lcom/reandroid/arsc/refactor/ResourceMergeOption;)V
    .locals 0

    .line 121
    iput-object p1, p0, Lcom/reandroid/arsc/refactor/ResourceBuilder;->mMergeOption:Lcom/reandroid/arsc/refactor/ResourceMergeOption;

    return-void
.end method
