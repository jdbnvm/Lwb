.class public Lcom/reandroid/dex/id/ClassId;
.super Lcom/reandroid/dex/id/IdItem;
.source "ClassId.java"

# interfaces
.implements Lcom/reandroid/dex/program/ClassProgram;
.implements Lcom/reandroid/dex/common/IdDefinition;
.implements Lcom/reandroid/dex/common/DefIndex;
.implements Ljava/lang/Comparable;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/reandroid/dex/id/IdItem;",
        "Lcom/reandroid/dex/program/ClassProgram;",
        "Lcom/reandroid/dex/common/IdDefinition<",
        "Lcom/reandroid/dex/id/TypeId;",
        ">;",
        "Lcom/reandroid/dex/common/DefIndex;",
        "Ljava/lang/Comparable<",
        "Lcom/reandroid/dex/id/ClassId;",
        ">;"
    }
.end annotation


# static fields
.field private static final SIZE:I = 0x20


# instance fields
.field private final accessFlagValue:Lcom/reandroid/arsc/item/IndirectInteger;

.field private final annotationsDirectory:Lcom/reandroid/dex/reference/DataItemIndirectReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/reference/DataItemIndirectReference<",
            "Lcom/reandroid/dex/data/AnnotationsDirectory;",
            ">;"
        }
    .end annotation
.end field

.field private final classData:Lcom/reandroid/dex/reference/DataItemIndirectReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/reference/DataItemIndirectReference<",
            "Lcom/reandroid/dex/data/ClassData;",
            ">;"
        }
    .end annotation
.end field

.field private final classTypeId:Lcom/reandroid/dex/id/ClassTypeId;

.field private final interfaces:Lcom/reandroid/dex/reference/TypeListReference;

.field private final sourceFile:Lcom/reandroid/dex/id/SourceFile;

.field private final staticValues:Lcom/reandroid/dex/reference/DataItemIndirectReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/reference/DataItemIndirectReference<",
            "Lcom/reandroid/dex/data/EncodedArray;",
            ">;"
        }
    .end annotation
.end field

.field private final superClassId:Lcom/reandroid/dex/id/SuperClassId;


# direct methods
.method public constructor <init>()V
    .locals 4

    const/16 v0, 0x20

    .line 69
    invoke-direct {p0, v0}, Lcom/reandroid/dex/id/IdItem;-><init>(I)V

    .line 72
    new-instance v0, Lcom/reandroid/dex/id/ClassTypeId;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/reandroid/dex/id/ClassTypeId;-><init>(Lcom/reandroid/dex/id/ClassId;I)V

    iput-object v0, p0, Lcom/reandroid/dex/id/ClassId;->classTypeId:Lcom/reandroid/dex/id/ClassTypeId;

    .line 73
    new-instance v0, Lcom/reandroid/arsc/item/IndirectInteger;

    const/4 v1, 0x4

    invoke-direct {v0, p0, v1}, Lcom/reandroid/arsc/item/IndirectInteger;-><init>(Lcom/reandroid/arsc/item/BlockItem;I)V

    iput-object v0, p0, Lcom/reandroid/dex/id/ClassId;->accessFlagValue:Lcom/reandroid/arsc/item/IndirectInteger;

    .line 74
    new-instance v0, Lcom/reandroid/dex/id/SuperClassId;

    const/16 v1, 0x8

    invoke-direct {v0, p0, v1}, Lcom/reandroid/dex/id/SuperClassId;-><init>(Lcom/reandroid/dex/id/ClassId;I)V

    iput-object v0, p0, Lcom/reandroid/dex/id/ClassId;->superClassId:Lcom/reandroid/dex/id/SuperClassId;

    .line 75
    new-instance v0, Lcom/reandroid/dex/reference/TypeListReference;

    const/16 v1, 0xc

    sget v2, Lcom/reandroid/dex/id/ClassId;->USAGE_INTERFACE:I

    invoke-direct {v0, p0, v1, v2}, Lcom/reandroid/dex/reference/TypeListReference;-><init>(Lcom/reandroid/dex/common/SectionItem;II)V

    iput-object v0, p0, Lcom/reandroid/dex/id/ClassId;->interfaces:Lcom/reandroid/dex/reference/TypeListReference;

    .line 76
    new-instance v0, Lcom/reandroid/dex/id/SourceFile;

    const/16 v1, 0x10

    invoke-direct {v0, p0, v1}, Lcom/reandroid/dex/id/SourceFile;-><init>(Lcom/reandroid/dex/id/ClassId;I)V

    iput-object v0, p0, Lcom/reandroid/dex/id/ClassId;->sourceFile:Lcom/reandroid/dex/id/SourceFile;

    .line 77
    new-instance v0, Lcom/reandroid/dex/reference/DataItemIndirectReference;

    sget-object v1, Lcom/reandroid/dex/sections/SectionType;->ANNOTATION_DIRECTORY:Lcom/reandroid/dex/sections/SectionType;

    const/16 v2, 0x14

    sget v3, Lcom/reandroid/dex/base/UsageMarker;->USAGE_DEFINITION:I

    invoke-direct {v0, v1, p0, v2, v3}, Lcom/reandroid/dex/reference/DataItemIndirectReference;-><init>(Lcom/reandroid/dex/sections/SectionType;Lcom/reandroid/dex/common/SectionItem;II)V

    iput-object v0, p0, Lcom/reandroid/dex/id/ClassId;->annotationsDirectory:Lcom/reandroid/dex/reference/DataItemIndirectReference;

    .line 78
    new-instance v0, Lcom/reandroid/dex/reference/DataItemIndirectReference;

    sget-object v1, Lcom/reandroid/dex/sections/SectionType;->CLASS_DATA:Lcom/reandroid/dex/sections/SectionType;

    const/16 v2, 0x18

    sget v3, Lcom/reandroid/dex/base/UsageMarker;->USAGE_DEFINITION:I

    invoke-direct {v0, v1, p0, v2, v3}, Lcom/reandroid/dex/reference/DataItemIndirectReference;-><init>(Lcom/reandroid/dex/sections/SectionType;Lcom/reandroid/dex/common/SectionItem;II)V

    iput-object v0, p0, Lcom/reandroid/dex/id/ClassId;->classData:Lcom/reandroid/dex/reference/DataItemIndirectReference;

    .line 79
    new-instance v0, Lcom/reandroid/dex/reference/DataItemIndirectReference;

    sget-object v1, Lcom/reandroid/dex/sections/SectionType;->ENCODED_ARRAY:Lcom/reandroid/dex/sections/SectionType;

    const/16 v2, 0x1c

    sget v3, Lcom/reandroid/dex/base/UsageMarker;->USAGE_STATIC_VALUES:I

    invoke-direct {v0, v1, p0, v2, v3}, Lcom/reandroid/dex/reference/DataItemIndirectReference;-><init>(Lcom/reandroid/dex/sections/SectionType;Lcom/reandroid/dex/common/SectionItem;II)V

    iput-object v0, p0, Lcom/reandroid/dex/id/ClassId;->staticValues:Lcom/reandroid/dex/reference/DataItemIndirectReference;

    .line 80
    sget v0, Lcom/reandroid/dex/base/UsageMarker;->USAGE_DEFINITION:I

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/id/ClassId;->addUsageType(I)V

    return-void
.end method

.method private linkClassData(Lcom/reandroid/dex/data/ClassData;)V
    .locals 0

    if-eqz p1, :cond_0

    .line 447
    invoke-virtual {p1, p0}, Lcom/reandroid/dex/data/ClassData;->setClassId(Lcom/reandroid/dex/id/ClassId;)V

    :cond_0
    return-void
.end method

