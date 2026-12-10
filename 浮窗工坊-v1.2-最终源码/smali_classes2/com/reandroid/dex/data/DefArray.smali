.class public abstract Lcom/reandroid/dex/data/DefArray;
.super Lcom/reandroid/arsc/container/CountedBlockList;
.source "DefArray.java"

# interfaces
.implements Ljava/lang/Iterable;
.implements Lcom/reandroid/dex/common/EditableItem;
.implements Lcom/reandroid/dex/smali/SmaliFormat;
.implements Lcom/reandroid/dex/common/IdUsageIterator;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Lcom/reandroid/dex/data/Def<",
        "*>;>",
        "Lcom/reandroid/arsc/container/CountedBlockList<",
        "TT;>;",
        "Ljava/lang/Iterable<",
        "TT;>;",
        "Lcom/reandroid/dex/common/EditableItem;",
        "Lcom/reandroid/dex/smali/SmaliFormat;",
        "Lcom/reandroid/dex/common/IdUsageIterator;"
    }
.end annotation


# instance fields
.field private mClassId:Lcom/reandroid/dex/id/ClassId;


# direct methods
.method public constructor <init>(Lcom/reandroid/arsc/item/IntegerReference;Lcom/reandroid/arsc/base/Creator;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/arsc/item/IntegerReference;",
            "Lcom/reandroid/arsc/base/Creator<",
            "TT;>;)V"
        }
    .end annotation

    .line 46
    invoke-direct {p0, p2, p1}, Lcom/reandroid/arsc/container/CountedBlockList;-><init>(Lcom/reandroid/arsc/base/Creator;Lcom/reandroid/arsc/item/IntegerReference;)V

    return-void
.end method

