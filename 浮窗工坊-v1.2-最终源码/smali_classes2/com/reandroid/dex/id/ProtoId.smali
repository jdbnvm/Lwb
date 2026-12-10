.class public Lcom/reandroid/dex/id/ProtoId;
.super Lcom/reandroid/dex/id/IdItem;
.source "ProtoId.java"

# interfaces
.implements Ljava/lang/Comparable;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/reandroid/dex/id/IdItem;",
        "Ljava/lang/Comparable<",
        "Lcom/reandroid/dex/id/ProtoId;",
        ">;"
    }
.end annotation


# static fields
.field private static final SIZE:I = 0xc


# instance fields
.field private final parameters:Lcom/reandroid/dex/reference/TypeListReference;

.field private final returnType:Lcom/reandroid/dex/reference/IdItemIndirectReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/reference/IdItemIndirectReference<",
            "Lcom/reandroid/dex/id/TypeId;",
            ">;"
        }
    .end annotation
.end field

.field private final shorty:Lcom/reandroid/dex/reference/IndirectStringReference;


# direct methods
.method public constructor <init>()V
    .locals 4

    const/16 v0, 0xc

    .line 45
    invoke-direct {p0, v0}, Lcom/reandroid/dex/id/IdItem;-><init>(I)V

    .line 47
    new-instance v0, Lcom/reandroid/dex/reference/IndirectStringReference;

    const/4 v1, 0x0

    sget v2, Lcom/reandroid/dex/base/UsageMarker;->USAGE_SHORTY:I

    invoke-direct {v0, p0, v1, v2}, Lcom/reandroid/dex/reference/IndirectStringReference;-><init>(Lcom/reandroid/dex/common/SectionItem;II)V

    iput-object v0, p0, Lcom/reandroid/dex/id/ProtoId;->shorty:Lcom/reandroid/dex/reference/IndirectStringReference;

    .line 48
    new-instance v0, Lcom/reandroid/dex/reference/IdItemIndirectReference;

    sget-object v1, Lcom/reandroid/dex/sections/SectionType;->TYPE_ID:Lcom/reandroid/dex/sections/SectionType;

    const/4 v2, 0x4

    sget v3, Lcom/reandroid/dex/base/UsageMarker;->USAGE_PROTO:I

    invoke-direct {v0, v1, p0, v2, v3}, Lcom/reandroid/dex/reference/IdItemIndirectReference;-><init>(Lcom/reandroid/dex/sections/SectionType;Lcom/reandroid/dex/common/SectionItem;II)V

    iput-object v0, p0, Lcom/reandroid/dex/id/ProtoId;->returnType:Lcom/reandroid/dex/reference/IdItemIndirectReference;

    .line 49
    new-instance v0, Lcom/reandroid/dex/reference/TypeListReference;

    const/16 v1, 0x8

    sget v2, Lcom/reandroid/dex/base/UsageMarker;->USAGE_PROTO:I

    invoke-direct {v0, p0, v1, v2}, Lcom/reandroid/dex/reference/TypeListReference;-><init>(Lcom/reandroid/dex/common/SectionItem;II)V

    iput-object v0, p0, Lcom/reandroid/dex/id/ProtoId;->parameters:Lcom/reandroid/dex/reference/TypeListReference;

    return-void
.end method