.method private writeAnnotation(Lcom/reandroid/dex/key/AnnotationSetKey;)V
    .locals 1

    if-eqz p1, :cond_0

    .line 167
    invoke-virtual {p1}, Lcom/reandroid/dex/key/AnnotationSetKey;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    .line 172
    invoke-virtual {p0}, Lcom/reandroid/dex/id/ClassId;->getOrCreateUniqueAnnotationsDirectory()Lcom/reandroid/dex/data/AnnotationsDirectory;

    move-result-object v0

    invoke-virtual {v0, p0, p1}, Lcom/reandroid/dex/data/AnnotationsDirectory;->put(Lcom/reandroid/dex/common/DefIndex;Lcom/reandroid/dex/key/AnnotationSetKey;)V

    return-void

    .line 168
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/dex/id/ClassId;->hasAnnotations()Z

    move-result p1

    if-eqz p1, :cond_1

    .line 169
    invoke-virtual {p0}, Lcom/reandroid/dex/id/ClassId;->getOrCreateUniqueAnnotationsDirectory()Lcom/reandroid/dex/data/AnnotationsDirectory;

    move-result-object p1

    invoke-virtual {p1, p0}, Lcom/reandroid/dex/data/AnnotationsDirectory;->remove(Lcom/reandroid/dex/common/DefIndex;)V

    :cond_1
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

    .line 586
    invoke-virtual {p0}, Lcom/reandroid/dex/id/ClassId;->getClassData()Lcom/reandroid/dex/data/ClassData;

    move-result-object v0

    .line 587
    invoke-virtual {p0}, Lcom/reandroid/dex/id/ClassId;->getClassTypeId()Lcom/reandroid/dex/id/ClassTypeId;

    move-result-object v1

    invoke-virtual {v1, p1}, Lcom/reandroid/dex/id/ClassTypeId;->append(Lcom/reandroid/dex/smali/SmaliWriter;)V

    .line 588
    invoke-virtual {p0}, Lcom/reandroid/dex/id/ClassId;->getSuperClassId()Lcom/reandroid/dex/id/SuperClassId;

    move-result-object v1

    invoke-virtual {v1, p1}, Lcom/reandroid/dex/id/SuperClassId;->append(Lcom/reandroid/dex/smali/SmaliWriter;)V

    .line 589
    invoke-virtual {p0}, Lcom/reandroid/dex/id/ClassId;->getSourceFileReference()Lcom/reandroid/dex/id/SourceFile;

    move-result-object v1

    invoke-virtual {v1, p1}, Lcom/reandroid/dex/id/SourceFile;->append(Lcom/reandroid/dex/smali/SmaliWriter;)V

    .line 590
    invoke-virtual {p0}, Lcom/reandroid/dex/id/ClassId;->getInterfacesKey()Lcom/reandroid/dex/key/TypeListKey;

    move-result-object v1

    invoke-virtual {v1, p1}, Lcom/reandroid/dex/key/TypeListKey;->appendInterfaces(Lcom/reandroid/dex/smali/SmaliWriter;)V

    .line 591
    invoke-virtual {p0}, Lcom/reandroid/dex/id/ClassId;->getAnnotation()Lcom/reandroid/dex/key/AnnotationSetKey;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/key/AnnotationSetKey;->appendClass(Lcom/reandroid/dex/smali/SmaliWriter;)V

    if-eqz v0, :cond_0

    .line 593
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliWriter;->newLine()V

    .line 594
    invoke-virtual {v0, p1}, Lcom/reandroid/dex/data/ClassData;->append(Lcom/reandroid/dex/smali/SmaliWriter;)V

    :cond_0
    return-void
.end method

.method cacheItems()V
    .locals 1

    .line 431
    iget-object v0, p0, Lcom/reandroid/dex/id/ClassId;->classTypeId:Lcom/reandroid/dex/id/ClassTypeId;

    invoke-virtual {v0}, Lcom/reandroid/dex/id/ClassTypeId;->pullItem()V

    .line 432
    iget-object v0, p0, Lcom/reandroid/dex/id/ClassId;->superClassId:Lcom/reandroid/dex/id/SuperClassId;

    invoke-virtual {v0}, Lcom/reandroid/dex/id/SuperClassId;->pullItem()V

    .line 433
    iget-object v0, p0, Lcom/reandroid/dex/id/ClassId;->interfaces:Lcom/reandroid/dex/reference/TypeListReference;

    invoke-virtual {v0}, Lcom/reandroid/dex/reference/TypeListReference;->pullItem()V

    .line 434
    iget-object v0, p0, Lcom/reandroid/dex/id/ClassId;->sourceFile:Lcom/reandroid/dex/id/SourceFile;

    invoke-virtual {v0}, Lcom/reandroid/dex/id/SourceFile;->pullItem()V

    .line 435
    iget-object v0, p0, Lcom/reandroid/dex/id/ClassId;->annotationsDirectory:Lcom/reandroid/dex/reference/DataItemIndirectReference;

    invoke-virtual {v0}, Lcom/reandroid/dex/reference/DataItemIndirectReference;->pullItem()V

    .line 436
    iget-object v0, p0, Lcom/reandroid/dex/id/ClassId;->classData:Lcom/reandroid/dex/reference/DataItemIndirectReference;

    invoke-virtual {v0}, Lcom/reandroid/dex/reference/DataItemIndirectReference;->pullItem()V

    .line 437
    iget-object v0, p0, Lcom/reandroid/dex/id/ClassId;->staticValues:Lcom/reandroid/dex/reference/DataItemIndirectReference;

    invoke-virtual {v0}, Lcom/reandroid/dex/reference/DataItemIndirectReference;->pullItem()V

    .line 439
    iget-object v0, p0, Lcom/reandroid/dex/id/ClassId;->annotationsDirectory:Lcom/reandroid/dex/reference/DataItemIndirectReference;

    invoke-virtual {v0, p0}, Lcom/reandroid/dex/reference/DataItemIndirectReference;->addUniqueUser(Lcom/reandroid/arsc/base/Block;)V

    .line 440
    iget-object v0, p0, Lcom/reandroid/dex/id/ClassId;->classData:Lcom/reandroid/dex/reference/DataItemIndirectReference;

    invoke-virtual {v0, p0}, Lcom/reandroid/dex/reference/DataItemIndirectReference;->addUniqueUser(Lcom/reandroid/arsc/base/Block;)V

    .line 441
    iget-object v0, p0, Lcom/reandroid/dex/id/ClassId;->staticValues:Lcom/reandroid/dex/reference/DataItemIndirectReference;

    invoke-virtual {v0, p0}, Lcom/reandroid/dex/reference/DataItemIndirectReference;->addUniqueUser(Lcom/reandroid/arsc/base/Block;)V

    .line 443
    iget-object v0, p0, Lcom/reandroid/dex/id/ClassId;->classData:Lcom/reandroid/dex/reference/DataItemIndirectReference;

    invoke-virtual {v0}, Lcom/reandroid/dex/reference/DataItemIndirectReference;->getItem()Lcom/reandroid/dex/data/DataItem;

    move-result-object v0

    check-cast v0, Lcom/reandroid/dex/data/ClassData;

    invoke-direct {p0, v0}, Lcom/reandroid/dex/id/ClassId;->linkClassData(Lcom/reandroid/dex/data/ClassData;)V

    return-void
.end method

.method public clearAnnotations()V
    .locals 1

    .line 139
    invoke-static {}, Lcom/reandroid/dex/key/AnnotationSetKey;->empty()Lcom/reandroid/dex/key/AnnotationSetKey;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/reandroid/dex/id/ClassId;->writeAnnotation(Lcom/reandroid/dex/key/AnnotationSetKey;)V

    return-void
.end method

.method public clearUsageType()V
    .locals 0

    return-void
.end method

.method public compareTo(Lcom/reandroid/dex/id/ClassId;)I
    .locals 0

    if-nez p1, :cond_0

    const/4 p0, -0x1

    return p0

    :cond_0
    if-ne p1, p0, :cond_1

    const/4 p0, 0x0

    return p0

    .line 605
    :cond_1
    invoke-virtual {p0}, Lcom/reandroid/dex/id/ClassId;->getId()Lcom/reandroid/dex/id/TypeId;

    move-result-object p0

    invoke-virtual {p1}, Lcom/reandroid/dex/id/ClassId;->getId()Lcom/reandroid/dex/id/TypeId;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/reandroid/dex/common/SectionTool;->compareIdx(Lcom/reandroid/dex/common/SectionItem;Lcom/reandroid/dex/common/SectionItem;)I

    move-result p0

    return p0
.end method

.method public bridge synthetic compareTo(Ljava/lang/Object;)I
    .locals 0

    .line 56
    check-cast p1, Lcom/reandroid/dex/id/ClassId;

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/id/ClassId;->compareTo(Lcom/reandroid/dex/id/ClassId;)I

    move-result p0

    return p0
.end method

