.class public Lcom/reandroid/dex/id/ClassId;
.super Lcom/reandroid/dex/id/IdItem;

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

    invoke-direct {p0, v0}, Lcom/reandroid/dex/id/IdItem;-><init>(I)V

    new-instance v0, Lcom/reandroid/dex/id/ClassTypeId;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/reandroid/dex/id/ClassTypeId;-><init>(Lcom/reandroid/dex/id/ClassId;I)V

    iput-object v0, p0, Lcom/reandroid/dex/id/ClassId;->classTypeId:Lcom/reandroid/dex/id/ClassTypeId;

    new-instance v0, Lcom/reandroid/arsc/item/IndirectInteger;

    const/4 v1, 0x4

    invoke-direct {v0, p0, v1}, Lcom/reandroid/arsc/item/IndirectInteger;-><init>(Lcom/reandroid/arsc/item/BlockItem;I)V

    iput-object v0, p0, Lcom/reandroid/dex/id/ClassId;->accessFlagValue:Lcom/reandroid/arsc/item/IndirectInteger;

    new-instance v0, Lcom/reandroid/dex/id/SuperClassId;

    const/16 v1, 0x8

    invoke-direct {v0, p0, v1}, Lcom/reandroid/dex/id/SuperClassId;-><init>(Lcom/reandroid/dex/id/ClassId;I)V

    iput-object v0, p0, Lcom/reandroid/dex/id/ClassId;->superClassId:Lcom/reandroid/dex/id/SuperClassId;

    new-instance v0, Lcom/reandroid/dex/reference/TypeListReference;

    const/16 v1, 0xc

    sget v2, Lcom/reandroid/dex/id/ClassId;->USAGE_INTERFACE:I

    invoke-direct {v0, p0, v1, v2}, Lcom/reandroid/dex/reference/TypeListReference;-><init>(Lcom/reandroid/dex/common/SectionItem;II)V

    iput-object v0, p0, Lcom/reandroid/dex/id/ClassId;->interfaces:Lcom/reandroid/dex/reference/TypeListReference;

    new-instance v0, Lcom/reandroid/dex/id/SourceFile;

    const/16 v1, 0x10

    invoke-direct {v0, p0, v1}, Lcom/reandroid/dex/id/SourceFile;-><init>(Lcom/reandroid/dex/id/ClassId;I)V

    iput-object v0, p0, Lcom/reandroid/dex/id/ClassId;->sourceFile:Lcom/reandroid/dex/id/SourceFile;

    new-instance v0, Lcom/reandroid/dex/reference/DataItemIndirectReference;

    sget-object v1, Lcom/reandroid/dex/sections/SectionType;->ANNOTATION_DIRECTORY:Lcom/reandroid/dex/sections/SectionType;

    const/16 v2, 0x14

    sget v3, Lcom/reandroid/dex/base/UsageMarker;->USAGE_DEFINITION:I

    invoke-direct {v0, v1, p0, v2, v3}, Lcom/reandroid/dex/reference/DataItemIndirectReference;-><init>(Lcom/reandroid/dex/sections/SectionType;Lcom/reandroid/dex/common/SectionItem;II)V

    iput-object v0, p0, Lcom/reandroid/dex/id/ClassId;->annotationsDirectory:Lcom/reandroid/dex/reference/DataItemIndirectReference;

    new-instance v0, Lcom/reandroid/dex/reference/DataItemIndirectReference;

    sget-object v1, Lcom/reandroid/dex/sections/SectionType;->CLASS_DATA:Lcom/reandroid/dex/sections/SectionType;

    const/16 v2, 0x18

    sget v3, Lcom/reandroid/dex/base/UsageMarker;->USAGE_DEFINITION:I

    invoke-direct {v0, v1, p0, v2, v3}, Lcom/reandroid/dex/reference/DataItemIndirectReference;-><init>(Lcom/reandroid/dex/sections/SectionType;Lcom/reandroid/dex/common/SectionItem;II)V

    iput-object v0, p0, Lcom/reandroid/dex/id/ClassId;->classData:Lcom/reandroid/dex/reference/DataItemIndirectReference;

    new-instance v0, Lcom/reandroid/dex/reference/DataItemIndirectReference;

    sget-object v1, Lcom/reandroid/dex/sections/SectionType;->ENCODED_ARRAY:Lcom/reandroid/dex/sections/SectionType;

    const/16 v2, 0x1c

    sget v3, Lcom/reandroid/dex/base/UsageMarker;->USAGE_STATIC_VALUES:I

    invoke-direct {v0, v1, p0, v2, v3}, Lcom/reandroid/dex/reference/DataItemIndirectReference;-><init>(Lcom/reandroid/dex/sections/SectionType;Lcom/reandroid/dex/common/SectionItem;II)V

    iput-object v0, p0, Lcom/reandroid/dex/id/ClassId;->staticValues:Lcom/reandroid/dex/reference/DataItemIndirectReference;

    sget v0, Lcom/reandroid/dex/base/UsageMarker;->USAGE_DEFINITION:I

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/id/ClassId;->addUsageType(I)V

    return-void
.end method

.method private linkClassData(Lcom/reandroid/dex/data/ClassData;)V
    .locals 0

    if-eqz p1, :cond_0

    invoke-virtual {p1, p0}, Lcom/reandroid/dex/data/ClassData;->setClassId(Lcom/reandroid/dex/id/ClassId;)V

    :cond_0
    return-void
.end method

.method private writeAnnotation(Lcom/reandroid/dex/key/AnnotationSetKey;)V
    .locals 1

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Lcom/reandroid/dex/key/AnnotationSetKey;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {p0}, Lcom/reandroid/dex/id/ClassId;->getOrCreateUniqueAnnotationsDirectory()Lcom/reandroid/dex/data/AnnotationsDirectory;

    move-result-object v0

    invoke-virtual {v0, p0, p1}, Lcom/reandroid/dex/data/AnnotationsDirectory;->put(Lcom/reandroid/dex/common/DefIndex;Lcom/reandroid/dex/key/AnnotationSetKey;)V

    return-void

    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/dex/id/ClassId;->hasAnnotations()Z

    move-result p1

    if-eqz p1, :cond_1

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

    invoke-virtual {p0}, Lcom/reandroid/dex/id/ClassId;->getClassData()Lcom/reandroid/dex/data/ClassData;

    move-result-object v0

    invoke-virtual {p0}, Lcom/reandroid/dex/id/ClassId;->getClassTypeId()Lcom/reandroid/dex/id/ClassTypeId;

    move-result-object v1

    invoke-virtual {v1, p1}, Lcom/reandroid/dex/id/ClassTypeId;->append(Lcom/reandroid/dex/smali/SmaliWriter;)V

    invoke-virtual {p0}, Lcom/reandroid/dex/id/ClassId;->getSuperClassId()Lcom/reandroid/dex/id/SuperClassId;

    move-result-object v1

    invoke-virtual {v1, p1}, Lcom/reandroid/dex/id/SuperClassId;->append(Lcom/reandroid/dex/smali/SmaliWriter;)V

    invoke-virtual {p0}, Lcom/reandroid/dex/id/ClassId;->getSourceFileReference()Lcom/reandroid/dex/id/SourceFile;

    move-result-object v1

    invoke-virtual {v1, p1}, Lcom/reandroid/dex/id/SourceFile;->append(Lcom/reandroid/dex/smali/SmaliWriter;)V

    invoke-virtual {p0}, Lcom/reandroid/dex/id/ClassId;->getInterfacesKey()Lcom/reandroid/dex/key/TypeListKey;

    move-result-object v1

    invoke-virtual {v1, p1}, Lcom/reandroid/dex/key/TypeListKey;->appendInterfaces(Lcom/reandroid/dex/smali/SmaliWriter;)V

    invoke-virtual {p0}, Lcom/reandroid/dex/id/ClassId;->getAnnotation()Lcom/reandroid/dex/key/AnnotationSetKey;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/key/AnnotationSetKey;->appendClass(Lcom/reandroid/dex/smali/SmaliWriter;)V

    if-eqz v0, :cond_0

    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliWriter;->newLine()V

    invoke-virtual {v0, p1}, Lcom/reandroid/dex/data/ClassData;->append(Lcom/reandroid/dex/smali/SmaliWriter;)V

    :cond_0
    return-void
