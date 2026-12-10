.class public Lcom/reandroid/dex/id/MethodId;
.super Lcom/reandroid/dex/id/IdItem;
.source "MethodId.java"

# interfaces
.implements Ljava/lang/Comparable;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/reandroid/dex/id/IdItem;",
        "Ljava/lang/Comparable<",
        "Lcom/reandroid/dex/id/MethodId;",
        ">;"
    }
.end annotation


# static fields
.field private static final SIZE:I = 0x8


# instance fields
.field private final defining:Lcom/reandroid/dex/reference/IdItemIndirectReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/reference/IdItemIndirectReference<",
            "Lcom/reandroid/dex/id/TypeId;",
            ">;"
        }
    .end annotation
.end field

.field private final nameReference:Lcom/reandroid/dex/reference/IndirectStringReference;

.field private final proto:Lcom/reandroid/dex/reference/IdItemIndirectReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/reference/IdItemIndirectReference<",
            "Lcom/reandroid/dex/id/ProtoId;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 4

    const/16 v0, 0x8

    .line 44
    invoke-direct {p0, v0}, Lcom/reandroid/dex/id/IdItem;-><init>(I)V

    .line 45
    new-instance v0, Lcom/reandroid/dex/reference/IdItemIndirectShortReference;

    sget-object v1, Lcom/reandroid/dex/sections/SectionType;->TYPE_ID:Lcom/reandroid/dex/sections/SectionType;

    const/4 v2, 0x0

    sget v3, Lcom/reandroid/dex/id/MethodId;->USAGE_METHOD:I

    invoke-direct {v0, v1, p0, v2, v3}, Lcom/reandroid/dex/reference/IdItemIndirectShortReference;-><init>(Lcom/reandroid/dex/sections/SectionType;Lcom/reandroid/dex/common/SectionItem;II)V

    iput-object v0, p0, Lcom/reandroid/dex/id/MethodId;->defining:Lcom/reandroid/dex/reference/IdItemIndirectReference;

    .line 46
    new-instance v0, Lcom/reandroid/dex/reference/IdItemIndirectShortReference;

    sget-object v1, Lcom/reandroid/dex/sections/SectionType;->PROTO_ID:Lcom/reandroid/dex/sections/SectionType;

    const/4 v2, 0x2

    sget v3, Lcom/reandroid/dex/id/MethodId;->USAGE_METHOD:I

    invoke-direct {v0, v1, p0, v2, v3}, Lcom/reandroid/dex/reference/IdItemIndirectShortReference;-><init>(Lcom/reandroid/dex/sections/SectionType;Lcom/reandroid/dex/common/SectionItem;II)V

    iput-object v0, p0, Lcom/reandroid/dex/id/MethodId;->proto:Lcom/reandroid/dex/reference/IdItemIndirectReference;

    .line 47
    new-instance v0, Lcom/reandroid/dex/reference/IndirectStringReference;

    const/4 v1, 0x4

    sget v2, Lcom/reandroid/dex/id/StringId;->USAGE_METHOD_NAME:I

    invoke-direct {v0, p0, v1, v2}, Lcom/reandroid/dex/reference/IndirectStringReference;-><init>(Lcom/reandroid/dex/common/SectionItem;II)V

    iput-object v0, p0, Lcom/reandroid/dex/id/MethodId;->nameReference:Lcom/reandroid/dex/reference/IndirectStringReference;

    return-void
.end method

.method public static equals(Lcom/reandroid/dex/id/MethodId;Lcom/reandroid/dex/id/MethodId;)Z
    .locals 1

    const/4 v0, 0x0

    .line 207
    invoke-static {v0, p0, p1}, Lcom/reandroid/dex/id/MethodId;->equals(ZLcom/reandroid/dex/id/MethodId;Lcom/reandroid/dex/id/MethodId;)Z

    move-result p0

    return p0
.end method

