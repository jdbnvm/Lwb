.class Lcom/reandroid/dex/data/HiddenApiIndex;
.super Lcom/reandroid/arsc/item/BlockItem;
.source "HiddenApiIndex.java"

# interfaces
.implements Ljava/lang/Comparable;
.implements Lcom/reandroid/arsc/base/BlockRefresh;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/reandroid/arsc/item/BlockItem;",
        "Ljava/lang/Comparable<",
        "Lcom/reandroid/dex/data/HiddenApiIndex;",
        ">;",
        "Lcom/reandroid/arsc/base/BlockRefresh;"
    }
.end annotation


# instance fields
.field private final classId:Lcom/reandroid/dex/id/ClassId;

.field private final dataOffset:Lcom/reandroid/arsc/item/IntegerReference;

.field private hiddenApiData:Lcom/reandroid/dex/data/HiddenApiData;


# direct methods
.method public constructor <init>(Lcom/reandroid/dex/id/ClassId;)V
    .locals 2

    const/4 v0, 0x4

    .line 36
    invoke-direct {p0, v0}, Lcom/reandroid/arsc/item/BlockItem;-><init>(I)V

    .line 37
    new-instance v0, Lcom/reandroid/arsc/item/IndirectInteger;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/reandroid/arsc/item/IndirectInteger;-><init>(Lcom/reandroid/arsc/item/BlockItem;I)V

    iput-object v0, p0, Lcom/reandroid/dex/data/HiddenApiIndex;->dataOffset:Lcom/reandroid/arsc/item/IntegerReference;

    .line 38
    iput-object p1, p0, Lcom/reandroid/dex/data/HiddenApiIndex;->classId:Lcom/reandroid/dex/id/ClassId;

    return-void
.end method


# virtual methods
.method public compareTo(Lcom/reandroid/dex/data/HiddenApiIndex;)I
    .locals 0

    if-nez p1, :cond_0

    const/4 p0, -0x1

    return p0

    .line 113
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/dex/data/HiddenApiIndex;->getClassId()Lcom/reandroid/dex/id/ClassId;

    move-result-object p0

    invoke-virtual {p1}, Lcom/reandroid/dex/data/HiddenApiIndex;->getClassId()Lcom/reandroid/dex/id/ClassId;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/reandroid/dex/common/SectionTool;->compareIdx(Lcom/reandroid/dex/common/SectionItem;Lcom/reandroid/dex/common/SectionItem;)I

    move-result p0

    return p0
.end method

.method public bridge synthetic compareTo(Ljava/lang/Object;)I
    .locals 0

    .line 28
    check-cast p1, Lcom/reandroid/dex/data/HiddenApiIndex;

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/data/HiddenApiIndex;->compareTo(Lcom/reandroid/dex/data/HiddenApiIndex;)I

    move-result p0

    return p0
.end method

