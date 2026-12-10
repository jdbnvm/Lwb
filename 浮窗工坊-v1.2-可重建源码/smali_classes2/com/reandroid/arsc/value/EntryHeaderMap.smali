.class public Lcom/reandroid/arsc/value/EntryHeaderMap;
.super Lcom/reandroid/arsc/value/ValueHeader;
.source "EntryHeaderMap.java"


# static fields
.field private static final HEADER_SIZE_COMPLEX:S = 0x10s

.field public static final NAME_parent_id:Ljava/lang/String; = "parent_id"

.field private static final OFFSET_PARENT_ID:I = 0x8

.field private static final OFFSET_VALUE_COUNT:I = 0xc


# direct methods
.method public constructor <init>()V
    .locals 1

    const/16 v0, 0x10

    .line 26
    invoke-direct {p0, v0}, Lcom/reandroid/arsc/value/ValueHeader;-><init>(I)V

    const/4 v0, 0x1

    .line 27
    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/value/EntryHeaderMap;->setComplex(Z)V

    return-void
.end method


# virtual methods
.method public bridge synthetic fromJson(Lcom/reandroid/json/JSONItem;)V
    .locals 0

    .line 24
    check-cast p1, Lcom/reandroid/json/JSONObject;

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/value/EntryHeaderMap;->fromJson(Lcom/reandroid/json/JSONObject;)V

    return-void
.end method

.method public fromJson(Lcom/reandroid/json/JSONObject;)V
    .locals 2

    .line 98
    invoke-super {p0, p1}, Lcom/reandroid/arsc/value/ValueHeader;->fromJson(Lcom/reandroid/json/JSONObject;)V

    .line 99
    const-string v0, "is_complex"

    const/4 v1, 0x1

    invoke-virtual {p1, v0, v1}, Lcom/reandroid/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v0

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/value/EntryHeaderMap;->setComplex(Z)V

    .line 100
    const-string v0, "parent_id"

    invoke-virtual {p1, v0}, Lcom/reandroid/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/value/EntryHeaderMap;->setParentId(I)V

    return-void
.end method

