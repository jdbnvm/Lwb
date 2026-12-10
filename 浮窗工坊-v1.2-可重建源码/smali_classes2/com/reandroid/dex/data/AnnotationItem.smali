.class public Lcom/reandroid/dex/data/AnnotationItem;
.super Lcom/reandroid/dex/data/DataItem;
.source "AnnotationItem.java"

# interfaces
.implements Ljava/lang/Comparable;
.implements Ljava/lang/Iterable;
.implements Lcom/reandroid/dex/key/KeyReference;
.implements Lcom/reandroid/dex/smali/SmaliRegion;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/reandroid/dex/data/AnnotationItem$WarpedAnnotation;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/reandroid/dex/data/DataItem;",
        "Ljava/lang/Comparable<",
        "Lcom/reandroid/dex/data/AnnotationItem;",
        ">;",
        "Ljava/lang/Iterable<",
        "Lcom/reandroid/dex/data/AnnotationElement;",
        ">;",
        "Lcom/reandroid/dex/key/KeyReference;",
        "Lcom/reandroid/dex/smali/SmaliRegion;"
    }
.end annotation


# instance fields
.field private final elementList:Lcom/reandroid/arsc/container/CountedBlockList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/arsc/container/CountedBlockList<",
            "Lcom/reandroid/dex/data/AnnotationElement;",
            ">;"
        }
    .end annotation
.end field

.field private final mValueEntry:Z

.field private final typeId:Lcom/reandroid/dex/reference/Ule128IdItemReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/reference/Ule128IdItemReference<",
            "Lcom/reandroid/dex/id/TypeId;",
            ">;"
        }
    .end annotation
.end field

.field private final visibility:Lcom/reandroid/arsc/item/ByteItem;


# direct methods
.method public constructor <init>()V
    .locals 1

    const/4 v0, 0x0

    .line 85
    invoke-direct {p0, v0}, Lcom/reandroid/dex/data/AnnotationItem;-><init>(Z)V

    return-void
.end method

.method public constructor <init>(Z)V
    .locals 5

    if-eqz p1, :cond_0

    const/4 v0, 0x3

    goto :goto_0

    :cond_0
    const/4 v0, 0x4

    .line 62
    :goto_0
    invoke-direct {p0, v0}, Lcom/reandroid/dex/data/DataItem;-><init>(I)V

    .line 63
    iput-boolean p1, p0, Lcom/reandroid/dex/data/AnnotationItem;->mValueEntry:Z

    if-eqz p1, :cond_1

    const/4 v0, 0x0

    goto :goto_1

    .line 68
    :cond_1
    new-instance v0, Lcom/reandroid/arsc/item/ByteItem;

    invoke-direct {v0}, Lcom/reandroid/arsc/item/ByteItem;-><init>()V

    .line 70
    :goto_1
    iput-object v0, p0, Lcom/reandroid/dex/data/AnnotationItem;->visibility:Lcom/reandroid/arsc/item/ByteItem;

    .line 71
    new-instance v1, Lcom/reandroid/dex/reference/Ule128IdItemReference;

    sget-object v2, Lcom/reandroid/dex/sections/SectionType;->TYPE_ID:Lcom/reandroid/dex/sections/SectionType;

    sget v3, Lcom/reandroid/dex/base/UsageMarker;->USAGE_ANNOTATION:I

    invoke-direct {v1, v2, v3}, Lcom/reandroid/dex/reference/Ule128IdItemReference;-><init>(Lcom/reandroid/dex/sections/SectionType;I)V

    iput-object v1, p0, Lcom/reandroid/dex/data/AnnotationItem;->typeId:Lcom/reandroid/dex/reference/Ule128IdItemReference;

    .line 72
    new-instance v2, Lcom/reandroid/dex/base/Ule128Item;

    invoke-direct {v2}, Lcom/reandroid/dex/base/Ule128Item;-><init>()V

    .line 73
    new-instance v3, Lcom/reandroid/arsc/container/CountedBlockList;

    sget-object v4, Lcom/reandroid/dex/data/AnnotationElement;->CREATOR:Lcom/reandroid/arsc/base/Creator;

    invoke-direct {v3, v4, v2}, Lcom/reandroid/arsc/container/CountedBlockList;-><init>(Lcom/reandroid/arsc/base/Creator;Lcom/reandroid/arsc/item/IntegerReference;)V

    iput-object v3, p0, Lcom/reandroid/dex/data/AnnotationItem;->elementList:Lcom/reandroid/arsc/container/CountedBlockList;

    const/4 v4, 0x0

    if-nez p1, :cond_2

    .line 77
    invoke-virtual {p0, v4, v0}, Lcom/reandroid/dex/data/AnnotationItem;->addChildBlock(ILcom/reandroid/arsc/base/Block;)V

    const/4 v4, 0x1

    :cond_2
    add-int/lit8 p1, v4, 0x1

    .line 80
    invoke-virtual {p0, v4, v1}, Lcom/reandroid/dex/data/AnnotationItem;->addChildBlock(ILcom/reandroid/arsc/base/Block;)V

    add-int/lit8 v4, v4, 0x2

    .line 81
    invoke-virtual {p0, p1, v2}, Lcom/reandroid/dex/data/AnnotationItem;->addChildBlock(ILcom/reandroid/arsc/base/Block;)V

    .line 82
    invoke-virtual {p0, v4, v3}, Lcom/reandroid/dex/data/AnnotationItem;->addChildBlock(ILcom/reandroid/arsc/base/Block;)V

    return-void