.method public static equals(ZLcom/reandroid/dex/id/MethodId;Lcom/reandroid/dex/id/MethodId;)Z
    .locals 3

    if-ne p1, p2, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 v0, 0x0

    if-nez p1, :cond_1

    return v0

    .line 216
    :cond_1
    invoke-virtual {p1}, Lcom/reandroid/dex/id/MethodId;->getNameReference()Lcom/reandroid/dex/reference/IndirectStringReference;

    move-result-object v1

    invoke-virtual {p2}, Lcom/reandroid/dex/id/MethodId;->getNameReference()Lcom/reandroid/dex/reference/IndirectStringReference;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/reandroid/dex/reference/IndirectStringReference;->equals(Lcom/reandroid/dex/reference/IndirectStringReference;Lcom/reandroid/dex/reference/IndirectStringReference;)Z

    move-result v1

    if-nez v1, :cond_2

    return v0

    :cond_2
    if-nez p0, :cond_3

    .line 220
    invoke-virtual {p1}, Lcom/reandroid/dex/id/MethodId;->getDefiningId()Lcom/reandroid/dex/id/TypeId;

    move-result-object p0

    invoke-virtual {p2}, Lcom/reandroid/dex/id/MethodId;->getDefiningId()Lcom/reandroid/dex/id/TypeId;

    move-result-object v1

    invoke-static {p0, v1}, Lcom/reandroid/dex/id/TypeId;->equals(Lcom/reandroid/dex/id/TypeId;Lcom/reandroid/dex/id/TypeId;)Z

    move-result p0

    if-nez p0, :cond_3

    return v0

    .line 224
    :cond_3
    invoke-virtual {p1}, Lcom/reandroid/dex/id/MethodId;->getParameterTypes()Lcom/reandroid/dex/data/TypeList;

    move-result-object p0

    invoke-virtual {p2}, Lcom/reandroid/dex/id/MethodId;->getParameterTypes()Lcom/reandroid/dex/data/TypeList;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/reandroid/utils/ObjectsUtil;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    return p0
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

    .line 174
    invoke-virtual {p0, p1, v0}, Lcom/reandroid/dex/id/MethodId;->append(Lcom/reandroid/dex/smali/SmaliWriter;Z)V

    return-void
.end method

.method public append(Lcom/reandroid/dex/smali/SmaliWriter;Z)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    if-eqz p2, :cond_0

    .line 178
    invoke-virtual {p0}, Lcom/reandroid/dex/id/MethodId;->getDefiningId()Lcom/reandroid/dex/id/TypeId;

    move-result-object p2

    invoke-virtual {p2, p1}, Lcom/reandroid/dex/id/TypeId;->append(Lcom/reandroid/dex/smali/SmaliWriter;)V

    .line 179
    const-string p2, "->"

    invoke-virtual {p1, p2}, Lcom/reandroid/dex/smali/SmaliWriter;->append(Ljava/lang/CharSequence;)Lcom/reandroid/dex/smali/SmaliWriter;

    .line 181
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/dex/id/MethodId;->getName()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/reandroid/dex/smali/SmaliWriter;->append(Ljava/lang/CharSequence;)Lcom/reandroid/dex/smali/SmaliWriter;

    .line 182
    invoke-virtual {p0}, Lcom/reandroid/dex/id/MethodId;->getProtoId()Lcom/reandroid/dex/id/ProtoId;

    move-result-object p0

    invoke-virtual {p1, p0}, Lcom/reandroid/dex/smali/SmaliWriter;->appendRequired(Lcom/reandroid/dex/smali/SmaliFormat;)V

    return-void
.end method

.method cacheItems()V
    .locals 1

    .line 167
    iget-object v0, p0, Lcom/reandroid/dex/id/MethodId;->defining:Lcom/reandroid/dex/reference/IdItemIndirectReference;

    invoke-virtual {v0}, Lcom/reandroid/dex/reference/IdItemIndirectReference;->pullItem()V

    .line 168
    iget-object v0, p0, Lcom/reandroid/dex/id/MethodId;->proto:Lcom/reandroid/dex/reference/IdItemIndirectReference;

    invoke-virtual {v0}, Lcom/reandroid/dex/reference/IdItemIndirectReference;->pullItem()V

    .line 169
    iget-object p0, p0, Lcom/reandroid/dex/id/MethodId;->nameReference:Lcom/reandroid/dex/reference/IndirectStringReference;

    invoke-virtual {p0}, Lcom/reandroid/dex/reference/IndirectStringReference;->pullItem()V

    return-void