.method public getParentId()I
    .locals 1

    .line 37
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/EntryHeaderMap;->getBytesInternal()[B

    move-result-object p0

    const/16 v0, 0x8

    invoke-static {p0, v0}, Lcom/reandroid/arsc/value/EntryHeaderMap;->getInteger([BI)I

    move-result p0

    return p0
.end method

.method public getValuesCount()I
    .locals 1

    .line 43
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/EntryHeaderMap;->getBytesInternal()[B

    move-result-object p0

    const/16 v0, 0xc

    invoke-static {p0, v0}, Lcom/reandroid/arsc/value/EntryHeaderMap;->getInteger([BI)I

    move-result p0

    return p0
.end method

.method public merge(Lcom/reandroid/arsc/value/ValueHeader;)V
    .locals 1

    if-eq p1, p0, :cond_0

    .line 51
    instance-of v0, p1, Lcom/reandroid/arsc/value/EntryHeaderMap;

    if-eqz v0, :cond_0

    .line 54
    invoke-super {p0, p1}, Lcom/reandroid/arsc/value/ValueHeader;->merge(Lcom/reandroid/arsc/value/ValueHeader;)V

    .line 55
    check-cast p1, Lcom/reandroid/arsc/value/EntryHeaderMap;

    .line 56
    invoke-virtual {p1}, Lcom/reandroid/arsc/value/EntryHeaderMap;->getParentId()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/value/EntryHeaderMap;->setParentId(I)V

    .line 57
    invoke-virtual {p1}, Lcom/reandroid/arsc/value/EntryHeaderMap;->getValuesCount()I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/value/EntryHeaderMap;->setValuesCount(I)V

    :cond_0
    return-void
.end method

.method public mergeWithName(Lcom/reandroid/arsc/refactor/ResourceMergeOption;Lcom/reandroid/arsc/value/ValueHeader;)V
    .locals 1

    if-eq p2, p0, :cond_3

    .line 62
    instance-of v0, p2, Lcom/reandroid/arsc/value/EntryHeaderMap;

    if-eqz v0, :cond_3

    .line 65
    invoke-super {p0, p2}, Lcom/reandroid/arsc/value/ValueHeader;->merge(Lcom/reandroid/arsc/value/ValueHeader;)V

    .line 66
    check-cast p2, Lcom/reandroid/arsc/value/EntryHeaderMap;

    .line 67
    invoke-virtual {p2}, Lcom/reandroid/arsc/value/EntryHeaderMap;->getValuesCount()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/value/EntryHeaderMap;->setValuesCount(I)V

    .line 69
    invoke-virtual {p2}, Lcom/reandroid/arsc/value/EntryHeaderMap;->resolveParentId()Lcom/reandroid/arsc/model/ResourceEntry;

    move-result-object v0

    if-nez v0, :cond_0

    .line 71
    invoke-virtual {p2}, Lcom/reandroid/arsc/value/EntryHeaderMap;->getParentId()I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/value/EntryHeaderMap;->setParentId(I)V

    return-void

    .line 74
    :cond_0
    invoke-virtual {v0, p2}, Lcom/reandroid/arsc/model/ResourceEntry;->isContext(Lcom/reandroid/arsc/base/Block;)Z

    move-result p2

    if-eqz p2, :cond_2

    .line 75
    const-class p2, Lcom/reandroid/arsc/chunk/PackageBlock;

    invoke-virtual {p0, p2}, Lcom/reandroid/arsc/value/EntryHeaderMap;->getParentInstance(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/reandroid/arsc/chunk/PackageBlock;

    .line 76
    invoke-virtual {p2, p1, v0}, Lcom/reandroid/arsc/chunk/PackageBlock;->mergeWithName(Lcom/reandroid/arsc/refactor/ResourceMergeOption;Lcom/reandroid/arsc/model/ResourceEntry;)Lcom/reandroid/arsc/model/ResourceEntry;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 78
    invoke-virtual {p1}, Lcom/reandroid/arsc/model/ResourceEntry;->getResourceId()I

    move-result p1

    goto :goto_0

    :cond_1
    const/4 p1, 0x0

    goto :goto_0

    .line 81
    :cond_2
    invoke-virtual {v0}, Lcom/reandroid/arsc/model/ResourceEntry;->getResourceId()I

    move-result p1

    .line 83
    :goto_0
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/value/EntryHeaderMap;->setParentId(I)V

    :cond_3
    return-void
.end method

.method public resolveParentId()Lcom/reandroid/arsc/model/ResourceEntry;
    .locals 1

    .line 30
    const-class v0, Lcom/reandroid/arsc/value/Entry;

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/value/EntryHeaderMap;->getParentInstance(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/arsc/value/Entry;

    if-eqz v0, :cond_0

    .line 32
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/EntryHeaderMap;->getParentId()I

    move-result p0

    invoke-virtual {v0, p0}, Lcom/reandroid/arsc/value/Entry;->resolve(I)Lcom/reandroid/arsc/model/ResourceEntry;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public setParentId(I)V
    .locals 1

    .line 40
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/EntryHeaderMap;->getBytesInternal()[B

    move-result-object p0

    const/16 v0, 0x8

    invoke-static {p0, v0, p1}, Lcom/reandroid/arsc/value/EntryHeaderMap;->putInteger([BII)V

    return-void
.end method

.method public setValuesCount(I)V
    .locals 1

    .line 46
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/EntryHeaderMap;->getBytesInternal()[B

    move-result-object p0

    const/16 v0, 0xc

    invoke-static {p0, v0, p1}, Lcom/reandroid/arsc/value/EntryHeaderMap;->putInteger([BII)V

    return-void
.end method

.method public toJson(Lcom/reandroid/json/JSONObject;)V
    .locals 2

    .line 89
    invoke-super {p0, p1}, Lcom/reandroid/arsc/value/ValueHeader;->toJson(Lcom/reandroid/json/JSONObject;)V

    .line 90
    const-string v0, "is_complex"

    const/4 v1, 0x1

    invoke-virtual {p1, v0, v1}, Lcom/reandroid/json/JSONObject;->put(Ljava/lang/String;Z)Lcom/reandroid/json/JSONObject;

    .line 91
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/EntryHeaderMap;->getParentId()I

    move-result p0

    if-eqz p0, :cond_0

    .line 93
    const-string v0, "parent_id"

    invoke-virtual {p1, v0, p0}, Lcom/reandroid/json/JSONObject;->put(Ljava/lang/String;I)Lcom/reandroid/json/JSONObject;

    :cond_0
    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 4

    .line 104
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/EntryHeaderMap;->isNull()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 105
    const-string p0, "null"

    return-object p0

    .line 107
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 108
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/EntryHeaderMap;->getSize()I

    move-result v1

    .line 109
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/EntryHeaderMap;->readSize()I

    move-result v2

    const/16 v3, 0x10

    if-eq v1, v3, :cond_1

    .line 111
    const-string v3, "size="

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    :cond_1
    if-eq v1, v2, :cond_2

    .line 114
    const-string v1, ", readSize="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 116
    :cond_2
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/EntryHeaderMap;->isComplex()Z

    move-result v1

    if-eqz v1, :cond_3

    .line 117
    const-string v1, " complex"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 119
    :cond_3
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/EntryHeaderMap;->isPublic()Z

    move-result v1

    if-eqz v1, :cond_4

    .line 120
    const-string v1, ", public"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 122
    :cond_4
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/EntryHeaderMap;->isWeak()Z

    move-result v1

    if-eqz v1, :cond_5

    .line 123
    const-string v1, ", weak"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 125
    :cond_5
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/EntryHeaderMap;->getName()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_6

    .line 127
    const-string v2, ", name="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 129
    :cond_6
    const-string v1, ", key="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p0}, Lcom/reandroid/arsc/value/EntryHeaderMap;->getKey()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 131
    :goto_0
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/EntryHeaderMap;->getParentId()I

    move-result v1

    if-eqz v1, :cond_7

    .line 133
    const-string v1, ", parentId="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 134
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/EntryHeaderMap;->getParentId()I

    move-result v1

    invoke-static {v1}, Lcom/reandroid/utils/HexUtil;->toHex8(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 136
    :cond_7
    const-string v1, ", count="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p0}, Lcom/reandroid/arsc/value/EntryHeaderMap;->getValuesCount()I

    move-result p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 137
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
