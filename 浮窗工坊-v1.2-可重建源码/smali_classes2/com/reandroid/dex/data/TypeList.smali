.class public Lcom/reandroid/dex/data/TypeList;
.super Lcom/reandroid/dex/data/ShortIdList;
.source "TypeList.java"

# interfaces
.implements Lcom/reandroid/dex/key/KeyReference;
.implements Lcom/reandroid/dex/base/PositionAlignedItem;
.implements Lcom/reandroid/dex/smali/SmaliFormat;
.implements Ljava/lang/Iterable;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/reandroid/dex/data/ShortIdList<",
        "Lcom/reandroid/dex/id/TypeId;",
        ">;",
        "Lcom/reandroid/dex/key/KeyReference;",
        "Lcom/reandroid/dex/base/PositionAlignedItem;",
        "Lcom/reandroid/dex/smali/SmaliFormat;",
        "Ljava/lang/Iterable<",
        "Lcom/reandroid/dex/id/TypeId;",
        ">;"
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 35
    sget-object v0, Lcom/reandroid/dex/sections/SectionType;->TYPE_ID:Lcom/reandroid/dex/sections/SectionType;

    sget v1, Lcom/reandroid/dex/base/UsageMarker;->USAGE_DEFINITION:I

    invoke-direct {p0, v0, v1}, Lcom/reandroid/dex/data/ShortIdList;-><init>(Lcom/reandroid/dex/sections/SectionType;I)V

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

    .line 103
    invoke-virtual {p0}, Lcom/reandroid/dex/data/TypeList;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/dex/id/TypeId;

    .line 104
    invoke-virtual {v0, p1}, Lcom/reandroid/dex/id/TypeId;->append(Lcom/reandroid/dex/smali/SmaliWriter;)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public appendInterfaces(Lcom/reandroid/dex/smali/SmaliWriter;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 109
    invoke-virtual {p0}, Lcom/reandroid/dex/data/TypeList;->iterator()Ljava/util/Iterator;

    move-result-object p0

    const/4 v0, 0x0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/reandroid/dex/id/TypeId;

    if-nez v0, :cond_0

    .line 111
    const-string v0, "interfaces"

    invoke-virtual {p1, v0}, Lcom/reandroid/dex/smali/SmaliWriter;->appendCommentNewLine(Ljava/lang/String;)V

    .line 112
    sget-object v0, Lcom/reandroid/dex/smali/SmaliDirective;->IMPLEMENTS:Lcom/reandroid/dex/smali/SmaliDirective;

    .line 114
    :cond_0
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliWriter;->newLine()V

    .line 115
    invoke-virtual {v0, p1}, Lcom/reandroid/dex/smali/SmaliDirective;->append(Lcom/reandroid/dex/smali/SmaliWriter;)V

    .line 116
    invoke-virtual {v1, p1}, Lcom/reandroid/dex/id/TypeId;->append(Lcom/reandroid/dex/smali/SmaliWriter;)V

    goto :goto_0

    :cond_1
    if-eqz v0, :cond_2

    .line 119
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliWriter;->newLine()V

    :cond_2
    return-void
.end method

.method public get(Lcom/reandroid/dex/key/TypeKey;)Lcom/reandroid/dex/id/TypeId;
    .locals 2

    if-eqz p1, :cond_1

    .line 64
    invoke-virtual {p0}, Lcom/reandroid/dex/data/TypeList;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/dex/id/TypeId;

    .line 65
    invoke-virtual {v0}, Lcom/reandroid/dex/id/TypeId;->getKey()Lcom/reandroid/dex/key/TypeKey;

    move-result-object v1

    invoke-virtual {p1, v1}, Lcom/reandroid/dex/key/TypeKey;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    return-object v0

    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method public bridge synthetic getKey()Lcom/reandroid/dex/key/Key;
    .locals 0

    .line 31
    invoke-virtual {p0}, Lcom/reandroid/dex/data/TypeList;->getKey()Lcom/reandroid/dex/key/TypeListKey;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic getKey()Lcom/reandroid/dex/key/KeyList;
    .locals 0

    .line 31
    invoke-virtual {p0}, Lcom/reandroid/dex/data/TypeList;->getKey()Lcom/reandroid/dex/key/TypeListKey;

    move-result-object p0

    return-object p0
.end method

.method public getKey()Lcom/reandroid/dex/key/TypeListKey;
    .locals 2

    .line 40
    invoke-virtual {p0}, Lcom/reandroid/dex/data/TypeList;->getLastKey()Lcom/reandroid/dex/key/Key;

    move-result-object v0

    check-cast v0, Lcom/reandroid/dex/key/TypeListKey;

    if-eqz v0, :cond_0

    .line 41
    invoke-virtual {p0, v0}, Lcom/reandroid/dex/data/TypeList;->equalsKey(Lcom/reandroid/dex/key/KeyList;)Z

    move-result v1

    if-eqz v1, :cond_0

    return-object v0

    .line 44
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/dex/data/TypeList;->size()I

    move-result v0

    new-array v0, v0, [Lcom/reandroid/dex/key/TypeKey;

    .line 45
    invoke-virtual {p0, v0}, Lcom/reandroid/dex/data/TypeList;->getItemKeys([Lcom/reandroid/dex/key/Key;)V

    .line 46
    invoke-static {v0}, Lcom/reandroid/dex/key/TypeListKey;->create([Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/TypeListKey;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/data/TypeList;->checkKey(Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/Key;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/key/TypeListKey;

    return-object p0
.end method

.method public getParameterRegistersCount()I
    .locals 5

    .line 89
    invoke-virtual {p0}, Lcom/reandroid/dex/data/TypeList;->size()I

    move-result v0

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    if-ge v1, v0, :cond_1

    .line 92
    invoke-virtual {p0, v1}, Lcom/reandroid/dex/data/TypeList;->getItem(I)Lcom/reandroid/dex/id/IdItem;

    move-result-object v3

    check-cast v3, Lcom/reandroid/dex/id/TypeId;

    add-int/lit8 v4, v2, 0x1

    .line 94
    invoke-virtual {v3}, Lcom/reandroid/dex/id/TypeId;->isWide()Z

    move-result v3

    if-eqz v3, :cond_0

    add-int/lit8 v2, v2, 0x2

    goto :goto_1

    :cond_0
    move v2, v4

    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return v2
.end method

.method public getSectionType()Lcom/reandroid/dex/sections/SectionType;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/reandroid/dex/sections/SectionType<",
            "Lcom/reandroid/dex/data/TypeList;",
            ">;"
        }
    .end annotation

    .line 51
    sget-object p0, Lcom/reandroid/dex/sections/SectionType;->TYPE_LIST:Lcom/reandroid/dex/sections/SectionType;

    return-object p0
.end method

.method public getTypeIdForRegister(I)Lcom/reandroid/dex/id/TypeId;
    .locals 5

    .line 74
    invoke-virtual {p0}, Lcom/reandroid/dex/data/TypeList;->size()I

    move-result v0

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    if-ge v1, v0, :cond_2

    .line 77
    invoke-virtual {p0, v1}, Lcom/reandroid/dex/data/TypeList;->getItem(I)Lcom/reandroid/dex/id/IdItem;

    move-result-object v3

    check-cast v3, Lcom/reandroid/dex/id/TypeId;

    if-ne v2, p1, :cond_0

    return-object v3

    :cond_0
    add-int/lit8 v4, v2, 0x1

    .line 82
    invoke-virtual {v3}, Lcom/reandroid/dex/id/TypeId;->isWide()Z

    move-result v3

    if-eqz v3, :cond_1

    add-int/lit8 v2, v2, 0x2

    goto :goto_1

    :cond_1
    move v2, v4

    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_2
    const/4 p0, 0x0

    return-object p0
.end method

.method public getTypeKeys()Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/key/TypeKey;",
            ">;"
        }
    .end annotation

    .line 55
    invoke-virtual {p0}, Lcom/reandroid/dex/data/TypeList;->iterator()Ljava/util/Iterator;

    move-result-object p0

    new-instance v0, Lcom/reandroid/dex/data/TypeList$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lcom/reandroid/dex/data/TypeList$$ExternalSyntheticLambda0;-><init>()V

    invoke-static {p0, v0}, Lcom/reandroid/utils/collection/ComputeIterator;->of(Ljava/util/Iterator;Ljava/util/function/Function;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public isBlank()Z
    .locals 1

    .line 125
    invoke-virtual {p0}, Lcom/reandroid/dex/data/TypeList;->isRemoved()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {p0}, Lcom/reandroid/dex/data/TypeList;->isEmpty()Z

    move-result p0

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    const/4 p0, 0x1

    return p0
.end method

.method public size()I
    .locals 0

    .line 60
    invoke-super {p0}, Lcom/reandroid/dex/data/ShortIdList;->size()I

    move-result p0

    return p0
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 130
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 131
    invoke-virtual {p0}, Lcom/reandroid/dex/data/TypeList;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/reandroid/dex/id/TypeId;

    .line 132
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 134
    :cond_0
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