# virtual methods
.method public append(Lcom/reandroid/dex/smali/SmaliWriter;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/16 v0, 0x28

    .line 158
    invoke-virtual {p1, v0}, Lcom/reandroid/dex/smali/SmaliWriter;->append(C)Lcom/reandroid/dex/smali/SmaliWriter;

    .line 159
    invoke-virtual {p0}, Lcom/reandroid/dex/id/ProtoId;->getParameterIds()Ljava/util/Iterator;

    move-result-object v0

    .line 160
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 161
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/reandroid/dex/id/TypeId;

    invoke-virtual {v1, p1}, Lcom/reandroid/dex/id/TypeId;->append(Lcom/reandroid/dex/smali/SmaliWriter;)V

    goto :goto_0

    :cond_0
    const/16 v0, 0x29

    .line 163
    invoke-virtual {p1, v0}, Lcom/reandroid/dex/smali/SmaliWriter;->append(C)Lcom/reandroid/dex/smali/SmaliWriter;

    .line 164
    invoke-virtual {p0}, Lcom/reandroid/dex/id/ProtoId;->getReturnTypeId()Lcom/reandroid/dex/id/TypeId;

    move-result-object p0

    invoke-virtual {p1, p0}, Lcom/reandroid/dex/smali/SmaliWriter;->appendRequired(Lcom/reandroid/dex/smali/SmaliFormat;)V

    return-void
.end method

.method cacheItems()V
    .locals 1

    .line 152
    iget-object v0, p0, Lcom/reandroid/dex/id/ProtoId;->shorty:Lcom/reandroid/dex/reference/IndirectStringReference;

    invoke-virtual {v0}, Lcom/reandroid/dex/reference/IndirectStringReference;->pullItem()V

    .line 153
    iget-object v0, p0, Lcom/reandroid/dex/id/ProtoId;->returnType:Lcom/reandroid/dex/reference/IdItemIndirectReference;

    invoke-virtual {v0}, Lcom/reandroid/dex/reference/IdItemIndirectReference;->pullItem()V

    .line 154
    iget-object p0, p0, Lcom/reandroid/dex/id/ProtoId;->parameters:Lcom/reandroid/dex/reference/TypeListReference;

    invoke-virtual {p0}, Lcom/reandroid/dex/reference/TypeListReference;->pullItem()V

    return-void
.end method

.method public compareTo(Lcom/reandroid/dex/id/ProtoId;)I
    .locals 2

    if-ne p1, p0, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    if-nez p1, :cond_1

    const/4 p0, -0x1

    return p0

    .line 175
    :cond_1
    invoke-virtual {p0}, Lcom/reandroid/dex/id/ProtoId;->getReturnTypeId()Lcom/reandroid/dex/id/TypeId;

    move-result-object v0

    invoke-virtual {p1}, Lcom/reandroid/dex/id/ProtoId;->getReturnTypeId()Lcom/reandroid/dex/id/TypeId;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/reandroid/dex/common/SectionTool;->compareIdx(Lcom/reandroid/dex/common/SectionItem;Lcom/reandroid/dex/common/SectionItem;)I

    move-result v0

    if-eqz v0, :cond_2

    return v0

    .line 179
    :cond_2
    invoke-virtual {p0}, Lcom/reandroid/dex/id/ProtoId;->getParameterIds()Ljava/util/Iterator;

    move-result-object p0

    invoke-virtual {p1}, Lcom/reandroid/dex/id/ProtoId;->getParameterIds()Ljava/util/Iterator;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/reandroid/dex/common/SectionTool;->compareIdx(Ljava/util/Iterator;Ljava/util/Iterator;)I

    move-result p0

    return p0
.end method

.method public bridge synthetic compareTo(Ljava/lang/Object;)I
    .locals 0

    .line 38
    check-cast p1, Lcom/reandroid/dex/id/ProtoId;

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/id/ProtoId;->compareTo(Lcom/reandroid/dex/id/ProtoId;)I

    move-result p0

    return p0
.end method

.method public bridge synthetic getKey()Lcom/reandroid/dex/key/Key;
    .locals 0

    .line 38
    invoke-virtual {p0}, Lcom/reandroid/dex/id/ProtoId;->getKey()Lcom/reandroid/dex/key/ProtoKey;

    move-result-object p0

    return-object p0
.end method

.method public getKey()Lcom/reandroid/dex/key/ProtoKey;
    .locals 4

    .line 68
    invoke-virtual {p0}, Lcom/reandroid/dex/id/ProtoId;->getLastKey()Lcom/reandroid/dex/key/Key;

    move-result-object v0

    check-cast v0, Lcom/reandroid/dex/key/ProtoKey;

    .line 69
    invoke-virtual {p0}, Lcom/reandroid/dex/id/ProtoId;->getReturnType()Lcom/reandroid/dex/key/TypeKey;

    move-result-object v1

    .line 70
    invoke-virtual {p0}, Lcom/reandroid/dex/id/ProtoId;->getParameters()Lcom/reandroid/dex/key/TypeListKey;

    move-result-object v2

    if-eqz v0, :cond_0

    .line 71
    invoke-virtual {v0, v1, v2}, Lcom/reandroid/dex/key/ProtoKey;->equals(Lcom/reandroid/dex/key/TypeKey;Lcom/reandroid/dex/key/TypeListKey;)Z

    move-result v3

    if-eqz v3, :cond_0

    return-object v0

    .line 74
    :cond_0
    invoke-static {v2, v1}, Lcom/reandroid/dex/key/ProtoKey;->create(Lcom/reandroid/dex/key/TypeListKey;Lcom/reandroid/dex/key/TypeKey;)Lcom/reandroid/dex/key/ProtoKey;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/id/ProtoId;->checkKey(Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/Key;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/key/ProtoKey;

    return-object p0
.end method

.method public getParameter(I)Lcom/reandroid/dex/id/TypeId;
    .locals 0

    .line 110
    iget-object p0, p0, Lcom/reandroid/dex/id/ProtoId;->parameters:Lcom/reandroid/dex/reference/TypeListReference;

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/reference/TypeListReference;->get(I)Lcom/reandroid/dex/id/TypeId;

    move-result-object p0

    return-object p0
.end method

.method public getParameterIds()Ljava/util/Iterator;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/id/TypeId;",
            ">;"
        }
    .end annotation

    .line 113
    invoke-virtual {p0}, Lcom/reandroid/dex/id/ProtoId;->getTypeList()Lcom/reandroid/dex/data/TypeList;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 115
    invoke-virtual {p0}, Lcom/reandroid/dex/data/TypeList;->iterator()Ljava/util/Iterator;

    move-result-object p0

    return-object p0

    .line 117
    :cond_0
    invoke-static {}, Lcom/reandroid/utils/collection/EmptyIterator;->of()Lcom/reandroid/utils/collection/EmptyIterator;

    move-result-object p0

    return-object p0
.end method

.method public getParameterRegistersCount()I
    .locals 0

    .line 95
    invoke-virtual {p0}, Lcom/reandroid/dex/id/ProtoId;->getTypeList()Lcom/reandroid/dex/data/TypeList;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 97
    invoke-virtual {p0}, Lcom/reandroid/dex/data/TypeList;->getParameterRegistersCount()I

    move-result p0

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public getParameters()Lcom/reandroid/dex/key/TypeListKey;
    .locals 0

    .line 123
    iget-object p0, p0, Lcom/reandroid/dex/id/ProtoId;->parameters:Lcom/reandroid/dex/reference/TypeListReference;

    invoke-virtual {p0}, Lcom/reandroid/dex/reference/TypeListReference;->getKey()Lcom/reandroid/dex/key/TypeListKey;

    move-result-object p0

    return-object p0
.end method

.method public getParametersCount()I
    .locals 0

    .line 103
    invoke-virtual {p0}, Lcom/reandroid/dex/id/ProtoId;->getTypeList()Lcom/reandroid/dex/data/TypeList;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 105
    invoke-virtual {p0}, Lcom/reandroid/dex/data/TypeList;->size()I

    move-result p0

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public getReturnType()Lcom/reandroid/dex/key/TypeKey;
    .locals 0

    .line 126
    iget-object p0, p0, Lcom/reandroid/dex/id/ProtoId;->returnType:Lcom/reandroid/dex/reference/IdItemIndirectReference;

    invoke-virtual {p0}, Lcom/reandroid/dex/reference/IdItemIndirectReference;->getKey()Lcom/reandroid/dex/key/Key;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/key/TypeKey;

    return-object p0
.end method

.method public getReturnTypeId()Lcom/reandroid/dex/id/TypeId;
    .locals 0

    .line 129
    iget-object p0, p0, Lcom/reandroid/dex/id/ProtoId;->returnType:Lcom/reandroid/dex/reference/IdItemIndirectReference;

    invoke-virtual {p0}, Lcom/reandroid/dex/reference/IdItemIndirectReference;->getItem()Lcom/reandroid/dex/id/IdItem;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/id/TypeId;

    return-object p0
.end method

.method public getSectionType()Lcom/reandroid/dex/sections/SectionType;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/reandroid/dex/sections/SectionType<",
            "Lcom/reandroid/dex/id/ProtoId;",
            ">;"
        }
    .end annotation

    .line 64
    sget-object p0, Lcom/reandroid/dex/sections/SectionType;->PROTO_ID:Lcom/reandroid/dex/sections/SectionType;

    return-object p0