.method public declaredFields()Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/data/FieldDef;",
            ">;"
        }
    .end annotation

    .line 253
    invoke-virtual {p0}, Lcom/reandroid/dex/id/ClassId;->getStaticFields()Ljava/util/Iterator;

    move-result-object v0

    invoke-virtual {p0}, Lcom/reandroid/dex/id/ClassId;->getInstanceFields()Ljava/util/Iterator;

    move-result-object p0

    invoke-static {v0, p0}, Lcom/reandroid/utils/collection/CombiningIterator;->two(Ljava/util/Iterator;Ljava/util/Iterator;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public declaredMethods()Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/data/MethodDef;",
            ">;"
        }
    .end annotation

    .line 316
    invoke-virtual {p0}, Lcom/reandroid/dex/id/ClassId;->getDirectMethods()Ljava/util/Iterator;

    move-result-object v0

    invoke-virtual {p0}, Lcom/reandroid/dex/id/ClassId;->getVirtualMethods()Ljava/util/Iterator;

    move-result-object p0

    invoke-static {v0, p0}, Lcom/reandroid/utils/collection/CombiningIterator;->two(Ljava/util/Iterator;Ljava/util/Iterator;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public edit()V
    .locals 0

    .line 89
    invoke-virtual {p0, p0}, Lcom/reandroid/dex/id/ClassId;->editInternal(Lcom/reandroid/arsc/base/Block;)V

    return-void
.end method

.method public editInternal(Lcom/reandroid/arsc/base/Block;)V
    .locals 0

    .line 93
    iget-object p1, p0, Lcom/reandroid/dex/id/ClassId;->annotationsDirectory:Lcom/reandroid/dex/reference/DataItemIndirectReference;

    invoke-virtual {p1, p0}, Lcom/reandroid/dex/reference/DataItemIndirectReference;->editInternal(Lcom/reandroid/arsc/base/Block;)V

    .line 94
    iget-object p1, p0, Lcom/reandroid/dex/id/ClassId;->classData:Lcom/reandroid/dex/reference/DataItemIndirectReference;

    invoke-virtual {p1, p0}, Lcom/reandroid/dex/reference/DataItemIndirectReference;->editInternal(Lcom/reandroid/arsc/base/Block;)V

    .line 95
    iget-object p1, p0, Lcom/reandroid/dex/id/ClassId;->staticValues:Lcom/reandroid/dex/reference/DataItemIndirectReference;

    invoke-virtual {p1, p0}, Lcom/reandroid/dex/reference/DataItemIndirectReference;->editInternal(Lcom/reandroid/arsc/base/Block;)V

    return-void
.end method

.method public fromSmali(Lcom/reandroid/dex/smali/model/SmaliClass;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 556
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/model/SmaliClass;->getKey()Lcom/reandroid/dex/key/TypeKey;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/id/ClassId;->setKey(Lcom/reandroid/dex/key/Key;)V

    .line 557
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/model/SmaliClass;->getAccessFlagsValue()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/id/ClassId;->setAccessFlagsValue(I)V

    .line 558
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/model/SmaliClass;->getSuperClassKey()Lcom/reandroid/dex/key/TypeKey;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/id/ClassId;->setSuperClass(Lcom/reandroid/dex/key/TypeKey;)V

    .line 559
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/model/SmaliClass;->getSourceFileName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/id/ClassId;->setSourceFile(Ljava/lang/String;)V

    .line 560
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/model/SmaliClass;->getInterfacesKey()Lcom/reandroid/dex/key/TypeListKey;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/id/ClassId;->setInterfaces(Lcom/reandroid/dex/key/TypeListKey;)V

    .line 562
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/model/SmaliClass;->hasClassData()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 563
    invoke-virtual {p0}, Lcom/reandroid/dex/id/ClassId;->getOrCreateClassData()Lcom/reandroid/dex/data/ClassData;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/reandroid/dex/data/ClassData;->fromSmali(Lcom/reandroid/dex/smali/model/SmaliClass;)V

    .line 565
    :cond_0
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/model/SmaliClass;->hasAnnotation()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 566
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/model/SmaliClass;->getAnnotationSetKey()Lcom/reandroid/dex/key/AnnotationSetKey;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/id/ClassId;->setAnnotation(Lcom/reandroid/dex/key/AnnotationSetKey;)V

    :cond_1
    return-void
.end method

.method public getAccessFlagsValue()I
    .locals 0

    .line 197
    iget-object p0, p0, Lcom/reandroid/dex/id/ClassId;->accessFlagValue:Lcom/reandroid/arsc/item/IndirectInteger;

    invoke-virtual {p0}, Lcom/reandroid/arsc/item/IndirectInteger;->get()I

    move-result p0

    return p0
.end method

.method public getAnnotation(Lcom/reandroid/dex/key/TypeKey;)Lcom/reandroid/dex/key/AnnotationItemKey;
    .locals 1

    .line 151
    invoke-virtual {p0}, Lcom/reandroid/dex/id/ClassId;->getAnnotationsDirectory()Lcom/reandroid/dex/data/AnnotationsDirectory;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 153
    invoke-virtual {v0, p0, p1}, Lcom/reandroid/dex/data/AnnotationsDirectory;->getAnnotation(Lcom/reandroid/dex/common/DefIndex;Lcom/reandroid/dex/key/TypeKey;)Lcom/reandroid/dex/key/AnnotationItemKey;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public getAnnotation()Lcom/reandroid/dex/key/AnnotationSetKey;
    .locals 1

    .line 127
    invoke-virtual {p0}, Lcom/reandroid/dex/id/ClassId;->getAnnotationsDirectory()Lcom/reandroid/dex/data/AnnotationsDirectory;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 129
    invoke-virtual {v0, p0}, Lcom/reandroid/dex/data/AnnotationsDirectory;->get(Lcom/reandroid/dex/common/DefIndex;)Lcom/reandroid/dex/key/AnnotationSetKey;

    move-result-object p0

    return-object p0

    .line 131
    :cond_0
    invoke-static {}, Lcom/reandroid/dex/key/AnnotationSetKey;->empty()Lcom/reandroid/dex/key/AnnotationSetKey;

    move-result-object p0

    return-object p0
.end method

.method public getAnnotationValue(Lcom/reandroid/dex/key/TypeKey;Ljava/lang/String;)Lcom/reandroid/dex/key/Key;
    .locals 1

    .line 159
    invoke-virtual {p0}, Lcom/reandroid/dex/id/ClassId;->getAnnotationsDirectory()Lcom/reandroid/dex/data/AnnotationsDirectory;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 161
    invoke-virtual {v0, p0, p1, p2}, Lcom/reandroid/dex/data/AnnotationsDirectory;->getAnnotationValue(Lcom/reandroid/dex/common/DefIndex;Lcom/reandroid/dex/key/TypeKey;Ljava/lang/String;)Lcom/reandroid/dex/key/Key;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public getAnnotationsDirectory()Lcom/reandroid/dex/data/AnnotationsDirectory;
    .locals 0

    .line 364
    iget-object p0, p0, Lcom/reandroid/dex/id/ClassId;->annotationsDirectory:Lcom/reandroid/dex/reference/DataItemIndirectReference;

    invoke-virtual {p0}, Lcom/reandroid/dex/reference/DataItemIndirectReference;->getItem()Lcom/reandroid/dex/data/DataItem;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/data/AnnotationsDirectory;

    return-object p0
.end method

.method public getClassData()Lcom/reandroid/dex/data/ClassData;
    .locals 1

    .line 387
    iget-object v0, p0, Lcom/reandroid/dex/id/ClassId;->classData:Lcom/reandroid/dex/reference/DataItemIndirectReference;

    invoke-virtual {v0}, Lcom/reandroid/dex/reference/DataItemIndirectReference;->getItem()Lcom/reandroid/dex/data/DataItem;

    move-result-object v0

    check-cast v0, Lcom/reandroid/dex/data/ClassData;

    .line 388
    invoke-direct {p0, v0}, Lcom/reandroid/dex/id/ClassId;->linkClassData(Lcom/reandroid/dex/data/ClassData;)V

    return-object v0
.end method

.method public getClassTypeId()Lcom/reandroid/dex/id/ClassTypeId;
    .locals 0

    .line 189
    iget-object p0, p0, Lcom/reandroid/dex/id/ClassId;->classTypeId:Lcom/reandroid/dex/id/ClassTypeId;

    return-object p0
.end method

.method public getDalvikEnclosing()Lcom/reandroid/dex/key/TypeKey;
    .locals 0

    .line 344
    invoke-static {p0}, Lcom/reandroid/dex/dalvik/DalvikEnclosing;->of(Lcom/reandroid/dex/program/AnnotatedProgram;)Lcom/reandroid/dex/dalvik/DalvikEnclosing;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 346
    invoke-virtual {p0}, Lcom/reandroid/dex/dalvik/DalvikEnclosing;->getEnclosingClass()Lcom/reandroid/dex/key/TypeKey;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public getDalvikMemberClasses()Ljava/util/Iterator;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/key/TypeKey;",
            ">;"
        }
    .end annotation

    .line 351
    invoke-static {p0}, Lcom/reandroid/dex/dalvik/DalvikMemberClass;->of(Lcom/reandroid/dex/program/AnnotatedProgram;)Lcom/reandroid/dex/dalvik/DalvikMemberClass;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 353
    invoke-virtual {p0}, Lcom/reandroid/dex/dalvik/DalvikMemberClass;->getMembers()Ljava/util/Iterator;

    move-result-object p0

    return-object p0

    .line 355
    :cond_0
    invoke-static {}, Lcom/reandroid/utils/collection/EmptyIterator;->of()Lcom/reandroid/utils/collection/EmptyIterator;

    move-result-object p0

    return-object p0
.end method

.method public getDef(Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/data/Def;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/key/Key;",
            ")",
            "Lcom/reandroid/dex/data/Def<",
            "*>;"
        }
    .end annotation

    .line 380
    invoke-virtual {p0}, Lcom/reandroid/dex/id/ClassId;->getClassData()Lcom/reandroid/dex/data/ClassData;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 382
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/data/ClassData;->get(Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/data/Def;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public getDefinitionIndex()I
    .locals 0

    .line 122
    invoke-virtual {p0}, Lcom/reandroid/dex/id/ClassId;->getIndex()I

    move-result p0

    return p0
.end method

.method public getDirectMethods()Ljava/util/Iterator;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/data/MethodDef;",
            ">;"
        }
    .end annotation

    .line 300
    invoke-virtual {p0}, Lcom/reandroid/dex/id/ClassId;->getClassData()Lcom/reandroid/dex/data/ClassData;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 302
    invoke-virtual {p0}, Lcom/reandroid/dex/data/ClassData;->getDirectMethods()Ljava/util/Iterator;

    move-result-object p0

    return-object p0

    .line 304
    :cond_0
    invoke-static {}, Lcom/reandroid/utils/collection/EmptyIterator;->of()Lcom/reandroid/utils/collection/EmptyIterator;

    move-result-object p0

    return-object p0
.end method

.method public getDirectMethodsCount()I
    .locals 0

    .line 320
    invoke-virtual {p0}, Lcom/reandroid/dex/id/ClassId;->getClassData()Lcom/reandroid/dex/data/ClassData;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 322
    invoke-virtual {p0}, Lcom/reandroid/dex/data/ClassData;->getDirectMethodsCount()I

    move-result p0

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public bridge synthetic getId()Lcom/reandroid/dex/id/IdItem;
    .locals 0

    .line 56
    invoke-virtual {p0}, Lcom/reandroid/dex/id/ClassId;->getId()Lcom/reandroid/dex/id/TypeId;

    move-result-object p0

    return-object p0
.end method

.method public getId()Lcom/reandroid/dex/id/TypeId;
    .locals 0

    .line 193
    invoke-virtual {p0}, Lcom/reandroid/dex/id/ClassId;->getClassTypeId()Lcom/reandroid/dex/id/ClassTypeId;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/id/ClassTypeId;->getItem()Lcom/reandroid/dex/id/IdItem;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/id/TypeId;

    return-object p0
.end method

.method public getInstanceFields()Ljava/util/Iterator;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/data/FieldDef;",
            ">;"
        }
    .end annotation

    .line 265
    invoke-virtual {p0}, Lcom/reandroid/dex/id/ClassId;->getClassData()Lcom/reandroid/dex/data/ClassData;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 267
    invoke-virtual {p0}, Lcom/reandroid/dex/data/ClassData;->getInstanceFields()Ljava/util/Iterator;

    move-result-object p0

    return-object p0

    .line 269
    :cond_0
    invoke-static {}, Lcom/reandroid/utils/collection/EmptyIterator;->of()Lcom/reandroid/utils/collection/EmptyIterator;

    move-result-object p0

    return-object p0