.end method

.method cacheItems()V
    .locals 1

    iget-object v0, p0, Lcom/reandroid/dex/id/ClassId;->classTypeId:Lcom/reandroid/dex/id/ClassTypeId;

    invoke-virtual {v0}, Lcom/reandroid/dex/id/ClassTypeId;->pullItem()V

    iget-object v0, p0, Lcom/reandroid/dex/id/ClassId;->superClassId:Lcom/reandroid/dex/id/SuperClassId;

    invoke-virtual {v0}, Lcom/reandroid/dex/id/SuperClassId;->pullItem()V

    iget-object v0, p0, Lcom/reandroid/dex/id/ClassId;->interfaces:Lcom/reandroid/dex/reference/TypeListReference;

    invoke-virtual {v0}, Lcom/reandroid/dex/reference/TypeListReference;->pullItem()V

    iget-object v0, p0, Lcom/reandroid/dex/id/ClassId;->sourceFile:Lcom/reandroid/dex/id/SourceFile;

    invoke-virtual {v0}, Lcom/reandroid/dex/id/SourceFile;->pullItem()V

    iget-object v0, p0, Lcom/reandroid/dex/id/ClassId;->annotationsDirectory:Lcom/reandroid/dex/reference/DataItemIndirectReference;

    invoke-virtual {v0}, Lcom/reandroid/dex/reference/DataItemIndirectReference;->pullItem()V

    iget-object v0, p0, Lcom/reandroid/dex/id/ClassId;->classData:Lcom/reandroid/dex/reference/DataItemIndirectReference;

    invoke-virtual {v0}, Lcom/reandroid/dex/reference/DataItemIndirectReference;->pullItem()V

    iget-object v0, p0, Lcom/reandroid/dex/id/ClassId;->staticValues:Lcom/reandroid/dex/reference/DataItemIndirectReference;

    invoke-virtual {v0}, Lcom/reandroid/dex/reference/DataItemIndirectReference;->pullItem()V

    iget-object v0, p0, Lcom/reandroid/dex/id/ClassId;->annotationsDirectory:Lcom/reandroid/dex/reference/DataItemIndirectReference;

    invoke-virtual {v0, p0}, Lcom/reandroid/dex/reference/DataItemIndirectReference;->addUniqueUser(Lcom/reandroid/arsc/base/Block;)V

    iget-object v0, p0, Lcom/reandroid/dex/id/ClassId;->classData:Lcom/reandroid/dex/reference/DataItemIndirectReference;

    invoke-virtual {v0, p0}, Lcom/reandroid/dex/reference/DataItemIndirectReference;->addUniqueUser(Lcom/reandroid/arsc/base/Block;)V

    iget-object v0, p0, Lcom/reandroid/dex/id/ClassId;->staticValues:Lcom/reandroid/dex/reference/DataItemIndirectReference;

    invoke-virtual {v0, p0}, Lcom/reandroid/dex/reference/DataItemIndirectReference;->addUniqueUser(Lcom/reandroid/arsc/base/Block;)V

    iget-object v0, p0, Lcom/reandroid/dex/id/ClassId;->classData:Lcom/reandroid/dex/reference/DataItemIndirectReference;

    invoke-virtual {v0}, Lcom/reandroid/dex/reference/DataItemIndirectReference;->getItem()Lcom/reandroid/dex/data/DataItem;

    move-result-object v0

    check-cast v0, Lcom/reandroid/dex/data/ClassData;

    invoke-direct {p0, v0}, Lcom/reandroid/dex/id/ClassId;->linkClassData(Lcom/reandroid/dex/data/ClassData;)V

    return-void
.end method

.method public clearAnnotations()V
    .locals 1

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

    invoke-virtual {p0, p0}, Lcom/reandroid/dex/id/ClassId;->editInternal(Lcom/reandroid/arsc/base/Block;)V

    return-void
.end method

