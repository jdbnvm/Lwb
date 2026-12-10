.class public Lcom/reandroid/arsc/list/EntryItemList;
.super Lcom/reandroid/arsc/list/OffsetBlockList;

# interfaces
.implements Lcom/reandroid/json/JSONConvert;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/reandroid/arsc/list/OffsetBlockList<",
        "Lcom/reandroid/arsc/value/Entry;",
        ">;",
        "Lcom/reandroid/json/JSONConvert<",
        "Lcom/reandroid/json/JSONArray;",
        ">;"
    }
.end annotation


# static fields
.field private static final NON_NULL_PREDICATE:Ljava/util/function/Predicate;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/function/Predicate<",
            "Lcom/reandroid/arsc/value/Entry;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private final header:Lcom/reandroid/arsc/header/TypeHeader;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/reandroid/arsc/list/EntryItemList$$ExternalSyntheticLambda2;

    invoke-direct {v0}, Lcom/reandroid/arsc/list/EntryItemList$$ExternalSyntheticLambda2;-><init>()V

    sput-object v0, Lcom/reandroid/arsc/list/EntryItemList;->NON_NULL_PREDICATE:Ljava/util/function/Predicate;

    return-void
.end method

.method public constructor <init>(Lcom/reandroid/arsc/header/TypeHeader;Lcom/reandroid/arsc/list/EntryItemOffsetList;)V
    .locals 2

    invoke-virtual {p1}, Lcom/reandroid/arsc/header/TypeHeader;->getEntriesStart()Lcom/reandroid/arsc/item/IntegerReference;

    move-result-object v0

    sget-object v1, Lcom/reandroid/arsc/value/Entry;->CREATOR:Lcom/reandroid/arsc/base/Creator;

    invoke-direct {p0, v0, p2, v1}, Lcom/reandroid/arsc/list/OffsetBlockList;-><init>(Lcom/reandroid/arsc/item/IntegerReference;Lcom/reandroid/arsc/list/OffsetReferenceList;Lcom/reandroid/arsc/base/Creator;)V

    iput-object p1, p0, Lcom/reandroid/arsc/list/EntryItemList;->header:Lcom/reandroid/arsc/header/TypeHeader;

    new-instance p2, Lcom/reandroid/arsc/list/EntryItemList$$ExternalSyntheticLambda0;

    invoke-direct {p2, p0}, Lcom/reandroid/arsc/list/EntryItemList$$ExternalSyntheticLambda0;-><init>(Lcom/reandroid/arsc/list/EntryItemList;)V

    invoke-virtual {p1, p2}, Lcom/reandroid/arsc/header/TypeHeader;->setOffsetTypeChangedListener(Lcom/reandroid/arsc/header/TypeHeader$OffsetTypeChangedListener;)V

    return-void
.end method

.method private createSparse(I)Lcom/reandroid/arsc/value/Entry;
    .locals 2

    invoke-virtual {p0}, Lcom/reandroid/arsc/list/EntryItemList;->getOffsetReferenceList()Lcom/reandroid/arsc/list/EntryItemOffsetList;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/reandroid/arsc/list/EntryItemOffsetList;->findSortPoint(I)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/reandroid/arsc/list/EntryItemOffsetList;->createAt(I)Lcom/reandroid/arsc/base/Block;

    move-result-object v0

    check-cast v0, Lcom/reandroid/arsc/item/OffsetItem;

    invoke-virtual {v0, p1}, Lcom/reandroid/arsc/item/OffsetItem;->setIdx(I)V

    invoke-virtual {p0, v1}, Lcom/reandroid/arsc/list/EntryItemList;->createAt(I)Lcom/reandroid/arsc/base/Block;

    move-result-object p0

    check-cast p0, Lcom/reandroid/arsc/value/Entry;

    return-object p0
.end method

.method static synthetic lambda$static$0(Lcom/reandroid/arsc/value/Entry;)Z
    .locals 0

    invoke-virtual {p0}, Lcom/reandroid/arsc/value/Entry;->isNull()Z

    move-result p0

    xor-int/lit8 p0, p0, 0x1

    return p0
.end method