.end method

.method public getInstanceFieldsCount()I
    .locals 0

    .line 274
    invoke-virtual {p0}, Lcom/reandroid/dex/id/ClassId;->getClassData()Lcom/reandroid/dex/data/ClassData;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 276
    invoke-virtual {p0}, Lcom/reandroid/dex/data/ClassData;->getInstanceFieldsCount()I

    move-result p0

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public getInstanceKeys()Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/key/TypeKey;",
            ">;"
        }
    .end annotation

    .line 231
    invoke-virtual {p0}, Lcom/reandroid/dex/id/ClassId;->getSuperClassKey()Lcom/reandroid/dex/key/TypeKey;

    move-result-object v0

    invoke-virtual {p0}, Lcom/reandroid/dex/id/ClassId;->getInterfacesKey()Lcom/reandroid/dex/key/TypeListKey;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/key/TypeListKey;->iterator()Ljava/util/Iterator;

    move-result-object p0

    invoke-static {v0, p0}, Lcom/reandroid/utils/collection/CombiningIterator;->singleOne(Ljava/lang/Object;Ljava/util/Iterator;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public getInterfaceTypeList()Lcom/reandroid/dex/data/TypeList;
    .locals 0

    .line 242
    iget-object p0, p0, Lcom/reandroid/dex/id/ClassId;->interfaces:Lcom/reandroid/dex/reference/TypeListReference;

    invoke-virtual {p0}, Lcom/reandroid/dex/reference/TypeListReference;->getItem()Lcom/reandroid/dex/data/DataItem;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/data/TypeList;

    return-object p0
.end method

.method public getInterfacesKey()Lcom/reandroid/dex/key/TypeListKey;
    .locals 0

    .line 235
    iget-object p0, p0, Lcom/reandroid/dex/id/ClassId;->interfaces:Lcom/reandroid/dex/reference/TypeListReference;

    invoke-virtual {p0}, Lcom/reandroid/dex/reference/TypeListReference;->getKey()Lcom/reandroid/dex/key/TypeListKey;

    move-result-object p0

    if-nez p0, :cond_0

    .line 237
    invoke-static {}, Lcom/reandroid/dex/key/TypeListKey;->empty()Lcom/reandroid/dex/key/TypeListKey;

    move-result-object p0

    :cond_0
    return-object p0
.end method

.method public getInterfacesReference()Lcom/reandroid/dex/reference/TypeListReference;
    .locals 0

    .line 245
    iget-object p0, p0, Lcom/reandroid/dex/id/ClassId;->interfaces:Lcom/reandroid/dex/reference/TypeListReference;

    return-object p0
.end method

.method public bridge synthetic getKey()Lcom/reandroid/dex/key/Key;
    .locals 0

    .line 56
    invoke-virtual {p0}, Lcom/reandroid/dex/id/ClassId;->getKey()Lcom/reandroid/dex/key/TypeKey;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic getKey()Lcom/reandroid/dex/key/ProgramKey;
    .locals 0

    .line 56
    invoke-virtual {p0}, Lcom/reandroid/dex/id/ClassId;->getKey()Lcom/reandroid/dex/key/TypeKey;

    move-result-object p0

    return-object p0
.end method

.method public getKey()Lcom/reandroid/dex/key/TypeKey;
    .locals 1

    .line 104
    invoke-virtual {p0}, Lcom/reandroid/dex/id/ClassId;->getId()Lcom/reandroid/dex/id/TypeId;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 107
    invoke-virtual {v0}, Lcom/reandroid/dex/id/TypeId;->getKey()Lcom/reandroid/dex/key/TypeKey;

    move-result-object v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 109
    :goto_0
    invoke-virtual {p0, v0}, Lcom/reandroid/dex/id/ClassId;->checkKey(Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/Key;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/key/TypeKey;

    return-object p0
.end method

.method public getName()Ljava/lang/String;
    .locals 0
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 177
    invoke-virtual {p0}, Lcom/reandroid/dex/id/ClassId;->getId()Lcom/reandroid/dex/id/TypeId;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 179
    invoke-virtual {p0}, Lcom/reandroid/dex/id/TypeId;->getName()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public getOrCreateClassData()Lcom/reandroid/dex/data/ClassData;
    .locals 1

    .line 370
    invoke-virtual {p0}, Lcom/reandroid/dex/id/ClassId;->getClassData()Lcom/reandroid/dex/data/ClassData;

    move-result-object v0

    if-eqz v0, :cond_0

    return-object v0

    .line 374
    :cond_0
    sget-object v0, Lcom/reandroid/dex/sections/SectionType;->CLASS_DATA:Lcom/reandroid/dex/sections/SectionType;

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/id/ClassId;->getOrCreateSection(Lcom/reandroid/dex/sections/SectionType;)Lcom/reandroid/dex/sections/Section;

    move-result-object v0

    .line 375
    invoke-virtual {v0}, Lcom/reandroid/dex/sections/Section;->createItem()Lcom/reandroid/dex/common/SectionItem;

    move-result-object v0

    check-cast v0, Lcom/reandroid/dex/data/ClassData;

    .line 376
    invoke-virtual {p0, v0}, Lcom/reandroid/dex/id/ClassId;->setClassData(Lcom/reandroid/dex/data/ClassData;)V

    return-object v0
.end method

.method public getOrCreateUniqueAnnotationsDirectory()Lcom/reandroid/dex/data/AnnotationsDirectory;
    .locals 1

    .line 361
    iget-object v0, p0, Lcom/reandroid/dex/id/ClassId;->annotationsDirectory:Lcom/reandroid/dex/reference/DataItemIndirectReference;

    invoke-virtual {v0, p0}, Lcom/reandroid/dex/reference/DataItemIndirectReference;->getOrCreateUniqueItem(Lcom/reandroid/arsc/base/Block;)Lcom/reandroid/dex/data/DataItem;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/data/AnnotationsDirectory;

    return-object p0
.end method

.method public getSectionType()Lcom/reandroid/dex/sections/SectionType;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/reandroid/dex/sections/SectionType<",
            "Lcom/reandroid/dex/id/ClassId;",
            ">;"
        }
    .end annotation

    .line 100
    sget-object p0, Lcom/reandroid/dex/sections/SectionType;->CLASS_ID:Lcom/reandroid/dex/sections/SectionType;

    return-object p0
.end method

.method public getSourceFileName()Ljava/lang/String;
    .locals 0

    .line 224
    invoke-virtual {p0}, Lcom/reandroid/dex/id/ClassId;->getSourceFileReference()Lcom/reandroid/dex/id/SourceFile;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/id/SourceFile;->getString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getSourceFileReference()Lcom/reandroid/dex/id/SourceFile;
    .locals 0

    .line 220
    iget-object p0, p0, Lcom/reandroid/dex/id/ClassId;->sourceFile:Lcom/reandroid/dex/id/SourceFile;

    return-object p0
.end method

.method public getStaticFields()Ljava/util/Iterator;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/data/FieldDef;",
            ">;"
        }
    .end annotation

    .line 257
    invoke-virtual {p0}, Lcom/reandroid/dex/id/ClassId;->getClassData()Lcom/reandroid/dex/data/ClassData;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 259
    invoke-virtual {p0}, Lcom/reandroid/dex/data/ClassData;->getStaticFields()Ljava/util/Iterator;

    move-result-object p0

    return-object p0

    .line 261
    :cond_0
    invoke-static {}, Lcom/reandroid/utils/collection/EmptyIterator;->of()Lcom/reandroid/utils/collection/EmptyIterator;

    move-result-object p0

    return-object p0