.end method

.method private equalsKey(Lcom/reandroid/dex/key/AnnotationItemKey;)Z
    .locals 5

    .line 114
    invoke-virtual {p0}, Lcom/reandroid/dex/data/AnnotationItem;->getVisibility()Lcom/reandroid/dex/common/AnnotationVisibility;

    move-result-object v0

    invoke-virtual {p1}, Lcom/reandroid/dex/key/AnnotationItemKey;->getVisibility()Lcom/reandroid/dex/common/AnnotationVisibility;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/reandroid/utils/ObjectsUtil;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_3

    .line 115
    invoke-virtual {p0}, Lcom/reandroid/dex/data/AnnotationItem;->getType()Lcom/reandroid/dex/key/TypeKey;

    move-result-object v0

    invoke-virtual {p1}, Lcom/reandroid/dex/key/AnnotationItemKey;->getType()Lcom/reandroid/dex/key/TypeKey;

    move-result-object v2

    invoke-static {v0, v2}, Lcom/reandroid/utils/ObjectsUtil;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 118
    invoke-virtual {p0}, Lcom/reandroid/dex/data/AnnotationItem;->size()I

    move-result v0

    .line 119
    invoke-virtual {p1}, Lcom/reandroid/dex/key/AnnotationItemKey;->size()I

    move-result v2

    if-eq v0, v2, :cond_0

    return v1

    :cond_0
    move v2, v1

    :goto_0
    if-ge v2, v0, :cond_2

    .line 123
    invoke-virtual {p0, v2}, Lcom/reandroid/dex/data/AnnotationItem;->get(I)Lcom/reandroid/dex/data/AnnotationElement;

    move-result-object v3

    if-eqz v3, :cond_1

    .line 124
    invoke-virtual {p1, v2}, Lcom/reandroid/dex/key/AnnotationItemKey;->get(I)Lcom/reandroid/dex/key/Key;

    move-result-object v4

    check-cast v4, Lcom/reandroid/dex/key/AnnotationElementKey;

    invoke-virtual {v3}, Lcom/reandroid/dex/data/AnnotationElement;->getKey()Lcom/reandroid/dex/key/AnnotationElementKey;

    move-result-object v3

    invoke-virtual {v4, v3}, Lcom/reandroid/dex/key/AnnotationElementKey;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    return v1

    :cond_2
    const/4 p0, 0x1

    return p0

    :cond_3
    return v1
.end method


# virtual methods
.method public add(Lcom/reandroid/dex/key/AnnotationElementKey;)V
    .locals 1

    .line 180
    invoke-virtual {p1}, Lcom/reandroid/dex/key/AnnotationElementKey;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/data/AnnotationItem;->get(Ljava/lang/String;)Lcom/reandroid/dex/data/AnnotationElement;

    move-result-object v0

    if-nez v0, :cond_0

    .line 182
    invoke-virtual {p0}, Lcom/reandroid/dex/data/AnnotationItem;->newElement()Lcom/reandroid/dex/data/AnnotationElement;

    move-result-object v0

    .line 184
    :cond_0
    invoke-virtual {v0, p1}, Lcom/reandroid/dex/data/AnnotationElement;->setKey(Lcom/reandroid/dex/key/Key;)V

    .line 185
    invoke-virtual {p0}, Lcom/reandroid/dex/data/AnnotationItem;->sort()V

    return-void
.end method

