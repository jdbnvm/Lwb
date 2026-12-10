.class public abstract Lcom/reandroid/dex/data/Def;
.super Lcom/reandroid/dex/data/FixedDexContainerWithTool;
.source "Def.java"

# interfaces
.implements Lcom/reandroid/dex/common/IdDefinition;
.implements Lcom/reandroid/dex/program/MemberProgram;
.implements Lcom/reandroid/dex/common/EditableItem;
.implements Ljava/lang/Comparable;
.implements Lcom/reandroid/dex/smali/SmaliRegion;
.implements Lcom/reandroid/dex/common/DefIndex;
.implements Lcom/reandroid/dex/common/IdUsageIterator;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Lcom/reandroid/dex/id/IdItem;",
        ">",
        "Lcom/reandroid/dex/data/FixedDexContainerWithTool;",
        "Lcom/reandroid/dex/common/IdDefinition<",
        "TT;>;",
        "Lcom/reandroid/dex/program/MemberProgram;",
        "Lcom/reandroid/dex/common/EditableItem;",
        "Ljava/lang/Comparable<",
        "Lcom/reandroid/dex/data/Def<",
        "TT;>;>;",
        "Lcom/reandroid/dex/smali/SmaliRegion;",
        "Lcom/reandroid/dex/common/DefIndex;",
        "Lcom/reandroid/dex/common/IdUsageIterator;"
    }
.end annotation


# instance fields
.field private final accessFlags:Lcom/reandroid/dex/base/Ule128Item;

.field private hiddenApiFlagValue:Lcom/reandroid/dex/data/HiddenApiFlagValue;

.field private mCachedIndex:I

.field private mCachedIndexUpdated:Z

.field private mDefId:Lcom/reandroid/dex/id/IdItem;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "TT;"
        }
    .end annotation
.end field

.field private final relativeId:Lcom/reandroid/dex/base/Ule128Item;

.field private final sectionType:Lcom/reandroid/dex/sections/SectionType;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/sections/SectionType<",
            "TT;>;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(ILcom/reandroid/dex/sections/SectionType;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Lcom/reandroid/dex/sections/SectionType<",
            "TT;>;)V"
        }
    .end annotation

    add-int/lit8 p1, p1, 0x2

    .line 61
    invoke-direct {p0, p1}, Lcom/reandroid/dex/data/FixedDexContainerWithTool;-><init>(I)V

    .line 62
    iput-object p2, p0, Lcom/reandroid/dex/data/Def;->sectionType:Lcom/reandroid/dex/sections/SectionType;

    .line 63
    new-instance p1, Lcom/reandroid/dex/base/Ule128Item;

    const/4 p2, 0x1

    invoke-direct {p1, p2}, Lcom/reandroid/dex/base/Ule128Item;-><init>(Z)V

    iput-object p1, p0, Lcom/reandroid/dex/data/Def;->relativeId:Lcom/reandroid/dex/base/Ule128Item;

    .line 64
    new-instance v0, Lcom/reandroid/dex/base/Ule128Item;

    invoke-direct {v0}, Lcom/reandroid/dex/base/Ule128Item;-><init>()V

    iput-object v0, p0, Lcom/reandroid/dex/data/Def;->accessFlags:Lcom/reandroid/dex/base/Ule128Item;

    const/4 v1, 0x0

    .line 65
    invoke-virtual {p0, v1, p1}, Lcom/reandroid/dex/data/Def;->addChild(ILcom/reandroid/arsc/base/Block;)V

    .line 66
    invoke-virtual {p0, p2, v0}, Lcom/reandroid/dex/data/Def;->addChild(ILcom/reandroid/arsc/base/Block;)V

    return-void
.end method

.method private cacheItem()V
    .locals 2

    .line 339
    iget-object v0, p0, Lcom/reandroid/dex/data/Def;->sectionType:Lcom/reandroid/dex/sections/SectionType;

    invoke-virtual {p0}, Lcom/reandroid/dex/data/Def;->getDefinitionIndex()I

    move-result v1

    invoke-virtual {p0, v0, v1}, Lcom/reandroid/dex/data/Def;->getSectionItem(Lcom/reandroid/dex/sections/SectionType;I)Lcom/reandroid/dex/common/SectionItem;

    move-result-object v0

    check-cast v0, Lcom/reandroid/dex/id/IdItem;

    iput-object v0, p0, Lcom/reandroid/dex/data/Def;->mDefId:Lcom/reandroid/dex/id/IdItem;

    if-eqz v0, :cond_0

    .line 341
    sget p0, Lcom/reandroid/dex/id/IdItem;->USAGE_DEFINITION:I

    invoke-virtual {v0, p0}, Lcom/reandroid/dex/id/IdItem;->addUsageType(I)V

    :cond_0
    return-void