.end method

.method public getStaticFieldsCount()I
    .locals 0

    .line 283
    invoke-virtual {p0}, Lcom/reandroid/dex/id/ClassId;->getClassData()Lcom/reandroid/dex/data/ClassData;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 285
    invoke-virtual {p0}, Lcom/reandroid/dex/data/ClassData;->getStaticFieldsCount()I

    move-result p0

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public getStaticValues()Lcom/reandroid/dex/key/ArrayValueKey;
    .locals 0

    .line 403
    iget-object p0, p0, Lcom/reandroid/dex/id/ClassId;->staticValues:Lcom/reandroid/dex/reference/DataItemIndirectReference;

    invoke-virtual {p0}, Lcom/reandroid/dex/reference/DataItemIndirectReference;->getKey()Lcom/reandroid/dex/key/Key;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/key/ArrayValueKey;

    return-object p0
.end method

.method public getStaticValuesEncodedArray()Lcom/reandroid/dex/data/EncodedArray;
    .locals 1

    .line 396
    iget-object v0, p0, Lcom/reandroid/dex/id/ClassId;->staticValues:Lcom/reandroid/dex/reference/DataItemIndirectReference;

    invoke-virtual {v0}, Lcom/reandroid/dex/reference/DataItemIndirectReference;->getItem()Lcom/reandroid/dex/data/DataItem;

    move-result-object v0

    check-cast v0, Lcom/reandroid/dex/data/EncodedArray;

    if-eqz v0, :cond_0

    .line 398
    invoke-virtual {v0, p0}, Lcom/reandroid/dex/data/EncodedArray;->addUniqueUser(Lcom/reandroid/arsc/base/Block;)V

    :cond_0
    return-object v0
.end method

.method public getSuperClassId()Lcom/reandroid/dex/id/SuperClassId;
    .locals 0

    .line 207
    iget-object p0, p0, Lcom/reandroid/dex/id/ClassId;->superClassId:Lcom/reandroid/dex/id/SuperClassId;

    return-object p0
.end method

.method public getSuperClassKey()Lcom/reandroid/dex/key/TypeKey;
    .locals 0

    .line 214
    invoke-virtual {p0}, Lcom/reandroid/dex/id/ClassId;->getSuperClassId()Lcom/reandroid/dex/id/SuperClassId;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/id/SuperClassId;->getKey()Lcom/reandroid/dex/key/TypeKey;

    move-result-object p0

    return-object p0
.end method

.method public getSuperClassType()Lcom/reandroid/dex/id/TypeId;
    .locals 0

    .line 210
    invoke-virtual {p0}, Lcom/reandroid/dex/id/ClassId;->getSuperClassId()Lcom/reandroid/dex/id/SuperClassId;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/id/SuperClassId;->getItem()Lcom/reandroid/dex/id/IdItem;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/id/TypeId;

    return-object p0
.end method

.method public getUniqueAnnotationsDirectory()Lcom/reandroid/dex/data/AnnotationsDirectory;
    .locals 1

    .line 358
    iget-object v0, p0, Lcom/reandroid/dex/id/ClassId;->annotationsDirectory:Lcom/reandroid/dex/reference/DataItemIndirectReference;

    invoke-virtual {v0, p0}, Lcom/reandroid/dex/reference/DataItemIndirectReference;->getUniqueItem(Lcom/reandroid/arsc/base/Block;)Lcom/reandroid/dex/data/DataItem;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/data/AnnotationsDirectory;

    return-object p0
.end method

.method public getVirtualMethods()Ljava/util/Iterator;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/data/MethodDef;",
            ">;"
        }
    .end annotation

    .line 308
    invoke-virtual {p0}, Lcom/reandroid/dex/id/ClassId;->getClassData()Lcom/reandroid/dex/data/ClassData;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 310
    invoke-virtual {p0}, Lcom/reandroid/dex/data/ClassData;->getVirtualMethods()Ljava/util/Iterator;

    move-result-object p0

    return-object p0

    .line 312
    :cond_0
    invoke-static {}, Lcom/reandroid/utils/collection/EmptyIterator;->of()Lcom/reandroid/utils/collection/EmptyIterator;

    move-result-object p0

    return-object p0
.end method

.method public getVirtualMethodsCount()I
    .locals 0

    .line 328
    invoke-virtual {p0}, Lcom/reandroid/dex/id/ClassId;->getClassData()Lcom/reandroid/dex/data/ClassData;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 330
    invoke-virtual {p0}, Lcom/reandroid/dex/data/ClassData;->getVirtualMethodsCount()I

    move-result p0

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public hasAnnotations()Z
    .locals 1

    .line 143
    invoke-virtual {p0}, Lcom/reandroid/dex/id/ClassId;->getAnnotationsDirectory()Lcom/reandroid/dex/data/AnnotationsDirectory;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 145
    invoke-virtual {v0, p0}, Lcom/reandroid/dex/data/AnnotationsDirectory;->contains(Lcom/reandroid/dex/common/DefIndex;)Z

    move-result p0

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public hasDirectMethods()Z
    .locals 0

    .line 336
    invoke-virtual {p0}, Lcom/reandroid/dex/id/ClassId;->getDirectMethodsCount()I

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public hasInstanceFields()Z
    .locals 0

    .line 295
    invoke-virtual {p0}, Lcom/reandroid/dex/id/ClassId;->getInstanceFieldsCount()I

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public hasStaticFields()Z
    .locals 0

    .line 291
    invoke-virtual {p0}, Lcom/reandroid/dex/id/ClassId;->getStaticFieldsCount()I

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public hasVirtualMethods()Z
    .locals 0

    .line 340
    invoke-virtual {p0}, Lcom/reandroid/dex/id/ClassId;->getVirtualMethodsCount()I

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public isRemoved()Z
    .locals 0

    .line 463
    invoke-super {p0}, Lcom/reandroid/dex/id/IdItem;->isRemoved()Z

    move-result p0

    return p0
.end method

