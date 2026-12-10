.class public abstract Lcom/reandroid/arsc/value/CompoundEntry;
.super Lcom/reandroid/arsc/value/TableEntry;
.source "CompoundEntry.java"

# interfaces
.implements Ljava/lang/Iterable;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<ITEM:",
        "Lcom/reandroid/arsc/value/ResValueMap;",
        "ARRAY:",
        "Lcom/reandroid/arsc/array/CompoundItemArray<",
        "TITEM;>;>",
        "Lcom/reandroid/arsc/value/TableEntry<",
        "Lcom/reandroid/arsc/value/EntryHeaderMap;",
        "TARRAY;>;",
        "Ljava/lang/Iterable<",
        "TITEM;>;"
    }
.end annotation


# static fields
.field public static final NAME_values:Ljava/lang/String; = "values"


# direct methods
.method public constructor <init>(Lcom/reandroid/arsc/array/CompoundItemArray;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TARRAY;)V"
        }
    .end annotation

    .line 33
    new-instance v0, Lcom/reandroid/arsc/value/EntryHeaderMap;

    invoke-direct {v0}, Lcom/reandroid/arsc/value/EntryHeaderMap;-><init>()V

    invoke-direct {p0, v0, p1}, Lcom/reandroid/arsc/value/TableEntry;-><init>(Lcom/reandroid/arsc/value/ValueHeader;Lcom/reandroid/arsc/base/Block;)V

    return-void
.end method

.method static synthetic lambda$allValues$0(Lcom/reandroid/arsc/value/ResValueMap;)Lcom/reandroid/arsc/value/ValueItem;
    .locals 0

    return-object p0
.end method


# virtual methods
.method public allValues()Ljava/util/Iterator;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/arsc/value/ValueItem;",
            ">;"
        }
    .end annotation

    .line 38
    new-instance v0, Lcom/reandroid/utils/collection/ComputeIterator;

    invoke-virtual {p0}, Lcom/reandroid/arsc/value/CompoundEntry;->iterator()Ljava/util/Iterator;

    move-result-object p0

    new-instance v1, Lcom/reandroid/arsc/value/CompoundEntry$$ExternalSyntheticLambda0;

    invoke-direct {v1}, Lcom/reandroid/arsc/value/CompoundEntry$$ExternalSyntheticLambda0;-><init>()V

    invoke-direct {v0, p0, v1}, Lcom/reandroid/utils/collection/ComputeIterator;-><init>(Ljava/util/Iterator;Ljava/util/function/Function;)V

    return-object v0
.end method

.method public childesCount()I
    .locals 0

    .line 83
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/CompoundEntry;->getValue()Lcom/reandroid/arsc/base/Block;

    move-result-object p0

    check-cast p0, Lcom/reandroid/arsc/array/CompoundItemArray;

    invoke-virtual {p0}, Lcom/reandroid/arsc/array/CompoundItemArray;->size()I

    move-result p0

    return p0
.end method

.method public containsType(Lcom/reandroid/arsc/value/AttributeType;)Z
    .locals 0

    .line 54
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/CompoundEntry;->getValue()Lcom/reandroid/arsc/base/Block;

    move-result-object p0

    check-cast p0, Lcom/reandroid/arsc/array/CompoundItemArray;

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/array/CompoundItemArray;->containsType(Lcom/reandroid/arsc/value/AttributeType;)Z

    move-result p0

    return p0
.end method

