.class public Lcom/reandroid/dex/data/AnnotationSet;
.super Lcom/reandroid/dex/data/AnnotationsList;
.source "AnnotationSet.java"

# interfaces
.implements Lcom/reandroid/dex/key/KeyReference;
.implements Lcom/reandroid/dex/smali/SmaliFormat;
.implements Lcom/reandroid/dex/base/PositionAlignedItem;
.implements Lcom/reandroid/dex/common/FullRefresh;
.implements Lcom/reandroid/dex/program/AnnotatedProgram;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/reandroid/dex/data/AnnotationSet$EmptyAnnotationSet;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/reandroid/dex/data/AnnotationsList<",
        "Lcom/reandroid/dex/data/AnnotationItem;",
        ">;",
        "Lcom/reandroid/dex/key/KeyReference;",
        "Lcom/reandroid/dex/smali/SmaliFormat;",
        "Lcom/reandroid/dex/base/PositionAlignedItem;",
        "Lcom/reandroid/dex/common/FullRefresh;",
        "Lcom/reandroid/dex/program/AnnotatedProgram;"
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 3

    .line 51
    sget-object v0, Lcom/reandroid/dex/sections/SectionType;->ANNOTATION_ITEM:Lcom/reandroid/dex/sections/SectionType;

    sget v1, Lcom/reandroid/dex/base/UsageMarker;->USAGE_ANNOTATION:I

    new-instance v2, Lcom/reandroid/dex/base/DexPositionAlign;

    invoke-direct {v2}, Lcom/reandroid/dex/base/DexPositionAlign;-><init>()V

    invoke-direct {p0, v0, v1, v2}, Lcom/reandroid/dex/data/AnnotationsList;-><init>(Lcom/reandroid/dex/sections/SectionType;ILcom/reandroid/dex/base/DexPositionAlign;)V

    return-void
.end method

.method private addNew(Lcom/reandroid/dex/key/TypeKey;Ljava/lang/String;)Lcom/reandroid/dex/data/AnnotationItem;
    .locals 0

    .line 149
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/data/AnnotationSet;->getOrCreate(Lcom/reandroid/dex/key/TypeKey;)Lcom/reandroid/dex/data/AnnotationItem;

    move-result-object p0

    .line 150
    invoke-virtual {p0, p2}, Lcom/reandroid/dex/data/AnnotationItem;->getOrCreate(Ljava/lang/String;)Lcom/reandroid/dex/data/AnnotationElement;

    return-object p0
.end method

.method private addNewItem(Lcom/reandroid/dex/key/TypeKey;)Lcom/reandroid/dex/data/AnnotationItem;
    .locals 0

    .line 144
    invoke-virtual {p0}, Lcom/reandroid/dex/data/AnnotationSet;->addNewItem()Lcom/reandroid/dex/data/DataItem;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/data/AnnotationItem;

    .line 145
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/data/AnnotationItem;->setType(Lcom/reandroid/dex/key/TypeKey;)V

    return-object p0
.end method