.end method

.method public compareTo(Lcom/reandroid/dex/id/MethodId;)I
    .locals 2

    if-nez p1, :cond_0

    const/4 p0, -0x1

    return p0

    .line 190
    :cond_0
    iget-object v0, p0, Lcom/reandroid/dex/id/MethodId;->defining:Lcom/reandroid/dex/reference/IdItemIndirectReference;

    iget-object v1, p1, Lcom/reandroid/dex/id/MethodId;->defining:Lcom/reandroid/dex/reference/IdItemIndirectReference;

    invoke-virtual {v0, v1}, Lcom/reandroid/dex/reference/IdItemIndirectReference;->compareTo(Lcom/reandroid/dex/reference/IdReference;)I

    move-result v0

    if-eqz v0, :cond_1

    return v0

    .line 194
    :cond_1
    iget-object v0, p0, Lcom/reandroid/dex/id/MethodId;->nameReference:Lcom/reandroid/dex/reference/IndirectStringReference;

    iget-object v1, p1, Lcom/reandroid/dex/id/MethodId;->nameReference:Lcom/reandroid/dex/reference/IndirectStringReference;

    invoke-virtual {v0, v1}, Lcom/reandroid/dex/reference/IndirectStringReference;->compareTo(Lcom/reandroid/dex/reference/IdReference;)I

    move-result v0

    if-eqz v0, :cond_2

    return v0

    .line 198
    :cond_2
    iget-object p0, p0, Lcom/reandroid/dex/id/MethodId;->proto:Lcom/reandroid/dex/reference/IdItemIndirectReference;

    iget-object p1, p1, Lcom/reandroid/dex/id/MethodId;->proto:Lcom/reandroid/dex/reference/IdItemIndirectReference;

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/reference/IdItemIndirectReference;->compareTo(Lcom/reandroid/dex/reference/IdReference;)I

    move-result p0

    return p0
.end method

.method public bridge synthetic compareTo(Ljava/lang/Object;)I
    .locals 0

    .line 37
    check-cast p1, Lcom/reandroid/dex/id/MethodId;

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/id/MethodId;->compareTo(Lcom/reandroid/dex/id/MethodId;)I

    move-result p0

    return p0
.end method

.method public getDefining()Lcom/reandroid/dex/key/TypeKey;
    .locals 0

    .line 82
    iget-object p0, p0, Lcom/reandroid/dex/id/MethodId;->defining:Lcom/reandroid/dex/reference/IdItemIndirectReference;

    invoke-virtual {p0}, Lcom/reandroid/dex/reference/IdItemIndirectReference;->getKey()Lcom/reandroid/dex/key/Key;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/key/TypeKey;

    return-object p0
.end method

.method public getDefiningId()Lcom/reandroid/dex/id/TypeId;
    .locals 0

    .line 85
    iget-object p0, p0, Lcom/reandroid/dex/id/MethodId;->defining:Lcom/reandroid/dex/reference/IdItemIndirectReference;

    invoke-virtual {p0}, Lcom/reandroid/dex/reference/IdItemIndirectReference;->getItem()Lcom/reandroid/dex/id/IdItem;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/id/TypeId;

    return-object p0
.end method

.method public bridge synthetic getKey()Lcom/reandroid/dex/key/Key;
    .locals 0

    .line 37
    invoke-virtual {p0}, Lcom/reandroid/dex/id/MethodId;->getKey()Lcom/reandroid/dex/key/MethodKey;

    move-result-object p0

    return-object p0
.end method