# virtual methods
.method public countNonNull()I
    .locals 1

    sget-object v0, Lcom/reandroid/arsc/list/EntryItemList;->NON_NULL_PREDICATE:Ljava/util/function/Predicate;

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/list/EntryItemList;->countIf(Ljava/util/function/Predicate;)I

    move-result p0

    return p0
.end method

.method public fromJson(Lcom/reandroid/json/JSONArray;)V
    .locals 4

    invoke-virtual {p0}, Lcom/reandroid/arsc/list/EntryItemList;->clear()V

    if-eqz p1, :cond_1

    invoke-virtual {p1}, Lcom/reandroid/json/JSONArray;->length()I

    move-result v0

    invoke-virtual {p0}, Lcom/reandroid/arsc/list/EntryItemList;->isSparse()Z

    move-result v1

    if-nez v1, :cond_0

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/list/EntryItemList;->setSize(I)V

    :cond_0
    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_1

    invoke-virtual {p1, v1}, Lcom/reandroid/json/JSONArray;->getJSONObject(I)Lcom/reandroid/json/JSONObject;

    move-result-object v2

    const-string v3, "id"

    invoke-virtual {v2, v3}, Lcom/reandroid/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v3

    invoke-virtual {p0, v3}, Lcom/reandroid/arsc/list/EntryItemList;->getOrCreate(I)Lcom/reandroid/arsc/value/Entry;

    move-result-object v3

    invoke-virtual {v3, v2}, Lcom/reandroid/arsc/value/Entry;->fromJson(Lcom/reandroid/json/JSONObject;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    invoke-virtual {p0}, Lcom/reandroid/arsc/list/EntryItemList;->buildOffsetList()I

    return-void
.end method

.method public bridge synthetic fromJson(Lcom/reandroid/json/JSONItem;)V
    .locals 0

    check-cast p1, Lcom/reandroid/json/JSONArray;

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/list/EntryItemList;->fromJson(Lcom/reandroid/json/JSONArray;)V

    return-void
.end method

.method public getEntry(I)Lcom/reandroid/arsc/value/Entry;
    .locals 1

    invoke-virtual {p0}, Lcom/reandroid/arsc/list/EntryItemList;->isSparse()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/list/EntryItemList;->getEntryIndex(I)I

    move-result p1

    :cond_0
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/list/EntryItemList;->get(I)Lcom/reandroid/arsc/base/Block;

    move-result-object p0

    check-cast p0, Lcom/reandroid/arsc/value/Entry;

    return-object p0
.end method

.method public getEntry(Ljava/lang/String;)Lcom/reandroid/arsc/value/Entry;
    .locals 3

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return-object v0

    :cond_0
    const-class v1, Lcom/reandroid/arsc/chunk/TypeBlock;

    invoke-virtual {p0, v1}, Lcom/reandroid/arsc/list/EntryItemList;->getParentInstance(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/reandroid/arsc/chunk/TypeBlock;

    if-nez v1, :cond_1

    return-object v0

    :cond_1
    invoke-virtual {v1}, Lcom/reandroid/arsc/chunk/TypeBlock;->getPackageBlock()Lcom/reandroid/arsc/chunk/PackageBlock;

    move-result-object v2

    if-nez v2, :cond_2

    return-object v0

    :cond_2
    invoke-virtual {v1}, Lcom/reandroid/arsc/chunk/TypeBlock;->getTypeName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1, p1}, Lcom/reandroid/arsc/chunk/PackageBlock;->getEntries(Ljava/lang/String;Ljava/lang/String;)Ljava/util/Iterator;

    move-result-object p1

    :cond_3
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_4

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/reandroid/arsc/value/Entry;

    const-class v2, Lcom/reandroid/arsc/list/EntryItemList;

    invoke-virtual {v1, v2}, Lcom/reandroid/arsc/value/Entry;->getParentInstance(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v2

    if-ne v2, p0, :cond_3

    return-object v1

    :cond_4
    return-object v0
.end method

.method public getEntryId(I)I
    .locals 1

    invoke-virtual {p0}, Lcom/reandroid/arsc/list/EntryItemList;->isSparse()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/reandroid/arsc/list/EntryItemList;->getOffsetReferenceList()Lcom/reandroid/arsc/list/EntryItemOffsetList;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/list/EntryItemOffsetList;->get(I)Lcom/reandroid/arsc/base/Block;

    move-result-object p0

    check-cast p0, Lcom/reandroid/arsc/item/OffsetItem;

    invoke-virtual {p0}, Lcom/reandroid/arsc/item/OffsetItem;->getIdx()I

    move-result p0

    return p0

    :cond_0
    return p1
.end method

.method public getEntryIndex(I)I
    .locals 1

    invoke-virtual {p0}, Lcom/reandroid/arsc/list/EntryItemList;->isSparse()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/reandroid/arsc/list/EntryItemList;->getOffsetReferenceList()Lcom/reandroid/arsc/list/EntryItemOffsetList;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/list/EntryItemOffsetList;->indexOfIdx(I)I

    move-result p0

    return p0

    :cond_0
    return p1
.end method

.method public getHighestEntryId()I
    .locals 1

    invoke-virtual {p0}, Lcom/reandroid/arsc/list/EntryItemList;->isSparse()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/reandroid/arsc/list/EntryItemList;->getOffsetReferenceList()Lcom/reandroid/arsc/list/EntryItemOffsetList;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/arsc/list/EntryItemOffsetList;->getHighestIdx()I

    move-result p0

    return p0

    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/arsc/list/EntryItemList;->size()I

    move-result p0

    add-int/lit8 p0, p0, -0x1

    return p0
.end method

.method public getOffsetReferenceList()Lcom/reandroid/arsc/list/EntryItemOffsetList;
    .locals 0

    invoke-super {p0}, Lcom/reandroid/arsc/list/OffsetBlockList;->getOffsetReferenceList()Lcom/reandroid/arsc/list/OffsetReferenceList;

    move-result-object p0

    check-cast p0, Lcom/reandroid/arsc/list/EntryItemOffsetList;

    return-object p0
.end method

.method public bridge synthetic getOffsetReferenceList()Lcom/reandroid/arsc/list/OffsetReferenceList;
    .locals 0

    invoke-virtual {p0}, Lcom/reandroid/arsc/list/EntryItemList;->getOffsetReferenceList()Lcom/reandroid/arsc/list/EntryItemOffsetList;

    move-result-object p0

    return-object p0
.end method

.method public getOffsetType()I
    .locals 0

    invoke-virtual {p0}, Lcom/reandroid/arsc/list/EntryItemList;->getOffsetReferenceList()Lcom/reandroid/arsc/list/EntryItemOffsetList;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/arsc/list/EntryItemOffsetList;->getOffsetType()I

    move-result p0

    return p0
.end method

.method public getOrCreate(I)Lcom/reandroid/arsc/value/Entry;
    .locals 1

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/list/EntryItemList;->getEntry(I)Lcom/reandroid/arsc/value/Entry;

    move-result-object v0

    if-nez v0, :cond_1

    invoke-virtual {p0}, Lcom/reandroid/arsc/list/EntryItemList;->isSparse()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-direct {p0, p1}, Lcom/reandroid/arsc/list/EntryItemList;->createSparse(I)Lcom/reandroid/arsc/value/Entry;

    move-result-object p0

    return-object p0

    :cond_0
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/list/EntryItemList;->createAt(I)Lcom/reandroid/arsc/base/Block;

    move-result-object p0

    check-cast p0, Lcom/reandroid/arsc/value/Entry;

    return-object p0

    :cond_1
    return-object v0
.end method

.method public hasComplexEntry()Ljava/lang/Boolean;
    .locals 3

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/list/EntryItemList;->iterator(Z)Ljava/util/Iterator;

    move-result-object p0

    :cond_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/reandroid/arsc/value/Entry;

    invoke-virtual {v1}, Lcom/reandroid/arsc/value/Entry;->isComplex()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0

    :cond_1
    invoke-virtual {v1}, Lcom/reandroid/arsc/value/Entry;->getResValue()Lcom/reandroid/arsc/value/ResValue;

    move-result-object v1

    invoke-virtual {v1}, Lcom/reandroid/arsc/value/ResValue;->getValueType()Lcom/reandroid/arsc/value/ValueType;

    move-result-object v1

    if-eqz v1, :cond_0

    sget-object v2, Lcom/reandroid/arsc/value/ValueType;->REFERENCE:Lcom/reandroid/arsc/value/ValueType;

    if-eq v1, v2, :cond_0

    sget-object v2, Lcom/reandroid/arsc/value/ValueType;->NULL:Lcom/reandroid/arsc/value/ValueType;

    if-eq v1, v2, :cond_0

    const/4 p0, 0x0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0

    :cond_2
    const/4 p0, 0x0

    return-object p0
.end method

.method public isEmptyEntries()Z
    .locals 1

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/list/EntryItemList;->iterator(Z)Ljava/util/Iterator;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p0

    xor-int/2addr p0, v0

    return p0
.end method

.method public isSparse()Z
    .locals 0

    invoke-virtual {p0}, Lcom/reandroid/arsc/list/EntryItemList;->getOffsetReferenceList()Lcom/reandroid/arsc/list/EntryItemOffsetList;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/arsc/list/EntryItemOffsetList;->isSparse()Z

    move-result p0

    return p0
.end method

.method public iterator(Z)Ljava/util/Iterator;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(Z)",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/arsc/value/Entry;",
            ">;"
        }
    .end annotation

    if-nez p1, :cond_0

    invoke-virtual {p0}, Lcom/reandroid/arsc/list/EntryItemList;->iterator()Ljava/util/Iterator;

    move-result-object p0

    return-object p0

    :cond_0
    sget-object p1, Lcom/reandroid/arsc/list/EntryItemList;->NON_NULL_PREDICATE:Ljava/util/function/Predicate;

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/list/EntryItemList;->iterator(Ljava/util/function/Predicate;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public linkSpecStringsInternal(Lcom/reandroid/arsc/pool/SpecStringPool;)V
    .locals 1

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/list/EntryItemList;->iterator(Z)Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/arsc/value/Entry;

    invoke-virtual {v0, p1}, Lcom/reandroid/arsc/value/Entry;->linkSpecStringsInternal(Lcom/reandroid/arsc/pool/SpecStringPool;)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public linkTableStringsInternal(Lcom/reandroid/arsc/pool/TableStringPool;)V
    .locals 1

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/list/EntryItemList;->iterator(Z)Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/arsc/value/Entry;

    invoke-virtual {v0, p1}, Lcom/reandroid/arsc/value/Entry;->linkTableStringsInternal(Lcom/reandroid/arsc/pool/TableStringPool;)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public merge(Lcom/reandroid/arsc/list/EntryItemList;)V
    .locals 2

    if-eqz p1, :cond_1

    if-eq p1, p0, :cond_1

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Lcom/reandroid/arsc/list/EntryItemList;->iterator(Z)Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/arsc/value/Entry;

    invoke-virtual {v0}, Lcom/reandroid/arsc/value/Entry;->getId()I

    move-result v1

    invoke-virtual {p0, v1}, Lcom/reandroid/arsc/list/EntryItemList;->getOrCreate(I)Lcom/reandroid/arsc/value/Entry;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/reandroid/arsc/value/Entry;->merge(Lcom/reandroid/arsc/value/Entry;)V

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/arsc/list/EntryItemList;->buildOffsetList()I

    :cond_1
    return-void
.end method

.method onOffsetTypeChanged(I)V
    .locals 1

    invoke-virtual {p0}, Lcom/reandroid/arsc/list/EntryItemList;->getOffsetReferenceList()Lcom/reandroid/arsc/list/EntryItemOffsetList;

    move-result-object v0

    invoke-virtual {v0, p1, p0}, Lcom/reandroid/arsc/list/EntryItemOffsetList;->setOffsetType(ILcom/reandroid/arsc/list/EntryItemList;)Z

    move-result p1

    if-eqz p1, :cond_0

    invoke-virtual {p0}, Lcom/reandroid/arsc/list/EntryItemList;->buildOffsetList()I

    :cond_0
    return-void
.end method

.method public bridge synthetic onPreRemove(Lcom/reandroid/arsc/base/Block;)V
    .locals 0

    check-cast p1, Lcom/reandroid/arsc/value/Entry;

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/list/EntryItemList;->onPreRemove(Lcom/reandroid/arsc/value/Entry;)V

    return-void
.end method

.method public onPreRemove(Lcom/reandroid/arsc/value/Entry;)V
    .locals 1

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Lcom/reandroid/arsc/value/Entry;->setNull(Z)V

    invoke-super {p0, p1}, Lcom/reandroid/arsc/list/OffsetBlockList;->onPreRemove(Lcom/reandroid/arsc/base/Block;)V

    return-void
.end method

.method protected onRefreshed()V
    .locals 2

    invoke-super {p0}, Lcom/reandroid/arsc/list/OffsetBlockList;->onRefreshed()V

    iget-object v0, p0, Lcom/reandroid/arsc/list/EntryItemList;->header:Lcom/reandroid/arsc/header/TypeHeader;

    invoke-virtual {v0}, Lcom/reandroid/arsc/header/TypeHeader;->getFlags()Lcom/reandroid/arsc/item/ByteItem;

    move-result-object v0

    invoke-interface {v0}, Lcom/reandroid/arsc/item/IntegerReference;->get()I

    move-result v1

    and-int/lit8 v1, v1, -0x4

    invoke-virtual {p0}, Lcom/reandroid/arsc/list/EntryItemList;->getOffsetType()I

    move-result p0

    or-int/2addr v1, p0

    invoke-interface {v0, v1}, Lcom/reandroid/arsc/item/IntegerReference;->set(I)V

    return-void
.end method

.method public removeAllNull(I)V
    .locals 1

    new-instance v0, Lcom/reandroid/arsc/list/EntryItemList$$ExternalSyntheticLambda1;

    invoke-direct {v0}, Lcom/reandroid/arsc/list/EntryItemList$$ExternalSyntheticLambda1;-><init>()V

    invoke-virtual {p0, p1, v0}, Lcom/reandroid/arsc/list/EntryItemList;->trimLastIf(ILjava/util/function/Predicate;)V

    return-void
.end method

.method public setOffsetType(I)V
    .locals 0

    iget-object p0, p0, Lcom/reandroid/arsc/list/EntryItemList;->header:Lcom/reandroid/arsc/header/TypeHeader;

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/header/TypeHeader;->setOffsetType(I)V

    return-void
.end method

.method public sort()V
    .locals 2

    invoke-virtual {p0}, Lcom/reandroid/arsc/list/EntryItemList;->isSparse()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/reandroid/arsc/list/EntryItemList;->getOffsetReferenceList()Lcom/reandroid/arsc/list/EntryItemOffsetList;

    move-result-object v0

    invoke-static {}, Lcom/reandroid/utils/CompareUtil;->getComparableComparator()Ljava/util/Comparator;

    move-result-object v1

    invoke-virtual {v0, v1, p0}, Lcom/reandroid/arsc/list/EntryItemOffsetList;->sort(Ljava/util/Comparator;Lcom/reandroid/utils/collection/Swappable;)Z

    :cond_0
    return-void
.end method

.method public toJson()Lcom/reandroid/json/JSONArray;
    .locals 2

    new-instance v0, Lcom/reandroid/json/JSONArray;

    invoke-virtual {p0}, Lcom/reandroid/arsc/list/EntryItemList;->size()I

    move-result v1

    invoke-direct {v0, v1}, Lcom/reandroid/json/JSONArray;-><init>(I)V

    const/4 v1, 0x1

    invoke-virtual {p0, v1}, Lcom/reandroid/arsc/list/EntryItemList;->iterator(Z)Ljava/util/Iterator;

    move-result-object p0

    :cond_0
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/reandroid/arsc/value/Entry;

    invoke-virtual {v1}, Lcom/reandroid/arsc/value/Entry;->toJson()Lcom/reandroid/json/JSONObject;

    move-result-object v1

    if-eqz v1, :cond_0

    invoke-virtual {v0, v1}, Lcom/reandroid/json/JSONArray;->put(Ljava/lang/Object;)Lcom/reandroid/json/JSONArray;

    goto :goto_0

    :cond_1
    return-object v0
.end method

.method public bridge synthetic toJson()Lcom/reandroid/json/JSONItem;
    .locals 0

    invoke-virtual {p0}, Lcom/reandroid/arsc/list/EntryItemList;->toJson()Lcom/reandroid/json/JSONArray;

    move-result-object p0

    return-object p0
.end method