.end method

.method private calculateDefinitionIndex()I
    .locals 2

    .line 302
    invoke-direct {p0}, Lcom/reandroid/dex/data/Def;->getParentArray()Lcom/reandroid/dex/data/DefArray;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 304
    invoke-virtual {p0}, Lcom/reandroid/dex/data/Def;->getIndex()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    invoke-virtual {v0, v1}, Lcom/reandroid/dex/data/DefArray;->get(I)Lcom/reandroid/arsc/base/Block;

    move-result-object v0

    check-cast v0, Lcom/reandroid/dex/data/Def;

    if-eqz v0, :cond_0

    .line 306
    invoke-virtual {p0}, Lcom/reandroid/dex/data/Def;->getRelativeIdValue()I

    move-result p0

    invoke-virtual {v0}, Lcom/reandroid/dex/data/Def;->getDefinitionIndex()I

    move-result v0

    add-int/2addr p0, v0

    return p0

    .line 309
    :cond_0
    iget-object p0, p0, Lcom/reandroid/dex/data/Def;->relativeId:Lcom/reandroid/dex/base/Ule128Item;

    invoke-virtual {p0}, Lcom/reandroid/dex/base/Ule128Item;->get()I

    move-result p0

    return p0
.end method

.method private getClassData()Lcom/reandroid/dex/data/ClassData;
    .locals 0

    .line 322
    invoke-direct {p0}, Lcom/reandroid/dex/data/Def;->getParentArray()Lcom/reandroid/dex/data/DefArray;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 324
    invoke-virtual {p0}, Lcom/reandroid/dex/data/DefArray;->getClassData()Lcom/reandroid/dex/data/ClassData;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method private getParentArray()Lcom/reandroid/dex/data/DefArray;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/reandroid/dex/data/DefArray<",
            "Lcom/reandroid/dex/data/Def<",
            "TT;>;>;"
        }
    .end annotation

    .line 330
    invoke-virtual {p0}, Lcom/reandroid/dex/data/Def;->getParent()Lcom/reandroid/arsc/base/Block;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/data/DefArray;

    return-object p0
.end method

.method private getPreviousIdIndex()I
    .locals 1

    .line 312
    invoke-direct {p0}, Lcom/reandroid/dex/data/Def;->getParentArray()Lcom/reandroid/dex/data/DefArray;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 314
    invoke-virtual {p0}, Lcom/reandroid/dex/data/Def;->getIndex()I

    move-result p0

    add-int/lit8 p0, p0, -0x1

    invoke-virtual {v0, p0}, Lcom/reandroid/dex/data/DefArray;->get(I)Lcom/reandroid/arsc/base/Block;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/data/Def;

    if-eqz p0, :cond_0

    .line 316
    invoke-virtual {p0}, Lcom/reandroid/dex/data/Def;->getDefinitionIndex()I

    move-result p0

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method private updateHiddenApiFlag()V
    .locals 1

    .line 364
    iget-object v0, p0, Lcom/reandroid/dex/data/Def;->hiddenApiFlagValue:Lcom/reandroid/dex/data/HiddenApiFlagValue;

    if-eqz v0, :cond_0

    .line 365
    invoke-virtual {v0}, Lcom/reandroid/dex/data/HiddenApiFlagValue;->isRemoved()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    .line 366
    iput-object v0, p0, Lcom/reandroid/dex/data/Def;->hiddenApiFlagValue:Lcom/reandroid/dex/data/HiddenApiFlagValue;

    :cond_0
    return-void
.end method

.method private updateIndex()V
    .locals 3

    .line 351
    invoke-virtual {p0}, Lcom/reandroid/dex/data/Def;->resetIndex()V

    .line 352
    iget-object v0, p0, Lcom/reandroid/dex/data/Def;->mDefId:Lcom/reandroid/dex/id/IdItem;

    .line 353
    invoke-virtual {v0}, Lcom/reandroid/dex/id/IdItem;->getReplace()Lcom/reandroid/dex/common/SectionItem;

    move-result-object v0

    check-cast v0, Lcom/reandroid/dex/id/IdItem;

    .line 354
    iput-object v0, p0, Lcom/reandroid/dex/data/Def;->mDefId:Lcom/reandroid/dex/id/IdItem;

    .line 355
    invoke-direct {p0}, Lcom/reandroid/dex/data/Def;->getPreviousIdIndex()I

    move-result v1

    .line 356
    invoke-virtual {v0}, Lcom/reandroid/dex/id/IdItem;->getIndex()I

    move-result v2

    sub-int/2addr v2, v1

    .line 357
    iget-object p0, p0, Lcom/reandroid/dex/data/Def;->relativeId:Lcom/reandroid/dex/base/Ule128Item;

    invoke-virtual {p0, v2}, Lcom/reandroid/dex/base/Ule128Item;->set(I)V

    .line 358
    sget p0, Lcom/reandroid/dex/id/IdItem;->USAGE_DEFINITION:I

    invoke-virtual {v0, p0}, Lcom/reandroid/dex/id/IdItem;->addUsageType(I)V

    return-void