.method public getKey()Lcom/reandroid/dex/key/MethodKey;
    .locals 5

    .line 136
    invoke-virtual {p0}, Lcom/reandroid/dex/id/MethodId;->getDefining()Lcom/reandroid/dex/key/TypeKey;

    move-result-object v0

    .line 137
    invoke-virtual {p0}, Lcom/reandroid/dex/id/MethodId;->getNameKey()Lcom/reandroid/dex/key/StringKey;

    move-result-object v1

    .line 138
    invoke-virtual {p0}, Lcom/reandroid/dex/id/MethodId;->getProto()Lcom/reandroid/dex/key/ProtoKey;

    move-result-object v2

    .line 139
    invoke-virtual {p0}, Lcom/reandroid/dex/id/MethodId;->getLastKey()Lcom/reandroid/dex/key/Key;

    move-result-object v3

    check-cast v3, Lcom/reandroid/dex/key/MethodKey;

    if-eqz v3, :cond_0

    .line 140
    invoke-virtual {v3, v0, v1, v2}, Lcom/reandroid/dex/key/MethodKey;->equals(Lcom/reandroid/dex/key/TypeKey;Lcom/reandroid/dex/key/StringKey;Lcom/reandroid/dex/key/ProtoKey;)Z

    move-result v4

    if-eqz v4, :cond_0

    return-object v3

    .line 143
    :cond_0
    invoke-static {v0, v1, v2}, Lcom/reandroid/dex/key/MethodKey;->create(Lcom/reandroid/dex/key/TypeKey;Lcom/reandroid/dex/key/StringKey;Lcom/reandroid/dex/key/ProtoKey;)Lcom/reandroid/dex/key/MethodKey;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/id/MethodId;->checkKey(Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/Key;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/key/MethodKey;

    return-object p0
.end method

.method public getName()Ljava/lang/String;
    .locals 0

    .line 60
    iget-object p0, p0, Lcom/reandroid/dex/id/MethodId;->nameReference:Lcom/reandroid/dex/reference/IndirectStringReference;

    invoke-virtual {p0}, Lcom/reandroid/dex/reference/IndirectStringReference;->getString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getNameKey()Lcom/reandroid/dex/key/StringKey;
    .locals 0

    .line 66
    iget-object p0, p0, Lcom/reandroid/dex/id/MethodId;->nameReference:Lcom/reandroid/dex/reference/IndirectStringReference;

    invoke-virtual {p0}, Lcom/reandroid/dex/reference/IndirectStringReference;->getKey()Lcom/reandroid/dex/key/StringKey;

    move-result-object p0

    return-object p0
.end method

.method getNameReference()Lcom/reandroid/dex/reference/IndirectStringReference;
    .locals 0

    .line 78
    iget-object p0, p0, Lcom/reandroid/dex/id/MethodId;->nameReference:Lcom/reandroid/dex/reference/IndirectStringReference;

    return-object p0
.end method

.method public getParameterRegistersCount()I
    .locals 0

    .line 95
    invoke-virtual {p0}, Lcom/reandroid/dex/id/MethodId;->getProtoId()Lcom/reandroid/dex/id/ProtoId;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 97
    invoke-virtual {p0}, Lcom/reandroid/dex/id/ProtoId;->getParameterRegistersCount()I

    move-result p0

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public getParameterTypes()Lcom/reandroid/dex/data/TypeList;
    .locals 0

    .line 109
    invoke-virtual {p0}, Lcom/reandroid/dex/id/MethodId;->getProtoId()Lcom/reandroid/dex/id/ProtoId;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 111
    invoke-virtual {p0}, Lcom/reandroid/dex/id/ProtoId;->getTypeList()Lcom/reandroid/dex/data/TypeList;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public getParameters()Lcom/reandroid/dex/key/TypeListKey;
    .locals 0

    .line 102
    invoke-virtual {p0}, Lcom/reandroid/dex/id/MethodId;->getProtoId()Lcom/reandroid/dex/id/ProtoId;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 104
    invoke-virtual {p0}, Lcom/reandroid/dex/id/ProtoId;->getParameters()Lcom/reandroid/dex/key/TypeListKey;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public getParametersCount()I
    .locals 0

    .line 88
    invoke-virtual {p0}, Lcom/reandroid/dex/id/MethodId;->getProtoId()Lcom/reandroid/dex/id/ProtoId;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 90
    invoke-virtual {p0}, Lcom/reandroid/dex/id/ProtoId;->getParametersCount()I

    move-result p0

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public getProto()Lcom/reandroid/dex/key/ProtoKey;
    .locals 0

    .line 119
    iget-object p0, p0, Lcom/reandroid/dex/id/MethodId;->proto:Lcom/reandroid/dex/reference/IdItemIndirectReference;

    invoke-virtual {p0}, Lcom/reandroid/dex/reference/IdItemIndirectReference;->getKey()Lcom/reandroid/dex/key/Key;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/key/ProtoKey;

    return-object p0
.end method

.method public getProtoId()Lcom/reandroid/dex/id/ProtoId;
    .locals 0

    .line 116
    iget-object p0, p0, Lcom/reandroid/dex/id/MethodId;->proto:Lcom/reandroid/dex/reference/IdItemIndirectReference;

    invoke-virtual {p0}, Lcom/reandroid/dex/reference/IdItemIndirectReference;->getItem()Lcom/reandroid/dex/id/IdItem;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/id/ProtoId;

    return-object p0
.end method

.method public getReturnType()Lcom/reandroid/dex/key/TypeKey;
    .locals 0

    .line 123
    invoke-virtual {p0}, Lcom/reandroid/dex/id/MethodId;->getProtoId()Lcom/reandroid/dex/id/ProtoId;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 125
    invoke-virtual {p0}, Lcom/reandroid/dex/id/ProtoId;->getReturnType()Lcom/reandroid/dex/key/TypeKey;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public getSectionType()Lcom/reandroid/dex/sections/SectionType;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/reandroid/dex/sections/SectionType<",
            "Lcom/reandroid/dex/id/MethodId;",
            ">;"
        }
    .end annotation

    .line 132
    sget-object p0, Lcom/reandroid/dex/sections/SectionType;->METHOD_ID:Lcom/reandroid/dex/sections/SectionType;

    return-object p0
