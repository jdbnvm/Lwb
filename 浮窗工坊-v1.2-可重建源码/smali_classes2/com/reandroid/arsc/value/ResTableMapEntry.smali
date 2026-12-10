.class public Lcom/reandroid/arsc/value/ResTableMapEntry;
.super Lcom/reandroid/arsc/value/CompoundEntry;
.source "ResTableMapEntry.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/reandroid/arsc/value/CompoundEntry<",
        "Lcom/reandroid/arsc/value/ResValueMap;",
        "Lcom/reandroid/arsc/array/ResValueMapArray;",
        ">;"
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 28
    new-instance v0, Lcom/reandroid/arsc/array/ResValueMapArray;

    invoke-direct {v0}, Lcom/reandroid/arsc/array/ResValueMapArray;-><init>()V

    invoke-direct {p0, v0}, Lcom/reandroid/arsc/value/CompoundEntry;-><init>(Lcom/reandroid/arsc/array/CompoundItemArray;)V

    return-void
.end method


# virtual methods
.method canMerge(Lcom/reandroid/arsc/value/TableEntry;)Z
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/arsc/value/TableEntry<",
            "**>;)Z"
        }
    .end annotation

    const/4 v0, 0x0

    if-eq p1, p0, :cond_1

    .line 122
    instance-of v1, p1, Lcom/reandroid/arsc/value/ResTableMapEntry;

    if-eqz v1, :cond_1

    .line 125
    check-cast p1, Lcom/reandroid/arsc/value/ResTableMapEntry;

    invoke-virtual {p1}, Lcom/reandroid/arsc/value/ResTableMapEntry;->getValue()Lcom/reandroid/arsc/base/Block;

    move-result-object p1

    check-cast p1, Lcom/reandroid/arsc/array/ResValueMapArray;

    .line 126
    invoke-virtual {p1}, Lcom/reandroid/arsc/array/ResValueMapArray;->size()I

    move-result p1

    if-nez p1, :cond_0

    return v0

    .line 129
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ResTableMapEntry;->getValue()Lcom/reandroid/arsc/base/Block;

    move-result-object p0

    check-cast p0, Lcom/reandroid/arsc/array/ResValueMapArray;

    invoke-virtual {p0}, Lcom/reandroid/arsc/array/ResValueMapArray;->size()I

    move-result p0

    if-nez p0, :cond_1

    const/4 p0, 0x1

    return p0

    :cond_1
    return v0
.end method

.method public isAllSameValueType()Lcom/reandroid/arsc/value/ValueType;
    .locals 4

    .line 102
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ResTableMapEntry;->getValue()Lcom/reandroid/arsc/base/Block;

    move-result-object p0

    check-cast p0, Lcom/reandroid/arsc/array/ResValueMapArray;

    invoke-virtual {p0}, Lcom/reandroid/arsc/array/ResValueMapArray;->iterator()Ljava/util/Iterator;

    move-result-object p0

    const/4 v0, 0x0

    move-object v1, v0

    .line 103
    :cond_0
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3

    .line 104
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/reandroid/arsc/value/ResValueMap;

    .line 105
    invoke-virtual {v2}, Lcom/reandroid/arsc/value/ResValueMap;->getValueType()Lcom/reandroid/arsc/value/ValueType;

    move-result-object v2

    if-nez v2, :cond_1

    return-object v0

    .line 109
    :cond_1
    sget-object v3, Lcom/reandroid/arsc/value/ValueType;->REFERENCE:Lcom/reandroid/arsc/value/ValueType;

    if-eq v2, v3, :cond_0

    if-nez v1, :cond_2

    move-object v1, v2

    goto :goto_0

    :cond_2
    if-eq v2, v1, :cond_0

    return-object v0

    :cond_3
    return-object v1
.end method

