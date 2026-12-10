.class public abstract Lcom/reandroid/arsc/array/CompoundItemArray;
.super Lcom/reandroid/arsc/base/BlockArray;
.source "CompoundItemArray.java"

# interfaces
.implements Lcom/reandroid/json/JSONConvert;
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Lcom/reandroid/arsc/value/ResValueMap;",
        ">",
        "Lcom/reandroid/arsc/base/BlockArray<",
        "TT;>;",
        "Lcom/reandroid/json/JSONConvert<",
        "Lcom/reandroid/json/JSONArray;",
        ">;",
        "Ljava/util/Comparator<",
        "Lcom/reandroid/arsc/value/ResValueMap;",
        ">;"
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 34
    invoke-direct {p0}, Lcom/reandroid/arsc/base/BlockArray;-><init>()V

    return-void
.end method

.method private updateCountToHeader()V
    .locals 1

    .line 48
    const-class v0, Lcom/reandroid/arsc/value/ResTableMapEntry;

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/array/CompoundItemArray;->getParent(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/arsc/value/ResTableMapEntry;

    invoke-virtual {v0}, Lcom/reandroid/arsc/value/ResTableMapEntry;->getHeader()Lcom/reandroid/arsc/value/ValueHeader;

    move-result-object v0

    check-cast v0, Lcom/reandroid/arsc/value/EntryHeaderMap;

    invoke-virtual {p0}, Lcom/reandroid/arsc/array/CompoundItemArray;->size()I

    move-result p0

    invoke-virtual {v0, p0}, Lcom/reandroid/arsc/value/EntryHeaderMap;->setValuesCount(I)V

    return-void
.end method


# virtual methods
.method public clear()V
    .locals 0

    .line 117
    invoke-virtual {p0}, Lcom/reandroid/arsc/array/CompoundItemArray;->onRemoved()V

    .line 118
    invoke-super {p0}, Lcom/reandroid/arsc/base/BlockArray;->clear()V

    return-void
.end method

.method public compare(Lcom/reandroid/arsc/value/ResValueMap;Lcom/reandroid/arsc/value/ResValueMap;)I
    .locals 0

    if-ne p1, p2, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    if-nez p1, :cond_1

    const/4 p0, 0x1

    return p0

    .line 180
    :cond_1
    invoke-virtual {p1, p2}, Lcom/reandroid/arsc/value/ResValueMap;->compareTo(Lcom/reandroid/arsc/value/ResValueMap;)I

    move-result p0

    return p0
.end method

.method public bridge synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 0

    .line 30
    check-cast p1, Lcom/reandroid/arsc/value/ResValueMap;

    check-cast p2, Lcom/reandroid/arsc/value/ResValueMap;

    invoke-virtual {p0, p1, p2}, Lcom/reandroid/arsc/array/CompoundItemArray;->compare(Lcom/reandroid/arsc/value/ResValueMap;Lcom/reandroid/arsc/value/ResValueMap;)I

    move-result p0

    return p0
.end method

.method public containsType(Lcom/reandroid/arsc/value/AttributeType;)Z
    .locals 1

    .line 59
    invoke-virtual {p0}, Lcom/reandroid/arsc/array/CompoundItemArray;->iterator()Ljava/util/Iterator;

    move-result-object p0

    .line 60
    :cond_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 61
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/arsc/value/ResValueMap;

    .line 62
    invoke-virtual {v0}, Lcom/reandroid/arsc/value/ResValueMap;->getAttributeType()Lcom/reandroid/arsc/value/AttributeType;

    move-result-object v0

    if-ne p1, v0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_1
    const/4 p0, 0x0

    return p0
.end method

.method public bridge synthetic createNext()Lcom/reandroid/arsc/base/Block;
    .locals 0

    .line 30
    invoke-virtual {p0}, Lcom/reandroid/arsc/array/CompoundItemArray;->createNext()Lcom/reandroid/arsc/value/ResValueMap;

    move-result-object p0

    return-object p0
.end method

.method public createNext()Lcom/reandroid/arsc/value/ResValueMap;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TT;"
        }
    .end annotation

    .line 43
    invoke-super {p0}, Lcom/reandroid/arsc/base/BlockArray;->createNext()Lcom/reandroid/arsc/base/Block;

    move-result-object v0

    check-cast v0, Lcom/reandroid/arsc/value/ResValueMap;

    .line 44
    invoke-direct {p0}, Lcom/reandroid/arsc/array/CompoundItemArray;->updateCountToHeader()V

    return-object v0
.end method