.method public add(Ljava/lang/String;Lcom/reandroid/dex/key/Key;)V
    .locals 1

    .line 171
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/data/AnnotationItem;->get(Ljava/lang/String;)Lcom/reandroid/dex/data/AnnotationElement;

    move-result-object v0

    if-nez v0, :cond_0

    .line 173
    invoke-virtual {p0}, Lcom/reandroid/dex/data/AnnotationItem;->newElement()Lcom/reandroid/dex/data/AnnotationElement;

    move-result-object v0

    .line 175
    :cond_0
    invoke-virtual {v0, p1}, Lcom/reandroid/dex/data/AnnotationElement;->setName(Ljava/lang/String;)V

    .line 176
    invoke-virtual {v0, p2}, Lcom/reandroid/dex/data/AnnotationElement;->setValue(Lcom/reandroid/dex/key/Key;)V

    .line 177
    invoke-virtual {p0}, Lcom/reandroid/dex/data/AnnotationItem;->sort()V

    return-void
.end method

.method public append(Lcom/reandroid/dex/smali/SmaliWriter;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 298
    invoke-virtual {p0}, Lcom/reandroid/dex/data/AnnotationItem;->getSmaliDirective()Lcom/reandroid/dex/smali/SmaliDirective;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/reandroid/dex/smali/SmaliDirective;->append(Lcom/reandroid/dex/smali/SmaliWriter;)V

    .line 299
    invoke-virtual {p0}, Lcom/reandroid/dex/data/AnnotationItem;->getVisibility()Lcom/reandroid/dex/common/AnnotationVisibility;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/reandroid/dex/smali/SmaliWriter;->appendOptional(Lcom/reandroid/dex/smali/SmaliFormat;)Z

    .line 300
    invoke-virtual {p0}, Lcom/reandroid/dex/data/AnnotationItem;->getTypeId()Lcom/reandroid/dex/id/TypeId;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/reandroid/dex/id/TypeId;->append(Lcom/reandroid/dex/smali/SmaliWriter;)V

    .line 301
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliWriter;->indentPlus()V

    .line 302
    invoke-virtual {p0}, Lcom/reandroid/dex/data/AnnotationItem;->iterator()Ljava/util/Iterator;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/reandroid/dex/smali/SmaliWriter;->appendAllWithDoubleNewLine(Ljava/util/Iterator;)V

    .line 303
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliWriter;->indentMinus()V

    .line 304
    invoke-virtual {p0}, Lcom/reandroid/dex/data/AnnotationItem;->getSmaliDirective()Lcom/reandroid/dex/smali/SmaliDirective;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/smali/SmaliDirective;->appendEnd(Lcom/reandroid/dex/smali/SmaliWriter;)V

    return-void
.end method

.method public asAnnotated()Lcom/reandroid/dex/program/AnnotatedProgram;
    .locals 1

    .line 270
    new-instance v0, Lcom/reandroid/dex/data/AnnotationItem$WarpedAnnotation;

    invoke-direct {v0, p0}, Lcom/reandroid/dex/data/AnnotationItem$WarpedAnnotation;-><init>(Lcom/reandroid/dex/data/AnnotationItem;)V

    return-object v0
.end method

.method public clear()V
    .locals 0

    .line 141
    iget-object p0, p0, Lcom/reandroid/dex/data/AnnotationItem;->elementList:Lcom/reandroid/arsc/container/CountedBlockList;

    invoke-virtual {p0}, Lcom/reandroid/arsc/container/CountedBlockList;->clearChildes()V

    return-void
.end method

.method public compareTo(Lcom/reandroid/dex/data/AnnotationItem;)I
    .locals 2

    if-nez p1, :cond_0

    const/4 p0, -0x1

    return p0

    :cond_0
    if-ne p1, p0, :cond_1

    const/4 p0, 0x0

    return p0

    .line 322
    :cond_1
    invoke-virtual {p0}, Lcom/reandroid/dex/data/AnnotationItem;->getTypeId()Lcom/reandroid/dex/id/TypeId;

    move-result-object v0

    invoke-virtual {p1}, Lcom/reandroid/dex/data/AnnotationItem;->getTypeId()Lcom/reandroid/dex/id/TypeId;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/reandroid/dex/common/SectionTool;->compareIdx(Lcom/reandroid/dex/common/SectionItem;Lcom/reandroid/dex/common/SectionItem;)I

    move-result v0

    if-eqz v0, :cond_2

    return v0

    .line 326
    :cond_2
    invoke-virtual {p0}, Lcom/reandroid/dex/data/AnnotationItem;->getVisibilityValue()I

    move-result p0

    invoke-virtual {p1}, Lcom/reandroid/dex/data/AnnotationItem;->getVisibilityValue()I

    move-result p1

    invoke-static {p0, p1}, Lcom/reandroid/utils/CompareUtil;->compare(II)I

    move-result p0

    return p0
.end method

.method public bridge synthetic compareTo(Ljava/lang/Object;)I
    .locals 0

    .line 51
    check-cast p1, Lcom/reandroid/dex/data/AnnotationItem;

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/data/AnnotationItem;->compareTo(Lcom/reandroid/dex/data/AnnotationItem;)I

    move-result p0

    return p0
.end method

.method public contains(Ljava/lang/String;)Z
    .locals 0

    .line 157
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/data/AnnotationItem;->get(Ljava/lang/String;)Lcom/reandroid/dex/data/AnnotationElement;

    move-result-object p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public editInternal(Lcom/reandroid/arsc/base/Block;)V
    .locals 0

    .line 265
    invoke-super {p0, p1}, Lcom/reandroid/dex/data/DataItem;->editInternal(Lcom/reandroid/arsc/base/Block;)V

    return-void
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 3

    if-ne p0, p1, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 v0, 0x0

    if-eqz p1, :cond_3

    .line 333
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    if-ne v1, v2, :cond_3

    .line 336
    check-cast p1, Lcom/reandroid/dex/data/AnnotationItem;

    .line 337
    invoke-virtual {p0}, Lcom/reandroid/dex/data/AnnotationItem;->getType()Lcom/reandroid/dex/key/TypeKey;

    move-result-object v1

    invoke-virtual {p1}, Lcom/reandroid/dex/data/AnnotationItem;->getType()Lcom/reandroid/dex/key/TypeKey;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/reandroid/utils/ObjectsUtil;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    return v0

    .line 340
    :cond_1
    invoke-virtual {p0}, Lcom/reandroid/dex/data/AnnotationItem;->getVisibilityValue()I

    move-result v1

    invoke-virtual {p1}, Lcom/reandroid/dex/data/AnnotationItem;->getVisibilityValue()I

    move-result v2

    if-eq v1, v2, :cond_2

    return v0

    .line 343
    :cond_2
    iget-object p0, p0, Lcom/reandroid/dex/data/AnnotationItem;->elementList:Lcom/reandroid/arsc/container/CountedBlockList;

    iget-object p1, p1, Lcom/reandroid/dex/data/AnnotationItem;->elementList:Lcom/reandroid/arsc/container/CountedBlockList;

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/container/CountedBlockList;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0

    :cond_3
    return v0
.end method

.method public fromSmali(Lcom/reandroid/dex/smali/model/SmaliAnnotationItem;)V
    .locals 4

    .line 287
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/model/SmaliAnnotationItem;->getType()Lcom/reandroid/dex/key/TypeKey;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/data/AnnotationItem;->setType(Lcom/reandroid/dex/key/TypeKey;)V

    .line 288
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/model/SmaliAnnotationItem;->getVisibility()Lcom/reandroid/dex/common/AnnotationVisibility;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/data/AnnotationItem;->setVisibility(Lcom/reandroid/dex/common/AnnotationVisibility;)V

    .line 289
    iget-object p0, p0, Lcom/reandroid/dex/data/AnnotationItem;->elementList:Lcom/reandroid/arsc/container/CountedBlockList;

    .line 290
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/model/SmaliAnnotationItem;->size()I

    move-result v0

    .line 291
    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/container/CountedBlockList;->setSize(I)V

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_0

    .line 293
    invoke-virtual {p0, v1}, Lcom/reandroid/arsc/container/CountedBlockList;->get(I)Lcom/reandroid/arsc/base/Block;

    move-result-object v2

    check-cast v2, Lcom/reandroid/dex/data/AnnotationElement;

    invoke-virtual {p1, v1}, Lcom/reandroid/dex/smali/model/SmaliAnnotationItem;->get(I)Lcom/reandroid/dex/smali/model/Smali;

    move-result-object v3

    check-cast v3, Lcom/reandroid/dex/smali/model/SmaliAnnotationElement;

    invoke-virtual {v2, v3}, Lcom/reandroid/dex/data/AnnotationElement;->fromSmali(Lcom/reandroid/dex/smali/model/SmaliAnnotationElement;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public get(I)Lcom/reandroid/dex/data/AnnotationElement;
    .locals 0

    .line 194
    iget-object p0, p0, Lcom/reandroid/dex/data/AnnotationItem;->elementList:Lcom/reandroid/arsc/container/CountedBlockList;

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/container/CountedBlockList;->get(I)Lcom/reandroid/arsc/base/Block;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/data/AnnotationElement;

    return-object p0
.end method

.method public get(Ljava/lang/String;)Lcom/reandroid/dex/data/AnnotationElement;
    .locals 4

    .line 160
    iget-object p0, p0, Lcom/reandroid/dex/data/AnnotationItem;->elementList:Lcom/reandroid/arsc/container/CountedBlockList;

    .line 161
    invoke-virtual {p0}, Lcom/reandroid/arsc/container/CountedBlockList;->size()I

    move-result v0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_1

    .line 163
    invoke-virtual {p0, v1}, Lcom/reandroid/arsc/container/CountedBlockList;->get(I)Lcom/reandroid/arsc/base/Block;

    move-result-object v2

    check-cast v2, Lcom/reandroid/dex/data/AnnotationElement;

    .line 164
    invoke-virtual {v2}, Lcom/reandroid/dex/data/AnnotationElement;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3, p1}, Lcom/reandroid/utils/ObjectsUtil;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    return-object v2

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method public getKey()Lcom/reandroid/dex/key/AnnotationItemKey;
    .locals 4

    .line 90
    invoke-virtual {p0}, Lcom/reandroid/dex/data/AnnotationItem;->getLastKey()Lcom/reandroid/dex/key/Key;

    move-result-object v0

    check-cast v0, Lcom/reandroid/dex/key/AnnotationItemKey;

    if-eqz v0, :cond_0

    .line 91
    invoke-direct {p0, v0}, Lcom/reandroid/dex/data/AnnotationItem;->equalsKey(Lcom/reandroid/dex/key/AnnotationItemKey;)Z

    move-result v1

    if-eqz v1, :cond_0

    return-object v0

    .line 94
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/dex/data/AnnotationItem;->size()I

    move-result v0

    if-nez v0, :cond_1

    const/4 v1, 0x0

    goto :goto_0

    .line 95
    :cond_1
    new-array v1, v0, [Lcom/reandroid/dex/key/AnnotationElementKey;

    :goto_0
    const/4 v2, 0x0

    :goto_1
    if-ge v2, v0, :cond_2

    .line 97
    invoke-virtual {p0, v2}, Lcom/reandroid/dex/data/AnnotationItem;->get(I)Lcom/reandroid/dex/data/AnnotationElement;

    move-result-object v3

    invoke-virtual {v3}, Lcom/reandroid/dex/data/AnnotationElement;->getKey()Lcom/reandroid/dex/key/AnnotationElementKey;

    move-result-object v3

    aput-object v3, v1, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    .line 99
    :cond_2
    invoke-virtual {p0}, Lcom/reandroid/dex/data/AnnotationItem;->getVisibility()Lcom/reandroid/dex/common/AnnotationVisibility;

    move-result-object v0

    invoke-virtual {p0}, Lcom/reandroid/dex/data/AnnotationItem;->getType()Lcom/reandroid/dex/key/TypeKey;

    move-result-object v2

    invoke-static {v0, v2, v1}, Lcom/reandroid/dex/key/AnnotationItemKey;->create(Lcom/reandroid/dex/common/AnnotationVisibility;Lcom/reandroid/dex/key/TypeKey;[Lcom/reandroid/dex/key/AnnotationElementKey;)Lcom/reandroid/dex/key/AnnotationItemKey;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/data/AnnotationItem;->checkKey(Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/Key;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/key/AnnotationItemKey;

    return-object p0
.end method

.method public bridge synthetic getKey()Lcom/reandroid/dex/key/Key;
    .locals 0

    .line 51
    invoke-virtual {p0}, Lcom/reandroid/dex/data/AnnotationItem;->getKey()Lcom/reandroid/dex/key/AnnotationItemKey;

    move-result-object p0

    return-object p0
.end method

.method public getOrCreate(Ljava/lang/String;)Lcom/reandroid/dex/data/AnnotationElement;
    .locals 1

    .line 144
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/data/AnnotationItem;->get(Ljava/lang/String;)Lcom/reandroid/dex/data/AnnotationElement;

    move-result-object v0

    if-eqz v0, :cond_0

    return-object v0

    .line 148
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/dex/data/AnnotationItem;->newElement()Lcom/reandroid/dex/data/AnnotationElement;

    move-result-object p0

    .line 149
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/data/AnnotationElement;->setName(Ljava/lang/String;)V

    .line 150
    sget-object p1, Lcom/reandroid/dex/value/DexValueType;->NULL:Lcom/reandroid/dex/value/DexValueType;

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/data/AnnotationElement;->getOrCreateValue(Lcom/reandroid/dex/value/DexValueType;)Lcom/reandroid/dex/value/DexValueBlock;

    return-object p0
.end method

.method public getSectionType()Lcom/reandroid/dex/sections/SectionType;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/reandroid/dex/sections/SectionType<",
            "Lcom/reandroid/dex/data/AnnotationItem;",
            ">;"
        }
    .end annotation

    .line 132
    sget-object p0, Lcom/reandroid/dex/sections/SectionType;->ANNOTATION_ITEM:Lcom/reandroid/dex/sections/SectionType;

    return-object p0
.end method

.method public getSmaliDirective()Lcom/reandroid/dex/smali/SmaliDirective;
    .locals 0

    .line 308
    invoke-virtual {p0}, Lcom/reandroid/dex/data/AnnotationItem;->isValueEntry()Z

    move-result p0

    if-eqz p0, :cond_0

    .line 309
    sget-object p0, Lcom/reandroid/dex/smali/SmaliDirective;->SUB_ANNOTATION:Lcom/reandroid/dex/smali/SmaliDirective;

    return-object p0

    .line 311
    :cond_0
    sget-object p0, Lcom/reandroid/dex/smali/SmaliDirective;->ANNOTATION:Lcom/reandroid/dex/smali/SmaliDirective;

    return-object p0
.end method

.method public getType()Lcom/reandroid/dex/key/TypeKey;
    .locals 0

    .line 230
    iget-object p0, p0, Lcom/reandroid/dex/data/AnnotationItem;->typeId:Lcom/reandroid/dex/reference/Ule128IdItemReference;

    invoke-virtual {p0}, Lcom/reandroid/dex/reference/Ule128IdItemReference;->getKey()Lcom/reandroid/dex/key/Key;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/key/TypeKey;

    return-object p0
.end method

.method public getTypeId()Lcom/reandroid/dex/id/TypeId;
    .locals 0

    .line 233
    iget-object p0, p0, Lcom/reandroid/dex/data/AnnotationItem;->typeId:Lcom/reandroid/dex/reference/Ule128IdItemReference;

    invoke-virtual {p0}, Lcom/reandroid/dex/reference/Ule128IdItemReference;->getItem()Lcom/reandroid/dex/id/IdItem;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/id/TypeId;

    return-object p0
.end method

.method public getVisibility()Lcom/reandroid/dex/common/AnnotationVisibility;
    .locals 1

    .line 204
    invoke-virtual {p0}, Lcom/reandroid/dex/data/AnnotationItem;->isValueEntry()Z

    move-result v0

    if-nez v0, :cond_0

    .line 205
    iget-object p0, p0, Lcom/reandroid/dex/data/AnnotationItem;->visibility:Lcom/reandroid/arsc/item/ByteItem;

    invoke-virtual {p0}, Lcom/reandroid/arsc/item/ByteItem;->get()I

    move-result p0

    invoke-static {p0}, Lcom/reandroid/dex/common/AnnotationVisibility;->valueOf(I)Lcom/reandroid/dex/common/AnnotationVisibility;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public getVisibilityValue()I
    .locals 0

    .line 224
    iget-object p0, p0, Lcom/reandroid/dex/data/AnnotationItem;->visibility:Lcom/reandroid/arsc/item/ByteItem;

    if-nez p0, :cond_0

    const/4 p0, -0x1

    return p0

    .line 227
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/arsc/item/ByteItem;->get()I

    move-result p0

    return p0
.end method

.method public hashCode()I
    .locals 2

    .line 349
    invoke-virtual {p0}, Lcom/reandroid/dex/data/AnnotationItem;->getVisibility()Lcom/reandroid/dex/common/AnnotationVisibility;

    move-result-object v0

    .line 350
    invoke-virtual {p0}, Lcom/reandroid/dex/data/AnnotationItem;->getType()Lcom/reandroid/dex/key/TypeKey;

    move-result-object v1

    iget-object p0, p0, Lcom/reandroid/dex/data/AnnotationItem;->elementList:Lcom/reandroid/arsc/container/CountedBlockList;

    .line 348
    invoke-static {v0, v1, p0}, Lcom/reandroid/utils/ObjectsUtil;->hash(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)I

    move-result p0

    return p0
.end method

.method public isEmpty()Z
    .locals 0

    .line 191
    iget-object p0, p0, Lcom/reandroid/dex/data/AnnotationItem;->elementList:Lcom/reandroid/arsc/container/CountedBlockList;

    invoke-virtual {p0}, Lcom/reandroid/arsc/container/CountedBlockList;->size()I

    move-result p0

    if-nez p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public isValueEntry()Z
    .locals 0

    .line 201
    iget-boolean p0, p0, Lcom/reandroid/dex/data/AnnotationItem;->mValueEntry:Z

    return p0
.end method

.method public iterator()Ljava/util/Iterator;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/data/AnnotationElement;",
            ">;"
        }
    .end annotation

    .line 198
    iget-object p0, p0, Lcom/reandroid/dex/data/AnnotationItem;->elementList:Lcom/reandroid/arsc/container/CountedBlockList;

    invoke-virtual {p0}, Lcom/reandroid/arsc/container/CountedBlockList;->iterator()Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public merge(Lcom/reandroid/dex/data/AnnotationItem;)V
    .locals 4

    if-eq p1, p0, :cond_0

    .line 277
    invoke-virtual {p1}, Lcom/reandroid/dex/data/AnnotationItem;->getVisibilityValue()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/data/AnnotationItem;->setVisibility(I)V

    .line 278
    invoke-virtual {p1}, Lcom/reandroid/dex/data/AnnotationItem;->getType()Lcom/reandroid/dex/key/TypeKey;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/data/AnnotationItem;->setType(Lcom/reandroid/dex/key/TypeKey;)V

    .line 279
    iget-object p0, p0, Lcom/reandroid/dex/data/AnnotationItem;->elementList:Lcom/reandroid/arsc/container/CountedBlockList;

    .line 280
    invoke-virtual {p1}, Lcom/reandroid/dex/data/AnnotationItem;->size()I

    move-result v0

    .line 281
    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/container/CountedBlockList;->setSize(I)V

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_0

    .line 283
    invoke-virtual {p0, v1}, Lcom/reandroid/arsc/container/CountedBlockList;->get(I)Lcom/reandroid/arsc/base/Block;

    move-result-object v2

    check-cast v2, Lcom/reandroid/dex/data/AnnotationElement;

    invoke-virtual {p1, v1}, Lcom/reandroid/dex/data/AnnotationItem;->get(I)Lcom/reandroid/dex/data/AnnotationElement;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/reandroid/dex/data/AnnotationElement;->merge(Lcom/reandroid/dex/data/AnnotationElement;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public newElement()Lcom/reandroid/dex/data/AnnotationElement;
    .locals 0

    .line 154
    iget-object p0, p0, Lcom/reandroid/dex/data/AnnotationItem;->elementList:Lcom/reandroid/arsc/container/CountedBlockList;

    invoke-virtual {p0}, Lcom/reandroid/arsc/container/CountedBlockList;->createNext()Lcom/reandroid/arsc/base/Block;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/data/AnnotationElement;

    return-object p0
.end method

.method public remove(I)V
    .locals 0

    .line 138
    iget-object p0, p0, Lcom/reandroid/dex/data/AnnotationItem;->elementList:Lcom/reandroid/arsc/container/CountedBlockList;

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/container/CountedBlockList;->remove(I)Lcom/reandroid/arsc/base/Block;

    return-void
.end method

.method public remove(Lcom/reandroid/dex/data/AnnotationElement;)V
    .locals 0

    .line 135
    iget-object p0, p0, Lcom/reandroid/dex/data/AnnotationItem;->elementList:Lcom/reandroid/arsc/container/CountedBlockList;

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/container/CountedBlockList;->remove(Lcom/reandroid/arsc/base/Block;)Z

    return-void
.end method

.method public replaceKeys(Lcom/reandroid/dex/key/Key;Lcom/reandroid/dex/key/Key;)V
    .locals 1

    .line 243
    invoke-virtual {p0}, Lcom/reandroid/dex/data/AnnotationItem;->getKey()Lcom/reandroid/dex/key/AnnotationItemKey;

    move-result-object v0

    .line 244
    invoke-virtual {v0, p1, p2}, Lcom/reandroid/dex/key/AnnotationItemKey;->replaceKey(Lcom/reandroid/dex/key/Key;Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/AnnotationItemKey;

    move-result-object p1

    if-eq v0, p1, :cond_0

    .line 246
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/data/AnnotationItem;->setKey(Lcom/reandroid/dex/key/Key;)V

    :cond_0
    return-void
.end method

.method public setKey(Lcom/reandroid/dex/key/Key;)V
    .locals 4

    .line 103
    check-cast p1, Lcom/reandroid/dex/key/AnnotationItemKey;

    .line 104
    invoke-virtual {p1}, Lcom/reandroid/dex/key/AnnotationItemKey;->getVisibility()Lcom/reandroid/dex/common/AnnotationVisibility;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/data/AnnotationItem;->setVisibility(Lcom/reandroid/dex/common/AnnotationVisibility;)V

    .line 105
    invoke-virtual {p1}, Lcom/reandroid/dex/key/AnnotationItemKey;->getType()Lcom/reandroid/dex/key/TypeKey;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/data/AnnotationItem;->setType(Lcom/reandroid/dex/key/TypeKey;)V

    .line 106
    invoke-virtual {p1}, Lcom/reandroid/dex/key/AnnotationItemKey;->size()I

    move-result v0

    .line 107
    iget-object p0, p0, Lcom/reandroid/dex/data/AnnotationItem;->elementList:Lcom/reandroid/arsc/container/CountedBlockList;

    .line 108
    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/container/CountedBlockList;->setSize(I)V

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_0

    .line 110
    invoke-virtual {p0, v1}, Lcom/reandroid/arsc/container/CountedBlockList;->get(I)Lcom/reandroid/arsc/base/Block;

    move-result-object v2

    check-cast v2, Lcom/reandroid/dex/data/AnnotationElement;

    invoke-virtual {p1, v1}, Lcom/reandroid/dex/key/AnnotationItemKey;->get(I)Lcom/reandroid/dex/key/Key;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/reandroid/dex/data/AnnotationElement;->setKey(Lcom/reandroid/dex/key/Key;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public setType(Lcom/reandroid/dex/key/TypeKey;)V
    .locals 0

    .line 236
    iget-object p0, p0, Lcom/reandroid/dex/data/AnnotationItem;->typeId:Lcom/reandroid/dex/reference/Ule128IdItemReference;

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/reference/Ule128IdItemReference;->setKey(Lcom/reandroid/dex/key/Key;)V

    return-void
.end method

.method public setVisibility(I)V
    .locals 0

    .line 219
    iget-object p0, p0, Lcom/reandroid/dex/data/AnnotationItem;->visibility:Lcom/reandroid/arsc/item/ByteItem;

    if-eqz p0, :cond_0

    int-to-byte p1, p1

    .line 220
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/item/ByteItem;->set(B)V

    :cond_0
    return-void
.end method

.method public setVisibility(Lcom/reandroid/dex/common/AnnotationVisibility;)V
    .locals 0

    if-eqz p1, :cond_0

    .line 212
    invoke-virtual {p1}, Lcom/reandroid/dex/common/AnnotationVisibility;->getValue()I

    move-result p1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    .line 216
    :goto_0
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/data/AnnotationItem;->setVisibility(I)V

    return-void
.end method

.method public size()I
    .locals 0

    .line 188
    iget-object p0, p0, Lcom/reandroid/dex/data/AnnotationItem;->elementList:Lcom/reandroid/arsc/container/CountedBlockList;

    invoke-virtual {p0}, Lcom/reandroid/arsc/container/CountedBlockList;->size()I

    move-result p0

    return p0
.end method

.method public sort()V
    .locals 1

    .line 239
    iget-object p0, p0, Lcom/reandroid/dex/data/AnnotationItem;->elementList:Lcom/reandroid/arsc/container/CountedBlockList;

    invoke-static {}, Lcom/reandroid/utils/CompareUtil;->getComparableComparator()Ljava/util/Comparator;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/container/CountedBlockList;->sort(Ljava/util/Comparator;)Z

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 3

    .line 356
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "@"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 358
    invoke-virtual {p0}, Lcom/reandroid/dex/data/AnnotationItem;->getType()Lcom/reandroid/dex/key/TypeKey;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 360
    invoke-virtual {p0}, Lcom/reandroid/dex/data/AnnotationItem;->iterator()Ljava/util/Iterator;

    move-result-object p0

    const/4 v1, 0x0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/reandroid/dex/data/AnnotationElement;

    if-eqz v1, :cond_0

    .line 362
    const-string v1, ", "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_1

    :cond_0
    const/16 v1, 0x28

    .line 364
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 366
    :goto_1
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const/4 v1, 0x1

    goto :goto_0

    :cond_1
    if-eqz v1, :cond_2

    const/16 p0, 0x29

    .line 370
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 372
    :cond_2
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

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

    .line 250
    invoke-virtual {p0}, Lcom/reandroid/dex/data/AnnotationItem;->getType()Lcom/reandroid/dex/key/TypeKey;

    move-result-object v0

    .line 251
    invoke-virtual {v0}, Lcom/reandroid/dex/key/TypeKey;->getTypeName()Ljava/lang/String;

    move-result-object v0

    const-string v1, "Ldalvik/annotation/"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 252
    invoke-static {}, Lcom/reandroid/utils/collection/EmptyIterator;->of()Lcom/reandroid/utils/collection/EmptyIterator;

    move-result-object p0

    return-object p0

    .line 254
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/dex/data/AnnotationItem;->getTypeId()Lcom/reandroid/dex/id/TypeId;

    move-result-object v0

    new-instance v1, Lcom/reandroid/dex/data/AnnotationItem$1;

    .line 255
    invoke-virtual {p0}, Lcom/reandroid/dex/data/AnnotationItem;->iterator()Ljava/util/Iterator;

    move-result-object v2

    invoke-direct {v1, p0, v2}, Lcom/reandroid/dex/data/AnnotationItem$1;-><init>(Lcom/reandroid/dex/data/AnnotationItem;Ljava/util/Iterator;)V

    .line 254
    invoke-static {v0, v1}, Lcom/reandroid/utils/collection/CombiningIterator;->singleOne(Ljava/lang/Object;Ljava/util/Iterator;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method