.method private linkAnnotation()V
    .locals 4

    .line 160
    invoke-virtual {p0}, Lcom/reandroid/dex/data/DefArray;->size()I

    move-result v0

    if-eqz v0, :cond_0

    .line 164
    invoke-virtual {p0}, Lcom/reandroid/dex/data/DefArray;->getAnnotationsDirectory()Lcom/reandroid/dex/data/AnnotationsDirectory;

    move-result-object v1

    if-eqz v1, :cond_0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_0

    .line 169
    invoke-virtual {p0, v2}, Lcom/reandroid/dex/data/DefArray;->get(I)Lcom/reandroid/arsc/base/Block;

    move-result-object v3

    check-cast v3, Lcom/reandroid/dex/data/Def;

    invoke-virtual {v1, v3}, Lcom/reandroid/dex/data/AnnotationsDirectory;->link(Lcom/reandroid/dex/data/Def;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method private resetIndex()V
    .locals 3

    .line 188
    invoke-virtual {p0}, Lcom/reandroid/dex/data/DefArray;->size()I

    move-result v0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_0

    .line 190
    invoke-virtual {p0, v1}, Lcom/reandroid/dex/data/DefArray;->get(I)Lcom/reandroid/arsc/base/Block;

    move-result-object v2

    check-cast v2, Lcom/reandroid/dex/data/Def;

    invoke-virtual {v2}, Lcom/reandroid/dex/data/Def;->resetIndex()V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method private searchClassId()Lcom/reandroid/dex/id/ClassId;
    .locals 2

    .line 124
    iget-object v0, p0, Lcom/reandroid/dex/data/DefArray;->mClassId:Lcom/reandroid/dex/id/ClassId;

    if-nez v0, :cond_0

    .line 128
    invoke-virtual {p0}, Lcom/reandroid/dex/data/DefArray;->iterator()Ljava/util/Iterator;

    move-result-object p0

    .line 129
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 130
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/data/Def;

    invoke-virtual {p0}, Lcom/reandroid/dex/data/Def;->getClassId()Lcom/reandroid/dex/id/ClassId;

    move-result-object p0

    return-object p0

    :cond_0
    return-object v0
.end method


# virtual methods
.method public append(Lcom/reandroid/dex/smali/SmaliWriter;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 264
    invoke-virtual {p0}, Lcom/reandroid/dex/data/DefArray;->size()I

    move-result v0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_0

    .line 266
    invoke-virtual {p0, v1}, Lcom/reandroid/dex/data/DefArray;->get(I)Lcom/reandroid/arsc/base/Block;

    move-result-object v2

    check-cast v2, Lcom/reandroid/dex/data/Def;

    invoke-virtual {v2, p1}, Lcom/reandroid/dex/data/Def;->append(Lcom/reandroid/dex/smali/SmaliWriter;)V

    .line 267
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliWriter;->newLine()V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public clear()V
    .locals 0

    .line 120
    invoke-virtual {p0}, Lcom/reandroid/dex/data/DefArray;->clearChildes()V

    return-void
.end method

.method public bridge synthetic createNext()Lcom/reandroid/arsc/base/Block;
    .locals 0

    .line 40
    invoke-virtual {p0}, Lcom/reandroid/dex/data/DefArray;->createNext()Lcom/reandroid/dex/data/Def;

    move-result-object p0

    return-object p0
.end method

.method public createNext()Lcom/reandroid/dex/data/Def;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TT;"
        }
    .end annotation

    .line 115
    invoke-super {p0}, Lcom/reandroid/arsc/container/CountedBlockList;->createNext()Lcom/reandroid/arsc/base/Block;

    move-result-object v0

    check-cast v0, Lcom/reandroid/dex/data/Def;

    .line 116
    invoke-virtual {p0}, Lcom/reandroid/dex/data/DefArray;->updateCountReference()V

    return-object v0
.end method

.method public editInternal(Lcom/reandroid/arsc/base/Block;)V
    .locals 3

    .line 202
    invoke-virtual {p0}, Lcom/reandroid/dex/data/DefArray;->size()I

    move-result v0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_0

    .line 204
    invoke-virtual {p0, v1}, Lcom/reandroid/dex/data/DefArray;->get(I)Lcom/reandroid/arsc/base/Block;

    move-result-object v2

    check-cast v2, Lcom/reandroid/dex/data/Def;

    invoke-virtual {v2, p1}, Lcom/reandroid/dex/data/Def;->editInternal(Lcom/reandroid/arsc/base/Block;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public fromSmali(Lcom/reandroid/dex/smali/model/Smali;)Lcom/reandroid/dex/data/Def;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/smali/model/Smali;",
            ")TT;"
        }
    .end annotation

    .line 255
    invoke-virtual {p0}, Lcom/reandroid/dex/data/DefArray;->createNext()Lcom/reandroid/dex/data/Def;

    move-result-object p0

    .line 256
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/data/Def;->fromSmali(Lcom/reandroid/dex/smali/model/Smali;)V

    return-object p0
.end method

.method public fromSmali(Ljava/util/Iterator;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Iterator<",
            "+",
            "Lcom/reandroid/dex/smali/model/Smali;",
            ">;)V"
        }
    .end annotation

    .line 250
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 251
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/dex/smali/model/Smali;

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/data/DefArray;->fromSmali(Lcom/reandroid/dex/smali/model/Smali;)Lcom/reandroid/dex/data/Def;

    goto :goto_0

    :cond_0
    return-void
.end method

.method public get(Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/data/Def;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/key/Key;",
            ")TT;"
        }
    .end annotation

    .line 105
    invoke-virtual {p0}, Lcom/reandroid/dex/data/DefArray;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/dex/data/Def;

    .line 106
    invoke-virtual {v0}, Lcom/reandroid/dex/data/Def;->getKey()Lcom/reandroid/dex/key/MemberKey;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    return-object v0

    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method getAnnotationsDirectory()Lcom/reandroid/dex/data/AnnotationsDirectory;
    .locals 0

    .line 173
    invoke-direct {p0}, Lcom/reandroid/dex/data/DefArray;->searchClassId()Lcom/reandroid/dex/id/ClassId;

    move-result-object p0

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 177
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/dex/id/ClassId;->getAnnotationsDirectory()Lcom/reandroid/dex/data/AnnotationsDirectory;

    move-result-object p0

    return-object p0
.end method

.method public getClassData()Lcom/reandroid/dex/data/ClassData;
    .locals 1

    .line 156
    const-class v0, Lcom/reandroid/dex/data/ClassData;

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/data/DefArray;->getParentInstance(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/data/ClassData;

    return-object p0
.end method

.method public getClassId()Lcom/reandroid/dex/id/ClassId;
    .locals 0

    .line 135
    iget-object p0, p0, Lcom/reandroid/dex/data/DefArray;->mClassId:Lcom/reandroid/dex/id/ClassId;

    return-object p0
.end method

.method public getOrCreate(Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/data/Def;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/key/Key;",
            ")TT;"
        }
    .end annotation

    .line 96
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/data/DefArray;->get(Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/data/Def;

    move-result-object v0

    if-eqz v0, :cond_0

    return-object v0

    .line 100
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/dex/data/DefArray;->createNext()Lcom/reandroid/dex/data/Def;

    move-result-object p0

    .line 101
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/data/Def;->setKey(Lcom/reandroid/dex/key/Key;)V

    return-object p0
.end method

.method getUniqueAnnotationsDirectory()Lcom/reandroid/dex/data/AnnotationsDirectory;
    .locals 0

    .line 180
    invoke-direct {p0}, Lcom/reandroid/dex/data/DefArray;->searchClassId()Lcom/reandroid/dex/id/ClassId;

    move-result-object p0

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 184
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/dex/id/ClassId;->getUniqueAnnotationsDirectory()Lcom/reandroid/dex/data/AnnotationsDirectory;

    move-result-object p0

    return-object p0
.end method

.method public merge(Lcom/reandroid/dex/data/DefArray;)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/data/DefArray<",
            "TT;>;)V"
        }
    .end annotation

    .line 235
    invoke-virtual {p1}, Lcom/reandroid/dex/data/DefArray;->size()I

    move-result v0

    .line 236
    invoke-virtual {p0, v0}, Lcom/reandroid/dex/data/DefArray;->setSize(I)V

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_0

    .line 238
    invoke-virtual {p0, v1}, Lcom/reandroid/dex/data/DefArray;->get(I)Lcom/reandroid/arsc/base/Block;

    move-result-object v2

    check-cast v2, Lcom/reandroid/dex/data/Def;

    .line 239
    invoke-virtual {p1, v1}, Lcom/reandroid/dex/data/DefArray;->get(I)Lcom/reandroid/arsc/base/Block;

    move-result-object v3

    check-cast v3, Lcom/reandroid/dex/data/Def;

    .line 240
    invoke-virtual {v2, v3}, Lcom/reandroid/dex/data/Def;->merge(Lcom/reandroid/dex/data/Def;)V

    .line 241
    invoke-virtual {p0, v2, v3}, Lcom/reandroid/dex/data/DefArray;->onMerged(Lcom/reandroid/dex/data/Def;Lcom/reandroid/dex/data/Def;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 243
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/dex/data/DefArray;->updateCountReference()V

    .line 244
    invoke-direct {p0}, Lcom/reandroid/dex/data/DefArray;->linkAnnotation()V

    return-void
.end method

.method onMerged(Lcom/reandroid/dex/data/Def;Lcom/reandroid/dex/data/Def;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;TT;)V"
        }
    .end annotation

    return-void
.end method

.method onPostSort(Ljava/lang/Object;)V
    .locals 0

    .line 83
    invoke-direct {p0}, Lcom/reandroid/dex/data/DefArray;->resetIndex()V

    .line 84
    invoke-virtual {p0}, Lcom/reandroid/dex/data/DefArray;->sortAnnotations()V

    return-void
.end method

.method protected onPreRefresh()V
    .locals 1

    .line 148
    invoke-super {p0}, Lcom/reandroid/arsc/container/CountedBlockList;->onPreRefresh()V

    .line 149
    invoke-direct {p0}, Lcom/reandroid/dex/data/DefArray;->linkAnnotation()V

    .line 150
    invoke-virtual {p0}, Lcom/reandroid/dex/data/DefArray;->sort()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 151
    invoke-direct {p0}, Lcom/reandroid/dex/data/DefArray;->resetIndex()V

    :cond_0
    return-void
.end method

.method public bridge synthetic onPreRemove(Lcom/reandroid/arsc/base/Block;)V
    .locals 0

    .line 40
    check-cast p1, Lcom/reandroid/dex/data/Def;

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/data/DefArray;->onPreRemove(Lcom/reandroid/dex/data/Def;)V

    return-void
.end method

.method public onPreRemove(Lcom/reandroid/dex/data/Def;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)V"
        }
    .end annotation

    .line 51
    invoke-virtual {p0}, Lcom/reandroid/dex/data/DefArray;->getUniqueAnnotationsDirectory()Lcom/reandroid/dex/data/AnnotationsDirectory;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 53
    invoke-virtual {v0, p1}, Lcom/reandroid/dex/data/AnnotationsDirectory;->clear(Lcom/reandroid/dex/common/DefIndex;)V

    .line 55
    :cond_0
    invoke-direct {p0}, Lcom/reandroid/dex/data/DefArray;->resetIndex()V

    .line 56
    invoke-super {p0, p1}, Lcom/reandroid/arsc/container/CountedBlockList;->onPreRemove(Lcom/reandroid/arsc/base/Block;)V

    .line 57
    invoke-virtual {p1}, Lcom/reandroid/dex/data/Def;->onRemove()V

    return-void
.end method

.method onPreSort()Ljava/lang/Object;
    .locals 1

    .line 75
    invoke-virtual {p0}, Lcom/reandroid/dex/data/DefArray;->getClassId()Lcom/reandroid/dex/id/ClassId;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 77
    invoke-virtual {v0}, Lcom/reandroid/dex/id/ClassId;->getUniqueAnnotationsDirectory()Lcom/reandroid/dex/data/AnnotationsDirectory;

    .line 79
    :cond_0
    invoke-direct {p0}, Lcom/reandroid/dex/data/DefArray;->linkAnnotation()V

    const/4 p0, 0x0

    return-object p0
.end method

.method protected onReadBytes(Lcom/reandroid/arsc/io/BlockReader;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 231
    invoke-super {p0, p1}, Lcom/reandroid/arsc/container/CountedBlockList;->onReadBytes(Lcom/reandroid/arsc/io/BlockReader;)V

    return-void
.end method

.method protected onRemoveRequestCompleted(Ljava/lang/Object;)V
    .locals 0

    .line 91
    invoke-super {p0, p1}, Lcom/reandroid/arsc/container/CountedBlockList;->onRemoveRequestCompleted(Ljava/lang/Object;)V

    .line 92
    invoke-virtual {p0}, Lcom/reandroid/dex/data/DefArray;->updateCountReference()V

    return-void
.end method

.method public replaceKeys(Lcom/reandroid/dex/key/Key;Lcom/reandroid/dex/key/Key;)V
    .locals 3

    .line 194
    invoke-virtual {p0}, Lcom/reandroid/dex/data/DefArray;->size()I

    move-result v0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_0

    .line 196
    invoke-virtual {p0, v1}, Lcom/reandroid/dex/data/DefArray;->get(I)Lcom/reandroid/arsc/base/Block;

    move-result-object v2

    check-cast v2, Lcom/reandroid/dex/data/Def;

    invoke-virtual {v2, p1, p2}, Lcom/reandroid/dex/data/Def;->replaceKeys(Lcom/reandroid/dex/key/Key;Lcom/reandroid/dex/key/Key;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public setClassId(Lcom/reandroid/dex/id/ClassId;)V
    .locals 1

    .line 138
    iget-object v0, p0, Lcom/reandroid/dex/data/DefArray;->mClassId:Lcom/reandroid/dex/id/ClassId;

    if-eq v0, p1, :cond_0

    .line 141
    iput-object p1, p0, Lcom/reandroid/dex/data/DefArray;->mClassId:Lcom/reandroid/dex/id/ClassId;

    if-eqz p1, :cond_0

    .line 143
    invoke-direct {p0}, Lcom/reandroid/dex/data/DefArray;->linkAnnotation()V

    :cond_0
    return-void
.end method

.method public sort()Z
    .locals 1

    .line 61
    invoke-static {}, Lcom/reandroid/utils/CompareUtil;->getComparableComparator()Ljava/util/Comparator;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/data/DefArray;->sort(Ljava/util/Comparator;)Z

    move-result p0

    return p0
.end method

.method public final sort(Ljava/util/Comparator;)Z
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Comparator<",
            "-TT;>;)Z"
        }
    .end annotation

    .line 65
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/data/DefArray;->needsSort(Ljava/util/Comparator;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 66
    invoke-virtual {p0}, Lcom/reandroid/dex/data/DefArray;->sortAnnotations()V

    const/4 p0, 0x0

    return p0

    .line 69
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/dex/data/DefArray;->onPreSort()Ljava/lang/Object;

    move-result-object v0

    .line 70
    invoke-super {p0, p1}, Lcom/reandroid/arsc/container/CountedBlockList;->sort(Ljava/util/Comparator;)Z

    move-result p1

    .line 71
    invoke-virtual {p0, v0}, Lcom/reandroid/dex/data/DefArray;->onPostSort(Ljava/lang/Object;)V

    return p1
.end method

.method sortAnnotations()V
    .locals 0

    return-void
.end method

.method public toSmali()Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/smali/model/SmaliDef;",
            ">;"
        }
    .end annotation

    .line 260
    invoke-virtual {p0}, Lcom/reandroid/dex/data/DefArray;->iterator()Ljava/util/Iterator;

    move-result-object p0

    new-instance v0, Lcom/reandroid/dex/data/DefArray$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lcom/reandroid/dex/data/DefArray$$ExternalSyntheticLambda0;-><init>()V

    invoke-static {p0, v0}, Lcom/reandroid/utils/collection/ComputeIterator;->of(Ljava/util/Iterator;Ljava/util/function/Function;)Ljava/util/Iterator;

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

    .line 221
    new-instance v0, Lcom/reandroid/dex/data/DefArray$1;

    invoke-virtual {p0}, Lcom/reandroid/dex/data/DefArray;->iterator()Ljava/util/Iterator;

    move-result-object v1

    invoke-direct {v0, p0, v1}, Lcom/reandroid/dex/data/DefArray$1;-><init>(Lcom/reandroid/dex/data/DefArray;Ljava/util/Iterator;)V

    return-object v0
.end method

.method public uses(Lcom/reandroid/dex/key/Key;)Z
    .locals 4

    .line 210
    invoke-virtual {p0}, Lcom/reandroid/dex/data/DefArray;->size()I

    move-result v0

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    if-ge v2, v0, :cond_1

    .line 212
    invoke-virtual {p0, v2}, Lcom/reandroid/dex/data/DefArray;->get(I)Lcom/reandroid/arsc/base/Block;

    move-result-object v3

    check-cast v3, Lcom/reandroid/dex/data/Def;

    invoke-virtual {v3, p1}, Lcom/reandroid/dex/data/Def;->uses(Lcom/reandroid/dex/key/Key;)Z

    move-result v3

    if-eqz v3, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    return v1
.end method