.method public fromJson(Lcom/reandroid/json/JSONArray;)V
    .locals 4

    .line 137
    invoke-virtual {p0}, Lcom/reandroid/arsc/array/CompoundItemArray;->clear()V

    if-nez p1, :cond_0

    return-void

    .line 141
    :cond_0
    invoke-virtual {p1}, Lcom/reandroid/json/JSONArray;->length()I

    move-result v0

    .line 142
    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/array/CompoundItemArray;->ensureSize(I)V

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_1

    .line 144
    invoke-virtual {p0, v1}, Lcom/reandroid/arsc/array/CompoundItemArray;->get(I)Lcom/reandroid/arsc/base/Block;

    move-result-object v2

    check-cast v2, Lcom/reandroid/arsc/value/ResValueMap;

    invoke-virtual {p1, v1}, Lcom/reandroid/json/JSONArray;->getJSONObject(I)Lcom/reandroid/json/JSONObject;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/reandroid/arsc/value/ResValueMap;->fromJson(Lcom/reandroid/json/JSONObject;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 146
    :cond_1
    invoke-direct {p0}, Lcom/reandroid/arsc/array/CompoundItemArray;->updateCountToHeader()V

    return-void
.end method

.method public bridge synthetic fromJson(Lcom/reandroid/json/JSONItem;)V
    .locals 0

    .line 30
    check-cast p1, Lcom/reandroid/json/JSONArray;

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/array/CompoundItemArray;->fromJson(Lcom/reandroid/json/JSONArray;)V

    return-void
.end method

.method public getByName(I)Lcom/reandroid/arsc/value/ResValueMap;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)TT;"
        }
    .end annotation

    .line 93
    invoke-virtual {p0}, Lcom/reandroid/arsc/array/CompoundItemArray;->iterator()Ljava/util/Iterator;

    move-result-object p0

    .line 94
    :cond_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 95
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/arsc/value/ResValueMap;

    if-eqz v0, :cond_0

    .line 96
    invoke-virtual {v0}, Lcom/reandroid/arsc/value/ResValueMap;->getNameId()I

    move-result v1

    if-ne p1, v1, :cond_0

    return-object v0

    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method public getByType(Lcom/reandroid/arsc/value/AttributeType;)Lcom/reandroid/arsc/value/ResValueMap;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/arsc/value/AttributeType;",
            ")TT;"
        }
    .end annotation

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return-object v0

    .line 83
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/arsc/array/CompoundItemArray;->iterator()Ljava/util/Iterator;

    move-result-object p0

    .line 84
    :cond_1
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    .line 85
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/reandroid/arsc/value/ResValueMap;

    .line 86
    invoke-virtual {v1}, Lcom/reandroid/arsc/value/ResValueMap;->getAttributeType()Lcom/reandroid/arsc/value/AttributeType;

    move-result-object v2

    if-ne p1, v2, :cond_1

    return-object v1

    :cond_2
    return-object v0
.end method