.end method


# virtual methods
.method public addHiddenApiFlag(Lcom/reandroid/dex/common/HiddenApiFlag;)V
    .locals 0

    if-eqz p1, :cond_0

    .line 129
    invoke-virtual {p0}, Lcom/reandroid/dex/data/Def;->getOrCreateHiddenApiFlagValue()Lcom/reandroid/dex/data/HiddenApiFlagValue;

    move-result-object p0

    .line 130
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/data/HiddenApiFlagValue;->add(Lcom/reandroid/dex/common/HiddenApiFlag;)V

    :cond_0
    return-void
.end method

.method public addHiddenApiFlags(Ljava/util/Iterator;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/common/HiddenApiFlag;",
            ">;)V"
        }
    .end annotation

    .line 123
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 124
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/dex/common/HiddenApiFlag;

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/data/Def;->addHiddenApiFlag(Lcom/reandroid/dex/common/HiddenApiFlag;)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public clearAnnotations()V
    .locals 1

    .line 90
    invoke-static {}, Lcom/reandroid/dex/key/AnnotationSetKey;->empty()Lcom/reandroid/dex/key/AnnotationSetKey;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/data/Def;->setAnnotation(Lcom/reandroid/dex/key/AnnotationSetKey;)V

    return-void
.end method

.method public compareTo(Lcom/reandroid/dex/data/Def;)I
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/data/Def<",
            "TT;>;)I"
        }
    .end annotation

    if-nez p1, :cond_0

    const/4 p0, -0x1

    return p0

    .line 413
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/dex/data/Def;->getId()Lcom/reandroid/dex/id/IdItem;

    move-result-object p0

    invoke-virtual {p1}, Lcom/reandroid/dex/data/Def;->getId()Lcom/reandroid/dex/id/IdItem;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/reandroid/dex/common/SectionTool;->compareIdx(Lcom/reandroid/dex/common/SectionItem;Lcom/reandroid/dex/common/SectionItem;)I

    move-result p0

    return p0
.end method

.method public bridge synthetic compareTo(Ljava/lang/Object;)I
    .locals 0

    .line 48
    check-cast p1, Lcom/reandroid/dex/data/Def;

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/data/Def;->compareTo(Lcom/reandroid/dex/data/Def;)I

    move-result p0

    return p0
.end method

.method public editInternal(Lcom/reandroid/arsc/base/Block;)V
    .locals 0

    return-void
.end method

.method public abstract fromSmali(Lcom/reandroid/dex/smali/model/Smali;)V
.end method

.method public getAccessFlagsValue()I
    .locals 0

    .line 271
    iget-object p0, p0, Lcom/reandroid/dex/data/Def;->accessFlags:Lcom/reandroid/dex/base/Ule128Item;

    invoke-virtual {p0}, Lcom/reandroid/dex/base/Ule128Item;->get()I

    move-result p0

    return p0
.end method

.method public getAnnotation(Lcom/reandroid/dex/key/TypeKey;)Lcom/reandroid/dex/key/AnnotationItemKey;
    .locals 1

    .line 100
    invoke-virtual {p0}, Lcom/reandroid/dex/data/Def;->getAnnotationsDirectory()Lcom/reandroid/dex/data/AnnotationsDirectory;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 102
    invoke-virtual {v0, p0, p1}, Lcom/reandroid/dex/data/AnnotationsDirectory;->getAnnotation(Lcom/reandroid/dex/common/DefIndex;Lcom/reandroid/dex/key/TypeKey;)Lcom/reandroid/dex/key/AnnotationItemKey;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public getAnnotation()Lcom/reandroid/dex/key/AnnotationSetKey;
    .locals 1

    .line 70
    invoke-virtual {p0}, Lcom/reandroid/dex/data/Def;->getAnnotationsDirectory()Lcom/reandroid/dex/data/AnnotationsDirectory;

    move-result-object v0

    if-nez v0, :cond_0

    .line 72
    invoke-static {}, Lcom/reandroid/dex/key/AnnotationSetKey;->empty()Lcom/reandroid/dex/key/AnnotationSetKey;

    move-result-object p0

    return-object p0

    .line 74
    :cond_0
    invoke-virtual {v0, p0}, Lcom/reandroid/dex/data/AnnotationsDirectory;->get(Lcom/reandroid/dex/common/DefIndex;)Lcom/reandroid/dex/key/AnnotationSetKey;

    move-result-object p0

    return-object p0