.method public editInternal(Lcom/reandroid/arsc/base/Block;)V
    .locals 0

    iget-object p1, p0, Lcom/reandroid/dex/id/ClassId;->annotationsDirectory:Lcom/reandroid/dex/reference/DataItemIndirectReference;

    invoke-virtual {p1, p0}, Lcom/reandroid/dex/reference/DataItemIndirectReference;->editInternal(Lcom/reandroid/arsc/base/Block;)V

    iget-object p1, p0, Lcom/reandroid/dex/id/ClassId;->classData:Lcom/reandroid/dex/reference/DataItemIndirectReference;

    invoke-virtual {p1, p0}, Lcom/reandroid/dex/reference/DataItemIndirectReference;->editInternal(Lcom/reandroid/arsc/base/Block;)V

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

    invoke-virtual {p1}, Lcom/reandroid/dex/smali/model/SmaliClass;->getKey()Lcom/reandroid/dex/key/TypeKey;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/id/ClassId;->setKey(Lcom/reandroid/dex/key/Key;)V

    invoke-virtual {p1}, Lcom/reandroid/dex/smali/model/SmaliClass;->getAccessFlagsValue()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/id/ClassId;->setAccessFlagsValue(I)V

    invoke-virtual {p1}, Lcom/reandroid/dex/smali/model/SmaliClass;->getSuperClassKey()Lcom/reandroid/dex/key/TypeKey;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/id/ClassId;->setSuperClass(Lcom/reandroid/dex/key/TypeKey;)V

    invoke-virtual {p1}, Lcom/reandroid/dex/smali/model/SmaliClass;->getSourceFileName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/id/ClassId;->setSourceFile(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/reandroid/dex/smali/model/SmaliClass;->getInterfacesKey()Lcom/reandroid/dex/key/TypeListKey;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/id/ClassId;->setInterfaces(Lcom/reandroid/dex/key/TypeListKey;)V

    invoke-virtual {p1}, Lcom/reandroid/dex/smali/model/SmaliClass;->hasClassData()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/reandroid/dex/id/ClassId;->getOrCreateClassData()Lcom/reandroid/dex/data/ClassData;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/reandroid/dex/data/ClassData;->fromSmali(Lcom/reandroid/dex/smali/model/SmaliClass;)V

    :cond_0
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/model/SmaliClass;->hasAnnotation()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-virtual {p1}, Lcom/reandroid/dex/smali/model/SmaliClass;->getAnnotationSetKey()Lcom/reandroid/dex/key/AnnotationSetKey;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/id/ClassId;->setAnnotation(Lcom/reandroid/dex/key/AnnotationSetKey;)V

    :cond_1
    return-void
.end method

.method public getAccessFlagsValue()I
    .locals 0

    iget-object p0, p0, Lcom/reandroid/dex/id/ClassId;->accessFlagValue:Lcom/reandroid/arsc/item/IndirectInteger;

    invoke-virtual {p0}, Lcom/reandroid/arsc/item/IndirectInteger;->get()I

    move-result p0

    return p0
.end method

.method public getAnnotation(Lcom/reandroid/dex/key/TypeKey;)Lcom/reandroid/dex/key/AnnotationItemKey;
    .locals 1

    invoke-virtual {p0}, Lcom/reandroid/dex/id/ClassId;->getAnnotationsDirectory()Lcom/reandroid/dex/data/AnnotationsDirectory;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {v0, p0, p1}, Lcom/reandroid/dex/data/AnnotationsDirectory;->getAnnotation(Lcom/reandroid/dex/common/DefIndex;Lcom/reandroid/dex/key/TypeKey;)Lcom/reandroid/dex/key/AnnotationItemKey;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public getAnnotation()Lcom/reandroid/dex/key/AnnotationSetKey;
    .locals 1

    invoke-virtual {p0}, Lcom/reandroid/dex/id/ClassId;->getAnnotationsDirectory()Lcom/reandroid/dex/data/AnnotationsDirectory;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {v0, p0}, Lcom/reandroid/dex/data/AnnotationsDirectory;->get(Lcom/reandroid/dex/common/DefIndex;)Lcom/reandroid/dex/key/AnnotationSetKey;

    move-result-object p0

    return-object p0

    :cond_0
    invoke-static {}, Lcom/reandroid/dex/key/AnnotationSetKey;->empty()Lcom/reandroid/dex/key/AnnotationSetKey;

    move-result-object p0

    return-object p0
.end method

.method public getAnnotationValue(Lcom/reandroid/dex/key/TypeKey;Ljava/lang/String;)Lcom/reandroid/dex/key/Key;
    .locals 1

    invoke-virtual {p0}, Lcom/reandroid/dex/id/ClassId;->getAnnotationsDirectory()Lcom/reandroid/dex/data/AnnotationsDirectory;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {v0, p0, p1, p2}, Lcom/reandroid/dex/data/AnnotationsDirectory;->getAnnotationValue(Lcom/reandroid/dex/common/DefIndex;Lcom/reandroid/dex/key/TypeKey;Ljava/lang/String;)Lcom/reandroid/dex/key/Key;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public getAnnotationsDirectory()Lcom/reandroid/dex/data/AnnotationsDirectory;
    .locals 0

    iget-object p0, p0, Lcom/reandroid/dex/id/ClassId;->annotationsDirectory:Lcom/reandroid/dex/reference/DataItemIndirectReference;

    invoke-virtual {p0}, Lcom/reandroid/dex/reference/DataItemIndirectReference;->getItem()Lcom/reandroid/dex/data/DataItem;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/data/AnnotationsDirectory;

    return-object p0
.end method

.method public getClassData()Lcom/reandroid/dex/data/ClassData;
    .locals 1

    iget-object v0, p0, Lcom/reandroid/dex/id/ClassId;->classData:Lcom/reandroid/dex/reference/DataItemIndirectReference;

    invoke-virtual {v0}, Lcom/reandroid/dex/reference/DataItemIndirectReference;->getItem()Lcom/reandroid/dex/data/DataItem;

    move-result-object v0

    check-cast v0, Lcom/reandroid/dex/data/ClassData;

    invoke-direct {p0, v0}, Lcom/reandroid/dex/id/ClassId;->linkClassData(Lcom/reandroid/dex/data/ClassData;)V

    return-object v0
.end method

.method public getClassTypeId()Lcom/reandroid/dex/id/ClassTypeId;
    .locals 0

    iget-object p0, p0, Lcom/reandroid/dex/id/ClassId;->classTypeId:Lcom/reandroid/dex/id/ClassTypeId;

    return-object p0
.end method

.method public getDalvikEnclosing()Lcom/reandroid/dex/key/TypeKey;
    .locals 0

    invoke-static {p0}, Lcom/reandroid/dex/dalvik/DalvikEnclosing;->of(Lcom/reandroid/dex/program/AnnotatedProgram;)Lcom/reandroid/dex/dalvik/DalvikEnclosing;

    move-result-object p0

    if-eqz p0, :cond_0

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

    invoke-static {p0}, Lcom/reandroid/dex/dalvik/DalvikMemberClass;->of(Lcom/reandroid/dex/program/AnnotatedProgram;)Lcom/reandroid/dex/dalvik/DalvikMemberClass;

    move-result-object p0

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Lcom/reandroid/dex/dalvik/DalvikMemberClass;->getMembers()Ljava/util/Iterator;

    move-result-object p0

    return-object p0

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

    invoke-virtual {p0}, Lcom/reandroid/dex/id/ClassId;->getClassData()Lcom/reandroid/dex/data/ClassData;

    move-result-object p0

    if-eqz p0, :cond_0

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/data/ClassData;->get(Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/data/Def;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public getDefinitionIndex()I
    .locals 0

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

    invoke-virtual {p0}, Lcom/reandroid/dex/id/ClassId;->getClassData()Lcom/reandroid/dex/data/ClassData;

    move-result-object p0

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Lcom/reandroid/dex/data/ClassData;->getDirectMethods()Ljava/util/Iterator;

    move-result-object p0

    return-object p0

    :cond_0
    invoke-static {}, Lcom/reandroid/utils/collection/EmptyIterator;->of()Lcom/reandroid/utils/collection/EmptyIterator;

    move-result-object p0

    return-object p0
.end method

.method public getDirectMethodsCount()I
    .locals 0

    invoke-virtual {p0}, Lcom/reandroid/dex/id/ClassId;->getClassData()Lcom/reandroid/dex/data/ClassData;

    move-result-object p0

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Lcom/reandroid/dex/data/ClassData;->getDirectMethodsCount()I

    move-result p0

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public bridge synthetic getId()Lcom/reandroid/dex/id/IdItem;
    .locals 0

    invoke-virtual {p0}, Lcom/reandroid/dex/id/ClassId;->getId()Lcom/reandroid/dex/id/TypeId;

    move-result-object p0

    return-object p0
.end method

.method public getId()Lcom/reandroid/dex/id/TypeId;
    .locals 0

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

    invoke-virtual {p0}, Lcom/reandroid/dex/id/ClassId;->getClassData()Lcom/reandroid/dex/data/ClassData;

    move-result-object p0

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Lcom/reandroid/dex/data/ClassData;->getInstanceFields()Ljava/util/Iterator;

    move-result-object p0

    return-object p0

    :cond_0
    invoke-static {}, Lcom/reandroid/utils/collection/EmptyIterator;->of()Lcom/reandroid/utils/collection/EmptyIterator;

    move-result-object p0

    return-object p0
.end method

.method public getInstanceFieldsCount()I
    .locals 0

    invoke-virtual {p0}, Lcom/reandroid/dex/id/ClassId;->getClassData()Lcom/reandroid/dex/data/ClassData;

    move-result-object p0

    if-eqz p0, :cond_0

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

    iget-object p0, p0, Lcom/reandroid/dex/id/ClassId;->interfaces:Lcom/reandroid/dex/reference/TypeListReference;

    invoke-virtual {p0}, Lcom/reandroid/dex/reference/TypeListReference;->getItem()Lcom/reandroid/dex/data/DataItem;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/data/TypeList;

    return-object p0
.end method

.method public getInterfacesKey()Lcom/reandroid/dex/key/TypeListKey;
    .locals 0

    iget-object p0, p0, Lcom/reandroid/dex/id/ClassId;->interfaces:Lcom/reandroid/dex/reference/TypeListReference;

    invoke-virtual {p0}, Lcom/reandroid/dex/reference/TypeListReference;->getKey()Lcom/reandroid/dex/key/TypeListKey;

    move-result-object p0

    if-nez p0, :cond_0

    invoke-static {}, Lcom/reandroid/dex/key/TypeListKey;->empty()Lcom/reandroid/dex/key/TypeListKey;

    move-result-object p0

    :cond_0
    return-object p0
.end method

.method public getInterfacesReference()Lcom/reandroid/dex/reference/TypeListReference;
    .locals 0

    iget-object p0, p0, Lcom/reandroid/dex/id/ClassId;->interfaces:Lcom/reandroid/dex/reference/TypeListReference;

    return-object p0
.end method

.method public bridge synthetic getKey()Lcom/reandroid/dex/key/Key;
    .locals 0

    invoke-virtual {p0}, Lcom/reandroid/dex/id/ClassId;->getKey()Lcom/reandroid/dex/key/TypeKey;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic getKey()Lcom/reandroid/dex/key/ProgramKey;
    .locals 0

    invoke-virtual {p0}, Lcom/reandroid/dex/id/ClassId;->getKey()Lcom/reandroid/dex/key/TypeKey;

    move-result-object p0

    return-object p0
.end method

.method public getKey()Lcom/reandroid/dex/key/TypeKey;
    .locals 1

    invoke-virtual {p0}, Lcom/reandroid/dex/id/ClassId;->getId()Lcom/reandroid/dex/id/TypeId;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/reandroid/dex/id/TypeId;->getKey()Lcom/reandroid/dex/key/TypeKey;

    move-result-object v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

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

    invoke-virtual {p0}, Lcom/reandroid/dex/id/ClassId;->getId()Lcom/reandroid/dex/id/TypeId;

    move-result-object p0

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Lcom/reandroid/dex/id/TypeId;->getName()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public getOrCreateClassData()Lcom/reandroid/dex/data/ClassData;
    .locals 1

    invoke-virtual {p0}, Lcom/reandroid/dex/id/ClassId;->getClassData()Lcom/reandroid/dex/data/ClassData;

    move-result-object v0

    if-eqz v0, :cond_0

    return-object v0

    :cond_0
    sget-object v0, Lcom/reandroid/dex/sections/SectionType;->CLASS_DATA:Lcom/reandroid/dex/sections/SectionType;

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/id/ClassId;->getOrCreateSection(Lcom/reandroid/dex/sections/SectionType;)Lcom/reandroid/dex/sections/Section;

    move-result-object v0

    invoke-virtual {v0}, Lcom/reandroid/dex/sections/Section;->createItem()Lcom/reandroid/dex/common/SectionItem;

    move-result-object v0

    check-cast v0, Lcom/reandroid/dex/data/ClassData;

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/id/ClassId;->setClassData(Lcom/reandroid/dex/data/ClassData;)V

    return-object v0
.end method

.method public getOrCreateUniqueAnnotationsDirectory()Lcom/reandroid/dex/data/AnnotationsDirectory;
    .locals 1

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

    sget-object p0, Lcom/reandroid/dex/sections/SectionType;->CLASS_ID:Lcom/reandroid/dex/sections/SectionType;

    return-object p0
.end method

.method public getSourceFileName()Ljava/lang/String;
    .locals 0

    invoke-virtual {p0}, Lcom/reandroid/dex/id/ClassId;->getSourceFileReference()Lcom/reandroid/dex/id/SourceFile;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/id/SourceFile;->getString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getSourceFileReference()Lcom/reandroid/dex/id/SourceFile;
    .locals 0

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

    invoke-virtual {p0}, Lcom/reandroid/dex/id/ClassId;->getClassData()Lcom/reandroid/dex/data/ClassData;

    move-result-object p0

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Lcom/reandroid/dex/data/ClassData;->getStaticFields()Ljava/util/Iterator;

    move-result-object p0

    return-object p0

    :cond_0
    invoke-static {}, Lcom/reandroid/utils/collection/EmptyIterator;->of()Lcom/reandroid/utils/collection/EmptyIterator;

    move-result-object p0

    return-object p0
.end method

.method public getStaticFieldsCount()I
    .locals 0

    invoke-virtual {p0}, Lcom/reandroid/dex/id/ClassId;->getClassData()Lcom/reandroid/dex/data/ClassData;

    move-result-object p0

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Lcom/reandroid/dex/data/ClassData;->getStaticFieldsCount()I

    move-result p0

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public getStaticValues()Lcom/reandroid/dex/key/ArrayValueKey;
    .locals 0

    iget-object p0, p0, Lcom/reandroid/dex/id/ClassId;->staticValues:Lcom/reandroid/dex/reference/DataItemIndirectReference;

    invoke-virtual {p0}, Lcom/reandroid/dex/reference/DataItemIndirectReference;->getKey()Lcom/reandroid/dex/key/Key;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/key/ArrayValueKey;

    return-object p0
.end method

.method public getStaticValuesEncodedArray()Lcom/reandroid/dex/data/EncodedArray;
    .locals 1

    iget-object v0, p0, Lcom/reandroid/dex/id/ClassId;->staticValues:Lcom/reandroid/dex/reference/DataItemIndirectReference;

    invoke-virtual {v0}, Lcom/reandroid/dex/reference/DataItemIndirectReference;->getItem()Lcom/reandroid/dex/data/DataItem;

    move-result-object v0

    check-cast v0, Lcom/reandroid/dex/data/EncodedArray;

    if-eqz v0, :cond_0

    invoke-virtual {v0, p0}, Lcom/reandroid/dex/data/EncodedArray;->addUniqueUser(Lcom/reandroid/arsc/base/Block;)V

    :cond_0
    return-object v0
.end method

.method public getSuperClassId()Lcom/reandroid/dex/id/SuperClassId;
    .locals 0

    iget-object p0, p0, Lcom/reandroid/dex/id/ClassId;->superClassId:Lcom/reandroid/dex/id/SuperClassId;

    return-object p0
.end method

.method public getSuperClassKey()Lcom/reandroid/dex/key/TypeKey;
    .locals 0

    invoke-virtual {p0}, Lcom/reandroid/dex/id/ClassId;->getSuperClassId()Lcom/reandroid/dex/id/SuperClassId;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/id/SuperClassId;->getKey()Lcom/reandroid/dex/key/TypeKey;

    move-result-object p0

    return-object p0
.end method

.method public getSuperClassType()Lcom/reandroid/dex/id/TypeId;
    .locals 0

    invoke-virtual {p0}, Lcom/reandroid/dex/id/ClassId;->getSuperClassId()Lcom/reandroid/dex/id/SuperClassId;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/id/SuperClassId;->getItem()Lcom/reandroid/dex/id/IdItem;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/id/TypeId;

    return-object p0
.end method

.method public getUniqueAnnotationsDirectory()Lcom/reandroid/dex/data/AnnotationsDirectory;
    .locals 1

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

    invoke-virtual {p0}, Lcom/reandroid/dex/id/ClassId;->getClassData()Lcom/reandroid/dex/data/ClassData;

    move-result-object p0

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Lcom/reandroid/dex/data/ClassData;->getVirtualMethods()Ljava/util/Iterator;

    move-result-object p0

    return-object p0

    :cond_0
    invoke-static {}, Lcom/reandroid/utils/collection/EmptyIterator;->of()Lcom/reandroid/utils/collection/EmptyIterator;

    move-result-object p0

    return-object p0
.end method

.method public getVirtualMethodsCount()I
    .locals 0

    invoke-virtual {p0}, Lcom/reandroid/dex/id/ClassId;->getClassData()Lcom/reandroid/dex/data/ClassData;

    move-result-object p0

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Lcom/reandroid/dex/data/ClassData;->getVirtualMethodsCount()I

    move-result p0

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public hasAnnotations()Z
    .locals 1

    invoke-virtual {p0}, Lcom/reandroid/dex/id/ClassId;->getAnnotationsDirectory()Lcom/reandroid/dex/data/AnnotationsDirectory;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {v0, p0}, Lcom/reandroid/dex/data/AnnotationsDirectory;->contains(Lcom/reandroid/dex/common/DefIndex;)Z

    move-result p0

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public hasDirectMethods()Z
    .locals 0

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

    new-instance v0, Lcom/reandroid/utils/collection/ArrayCollection;

    const/16 v1, 0xc8

    invoke-direct {v0, v1}, Lcom/reandroid/utils/collection/ArrayCollection;-><init>(I)V

    iget-object v1, p0, Lcom/reandroid/dex/id/ClassId;->classTypeId:Lcom/reandroid/dex/id/ClassTypeId;

    invoke-virtual {v1}, Lcom/reandroid/dex/id/ClassTypeId;->getItem()Lcom/reandroid/dex/id/IdItem;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/reandroid/utils/collection/ArrayCollection;->add(Ljava/lang/Object;)Z

    iget-object v1, p0, Lcom/reandroid/dex/id/ClassId;->superClassId:Lcom/reandroid/dex/id/SuperClassId;

    invoke-virtual {v1}, Lcom/reandroid/dex/id/SuperClassId;->getItem()Lcom/reandroid/dex/id/IdItem;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/reandroid/utils/collection/ArrayCollection;->add(Ljava/lang/Object;)Z

    iget-object v1, p0, Lcom/reandroid/dex/id/ClassId;->sourceFile:Lcom/reandroid/dex/id/SourceFile;

    invoke-virtual {v1}, Lcom/reandroid/dex/id/SourceFile;->getItem()Lcom/reandroid/dex/id/IdItem;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/reandroid/utils/collection/ArrayCollection;->add(Ljava/lang/Object;)Z

    iget-object v1, p0, Lcom/reandroid/dex/id/ClassId;->interfaces:Lcom/reandroid/dex/reference/TypeListReference;

    invoke-virtual {v1}, Lcom/reandroid/dex/reference/TypeListReference;->iterator()Ljava/util/Iterator;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/reandroid/utils/collection/ArrayCollection;->addAll(Ljava/util/Iterator;)V

    invoke-virtual {p0}, Lcom/reandroid/dex/id/ClassId;->getAnnotationsDirectory()Lcom/reandroid/dex/data/AnnotationsDirectory;

    move-result-object v1

    if-eqz v1, :cond_0

    invoke-virtual {v1}, Lcom/reandroid/dex/data/AnnotationsDirectory;->usedIds()Ljava/util/Iterator;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/reandroid/utils/collection/ArrayCollection;->addAll(Ljava/util/Iterator;)V

    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/dex/id/ClassId;->getClassData()Lcom/reandroid/dex/data/ClassData;

    move-result-object v1

    if-eqz v1, :cond_1

    invoke-virtual {v1}, Lcom/reandroid/dex/data/ClassData;->usedIds()Ljava/util/Iterator;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/reandroid/utils/collection/ArrayCollection;->addAll(Ljava/util/Iterator;)V

    :cond_1
    invoke-virtual {p0}, Lcom/reandroid/dex/id/ClassId;->getStaticValuesEncodedArray()Lcom/reandroid/dex/data/EncodedArray;

    move-result-object p0

    if-eqz p0, :cond_2

    invoke-virtual {p0}, Lcom/reandroid/dex/data/EncodedArray;->usedIds()Ljava/util/Iterator;

    move-result-object p0

    invoke-virtual {v0, p0}, Lcom/reandroid/utils/collection/ArrayCollection;->addAll(Ljava/util/Iterator;)V

    :cond_2
    invoke-virtual {v0}, Lcom/reandroid/utils/collection/ArrayCollection;->size()I

    move-result p0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, p0, :cond_3

    invoke-virtual {v0, v1}, Lcom/reandroid/utils/collection/ArrayCollection;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/reandroid/dex/id/IdItem;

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

    iget-object v0, p0, Lcom/reandroid/dex/id/ClassId;->accessFlagValue:Lcom/reandroid/arsc/item/IndirectInteger;

    iget-object v1, p1, Lcom/reandroid/dex/id/ClassId;->accessFlagValue:Lcom/reandroid/arsc/item/IndirectInteger;

    invoke-virtual {v1}, Lcom/reandroid/arsc/item/IndirectInteger;->get()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/reandroid/arsc/item/IndirectInteger;->set(I)V

    iget-object v0, p0, Lcom/reandroid/dex/id/ClassId;->superClassId:Lcom/reandroid/dex/id/SuperClassId;

    iget-object v1, p1, Lcom/reandroid/dex/id/ClassId;->superClassId:Lcom/reandroid/dex/id/SuperClassId;

    invoke-virtual {v1}, Lcom/reandroid/dex/id/SuperClassId;->getKey()Lcom/reandroid/dex/key/TypeKey;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/reandroid/dex/id/SuperClassId;->setKey(Lcom/reandroid/dex/key/Key;)V

    iget-object v0, p0, Lcom/reandroid/dex/id/ClassId;->sourceFile:Lcom/reandroid/dex/id/SourceFile;

    iget-object v1, p1, Lcom/reandroid/dex/id/ClassId;->sourceFile:Lcom/reandroid/dex/id/SourceFile;

    invoke-virtual {v1}, Lcom/reandroid/dex/id/SourceFile;->getKey()Lcom/reandroid/dex/key/StringKey;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/reandroid/dex/id/SourceFile;->setKey(Lcom/reandroid/dex/key/Key;)V

    iget-object v0, p0, Lcom/reandroid/dex/id/ClassId;->interfaces:Lcom/reandroid/dex/reference/TypeListReference;

    iget-object v1, p1, Lcom/reandroid/dex/id/ClassId;->interfaces:Lcom/reandroid/dex/reference/TypeListReference;

    invoke-virtual {v1}, Lcom/reandroid/dex/reference/TypeListReference;->getKey()Lcom/reandroid/dex/key/TypeListKey;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/reandroid/dex/reference/TypeListReference;->setKey(Lcom/reandroid/dex/key/Key;)V

    iget-object v0, p0, Lcom/reandroid/dex/id/ClassId;->annotationsDirectory:Lcom/reandroid/dex/reference/DataItemIndirectReference;

    iget-object v1, p1, Lcom/reandroid/dex/id/ClassId;->annotationsDirectory:Lcom/reandroid/dex/reference/DataItemIndirectReference;

    invoke-virtual {v1}, Lcom/reandroid/dex/reference/DataItemIndirectReference;->getKey()Lcom/reandroid/dex/key/Key;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/reandroid/dex/reference/DataItemIndirectReference;->setKey(Lcom/reandroid/dex/key/Key;)V

    invoke-virtual {p1}, Lcom/reandroid/dex/id/ClassId;->getStaticValuesEncodedArray()Lcom/reandroid/dex/data/EncodedArray;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v1, p0, Lcom/reandroid/dex/id/ClassId;->staticValues:Lcom/reandroid/dex/reference/DataItemIndirectReference;

    invoke-virtual {v1}, Lcom/reandroid/dex/reference/DataItemIndirectReference;->getOrCreate()Lcom/reandroid/dex/data/DataItem;

    move-result-object v1

    check-cast v1, Lcom/reandroid/dex/data/EncodedArray;

    invoke-virtual {v1, v0}, Lcom/reandroid/dex/data/EncodedArray;->merge(Lcom/reandroid/dex/data/EncodedArray;)V

    :cond_0
    invoke-virtual {p1}, Lcom/reandroid/dex/id/ClassId;->getClassData()Lcom/reandroid/dex/data/ClassData;

    move-result-object p1

    if-eqz p1, :cond_1

    invoke-virtual {p0}, Lcom/reandroid/dex/id/ClassId;->getOrCreateClassData()Lcom/reandroid/dex/data/ClassData;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/data/ClassData;->merge(Lcom/reandroid/dex/data/ClassData;)V

    :cond_1
    return-void
.end method

.method public refresh()V
    .locals 1

    iget-object v0, p0, Lcom/reandroid/dex/id/ClassId;->annotationsDirectory:Lcom/reandroid/dex/reference/DataItemIndirectReference;

    invoke-virtual {v0, p0}, Lcom/reandroid/dex/reference/DataItemIndirectReference;->addUniqueUser(Lcom/reandroid/arsc/base/Block;)V

    iget-object v0, p0, Lcom/reandroid/dex/id/ClassId;->classData:Lcom/reandroid/dex/reference/DataItemIndirectReference;

    invoke-virtual {v0, p0}, Lcom/reandroid/dex/reference/DataItemIndirectReference;->addUniqueUser(Lcom/reandroid/arsc/base/Block;)V

    iget-object v0, p0, Lcom/reandroid/dex/id/ClassId;->staticValues:Lcom/reandroid/dex/reference/DataItemIndirectReference;

    invoke-virtual {v0, p0}, Lcom/reandroid/dex/reference/DataItemIndirectReference;->addUniqueUser(Lcom/reandroid/arsc/base/Block;)V

    iget-object v0, p0, Lcom/reandroid/dex/id/ClassId;->classTypeId:Lcom/reandroid/dex/id/ClassTypeId;

    invoke-virtual {v0}, Lcom/reandroid/dex/id/ClassTypeId;->refresh()V

    iget-object v0, p0, Lcom/reandroid/dex/id/ClassId;->superClassId:Lcom/reandroid/dex/id/SuperClassId;

    invoke-virtual {v0}, Lcom/reandroid/dex/id/SuperClassId;->refresh()V

    iget-object v0, p0, Lcom/reandroid/dex/id/ClassId;->interfaces:Lcom/reandroid/dex/reference/TypeListReference;

    invoke-virtual {v0}, Lcom/reandroid/dex/reference/TypeListReference;->refresh()V

    iget-object v0, p0, Lcom/reandroid/dex/id/ClassId;->sourceFile:Lcom/reandroid/dex/id/SourceFile;

    invoke-virtual {v0}, Lcom/reandroid/dex/id/SourceFile;->refresh()V

    iget-object v0, p0, Lcom/reandroid/dex/id/ClassId;->annotationsDirectory:Lcom/reandroid/dex/reference/DataItemIndirectReference;

    invoke-virtual {v0}, Lcom/reandroid/dex/reference/DataItemIndirectReference;->refresh()V

    iget-object v0, p0, Lcom/reandroid/dex/id/ClassId;->classData:Lcom/reandroid/dex/reference/DataItemIndirectReference;

    invoke-virtual {v0}, Lcom/reandroid/dex/reference/DataItemIndirectReference;->refresh()V

    iget-object p0, p0, Lcom/reandroid/dex/id/ClassId;->staticValues:Lcom/reandroid/dex/reference/DataItemIndirectReference;

    invoke-virtual {p0}, Lcom/reandroid/dex/reference/DataItemIndirectReference;->refresh()V

    return-void
.end method

.method public removeSelf()V
    .locals 1

    invoke-super {p0}, Lcom/reandroid/dex/id/IdItem;->removeSelf()V

    iget-object v0, p0, Lcom/reandroid/dex/id/ClassId;->classTypeId:Lcom/reandroid/dex/id/ClassTypeId;

    invoke-virtual {v0}, Lcom/reandroid/dex/id/ClassTypeId;->unlink()V

    iget-object v0, p0, Lcom/reandroid/dex/id/ClassId;->superClassId:Lcom/reandroid/dex/id/SuperClassId;

    invoke-virtual {v0}, Lcom/reandroid/dex/id/SuperClassId;->unlink()V

    iget-object v0, p0, Lcom/reandroid/dex/id/ClassId;->sourceFile:Lcom/reandroid/dex/id/SourceFile;

    invoke-virtual {v0}, Lcom/reandroid/dex/id/SourceFile;->unlink()V

    iget-object v0, p0, Lcom/reandroid/dex/id/ClassId;->classData:Lcom/reandroid/dex/reference/DataItemIndirectReference;

    invoke-virtual {v0}, Lcom/reandroid/dex/reference/DataItemIndirectReference;->unlink()V

    iget-object v0, p0, Lcom/reandroid/dex/id/ClassId;->annotationsDirectory:Lcom/reandroid/dex/reference/DataItemIndirectReference;

    invoke-virtual {v0}, Lcom/reandroid/dex/reference/DataItemIndirectReference;->unlink()V

    iget-object p0, p0, Lcom/reandroid/dex/id/ClassId;->staticValues:Lcom/reandroid/dex/reference/DataItemIndirectReference;

    invoke-virtual {p0}, Lcom/reandroid/dex/reference/DataItemIndirectReference;->unlink()V

    return-void
.end method

.method public replaceKeys(Lcom/reandroid/dex/key/Key;Lcom/reandroid/dex/key/Key;)V
    .locals 1

    iget-object v0, p0, Lcom/reandroid/dex/id/ClassId;->classTypeId:Lcom/reandroid/dex/id/ClassTypeId;

    invoke-virtual {v0, p1, p2}, Lcom/reandroid/dex/id/ClassTypeId;->replaceKeys(Lcom/reandroid/dex/key/Key;Lcom/reandroid/dex/key/Key;)V

    iget-object v0, p0, Lcom/reandroid/dex/id/ClassId;->superClassId:Lcom/reandroid/dex/id/SuperClassId;

    invoke-virtual {v0, p1, p2}, Lcom/reandroid/dex/id/SuperClassId;->replaceKeys(Lcom/reandroid/dex/key/Key;Lcom/reandroid/dex/key/Key;)V

    invoke-virtual {p0}, Lcom/reandroid/dex/id/ClassId;->getAnnotationsDirectory()Lcom/reandroid/dex/data/AnnotationsDirectory;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/reandroid/dex/id/ClassId;->getUniqueAnnotationsDirectory()Lcom/reandroid/dex/data/AnnotationsDirectory;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lcom/reandroid/dex/data/AnnotationsDirectory;->replaceKeys(Lcom/reandroid/dex/key/Key;Lcom/reandroid/dex/key/Key;)V

    :cond_0
    iget-object v0, p0, Lcom/reandroid/dex/id/ClassId;->interfaces:Lcom/reandroid/dex/reference/TypeListReference;

    invoke-virtual {v0, p1, p2}, Lcom/reandroid/dex/reference/TypeListReference;->replaceKeys(Lcom/reandroid/dex/key/Key;Lcom/reandroid/dex/key/Key;)V

    invoke-virtual {p0}, Lcom/reandroid/dex/id/ClassId;->getClassData()Lcom/reandroid/dex/data/ClassData;

    move-result-object p0

    if-eqz p0, :cond_1

    invoke-virtual {p0, p1, p2}, Lcom/reandroid/dex/data/ClassData;->replaceKeys(Lcom/reandroid/dex/key/Key;Lcom/reandroid/dex/key/Key;)V

    :cond_1
    return-void
.end method

.method public setAccessFlagsValue(I)V
    .locals 0

    iget-object p0, p0, Lcom/reandroid/dex/id/ClassId;->accessFlagValue:Lcom/reandroid/arsc/item/IndirectInteger;

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/item/IndirectInteger;->set(I)V

    return-void
.end method

.method public setAnnotation(Lcom/reandroid/dex/key/AnnotationSetKey;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/reandroid/dex/id/ClassId;->writeAnnotation(Lcom/reandroid/dex/key/AnnotationSetKey;)V

    return-void
.end method

.method public setAnnotationsDirectory(Lcom/reandroid/dex/data/AnnotationsDirectory;)V
    .locals 0

    iget-object p0, p0, Lcom/reandroid/dex/id/ClassId;->annotationsDirectory:Lcom/reandroid/dex/reference/DataItemIndirectReference;

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/reference/DataItemIndirectReference;->setItem(Lcom/reandroid/dex/data/DataItem;)V

    return-void
.end method

.method public setClassData(Lcom/reandroid/dex/data/ClassData;)V
    .locals 1

    iget-object v0, p0, Lcom/reandroid/dex/id/ClassId;->classData:Lcom/reandroid/dex/reference/DataItemIndirectReference;

    invoke-virtual {v0, p1}, Lcom/reandroid/dex/reference/DataItemIndirectReference;->setItem(Lcom/reandroid/dex/data/DataItem;)V

    invoke-direct {p0, p1}, Lcom/reandroid/dex/id/ClassId;->linkClassData(Lcom/reandroid/dex/data/ClassData;)V

    return-void
.end method

.method public setId(Lcom/reandroid/dex/id/TypeId;)V
    .locals 0

    iget-object p0, p0, Lcom/reandroid/dex/id/ClassId;->classTypeId:Lcom/reandroid/dex/id/ClassTypeId;

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/id/ClassTypeId;->setItem(Lcom/reandroid/dex/id/IdItem;)V

    return-void
.end method

.method public setInterfaces(Lcom/reandroid/dex/key/TypeListKey;)V
    .locals 0

    iget-object p0, p0, Lcom/reandroid/dex/id/ClassId;->interfaces:Lcom/reandroid/dex/reference/TypeListReference;

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/reference/TypeListReference;->setKey(Lcom/reandroid/dex/key/Key;)V

    return-void
.end method

.method public setKey(Lcom/reandroid/dex/key/Key;)V
    .locals 2

    invoke-virtual {p0}, Lcom/reandroid/dex/id/ClassId;->getKey()Lcom/reandroid/dex/key/TypeKey;

    move-result-object v0

    invoke-static {v0, p1}, Lcom/reandroid/utils/ObjectsUtil;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    return-void

    :cond_0
    iget-object v1, p0, Lcom/reandroid/dex/id/ClassId;->classTypeId:Lcom/reandroid/dex/id/ClassTypeId;

    invoke-virtual {v1, p1}, Lcom/reandroid/dex/id/ClassTypeId;->setKey(Lcom/reandroid/dex/key/Key;)V

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/id/ClassId;->keyChanged(Lcom/reandroid/dex/key/Key;)V

    return-void
.end method

.method public setName(Ljava/lang/String;)V
    .locals 1
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    new-instance v0, Lcom/reandroid/dex/key/TypeKey;

    invoke-direct {v0, p1}, Lcom/reandroid/dex/key/TypeKey;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/id/ClassId;->setKey(Lcom/reandroid/dex/key/Key;)V

    return-void
.end method

.method public setSourceFile(Ljava/lang/String;)V
    .locals 0

    invoke-virtual {p0}, Lcom/reandroid/dex/id/ClassId;->getSourceFileReference()Lcom/reandroid/dex/id/SourceFile;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/id/SourceFile;->setString(Ljava/lang/String;)V

    return-void
.end method

.method public setStaticValues(Lcom/reandroid/dex/data/EncodedArray;)V
    .locals 0

    iget-object p0, p0, Lcom/reandroid/dex/id/ClassId;->staticValues:Lcom/reandroid/dex/reference/DataItemIndirectReference;

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/reference/DataItemIndirectReference;->setItem(Lcom/reandroid/dex/data/DataItem;)V

    return-void
.end method

.method public setStaticValues(Lcom/reandroid/dex/key/ArrayValueKey;)V
    .locals 1

    iget-object v0, p0, Lcom/reandroid/dex/id/ClassId;->staticValues:Lcom/reandroid/dex/reference/DataItemIndirectReference;

    invoke-virtual {v0, p1}, Lcom/reandroid/dex/reference/DataItemIndirectReference;->setKey(Lcom/reandroid/dex/key/Key;)V

    iget-object p1, p0, Lcom/reandroid/dex/id/ClassId;->staticValues:Lcom/reandroid/dex/reference/DataItemIndirectReference;

    invoke-virtual {p1, p0}, Lcom/reandroid/dex/reference/DataItemIndirectReference;->addUniqueUser(Lcom/reandroid/arsc/base/Block;)V

    return-void
.end method

.method public setSuperClass(Lcom/reandroid/dex/key/TypeKey;)V
    .locals 0

    iget-object p0, p0, Lcom/reandroid/dex/id/ClassId;->superClassId:Lcom/reandroid/dex/id/SuperClassId;

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/id/SuperClassId;->setKey(Lcom/reandroid/dex/key/Key;)V

    return-void
.end method

.method public toSmali()Lcom/reandroid/dex/smali/model/SmaliClass;
    .locals 3

    new-instance v0, Lcom/reandroid/dex/smali/model/SmaliClass;

    invoke-direct {v0}, Lcom/reandroid/dex/smali/model/SmaliClass;-><init>()V

    invoke-virtual {p0}, Lcom/reandroid/dex/id/ClassId;->getKey()Lcom/reandroid/dex/key/TypeKey;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/reandroid/dex/smali/model/SmaliClass;->setKey(Lcom/reandroid/dex/key/TypeKey;)V

    invoke-virtual {p0}, Lcom/reandroid/dex/id/ClassId;->getAccessFlags()Ljava/util/Iterator;

    move-result-object v1

    const-class v2, Lcom/reandroid/dex/common/AccessFlag;

    invoke-static {v1, v2}, Lcom/reandroid/utils/collection/InstanceIterator;->of(Ljava/util/Iterator;Ljava/lang/Class;)Ljava/util/Iterator;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/reandroid/dex/smali/model/SmaliClass;->setAccessFlags(Ljava/util/Iterator;)V

    invoke-virtual {p0}, Lcom/reandroid/dex/id/ClassId;->getSuperClassKey()Lcom/reandroid/dex/key/TypeKey;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/reandroid/dex/smali/model/SmaliClass;->setSuperClass(Lcom/reandroid/dex/key/TypeKey;)V

    invoke-virtual {p0}, Lcom/reandroid/dex/id/ClassId;->getSourceFileReference()Lcom/reandroid/dex/id/SourceFile;

    move-result-object v1

    invoke-virtual {v1}, Lcom/reandroid/dex/id/SourceFile;->getKey()Lcom/reandroid/dex/key/StringKey;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/reandroid/dex/smali/model/SmaliClass;->setSourceFile(Lcom/reandroid/dex/key/StringKey;)V

    invoke-virtual {p0}, Lcom/reandroid/dex/id/ClassId;->getInterfacesReference()Lcom/reandroid/dex/reference/TypeListReference;

    move-result-object v1

    invoke-virtual {v1}, Lcom/reandroid/dex/reference/TypeListReference;->getKey()Lcom/reandroid/dex/key/TypeListKey;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/reandroid/dex/smali/model/SmaliClass;->setInterfaces(Lcom/reandroid/dex/key/TypeListKey;)V

    invoke-virtual {p0}, Lcom/reandroid/dex/id/ClassId;->getAnnotation()Lcom/reandroid/dex/key/AnnotationSetKey;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/reandroid/dex/smali/model/SmaliClass;->setAnnotation(Lcom/reandroid/dex/key/AnnotationSetKey;)V

    invoke-virtual {p0}, Lcom/reandroid/dex/id/ClassId;->getClassData()Lcom/reandroid/dex/data/ClassData;

    move-result-object p0

    if-eqz p0, :cond_0

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/data/ClassData;->toSmali(Lcom/reandroid/dex/smali/model/SmaliClass;)V

    :cond_0
    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    invoke-virtual {p0}, Lcom/reandroid/dex/id/ClassId;->isReading()Z

    move-result v0

    if-eqz v0, :cond_0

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

    invoke-virtual {p0}, Lcom/reandroid/dex/id/ClassId;->getKey()Lcom/reandroid/dex/key/TypeKey;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3

    invoke-virtual {p0}, Lcom/reandroid/dex/id/ClassId;->getSuperClassKey()Lcom/reandroid/dex/key/TypeKey;

    move-result-object v1

    invoke-virtual {v1, p1}, Lcom/reandroid/dex/key/TypeKey;->uses(Lcom/reandroid/dex/key/Key;)Z

    move-result v1

    const/4 v2, 0x1

    if-eqz v1, :cond_0

    return v2

    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/dex/id/ClassId;->getInterfacesKey()Lcom/reandroid/dex/key/TypeListKey;

    move-result-object v1

    invoke-virtual {v1, p1}, Lcom/reandroid/dex/key/TypeListKey;->uses(Lcom/reandroid/dex/key/Key;)Z

    move-result v1

    if-eqz v1, :cond_1

    return v2

    :cond_1
    invoke-virtual {p0}, Lcom/reandroid/dex/id/ClassId;->getAnnotationsDirectory()Lcom/reandroid/dex/data/AnnotationsDirectory;

    move-result-object v1

    if-eqz v1, :cond_2

    invoke-virtual {v1, p1}, Lcom/reandroid/dex/data/AnnotationsDirectory;->uses(Lcom/reandroid/dex/key/Key;)Z

    move-result v1

    if-eqz v1, :cond_2

    return v2

    :cond_2
    invoke-virtual {p0}, Lcom/reandroid/dex/id/ClassId;->getClassData()Lcom/reandroid/dex/data/ClassData;

    move-result-object p0

    if-eqz p0, :cond_3

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/data/ClassData;->uses(Lcom/reandroid/dex/key/Key;)Z

    move-result p0

    if-eqz p0, :cond_3

    return v2

    :cond_3
    return v0
.end method