.method static synthetic lambda$getAll$3(Lcom/reandroid/dex/key/TypeKey;Lcom/reandroid/dex/data/AnnotationItem;)Z
    .locals 0

    .line 119
    invoke-virtual {p1}, Lcom/reandroid/dex/data/AnnotationItem;->getType()Lcom/reandroid/dex/key/TypeKey;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/key/TypeKey;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method static synthetic lambda$remove$0(Lcom/reandroid/dex/key/TypeKey;Lcom/reandroid/dex/data/AnnotationItem;)Z
    .locals 0

    .line 55
    invoke-virtual {p1}, Lcom/reandroid/dex/data/AnnotationItem;->getType()Lcom/reandroid/dex/key/TypeKey;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/reandroid/utils/ObjectsUtil;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method static synthetic lambda$remove$1(Lcom/reandroid/dex/key/AnnotationItemKey;Lcom/reandroid/dex/data/AnnotationItem;)Z
    .locals 0

    .line 58
    invoke-virtual {p1}, Lcom/reandroid/dex/data/AnnotationItem;->getKey()Lcom/reandroid/dex/key/AnnotationItemKey;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/reandroid/utils/ObjectsUtil;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method static synthetic lambda$removeAnnotationIf$2(Ljava/util/function/Predicate;Lcom/reandroid/dex/data/AnnotationItem;)Z
    .locals 0

    .line 61
    invoke-virtual {p1}, Lcom/reandroid/dex/data/AnnotationItem;->getKey()Lcom/reandroid/dex/key/AnnotationItemKey;

    move-result-object p1

    invoke-interface {p0, p1}, Ljava/util/function/Predicate;->test(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method


# virtual methods
.method public addAnnotation(Lcom/reandroid/dex/key/AnnotationItemKey;)V
    .locals 1

    .line 237
    invoke-virtual {p1}, Lcom/reandroid/dex/key/AnnotationItemKey;->getType()Lcom/reandroid/dex/key/TypeKey;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/data/AnnotationSet;->remove(Lcom/reandroid/dex/key/TypeKey;)Z

    .line 238
    invoke-virtual {p0}, Lcom/reandroid/dex/data/AnnotationSet;->addNewItem()Lcom/reandroid/dex/data/DataItem;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/data/AnnotationItem;

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/data/AnnotationItem;->setKey(Lcom/reandroid/dex/key/Key;)V

    return-void
.end method

.method public append(Lcom/reandroid/dex/smali/SmaliWriter;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 269
    invoke-virtual {p0}, Lcom/reandroid/dex/data/AnnotationSet;->iterator()Ljava/util/Iterator;

    move-result-object p0

    invoke-virtual {p1, p0}, Lcom/reandroid/dex/smali/SmaliWriter;->appendAllWithDoubleNewLine(Ljava/util/Iterator;)V

    return-void
.end method

.method public clearAnnotations()V
    .locals 0

    .line 204
    invoke-virtual {p0}, Lcom/reandroid/dex/data/AnnotationSet;->clear()V

    return-void
.end method

.method public contains(Lcom/reandroid/dex/key/TypeKey;)Z
    .locals 1

    .line 122
    invoke-virtual {p0}, Lcom/reandroid/dex/data/AnnotationSet;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/dex/data/AnnotationItem;

    .line 123
    invoke-virtual {v0}, Lcom/reandroid/dex/data/AnnotationItem;->getType()Lcom/reandroid/dex/key/TypeKey;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/reandroid/dex/key/TypeKey;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_1
    const/4 p0, 0x0

    return p0
.end method

.method public fromSmali(Lcom/reandroid/dex/smali/model/SmaliAnnotationSet;)V
    .locals 1

    .line 260
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/model/SmaliAnnotationSet;->iterator()Ljava/util/Iterator;

    move-result-object p1

    .line 261
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 262
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/dex/smali/model/SmaliAnnotationItem;

    .line 263
    invoke-virtual {v0}, Lcom/reandroid/dex/smali/model/SmaliAnnotationItem;->getKey()Lcom/reandroid/dex/key/AnnotationItemKey;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/data/AnnotationSet;->getOrCreate(Lcom/reandroid/dex/key/AnnotationItemKey;)Lcom/reandroid/dex/data/AnnotationItem;

    goto :goto_0

    :cond_0
    return-void
.end method

.method public get(Lcom/reandroid/dex/key/AnnotationItemKey;)Lcom/reandroid/dex/data/AnnotationItem;
    .locals 2

    .line 170
    invoke-virtual {p0}, Lcom/reandroid/dex/data/AnnotationSet;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/dex/data/AnnotationItem;

    .line 171
    invoke-virtual {v0}, Lcom/reandroid/dex/data/AnnotationItem;->getKey()Lcom/reandroid/dex/key/AnnotationItemKey;

    move-result-object v1

    invoke-virtual {p1, v1}, Lcom/reandroid/dex/key/AnnotationItemKey;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    return-object v0

    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method public get(Lcom/reandroid/dex/key/TypeKey;)Lcom/reandroid/dex/data/AnnotationItem;
    .locals 2

    .line 111
    invoke-virtual {p0}, Lcom/reandroid/dex/data/AnnotationSet;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/dex/data/AnnotationItem;

    .line 112
    invoke-virtual {v0}, Lcom/reandroid/dex/data/AnnotationItem;->getType()Lcom/reandroid/dex/key/TypeKey;

    move-result-object v1

    invoke-virtual {p1, v1}, Lcom/reandroid/dex/key/TypeKey;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    return-object v0

    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method public get(Lcom/reandroid/dex/key/TypeKey;Ljava/lang/String;)Lcom/reandroid/dex/data/AnnotationItem;
    .locals 2

    .line 154
    invoke-virtual {p0}, Lcom/reandroid/dex/data/AnnotationSet;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/dex/data/AnnotationItem;

    .line 155
    invoke-virtual {v0}, Lcom/reandroid/dex/data/AnnotationItem;->getType()Lcom/reandroid/dex/key/TypeKey;

    move-result-object v1

    invoke-virtual {p1, v1}, Lcom/reandroid/dex/key/TypeKey;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 156
    invoke-virtual {v0, p2}, Lcom/reandroid/dex/data/AnnotationItem;->contains(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    return-object v0

    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method public getAll(Lcom/reandroid/dex/key/TypeKey;)Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/key/TypeKey;",
            ")",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/data/AnnotationItem;",
            ">;"
        }
    .end annotation

    .line 119
    invoke-virtual {p0}, Lcom/reandroid/dex/data/AnnotationSet;->iterator()Ljava/util/Iterator;

    move-result-object p0

    new-instance v0, Lcom/reandroid/dex/data/AnnotationSet$$ExternalSyntheticLambda1;

    invoke-direct {v0, p1}, Lcom/reandroid/dex/data/AnnotationSet$$ExternalSyntheticLambda1;-><init>(Lcom/reandroid/dex/key/TypeKey;)V

    invoke-static {p0, v0}, Lcom/reandroid/utils/collection/FilterIterator;->of(Ljava/util/Iterator;Ljava/util/function/Predicate;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public getAnnotation(Lcom/reandroid/dex/key/TypeKey;)Lcom/reandroid/dex/key/AnnotationItemKey;
    .locals 0

    .line 216
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/data/AnnotationSet;->get(Lcom/reandroid/dex/key/TypeKey;)Lcom/reandroid/dex/data/AnnotationItem;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 218
    invoke-virtual {p0}, Lcom/reandroid/dex/data/AnnotationItem;->getKey()Lcom/reandroid/dex/key/AnnotationItemKey;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public getAnnotation()Lcom/reandroid/dex/key/AnnotationSetKey;
    .locals 0

    .line 196
    invoke-virtual {p0}, Lcom/reandroid/dex/data/AnnotationSet;->getKey()Lcom/reandroid/dex/key/AnnotationSetKey;

    move-result-object p0

    return-object p0
.end method

.method public getAnnotationValue(Lcom/reandroid/dex/key/TypeKey;Ljava/lang/String;)Lcom/reandroid/dex/key/Key;
    .locals 0

    .line 224
    invoke-virtual {p0, p1, p2}, Lcom/reandroid/dex/data/AnnotationSet;->getValue(Lcom/reandroid/dex/key/TypeKey;Ljava/lang/String;)Lcom/reandroid/dex/value/DexValueBlock;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 226
    invoke-virtual {p0}, Lcom/reandroid/dex/value/DexValueBlock;->getKey()Lcom/reandroid/dex/key/Key;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public getElement(Lcom/reandroid/dex/key/TypeKey;Ljava/lang/String;)Lcom/reandroid/dex/data/AnnotationElement;
    .locals 0

    .line 104
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/data/AnnotationSet;->get(Lcom/reandroid/dex/key/TypeKey;)Lcom/reandroid/dex/data/AnnotationItem;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 106
    invoke-virtual {p0, p2}, Lcom/reandroid/dex/data/AnnotationItem;->get(Ljava/lang/String;)Lcom/reandroid/dex/data/AnnotationElement;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public getItemKey(I)Lcom/reandroid/dex/key/AnnotationItemKey;
    .locals 0

    .line 94
    invoke-super {p0, p1}, Lcom/reandroid/dex/data/AnnotationsList;->getItemKey(I)Lcom/reandroid/dex/key/Key;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/key/AnnotationItemKey;

    return-object p0
.end method

.method public bridge synthetic getItemKey(I)Lcom/reandroid/dex/key/Key;
    .locals 0

    .line 46
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/data/AnnotationSet;->getItemKey(I)Lcom/reandroid/dex/key/AnnotationItemKey;

    move-result-object p0

    return-object p0
.end method

.method public getKey()Lcom/reandroid/dex/key/AnnotationSetKey;
    .locals 2

    .line 70
    invoke-virtual {p0}, Lcom/reandroid/dex/data/AnnotationSet;->getLastKey()Lcom/reandroid/dex/key/Key;

    move-result-object v0

    check-cast v0, Lcom/reandroid/dex/key/AnnotationSetKey;

    if-eqz v0, :cond_0

    .line 71
    invoke-virtual {p0, v0}, Lcom/reandroid/dex/data/AnnotationSet;->equalsKey(Lcom/reandroid/dex/key/AnnotationsKey;)Z

    move-result v1

    if-eqz v1, :cond_0

    return-object v0

    .line 74
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/dex/data/AnnotationSet;->size()I

    move-result v0

    if-nez v0, :cond_1

    const/4 v0, 0x0

    goto :goto_0

    .line 79
    :cond_1
    new-array v0, v0, [Lcom/reandroid/dex/key/AnnotationItemKey;

    .line 80
    invoke-virtual {p0, v0}, Lcom/reandroid/dex/data/AnnotationSet;->getItemKeys([Lcom/reandroid/dex/key/Key;)V

    .line 82
    :goto_0
    invoke-static {v0}, Lcom/reandroid/dex/key/AnnotationSetKey;->of([Lcom/reandroid/dex/key/AnnotationItemKey;)Lcom/reandroid/dex/key/AnnotationSetKey;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/data/AnnotationSet;->checkKey(Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/Key;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/key/AnnotationSetKey;

    return-object p0
.end method

.method public bridge synthetic getKey()Lcom/reandroid/dex/key/AnnotationsKey;
    .locals 0

    .line 46
    invoke-virtual {p0}, Lcom/reandroid/dex/data/AnnotationSet;->getKey()Lcom/reandroid/dex/key/AnnotationSetKey;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic getKey()Lcom/reandroid/dex/key/Key;
    .locals 0

    .line 46
    invoke-virtual {p0}, Lcom/reandroid/dex/data/AnnotationSet;->getKey()Lcom/reandroid/dex/key/AnnotationSetKey;

    move-result-object p0

    return-object p0
.end method

.method public getOrCreate(Lcom/reandroid/dex/key/AnnotationItemKey;)Lcom/reandroid/dex/data/AnnotationItem;
    .locals 1

    .line 163
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/data/AnnotationSet;->get(Lcom/reandroid/dex/key/AnnotationItemKey;)Lcom/reandroid/dex/data/AnnotationItem;

    move-result-object v0

    if-nez v0, :cond_0

    .line 165
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/data/AnnotationSet;->addNewItem(Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/data/DataItem;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/data/AnnotationItem;

    return-object p0

    :cond_0
    return-object v0
.end method

.method public getOrCreate(Lcom/reandroid/dex/key/TypeKey;)Lcom/reandroid/dex/data/AnnotationItem;
    .locals 1

    .line 130
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/data/AnnotationSet;->get(Lcom/reandroid/dex/key/TypeKey;)Lcom/reandroid/dex/data/AnnotationItem;

    move-result-object v0

    if-eqz v0, :cond_0

    return-object v0

    .line 134
    :cond_0
    invoke-direct {p0, p1}, Lcom/reandroid/dex/data/AnnotationSet;->addNewItem(Lcom/reandroid/dex/key/TypeKey;)Lcom/reandroid/dex/data/AnnotationItem;

    move-result-object p0

    return-object p0
.end method

.method public getOrCreate(Lcom/reandroid/dex/key/TypeKey;Ljava/lang/String;)Lcom/reandroid/dex/data/AnnotationItem;
    .locals 1

    .line 137
    invoke-virtual {p0, p1, p2}, Lcom/reandroid/dex/data/AnnotationSet;->get(Lcom/reandroid/dex/key/TypeKey;Ljava/lang/String;)Lcom/reandroid/dex/data/AnnotationItem;

    move-result-object v0

    if-eqz v0, :cond_0

    return-object v0

    .line 141
    :cond_0
    invoke-direct {p0, p1, p2}, Lcom/reandroid/dex/data/AnnotationSet;->addNew(Lcom/reandroid/dex/key/TypeKey;Ljava/lang/String;)Lcom/reandroid/dex/data/AnnotationItem;

    move-result-object p0

    return-object p0
.end method

.method public getSectionType()Lcom/reandroid/dex/sections/SectionType;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/reandroid/dex/sections/SectionType<",
            "Lcom/reandroid/dex/data/AnnotationSet;",
            ">;"
        }
    .end annotation

    .line 90
    sget-object p0, Lcom/reandroid/dex/sections/SectionType;->ANNOTATION_SET:Lcom/reandroid/dex/sections/SectionType;

    return-object p0
.end method

.method public getValue(Lcom/reandroid/dex/key/TypeKey;Ljava/lang/String;)Lcom/reandroid/dex/value/DexValueBlock;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/key/TypeKey;",
            "Ljava/lang/String;",
            ")",
            "Lcom/reandroid/dex/value/DexValueBlock<",
            "*>;"
        }
    .end annotation

    .line 97
    invoke-virtual {p0, p1, p2}, Lcom/reandroid/dex/data/AnnotationSet;->getElement(Lcom/reandroid/dex/key/TypeKey;Ljava/lang/String;)Lcom/reandroid/dex/data/AnnotationElement;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 99
    invoke-virtual {p0}, Lcom/reandroid/dex/data/AnnotationElement;->getValueBlock()Lcom/reandroid/dex/value/DexValueBlock;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public hasAnnotation(Lcom/reandroid/dex/key/TypeKey;)Z
    .locals 0

    .line 212
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/data/AnnotationSet;->contains(Lcom/reandroid/dex/key/TypeKey;)Z

    move-result p0

    return p0
.end method

.method public hasAnnotations()Z
    .locals 0

    .line 208
    invoke-virtual {p0}, Lcom/reandroid/dex/data/AnnotationSet;->isEmpty()Z

    move-result p0

    xor-int/lit8 p0, p0, 0x1

    return p0
.end method

.method public isBlank()Z
    .locals 0

    .line 65
    invoke-virtual {p0}, Lcom/reandroid/dex/data/AnnotationSet;->isEmpty()Z

    move-result p0

    return p0
.end method

.method public merge(Lcom/reandroid/dex/data/AnnotationSet;)V
    .locals 1

    if-eq p1, p0, :cond_0

    .line 255
    invoke-virtual {p1}, Lcom/reandroid/dex/data/AnnotationSet;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/dex/data/AnnotationItem;

    .line 256
    invoke-virtual {v0}, Lcom/reandroid/dex/data/AnnotationItem;->getKey()Lcom/reandroid/dex/key/AnnotationItemKey;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/data/AnnotationSet;->addNewItem(Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/data/DataItem;

    goto :goto_0

    :cond_0
    return-void
.end method

.method public refreshFull()V
    .locals 0

    .line 185
    invoke-virtual {p0}, Lcom/reandroid/dex/data/AnnotationSet;->sort()Z

    return-void
.end method

.method public remove(Lcom/reandroid/dex/key/AnnotationItemKey;)Z
    .locals 1

    .line 58
    new-instance v0, Lcom/reandroid/dex/data/AnnotationSet$$ExternalSyntheticLambda3;

    invoke-direct {v0, p1}, Lcom/reandroid/dex/data/AnnotationSet$$ExternalSyntheticLambda3;-><init>(Lcom/reandroid/dex/key/AnnotationItemKey;)V

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/data/AnnotationSet;->removeIf(Ljava/util/function/Predicate;)Z

    move-result p0

    return p0
.end method

.method public remove(Lcom/reandroid/dex/key/TypeKey;)Z
    .locals 1

    .line 55
    new-instance v0, Lcom/reandroid/dex/data/AnnotationSet$$ExternalSyntheticLambda0;

    invoke-direct {v0, p1}, Lcom/reandroid/dex/data/AnnotationSet$$ExternalSyntheticLambda0;-><init>(Lcom/reandroid/dex/key/TypeKey;)V

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/data/AnnotationSet;->removeIf(Ljava/util/function/Predicate;)Z

    move-result p0

    return p0
.end method

.method public removeAnnotation(Lcom/reandroid/dex/key/TypeKey;)Z
    .locals 0

    .line 233
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/data/AnnotationSet;->remove(Lcom/reandroid/dex/key/TypeKey;)Z

    move-result p0

    return p0
.end method

.method public removeAnnotationIf(Ljava/util/function/Predicate;)Z
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/function/Predicate<",
            "-",
            "Lcom/reandroid/dex/key/AnnotationItemKey;",
            ">;)Z"
        }
    .end annotation

    .line 61
    new-instance v0, Lcom/reandroid/dex/data/AnnotationSet$$ExternalSyntheticLambda2;

    invoke-direct {v0, p1}, Lcom/reandroid/dex/data/AnnotationSet$$ExternalSyntheticLambda2;-><init>(Ljava/util/function/Predicate;)V

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/data/AnnotationSet;->removeIf(Ljava/util/function/Predicate;)Z

    move-result p0

    return p0
.end method

.method public replaceKeys(Lcom/reandroid/dex/key/Key;Lcom/reandroid/dex/key/Key;)V
    .locals 1

    .line 179
    invoke-virtual {p0}, Lcom/reandroid/dex/data/AnnotationSet;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/dex/data/AnnotationItem;

    .line 180
    invoke-virtual {v0, p1, p2}, Lcom/reandroid/dex/data/AnnotationItem;->replaceKeys(Lcom/reandroid/dex/key/Key;Lcom/reandroid/dex/key/Key;)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public setAnnotation(Lcom/reandroid/dex/key/AnnotationSetKey;)V
    .locals 0

    .line 200
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/data/AnnotationSet;->setKey(Lcom/reandroid/dex/key/Key;)V

    return-void
.end method

.method public setKey(Lcom/reandroid/dex/key/Key;)V
    .locals 0

    .line 86
    invoke-super {p0, p1}, Lcom/reandroid/dex/data/AnnotationsList;->setKey(Lcom/reandroid/dex/key/Key;)V

    return-void
.end method

.method public sort()Z
    .locals 1

    .line 188
    invoke-static {}, Lcom/reandroid/utils/CompareUtil;->getComparableComparator()Ljava/util/Comparator;

    move-result-object v0

    invoke-super {p0, v0}, Lcom/reandroid/dex/data/AnnotationsList;->sort(Ljava/util/Comparator;)Z

    move-result p0

    return p0
.end method

.method public toString()Ljava/lang/String;
    .locals 1

    .line 274
    invoke-virtual {p0}, Lcom/reandroid/dex/data/AnnotationSet;->getOffsetReference()Lcom/reandroid/arsc/item/IntegerReference;

    move-result-object v0

    if-nez v0, :cond_0

    .line 275
    invoke-super {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 277
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/dex/data/AnnotationSet;->size()I

    move-result v0

    if-nez v0, :cond_1

    .line 279
    const-string p0, "@EMPTY"

    return-object p0

    .line 281
    :cond_1
    invoke-virtual {p0}, Lcom/reandroid/dex/data/AnnotationSet;->iterator()Ljava/util/Iterator;

    move-result-object p0

    const-string v0, ", "

    invoke-static {p0, v0}, Lcom/reandroid/utils/StringsUtil;->join(Ljava/util/Iterator;Ljava/lang/Object;)Ljava/lang/String;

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

    .line 244
    new-instance v0, Lcom/reandroid/dex/data/AnnotationSet$1;

    invoke-virtual {p0}, Lcom/reandroid/dex/data/AnnotationSet;->iterator()Ljava/util/Iterator;

    move-result-object v1

    invoke-direct {v0, p0, v1}, Lcom/reandroid/dex/data/AnnotationSet$1;-><init>(Lcom/reandroid/dex/data/AnnotationSet;Ljava/util/Iterator;)V

    return-object v0
.end method