.method public getFormats()[Lcom/reandroid/arsc/value/AttributeDataFormat;
    .locals 1

    .line 51
    sget-object v0, Lcom/reandroid/arsc/value/AttributeType;->FORMATS:Lcom/reandroid/arsc/value/AttributeType;

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/array/CompoundItemArray;->getByType(Lcom/reandroid/arsc/value/AttributeType;)Lcom/reandroid/arsc/value/ResValueMap;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 54
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ResValueMap;->getData()I

    move-result p0

    and-int/lit16 p0, p0, 0xff

    .line 53
    invoke-static {p0}, Lcom/reandroid/arsc/value/AttributeDataFormat;->decodeValueTypes(I)[Lcom/reandroid/arsc/value/AttributeDataFormat;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public getOrCreateType(Lcom/reandroid/arsc/value/AttributeType;)Lcom/reandroid/arsc/value/ResValueMap;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/arsc/value/AttributeType;",
            ")TT;"
        }
    .end annotation

    if-nez p1, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 72
    :cond_0
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/array/CompoundItemArray;->getByType(Lcom/reandroid/arsc/value/AttributeType;)Lcom/reandroid/arsc/value/ResValueMap;

    move-result-object v0

    if-nez v0, :cond_1

    .line 74
    invoke-virtual {p0}, Lcom/reandroid/arsc/array/CompoundItemArray;->createNext()Lcom/reandroid/arsc/value/ResValueMap;

    move-result-object p0

    .line 75
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/value/ResValueMap;->setAttributeType(Lcom/reandroid/arsc/value/AttributeType;)V

    return-object p0

    :cond_1
    return-object v0
.end method

.method public merge(Lcom/reandroid/arsc/array/CompoundItemArray;)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/arsc/array/CompoundItemArray<",
            "*>;)V"
        }
    .end annotation

    if-eqz p1, :cond_1

    if-eq p1, p0, :cond_1

    .line 152
    invoke-virtual {p0}, Lcom/reandroid/arsc/array/CompoundItemArray;->clear()V

    .line 153
    invoke-virtual {p1}, Lcom/reandroid/arsc/array/CompoundItemArray;->size()I

    move-result v0

    .line 154
    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/array/CompoundItemArray;->ensureSize(I)V

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_0

    .line 156
    invoke-virtual {p0, v1}, Lcom/reandroid/arsc/array/CompoundItemArray;->get(I)Lcom/reandroid/arsc/base/Block;

    move-result-object v2

    check-cast v2, Lcom/reandroid/arsc/value/ResValueMap;

    invoke-virtual {p1, v1}, Lcom/reandroid/arsc/array/CompoundItemArray;->get(I)Lcom/reandroid/arsc/base/Block;

    move-result-object v3

    check-cast v3, Lcom/reandroid/arsc/value/ValueItem;

    invoke-virtual {v2, v3}, Lcom/reandroid/arsc/value/ResValueMap;->merge(Lcom/reandroid/arsc/value/ValueItem;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 158
    :cond_0
    invoke-direct {p0}, Lcom/reandroid/arsc/array/CompoundItemArray;->updateCountToHeader()V

    :cond_1
    return-void
.end method

.method public mergeWithName(Lcom/reandroid/arsc/refactor/ResourceMergeOption;Lcom/reandroid/arsc/array/CompoundItemArray;)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/arsc/refactor/ResourceMergeOption;",
            "Lcom/reandroid/arsc/array/CompoundItemArray<",
            "*>;)V"
        }
    .end annotation

    if-eqz p2, :cond_1

    if-eq p2, p0, :cond_1

    .line 164
    invoke-virtual {p0}, Lcom/reandroid/arsc/array/CompoundItemArray;->clear()V

    .line 165
    invoke-virtual {p2}, Lcom/reandroid/arsc/array/CompoundItemArray;->size()I

    move-result v0

    .line 166
    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/array/CompoundItemArray;->ensureSize(I)V

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_0

    .line 168
    invoke-virtual {p0, v1}, Lcom/reandroid/arsc/array/CompoundItemArray;->get(I)Lcom/reandroid/arsc/base/Block;

    move-result-object v2

    check-cast v2, Lcom/reandroid/arsc/value/ResValueMap;

    invoke-virtual {p2, v1}, Lcom/reandroid/arsc/array/CompoundItemArray;->get(I)Lcom/reandroid/arsc/base/Block;

    move-result-object v3

    check-cast v3, Lcom/reandroid/arsc/value/ValueItem;

    invoke-virtual {v2, p1, v3}, Lcom/reandroid/arsc/value/ResValueMap;->mergeWithName(Lcom/reandroid/arsc/refactor/ResourceMergeOption;Lcom/reandroid/arsc/value/ValueItem;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 170
    :cond_0
    invoke-direct {p0}, Lcom/reandroid/arsc/array/CompoundItemArray;->updateCountToHeader()V

    :cond_1
    return-void
.end method

.method protected onPreRefresh()V
    .locals 0

    .line 104
    invoke-direct {p0}, Lcom/reandroid/arsc/array/CompoundItemArray;->updateCountToHeader()V

    return-void
.end method

.method protected onRefreshed()V
    .locals 0

    return-void
.end method

.method public onRemoved()V
    .locals 1

    .line 110
    invoke-virtual {p0}, Lcom/reandroid/arsc/array/CompoundItemArray;->iterator()Ljava/util/Iterator;

    move-result-object p0

    .line 111
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 112
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/arsc/value/ResValueMap;

    invoke-virtual {v0}, Lcom/reandroid/arsc/value/ResValueMap;->onRemoved()V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public sort()V
    .locals 0

    .line 38
    invoke-super {p0, p0}, Lcom/reandroid/arsc/base/BlockArray;->sort(Ljava/util/Comparator;)Z

    .line 39
    invoke-direct {p0}, Lcom/reandroid/arsc/array/CompoundItemArray;->updateCountToHeader()V

    return-void
.end method

.method public toJson()Lcom/reandroid/json/JSONArray;
    .locals 3

    .line 122
    new-instance v0, Lcom/reandroid/json/JSONArray;

    invoke-direct {v0}, Lcom/reandroid/json/JSONArray;-><init>()V

    .line 123
    invoke-virtual {p0}, Lcom/reandroid/arsc/array/CompoundItemArray;->isNull()Z

    move-result v1

    if-nez v1, :cond_0

    .line 126
    invoke-virtual {p0}, Lcom/reandroid/arsc/array/CompoundItemArray;->iterator()Ljava/util/Iterator;

    move-result-object p0

    const/4 v1, 0x0

    .line 128
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 129
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/reandroid/arsc/value/ResValueMap;

    .line 130
    invoke-virtual {v2}, Lcom/reandroid/arsc/value/ResValueMap;->toJson()Lcom/reandroid/json/JSONObject;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/reandroid/json/JSONArray;->put(ILjava/lang/Object;)Lcom/reandroid/json/JSONArray;

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-object v0
.end method

.method public bridge synthetic toJson()Lcom/reandroid/json/JSONItem;
    .locals 0

    .line 30
    invoke-virtual {p0}, Lcom/reandroid/arsc/array/CompoundItemArray;->toJson()Lcom/reandroid/json/JSONArray;

    move-result-object p0

    return-object p0
.end method