.end method

.method public refresh()V
    .locals 1

    .line 161
    iget-object v0, p0, Lcom/reandroid/dex/id/MethodId;->defining:Lcom/reandroid/dex/reference/IdItemIndirectReference;

    invoke-virtual {v0}, Lcom/reandroid/dex/reference/IdItemIndirectReference;->refresh()V

    .line 162
    iget-object v0, p0, Lcom/reandroid/dex/id/MethodId;->proto:Lcom/reandroid/dex/reference/IdItemIndirectReference;

    invoke-virtual {v0}, Lcom/reandroid/dex/reference/IdItemIndirectReference;->refresh()V

    .line 163
    iget-object p0, p0, Lcom/reandroid/dex/id/MethodId;->nameReference:Lcom/reandroid/dex/reference/IndirectStringReference;

    invoke-virtual {p0}, Lcom/reandroid/dex/reference/IndirectStringReference;->refresh()V

    return-void
.end method

.method public setKey(Lcom/reandroid/dex/key/Key;)V
    .locals 0

    .line 147
    check-cast p1, Lcom/reandroid/dex/key/MethodKey;

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/id/MethodId;->setKey(Lcom/reandroid/dex/key/MethodKey;)V

    return-void
.end method

.method public setKey(Lcom/reandroid/dex/key/MethodKey;)V
    .locals 3

    .line 150
    invoke-virtual {p0}, Lcom/reandroid/dex/id/MethodId;->getKey()Lcom/reandroid/dex/key/MethodKey;

    move-result-object v0

    .line 151
    invoke-virtual {p1, v0}, Lcom/reandroid/dex/key/MethodKey;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    return-void

    .line 154
    :cond_0
    iget-object v1, p0, Lcom/reandroid/dex/id/MethodId;->defining:Lcom/reandroid/dex/reference/IdItemIndirectReference;

    invoke-virtual {p1}, Lcom/reandroid/dex/key/MethodKey;->getDeclaring()Lcom/reandroid/dex/key/TypeKey;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/reandroid/dex/reference/IdItemIndirectReference;->setKey(Lcom/reandroid/dex/key/Key;)V

    .line 155
    iget-object v1, p0, Lcom/reandroid/dex/id/MethodId;->nameReference:Lcom/reandroid/dex/reference/IndirectStringReference;

    invoke-virtual {p1}, Lcom/reandroid/dex/key/MethodKey;->getNameKey()Lcom/reandroid/dex/key/StringKey;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/reandroid/dex/reference/IndirectStringReference;->setKey(Lcom/reandroid/dex/key/Key;)V

    .line 156
    iget-object v1, p0, Lcom/reandroid/dex/id/MethodId;->proto:Lcom/reandroid/dex/reference/IdItemIndirectReference;

    invoke-virtual {p1}, Lcom/reandroid/dex/key/MethodKey;->getType()Lcom/reandroid/dex/key/ProtoKey;

    move-result-object p1

    invoke-virtual {v1, p1}, Lcom/reandroid/dex/reference/IdItemIndirectReference;->setKey(Lcom/reandroid/dex/key/Key;)V

    .line 157
    invoke-virtual {p0, v0}, Lcom/reandroid/dex/id/MethodId;->keyChanged(Lcom/reandroid/dex/key/Key;)V

    return-void