.end method

.method public getShorty()Ljava/lang/String;
    .locals 0

    .line 132
    iget-object p0, p0, Lcom/reandroid/dex/id/ProtoId;->shorty:Lcom/reandroid/dex/reference/IndirectStringReference;

    invoke-virtual {p0}, Lcom/reandroid/dex/reference/IndirectStringReference;->getString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getTypeList()Lcom/reandroid/dex/data/TypeList;
    .locals 0

    .line 120
    iget-object p0, p0, Lcom/reandroid/dex/id/ProtoId;->parameters:Lcom/reandroid/dex/reference/TypeListReference;

    invoke-virtual {p0}, Lcom/reandroid/dex/reference/TypeListReference;->getItem()Lcom/reandroid/dex/data/DataItem;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/data/TypeList;

    return-object p0
.end method

.method public rebuildShorty()V
    .locals 1

    .line 141
    iget-object v0, p0, Lcom/reandroid/dex/id/ProtoId;->shorty:Lcom/reandroid/dex/reference/IndirectStringReference;

    invoke-virtual {p0}, Lcom/reandroid/dex/id/ProtoId;->getKey()Lcom/reandroid/dex/key/ProtoKey;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/key/ProtoKey;->getShorty()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Lcom/reandroid/dex/reference/IndirectStringReference;->setString(Ljava/lang/String;)V

    return-void