.end method

.method public getAnnotationValue(Lcom/reandroid/dex/key/TypeKey;Ljava/lang/String;)Lcom/reandroid/dex/key/Key;
    .locals 1

    .line 108
    invoke-virtual {p0}, Lcom/reandroid/dex/data/Def;->getAnnotationsDirectory()Lcom/reandroid/dex/data/AnnotationsDirectory;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 110
    invoke-virtual {v0, p0, p1, p2}, Lcom/reandroid/dex/data/AnnotationsDirectory;->getAnnotationValue(Lcom/reandroid/dex/common/DefIndex;Lcom/reandroid/dex/key/TypeKey;Ljava/lang/String;)Lcom/reandroid/dex/key/Key;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public getAnnotationsDirectory()Lcom/reandroid/dex/data/AnnotationsDirectory;
    .locals 0

    .line 215
    invoke-virtual {p0}, Lcom/reandroid/dex/data/Def;->getClassId()Lcom/reandroid/dex/id/ClassId;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 217
    invoke-virtual {p0}, Lcom/reandroid/dex/id/ClassId;->getAnnotationsDirectory()Lcom/reandroid/dex/data/AnnotationsDirectory;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public getClassId()Lcom/reandroid/dex/id/ClassId;
    .locals 3

    .line 229
    invoke-direct {p0}, Lcom/reandroid/dex/data/Def;->getParentArray()Lcom/reandroid/dex/data/DefArray;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 231
    invoke-virtual {v0}, Lcom/reandroid/dex/data/DefArray;->getClassId()Lcom/reandroid/dex/id/ClassId;

    move-result-object v0

    if-eqz v0, :cond_0

    return-object v0

    .line 236
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/dex/data/Def;->getSectionList()Lcom/reandroid/dex/sections/SectionList;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_5

    .line 237
    invoke-virtual {v0}, Lcom/reandroid/dex/sections/SectionList;->isReading()Z

    move-result v0

    if-nez v0, :cond_5

    .line 240
    invoke-virtual {p0}, Lcom/reandroid/dex/data/Def;->getDefining()Lcom/reandroid/dex/key/TypeKey;

    move-result-object v0

    if-nez v0, :cond_1

    return-object v1

    .line 244
    :cond_1
    sget-object v2, Lcom/reandroid/dex/sections/SectionType;->CLASS_ID:Lcom/reandroid/dex/sections/SectionType;

    invoke-virtual {p0, v2}, Lcom/reandroid/dex/data/Def;->getPool(Lcom/reandroid/dex/sections/SectionType;)Lcom/reandroid/dex/pool/DexSectionPool;

    move-result-object v2

    if-nez v2, :cond_2

    return-object v1

    .line 248
    :cond_2
    invoke-virtual {v2, v0}, Lcom/reandroid/dex/pool/DexSectionPool;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/dex/id/ClassId;

    if-nez v0, :cond_3

    return-object v1

    .line 252
    :cond_3
    invoke-direct {p0}, Lcom/reandroid/dex/data/Def;->getClassData()Lcom/reandroid/dex/data/ClassData;

    move-result-object p0

    if-nez p0, :cond_4

    return-object v1

    .line 256
    :cond_4
    invoke-virtual {p0, v0}, Lcom/reandroid/dex/data/ClassData;->setClassId(Lcom/reandroid/dex/id/ClassId;)V

    return-object v0

    :cond_5
    return-object v1
.end method