.end method

.method public setName(Lcom/reandroid/dex/key/StringKey;)V
    .locals 1

    .line 69
    invoke-virtual {p0}, Lcom/reandroid/dex/id/MethodId;->getKey()Lcom/reandroid/dex/key/MethodKey;

    move-result-object v0

    if-nez v0, :cond_0

    .line 71
    iget-object p0, p0, Lcom/reandroid/dex/id/MethodId;->nameReference:Lcom/reandroid/dex/reference/IndirectStringReference;

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/reference/IndirectStringReference;->setKey(Lcom/reandroid/dex/key/Key;)V

    return-void

    .line 73
    :cond_0
    invoke-virtual {v0, p1}, Lcom/reandroid/dex/key/MethodKey;->changeName(Lcom/reandroid/dex/key/StringKey;)Lcom/reandroid/dex/key/MethodKey;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/id/MethodId;->setKey(Lcom/reandroid/dex/key/MethodKey;)V

    return-void
.end method

.method public setName(Ljava/lang/String;)V
    .locals 0

    .line 63
    invoke-static {p1}, Lcom/reandroid/dex/key/StringKey;->create(Ljava/lang/String;)Lcom/reandroid/dex/key/StringKey;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/id/MethodId;->setName(Lcom/reandroid/dex/key/StringKey;)V

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 203
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lcom/reandroid/dex/id/MethodId;->getDefiningId()Lcom/reandroid/dex/id/TypeId;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "->"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Lcom/reandroid/dex/id/MethodId;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Lcom/reandroid/dex/id/MethodId;->getProtoId()Lcom/reandroid/dex/id/ProtoId;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public usedIds()Ljava/util/Iterator;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/id/IdItem;",
            ">;"
        }
    .end annotation

    .line 52
    iget-object v0, p0, Lcom/reandroid/dex/id/MethodId;->defining:Lcom/reandroid/dex/reference/IdItemIndirectReference;

    .line 54
    invoke-virtual {v0}, Lcom/reandroid/dex/reference/IdItemIndirectReference;->getItem()Lcom/reandroid/dex/id/IdItem;

    move-result-object v0

    invoke-static {v0}, Lcom/reandroid/utils/collection/SingleIterator;->of(Ljava/lang/Object;)Ljava/util/Iterator;

    move-result-object v0

    iget-object v1, p0, Lcom/reandroid/dex/id/MethodId;->nameReference:Lcom/reandroid/dex/reference/IndirectStringReference;

    .line 55
    invoke-virtual {v1}, Lcom/reandroid/dex/reference/IndirectStringReference;->getItem()Lcom/reandroid/dex/id/IdItem;

    move-result-object v1

    invoke-static {v1}, Lcom/reandroid/utils/collection/SingleIterator;->of(Ljava/lang/Object;)Ljava/util/Iterator;

    move-result-object v1

    iget-object v2, p0, Lcom/reandroid/dex/id/MethodId;->proto:Lcom/reandroid/dex/reference/IdItemIndirectReference;

    .line 56
    invoke-virtual {v2}, Lcom/reandroid/dex/reference/IdItemIndirectReference;->getItem()Lcom/reandroid/dex/id/IdItem;

    move-result-object v2

    check-cast v2, Lcom/reandroid/dex/id/ProtoId;

    invoke-virtual {v2}, Lcom/reandroid/dex/id/ProtoId;->usedIds()Ljava/util/Iterator;

    move-result-object v2

    .line 52
    invoke-static {p0, v0, v1, v2}, Lcom/reandroid/utils/collection/CombiningIterator;->singleThree(Ljava/lang/Object;Ljava/util/Iterator;Ljava/util/Iterator;Ljava/util/Iterator;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method