.method public decodeParentId()Ljava/lang/String;
    .locals 2

    .line 67
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/CompoundEntry;->getParentId()I

    move-result v0

    if-nez v0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 72
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/CompoundEntry;->getPackageBlock()Lcom/reandroid/arsc/chunk/PackageBlock;

    move-result-object p0

    sget-object v1, Lcom/reandroid/arsc/value/ValueType;->REFERENCE:Lcom/reandroid/arsc/value/ValueType;

    .line 71
    invoke-static {p0, v1, v0}, Lcom/reandroid/arsc/coder/ValueCoder;->decodeReference(Lcom/reandroid/arsc/chunk/PackageBlock;Lcom/reandroid/arsc/value/ValueType;I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic fromJson(Lcom/reandroid/json/JSONItem;)V
    .locals 0

    .line 30
    check-cast p1, Lcom/reandroid/json/JSONObject;

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/value/CompoundEntry;->fromJson(Lcom/reandroid/json/JSONObject;)V

    return-void
.end method

.method public fromJson(Lcom/reandroid/json/JSONObject;)V
    .locals 2

    .line 138
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/CompoundEntry;->getHeader()Lcom/reandroid/arsc/value/ValueHeader;

    move-result-object v0

    check-cast v0, Lcom/reandroid/arsc/value/EntryHeaderMap;

    invoke-virtual {v0, p1}, Lcom/reandroid/arsc/value/EntryHeaderMap;->fromJson(Lcom/reandroid/json/JSONObject;)V

    .line 139
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/CompoundEntry;->getValue()Lcom/reandroid/arsc/base/Block;

    move-result-object v0

    check-cast v0, Lcom/reandroid/arsc/array/CompoundItemArray;

    const-string v1, "values"

    invoke-virtual {p1, v1}, Lcom/reandroid/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lcom/reandroid/json/JSONArray;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/reandroid/arsc/array/CompoundItemArray;->fromJson(Lcom/reandroid/json/JSONArray;)V

    .line 140
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/CompoundEntry;->refresh()V

    return-void
.end method

.method public getAttributeTypeFormats()[Lcom/reandroid/arsc/value/AttributeDataFormat;
    .locals 1

    .line 47
    sget-object v0, Lcom/reandroid/arsc/value/AttributeType;->FORMATS:Lcom/reandroid/arsc/value/AttributeType;

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/value/CompoundEntry;->getByType(Lcom/reandroid/arsc/value/AttributeType;)Lcom/reandroid/arsc/value/ResValueMap;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 49
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ResValueMap;->getAttributeTypeFormats()[Lcom/reandroid/arsc/value/AttributeDataFormat;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public getByType(Lcom/reandroid/arsc/value/AttributeType;)Lcom/reandroid/arsc/value/ResValueMap;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/arsc/value/AttributeType;",
            ")TITEM;"
        }
    .end annotation

    .line 57
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/CompoundEntry;->getValue()Lcom/reandroid/arsc/base/Block;

    move-result-object p0

    check-cast p0, Lcom/reandroid/arsc/array/CompoundItemArray;

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/array/CompoundItemArray;->getByType(Lcom/reandroid/arsc/value/AttributeType;)Lcom/reandroid/arsc/value/ResValueMap;

    move-result-object p0

    return-object p0
.end method

.method public getPackageBlock()Lcom/reandroid/arsc/chunk/PackageBlock;
    .locals 0

    .line 105
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/CompoundEntry;->getParentEntry()Lcom/reandroid/arsc/value/Entry;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 107
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/Entry;->getPackageBlock()Lcom/reandroid/arsc/chunk/PackageBlock;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public getParentId()I
    .locals 0

    .line 77
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/CompoundEntry;->getHeader()Lcom/reandroid/arsc/value/ValueHeader;

    move-result-object p0

    check-cast p0, Lcom/reandroid/arsc/value/EntryHeaderMap;

    invoke-virtual {p0}, Lcom/reandroid/arsc/value/EntryHeaderMap;->getParentId()I

    move-result p0

    return p0
.end method

.method public iterator()Ljava/util/Iterator;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "TITEM;>;"
        }
    .end annotation

    .line 42
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/CompoundEntry;->getValue()Lcom/reandroid/arsc/base/Block;

    move-result-object p0

    check-cast p0, Lcom/reandroid/arsc/array/CompoundItemArray;

    invoke-virtual {p0}, Lcom/reandroid/arsc/array/CompoundItemArray;->iterator()Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method linkTableStringsInternal(Lcom/reandroid/arsc/pool/TableStringPool;)V
    .locals 1

    .line 113
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/CompoundEntry;->listResValueMap()Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/arsc/value/ResValueMap;

    .line 114
    invoke-virtual {v0, p1}, Lcom/reandroid/arsc/value/ResValueMap;->linkTableStrings(Lcom/reandroid/arsc/pool/TableStringPool;)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public listResValueMap()Ljava/util/List;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "TITEM;>;"
        }
    .end annotation

    .line 63
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/CompoundEntry;->getValue()Lcom/reandroid/arsc/base/Block;

    move-result-object p0

    check-cast p0, Lcom/reandroid/arsc/array/CompoundItemArray;

    invoke-virtual {p0}, Lcom/reandroid/arsc/array/CompoundItemArray;->getChildes()Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method onHeaderLoaded(Lcom/reandroid/arsc/array/CompoundItemArray;Lcom/reandroid/arsc/value/EntryHeaderMap;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TARRAY;",
            "Lcom/reandroid/arsc/value/EntryHeaderMap;",
            ")V"
        }
    .end annotation

    .line 119
    invoke-virtual {p2}, Lcom/reandroid/arsc/value/EntryHeaderMap;->getValuesCount()I

    move-result p0

    invoke-virtual {p1, p0}, Lcom/reandroid/arsc/array/CompoundItemArray;->setSize(I)V

    return-void