.method public getDefining()Lcom/reandroid/dex/key/TypeKey;
    .locals 0

    .line 260
    invoke-virtual {p0}, Lcom/reandroid/dex/data/Def;->getKey()Lcom/reandroid/dex/key/MemberKey;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 262
    invoke-interface {p0}, Lcom/reandroid/dex/key/Key;->getDeclaring()Lcom/reandroid/dex/key/TypeKey;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public getDefinitionIndex()I
    .locals 1

    .line 295
    iget-boolean v0, p0, Lcom/reandroid/dex/data/Def;->mCachedIndexUpdated:Z

    if-nez v0, :cond_0

    const/4 v0, 0x1

    .line 296
    iput-boolean v0, p0, Lcom/reandroid/dex/data/Def;->mCachedIndexUpdated:Z

    .line 297
    invoke-direct {p0}, Lcom/reandroid/dex/data/Def;->calculateDefinitionIndex()I

    move-result v0

    iput v0, p0, Lcom/reandroid/dex/data/Def;->mCachedIndex:I

    .line 299
    :cond_0
    iget p0, p0, Lcom/reandroid/dex/data/Def;->mCachedIndex:I

    return p0
.end method

.method public getHiddenApiFlag()Lcom/reandroid/dex/data/HiddenApiFlagValue;
    .locals 0

    .line 177
    iget-object p0, p0, Lcom/reandroid/dex/data/Def;->hiddenApiFlagValue:Lcom/reandroid/dex/data/HiddenApiFlagValue;

    return-object p0
.end method

.method public getHiddenApiFlags()Ljava/util/Iterator;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/common/HiddenApiFlag;",
            ">;"
        }
    .end annotation

    .line 116
    invoke-virtual {p0}, Lcom/reandroid/dex/data/Def;->getHiddenApiFlag()Lcom/reandroid/dex/data/HiddenApiFlagValue;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 118
    invoke-virtual {p0}, Lcom/reandroid/dex/data/HiddenApiFlagValue;->iterator()Ljava/util/Iterator;

    move-result-object p0

    return-object p0

    .line 120
    :cond_0
    invoke-static {}, Lcom/reandroid/utils/collection/EmptyIterator;->of()Lcom/reandroid/utils/collection/EmptyIterator;

    move-result-object p0

    return-object p0
.end method

.method public getHiddenApiFlagsValue()I
    .locals 0

    .line 161
    invoke-virtual {p0}, Lcom/reandroid/dex/data/Def;->getHiddenApiFlag()Lcom/reandroid/dex/data/HiddenApiFlagValue;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 163
    invoke-virtual {p0}, Lcom/reandroid/dex/data/HiddenApiFlagValue;->get()I

    move-result p0

    return p0

    .line 165
    :cond_0
    sget p0, Lcom/reandroid/dex/common/HiddenApiFlag;->NO_RESTRICTION:I

    return p0
.end method

.method public getId()Lcom/reandroid/dex/id/IdItem;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TT;"
        }
    .end annotation

    .line 278
    iget-object p0, p0, Lcom/reandroid/dex/data/Def;->mDefId:Lcom/reandroid/dex/id/IdItem;

    return-object p0
.end method

.method public abstract getKey()Lcom/reandroid/dex/key/MemberKey;
.end method

.method public bridge synthetic getKey()Lcom/reandroid/dex/key/ProgramKey;
    .locals 0

    .line 48
    invoke-virtual {p0}, Lcom/reandroid/dex/data/Def;->getKey()Lcom/reandroid/dex/key/MemberKey;

    move-result-object p0

    return-object p0
.end method

