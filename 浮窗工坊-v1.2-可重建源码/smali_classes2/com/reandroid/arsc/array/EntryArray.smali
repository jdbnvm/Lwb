.class public Lcom/reandroid/arsc/array/EntryArray;
.super Lcom/reandroid/arsc/array/OffsetBlockArray;
.source "EntryArray.java"

# interfaces
.implements Lcom/reandroid/json/JSONConvert;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/reandroid/arsc/array/OffsetBlockArray<",
        "Lcom/reandroid/arsc/value/Entry;",
        ">;",
        "Lcom/reandroid/json/JSONConvert<",
        "Lcom/reandroid/json/JSONArray;",
        ">;"
    }
.end annotation


# direct methods
.method public constructor <init>(Lcom/reandroid/arsc/array/OffsetArray;Lcom/reandroid/arsc/item/IntegerReference;Lcom/reandroid/arsc/item/IntegerReference;)V
    .locals 0

    .line 36
    invoke-direct {p0, p1, p2, p3}, Lcom/reandroid/arsc/array/OffsetBlockArray;-><init>(Lcom/reandroid/arsc/array/OffsetArray;Lcom/reandroid/arsc/item/IntegerReference;Lcom/reandroid/arsc/item/IntegerReference;)V

    return-void
.end method

.method private fromJsonNonSparse(Lcom/reandroid/json/JSONArray;)V
    .locals 5

    .line 195
    invoke-virtual {p1}, Lcom/reandroid/json/JSONArray;->length()I

    move-result v0

    .line 196
    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/array/EntryArray;->ensureSize(I)V

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_1

    .line 199
    invoke-virtual {p1, v1}, Lcom/reandroid/json/JSONArray;->optJSONObject(I)Lcom/reandroid/json/JSONObject;

    move-result-object v2

    if-eqz v2, :cond_0

    .line 203
    const-string v3, "id"

    invoke-virtual {v2, v3}, Lcom/reandroid/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v3

    add-int/lit8 v4, v3, 0x1

    .line 204
    invoke-virtual {p0, v4}, Lcom/reandroid/arsc/array/EntryArray;->ensureSize(I)V

    .line 205
    invoke-super {p0, v3}, Lcom/reandroid/arsc/array/OffsetBlockArray;->get(I)Lcom/reandroid/arsc/base/Block;

    move-result-object v3

    check-cast v3, Lcom/reandroid/arsc/value/Entry;

    .line 206
    invoke-virtual {v3, v2}, Lcom/reandroid/arsc/value/Entry;->fromJson(Lcom/reandroid/json/JSONObject;)V

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method private fromJsonSparse(Lcom/reandroid/json/JSONArray;)V
    .locals 6

    .line 210
    invoke-virtual {p0}, Lcom/reandroid/arsc/array/EntryArray;->getOffsetArray()Lcom/reandroid/arsc/array/OffsetArray;

    move-result-object v0

    check-cast v0, Lcom/reandroid/arsc/array/SparseOffsetsArray;

    const/4 v1, 0x0

    .line 211
    invoke-virtual {v0, v1}, Lcom/reandroid/arsc/array/SparseOffsetsArray;->setSize(I)V

    .line 212
    invoke-virtual {p1}, Lcom/reandroid/json/JSONArray;->length()I

    move-result v2

    .line 213
    invoke-virtual {p0, v2}, Lcom/reandroid/arsc/array/EntryArray;->ensureSize(I)V

    .line 214
    invoke-virtual {v0, v2}, Lcom/reandroid/arsc/array/SparseOffsetsArray;->setSize(I)V

    :goto_0
    if-ge v1, v2, :cond_1

    .line 217
    invoke-virtual {p1, v1}, Lcom/reandroid/json/JSONArray;->optJSONObject(I)Lcom/reandroid/json/JSONObject;

    move-result-object v3

    if-nez v3, :cond_0

    const/4 v3, -0x1

    .line 219
    invoke-virtual {v0, v1, v3}, Lcom/reandroid/arsc/array/SparseOffsetsArray;->setIdx(II)V

    goto :goto_1

    .line 222
    :cond_0
    const-string v4, "id"

    invoke-virtual {v3, v4}, Lcom/reandroid/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v4

    .line 223
    invoke-super {p0, v1}, Lcom/reandroid/arsc/array/OffsetBlockArray;->get(I)Lcom/reandroid/arsc/base/Block;

    move-result-object v5

    check-cast v5, Lcom/reandroid/arsc/value/Entry;

    .line 224
    invoke-virtual {v0, v1, v4}, Lcom/reandroid/arsc/array/SparseOffsetsArray;->setIdx(II)V

    .line 225
    invoke-virtual {v5, v3}, Lcom/reandroid/arsc/value/Entry;->fromJson(Lcom/reandroid/json/JSONObject;)V

    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method private mergeNonSparse(Lcom/reandroid/arsc/array/EntryArray;)V
    .locals 2

    .line 248
    invoke-virtual {p1}, Lcom/reandroid/arsc/array/EntryArray;->size()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/array/EntryArray;->ensureSize(I)V

    const/4 v0, 0x1

    .line 249
    invoke-virtual {p1, v0}, Lcom/reandroid/arsc/array/EntryArray;->iterator(Z)Ljava/util/Iterator;

    move-result-object p1

    .line 250
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 251
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/arsc/value/Entry;

    .line 252
    invoke-virtual {v0}, Lcom/reandroid/arsc/value/Entry;->getIndex()I

    move-result v1

    invoke-super {p0, v1}, Lcom/reandroid/arsc/array/OffsetBlockArray;->get(I)Lcom/reandroid/arsc/base/Block;

    move-result-object v1

    check-cast v1, Lcom/reandroid/arsc/value/Entry;

    .line 253
    invoke-virtual {v1, v0}, Lcom/reandroid/arsc/value/Entry;->merge(Lcom/reandroid/arsc/value/Entry;)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method private mergeSparse(Lcom/reandroid/arsc/array/EntryArray;)V
    .locals 2

    const/4 v0, 0x1

    .line 240
    invoke-virtual {p1, v0}, Lcom/reandroid/arsc/array/EntryArray;->iterator(Z)Ljava/util/Iterator;

    move-result-object p1

    .line 241
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 242
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/arsc/value/Entry;

    .line 243
    invoke-virtual {v0}, Lcom/reandroid/arsc/value/Entry;->getId()I

    move-result v1

    int-to-short v1, v1

    invoke-virtual {p0, v1}, Lcom/reandroid/arsc/array/EntryArray;->getOrCreate(S)Lcom/reandroid/arsc/value/Entry;

    move-result-object v1

    .line 244
    invoke-virtual {v1, v0}, Lcom/reandroid/arsc/value/Entry;->merge(Lcom/reandroid/arsc/value/Entry;)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method private updateHighestCount(I)V
    .locals 1

    .line 257
    const-class v0, Lcom/reandroid/arsc/container/SpecTypePair;

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/array/EntryArray;->getParentInstance(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/arsc/container/SpecTypePair;

    if-nez v0, :cond_0

    .line 259
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/array/EntryArray;->ensureSize(I)V

    return-void

    .line 262
    :cond_0
    invoke-virtual {v0}, Lcom/reandroid/arsc/container/SpecTypePair;->getHighestEntryCount()I

    move-result v0

    if-gt p1, v0, :cond_1

    move p1, v0

    .line 266
    :cond_1
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/array/EntryArray;->ensureSize(I)V

    return-void
.end method


# virtual methods
.method public destroy()V
    .locals 3

    .line 76
    invoke-virtual {p0}, Lcom/reandroid/arsc/array/EntryArray;->listItems()Ljava/lang/Iterable;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/reandroid/arsc/value/Entry;

    if-eqz v1, :cond_0

    const/4 v2, 0x1

    .line 78
    invoke-virtual {v1, v2}, Lcom/reandroid/arsc/value/Entry;->setNull(Z)V

    goto :goto_0

    .line 81
    :cond_1
    invoke-virtual {p0}, Lcom/reandroid/arsc/array/EntryArray;->clear()V

    return-void
.end method

.method public fromJson(Lcom/reandroid/json/JSONArray;)V
    .locals 1

    .line 186
    invoke-virtual {p0}, Lcom/reandroid/arsc/array/EntryArray;->clear()V

    .line 187
    invoke-virtual {p0}, Lcom/reandroid/arsc/array/EntryArray;->isSparse()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 188
    invoke-direct {p0, p1}, Lcom/reandroid/arsc/array/EntryArray;->fromJsonSparse(Lcom/reandroid/json/JSONArray;)V

    goto :goto_0

    .line 190
    :cond_0
    invoke-direct {p0, p1}, Lcom/reandroid/arsc/array/EntryArray;->fromJsonNonSparse(Lcom/reandroid/json/JSONArray;)V

    .line 192
    :goto_0
    invoke-virtual {p0}, Lcom/reandroid/arsc/array/EntryArray;->refreshCountAndStart()V

    return-void
.end method

.method public bridge synthetic fromJson(Lcom/reandroid/json/JSONItem;)V
    .locals 0

    .line 33
    check-cast p1, Lcom/reandroid/json/JSONArray;

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/array/EntryArray;->fromJson(Lcom/reandroid/json/JSONArray;)V

    return-void
.end method

.method public get(S)Lcom/reandroid/arsc/value/Entry;
    .locals 0

    .line 130
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/array/EntryArray;->getEntry(S)Lcom/reandroid/arsc/value/Entry;

    move-result-object p0

    return-object p0
.end method

.method public getEntry(I)Lcom/reandroid/arsc/value/Entry;
    .locals 0

    .line 136
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/array/EntryArray;->getEntryIndex(I)I

    move-result p1

    .line 137
    invoke-super {p0, p1}, Lcom/reandroid/arsc/array/OffsetBlockArray;->get(I)Lcom/reandroid/arsc/base/Block;

    move-result-object p0

    check-cast p0, Lcom/reandroid/arsc/value/Entry;

    return-object p0
.end method

.method public getEntry(Ljava/lang/String;)Lcom/reandroid/arsc/value/Entry;
    .locals 3

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return-object v0

    .line 146
    :cond_0
    const-class v1, Lcom/reandroid/arsc/chunk/TypeBlock;

    invoke-virtual {p0, v1}, Lcom/reandroid/arsc/array/EntryArray;->getParentInstance(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/reandroid/arsc/chunk/TypeBlock;

    if-nez v1, :cond_1

    return-object v0

    .line 150
    :cond_1
    invoke-virtual {v1}, Lcom/reandroid/arsc/chunk/TypeBlock;->getPackageBlock()Lcom/reandroid/arsc/chunk/PackageBlock;

    move-result-object v2

    if-nez v2, :cond_2

    return-object v0

    .line 155
    :cond_2
    invoke-virtual {v1}, Lcom/reandroid/arsc/chunk/TypeBlock;->getTypeName()Ljava/lang/String;

    move-result-object v1

    .line 154
    invoke-virtual {v2, v1, p1}, Lcom/reandroid/arsc/chunk/PackageBlock;->getEntries(Ljava/lang/String;Ljava/lang/String;)Ljava/util/Iterator;

    move-result-object p1

    .line 156
    :cond_3
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_4

    .line 157
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/reandroid/arsc/value/Entry;

    .line 158
    const-class v2, Lcom/reandroid/arsc/array/EntryArray;

    invoke-virtual {v1, v2}, Lcom/reandroid/arsc/value/Entry;->getParentInstance(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v2

    if-ne v2, p0, :cond_3

    return-object v1

    :cond_4
    return-object v0
.end method

.method public getEntry(S)Lcom/reandroid/arsc/value/Entry;
    .locals 1

    const v0, 0xffff

    and-int/2addr p1, v0

    .line 133
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/array/EntryArray;->getEntry(I)Lcom/reandroid/arsc/value/Entry;

    move-result-object p0

    return-object p0
.end method

.method public getEntryId(I)I
    .locals 1

    .line 59
    invoke-virtual {p0}, Lcom/reandroid/arsc/array/EntryArray;->getOffsetArray()Lcom/reandroid/arsc/array/OffsetArray;

    move-result-object p0

    .line 60
    instance-of v0, p0, Lcom/reandroid/arsc/array/SparseOffsetsArray;

    if-eqz v0, :cond_0

    .line 61
    check-cast p0, Lcom/reandroid/arsc/array/SparseOffsetsArray;

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/array/SparseOffsetsArray;->getIdx(I)I

    move-result p0

    return p0

    :cond_0
    return p1
.end method

.method public getEntryIndex(I)I
    .locals 1

    .line 66
    invoke-virtual {p0}, Lcom/reandroid/arsc/array/EntryArray;->getOffsetArray()Lcom/reandroid/arsc/array/OffsetArray;

    move-result-object p0

    .line 67
    instance-of v0, p0, Lcom/reandroid/arsc/array/SparseOffsetsArray;

    if-eqz v0, :cond_0

    .line 68
    check-cast p0, Lcom/reandroid/arsc/array/SparseOffsetsArray;

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/array/SparseOffsetsArray;->indexOf(I)I

    move-result p0

    return p0

    :cond_0
    return p1
.end method

.method public getHighestEntryId()I
    .locals 1

    .line 53
    invoke-virtual {p0}, Lcom/reandroid/arsc/array/EntryArray;->isSparse()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 54
    invoke-virtual {p0}, Lcom/reandroid/arsc/array/EntryArray;->getOffsetArray()Lcom/reandroid/arsc/array/OffsetArray;

    move-result-object p0

    check-cast p0, Lcom/reandroid/arsc/array/SparseOffsetsArray;

    invoke-virtual {p0}, Lcom/reandroid/arsc/array/SparseOffsetsArray;->getHighestId()I

    move-result p0

    return p0

    .line 56
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/arsc/array/EntryArray;->size()I

    move-result p0

    add-int/lit8 p0, p0, -0x1

    return p0
.end method

.method public getOrCreate(S)Lcom/reandroid/arsc/value/Entry;
    .locals 3

    const v0, 0xffff

    and-int/2addr p1, v0

    .line 106
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/array/EntryArray;->getEntry(I)Lcom/reandroid/arsc/value/Entry;

    move-result-object v0

    if-eqz v0, :cond_0

    return-object v0

    .line 110
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/arsc/array/EntryArray;->isSparse()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 113
    invoke-virtual {p0}, Lcom/reandroid/arsc/array/EntryArray;->size()I

    move-result v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    add-int/lit8 v1, p1, 0x1

    .line 117
    :goto_0
    invoke-direct {p0, v1}, Lcom/reandroid/arsc/array/EntryArray;->updateHighestCount(I)V

    if-nez v0, :cond_2

    .line 119
    invoke-virtual {p0}, Lcom/reandroid/arsc/array/EntryArray;->refreshCount()V

    .line 120
    invoke-super {p0, p1}, Lcom/reandroid/arsc/array/OffsetBlockArray;->get(I)Lcom/reandroid/arsc/base/Block;

    move-result-object p0

    check-cast p0, Lcom/reandroid/arsc/value/Entry;

    return-object p0

    .line 122
    :cond_2
    invoke-virtual {p0}, Lcom/reandroid/arsc/array/EntryArray;->getOffsetArray()Lcom/reandroid/arsc/array/OffsetArray;

    move-result-object v0

    check-cast v0, Lcom/reandroid/arsc/array/SparseOffsetsArray;

    .line 123
    invoke-virtual {p0}, Lcom/reandroid/arsc/array/EntryArray;->size()I

    move-result v2

    invoke-virtual {v0, v2}, Lcom/reandroid/arsc/array/SparseOffsetsArray;->ensureArraySize(I)V

    add-int/lit8 v1, v1, -0x1

    .line 125
    invoke-virtual {v0, v1, p1}, Lcom/reandroid/arsc/array/SparseOffsetsArray;->setIdx(II)V

    .line 126
    invoke-virtual {p0}, Lcom/reandroid/arsc/array/EntryArray;->refreshCount()V

    .line 127
    invoke-super {p0, v1}, Lcom/reandroid/arsc/array/OffsetBlockArray;->get(I)Lcom/reandroid/arsc/base/Block;

    move-result-object p0

    check-cast p0, Lcom/reandroid/arsc/value/Entry;

    return-object p0
.end method

.method public hasComplexEntry()Ljava/lang/Boolean;
    .locals 3

    const/4 v0, 0x1

    .line 84
    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/array/EntryArray;->iterator(Z)Ljava/util/Iterator;

    move-result-object p0

    .line 85
    :cond_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    .line 86
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/reandroid/arsc/value/Entry;

    .line 87
    invoke-virtual {v1}, Lcom/reandroid/arsc/value/Entry;->isComplex()Z

    move-result v2

    if-eqz v2, :cond_1

    .line 88
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0

    .line 90
    :cond_1
    invoke-virtual {v1}, Lcom/reandroid/arsc/value/Entry;->getResValue()Lcom/reandroid/arsc/value/ResValue;

    move-result-object v1

    .line 91
    invoke-virtual {v1}, Lcom/reandroid/arsc/value/ResValue;->getValueType()Lcom/reandroid/arsc/value/ValueType;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 92
    sget-object v2, Lcom/reandroid/arsc/value/ValueType;->REFERENCE:Lcom/reandroid/arsc/value/ValueType;

    if-eq v1, v2, :cond_0

    sget-object v2, Lcom/reandroid/arsc/value/ValueType;->NULL:Lcom/reandroid/arsc/value/ValueType;

    if-eq v1, v2, :cond_0

    const/4 p0, 0x0

    .line 96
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

    .line 101
    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/array/EntryArray;->iterator(Z)Ljava/util/Iterator;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p0

    xor-int/2addr p0, v0

    return p0
.end method

.method public isSparse()Z
    .locals 0

    .line 73
    invoke-super {p0}, Lcom/reandroid/arsc/array/OffsetBlockArray;->getOffsetArray()Lcom/reandroid/arsc/array/OffsetArray;

    move-result-object p0

    instance-of p0, p0, Lcom/reandroid/arsc/array/SparseOffsetsArray;

    return p0
.end method

.method public linkSpecStringsInternal(Lcom/reandroid/arsc/pool/SpecStringPool;)V
    .locals 1

    const/4 v0, 0x1

    .line 46
    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/array/EntryArray;->iterator(Z)Ljava/util/Iterator;

    move-result-object p0

    .line 47
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 48
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/arsc/value/Entry;

    .line 49
    invoke-virtual {v0, p1}, Lcom/reandroid/arsc/value/Entry;->linkSpecStringsInternal(Lcom/reandroid/arsc/pool/SpecStringPool;)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public linkTableStringsInternal(Lcom/reandroid/arsc/pool/TableStringPool;)V
    .locals 1

    const/4 v0, 0x1

    .line 39
    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/array/EntryArray;->iterator(Z)Ljava/util/Iterator;

    move-result-object p0

    .line 40
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 41
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/arsc/value/Entry;

    .line 42
    invoke-virtual {v0, p1}, Lcom/reandroid/arsc/value/Entry;->linkTableStringsInternal(Lcom/reandroid/arsc/pool/TableStringPool;)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public merge(Lcom/reandroid/arsc/array/EntryArray;)V
    .locals 1

    if-eqz p1, :cond_1

    if-eq p1, p0, :cond_1

    .line 229
    invoke-virtual {p1}, Lcom/reandroid/arsc/array/EntryArray;->isEmptyEntries()Z

    move-result v0

    if-nez v0, :cond_1

    .line 232
    invoke-virtual {p0}, Lcom/reandroid/arsc/array/EntryArray;->isSparse()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 233
    invoke-direct {p0, p1}, Lcom/reandroid/arsc/array/EntryArray;->mergeSparse(Lcom/reandroid/arsc/array/EntryArray;)V

    goto :goto_0

    .line 235
    :cond_0
    invoke-direct {p0, p1}, Lcom/reandroid/arsc/array/EntryArray;->mergeNonSparse(Lcom/reandroid/arsc/array/EntryArray;)V

    .line 237
    :goto_0
    invoke-virtual {p0}, Lcom/reandroid/arsc/array/EntryArray;->refreshCountAndStart()V

    :cond_1
    return-void
.end method

.method public bridge synthetic newInstance()Lcom/reandroid/arsc/base/Block;
    .locals 0

    .line 33
    invoke-virtual {p0}, Lcom/reandroid/arsc/array/EntryArray;->newInstance()Lcom/reandroid/arsc/value/Entry;

    move-result-object p0

    return-object p0
.end method

.method public newInstance()Lcom/reandroid/arsc/value/Entry;
    .locals 0

    .line 166
    new-instance p0, Lcom/reandroid/arsc/value/Entry;

    invoke-direct {p0}, Lcom/reandroid/arsc/value/Entry;-><init>()V

    return-object p0
.end method

.method public toJson()Lcom/reandroid/json/JSONArray;
    .locals 4

    .line 171
    new-instance v0, Lcom/reandroid/json/JSONArray;

    invoke-direct {v0}, Lcom/reandroid/json/JSONArray;-><init>()V

    const/4 v1, 0x1

    .line 173
    invoke-virtual {p0, v1}, Lcom/reandroid/arsc/array/EntryArray;->iterator(Z)Ljava/util/Iterator;

    move-result-object p0

    .line 174
    :cond_0
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 175
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/reandroid/arsc/value/Entry;

    .line 176
    invoke-virtual {v1}, Lcom/reandroid/arsc/value/Entry;->toJson()Lcom/reandroid/json/JSONObject;

    move-result-object v2

    if-eqz v2, :cond_0

    .line 178
    invoke-virtual {v1}, Lcom/reandroid/arsc/value/Entry;->getId()I

    move-result v1

    const-string v3, "id"

    invoke-virtual {v2, v3, v1}, Lcom/reandroid/json/JSONObject;->put(Ljava/lang/String;I)Lcom/reandroid/json/JSONObject;

    .line 179
    invoke-virtual {v0, v2}, Lcom/reandroid/json/JSONArray;->put(Ljava/lang/Object;)Lcom/reandroid/json/JSONArray;

    goto :goto_0

    :cond_1
    return-object v0
.end method

.method public bridge synthetic toJson()Lcom/reandroid/json/JSONItem;
    .locals 0

    .line 33
    invoke-virtual {p0}, Lcom/reandroid/arsc/array/EntryArray;->toJson()Lcom/reandroid/json/JSONArray;

    move-result-object p0

    return-object p0
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 270
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ": size="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Lcom/reandroid/arsc/array/EntryArray;->size()I

    move-result p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