.method public isArray()Z
    .locals 4

    .line 66
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ResTableMapEntry;->getValue()Lcom/reandroid/arsc/base/Block;

    move-result-object v0

    check-cast v0, Lcom/reandroid/arsc/array/ResValueMapArray;

    invoke-virtual {v0}, Lcom/reandroid/arsc/array/ResValueMapArray;->size()I

    move-result v0

    .line 67
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ResTableMapEntry;->getValue()Lcom/reandroid/arsc/base/Block;

    move-result-object v1

    check-cast v1, Lcom/reandroid/arsc/array/ResValueMapArray;

    invoke-virtual {v1}, Lcom/reandroid/arsc/array/ResValueMapArray;->iterator()Ljava/util/Iterator;

    move-result-object v1

    .line 68
    :cond_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    const/4 v3, 0x0

    if-eqz v2, :cond_2

    .line 69
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/reandroid/arsc/value/ResValueMap;

    .line 70
    invoke-virtual {v2}, Lcom/reandroid/arsc/value/ResValueMap;->getArrayIndex()I

    move-result v2

    if-ltz v2, :cond_1

    if-le v2, v0, :cond_0

    :cond_1
    return v3

    :cond_2
    if-eqz v0, :cond_3

    const/4 p0, 0x1

    return p0

    .line 79
    :cond_3
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ResTableMapEntry;->getParentEntry()Lcom/reandroid/arsc/value/Entry;

    move-result-object p0

    if-nez p0, :cond_4

    return v3

    .line 83
    :cond_4
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/Entry;->getTypeName()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/reandroid/arsc/item/TypeString;->isTypeArray(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public isAttr()Z
    .locals 4

    .line 33
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ResTableMapEntry;->getValue()Lcom/reandroid/arsc/base/Block;

    move-result-object p0

    check-cast p0, Lcom/reandroid/arsc/array/ResValueMapArray;

    invoke-virtual {p0}, Lcom/reandroid/arsc/array/ResValueMapArray;->iterator()Ljava/util/Iterator;

    move-result-object p0

    const/4 v0, 0x0

    move v1, v0

    .line 34
    :cond_0
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3

    .line 35
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/reandroid/arsc/value/ResValueMap;

    .line 36
    invoke-virtual {v2}, Lcom/reandroid/arsc/value/ResValueMap;->getAttributeType()Lcom/reandroid/arsc/value/AttributeType;

    move-result-object v2

    if-eqz v2, :cond_1

    .line 37
    invoke-virtual {v2}, Lcom/reandroid/arsc/value/AttributeType;->isPlural()Z

    move-result v3

    if-eqz v3, :cond_1

    return v0

    .line 40
    :cond_1
    sget-object v3, Lcom/reandroid/arsc/value/AttributeType;->FORMATS:Lcom/reandroid/arsc/value/AttributeType;

    if-ne v2, v3, :cond_0

    if-eqz v1, :cond_2

    return v0

    :cond_2
    const/4 v1, 0x1

    goto :goto_0

    :cond_3
    return v1
.end method

.method public isPlural()Z
    .locals 4

    .line 50
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    .line 51
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ResTableMapEntry;->getValue()Lcom/reandroid/arsc/base/Block;

    move-result-object p0

    check-cast p0, Lcom/reandroid/arsc/array/ResValueMapArray;

    invoke-virtual {p0}, Lcom/reandroid/arsc/array/ResValueMapArray;->iterator()Ljava/util/Iterator;

    move-result-object p0

    .line 52
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_2

    .line 53
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/reandroid/arsc/value/ResValueMap;

    .line 54
    invoke-virtual {v1}, Lcom/reandroid/arsc/value/ResValueMap;->getAttributeType()Lcom/reandroid/arsc/value/AttributeType;

    move-result-object v1

    if-eqz v1, :cond_1

    .line 55
    invoke-virtual {v1}, Lcom/reandroid/arsc/value/AttributeType;->isPlural()Z

    move-result v3

    if-eqz v3, :cond_1

    .line 58
    invoke-interface {v0, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    return v2

    .line 61
    :cond_0
    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_1
    return v2

    .line 63
    :cond_2
    invoke-interface {v0}, Ljava/util/Set;->size()I

    move-result p0

    if-lez p0, :cond_3

    const/4 p0, 0x1

    return p0

    :cond_3
    return v2
.end method

.method public isStyle()Z
    .locals 1

    .line 86
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ResTableMapEntry;->getParentId()I

    move-result v0

    if-eqz v0, :cond_0

    const/4 p0, 0x1

    return p0

    .line 89
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ResTableMapEntry;->getParentEntry()Lcom/reandroid/arsc/value/Entry;

    move-result-object p0

    if-eqz p0, :cond_1

    .line 91
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/Entry;->getTypeName()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/reandroid/arsc/item/TypeString;->isTypeStyle(Ljava/lang/String;)Z

    move-result p0

    return p0

    :cond_1
    const/4 p0, 0x0

    return p0
.end method

.method public merge(Lcom/reandroid/arsc/value/TableEntry;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/arsc/value/TableEntry<",
            "**>;)V"
        }
    .end annotation

    if-eqz p1, :cond_0

    if-eq p1, p0, :cond_0

    .line 137
    check-cast p1, Lcom/reandroid/arsc/value/ResTableMapEntry;

    .line 138
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ResTableMapEntry;->getHeader()Lcom/reandroid/arsc/value/ValueHeader;

    move-result-object v0

    check-cast v0, Lcom/reandroid/arsc/value/EntryHeaderMap;

    invoke-virtual {p1}, Lcom/reandroid/arsc/value/ResTableMapEntry;->getHeader()Lcom/reandroid/arsc/value/ValueHeader;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/reandroid/arsc/value/EntryHeaderMap;->merge(Lcom/reandroid/arsc/value/ValueHeader;)V

    .line 139
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ResTableMapEntry;->getValue()Lcom/reandroid/arsc/base/Block;

    move-result-object v0

    check-cast v0, Lcom/reandroid/arsc/array/ResValueMapArray;

    invoke-virtual {p1}, Lcom/reandroid/arsc/value/ResTableMapEntry;->getValue()Lcom/reandroid/arsc/base/Block;

    move-result-object p1

    check-cast p1, Lcom/reandroid/arsc/array/CompoundItemArray;

    invoke-virtual {v0, p1}, Lcom/reandroid/arsc/array/ResValueMapArray;->merge(Lcom/reandroid/arsc/array/CompoundItemArray;)V

    .line 140
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ResTableMapEntry;->refresh()V

    :cond_0
    return-void
.end method

.method public mergeWithName(Lcom/reandroid/arsc/refactor/ResourceMergeOption;Lcom/reandroid/arsc/value/TableEntry;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/arsc/refactor/ResourceMergeOption;",
            "Lcom/reandroid/arsc/value/TableEntry<",
            "**>;)V"
        }
    .end annotation

    if-eqz p2, :cond_0

    if-eq p2, p0, :cond_0

    .line 147
    check-cast p2, Lcom/reandroid/arsc/value/ResTableMapEntry;

    .line 148
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ResTableMapEntry;->getHeader()Lcom/reandroid/arsc/value/ValueHeader;

    move-result-object v0

    check-cast v0, Lcom/reandroid/arsc/value/EntryHeaderMap;

    invoke-virtual {p2}, Lcom/reandroid/arsc/value/ResTableMapEntry;->getHeader()Lcom/reandroid/arsc/value/ValueHeader;

    move-result-object v1

    invoke-virtual {v0, p1, v1}, Lcom/reandroid/arsc/value/EntryHeaderMap;->mergeWithName(Lcom/reandroid/arsc/refactor/ResourceMergeOption;Lcom/reandroid/arsc/value/ValueHeader;)V

    .line 149
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ResTableMapEntry;->getValue()Lcom/reandroid/arsc/base/Block;

    move-result-object v0

    check-cast v0, Lcom/reandroid/arsc/array/ResValueMapArray;

    invoke-virtual {p2}, Lcom/reandroid/arsc/value/ResTableMapEntry;->getValue()Lcom/reandroid/arsc/base/Block;

    move-result-object p2

    check-cast p2, Lcom/reandroid/arsc/array/CompoundItemArray;

    invoke-virtual {v0, p1, p2}, Lcom/reandroid/arsc/array/ResValueMapArray;->mergeWithName(Lcom/reandroid/arsc/refactor/ResourceMergeOption;Lcom/reandroid/arsc/array/CompoundItemArray;)V

    .line 150
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ResTableMapEntry;->refresh()V

    :cond_0
    return-void
.end method

.method public sortIfStyle()V
    .locals 1

    .line 96
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ResTableMapEntry;->isStyle()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 97
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ResTableMapEntry;->getValue()Lcom/reandroid/arsc/base/Block;

    move-result-object p0

    check-cast p0, Lcom/reandroid/arsc/array/ResValueMapArray;

    invoke-virtual {p0}, Lcom/reandroid/arsc/array/ResValueMapArray;->sort()V

    :cond_0
    return-void
.end method
