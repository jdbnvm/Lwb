.class public Lcom/reandroid/arsc/model/FrameworkTable;
.super Lcom/reandroid/arsc/chunk/TableBlock;
.source "FrameworkTable.java"


# static fields
.field private static final PROP_COUNT:I = 0xa

.field private static final PROP_NAME:Ljava/lang/String; = "NAME"

.field private static final PROP_VERSION_CODE:Ljava/lang/String; = "VERSION_CODE"


# instance fields
.field private frameworkName:Ljava/lang/String;

.field private mOptimizeChecked:Z

.field private mOptimized:Z

.field private mainPackageId:I

.field private versionCode:I


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 48
    invoke-direct {p0}, Lcom/reandroid/arsc/chunk/TableBlock;-><init>()V

    return-void
.end method

.method private ensureNonNullDefaultEntry(Lcom/reandroid/arsc/model/ResourceEntry;)V
    .locals 1

    .line 132
    invoke-static {}, Lcom/reandroid/arsc/value/ResConfig;->getDefault()Lcom/reandroid/arsc/value/ResConfig;

    move-result-object p0

    .line 133
    invoke-virtual {p1, p0}, Lcom/reandroid/arsc/model/ResourceEntry;->getOrCreate(Lcom/reandroid/arsc/value/ResConfig;)Lcom/reandroid/arsc/value/Entry;

    move-result-object p0

    .line 134
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/Entry;->isNull()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 137
    invoke-virtual {p1}, Lcom/reandroid/arsc/model/ResourceEntry;->any()Lcom/reandroid/arsc/value/Entry;

    move-result-object p1

    if-nez p1, :cond_1

    :cond_0
    return-void

    .line 141
    :cond_1
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/value/Entry;->merge(Lcom/reandroid/arsc/value/Entry;)V

    const/4 p0, 0x1

    .line 142
    invoke-virtual {p1, p0}, Lcom/reandroid/arsc/value/Entry;->setNull(Z)V

    return-void
.end method

.method private ensureTypeBlockNonNullEntries()V
    .locals 2

    .line 126
    invoke-virtual {p0}, Lcom/reandroid/arsc/model/FrameworkTable;->getResources()Ljava/util/Iterator;

    move-result-object v0

    .line 127
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 128
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/reandroid/arsc/model/ResourceEntry;

    invoke-direct {p0, v1}, Lcom/reandroid/arsc/model/FrameworkTable;->ensureNonNullDefaultEntry(Lcom/reandroid/arsc/model/ResourceEntry;)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public static load(Ljava/io/File;)Lcom/reandroid/arsc/model/FrameworkTable;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 312
    new-instance v0, Lcom/reandroid/common/FileChannelInputStream;

    invoke-direct {v0, p0}, Lcom/reandroid/common/FileChannelInputStream;-><init>(Ljava/io/File;)V

    invoke-static {v0}, Lcom/reandroid/arsc/model/FrameworkTable;->load(Ljava/io/InputStream;)Lcom/reandroid/arsc/model/FrameworkTable;

    move-result-object p0

    return-object p0
.end method

.method public static load(Ljava/io/InputStream;)Lcom/reandroid/arsc/model/FrameworkTable;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 315
    new-instance v0, Lcom/reandroid/arsc/model/FrameworkTable;

    invoke-direct {v0}, Lcom/reandroid/arsc/model/FrameworkTable;-><init>()V

    .line 316
    invoke-virtual {v0, p0}, Lcom/reandroid/arsc/model/FrameworkTable;->readBytes(Ljava/io/InputStream;)V

    return-object v0
.end method

