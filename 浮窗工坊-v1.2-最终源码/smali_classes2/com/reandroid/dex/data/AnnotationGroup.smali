.class public Lcom/reandroid/dex/data/AnnotationGroup;
.super Lcom/reandroid/dex/data/AnnotationsList;
.source "AnnotationGroup.java"

# interfaces
.implements Lcom/reandroid/dex/key/KeyReference;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/reandroid/dex/data/AnnotationsList<",
        "Lcom/reandroid/dex/data/AnnotationSet;",
        ">;",
        "Lcom/reandroid/dex/key/KeyReference;"
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 3

    .line 30
    sget-object v0, Lcom/reandroid/dex/sections/SectionType;->ANNOTATION_SET:Lcom/reandroid/dex/sections/SectionType;

    sget v1, Lcom/reandroid/dex/base/UsageMarker;->USAGE_ANNOTATION:I

    const/4 v2, 0x0

    invoke-direct {p0, v0, v1, v2}, Lcom/reandroid/dex/data/AnnotationsList;-><init>(Lcom/reandroid/dex/sections/SectionType;ILcom/reandroid/dex/base/DexPositionAlign;)V

    return-void
.end method


# virtual methods
.method protected elementsAreEqual(Lcom/reandroid/dex/data/AnnotationSet;Lcom/reandroid/dex/data/AnnotationSet;)Z
    .locals 0

    if-nez p1, :cond_1

    if-eqz p2, :cond_0

    .line 112
    invoke-virtual {p2}, Lcom/reandroid/dex/data/AnnotationSet;->isEmpty()Z

    move-result p0

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    const/4 p0, 0x1

    return p0

    :cond_1
    if-nez p2, :cond_2

    .line 115
    invoke-virtual {p1}, Lcom/reandroid/dex/data/AnnotationSet;->isEmpty()Z

    move-result p0

    return p0

    .line 117
    :cond_2
    invoke-virtual {p1, p2}, Lcom/reandroid/dex/data/AnnotationSet;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method protected bridge synthetic elementsAreEqual(Lcom/reandroid/dex/data/DataItem;Lcom/reandroid/dex/data/DataItem;)Z
    .locals 0

    .line 27
    check-cast p1, Lcom/reandroid/dex/data/AnnotationSet;

    check-cast p2, Lcom/reandroid/dex/data/AnnotationSet;

    invoke-virtual {p0, p1, p2}, Lcom/reandroid/dex/data/AnnotationGroup;->elementsAreEqual(Lcom/reandroid/dex/data/AnnotationSet;Lcom/reandroid/dex/data/AnnotationSet;)Z

    move-result p0

    return p0
.end method

.method public getItemKey(I)Lcom/reandroid/dex/key/AnnotationSetKey;
    .locals 0

    .line 54
    invoke-super {p0, p1}, Lcom/reandroid/dex/data/AnnotationsList;->getItemKey(I)Lcom/reandroid/dex/key/Key;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/key/AnnotationSetKey;

    return-object p0
.end method

.method public bridge synthetic getItemKey(I)Lcom/reandroid/dex/key/Key;
    .locals 0

    .line 27
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/data/AnnotationGroup;->getItemKey(I)Lcom/reandroid/dex/key/AnnotationSetKey;

    move-result-object p0

    return-object p0
.end method

