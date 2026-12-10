.class public Lcom/reandroid/dex/data/StaticFieldDefArray;
.super Lcom/reandroid/dex/data/FieldDefArray;


# instance fields
.field private mLockedBy:Ljava/lang/Object;


# direct methods
.method public constructor <init>(Lcom/reandroid/arsc/item/IntegerReference;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/reandroid/dex/data/FieldDefArray;-><init>(Lcom/reandroid/arsc/item/IntegerReference;)V

    return-void
.end method

.method private buildCachedKey()Lcom/reandroid/dex/key/ArrayValueKey;
    .locals 6

    invoke-direct {p0}, Lcom/reandroid/dex/data/StaticFieldDefArray;->lastCachedKeyIndex()I

    move-result v0

    const/4 v1, 0x0

    if-gez v0, :cond_0

    return-object v1

    :cond_0
    add-int/lit8 v0, v0, 0x1

    new-array v2, v0, [Lcom/reandroid/dex/key/Key;

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v0, :cond_2

    invoke-virtual {p0, v3}, Lcom/reandroid/dex/data/StaticFieldDefArray;->get(I)Lcom/reandroid/arsc/base/Block;

    move-result-object v4

    check-cast v4, Lcom/reandroid/dex/data/FieldDef;

    invoke-virtual {v4}, Lcom/reandroid/dex/data/FieldDef;->cachedStaticValue()Lcom/reandroid/dex/key/Key;

    move-result-object v5

    if-nez v5, :cond_1

    invoke-virtual {v4}, Lcom/reandroid/dex/data/FieldDef;->getKey()Lcom/reandroid/dex/key/FieldKey;

    move-result-object v5

    invoke-virtual {v5}, Lcom/reandroid/dex/key/FieldKey;->getType()Lcom/reandroid/dex/key/TypeKey;

    move-result-object v5

    invoke-static {v5}, Lcom/reandroid/dex/value/DexValueType;->createDefaultValue(Lcom/reandroid/dex/key/TypeKey;)Lcom/reandroid/dex/key/Key;

    move-result-object v5

    :cond_1
    aput-object v5, v2, v3

    invoke-virtual {v4, v1}, Lcom/reandroid/dex/data/FieldDef;->cachedStaticValue(Lcom/reandroid/dex/key/Key;)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_2
    invoke-static {v2}, Lcom/reandroid/dex/key/ArrayValueKey;->of([Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/ArrayValueKey;

    move-result-object p0

    return-object p0
.end method

.method private cacheStaticValues()Ljava/lang/Object;
    .locals 6

    iget-object v0, p0, Lcom/reandroid/dex/data/StaticFieldDefArray;->mLockedBy:Ljava/lang/Object;

    if-eqz v0, :cond_0

    const/4 p0, 0x0

    return-object p0

    :cond_0
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/reandroid/dex/data/StaticFieldDefArray;->mLockedBy:Ljava/lang/Object;

    invoke-direct {p0}, Lcom/reandroid/dex/data/StaticFieldDefArray;->getEncodedArray()Lcom/reandroid/dex/data/EncodedArray;

    move-result-object v1

    if-eqz v1, :cond_1

    invoke-virtual {p0}, Lcom/reandroid/dex/data/StaticFieldDefArray;->size()I

    move-result v2

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v2, :cond_1

    invoke-virtual {p0, v3}, Lcom/reandroid/dex/data/StaticFieldDefArray;->get(I)Lcom/reandroid/arsc/base/Block;

    move-result-object v4

    check-cast v4, Lcom/reandroid/dex/data/FieldDef;

    invoke-virtual {v1, v3}, Lcom/reandroid/dex/data/EncodedArray;->getValueKey(I)Lcom/reandroid/dex/key/Key;

    move-result-object v5

    invoke-virtual {v4, v5}, Lcom/reandroid/dex/data/FieldDef;->cachedStaticValue(Lcom/reandroid/dex/key/Key;)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_1
    return-object v0
.end method

.method private getEncodedArray()Lcom/reandroid/dex/data/EncodedArray;
    .locals 0

    invoke-virtual {p0}, Lcom/reandroid/dex/data/StaticFieldDefArray;->getClassId()Lcom/reandroid/dex/id/ClassId;

    move-result-object p0

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Lcom/reandroid/dex/id/ClassId;->getStaticValuesEncodedArray()Lcom/reandroid/dex/data/EncodedArray;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method private lastCachedKeyIndex()I
    .locals 4

    invoke-virtual {p0}, Lcom/reandroid/dex/data/StaticFieldDefArray;->size()I

    move-result v0

    const/4 v1, -0x1

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_1

    invoke-virtual {p0, v2}, Lcom/reandroid/dex/data/StaticFieldDefArray;->get(I)Lcom/reandroid/arsc/base/Block;

    move-result-object v3

    check-cast v3, Lcom/reandroid/dex/data/FieldDef;

    invoke-virtual {v3}, Lcom/reandroid/dex/data/FieldDef;->cachedStaticValue()Lcom/reandroid/dex/key/Key;

    move-result-object v3

    if-eqz v3, :cond_0

    move v1, v2

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    return v1
.end method

.method private releaseStaticValues(Ljava/lang/Object;)V
    .locals 2

    iget-object v0, p0, Lcom/reandroid/dex/data/StaticFieldDefArray;->mLockedBy:Ljava/lang/Object;

    if-eqz v0, :cond_1

    if-ne v0, p1, :cond_1

    invoke-virtual {p0}, Lcom/reandroid/dex/data/StaticFieldDefArray;->getClassId()Lcom/reandroid/dex/id/ClassId;

    move-result-object p1

    if-eqz p1, :cond_1

    invoke-direct {p0}, Lcom/reandroid/dex/data/StaticFieldDefArray;->buildCachedKey()Lcom/reandroid/dex/key/ArrayValueKey;

    move-result-object v0

    invoke-virtual {p1}, Lcom/reandroid/dex/id/ClassId;->getStaticValues()Lcom/reandroid/dex/key/ArrayValueKey;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/reandroid/utils/ObjectsUtil;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    invoke-virtual {p1, v0}, Lcom/reandroid/dex/id/ClassId;->setStaticValues(Lcom/reandroid/dex/key/ArrayValueKey;)V

    :cond_0
    const/4 p1, 0x0

    iput-object p1, p0, Lcom/reandroid/dex/data/StaticFieldDefArray;->mLockedBy:Ljava/lang/Object;

    :cond_1
    return-void
.end method


# virtual methods
.method public append(Lcom/reandroid/dex/smali/SmaliWriter;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Lcom/reandroid/dex/smali/SmaliWriter;->setStateWritingFields(Z)V

    invoke-super {p0, p1}, Lcom/reandroid/dex/data/FieldDefArray;->append(Lcom/reandroid/dex/smali/SmaliWriter;)V

    const/4 p0, 0x0

    invoke-virtual {p1, p0}, Lcom/reandroid/dex/smali/SmaliWriter;->setStateWritingFields(Z)V

    return-void
.end method

.method public bridge synthetic createNext()Lcom/reandroid/arsc/base/Block;
    .locals 0

    invoke-virtual {p0}, Lcom/reandroid/dex/data/StaticFieldDefArray;->createNext()Lcom/reandroid/dex/data/FieldDef;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic createNext()Lcom/reandroid/dex/data/Def;
    .locals 0

    invoke-virtual {p0}, Lcom/reandroid/dex/data/StaticFieldDefArray;->createNext()Lcom/reandroid/dex/data/FieldDef;

    move-result-object p0

    return-object p0
.end method

.method public createNext()Lcom/reandroid/dex/data/FieldDef;
    .locals 1

    invoke-super {p0}, Lcom/reandroid/dex/data/FieldDefArray;->createNext()Lcom/reandroid/dex/data/Def;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/data/FieldDef;

    sget-object v0, Lcom/reandroid/dex/common/AccessFlag;->STATIC:Lcom/reandroid/dex/common/AccessFlag;

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/data/FieldDef;->addAccessFlag(Lcom/reandroid/dex/common/AccessFlag;)V

    return-object p0
.end method

.method public fromSmali(Ljava/util/Iterator;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Iterator<",
            "+",
            "Lcom/reandroid/dex/smali/model/Smali;",
            ">;)V"
        }
    .end annotation

    invoke-direct {p0}, Lcom/reandroid/dex/data/StaticFieldDefArray;->cacheStaticValues()Ljava/lang/Object;

    move-result-object v0

    invoke-super {p0, p1}, Lcom/reandroid/dex/data/FieldDefArray;->fromSmali(Ljava/util/Iterator;)V

    invoke-direct {p0, v0}, Lcom/reandroid/dex/data/StaticFieldDefArray;->releaseStaticValues(Ljava/lang/Object;)V

    return-void
.end method

.method getStaticValue(Lcom/reandroid/dex/data/FieldDef;)Lcom/reandroid/dex/key/Key;
    .locals 1

    iget-object v0, p0, Lcom/reandroid/dex/data/StaticFieldDefArray;->mLockedBy:Ljava/lang/Object;

    if-eqz v0, :cond_0

    invoke-virtual {p1}, Lcom/reandroid/dex/data/FieldDef;->cachedStaticValue()Lcom/reandroid/dex/key/Key;

    move-result-object p0

    return-object p0

    :cond_0
    invoke-direct {p0}, Lcom/reandroid/dex/data/StaticFieldDefArray;->getEncodedArray()Lcom/reandroid/dex/data/EncodedArray;

    move-result-object p0

    if-eqz p0, :cond_1

    invoke-virtual {p1}, Lcom/reandroid/dex/data/FieldDef;->getIndex()I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/data/EncodedArray;->getValueKey(I)Lcom/reandroid/dex/key/Key;

    move-result-object p0

    return-object p0

    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method isInitializedInStaticConstructor(Lcom/reandroid/dex/data/FieldDef;)Z
    .locals 3

    invoke-virtual {p1}, Lcom/reandroid/dex/data/FieldDef;->getKey()Lcom/reandroid/dex/key/FieldKey;

    move-result-object p1

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return v0

    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/dex/data/StaticFieldDefArray;->getClassId()Lcom/reandroid/dex/id/ClassId;

    move-result-object p0

    if-nez p0, :cond_1

    return v0

    :cond_1
    sget-object v1, Lcom/reandroid/dex/key/MethodKey;->CONSTRUCTOR_STATIC:Lcom/reandroid/dex/key/MethodKey;

    invoke-virtual {p1}, Lcom/reandroid/dex/key/FieldKey;->getDeclaring()Lcom/reandroid/dex/key/TypeKey;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/reandroid/dex/key/MethodKey;->changeDeclaring(Lcom/reandroid/dex/key/TypeKey;)Lcom/reandroid/dex/key/MethodKey;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/reandroid/dex/id/ClassId;->getDef(Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/data/Def;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/data/MethodDef;

    if-nez p0, :cond_2

    return v0

    :cond_2
    invoke-virtual {p0}, Lcom/reandroid/dex/data/MethodDef;->getInstructionList()Lcom/reandroid/dex/data/InstructionList;

    move-result-object p0

    if-nez p0, :cond_3

    return v0

    :cond_3
    invoke-virtual {p0}, Lcom/reandroid/dex/data/InstructionList;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_4
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_5

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/reandroid/dex/ins/Ins;

    instance-of v2, v1, Lcom/reandroid/dex/ins/SizeXIns;

    if-eqz v2, :cond_4

    check-cast v1, Lcom/reandroid/dex/ins/SizeXIns;

    invoke-virtual {v1}, Lcom/reandroid/dex/ins/SizeXIns;->getOpcode()Lcom/reandroid/dex/ins/Opcode;

    move-result-object v2

    invoke-virtual {v2}, Lcom/reandroid/dex/ins/Opcode;->isFieldPut()Z

    move-result v2

    if-eqz v2, :cond_4

    invoke-virtual {v1}, Lcom/reandroid/dex/ins/SizeXIns;->getKey()Lcom/reandroid/dex/key/Key;

    move-result-object v1

    invoke-virtual {p1, v1}, Lcom/reandroid/dex/key/FieldKey;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_4

    const/4 p0, 0x1

    return p0

    :cond_5
    return v0
.end method

.method public merge(Lcom/reandroid/dex/data/DefArray;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/data/DefArray<",
            "Lcom/reandroid/dex/data/FieldDef;",
            ">;)V"
        }
    .end annotation

    invoke-direct {p0}, Lcom/reandroid/dex/data/StaticFieldDefArray;->cacheStaticValues()Ljava/lang/Object;

    move-result-object v0

    invoke-super {p0, p1}, Lcom/reandroid/dex/data/FieldDefArray;->merge(Lcom/reandroid/dex/data/DefArray;)V

    invoke-direct {p0, v0}, Lcom/reandroid/dex/data/StaticFieldDefArray;->releaseStaticValues(Ljava/lang/Object;)V

    return-void
.end method

.method bridge synthetic onMerged(Lcom/reandroid/dex/data/Def;Lcom/reandroid/dex/data/Def;)V
    .locals 0

    check-cast p1, Lcom/reandroid/dex/data/FieldDef;

    check-cast p2, Lcom/reandroid/dex/data/FieldDef;

    invoke-virtual {p0, p1, p2}, Lcom/reandroid/dex/data/StaticFieldDefArray;->onMerged(Lcom/reandroid/dex/data/FieldDef;Lcom/reandroid/dex/data/FieldDef;)V

    return-void
.end method

.method onMerged(Lcom/reandroid/dex/data/FieldDef;Lcom/reandroid/dex/data/FieldDef;)V
    .locals 0

    invoke-virtual {p2}, Lcom/reandroid/dex/data/FieldDef;->getStaticValue()Lcom/reandroid/dex/key/Key;

    move-result-object p2

    if-eqz p2, :cond_0

    invoke-virtual {p0, p1, p2}, Lcom/reandroid/dex/data/StaticFieldDefArray;->setStaticValue(Lcom/reandroid/dex/data/FieldDef;Lcom/reandroid/dex/key/Key;)V

    :cond_0
    return-void
.end method

.method onPostSort(Ljava/lang/Object;)V
    .locals 0

    invoke-super {p0, p1}, Lcom/reandroid/dex/data/FieldDefArray;->onPostSort(Ljava/lang/Object;)V

    invoke-direct {p0, p1}, Lcom/reandroid/dex/data/StaticFieldDefArray;->releaseStaticValues(Ljava/lang/Object;)V

    return-void
.end method

.method protected onPreRefresh()V
    .locals 1

    invoke-super {p0}, Lcom/reandroid/dex/data/FieldDefArray;->onPreRefresh()V

    iget-object v0, p0, Lcom/reandroid/dex/data/StaticFieldDefArray;->mLockedBy:Ljava/lang/Object;

    invoke-direct {p0, v0}, Lcom/reandroid/dex/data/StaticFieldDefArray;->releaseStaticValues(Ljava/lang/Object;)V

    return-void
.end method

.method onPreSort()Ljava/lang/Object;
    .locals 0

    invoke-super {p0}, Lcom/reandroid/dex/data/FieldDefArray;->onPreSort()Ljava/lang/Object;

    invoke-direct {p0}, Lcom/reandroid/dex/data/StaticFieldDefArray;->cacheStaticValues()Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method protected onRemoveRequestCompleted(Ljava/lang/Object;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/reandroid/dex/data/StaticFieldDefArray;->releaseStaticValues(Ljava/lang/Object;)V

    invoke-super {p0, p1}, Lcom/reandroid/dex/data/FieldDefArray;->onRemoveRequestCompleted(Ljava/lang/Object;)V

    return-void
.end method

.method protected onRemoveRequestStarted()Ljava/lang/Object;
    .locals 0

    invoke-direct {p0}, Lcom/reandroid/dex/data/StaticFieldDefArray;->cacheStaticValues()Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method setStaticValue(Lcom/reandroid/dex/data/FieldDef;Lcom/reandroid/dex/key/Key;)V
    .locals 1

    iget-object v0, p0, Lcom/reandroid/dex/data/StaticFieldDefArray;->mLockedBy:Ljava/lang/Object;

    if-eqz v0, :cond_0

    invoke-virtual {p1, p2}, Lcom/reandroid/dex/data/FieldDef;->cachedStaticValue(Lcom/reandroid/dex/key/Key;)V

    return-void

    :cond_0
    invoke-direct {p0}, Lcom/reandroid/dex/data/StaticFieldDefArray;->cacheStaticValues()Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {p1, p2}, Lcom/reandroid/dex/data/FieldDef;->cachedStaticValue(Lcom/reandroid/dex/key/Key;)V

    invoke-direct {p0, v0}, Lcom/reandroid/dex/data/StaticFieldDefArray;->releaseStaticValues(Ljava/lang/Object;)V

    return-void
.end method