.end method

.method bridge synthetic onHeaderLoaded(Lcom/reandroid/arsc/base/Block;Lcom/reandroid/arsc/value/ValueHeader;)V
    .locals 0

    .line 30
    check-cast p1, Lcom/reandroid/arsc/array/CompoundItemArray;

    check-cast p2, Lcom/reandroid/arsc/value/EntryHeaderMap;

    invoke-virtual {p0, p1, p2}, Lcom/reandroid/arsc/value/CompoundEntry;->onHeaderLoaded(Lcom/reandroid/arsc/array/CompoundItemArray;Lcom/reandroid/arsc/value/EntryHeaderMap;)V

    return-void
.end method

.method onRemoved()V
    .locals 1

    .line 124
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/CompoundEntry;->getHeader()Lcom/reandroid/arsc/value/ValueHeader;

    move-result-object v0

    check-cast v0, Lcom/reandroid/arsc/value/EntryHeaderMap;

    invoke-virtual {v0}, Lcom/reandroid/arsc/value/EntryHeaderMap;->onRemoved()V

    .line 125
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/CompoundEntry;->getValue()Lcom/reandroid/arsc/base/Block;

    move-result-object p0

    check-cast p0, Lcom/reandroid/arsc/array/CompoundItemArray;

    invoke-virtual {p0}, Lcom/reandroid/arsc/array/CompoundItemArray;->onRemoved()V

    return-void
.end method

.method public refresh()V
    .locals 1

    .line 60
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/CompoundEntry;->getHeader()Lcom/reandroid/arsc/value/ValueHeader;

    move-result-object v0

    check-cast v0, Lcom/reandroid/arsc/value/EntryHeaderMap;

    invoke-virtual {p0}, Lcom/reandroid/arsc/value/CompoundEntry;->getValue()Lcom/reandroid/arsc/base/Block;

    move-result-object p0

    check-cast p0, Lcom/reandroid/arsc/array/CompoundItemArray;

    invoke-virtual {p0}, Lcom/reandroid/arsc/array/CompoundItemArray;->size()I

    move-result p0

    invoke-virtual {v0, p0}, Lcom/reandroid/arsc/value/EntryHeaderMap;->setValuesCount(I)V

    return-void
.end method

.method public resolveParentId()Lcom/reandroid/arsc/model/ResourceEntry;
    .locals 3

    .line 90
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/CompoundEntry;->getParentId()I

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return-object v1

    .line 94
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/CompoundEntry;->getPackageBlock()Lcom/reandroid/arsc/chunk/PackageBlock;

    move-result-object p0

    if-nez p0, :cond_1

    return-object v1

    .line 98
    :cond_1
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/PackageBlock;->getTableBlock()Lcom/reandroid/arsc/chunk/TableBlock;

    move-result-object v2

    if-nez v2, :cond_2

    return-object v1

    .line 102
    :cond_2
    invoke-virtual {v2, p0, v0}, Lcom/reandroid/arsc/chunk/TableBlock;->getResource(Lcom/reandroid/arsc/chunk/PackageBlock;I)Lcom/reandroid/arsc/model/ResourceEntry;

    move-result-object p0

    return-object p0