.end method

.method public refresh()V
    .locals 1

    .line 146
    iget-object v0, p0, Lcom/reandroid/dex/id/ProtoId;->shorty:Lcom/reandroid/dex/reference/IndirectStringReference;

    invoke-virtual {v0}, Lcom/reandroid/dex/reference/IndirectStringReference;->refresh()V

    .line 147
    iget-object v0, p0, Lcom/reandroid/dex/id/ProtoId;->returnType:Lcom/reandroid/dex/reference/IdItemIndirectReference;

    invoke-virtual {v0}, Lcom/reandroid/dex/reference/IdItemIndirectReference;->refresh()V

    .line 148
    iget-object p0, p0, Lcom/reandroid/dex/id/ProtoId;->parameters:Lcom/reandroid/dex/reference/TypeListReference;

    invoke-virtual {p0}, Lcom/reandroid/dex/reference/TypeListReference;->refresh()V

    return-void
.end method

.method public setKey(Lcom/reandroid/dex/key/Key;)V
    .locals 0

    .line 78
    check-cast p1, Lcom/reandroid/dex/key/ProtoKey;

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/id/ProtoId;->setKey(Lcom/reandroid/dex/key/ProtoKey;)V

    return-void
.end method

.method public setKey(Lcom/reandroid/dex/key/ProtoKey;)V
    .locals 3

    .line 81
    invoke-virtual {p0}, Lcom/reandroid/dex/id/ProtoId;->getKey()Lcom/reandroid/dex/key/ProtoKey;

    move-result-object v0

    .line 82
    invoke-virtual {p1, v0}, Lcom/reandroid/dex/key/ProtoKey;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    return-void

    .line 85
    :cond_0
    iget-object v1, p0, Lcom/reandroid/dex/id/ProtoId;->shorty:Lcom/reandroid/dex/reference/IndirectStringReference;

    invoke-virtual {p1}, Lcom/reandroid/dex/key/ProtoKey;->getShorty()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/reandroid/dex/reference/IndirectStringReference;->setString(Ljava/lang/String;)V

    .line 86
    iget-object v1, p0, Lcom/reandroid/dex/id/ProtoId;->returnType:Lcom/reandroid/dex/reference/IdItemIndirectReference;

    invoke-virtual {p1}, Lcom/reandroid/dex/key/ProtoKey;->getReturnType()Lcom/reandroid/dex/key/TypeKey;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/reandroid/dex/reference/IdItemIndirectReference;->setKey(Lcom/reandroid/dex/key/Key;)V

    .line 87
    invoke-virtual {p1}, Lcom/reandroid/dex/key/ProtoKey;->getParameters()Lcom/reandroid/dex/key/TypeListKey;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 88
    invoke-virtual {p1}, Lcom/reandroid/dex/key/TypeListKey;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_1

    const/4 p1, 0x0

    .line 91
    :cond_1
    iget-object v1, p0, Lcom/reandroid/dex/id/ProtoId;->parameters:Lcom/reandroid/dex/reference/TypeListReference;

    invoke-virtual {v1, p1}, Lcom/reandroid/dex/reference/TypeListReference;->setKey(Lcom/reandroid/dex/key/Key;)V

    .line 92
    invoke-virtual {p0, v0}, Lcom/reandroid/dex/id/ProtoId;->keyChanged(Lcom/reandroid/dex/key/Key;)V

    return-void
