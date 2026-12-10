.class public Lcom/reandroid/arsc/model/ResourceEntry;
.super Ljava/lang/Object;
.source "ResourceEntry.java"

# interfaces
.implements Ljava/lang/Iterable;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/lang/Iterable<",
        "Lcom/reandroid/arsc/value/Entry;",
        ">;"
    }
.end annotation


# instance fields
.field private final packageBlock:Lcom/reandroid/arsc/chunk/PackageBlock;

.field private final resourceId:I


# direct methods
.method public constructor <init>(Lcom/reandroid/arsc/chunk/PackageBlock;I)V
    .locals 0

    .line 44
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 45
    iput p2, p0, Lcom/reandroid/arsc/model/ResourceEntry;->resourceId:I

    .line 46
    iput-object p1, p0, Lcom/reandroid/arsc/model/ResourceEntry;->packageBlock:Lcom/reandroid/arsc/chunk/PackageBlock;

    return-void
.end method

.method private findMatching(Lcom/reandroid/arsc/value/ResConfig;Z)Lcom/reandroid/arsc/value/Entry;
    .locals 5

    .line 218
    invoke-virtual {p0}, Lcom/reandroid/arsc/model/ResourceEntry;->iterator()Ljava/util/Iterator;

    move-result-object p0

    const/4 v0, 0x0

    move-object v1, v0

    :cond_0
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/reandroid/arsc/value/Entry;

    .line 219
    invoke-virtual {v2}, Lcom/reandroid/arsc/value/Entry;->getResConfig()Lcom/reandroid/arsc/value/ResConfig;

    move-result-object v3

    .line 220
    invoke-virtual {p1, v3}, Lcom/reandroid/arsc/value/ResConfig;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1

    return-object v2

    :cond_1
    if-nez v0, :cond_0

    .line 224
    invoke-virtual {v3, p1}, Lcom/reandroid/arsc/value/ResConfig;->isEqualOrMoreSpecificThan(Lcom/reandroid/arsc/value/ResConfig;)Z

    move-result v4

    if-eqz v4, :cond_2

    move-object v0, v2

    goto :goto_0

    :cond_2
    if-eqz p2, :cond_0

    if-nez v1, :cond_0

    .line 226
    invoke-virtual {v3}, Lcom/reandroid/arsc/value/ResConfig;->isDefault()Z

    move-result v3

    if-eqz v3, :cond_0

    move-object v1, v2

    goto :goto_0

    :cond_3
    if-nez v0, :cond_4

    return-object v1

    :cond_4
    return-object v0
.end method

.method private getResourceEntry(I)Lcom/reandroid/arsc/model/ResourceEntry;
    .locals 1

    .line 149
    invoke-virtual {p0}, Lcom/reandroid/arsc/model/ResourceEntry;->getPackageBlock()Lcom/reandroid/arsc/chunk/PackageBlock;

    move-result-object p0

    .line 150
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/PackageBlock;->getTableBlock()Lcom/reandroid/arsc/chunk/TableBlock;

    move-result-object v0

    if-nez v0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 154
    :cond_0
    invoke-virtual {v0, p0, p1}, Lcom/reandroid/arsc/chunk/TableBlock;->getResource(Lcom/reandroid/arsc/chunk/PackageBlock;I)Lcom/reandroid/arsc/model/ResourceEntry;

    move-result-object p0

    return-object p0
.end method