.end method

.method public setParentId(I)V
    .locals 0

    .line 80
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/CompoundEntry;->getHeader()Lcom/reandroid/arsc/value/ValueHeader;

    move-result-object p0

    check-cast p0, Lcom/reandroid/arsc/value/EntryHeaderMap;

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/value/EntryHeaderMap;->setParentId(I)V

    return-void
.end method

.method public setValuesCount(I)V
    .locals 1

    .line 86
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/CompoundEntry;->getHeader()Lcom/reandroid/arsc/value/ValueHeader;

    move-result-object v0

    check-cast v0, Lcom/reandroid/arsc/value/EntryHeaderMap;

    invoke-virtual {v0, p1}, Lcom/reandroid/arsc/value/EntryHeaderMap;->setValuesCount(I)V

    .line 87
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/CompoundEntry;->getValue()Lcom/reandroid/arsc/base/Block;

    move-result-object p0

    check-cast p0, Lcom/reandroid/arsc/array/CompoundItemArray;

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/array/CompoundItemArray;->setSize(I)V

    return-void
.end method

.method public bridge synthetic toJson()Lcom/reandroid/json/JSONItem;
    .locals 0

    .line 30
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/CompoundEntry;->toJson()Lcom/reandroid/json/JSONObject;

    move-result-object p0

    return-object p0
.end method

.method public toJson()Lcom/reandroid/json/JSONObject;
    .locals 3

    .line 130
    new-instance v0, Lcom/reandroid/json/JSONObject;

    invoke-direct {v0}, Lcom/reandroid/json/JSONObject;-><init>()V

    .line 131
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/CompoundEntry;->getParentEntry()Lcom/reandroid/arsc/value/Entry;

    move-result-object v1

    invoke-virtual {v1}, Lcom/reandroid/arsc/value/Entry;->getId()I

    move-result v1

    const-string v2, "id"

    invoke-virtual {v0, v2, v1}, Lcom/reandroid/json/JSONObject;->put(Ljava/lang/String;I)Lcom/reandroid/json/JSONObject;

    .line 132
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/CompoundEntry;->getHeader()Lcom/reandroid/arsc/value/ValueHeader;

    move-result-object v1

    check-cast v1, Lcom/reandroid/arsc/value/EntryHeaderMap;

    invoke-virtual {v1, v0}, Lcom/reandroid/arsc/value/EntryHeaderMap;->toJson(Lcom/reandroid/json/JSONObject;)V

    .line 133
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/CompoundEntry;->getValue()Lcom/reandroid/arsc/base/Block;

    move-result-object p0

    check-cast p0, Lcom/reandroid/arsc/array/CompoundItemArray;

    invoke-virtual {p0}, Lcom/reandroid/arsc/array/CompoundItemArray;->toJson()Lcom/reandroid/json/JSONArray;

    move-result-object p0

    const-string v1, "values"

    invoke-virtual {v0, v1, p0}, Lcom/reandroid/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lcom/reandroid/json/JSONObject;

    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .locals 5

    .line 145
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 146
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/CompoundEntry;->getHeader()Lcom/reandroid/arsc/value/ValueHeader;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 147
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/CompoundEntry;->listResValueMap()Ljava/util/List;

    move-result-object p0

    .line 148
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v1

    const/4 v2, 0x4

    if-gt v1, v2, :cond_0

    move v2, v1

    :cond_0
    const/4 v3, 0x0

    :goto_0
    if-ge v3, v2, :cond_1

    .line 154
    const-string v4, "\n    "

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 155
    invoke-interface {p0, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_1
    if-lez v1, :cond_3

    if-eq v2, v1, :cond_2

    .line 159
    const-string p0, "\n    ..."

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 161
    :cond_2
    const-string p0, "\n   "

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 163
    :cond_3
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