.method public getKey()Lcom/reandroid/dex/key/AnnotationGroupKey;
    .locals 1

    .line 36
    invoke-virtual {p0}, Lcom/reandroid/dex/data/AnnotationGroup;->size()I

    move-result v0

    if-nez v0, :cond_0

    .line 38
    invoke-static {}, Lcom/reandroid/dex/key/AnnotationGroupKey;->empty()Lcom/reandroid/dex/key/AnnotationGroupKey;

    move-result-object v0

    goto :goto_0

    .line 40
    :cond_0
    new-array v0, v0, [Lcom/reandroid/dex/key/AnnotationSetKey;

    .line 41
    invoke-virtual {p0, v0}, Lcom/reandroid/dex/data/AnnotationGroup;->getItemKeys([Lcom/reandroid/dex/key/Key;)V

    .line 42
    invoke-static {v0}, Lcom/reandroid/dex/key/AnnotationGroupKey;->of([Lcom/reandroid/dex/key/AnnotationSetKey;)Lcom/reandroid/dex/key/AnnotationGroupKey;

    move-result-object v0

    .line 44
    :goto_0
    invoke-virtual {p0, v0}, Lcom/reandroid/dex/data/AnnotationGroup;->checkKey(Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/Key;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/key/AnnotationGroupKey;

    return-object p0
.end method

.method public bridge synthetic getKey()Lcom/reandroid/dex/key/AnnotationsKey;
    .locals 0

    .line 27
    invoke-virtual {p0}, Lcom/reandroid/dex/data/AnnotationGroup;->getKey()Lcom/reandroid/dex/key/AnnotationGroupKey;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic getKey()Lcom/reandroid/dex/key/Key;
    .locals 0

    .line 27
    invoke-virtual {p0}, Lcom/reandroid/dex/data/AnnotationGroup;->getKey()Lcom/reandroid/dex/key/AnnotationGroupKey;

    move-result-object p0

    return-object p0
.end method

.method public getSectionType()Lcom/reandroid/dex/sections/SectionType;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/reandroid/dex/sections/SectionType<",
            "Lcom/reandroid/dex/data/AnnotationGroup;",
            ">;"
        }
    .end annotation

    .line 83
    sget-object p0, Lcom/reandroid/dex/sections/SectionType;->ANNOTATION_GROUP:Lcom/reandroid/dex/sections/SectionType;

    return-object p0
.end method

.method public isBlank()Z
    .locals 4

    .line 67
    invoke-virtual {p0}, Lcom/reandroid/dex/data/AnnotationGroup;->size()I

    move-result v0

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    if-ge v2, v0, :cond_1

    .line 69
    invoke-virtual {p0, v2}, Lcom/reandroid/dex/data/AnnotationGroup;->getItem(I)Lcom/reandroid/dex/data/DataItem;

    move-result-object v3

    check-cast v3, Lcom/reandroid/dex/data/AnnotationSet;

    if-eqz v3, :cond_0

    .line 70
    invoke-virtual {v3}, Lcom/reandroid/dex/data/AnnotationSet;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_0

    return v1

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    const/4 p0, 0x1

    return p0
.end method

.method public isEmptyAt(I)Z
    .locals 0

    .line 77
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/data/AnnotationGroup;->getItem(I)Lcom/reandroid/dex/data/DataItem;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/data/AnnotationSet;

    if-eqz p0, :cond_0

    .line 78
    invoke-virtual {p0}, Lcom/reandroid/dex/data/AnnotationSet;->isEmpty()Z

    move-result p0

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    const/4 p0, 0x1

    return p0
.end method

.method public merge(Lcom/reandroid/dex/data/AnnotationGroup;)V
    .locals 3

    .line 103
    invoke-virtual {p1}, Lcom/reandroid/dex/data/AnnotationGroup;->size()I

    move-result v0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_0

    .line 105
    invoke-virtual {p1, v1}, Lcom/reandroid/dex/data/AnnotationGroup;->getItemKey(I)Lcom/reandroid/dex/key/AnnotationSetKey;

    move-result-object v2

    invoke-virtual {p0, v2}, Lcom/reandroid/dex/data/AnnotationGroup;->addNewItem(Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/data/DataItem;

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method removeNulls()V
    .locals 0

    return-void
.end method

.method public replaceKeys(Lcom/reandroid/dex/key/Key;Lcom/reandroid/dex/key/Key;)V
    .locals 1

    .line 89
    invoke-virtual {p0}, Lcom/reandroid/dex/data/AnnotationGroup;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/dex/data/AnnotationSet;

    .line 90
    invoke-virtual {v0, p1, p2}, Lcom/reandroid/dex/data/AnnotationSet;->replaceKeys(Lcom/reandroid/dex/key/Key;Lcom/reandroid/dex/key/Key;)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public setItemKeyAt(ILcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/data/AnnotationSet;
    .locals 1

    if-eqz p2, :cond_0

    .line 59
    move-object v0, p2

    check-cast v0, Lcom/reandroid/dex/key/AnnotationSetKey;

    invoke-virtual {v0}, Lcom/reandroid/dex/key/AnnotationSetKey;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p2, 0x0

    .line 62
    :cond_0
    invoke-super {p0, p1, p2}, Lcom/reandroid/dex/data/AnnotationsList;->setItemKeyAt(ILcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/data/DataItem;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/data/AnnotationSet;

    return-object p0
.end method

.method public bridge synthetic setItemKeyAt(ILcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/data/DataItem;
    .locals 0

    .line 27
    invoke-virtual {p0, p1, p2}, Lcom/reandroid/dex/data/AnnotationGroup;->setItemKeyAt(ILcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/data/AnnotationSet;

    move-result-object p0

    return-object p0
.end method

.method public setKey(Lcom/reandroid/dex/key/Key;)V
    .locals 0

    .line 49
    invoke-super {p0, p1}, Lcom/reandroid/dex/data/AnnotationsList;->setKey(Lcom/reandroid/dex/key/Key;)V

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 122
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lcom/reandroid/dex/data/AnnotationGroup;->size()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " ["

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Lcom/reandroid/dex/data/AnnotationGroup;->iterator()Ljava/util/Iterator;

    move-result-object p0

    const-string v1, ", "

    invoke-static {p0, v1}, Lcom/reandroid/utils/StringsUtil;->join(Ljava/util/Iterator;Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, "]"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public usedIds()Ljava/util/Iterator;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/id/IdItem;",
            ">;"
        }
    .end annotation

    .line 94
    new-instance v0, Lcom/reandroid/dex/data/AnnotationGroup$1;

    invoke-virtual {p0}, Lcom/reandroid/dex/data/AnnotationGroup;->iterator()Ljava/util/Iterator;

    move-result-object v1

    invoke-direct {v0, p0, v1}, Lcom/reandroid/dex/data/AnnotationGroup$1;-><init>(Lcom/reandroid/dex/data/AnnotationGroup;Ljava/util/Iterator;)V

    return-object v0
.end method