.method private resolveReference(Ljava/util/Set;)Lcom/reandroid/arsc/model/ResourceEntry;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "Ljava/lang/Integer;",
            ">;)",
            "Lcom/reandroid/arsc/model/ResourceEntry;"
        }
    .end annotation

    .line 122
    invoke-virtual {p0}, Lcom/reandroid/arsc/model/ResourceEntry;->get()Lcom/reandroid/arsc/value/Entry;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 126
    invoke-virtual {v0}, Lcom/reandroid/arsc/value/Entry;->getResValue()Lcom/reandroid/arsc/value/ResValue;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 130
    invoke-virtual {v0}, Lcom/reandroid/arsc/value/ResValue;->getValueType()Lcom/reandroid/arsc/value/ValueType;

    move-result-object v1

    if-eqz v1, :cond_2

    .line 131
    invoke-virtual {v1}, Lcom/reandroid/arsc/value/ValueType;->isReference()Z

    move-result v1

    if-eqz v1, :cond_2

    .line 134
    invoke-virtual {v0}, Lcom/reandroid/arsc/value/ResValue;->getData()I

    move-result v0

    if-eqz v0, :cond_1

    .line 135
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {p1, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    .line 138
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {p1, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 139
    invoke-direct {p0, v0}, Lcom/reandroid/arsc/model/ResourceEntry;->getResourceEntry(I)Lcom/reandroid/arsc/model/ResourceEntry;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 141
    invoke-direct {p0, p1}, Lcom/reandroid/arsc/model/ResourceEntry;->resolveReference(Ljava/util/Set;)Lcom/reandroid/arsc/model/ResourceEntry;

    move-result-object p1

    if-eqz p1, :cond_0

    return-object p1

    :cond_0
    return-object p0

    :cond_1
    const/4 p0, 0x0

    :cond_2
    return-object p0
.end method


# virtual methods
.method public any()Lcom/reandroid/arsc/value/Entry;
    .locals 1

    const/4 v0, 0x1

    .line 249
    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/model/ResourceEntry;->iterator(Z)Ljava/util/Iterator;

    move-result-object p0

    .line 250
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 251
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/reandroid/arsc/value/Entry;

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public buildReference()Ljava/lang/String;
    .locals 2

    .line 357
    invoke-virtual {p0}, Lcom/reandroid/arsc/model/ResourceEntry;->getPackageBlock()Lcom/reandroid/arsc/chunk/PackageBlock;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lcom/reandroid/arsc/model/ResourceEntry;->buildReference(Lcom/reandroid/arsc/chunk/PackageBlock;Lcom/reandroid/arsc/value/ValueType;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public buildReference(Lcom/reandroid/arsc/chunk/PackageBlock;)Ljava/lang/String;
    .locals 1

    const/4 v0, 0x0

    .line 360
    invoke-virtual {p0, p1, v0}, Lcom/reandroid/arsc/model/ResourceEntry;->buildReference(Lcom/reandroid/arsc/chunk/PackageBlock;Lcom/reandroid/arsc/value/ValueType;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public buildReference(Lcom/reandroid/arsc/chunk/PackageBlock;Lcom/reandroid/arsc/value/ValueType;)Ljava/lang/String;
    .locals 2

    .line 363
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    if-eqz p2, :cond_1

    .line 365
    sget-object v1, Lcom/reandroid/arsc/value/ValueType;->REFERENCE:Lcom/reandroid/arsc/value/ValueType;

    if-ne p2, v1, :cond_0

    const/16 p2, 0x40

    .line 366
    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_0

    :cond_0
    const/16 p2, 0x3f

    .line 368
    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 371
    :cond_1
    :goto_0
    invoke-virtual {p0}, Lcom/reandroid/arsc/model/ResourceEntry;->getPackageBlock()Lcom/reandroid/arsc/chunk/PackageBlock;

    move-result-object p2

    if-eq p1, p2, :cond_2

    .line 372
    invoke-virtual {p2}, Lcom/reandroid/arsc/chunk/PackageBlock;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_2

    .line 373
    invoke-virtual {p0}, Lcom/reandroid/arsc/model/ResourceEntry;->getPackageName()Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_2

    .line 375
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 p1, 0x3a

    .line 376
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 379
    :cond_2
    invoke-virtual {p0}, Lcom/reandroid/arsc/model/ResourceEntry;->getType()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 p1, 0x2f

    .line 380
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 381
    invoke-virtual {p0}, Lcom/reandroid/arsc/model/ResourceEntry;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 382
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public decodeAttributeData(I)Ljava/lang/String;
    .locals 1

    .line 385
    invoke-virtual {p0}, Lcom/reandroid/arsc/model/ResourceEntry;->get()Lcom/reandroid/arsc/value/Entry;

    move-result-object p0

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return-object v0

    .line 389
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/Entry;->getResValueMapArray()Lcom/reandroid/arsc/array/ResValueMapArray;

    move-result-object p0

    invoke-static {p0}, Lcom/reandroid/arsc/value/attribute/AttributeBag;->create(Lcom/reandroid/arsc/array/ResValueMapArray;)Lcom/reandroid/arsc/value/attribute/AttributeBag;

    move-result-object p0

    if-eqz p0, :cond_1

    .line 391
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/value/attribute/AttributeBag;->decodeAttributeValue(I)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_1
    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 3

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    .line 419
    :cond_0
    instance-of v1, p1, Lcom/reandroid/arsc/model/ResourceEntry;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    .line 422
    :cond_1
    check-cast p1, Lcom/reandroid/arsc/model/ResourceEntry;

    .line 423
    invoke-virtual {p0}, Lcom/reandroid/arsc/model/ResourceEntry;->getResourceId()I

    move-result p0

    invoke-virtual {p1}, Lcom/reandroid/arsc/model/ResourceEntry;->getResourceId()I

    move-result p1

    if-ne p0, p1, :cond_2

    return v0

    :cond_2
    return v2
.end method

.method public forLocale(Ljava/util/Locale;)Lcom/reandroid/arsc/value/Entry;
    .locals 2

    if-nez p1, :cond_0

    .line 185
    invoke-static {}, Lcom/reandroid/arsc/value/ResConfig;->getDefault()Lcom/reandroid/arsc/value/ResConfig;

    move-result-object p1

    goto :goto_0

    .line 187
    :cond_0
    new-instance v0, Lcom/reandroid/arsc/value/ResConfig;

    invoke-direct {v0}, Lcom/reandroid/arsc/value/ResConfig;-><init>()V

    .line 188
    invoke-virtual {p1}, Ljava/util/Locale;->getLanguage()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/reandroid/arsc/value/ResConfig;->setLanguage(Ljava/lang/String;)V

    .line 189
    invoke-virtual {p1}, Ljava/util/Locale;->getCountry()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/reandroid/arsc/value/ResConfig;->setRegion(Ljava/lang/String;)V

    move-object p1, v0

    .line 191
    :goto_0
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/model/ResourceEntry;->getMatchingOrAny(Lcom/reandroid/arsc/value/ResConfig;)Lcom/reandroid/arsc/value/Entry;

    move-result-object p0

    return-object p0
.end method

.method public get()Lcom/reandroid/arsc/value/Entry;
    .locals 3

    .line 238
    invoke-virtual {p0}, Lcom/reandroid/arsc/model/ResourceEntry;->iterator()Ljava/util/Iterator;

    move-result-object p0

    const/4 v0, 0x0

    :cond_0
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/reandroid/arsc/value/Entry;

    .line 239
    invoke-virtual {v1}, Lcom/reandroid/arsc/value/Entry;->isDefault()Z

    move-result v2

    if-eqz v2, :cond_1

    return-object v1

    :cond_1
    if-nez v0, :cond_0

    move-object v0, v1

    goto :goto_0

    :cond_2
    return-object v0
.end method

.method public get(Lcom/reandroid/arsc/value/ResConfig;)Lcom/reandroid/arsc/value/Entry;
    .locals 3

    .line 175
    invoke-virtual {p0}, Lcom/reandroid/arsc/model/ResourceEntry;->getResourceId()I

    move-result v0

    .line 176
    invoke-virtual {p0}, Lcom/reandroid/arsc/model/ResourceEntry;->getPackageBlock()Lcom/reandroid/arsc/chunk/PackageBlock;

    move-result-object p0

    shr-int/lit8 v1, v0, 0x10

    and-int/lit16 v1, v1, 0xff

    const v2, 0xffff

    and-int/2addr v0, v2

    invoke-virtual {p0, p1, v1, v0}, Lcom/reandroid/arsc/chunk/PackageBlock;->getEntry(Lcom/reandroid/arsc/value/ResConfig;II)Lcom/reandroid/arsc/value/Entry;

    move-result-object p0

    return-object p0
.end method

.method public get(Ljava/lang/String;)Lcom/reandroid/arsc/value/Entry;
    .locals 0

    .line 172
    invoke-static {p1}, Lcom/reandroid/arsc/value/ResConfig;->parse(Ljava/lang/String;)Lcom/reandroid/arsc/value/ResConfig;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/model/ResourceEntry;->get(Lcom/reandroid/arsc/value/ResConfig;)Lcom/reandroid/arsc/value/Entry;

    move-result-object p0

    return-object p0
.end method

.method public getConfigs()Ljava/util/Iterator;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/arsc/value/ResConfig;",
            ">;"
        }
    .end annotation

    .line 344
    new-instance v0, Lcom/reandroid/utils/collection/ComputeIterator;

    const/4 v1, 0x0

    invoke-virtual {p0, v1}, Lcom/reandroid/arsc/model/ResourceEntry;->iterator(Z)Ljava/util/Iterator;

    move-result-object p0

    new-instance v1, Lcom/reandroid/arsc/model/ResourceEntry$$ExternalSyntheticLambda0;

    invoke-direct {v1}, Lcom/reandroid/arsc/model/ResourceEntry$$ExternalSyntheticLambda0;-><init>()V

    invoke-direct {v0, p0, v1}, Lcom/reandroid/utils/collection/ComputeIterator;-><init>(Ljava/util/Iterator;Ljava/util/function/Function;)V

    return-object v0
.end method

.method public getConfigsCount()I
    .locals 1

    const/4 v0, 0x1

    .line 180
    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/model/ResourceEntry;->iterator(Z)Ljava/util/Iterator;

    move-result-object p0

    invoke-static {p0}, Lcom/reandroid/utils/collection/CollectionUtil;->count(Ljava/util/Iterator;)I

    move-result p0

    return p0
.end method

.method public getEqualsOrMoreSpecific(Lcom/reandroid/arsc/value/ResConfig;)Lcom/reandroid/arsc/value/Entry;
    .locals 1

    const/4 v0, 0x0

    .line 194
    invoke-direct {p0, p1, v0}, Lcom/reandroid/arsc/model/ResourceEntry;->findMatching(Lcom/reandroid/arsc/value/ResConfig;Z)Lcom/reandroid/arsc/value/Entry;

    move-result-object p0

    return-object p0
.end method

.method public getHexId()Ljava/lang/String;
    .locals 0

    .line 347
    invoke-virtual {p0}, Lcom/reandroid/arsc/model/ResourceEntry;->getResourceId()I

    move-result p0

    invoke-static {p0}, Lcom/reandroid/utils/HexUtil;->toHex8(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getLast()Lcom/reandroid/arsc/model/ResourceEntry;
    .locals 1

    .line 104
    invoke-virtual {p0}, Lcom/reandroid/arsc/model/ResourceEntry;->getPackageBlock()Lcom/reandroid/arsc/chunk/PackageBlock;

    move-result-object v0

    .line 105
    invoke-virtual {p0}, Lcom/reandroid/arsc/model/ResourceEntry;->getResourceId()I

    move-result p0

    shr-int/lit8 p0, p0, 0x10

    and-int/lit16 p0, p0, 0xff

    invoke-virtual {v0, p0}, Lcom/reandroid/arsc/chunk/PackageBlock;->getSpecTypePair(I)Lcom/reandroid/arsc/container/SpecTypePair;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 107
    invoke-virtual {p0}, Lcom/reandroid/arsc/container/SpecTypePair;->getHighestEntryId()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/container/SpecTypePair;->getResource(I)Lcom/reandroid/arsc/model/ResourceEntry;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public getMatchingOrAny(Lcom/reandroid/arsc/value/ResConfig;)Lcom/reandroid/arsc/value/Entry;
    .locals 3

    .line 197
    invoke-virtual {p1}, Lcom/reandroid/arsc/value/ResConfig;->getRegion()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x1

    if-nez v0, :cond_0

    move v0, v1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 198
    :goto_0
    invoke-direct {p0, p1, v0}, Lcom/reandroid/arsc/model/ResourceEntry;->findMatching(Lcom/reandroid/arsc/value/ResConfig;Z)Lcom/reandroid/arsc/value/Entry;

    move-result-object v2

    if-nez v0, :cond_1

    if-nez v2, :cond_1

    .line 203
    new-instance v0, Lcom/reandroid/arsc/value/ResConfig;

    invoke-direct {v0}, Lcom/reandroid/arsc/value/ResConfig;-><init>()V

    .line 204
    invoke-virtual {v0, p1}, Lcom/reandroid/arsc/value/ResConfig;->copyFrom(Lcom/reandroid/arsc/value/ResConfig;)V

    const/4 p1, 0x0

    .line 205
    move-object v2, p1

    check-cast v2, Ljava/lang/String;

    invoke-virtual {v0, p1}, Lcom/reandroid/arsc/value/ResConfig;->setRegion(Ljava/lang/String;)V

    .line 206
    invoke-virtual {v0, p1}, Lcom/reandroid/arsc/value/ResConfig;->setLocaleScript(Ljava/lang/String;)V

    .line 207
    invoke-virtual {v0, p1}, Lcom/reandroid/arsc/value/ResConfig;->setLocaleVariant(Ljava/lang/String;)V

    .line 208
    invoke-direct {p0, v0, v1}, Lcom/reandroid/arsc/model/ResourceEntry;->findMatching(Lcom/reandroid/arsc/value/ResConfig;Z)Lcom/reandroid/arsc/value/Entry;

    move-result-object v2

    :cond_1
    if-nez v2, :cond_2

    .line 211
    invoke-virtual {p0}, Lcom/reandroid/arsc/model/ResourceEntry;->any()Lcom/reandroid/arsc/value/Entry;

    move-result-object p0

    return-object p0

    :cond_2
    return-object v2
.end method

.method public getName()Ljava/lang/String;
    .locals 1

    const/4 v0, 0x0

    .line 322
    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/model/ResourceEntry;->iterator(Z)Ljava/util/Iterator;

    move-result-object p0

    .line 323
    :cond_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 324
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/arsc/value/Entry;

    .line 325
    invoke-virtual {v0}, Lcom/reandroid/arsc/value/Entry;->getName()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    return-object v0

    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method public getOrCreate(Lcom/reandroid/arsc/value/ResConfig;)Lcom/reandroid/arsc/value/Entry;
    .locals 3

    .line 161
    invoke-virtual {p0}, Lcom/reandroid/arsc/model/ResourceEntry;->getResourceId()I

    move-result v0

    shr-int/lit8 v1, v0, 0x10

    and-int/lit16 v1, v1, 0xff

    int-to-byte v1, v1

    const v2, 0xffff

    and-int/2addr v0, v2

    int-to-short v0, v0

    .line 164
    invoke-virtual {p0}, Lcom/reandroid/arsc/model/ResourceEntry;->getPackageBlock()Lcom/reandroid/arsc/chunk/PackageBlock;

    move-result-object v2

    invoke-virtual {v2, v1, v0, p1}, Lcom/reandroid/arsc/chunk/PackageBlock;->getOrCreateEntry(BSLcom/reandroid/arsc/value/ResConfig;)Lcom/reandroid/arsc/value/Entry;

    move-result-object p1

    .line 165
    invoke-virtual {p0}, Lcom/reandroid/arsc/model/ResourceEntry;->getName()Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 166
    invoke-virtual {p1}, Lcom/reandroid/arsc/value/Entry;->getName()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    .line 167
    invoke-virtual {p1, p0, v0}, Lcom/reandroid/arsc/value/Entry;->setName(Ljava/lang/String;Z)Lcom/reandroid/arsc/item/SpecString;

    :cond_0
    return-object p1
.end method

.method public getOrCreate(Ljava/lang/String;)Lcom/reandroid/arsc/value/Entry;
    .locals 0

    .line 158
    invoke-static {p1}, Lcom/reandroid/arsc/value/ResConfig;->parse(Ljava/lang/String;)Lcom/reandroid/arsc/value/ResConfig;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/model/ResourceEntry;->getOrCreate(Lcom/reandroid/arsc/value/ResConfig;)Lcom/reandroid/arsc/value/Entry;

    move-result-object p0

    return-object p0
.end method

.method public getPackageBlock()Lcom/reandroid/arsc/chunk/PackageBlock;
    .locals 0

    .line 265
    iget-object p0, p0, Lcom/reandroid/arsc/model/ResourceEntry;->packageBlock:Lcom/reandroid/arsc/chunk/PackageBlock;

    return-object p0
.end method

.method public getPackageName()Ljava/lang/String;
    .locals 0

    .line 295
    invoke-virtual {p0}, Lcom/reandroid/arsc/model/ResourceEntry;->getPackageBlock()Lcom/reandroid/arsc/chunk/PackageBlock;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/PackageBlock;->getName()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getResourceId()I
    .locals 0

    .line 292
    iget p0, p0, Lcom/reandroid/arsc/model/ResourceEntry;->resourceId:I

    return p0
.end method

.method public getStringValues()Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 50
    invoke-virtual {p0}, Lcom/reandroid/arsc/model/ResourceEntry;->iterator()Ljava/util/Iterator;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/model/ResourceEntry;->getStringValues(Ljava/util/Iterator;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method getStringValues(Lcom/reandroid/arsc/value/Entry;)Ljava/util/Iterator;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/arsc/value/Entry;",
            ")",
            "Ljava/util/Iterator<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 60
    invoke-virtual {p1}, Lcom/reandroid/arsc/value/Entry;->getResValue()Lcom/reandroid/arsc/value/ResValue;

    move-result-object p1

    if-nez p1, :cond_0

    .line 62
    invoke-static {}, Lcom/reandroid/utils/collection/EmptyIterator;->of()Lcom/reandroid/utils/collection/EmptyIterator;

    move-result-object p0

    return-object p0

    .line 64
    :cond_0
    invoke-virtual {p1}, Lcom/reandroid/arsc/value/ResValue;->getValueType()Lcom/reandroid/arsc/value/ValueType;

    move-result-object v0

    .line 65
    sget-object v1, Lcom/reandroid/arsc/value/ValueType;->STRING:Lcom/reandroid/arsc/value/ValueType;

    if-ne v0, v1, :cond_1

    .line 66
    invoke-virtual {p1}, Lcom/reandroid/arsc/value/ResValue;->getValueAsString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/reandroid/utils/collection/SingleIterator;->of(Ljava/lang/Object;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0

    .line 68
    :cond_1
    invoke-virtual {v0}, Lcom/reandroid/arsc/value/ValueType;->isReference()Z

    move-result v0

    if-nez v0, :cond_2

    .line 69
    invoke-static {}, Lcom/reandroid/utils/collection/EmptyIterator;->of()Lcom/reandroid/utils/collection/EmptyIterator;

    move-result-object p0

    return-object p0

    .line 71
    :cond_2
    invoke-virtual {p0}, Lcom/reandroid/arsc/model/ResourceEntry;->getPackageBlock()Lcom/reandroid/arsc/chunk/PackageBlock;

    move-result-object v0

    invoke-virtual {v0}, Lcom/reandroid/arsc/chunk/PackageBlock;->getTableBlock()Lcom/reandroid/arsc/chunk/TableBlock;

    move-result-object v0

    if-nez v0, :cond_3

    .line 73
    invoke-static {}, Lcom/reandroid/utils/collection/EmptyIterator;->of()Lcom/reandroid/utils/collection/EmptyIterator;

    move-result-object p0

    return-object p0

    .line 75
    :cond_3
    invoke-virtual {p1}, Lcom/reandroid/arsc/value/ResValue;->getData()I

    move-result p1

    invoke-virtual {v0, p1}, Lcom/reandroid/arsc/chunk/TableBlock;->resolveReference(I)Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/model/ResourceEntry;->getStringValues(Ljava/util/Iterator;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method getStringValues(Ljava/util/Iterator;)Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/arsc/value/Entry;",
            ">;)",
            "Ljava/util/Iterator<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 53
    new-instance v0, Lcom/reandroid/arsc/model/ResourceEntry$1;

    invoke-direct {v0, p0, p1}, Lcom/reandroid/arsc/model/ResourceEntry$1;-><init>(Lcom/reandroid/arsc/model/ResourceEntry;Ljava/util/Iterator;)V

    return-object v0
.end method

.method public getType()Ljava/lang/String;
    .locals 1

    .line 298
    invoke-virtual {p0}, Lcom/reandroid/arsc/model/ResourceEntry;->getPackageBlock()Lcom/reandroid/arsc/chunk/PackageBlock;

    move-result-object v0

    invoke-virtual {p0}, Lcom/reandroid/arsc/model/ResourceEntry;->getResourceId()I

    move-result p0

    shr-int/lit8 p0, p0, 0x10

    and-int/lit16 p0, p0, 0xff

    invoke-virtual {v0, p0}, Lcom/reandroid/arsc/chunk/PackageBlock;->typeNameOf(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public hashCode()I
    .locals 0

    .line 412
    invoke-virtual {p0}, Lcom/reandroid/arsc/model/ResourceEntry;->getResourceId()I

    move-result p0

    return p0
.end method

.method public isContext(Lcom/reandroid/arsc/base/Block;)Z
    .locals 2

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return v0

    .line 271
    :cond_0
    instance-of v1, p1, Lcom/reandroid/arsc/chunk/TableBlock;

    if-eqz v1, :cond_2

    .line 272
    invoke-virtual {p0}, Lcom/reandroid/arsc/model/ResourceEntry;->getPackageBlock()Lcom/reandroid/arsc/chunk/PackageBlock;

    move-result-object p0

    if-eqz p0, :cond_1

    .line 273
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/PackageBlock;->getTableBlock()Lcom/reandroid/arsc/chunk/TableBlock;

    move-result-object p0

    if-ne p1, p0, :cond_1

    const/4 p0, 0x1

    return p0

    :cond_1
    return v0

    .line 275
    :cond_2
    instance-of v0, p1, Lcom/reandroid/arsc/chunk/PackageBlock;

    if-eqz v0, :cond_3

    .line 276
    check-cast p1, Lcom/reandroid/arsc/chunk/PackageBlock;

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/model/ResourceEntry;->isContext(Lcom/reandroid/arsc/chunk/PackageBlock;)Z

    move-result p0

    return p0

    .line 278
    :cond_3
    const-class v0, Lcom/reandroid/arsc/chunk/PackageBlock;

    invoke-virtual {p1, v0}, Lcom/reandroid/arsc/base/Block;->getParentInstance(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/reandroid/arsc/chunk/PackageBlock;

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/model/ResourceEntry;->isContext(Lcom/reandroid/arsc/chunk/PackageBlock;)Z

    move-result p0

    return p0
.end method

.method public isContext(Lcom/reandroid/arsc/chunk/PackageBlock;)Z
    .locals 1

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return v0

    .line 284
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/arsc/model/ResourceEntry;->getPackageBlock()Lcom/reandroid/arsc/chunk/PackageBlock;

    move-result-object p0

    if-nez p0, :cond_1

    return v0

    :cond_1
    if-eq p0, p1, :cond_2

    .line 289
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/PackageBlock;->getTableBlock()Lcom/reandroid/arsc/chunk/TableBlock;

    move-result-object p0

    invoke-virtual {p1}, Lcom/reandroid/arsc/chunk/PackageBlock;->getTableBlock()Lcom/reandroid/arsc/chunk/TableBlock;

    move-result-object p1

    if-eq p0, p1, :cond_2

    return v0

    :cond_2
    const/4 p0, 0x1

    return p0
.end method

.method public isDeclared()Z
    .locals 0

    .line 262
    invoke-virtual {p0}, Lcom/reandroid/arsc/model/ResourceEntry;->getName()Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public isDefined()Z
    .locals 1

    const/4 v0, 0x1

    .line 259
    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/model/ResourceEntry;->iterator(Z)Ljava/util/Iterator;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p0

    return p0
.end method

.method public isEmpty()Z
    .locals 1

    const/4 v0, 0x1

    .line 256
    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/model/ResourceEntry;->iterator(Z)Ljava/util/Iterator;

    move-result-object p0

    invoke-static {p0}, Lcom/reandroid/utils/collection/CollectionUtil;->isEmpty(Ljava/util/Iterator;)Z

    move-result p0

    return p0
.end method

.method public iterator()Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/arsc/value/Entry;",
            ">;"
        }
    .end annotation

    const/4 v0, 0x1

    .line 335
    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/model/ResourceEntry;->iterator(Z)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public iterator(Ljava/util/function/Predicate;)Ljava/util/Iterator;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/function/Predicate<",
            "-",
            "Lcom/reandroid/arsc/value/Entry;",
            ">;)",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/arsc/value/Entry;",
            ">;"
        }
    .end annotation

    .line 341
    new-instance v0, Lcom/reandroid/utils/collection/FilterIterator;

    invoke-virtual {p0}, Lcom/reandroid/arsc/model/ResourceEntry;->getPackageBlock()Lcom/reandroid/arsc/chunk/PackageBlock;

    move-result-object v1

    invoke-virtual {p0}, Lcom/reandroid/arsc/model/ResourceEntry;->getResourceId()I

    move-result p0

    invoke-virtual {v1, p0}, Lcom/reandroid/arsc/chunk/PackageBlock;->getEntries(I)Ljava/util/Iterator;

    move-result-object p0

    invoke-direct {v0, p0, p1}, Lcom/reandroid/utils/collection/FilterIterator;-><init>(Ljava/util/Iterator;Ljava/util/function/Predicate;)V

    return-object v0
.end method

.method public iterator(Z)Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(Z)",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/arsc/value/Entry;",
            ">;"
        }
    .end annotation

    .line 338
    invoke-virtual {p0}, Lcom/reandroid/arsc/model/ResourceEntry;->getPackageBlock()Lcom/reandroid/arsc/chunk/PackageBlock;

    move-result-object v0

    invoke-virtual {p0}, Lcom/reandroid/arsc/model/ResourceEntry;->getResourceId()I

    move-result p0

    invoke-virtual {v0, p0, p1}, Lcom/reandroid/arsc/chunk/PackageBlock;->getEntries(IZ)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public next()Lcom/reandroid/arsc/model/ResourceEntry;
    .locals 4

    .line 90
    invoke-virtual {p0}, Lcom/reandroid/arsc/model/ResourceEntry;->getResourceId()I

    move-result v0

    const v1, 0xffff

    and-int v2, v0, v1

    const/4 v3, 0x0

    if-ne v2, v1, :cond_0

    return-object v3

    .line 95
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/arsc/model/ResourceEntry;->getPackageBlock()Lcom/reandroid/arsc/chunk/PackageBlock;

    move-result-object p0

    shr-int/lit8 v0, v0, 0x10

    and-int/lit16 v0, v0, 0xff

    .line 96
    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/chunk/PackageBlock;->getSpecTypePair(I)Lcom/reandroid/arsc/container/SpecTypePair;

    move-result-object p0

    if-nez p0, :cond_1

    return-object v3

    :cond_1
    add-int/lit8 v2, v2, 0x1

    .line 101
    invoke-virtual {p0, v2}, Lcom/reandroid/arsc/container/SpecTypePair;->getResource(I)Lcom/reandroid/arsc/model/ResourceEntry;

    move-result-object p0

    return-object p0
.end method

.method public previous()Lcom/reandroid/arsc/model/ResourceEntry;
    .locals 3

    .line 79
    invoke-virtual {p0}, Lcom/reandroid/arsc/model/ResourceEntry;->getResourceId()I

    move-result v0

    const v1, 0xffff

    and-int/2addr v1, v0

    if-nez v1, :cond_0

    const/4 p0, 0x0

    return-object p0

    :cond_0
    add-int/lit8 v1, v1, -0x1

    const/high16 v2, -0x10000

    and-int/2addr v0, v2

    or-int/2addr v0, v1

    .line 87
    new-instance v1, Lcom/reandroid/arsc/model/ResourceEntry;

    invoke-virtual {p0}, Lcom/reandroid/arsc/model/ResourceEntry;->getPackageBlock()Lcom/reandroid/arsc/chunk/PackageBlock;

    move-result-object p0

    invoke-direct {v1, p0, v0}, Lcom/reandroid/arsc/model/ResourceEntry;-><init>(Lcom/reandroid/arsc/chunk/PackageBlock;I)V

    return-object v1
.end method

.method public resolveReference()Lcom/reandroid/arsc/model/ResourceEntry;
    .locals 2

    .line 112
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    const/4 v1, 0x0

    .line 113
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 114
    invoke-virtual {p0}, Lcom/reandroid/arsc/model/ResourceEntry;->getResourceId()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 115
    invoke-direct {p0, v0}, Lcom/reandroid/arsc/model/ResourceEntry;->resolveReference(Ljava/util/Set;)Lcom/reandroid/arsc/model/ResourceEntry;

    move-result-object v0

    if-eqz v0, :cond_0

    return-object v0

    :cond_0
    return-object p0
.end method

.method public serializePublicXml(Lorg/xmlpull/v1/XmlSerializer;)Z
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 397
    invoke-virtual {p0}, Lcom/reandroid/arsc/model/ResourceEntry;->getName()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_0

    const/4 p0, 0x0

    return p0

    .line 401
    :cond_0
    const-string v1, "\n  "

    invoke-interface {p1, v1}, Lorg/xmlpull/v1/XmlSerializer;->text(Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 402
    sget-object v1, Lcom/reandroid/arsc/chunk/PackageBlock;->TAG_public:Ljava/lang/String;

    const/4 v2, 0x0

    invoke-interface {p1, v2, v1}, Lorg/xmlpull/v1/XmlSerializer;->startTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 403
    const-string v1, "id"

    invoke-virtual {p0}, Lcom/reandroid/arsc/model/ResourceEntry;->getHexId()Ljava/lang/String;

    move-result-object v3

    invoke-interface {p1, v2, v1, v3}, Lorg/xmlpull/v1/XmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 404
    const-string v1, "type"

    invoke-virtual {p0}, Lcom/reandroid/arsc/model/ResourceEntry;->getType()Ljava/lang/String;

    move-result-object p0

    invoke-interface {p1, v2, v1, p0}, Lorg/xmlpull/v1/XmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 405
    const-string p0, "name"

    invoke-interface {p1, v2, p0, v0}, Lorg/xmlpull/v1/XmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 406
    sget-object p0, Lcom/reandroid/arsc/chunk/PackageBlock;->TAG_public:Ljava/lang/String;

    invoke-interface {p1, v2, p0}, Lorg/xmlpull/v1/XmlSerializer;->endTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    const/4 p0, 0x1

    return p0
.end method

.method public setName(Ljava/lang/String;)V
    .locals 6

    .line 303
    invoke-virtual {p0}, Lcom/reandroid/arsc/model/ResourceEntry;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    move v3, v1

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    const/4 v5, 0x1

    if-eqz v4, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/reandroid/arsc/value/Entry;

    if-eqz v2, :cond_0

    .line 305
    invoke-virtual {v4, v2}, Lcom/reandroid/arsc/value/Entry;->setSpecReference(Lcom/reandroid/arsc/item/SpecString;)V

    goto :goto_0

    .line 308
    :cond_0
    invoke-virtual {v4, p1}, Lcom/reandroid/arsc/value/Entry;->setName(Ljava/lang/String;)Lcom/reandroid/arsc/item/SpecString;

    move-result-object v2

    move v3, v5

    goto :goto_0

    :cond_1
    if-nez v3, :cond_2

    .line 314
    invoke-virtual {p0, v1}, Lcom/reandroid/arsc/model/ResourceEntry;->iterator(Z)Ljava/util/Iterator;

    move-result-object p0

    .line 315
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-nez v0, :cond_3

    :cond_2
    return-void

    .line 318
    :cond_3
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/reandroid/arsc/value/Entry;

    .line 319
    invoke-virtual {p0, p1, v5}, Lcom/reandroid/arsc/value/Entry;->setName(Ljava/lang/String;Z)Lcom/reandroid/arsc/item/SpecString;

    return-void
.end method

.method public toResourceName()Lcom/reandroid/arsc/model/ResourceName;
    .locals 3

    .line 350
    invoke-virtual {p0}, Lcom/reandroid/arsc/model/ResourceEntry;->getName()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 354
    :cond_0
    new-instance v1, Lcom/reandroid/arsc/model/ResourceName;

    invoke-virtual {p0}, Lcom/reandroid/arsc/model/ResourceEntry;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0}, Lcom/reandroid/arsc/model/ResourceEntry;->getType()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v1, v2, p0, v0}, Lcom/reandroid/arsc/model/ResourceName;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-object v1
.end method

.method public toString()Ljava/lang/String;
    .locals 5

    .line 428
    invoke-virtual {p0}, Lcom/reandroid/arsc/model/ResourceEntry;->getPackageName()Ljava/lang/String;

    move-result-object v0

    .line 429
    const-string v1, "/"

    const-string v2, " @"

    if-nez v0, :cond_0

    .line 430
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lcom/reandroid/arsc/model/ResourceEntry;->getHexId()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Lcom/reandroid/arsc/model/ResourceEntry;->getType()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Lcom/reandroid/arsc/model/ResourceEntry;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 432
    :cond_0
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lcom/reandroid/arsc/model/ResourceEntry;->getHexId()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ":"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 433
    invoke-virtual {p0}, Lcom/reandroid/arsc/model/ResourceEntry;->getType()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Lcom/reandroid/arsc/model/ResourceEntry;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