.method public getOrCreateHiddenApiFlagValue()Lcom/reandroid/dex/data/HiddenApiFlagValue;
    .locals 2

    .line 148
    invoke-virtual {p0}, Lcom/reandroid/dex/data/Def;->getHiddenApiFlag()Lcom/reandroid/dex/data/HiddenApiFlagValue;

    move-result-object v0

    if-nez v0, :cond_1

    .line 150
    sget-object v0, Lcom/reandroid/dex/sections/SectionType;->HIDDEN_API:Lcom/reandroid/dex/sections/SectionType;

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/data/Def;->getOrCreateSection(Lcom/reandroid/dex/sections/SectionType;)Lcom/reandroid/dex/sections/Section;

    move-result-object v0

    const/4 v1, 0x0

    .line 151
    invoke-virtual {v0, v1}, Lcom/reandroid/dex/sections/Section;->get(I)Lcom/reandroid/dex/common/SectionItem;

    move-result-object v1

    check-cast v1, Lcom/reandroid/dex/data/HiddenApiRestrictions;

    if-nez v1, :cond_0

    .line 153
    invoke-virtual {v0}, Lcom/reandroid/dex/sections/Section;->createItem()Lcom/reandroid/dex/common/SectionItem;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Lcom/reandroid/dex/data/HiddenApiRestrictions;

    .line 155
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/dex/data/Def;->getKey()Lcom/reandroid/dex/key/MemberKey;

    move-result-object p0

    invoke-virtual {v1, p0}, Lcom/reandroid/dex/data/HiddenApiRestrictions;->getFlagValue(Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/data/HiddenApiFlagValue;

    move-result-object p0

    return-object p0

    :cond_1
    return-object v0
.end method

.method public getOrCreateUniqueAnnotationsDirectory()Lcom/reandroid/dex/data/AnnotationsDirectory;
    .locals 0

    .line 222
    invoke-virtual {p0}, Lcom/reandroid/dex/data/Def;->getClassId()Lcom/reandroid/dex/id/ClassId;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 224
    invoke-virtual {p0}, Lcom/reandroid/dex/id/ClassId;->getOrCreateUniqueAnnotationsDirectory()Lcom/reandroid/dex/data/AnnotationsDirectory;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public getRelativeIdValue()I
    .locals 0

    .line 267
    iget-object p0, p0, Lcom/reandroid/dex/data/Def;->relativeId:Lcom/reandroid/dex/base/Ule128Item;

    invoke-virtual {p0}, Lcom/reandroid/dex/base/Ule128Item;->get()I

    move-result p0

    return p0
.end method

.method public hasAnnotations()Z
    .locals 1

    .line 95
    invoke-virtual {p0}, Lcom/reandroid/dex/data/Def;->getAnnotationsDirectory()Lcom/reandroid/dex/data/AnnotationsDirectory;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 96
    invoke-virtual {v0, p0}, Lcom/reandroid/dex/data/AnnotationsDirectory;->contains(Lcom/reandroid/dex/common/DefIndex;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public isRemoved()Z
    .locals 2

    .line 191
    invoke-virtual {p0}, Lcom/reandroid/dex/data/Def;->getParent()Lcom/reandroid/arsc/base/Block;

    move-result-object v0

    const/4 v1, 0x1

    if-nez v0, :cond_0

    return v1

    .line 194
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/dex/data/Def;->getId()Lcom/reandroid/dex/id/IdItem;

    move-result-object p0

    if-eqz p0, :cond_1

    .line 195
    invoke-virtual {p0}, Lcom/reandroid/dex/id/IdItem;->isRemoved()Z

    move-result p0

    if-nez p0, :cond_1

    const/4 p0, 0x0

    return p0

    :cond_1
    return v1
.end method

.method public linkHiddenApiFlagValueInternal(Lcom/reandroid/dex/data/HiddenApiFlagValue;)V
    .locals 0

    .line 180
    iput-object p1, p0, Lcom/reandroid/dex/data/Def;->hiddenApiFlagValue:Lcom/reandroid/dex/data/HiddenApiFlagValue;

    return-void
.end method

.method public merge(Lcom/reandroid/dex/data/Def;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/data/Def<",
            "*>;)V"
        }
    .end annotation

    .line 397
    invoke-virtual {p1}, Lcom/reandroid/dex/data/Def;->getKey()Lcom/reandroid/dex/key/MemberKey;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/data/Def;->setItem(Lcom/reandroid/dex/key/Key;)V

    .line 398
    invoke-virtual {p1}, Lcom/reandroid/dex/data/Def;->getAccessFlagsValue()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/data/Def;->setAccessFlagsValue(I)V

    .line 399
    invoke-virtual {p1}, Lcom/reandroid/dex/data/Def;->getHiddenApiFlag()Lcom/reandroid/dex/data/HiddenApiFlagValue;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 401
    invoke-virtual {p1}, Lcom/reandroid/dex/data/HiddenApiFlagValue;->getRestriction()Lcom/reandroid/dex/common/HiddenApiFlag;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/data/Def;->addHiddenApiFlag(Lcom/reandroid/dex/common/HiddenApiFlag;)V

    .line 402
    invoke-virtual {p1}, Lcom/reandroid/dex/data/HiddenApiFlagValue;->getDomain()Lcom/reandroid/dex/common/HiddenApiFlag;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/data/Def;->addHiddenApiFlag(Lcom/reandroid/dex/common/HiddenApiFlag;)V

    :cond_0
    return-void
.end method

.method public onReadBytes(Lcom/reandroid/arsc/io/BlockReader;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 335
    invoke-super {p0, p1}, Lcom/reandroid/dex/data/FixedDexContainerWithTool;->onReadBytes(Lcom/reandroid/arsc/io/BlockReader;)V

    .line 336
    invoke-direct {p0}, Lcom/reandroid/dex/data/Def;->cacheItem()V

    return-void
.end method

.method protected onRefreshed()V
    .locals 0

    .line 346
    invoke-super {p0}, Lcom/reandroid/dex/data/FixedDexContainerWithTool;->onRefreshed()V

    .line 347
    invoke-direct {p0}, Lcom/reandroid/dex/data/Def;->updateIndex()V

    .line 348
    invoke-direct {p0}, Lcom/reandroid/dex/data/Def;->updateHiddenApiFlag()V

    return-void
.end method

.method onRemove()V
    .locals 2

    .line 198
    invoke-virtual {p0}, Lcom/reandroid/dex/data/Def;->getHiddenApiFlag()Lcom/reandroid/dex/data/HiddenApiFlagValue;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 200
    invoke-virtual {p0, v1}, Lcom/reandroid/dex/data/Def;->linkHiddenApiFlagValueInternal(Lcom/reandroid/dex/data/HiddenApiFlagValue;)V

    .line 201
    invoke-virtual {v0}, Lcom/reandroid/dex/data/HiddenApiFlagValue;->removeSelf()V

    :cond_0
    const/4 v0, 0x1

    .line 203
    iput-boolean v0, p0, Lcom/reandroid/dex/data/Def;->mCachedIndexUpdated:Z

    .line 204
    iput-object v1, p0, Lcom/reandroid/dex/data/Def;->mDefId:Lcom/reandroid/dex/id/IdItem;

    .line 205
    iget-object p0, p0, Lcom/reandroid/dex/data/Def;->relativeId:Lcom/reandroid/dex/base/Ule128Item;

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/base/Ule128Item;->set(I)V

    return-void
.end method

.method public removeHiddenApiFlag(Lcom/reandroid/dex/common/HiddenApiFlag;)V
    .locals 0

    if-eqz p1, :cond_0

    .line 135
    invoke-virtual {p0}, Lcom/reandroid/dex/data/Def;->getHiddenApiFlag()Lcom/reandroid/dex/data/HiddenApiFlagValue;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 137
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/data/HiddenApiFlagValue;->remove(Lcom/reandroid/dex/common/HiddenApiFlag;)V

    :cond_0
    return-void
.end method

.method public removeHiddenApiFlags()V
    .locals 0

    .line 142
    invoke-virtual {p0}, Lcom/reandroid/dex/data/Def;->getHiddenApiFlag()Lcom/reandroid/dex/data/HiddenApiFlagValue;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 144
    invoke-virtual {p0}, Lcom/reandroid/dex/data/HiddenApiFlagValue;->clear()V

    :cond_0
    return-void
.end method

.method public removeSelf()V
    .locals 1

    .line 184
    invoke-direct {p0}, Lcom/reandroid/dex/data/Def;->getParentArray()Lcom/reandroid/dex/data/DefArray;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 186
    invoke-virtual {v0, p0}, Lcom/reandroid/dex/data/DefArray;->remove(Lcom/reandroid/arsc/base/Block;)Z

    :cond_0
    return-void
.end method

.method public replaceKeys(Lcom/reandroid/dex/key/Key;Lcom/reandroid/dex/key/Key;)V
    .locals 1

    .line 371
    invoke-virtual {p0}, Lcom/reandroid/dex/data/Def;->getKey()Lcom/reandroid/dex/key/MemberKey;

    move-result-object v0

    .line 372
    invoke-interface {v0, p1, p2}, Lcom/reandroid/dex/key/Key;->replaceKey(Lcom/reandroid/dex/key/Key;Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/Key;

    move-result-object p1

    if-eq v0, p1, :cond_0

    .line 374
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/data/Def;->setItem(Lcom/reandroid/dex/key/Key;)V

    :cond_0
    return-void
.end method

.method resetIndex()V
    .locals 1

    const/4 v0, 0x0

    .line 361
    iput-boolean v0, p0, Lcom/reandroid/dex/data/Def;->mCachedIndexUpdated:Z

    return-void
.end method

.method public setAccessFlagsValue(I)V
    .locals 0

    .line 274
    iget-object p0, p0, Lcom/reandroid/dex/data/Def;->accessFlags:Lcom/reandroid/dex/base/Ule128Item;

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/base/Ule128Item;->set(I)V

    return-void
.end method

.method public setAnnotation(Lcom/reandroid/dex/key/AnnotationSetKey;)V
    .locals 1

    if-eqz p1, :cond_0

    .line 78
    invoke-virtual {p1}, Lcom/reandroid/dex/key/AnnotationSetKey;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    .line 85
    invoke-virtual {p0}, Lcom/reandroid/dex/data/Def;->getOrCreateUniqueAnnotationsDirectory()Lcom/reandroid/dex/data/AnnotationsDirectory;

    move-result-object v0

    invoke-virtual {v0, p0, p1}, Lcom/reandroid/dex/data/AnnotationsDirectory;->put(Lcom/reandroid/dex/common/DefIndex;Lcom/reandroid/dex/key/AnnotationSetKey;)V

    return-void

    .line 79
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/dex/data/Def;->getAnnotationsDirectory()Lcom/reandroid/dex/data/AnnotationsDirectory;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 80
    invoke-virtual {p1, p0}, Lcom/reandroid/dex/data/AnnotationsDirectory;->contains(Lcom/reandroid/dex/common/DefIndex;)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 81
    invoke-virtual {p0}, Lcom/reandroid/dex/data/Def;->getOrCreateUniqueAnnotationsDirectory()Lcom/reandroid/dex/data/AnnotationsDirectory;

    move-result-object p1

    const/4 v0, 0x0

    .line 82
    invoke-virtual {p1, p0, v0}, Lcom/reandroid/dex/data/AnnotationsDirectory;->put(Lcom/reandroid/dex/common/DefIndex;Lcom/reandroid/dex/key/AnnotationSetKey;)V

    :cond_1
    return-void
.end method

.method public setHiddenApiFlagsValue(I)V
    .locals 1

    .line 169
    sget v0, Lcom/reandroid/dex/common/HiddenApiFlag;->NO_RESTRICTION:I

    if-ne p1, v0, :cond_0

    .line 170
    invoke-virtual {p0}, Lcom/reandroid/dex/data/Def;->removeHiddenApiFlags()V

    return-void

    .line 172
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/dex/data/Def;->getOrCreateHiddenApiFlagValue()Lcom/reandroid/dex/data/HiddenApiFlagValue;

    move-result-object p0

    .line 173
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/data/HiddenApiFlagValue;->set(I)V

    return-void
.end method

.method setItem(Lcom/reandroid/dex/id/IdItem;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)V"
        }
    .end annotation

    .line 289
    iput-object p1, p0, Lcom/reandroid/dex/data/Def;->mDefId:Lcom/reandroid/dex/id/IdItem;

    .line 290
    invoke-direct {p0}, Lcom/reandroid/dex/data/Def;->updateIndex()V

    return-void
.end method

.method setItem(Lcom/reandroid/dex/key/Key;)V
    .locals 1

    .line 281
    invoke-virtual {p0}, Lcom/reandroid/dex/data/Def;->getId()Lcom/reandroid/dex/id/IdItem;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 282
    invoke-virtual {v0}, Lcom/reandroid/dex/id/IdItem;->getKey()Lcom/reandroid/dex/key/Key;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 285
    :cond_0
    iget-object v0, p0, Lcom/reandroid/dex/data/Def;->sectionType:Lcom/reandroid/dex/sections/SectionType;

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/data/Def;->getOrCreateSection(Lcom/reandroid/dex/sections/SectionType;)Lcom/reandroid/dex/sections/Section;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/reandroid/dex/sections/Section;->getOrCreate(Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/common/SectionItem;

    move-result-object p1

    check-cast p1, Lcom/reandroid/dex/id/IdItem;

    .line 286
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/data/Def;->setItem(Lcom/reandroid/dex/id/IdItem;)V

    return-void
.end method

.method public setKey(Lcom/reandroid/dex/key/Key;)V
    .locals 0

    .line 211
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/data/Def;->setItem(Lcom/reandroid/dex/key/Key;)V

    return-void
.end method

.method public abstract toSmali()Lcom/reandroid/dex/smali/model/SmaliDef;
.end method

.method public usedIds()Ljava/util/Iterator;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/id/IdItem;",
            ">;"
        }
    .end annotation

    .line 393
    invoke-virtual {p0}, Lcom/reandroid/dex/data/Def;->getId()Lcom/reandroid/dex/id/IdItem;

    move-result-object p0

    invoke-static {p0}, Lcom/reandroid/utils/collection/SingleIterator;->of(Ljava/lang/Object;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public uses(Lcom/reandroid/dex/key/Key;)Z
    .locals 1

    .line 385
    invoke-virtual {p0}, Lcom/reandroid/dex/data/Def;->getKey()Lcom/reandroid/dex/key/MemberKey;

    move-result-object p0

    .line 386
    invoke-virtual {p1, p0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p0, 0x0

    return p0

    .line 389
    :cond_0
    invoke-interface {p0, p1}, Lcom/reandroid/dex/key/Key;->uses(Lcom/reandroid/dex/key/Key;)Z

    move-result p0

    return p0
.end method