.method public listUsedIds()Lcom/reandroid/utils/collection/ArrayCollection;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/reandroid/utils/collection/ArrayCollection<",
            "Lcom/reandroid/dex/id/IdItem;",
            ">;"
        }
    .end annotation

    .line 509
    new-instance v0, Lcom/reandroid/utils/collection/ArrayCollection;

    const/16 v1, 0xc8

    invoke-direct {v0, v1}, Lcom/reandroid/utils/collection/ArrayCollection;-><init>(I)V

    .line 510
    iget-object v1, p0, Lcom/reandroid/dex/id/ClassId;->classTypeId:Lcom/reandroid/dex/id/ClassTypeId;

    invoke-virtual {v1}, Lcom/reandroid/dex/id/ClassTypeId;->getItem()Lcom/reandroid/dex/id/IdItem;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/reandroid/utils/collection/ArrayCollection;->add(Ljava/lang/Object;)Z

    .line 511
    iget-object v1, p0, Lcom/reandroid/dex/id/ClassId;->superClassId:Lcom/reandroid/dex/id/SuperClassId;

    invoke-virtual {v1}, Lcom/reandroid/dex/id/SuperClassId;->getItem()Lcom/reandroid/dex/id/IdItem;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/reandroid/utils/collection/ArrayCollection;->add(Ljava/lang/Object;)Z

    .line 512
    iget-object v1, p0, Lcom/reandroid/dex/id/ClassId;->sourceFile:Lcom/reandroid/dex/id/SourceFile;

    invoke-virtual {v1}, Lcom/reandroid/dex/id/SourceFile;->getItem()Lcom/reandroid/dex/id/IdItem;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/reandroid/utils/collection/ArrayCollection;->add(Ljava/lang/Object;)Z

    .line 513
    iget-object v1, p0, Lcom/reandroid/dex/id/ClassId;->interfaces:Lcom/reandroid/dex/reference/TypeListReference;

    invoke-virtual {v1}, Lcom/reandroid/dex/reference/TypeListReference;->iterator()Ljava/util/Iterator;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/reandroid/utils/collection/ArrayCollection;->addAll(Ljava/util/Iterator;)V

    .line 514
    invoke-virtual {p0}, Lcom/reandroid/dex/id/ClassId;->getAnnotationsDirectory()Lcom/reandroid/dex/data/AnnotationsDirectory;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 516
    invoke-virtual {v1}, Lcom/reandroid/dex/data/AnnotationsDirectory;->usedIds()Ljava/util/Iterator;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/reandroid/utils/collection/ArrayCollection;->addAll(Ljava/util/Iterator;)V

    .line 518
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/dex/id/ClassId;->getClassData()Lcom/reandroid/dex/data/ClassData;

    move-result-object v1

    if-eqz v1, :cond_1

    .line 520
    invoke-virtual {v1}, Lcom/reandroid/dex/data/ClassData;->usedIds()Ljava/util/Iterator;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/reandroid/utils/collection/ArrayCollection;->addAll(Ljava/util/Iterator;)V

    .line 522
    :cond_1
    invoke-virtual {p0}, Lcom/reandroid/dex/id/ClassId;->getStaticValuesEncodedArray()Lcom/reandroid/dex/data/EncodedArray;

    move-result-object p0

    if-eqz p0, :cond_2

    .line 524
    invoke-virtual {p0}, Lcom/reandroid/dex/data/EncodedArray;->usedIds()Ljava/util/Iterator;

    move-result-object p0

    invoke-virtual {v0, p0}, Lcom/reandroid/utils/collection/ArrayCollection;->addAll(Ljava/util/Iterator;)V

    .line 526
    :cond_2
    invoke-virtual {v0}, Lcom/reandroid/utils/collection/ArrayCollection;->size()I

    move-result p0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, p0, :cond_3

    .line 528
    invoke-virtual {v0, v1}, Lcom/reandroid/utils/collection/ArrayCollection;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/reandroid/dex/id/IdItem;

    .line 529
    invoke-virtual {v2}, Lcom/reandroid/dex/id/IdItem;->usedIds()Ljava/util/Iterator;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/reandroid/utils/collection/ArrayCollection;->addAll(Ljava/util/Iterator;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_3
    return-object v0
.end method

.method public merge(Lcom/reandroid/dex/id/ClassId;)V
    .locals 2

    if-eq p1, p0, :cond_1

    .line 538
    iget-object v0, p0, Lcom/reandroid/dex/id/ClassId;->accessFlagValue:Lcom/reandroid/arsc/item/IndirectInteger;

    iget-object v1, p1, Lcom/reandroid/dex/id/ClassId;->accessFlagValue:Lcom/reandroid/arsc/item/IndirectInteger;

    invoke-virtual {v1}, Lcom/reandroid/arsc/item/IndirectInteger;->get()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/reandroid/arsc/item/IndirectInteger;->set(I)V

    .line 539
    iget-object v0, p0, Lcom/reandroid/dex/id/ClassId;->superClassId:Lcom/reandroid/dex/id/SuperClassId;

    iget-object v1, p1, Lcom/reandroid/dex/id/ClassId;->superClassId:Lcom/reandroid/dex/id/SuperClassId;

    invoke-virtual {v1}, Lcom/reandroid/dex/id/SuperClassId;->getKey()Lcom/reandroid/dex/key/TypeKey;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/reandroid/dex/id/SuperClassId;->setKey(Lcom/reandroid/dex/key/Key;)V

    .line 540
    iget-object v0, p0, Lcom/reandroid/dex/id/ClassId;->sourceFile:Lcom/reandroid/dex/id/SourceFile;

    iget-object v1, p1, Lcom/reandroid/dex/id/ClassId;->sourceFile:Lcom/reandroid/dex/id/SourceFile;

    invoke-virtual {v1}, Lcom/reandroid/dex/id/SourceFile;->getKey()Lcom/reandroid/dex/key/StringKey;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/reandroid/dex/id/SourceFile;->setKey(Lcom/reandroid/dex/key/Key;)V

    .line 541
    iget-object v0, p0, Lcom/reandroid/dex/id/ClassId;->interfaces:Lcom/reandroid/dex/reference/TypeListReference;

    iget-object v1, p1, Lcom/reandroid/dex/id/ClassId;->interfaces:Lcom/reandroid/dex/reference/TypeListReference;

    invoke-virtual {v1}, Lcom/reandroid/dex/reference/TypeListReference;->getKey()Lcom/reandroid/dex/key/TypeListKey;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/reandroid/dex/reference/TypeListReference;->setKey(Lcom/reandroid/dex/key/Key;)V

    .line 542
    iget-object v0, p0, Lcom/reandroid/dex/id/ClassId;->annotationsDirectory:Lcom/reandroid/dex/reference/DataItemIndirectReference;

    iget-object v1, p1, Lcom/reandroid/dex/id/ClassId;->annotationsDirectory:Lcom/reandroid/dex/reference/DataItemIndirectReference;

    invoke-virtual {v1}, Lcom/reandroid/dex/reference/DataItemIndirectReference;->getKey()Lcom/reandroid/dex/key/Key;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/reandroid/dex/reference/DataItemIndirectReference;->setKey(Lcom/reandroid/dex/key/Key;)V

    .line 543
    invoke-virtual {p1}, Lcom/reandroid/dex/id/ClassId;->getStaticValuesEncodedArray()Lcom/reandroid/dex/data/EncodedArray;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 545
    iget-object v1, p0, Lcom/reandroid/dex/id/ClassId;->staticValues:Lcom/reandroid/dex/reference/DataItemIndirectReference;

    invoke-virtual {v1}, Lcom/reandroid/dex/reference/DataItemIndirectReference;->getOrCreate()Lcom/reandroid/dex/data/DataItem;

    move-result-object v1

    check-cast v1, Lcom/reandroid/dex/data/EncodedArray;

    .line 546
    invoke-virtual {v1, v0}, Lcom/reandroid/dex/data/EncodedArray;->merge(Lcom/reandroid/dex/data/EncodedArray;)V

    .line 548
    :cond_0
    invoke-virtual {p1}, Lcom/reandroid/dex/id/ClassId;->getClassData()Lcom/reandroid/dex/data/ClassData;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 550
    invoke-virtual {p0}, Lcom/reandroid/dex/id/ClassId;->getOrCreateClassData()Lcom/reandroid/dex/data/ClassData;

    move-result-object p0

    .line 551
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/data/ClassData;->merge(Lcom/reandroid/dex/data/ClassData;)V

    :cond_1
    return-void
.end method

.method public refresh()V
    .locals 1

    .line 416
    iget-object v0, p0, Lcom/reandroid/dex/id/ClassId;->annotationsDirectory:Lcom/reandroid/dex/reference/DataItemIndirectReference;

    invoke-virtual {v0, p0}, Lcom/reandroid/dex/reference/DataItemIndirectReference;->addUniqueUser(Lcom/reandroid/arsc/base/Block;)V

    .line 417
    iget-object v0, p0, Lcom/reandroid/dex/id/ClassId;->classData:Lcom/reandroid/dex/reference/DataItemIndirectReference;

    invoke-virtual {v0, p0}, Lcom/reandroid/dex/reference/DataItemIndirectReference;->addUniqueUser(Lcom/reandroid/arsc/base/Block;)V

    .line 418
    iget-object v0, p0, Lcom/reandroid/dex/id/ClassId;->staticValues:Lcom/reandroid/dex/reference/DataItemIndirectReference;

    invoke-virtual {v0, p0}, Lcom/reandroid/dex/reference/DataItemIndirectReference;->addUniqueUser(Lcom/reandroid/arsc/base/Block;)V

    .line 420
    iget-object v0, p0, Lcom/reandroid/dex/id/ClassId;->classTypeId:Lcom/reandroid/dex/id/ClassTypeId;

    invoke-virtual {v0}, Lcom/reandroid/dex/id/ClassTypeId;->refresh()V

    .line 421
    iget-object v0, p0, Lcom/reandroid/dex/id/ClassId;->superClassId:Lcom/reandroid/dex/id/SuperClassId;

    invoke-virtual {v0}, Lcom/reandroid/dex/id/SuperClassId;->refresh()V

    .line 422
    iget-object v0, p0, Lcom/reandroid/dex/id/ClassId;->interfaces:Lcom/reandroid/dex/reference/TypeListReference;

    invoke-virtual {v0}, Lcom/reandroid/dex/reference/TypeListReference;->refresh()V

    .line 423
    iget-object v0, p0, Lcom/reandroid/dex/id/ClassId;->sourceFile:Lcom/reandroid/dex/id/SourceFile;

    invoke-virtual {v0}, Lcom/reandroid/dex/id/SourceFile;->refresh()V

    .line 424
    iget-object v0, p0, Lcom/reandroid/dex/id/ClassId;->annotationsDirectory:Lcom/reandroid/dex/reference/DataItemIndirectReference;

    invoke-virtual {v0}, Lcom/reandroid/dex/reference/DataItemIndirectReference;->refresh()V

    .line 425
    iget-object v0, p0, Lcom/reandroid/dex/id/ClassId;->classData:Lcom/reandroid/dex/reference/DataItemIndirectReference;

    invoke-virtual {v0}, Lcom/reandroid/dex/reference/DataItemIndirectReference;->refresh()V

    .line 426
    iget-object p0, p0, Lcom/reandroid/dex/id/ClassId;->staticValues:Lcom/reandroid/dex/reference/DataItemIndirectReference;

    invoke-virtual {p0}, Lcom/reandroid/dex/reference/DataItemIndirectReference;->refresh()V

    return-void
.end method

.method public removeSelf()V
    .locals 1

    .line 453
    invoke-super {p0}, Lcom/reandroid/dex/id/IdItem;->removeSelf()V

    .line 454
    iget-object v0, p0, Lcom/reandroid/dex/id/ClassId;->classTypeId:Lcom/reandroid/dex/id/ClassTypeId;

    invoke-virtual {v0}, Lcom/reandroid/dex/id/ClassTypeId;->unlink()V

    .line 455
    iget-object v0, p0, Lcom/reandroid/dex/id/ClassId;->superClassId:Lcom/reandroid/dex/id/SuperClassId;

    invoke-virtual {v0}, Lcom/reandroid/dex/id/SuperClassId;->unlink()V

    .line 456
    iget-object v0, p0, Lcom/reandroid/dex/id/ClassId;->sourceFile:Lcom/reandroid/dex/id/SourceFile;

    invoke-virtual {v0}, Lcom/reandroid/dex/id/SourceFile;->unlink()V

    .line 457
    iget-object v0, p0, Lcom/reandroid/dex/id/ClassId;->classData:Lcom/reandroid/dex/reference/DataItemIndirectReference;

    invoke-virtual {v0}, Lcom/reandroid/dex/reference/DataItemIndirectReference;->unlink()V

    .line 458
    iget-object v0, p0, Lcom/reandroid/dex/id/ClassId;->annotationsDirectory:Lcom/reandroid/dex/reference/DataItemIndirectReference;

    invoke-virtual {v0}, Lcom/reandroid/dex/reference/DataItemIndirectReference;->unlink()V

    .line 459
    iget-object p0, p0, Lcom/reandroid/dex/id/ClassId;->staticValues:Lcom/reandroid/dex/reference/DataItemIndirectReference;

    invoke-virtual {p0}, Lcom/reandroid/dex/reference/DataItemIndirectReference;->unlink()V

    return-void
.end method

.method public replaceKeys(Lcom/reandroid/dex/key/Key;Lcom/reandroid/dex/key/Key;)V
    .locals 1

    .line 467
    iget-object v0, p0, Lcom/reandroid/dex/id/ClassId;->classTypeId:Lcom/reandroid/dex/id/ClassTypeId;

    invoke-virtual {v0, p1, p2}, Lcom/reandroid/dex/id/ClassTypeId;->replaceKeys(Lcom/reandroid/dex/key/Key;Lcom/reandroid/dex/key/Key;)V

    .line 468
    iget-object v0, p0, Lcom/reandroid/dex/id/ClassId;->superClassId:Lcom/reandroid/dex/id/SuperClassId;

    invoke-virtual {v0, p1, p2}, Lcom/reandroid/dex/id/SuperClassId;->replaceKeys(Lcom/reandroid/dex/key/Key;Lcom/reandroid/dex/key/Key;)V

    .line 469
    invoke-virtual {p0}, Lcom/reandroid/dex/id/ClassId;->getAnnotationsDirectory()Lcom/reandroid/dex/data/AnnotationsDirectory;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 471
    invoke-virtual {p0}, Lcom/reandroid/dex/id/ClassId;->getUniqueAnnotationsDirectory()Lcom/reandroid/dex/data/AnnotationsDirectory;

    move-result-object v0

    .line 472
    invoke-virtual {v0, p1, p2}, Lcom/reandroid/dex/data/AnnotationsDirectory;->replaceKeys(Lcom/reandroid/dex/key/Key;Lcom/reandroid/dex/key/Key;)V

    .line 474
    :cond_0
    iget-object v0, p0, Lcom/reandroid/dex/id/ClassId;->interfaces:Lcom/reandroid/dex/reference/TypeListReference;

    invoke-virtual {v0, p1, p2}, Lcom/reandroid/dex/reference/TypeListReference;->replaceKeys(Lcom/reandroid/dex/key/Key;Lcom/reandroid/dex/key/Key;)V

    .line 475
    invoke-virtual {p0}, Lcom/reandroid/dex/id/ClassId;->getClassData()Lcom/reandroid/dex/data/ClassData;

    move-result-object p0

    if-eqz p0, :cond_1

    .line 477
    invoke-virtual {p0, p1, p2}, Lcom/reandroid/dex/data/ClassData;->replaceKeys(Lcom/reandroid/dex/key/Key;Lcom/reandroid/dex/key/Key;)V

    :cond_1
    return-void
.end method

.method public setAccessFlagsValue(I)V
    .locals 0

    .line 201
    iget-object p0, p0, Lcom/reandroid/dex/id/ClassId;->accessFlagValue:Lcom/reandroid/arsc/item/IndirectInteger;

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/item/IndirectInteger;->set(I)V

    return-void
.end method

.method public setAnnotation(Lcom/reandroid/dex/key/AnnotationSetKey;)V
    .locals 0

    .line 135
    invoke-direct {p0, p1}, Lcom/reandroid/dex/id/ClassId;->writeAnnotation(Lcom/reandroid/dex/key/AnnotationSetKey;)V

    return-void
.end method

.method public setAnnotationsDirectory(Lcom/reandroid/dex/data/AnnotationsDirectory;)V
    .locals 0

    .line 367
    iget-object p0, p0, Lcom/reandroid/dex/id/ClassId;->annotationsDirectory:Lcom/reandroid/dex/reference/DataItemIndirectReference;

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/reference/DataItemIndirectReference;->setItem(Lcom/reandroid/dex/data/DataItem;)V

    return-void
.end method

.method public setClassData(Lcom/reandroid/dex/data/ClassData;)V
    .locals 1

    .line 392
    iget-object v0, p0, Lcom/reandroid/dex/id/ClassId;->classData:Lcom/reandroid/dex/reference/DataItemIndirectReference;

    invoke-virtual {v0, p1}, Lcom/reandroid/dex/reference/DataItemIndirectReference;->setItem(Lcom/reandroid/dex/data/DataItem;)V

    .line 393
    invoke-direct {p0, p1}, Lcom/reandroid/dex/id/ClassId;->linkClassData(Lcom/reandroid/dex/data/ClassData;)V

    return-void
.end method

.method public setId(Lcom/reandroid/dex/id/TypeId;)V
    .locals 0

    .line 204
    iget-object p0, p0, Lcom/reandroid/dex/id/ClassId;->classTypeId:Lcom/reandroid/dex/id/ClassTypeId;

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/id/ClassTypeId;->setItem(Lcom/reandroid/dex/id/IdItem;)V

    return-void
.end method

.method public setInterfaces(Lcom/reandroid/dex/key/TypeListKey;)V
    .locals 0

    .line 248
    iget-object p0, p0, Lcom/reandroid/dex/id/ClassId;->interfaces:Lcom/reandroid/dex/reference/TypeListReference;

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/reference/TypeListReference;->setKey(Lcom/reandroid/dex/key/Key;)V

    return-void
.end method

.method public setKey(Lcom/reandroid/dex/key/Key;)V
    .locals 2

    .line 113
    invoke-virtual {p0}, Lcom/reandroid/dex/id/ClassId;->getKey()Lcom/reandroid/dex/key/TypeKey;

    move-result-object v0

    .line 114
    invoke-static {v0, p1}, Lcom/reandroid/utils/ObjectsUtil;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    return-void

    .line 117
    :cond_0
    iget-object v1, p0, Lcom/reandroid/dex/id/ClassId;->classTypeId:Lcom/reandroid/dex/id/ClassTypeId;

    invoke-virtual {v1, p1}, Lcom/reandroid/dex/id/ClassTypeId;->setKey(Lcom/reandroid/dex/key/Key;)V

    .line 118
    invoke-virtual {p0, v0}, Lcom/reandroid/dex/id/ClassId;->keyChanged(Lcom/reandroid/dex/key/Key;)V

    return-void
.end method

.method public setName(Ljava/lang/String;)V
    .locals 1
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 185
    new-instance v0, Lcom/reandroid/dex/key/TypeKey;

    invoke-direct {v0, p1}, Lcom/reandroid/dex/key/TypeKey;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/id/ClassId;->setKey(Lcom/reandroid/dex/key/Key;)V

    return-void
.end method

.method public setSourceFile(Ljava/lang/String;)V
    .locals 0

    .line 227
    invoke-virtual {p0}, Lcom/reandroid/dex/id/ClassId;->getSourceFileReference()Lcom/reandroid/dex/id/SourceFile;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/id/SourceFile;->setString(Ljava/lang/String;)V

    return-void
.end method

.method public setStaticValues(Lcom/reandroid/dex/data/EncodedArray;)V
    .locals 0

    .line 410
    iget-object p0, p0, Lcom/reandroid/dex/id/ClassId;->staticValues:Lcom/reandroid/dex/reference/DataItemIndirectReference;

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/reference/DataItemIndirectReference;->setItem(Lcom/reandroid/dex/data/DataItem;)V

    return-void
.end method

.method public setStaticValues(Lcom/reandroid/dex/key/ArrayValueKey;)V
    .locals 1

    .line 406
    iget-object v0, p0, Lcom/reandroid/dex/id/ClassId;->staticValues:Lcom/reandroid/dex/reference/DataItemIndirectReference;

    invoke-virtual {v0, p1}, Lcom/reandroid/dex/reference/DataItemIndirectReference;->setKey(Lcom/reandroid/dex/key/Key;)V

    .line 407
    iget-object p1, p0, Lcom/reandroid/dex/id/ClassId;->staticValues:Lcom/reandroid/dex/reference/DataItemIndirectReference;

    invoke-virtual {p1, p0}, Lcom/reandroid/dex/reference/DataItemIndirectReference;->addUniqueUser(Lcom/reandroid/arsc/base/Block;)V

    return-void
.end method

.method public setSuperClass(Lcom/reandroid/dex/key/TypeKey;)V
    .locals 0

    .line 217
    iget-object p0, p0, Lcom/reandroid/dex/id/ClassId;->superClassId:Lcom/reandroid/dex/id/SuperClassId;

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/id/SuperClassId;->setKey(Lcom/reandroid/dex/key/Key;)V

    return-void
.end method

.method public toSmali()Lcom/reandroid/dex/smali/model/SmaliClass;
    .locals 3

    .line 570
    new-instance v0, Lcom/reandroid/dex/smali/model/SmaliClass;

    invoke-direct {v0}, Lcom/reandroid/dex/smali/model/SmaliClass;-><init>()V

    .line 571
    invoke-virtual {p0}, Lcom/reandroid/dex/id/ClassId;->getKey()Lcom/reandroid/dex/key/TypeKey;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/reandroid/dex/smali/model/SmaliClass;->setKey(Lcom/reandroid/dex/key/TypeKey;)V

    .line 572
    invoke-virtual {p0}, Lcom/reandroid/dex/id/ClassId;->getAccessFlags()Ljava/util/Iterator;

    move-result-object v1

    const-class v2, Lcom/reandroid/dex/common/AccessFlag;

    invoke-static {v1, v2}, Lcom/reandroid/utils/collection/InstanceIterator;->of(Ljava/util/Iterator;Ljava/lang/Class;)Ljava/util/Iterator;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/reandroid/dex/smali/model/SmaliClass;->setAccessFlags(Ljava/util/Iterator;)V

    .line 573
    invoke-virtual {p0}, Lcom/reandroid/dex/id/ClassId;->getSuperClassKey()Lcom/reandroid/dex/key/TypeKey;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/reandroid/dex/smali/model/SmaliClass;->setSuperClass(Lcom/reandroid/dex/key/TypeKey;)V

    .line 574
    invoke-virtual {p0}, Lcom/reandroid/dex/id/ClassId;->getSourceFileReference()Lcom/reandroid/dex/id/SourceFile;

    move-result-object v1

    invoke-virtual {v1}, Lcom/reandroid/dex/id/SourceFile;->getKey()Lcom/reandroid/dex/key/StringKey;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/reandroid/dex/smali/model/SmaliClass;->setSourceFile(Lcom/reandroid/dex/key/StringKey;)V

    .line 575
    invoke-virtual {p0}, Lcom/reandroid/dex/id/ClassId;->getInterfacesReference()Lcom/reandroid/dex/reference/TypeListReference;

    move-result-object v1

    invoke-virtual {v1}, Lcom/reandroid/dex/reference/TypeListReference;->getKey()Lcom/reandroid/dex/key/TypeListKey;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/reandroid/dex/smali/model/SmaliClass;->setInterfaces(Lcom/reandroid/dex/key/TypeListKey;)V

    .line 576
    invoke-virtual {p0}, Lcom/reandroid/dex/id/ClassId;->getAnnotation()Lcom/reandroid/dex/key/AnnotationSetKey;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/reandroid/dex/smali/model/SmaliClass;->setAnnotation(Lcom/reandroid/dex/key/AnnotationSetKey;)V

    .line 577
    invoke-virtual {p0}, Lcom/reandroid/dex/id/ClassId;->getClassData()Lcom/reandroid/dex/data/ClassData;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 579
    invoke-virtual {p0, v0}, Lcom/reandroid/dex/data/ClassData;->toSmali(Lcom/reandroid/dex/smali/model/SmaliClass;)V

    :cond_0
    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 609
    invoke-virtual {p0}, Lcom/reandroid/dex/id/ClassId;->isReading()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 610
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, ".class "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/reandroid/dex/id/ClassId;->getKey()Lcom/reandroid/dex/key/TypeKey;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 612
    :cond_0
    invoke-static {p0}, Lcom/reandroid/dex/smali/SmaliWriter;->toStringSafe(Lcom/reandroid/dex/smali/SmaliFormat;)Ljava/lang/String;

    move-result-object p0

    return-object p0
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

    .line 505
    invoke-virtual {p0}, Lcom/reandroid/dex/id/ClassId;->listUsedIds()Lcom/reandroid/utils/collection/ArrayCollection;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/utils/collection/ArrayCollection;->iterator()Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public uses(Lcom/reandroid/dex/key/Key;)Z
    .locals 3

    const/4 v0, 0x0

    if-eqz p1, :cond_3

    .line 483
    invoke-virtual {p0}, Lcom/reandroid/dex/id/ClassId;->getKey()Lcom/reandroid/dex/key/TypeKey;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3

    .line 486
    invoke-virtual {p0}, Lcom/reandroid/dex/id/ClassId;->getSuperClassKey()Lcom/reandroid/dex/key/TypeKey;

    move-result-object v1

    invoke-virtual {v1, p1}, Lcom/reandroid/dex/key/TypeKey;->uses(Lcom/reandroid/dex/key/Key;)Z

    move-result v1

    const/4 v2, 0x1

    if-eqz v1, :cond_0

    return v2

    .line 489
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/dex/id/ClassId;->getInterfacesKey()Lcom/reandroid/dex/key/TypeListKey;

    move-result-object v1

    invoke-virtual {v1, p1}, Lcom/reandroid/dex/key/TypeListKey;->uses(Lcom/reandroid/dex/key/Key;)Z

    move-result v1

    if-eqz v1, :cond_1

    return v2

    .line 492
    :cond_1
    invoke-virtual {p0}, Lcom/reandroid/dex/id/ClassId;->getAnnotationsDirectory()Lcom/reandroid/dex/data/AnnotationsDirectory;

    move-result-object v1

    if-eqz v1, :cond_2

    .line 493
    invoke-virtual {v1, p1}, Lcom/reandroid/dex/data/AnnotationsDirectory;->uses(Lcom/reandroid/dex/key/Key;)Z

    move-result v1

    if-eqz v1, :cond_2

    return v2

    .line 496
    :cond_2
    invoke-virtual {p0}, Lcom/reandroid/dex/id/ClassId;->getClassData()Lcom/reandroid/dex/data/ClassData;

    move-result-object p0

    if-eqz p0, :cond_3

    .line 497
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/data/ClassData;->uses(Lcom/reandroid/dex/key/Key;)Z

    move-result p0

    if-eqz p0, :cond_3

    return v2

    :cond_3
    return v0
.end method