.end method

.method public setShorty(Lcom/reandroid/dex/key/StringKey;)V
    .locals 0

    .line 135
    iget-object p0, p0, Lcom/reandroid/dex/id/ProtoId;->shorty:Lcom/reandroid/dex/reference/IndirectStringReference;

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/reference/IndirectStringReference;->setKey(Lcom/reandroid/dex/key/Key;)V

    return-void
.end method

.method public setShorty(Ljava/lang/String;)V
    .locals 0

    .line 138
    iget-object p0, p0, Lcom/reandroid/dex/id/ProtoId;->shorty:Lcom/reandroid/dex/reference/IndirectStringReference;

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/reference/IndirectStringReference;->setString(Ljava/lang/String;)V

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 184
    invoke-virtual {p0}, Lcom/reandroid/dex/id/ProtoId;->getKey()Lcom/reandroid/dex/key/ProtoKey;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 186
    invoke-virtual {v0}, Lcom/reandroid/dex/key/ProtoKey;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 188
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "("

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/reandroid/dex/id/ProtoId;->getTypeList()Lcom/reandroid/dex/data/TypeList;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Lcom/reandroid/dex/id/ProtoId;->getReturnTypeId()Lcom/reandroid/dex/id/TypeId;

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

    .line 55
    iget-object v0, p0, Lcom/reandroid/dex/id/ProtoId;->returnType:Lcom/reandroid/dex/reference/IdItemIndirectReference;

    .line 57
    invoke-virtual {v0}, Lcom/reandroid/dex/reference/IdItemIndirectReference;->getItem()Lcom/reandroid/dex/id/IdItem;

    move-result-object v0

    invoke-static {v0}, Lcom/reandroid/utils/collection/SingleIterator;->of(Ljava/lang/Object;)Ljava/util/Iterator;

    move-result-object v0

    .line 58
    invoke-virtual {p0}, Lcom/reandroid/dex/id/ProtoId;->getParameterIds()Ljava/util/Iterator;

    move-result-object v1

    iget-object v2, p0, Lcom/reandroid/dex/id/ProtoId;->shorty:Lcom/reandroid/dex/reference/IndirectStringReference;

    .line 59
    invoke-virtual {v2}, Lcom/reandroid/dex/reference/IndirectStringReference;->getItem()Lcom/reandroid/dex/id/IdItem;

    move-result-object v2

    invoke-static {v2}, Lcom/reandroid/utils/collection/SingleIterator;->of(Ljava/lang/Object;)Ljava/util/Iterator;

    move-result-object v2

    .line 55
    invoke-static {p0, v0, v1, v2}, Lcom/reandroid/utils/collection/CombiningIterator;->singleThree(Ljava/lang/Object;Ljava/util/Iterator;Ljava/util/Iterator;Ljava/util/Iterator;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method