.method public get(Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/data/HiddenApiFlagValue;
    .locals 1

    .line 42
    invoke-virtual {p0}, Lcom/reandroid/dex/data/HiddenApiIndex;->getHiddenApiData()Lcom/reandroid/dex/data/HiddenApiData;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 44
    invoke-virtual {p0}, Lcom/reandroid/dex/data/HiddenApiIndex;->getClassId()Lcom/reandroid/dex/id/ClassId;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/id/ClassId;->getDef(Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/data/Def;

    move-result-object p0

    invoke-virtual {v0, p0}, Lcom/reandroid/dex/data/HiddenApiData;->get(Lcom/reandroid/dex/data/Def;)Lcom/reandroid/dex/data/HiddenApiFlagValue;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public getClassId()Lcom/reandroid/dex/id/ClassId;
    .locals 0

    .line 76
    iget-object p0, p0, Lcom/reandroid/dex/data/HiddenApiIndex;->classId:Lcom/reandroid/dex/id/ClassId;

    return-object p0
.end method

.method public getClassType()Lcom/reandroid/dex/key/TypeKey;
    .locals 0

    .line 69
    invoke-virtual {p0}, Lcom/reandroid/dex/data/HiddenApiIndex;->getClassId()Lcom/reandroid/dex/id/ClassId;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 71
    invoke-virtual {p0}, Lcom/reandroid/dex/id/ClassId;->getKey()Lcom/reandroid/dex/key/TypeKey;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public getDataOffset()Lcom/reandroid/arsc/item/IntegerReference;
    .locals 0

    .line 49
    iget-object p0, p0, Lcom/reandroid/dex/data/HiddenApiIndex;->dataOffset:Lcom/reandroid/arsc/item/IntegerReference;

    return-object p0
.end method

.method public getHiddenApiData()Lcom/reandroid/dex/data/HiddenApiData;
    .locals 0

    .line 56
    iget-object p0, p0, Lcom/reandroid/dex/data/HiddenApiIndex;->hiddenApiData:Lcom/reandroid/dex/data/HiddenApiData;

    return-object p0
.end method

.method public hasValidDataOffset()Z
    .locals 0

    .line 52
    iget-object p0, p0, Lcom/reandroid/dex/data/HiddenApiIndex;->dataOffset:Lcom/reandroid/arsc/item/IntegerReference;

    invoke-interface {p0}, Lcom/reandroid/arsc/item/IntegerReference;->get()I

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method isAllNoRestrictions()Z
    .locals 0

    .line 64
    invoke-virtual {p0}, Lcom/reandroid/dex/data/HiddenApiIndex;->getHiddenApiData()Lcom/reandroid/dex/data/HiddenApiData;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 65
    invoke-virtual {p0}, Lcom/reandroid/dex/data/HiddenApiData;->isAllNoRestrictions()Z

    move-result p0

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    const/4 p0, 0x1

    return p0
.end method

.method public isNull()Z
    .locals 0

    .line 88
    invoke-virtual {p0}, Lcom/reandroid/dex/data/HiddenApiIndex;->getClassId()Lcom/reandroid/dex/id/ClassId;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 89
    invoke-virtual {p0}, Lcom/reandroid/dex/id/ClassId;->isRemoved()Z

    move-result p0

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    const/4 p0, 0x1

    return p0
.end method

.method linkData(Lcom/reandroid/dex/data/HiddenApiData;)V
    .locals 1

    .line 59
    iput-object p1, p0, Lcom/reandroid/dex/data/HiddenApiIndex;->hiddenApiData:Lcom/reandroid/dex/data/HiddenApiData;

    .line 60
    invoke-virtual {p0}, Lcom/reandroid/dex/data/HiddenApiIndex;->getDataOffset()Lcom/reandroid/arsc/item/IntegerReference;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/reandroid/dex/data/HiddenApiData;->setOffsetReference(Lcom/reandroid/arsc/item/IntegerReference;)V

    .line 61
    invoke-virtual {p0}, Lcom/reandroid/dex/data/HiddenApiIndex;->getClassId()Lcom/reandroid/dex/id/ClassId;

    move-result-object p0

    invoke-virtual {p1, p0}, Lcom/reandroid/dex/data/HiddenApiData;->setClassId(Lcom/reandroid/dex/id/ClassId;)V

    return-void
.end method

.method public refresh()V
    .locals 1

    .line 94
    invoke-virtual {p0}, Lcom/reandroid/dex/data/HiddenApiIndex;->getClassId()Lcom/reandroid/dex/id/ClassId;

    move-result-object v0

    .line 95
    invoke-virtual {v0}, Lcom/reandroid/dex/id/ClassId;->isRemoved()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 96
    invoke-virtual {p0}, Lcom/reandroid/dex/data/HiddenApiIndex;->removeSelf()V

    return-void

    .line 99
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/dex/data/HiddenApiIndex;->getHiddenApiData()Lcom/reandroid/dex/data/HiddenApiData;

    move-result-object v0

    if-nez v0, :cond_1

    const/4 v0, 0x0

    goto :goto_0

    .line 104
    :cond_1
    invoke-virtual {v0}, Lcom/reandroid/dex/data/HiddenApiData;->getOffset()I

    move-result v0

    .line 106
    :goto_0
    iget-object p0, p0, Lcom/reandroid/dex/data/HiddenApiIndex;->dataOffset:Lcom/reandroid/arsc/item/IntegerReference;

    invoke-interface {p0, v0}, Lcom/reandroid/arsc/item/IntegerReference;->set(I)V

    return-void
.end method

.method public removeSelf()V
    .locals 1

    .line 80
    const-class v0, Lcom/reandroid/dex/data/HiddenApiIndexList;

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/data/HiddenApiIndex;->getParentInstance(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/dex/data/HiddenApiIndexList;

    if-eqz v0, :cond_0

    .line 82
    invoke-virtual {v0, p0}, Lcom/reandroid/dex/data/HiddenApiIndexList;->remove(Lcom/reandroid/arsc/base/Block;)Z

    :cond_0
    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 118
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lcom/reandroid/dex/data/HiddenApiIndex;->getClassType()Lcom/reandroid/dex/key/TypeKey;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " {"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Lcom/reandroid/dex/data/HiddenApiIndex;->getDataOffset()Lcom/reandroid/arsc/item/IntegerReference;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, "}"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