.method private loadProperty(Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return-object v0

    .line 248
    :cond_0
    const-string v1, ":"

    invoke-virtual {p1, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_1

    .line 249
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 251
    :cond_1
    invoke-direct {p0, p1}, Lcom/reandroid/arsc/model/FrameworkTable;->loadPropertyString(Ljava/lang/String;)Lcom/reandroid/arsc/item/TableString;

    move-result-object p0

    if-nez p0, :cond_2

    return-object v0

    .line 255
    :cond_2
    invoke-virtual {p0}, Lcom/reandroid/arsc/item/TableString;->get()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 256
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    invoke-virtual {p0, p1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private loadPropertyString(Ljava/lang/String;)Lcom/reandroid/arsc/item/TableString;
    .locals 4

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return-object v0

    .line 262
    :cond_0
    const-string v1, ":"

    invoke-virtual {p1, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_1

    .line 263
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 265
    :cond_1
    invoke-virtual {p0}, Lcom/reandroid/arsc/model/FrameworkTable;->getStringPool()Lcom/reandroid/arsc/pool/TableStringPool;

    move-result-object p0

    const/4 v1, 0x0

    :goto_0
    const/16 v2, 0xa

    if-ge v1, v2, :cond_3

    .line 268
    invoke-virtual {p0, v1}, Lcom/reandroid/arsc/pool/TableStringPool;->get(I)Lcom/reandroid/arsc/item/StringItem;

    move-result-object v2

    check-cast v2, Lcom/reandroid/arsc/item/TableString;

    if-eqz v2, :cond_3

    .line 272
    invoke-virtual {v2}, Lcom/reandroid/arsc/item/TableString;->get()Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_2

    .line 276
    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    .line 277
    invoke-virtual {v3, p1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_2

    return-object v2

    :cond_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_3
    return-object v0
.end method

.method private optimizeEntries()V
    .locals 2

    .line 145
    invoke-direct {p0}, Lcom/reandroid/arsc/model/FrameworkTable;->removeExtraConfigEntries()V

    .line 146
    invoke-virtual {p0}, Lcom/reandroid/arsc/model/FrameworkTable;->listPackages()Ljava/lang/Iterable;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/reandroid/arsc/chunk/PackageBlock;

    .line 147
    invoke-direct {p0, v1}, Lcom/reandroid/arsc/model/FrameworkTable;->removeEmptyBlocks(Lcom/reandroid/arsc/chunk/PackageBlock;)V

    goto :goto_0

    .line 149
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/arsc/model/FrameworkTable;->listPackages()Ljava/lang/Iterable;

    move-result-object p0

    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_1
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/arsc/chunk/PackageBlock;

    .line 150
    invoke-virtual {v0}, Lcom/reandroid/arsc/chunk/PackageBlock;->removeEmpty()V

    .line 151
    invoke-virtual {v0}, Lcom/reandroid/arsc/chunk/PackageBlock;->refresh()V

    goto :goto_1

    :cond_1
    return-void
.end method

.method private optimizeTableString()V
    .locals 1

    .line 171
    invoke-direct {p0}, Lcom/reandroid/arsc/model/FrameworkTable;->removeUnusedTableString()V

    .line 172
    invoke-virtual {p0}, Lcom/reandroid/arsc/model/FrameworkTable;->getStringPool()Lcom/reandroid/arsc/pool/TableStringPool;

    move-result-object v0

    invoke-virtual {v0}, Lcom/reandroid/arsc/pool/TableStringPool;->getStyleArray()Lcom/reandroid/arsc/list/StyleItemList;

    move-result-object v0

    invoke-virtual {v0}, Lcom/reandroid/arsc/list/StyleItemList;->clear()V

    .line 173
    invoke-direct {p0}, Lcom/reandroid/arsc/model/FrameworkTable;->shrinkTableString()V

    .line 174
    invoke-direct {p0}, Lcom/reandroid/arsc/model/FrameworkTable;->removeUnusedTableString()V

    return-void
.end method

.method private removeEmptyBlocks(Lcom/reandroid/arsc/chunk/PackageBlock;)V
    .locals 1

    .line 155
    invoke-virtual {p1}, Lcom/reandroid/arsc/chunk/PackageBlock;->getSpecTypePairArray()Lcom/reandroid/arsc/array/SpecTypePairArray;

    move-result-object p1

    .line 156
    invoke-virtual {p1}, Lcom/reandroid/arsc/array/SpecTypePairArray;->sort()V

    .line 158
    invoke-virtual {p1}, Lcom/reandroid/arsc/array/SpecTypePairArray;->clonedIterator()Ljava/util/Iterator;

    move-result-object p1

    .line 159
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 160
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/arsc/container/SpecTypePair;

    invoke-direct {p0, v0}, Lcom/reandroid/arsc/model/FrameworkTable;->removeEmptyBlocks(Lcom/reandroid/arsc/container/SpecTypePair;)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method private removeEmptyBlocks(Lcom/reandroid/arsc/container/SpecTypePair;)V
    .locals 1

    .line 164
    invoke-virtual {p1}, Lcom/reandroid/arsc/container/SpecTypePair;->getTypeBlockArray()Lcom/reandroid/arsc/array/TypeBlockArray;

    move-result-object p0

    .line 165
    invoke-virtual {p0}, Lcom/reandroid/arsc/array/TypeBlockArray;->size()I

    move-result p1

    const/4 v0, 0x2

    if-ge p1, v0, :cond_0

    return-void

    .line 168
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/arsc/array/TypeBlockArray;->removeEmptyBlocks()V

    return-void
.end method

.method private removeExtraConfigEntries()V
    .locals 2

    .line 206
    invoke-virtual {p0}, Lcom/reandroid/arsc/model/FrameworkTable;->getResources()Ljava/util/Iterator;

    move-result-object v0

    .line 207
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 208
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/reandroid/arsc/model/ResourceEntry;

    invoke-direct {p0, v1}, Lcom/reandroid/arsc/model/FrameworkTable;->removeExtraConfigEntries(Lcom/reandroid/arsc/model/ResourceEntry;)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method private removeExtraConfigEntries(Lcom/reandroid/arsc/model/ResourceEntry;)V
    .locals 2

    .line 212
    invoke-virtual {p1}, Lcom/reandroid/arsc/model/ResourceEntry;->get()Lcom/reandroid/arsc/value/Entry;

    move-result-object p0

    if-eqz p0, :cond_1

    const/4 v0, 0x1

    .line 216
    invoke-virtual {p1, v0}, Lcom/reandroid/arsc/model/ResourceEntry;->iterator(Z)Ljava/util/Iterator;

    move-result-object p1

    .line 217
    :cond_0
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 218
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/reandroid/arsc/value/Entry;

    if-eq v1, p0, :cond_0

    .line 222
    invoke-virtual {v1, v0}, Lcom/reandroid/arsc/value/Entry;->setNull(Z)V

    goto :goto_0

    :cond_1
    return-void
.end method

.method private removeUnusedTableString()V
    .locals 0

    .line 177
    invoke-virtual {p0}, Lcom/reandroid/arsc/model/FrameworkTable;->getStringPool()Lcom/reandroid/arsc/pool/TableStringPool;

    move-result-object p0

    .line 178
    invoke-virtual {p0}, Lcom/reandroid/arsc/pool/TableStringPool;->removeUnusedStrings()Z

    .line 179
    invoke-virtual {p0}, Lcom/reandroid/arsc/pool/TableStringPool;->refresh()V

    return-void
.end method

.method private shrinkTableString()V
    .locals 4

    .line 182
    invoke-virtual {p0}, Lcom/reandroid/arsc/model/FrameworkTable;->getStringPool()Lcom/reandroid/arsc/pool/TableStringPool;

    move-result-object v0

    .line 183
    invoke-virtual {v0}, Lcom/reandroid/arsc/pool/TableStringPool;->getStringsArray()Lcom/reandroid/arsc/list/StringItemList;

    move-result-object v1

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Lcom/reandroid/arsc/list/StringItemList;->ensureSize(I)V

    const/4 v1, 0x0

    .line 184
    invoke-virtual {v0, v1}, Lcom/reandroid/arsc/pool/TableStringPool;->get(I)Lcom/reandroid/arsc/item/StringItem;

    move-result-object v1

    check-cast v1, Lcom/reandroid/arsc/item/TableString;

    .line 185
    invoke-static {}, Lcom/reandroid/arsc/ARSCLib;->getRepo()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/reandroid/arsc/item/TableString;->set(Ljava/lang/String;)V

    .line 186
    invoke-virtual {v0}, Lcom/reandroid/arsc/pool/TableStringPool;->iterator()Ljava/util/Iterator;

    move-result-object v2

    .line 187
    :cond_0
    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1

    .line 188
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/reandroid/arsc/item/TableString;

    if-eq v3, v1, :cond_0

    .line 190
    invoke-direct {p0, v1, v3}, Lcom/reandroid/arsc/model/FrameworkTable;->shrinkTableString(Lcom/reandroid/arsc/item/TableString;Lcom/reandroid/arsc/item/TableString;)V

    goto :goto_0

    .line 193
    :cond_1
    invoke-virtual {v0}, Lcom/reandroid/arsc/pool/TableStringPool;->refresh()V

    return-void
.end method

.method private shrinkTableString(Lcom/reandroid/arsc/item/TableString;Lcom/reandroid/arsc/item/TableString;)V
    .locals 2

    .line 196
    invoke-virtual {p2}, Lcom/reandroid/arsc/item/TableString;->getReferences()Ljava/util/Iterator;

    move-result-object p0

    invoke-static {p0}, Lcom/reandroid/utils/collection/CollectionUtil;->toList(Ljava/util/Iterator;)Ljava/util/List;

    move-result-object p0

    .line 197
    invoke-virtual {p2}, Lcom/reandroid/arsc/item/TableString;->clearReferences()V

    .line 198
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_0
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/arsc/item/ReferenceItem;

    .line 199
    invoke-virtual {p1}, Lcom/reandroid/arsc/item/TableString;->getIndex()I

    move-result v1

    invoke-interface {v0, v1}, Lcom/reandroid/arsc/item/ReferenceItem;->set(I)V

    goto :goto_0

    .line 201
    :cond_0
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_1
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/reandroid/arsc/item/ReferenceItem;

    .line 202
    invoke-virtual {p1, p2}, Lcom/reandroid/arsc/item/TableString;->addReference(Lcom/reandroid/arsc/item/ReferenceItem;)V

    goto :goto_1

    :cond_1
    return-void
.end method

.method private writeProperty(Ljava/lang/String;Ljava/lang/String;)Lcom/reandroid/arsc/item/TableString;
    .locals 2

    .line 226
    const-string v0, ":"

    invoke-virtual {p1, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 227
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    :cond_0
    if-nez p2, :cond_1

    .line 230
    const-string p2, ""

    .line 232
    :cond_1
    invoke-virtual {p2, p1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_2

    .line 233
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 235
    :cond_2
    invoke-direct {p0, p1}, Lcom/reandroid/arsc/model/FrameworkTable;->loadPropertyString(Ljava/lang/String;)Lcom/reandroid/arsc/item/TableString;

    move-result-object p1

    if-eqz p1, :cond_3

    .line 237
    invoke-virtual {p1, p2}, Lcom/reandroid/arsc/item/TableString;->set(Ljava/lang/String;)V

    return-object p1

    .line 239
    :cond_3
    invoke-virtual {p0}, Lcom/reandroid/arsc/model/FrameworkTable;->getStringPool()Lcom/reandroid/arsc/pool/TableStringPool;

    move-result-object p0

    .line 240
    invoke-virtual {p0, p2}, Lcom/reandroid/arsc/pool/TableStringPool;->getOrCreate(Ljava/lang/String;)Lcom/reandroid/arsc/item/StringItem;

    move-result-object p0

    check-cast p0, Lcom/reandroid/arsc/item/TableString;

    return-object p0
.end method

.method private writeVersionCode(I)V
    .locals 1

    .line 298
    const-string v0, "VERSION_CODE"

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, v0, p1}, Lcom/reandroid/arsc/model/FrameworkTable;->writeProperty(Ljava/lang/String;Ljava/lang/String;)Lcom/reandroid/arsc/item/TableString;

    return-void
.end method


# virtual methods
.method public clear()V
    .locals 1

    const/4 v0, 0x0

    .line 69
    iput-object v0, p0, Lcom/reandroid/arsc/model/FrameworkTable;->frameworkName:Ljava/lang/String;

    const/4 v0, 0x0

    .line 70
    iput v0, p0, Lcom/reandroid/arsc/model/FrameworkTable;->versionCode:I

    .line 71
    iput v0, p0, Lcom/reandroid/arsc/model/FrameworkTable;->mainPackageId:I

    .line 72
    invoke-super {p0}, Lcom/reandroid/arsc/chunk/TableBlock;->clear()V

    return-void
.end method

.method public getFrameworkName()Ljava/lang/String;
    .locals 2

    .line 93
    iget-object v0, p0, Lcom/reandroid/arsc/model/FrameworkTable;->frameworkName:Ljava/lang/String;

    if-nez v0, :cond_0

    .line 94
    const-string v0, "NAME"

    invoke-direct {p0, v0}, Lcom/reandroid/arsc/model/FrameworkTable;->loadProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/reandroid/arsc/model/FrameworkTable;->frameworkName:Ljava/lang/String;

    :cond_0
    if-nez v0, :cond_1

    .line 97
    invoke-virtual {p0}, Lcom/reandroid/arsc/model/FrameworkTable;->pickOne()Lcom/reandroid/arsc/chunk/PackageBlock;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 99
    invoke-virtual {v0}, Lcom/reandroid/arsc/chunk/PackageBlock;->getName()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 100
    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_1

    .line 101
    iput-object v0, p0, Lcom/reandroid/arsc/model/FrameworkTable;->frameworkName:Ljava/lang/String;

    .line 105
    :cond_1
    iget-object p0, p0, Lcom/reandroid/arsc/model/FrameworkTable;->frameworkName:Ljava/lang/String;

    return-object p0
.end method

.method public getMainPackageId()I
    .locals 1

    .line 57
    iget v0, p0, Lcom/reandroid/arsc/model/FrameworkTable;->mainPackageId:I

    if-eqz v0, :cond_0

    return v0

    .line 60
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/arsc/model/FrameworkTable;->pickOne()Lcom/reandroid/arsc/chunk/PackageBlock;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 62
    invoke-virtual {v0}, Lcom/reandroid/arsc/chunk/PackageBlock;->getId()I

    move-result v0

    iput v0, p0, Lcom/reandroid/arsc/model/FrameworkTable;->mainPackageId:I

    .line 64
    :cond_1
    iget p0, p0, Lcom/reandroid/arsc/model/FrameworkTable;->mainPackageId:I

    return p0
.end method

.method public getVersionCode()I
    .locals 1

    .line 75
    iget v0, p0, Lcom/reandroid/arsc/model/FrameworkTable;->versionCode:I

    if-nez v0, :cond_0

    invoke-virtual {p0}, Lcom/reandroid/arsc/model/FrameworkTable;->isOptimized()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 76
    const-string v0, "VERSION_CODE"

    invoke-direct {p0, v0}, Lcom/reandroid/arsc/model/FrameworkTable;->loadProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 79
    :try_start_0
    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/reandroid/arsc/model/FrameworkTable;->versionCode:I
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    .line 84
    :catch_0
    :cond_0
    iget p0, p0, Lcom/reandroid/arsc/model/FrameworkTable;->versionCode:I

    return p0
.end method

.method public isAndroid()Z
    .locals 2

    .line 52
    const-string v0, "android"

    invoke-virtual {p0}, Lcom/reandroid/arsc/model/FrameworkTable;->getFrameworkName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 53
    invoke-virtual {p0}, Lcom/reandroid/arsc/model/FrameworkTable;->getMainPackageId()I

    move-result p0

    const/4 v0, 0x1

    if-ne p0, v0, :cond_0

    return v0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public isOptimized()Z
    .locals 2

    .line 284
    iget-boolean v0, p0, Lcom/reandroid/arsc/model/FrameworkTable;->mOptimizeChecked:Z

    if-nez v0, :cond_1

    const/4 v0, 0x1

    .line 285
    iput-boolean v0, p0, Lcom/reandroid/arsc/model/FrameworkTable;->mOptimizeChecked:Z

    .line 286
    const-string v1, "VERSION_CODE"

    invoke-direct {p0, v1}, Lcom/reandroid/arsc/model/FrameworkTable;->loadProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_1

    .line 289
    :try_start_0
    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    if-nez v1, :cond_0

    const/4 v0, 0x0

    .line 290
    :cond_0
    iput-boolean v0, p0, Lcom/reandroid/arsc/model/FrameworkTable;->mOptimized:Z
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    .line 295
    :catch_0
    :cond_1
    iget-boolean p0, p0, Lcom/reandroid/arsc/model/FrameworkTable;->mOptimized:Z

    return p0
.end method

.method public optimize(Ljava/lang/String;I)V
    .locals 1

    const/4 v0, 0x1

    .line 114
    iput-boolean v0, p0, Lcom/reandroid/arsc/model/FrameworkTable;->mOptimizeChecked:Z

    const/4 v0, 0x0

    .line 115
    iput-boolean v0, p0, Lcom/reandroid/arsc/model/FrameworkTable;->mOptimized:Z

    .line 116
    invoke-direct {p0}, Lcom/reandroid/arsc/model/FrameworkTable;->ensureTypeBlockNonNullEntries()V

    .line 117
    invoke-direct {p0}, Lcom/reandroid/arsc/model/FrameworkTable;->optimizeEntries()V

    .line 118
    invoke-direct {p0}, Lcom/reandroid/arsc/model/FrameworkTable;->optimizeTableString()V

    .line 119
    invoke-direct {p0, p2}, Lcom/reandroid/arsc/model/FrameworkTable;->writeVersionCode(I)V

    .line 120
    iput-boolean v0, p0, Lcom/reandroid/arsc/model/FrameworkTable;->mOptimizeChecked:Z

    .line 121
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/model/FrameworkTable;->setFrameworkName(Ljava/lang/String;)V

    .line 122
    invoke-virtual {p0}, Lcom/reandroid/arsc/model/FrameworkTable;->refresh()V

    return-void
.end method

.method public setFrameworkName(Ljava/lang/String;)V
    .locals 1

    .line 108
    iput-object p1, p0, Lcom/reandroid/arsc/model/FrameworkTable;->frameworkName:Ljava/lang/String;

    .line 109
    invoke-virtual {p0}, Lcom/reandroid/arsc/model/FrameworkTable;->isOptimized()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 110
    const-string v0, "NAME"

    invoke-direct {p0, v0, p1}, Lcom/reandroid/arsc/model/FrameworkTable;->writeProperty(Ljava/lang/String;Ljava/lang/String;)Lcom/reandroid/arsc/item/TableString;

    :cond_0
    return-void
.end method

.method public setVersionCode(I)V
    .locals 1

    .line 87
    iput p1, p0, Lcom/reandroid/arsc/model/FrameworkTable;->versionCode:I

    .line 88
    invoke-virtual {p0}, Lcom/reandroid/arsc/model/FrameworkTable;->isOptimized()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 89
    invoke-direct {p0, p1}, Lcom/reandroid/arsc/model/FrameworkTable;->writeVersionCode(I)V

    :cond_0
    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 302
    invoke-virtual {p0}, Lcom/reandroid/arsc/model/FrameworkTable;->getHeaderBlock()Lcom/reandroid/arsc/header/HeaderBlock;

    move-result-object v0

    .line 303
    invoke-virtual {v0}, Lcom/reandroid/arsc/header/HeaderBlock;->getChunkType()Lcom/reandroid/arsc/chunk/ChunkType;

    move-result-object v0

    sget-object v1, Lcom/reandroid/arsc/chunk/ChunkType;->TABLE:Lcom/reandroid/arsc/chunk/ChunkType;

    if-eq v0, v1, :cond_0

    .line 304
    invoke-super {p0}, Lcom/reandroid/arsc/chunk/TableBlock;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 306
    :cond_0
    iget-boolean v0, p0, Lcom/reandroid/arsc/model/FrameworkTable;->mOptimized:Z

    if-nez v0, :cond_1

    .line 307
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Unoptimized: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-super {p0}, Lcom/reandroid/arsc/chunk/TableBlock;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 309
    :cond_1
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lcom/reandroid/arsc/model/FrameworkTable;->getFrameworkName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v1, 0x2d

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Lcom/reandroid/arsc/model/FrameworkTable;->getVersionCode()I

    move-result p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
