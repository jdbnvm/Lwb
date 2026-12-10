.class public Lcom/reandroid/dex/model/RClassParent;
.super Lcom/reandroid/dex/model/DexClass;


# static fields
.field private static final SIMPLE_NAME_PREFIX:Ljava/lang/String; = "R"


# instance fields
.field private final mMembers:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/reandroid/dex/model/RClass;",
            ">;"
        }
    .end annotation
.end field

.field private final mPackageBlocks:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Lcom/reandroid/arsc/chunk/PackageBlock;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lcom/reandroid/dex/model/DexLayout;Lcom/reandroid/dex/id/ClassId;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/reandroid/dex/model/DexClass;-><init>(Lcom/reandroid/dex/model/DexLayout;Lcom/reandroid/dex/id/ClassId;)V

    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    iput-object p1, p0, Lcom/reandroid/dex/model/RClassParent;->mMembers:Ljava/util/Map;

    new-instance p1, Ljava/util/HashSet;

    invoke-direct {p1}, Ljava/util/HashSet;-><init>()V

    iput-object p1, p0, Lcom/reandroid/dex/model/RClassParent;->mPackageBlocks:Ljava/util/Set;

    return-void
.end method

.method private getEntry(I)Lcom/reandroid/arsc/model/ResourceEntry;
    .locals 1

    iget-object p0, p0, Lcom/reandroid/dex/model/RClassParent;->mPackageBlocks:Ljava/util/Set;

    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/arsc/chunk/PackageBlock;

    invoke-virtual {v0, p1}, Lcom/reandroid/arsc/chunk/PackageBlock;->getResource(I)Lcom/reandroid/arsc/model/ResourceEntry;

    move-result-object v0

    if-eqz v0, :cond_0

    return-object v0

    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method static isRParentClassName(Lcom/reandroid/dex/id/ClassId;)Z
    .locals 0

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Lcom/reandroid/dex/id/ClassId;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/reandroid/dex/model/RClassParent;->isRParentClassName(Ljava/lang/String;)Z

    move-result p0

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method static isRParentClassName(Ljava/lang/String;)Z
    .locals 1

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    const-string v0, "R"

    invoke-static {p0}, Lcom/reandroid/dex/common/DexUtils;->getSimpleName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method private load(Lcom/reandroid/arsc/model/ResourceEntry;)Lcom/reandroid/dex/model/RField;
    .locals 1

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Lcom/reandroid/arsc/model/ResourceEntry;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {p1}, Lcom/reandroid/arsc/model/ResourceEntry;->getType()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/model/RClassParent;->getOrCreateMember(Ljava/lang/String;)Lcom/reandroid/dex/model/RClass;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/model/RClass;->load(Lcom/reandroid/arsc/model/ResourceEntry;)Lcom/reandroid/dex/model/RField;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public static serializePublicXml(Ljava/util/Collection;Lorg/xmlpull/v1/XmlSerializer;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "Lcom/reandroid/dex/model/RField;",
            ">;",
            "Lorg/xmlpull/v1/XmlSerializer;",
            ")V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const-string v0, "utf-8"

    const/4 v1, 0x0

    invoke-interface {p1, v0, v1}, Lorg/xmlpull/v1/XmlSerializer;->startDocument(Ljava/lang/String;Ljava/lang/Boolean;)V

    const-string v0, "\n"

    invoke-interface {p1, v0}, Lorg/xmlpull/v1/XmlSerializer;->text(Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    sget-object v2, Lcom/reandroid/arsc/chunk/PackageBlock;->TAG_resources:Ljava/lang/String;

    invoke-interface {p1, v1, v2}, Lorg/xmlpull/v1/XmlSerializer;->startTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    new-instance v2, Lcom/reandroid/utils/collection/ArrayCollection;

    invoke-direct {v2}, Lcom/reandroid/utils/collection/ArrayCollection;-><init>()V

    invoke-interface {v2, p0}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    invoke-static {}, Lcom/reandroid/utils/CompareUtil;->getComparableComparator()Ljava/util/Comparator;

    move-result-object p0

    invoke-interface {v2, p0}, Ljava/util/List;->sort(Ljava/util/Comparator;)V

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/reandroid/dex/model/RField;

    invoke-virtual {v2, p1}, Lcom/reandroid/dex/model/RField;->serializePublicXml(Lorg/xmlpull/v1/XmlSerializer;)V

    goto :goto_0

    :cond_0
    invoke-interface {p1, v0}, Lorg/xmlpull/v1/XmlSerializer;->text(Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    sget-object p0, Lcom/reandroid/arsc/chunk/PackageBlock;->TAG_resources:Ljava/lang/String;

    invoke-interface {p1, v1, p0}, Lorg/xmlpull/v1/XmlSerializer;->endTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    invoke-interface {p1}, Lorg/xmlpull/v1/XmlSerializer;->endDocument()V

    invoke-interface {p1}, Lorg/xmlpull/v1/XmlSerializer;->flush()V

    invoke-static {p1}, Lcom/reandroid/utils/io/IOUtil;->close(Ljava/lang/Object;)V

    return-void
.end method


# virtual methods
.method public addMemberAnnotation(Ljava/lang/String;)V
    .locals 0

    invoke-static {p0}, Lcom/reandroid/dex/dalvik/DalvikMemberClass;->getOrCreate(Lcom/reandroid/dex/program/AnnotatedProgram;)Lcom/reandroid/dex/dalvik/DalvikMemberClass;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/dalvik/DalvikMemberClass;->addSimpleName(Ljava/lang/String;)V

    return-void
.end method

.method public getOrCreateMember(Ljava/lang/String;)Lcom/reandroid/dex/model/RClass;
    .locals 3

    invoke-virtual {p0}, Lcom/reandroid/dex/model/RClassParent;->getKey()Lcom/reandroid/dex/key/TypeKey;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/reandroid/dex/key/TypeKey;->createInnerClass(Ljava/lang/String;)Lcom/reandroid/dex/key/TypeKey;

    move-result-object v0

    iget-object v1, p0, Lcom/reandroid/dex/model/RClassParent;->mMembers:Ljava/util/Map;

    invoke-virtual {v0}, Lcom/reandroid/dex/key/TypeKey;->getTypeName()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/reandroid/dex/model/RClass;

    if-eqz v1, :cond_0

    return-object v1

    :cond_0
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/model/RClassParent;->addMemberAnnotation(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/reandroid/dex/model/RClassParent;->getDexLayout()Lcom/reandroid/dex/model/DexLayout;

    move-result-object p1

    invoke-virtual {p1, v0}, Lcom/reandroid/dex/model/DexLayout;->getOrCreateClassId(Lcom/reandroid/dex/key/TypeKey;)Lcom/reandroid/dex/id/ClassId;

    move-result-object p1

    new-instance v1, Lcom/reandroid/dex/model/RClass;

    invoke-virtual {p0}, Lcom/reandroid/dex/model/RClassParent;->getDexLayout()Lcom/reandroid/dex/model/DexLayout;

    move-result-object v2

    invoke-direct {v1, v2, p1}, Lcom/reandroid/dex/model/RClass;-><init>(Lcom/reandroid/dex/model/DexLayout;Lcom/reandroid/dex/id/ClassId;)V

    iget-object p0, p0, Lcom/reandroid/dex/model/RClassParent;->mMembers:Ljava/util/Map;

    invoke-virtual {v0}, Lcom/reandroid/dex/key/TypeKey;->getTypeName()Ljava/lang/String;

    move-result-object p1

    invoke-interface {p0, p1, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {v1}, Lcom/reandroid/dex/model/RClass;->initialize()V

    return-object v1
.end method

.method public getRField(I)Lcom/reandroid/dex/model/RField;
    .locals 0

    invoke-direct {p0, p1}, Lcom/reandroid/dex/model/RClassParent;->getEntry(I)Lcom/reandroid/arsc/model/ResourceEntry;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/reandroid/dex/model/RClassParent;->load(Lcom/reandroid/arsc/model/ResourceEntry;)Lcom/reandroid/dex/model/RField;

    move-result-object p0

    return-object p0
.end method

.method public hasRField(I)Z
    .locals 0

    invoke-direct {p0, p1}, Lcom/reandroid/dex/model/RClassParent;->getEntry(I)Lcom/reandroid/arsc/model/ResourceEntry;

    move-result-object p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public initialize()V
    .locals 2

    invoke-virtual {p0}, Lcom/reandroid/dex/model/RClassParent;->getId()Lcom/reandroid/dex/id/ClassId;

    move-result-object p0

    sget-object v0, Lcom/reandroid/dex/common/AccessFlag;->PUBLIC:Lcom/reandroid/dex/common/AccessFlag;

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/id/ClassId;->addAccessFlag(Lcom/reandroid/dex/common/AccessFlag;)V

    invoke-virtual {p0}, Lcom/reandroid/dex/id/ClassId;->getOrCreateClassData()Lcom/reandroid/dex/data/ClassData;

    move-result-object v0

    sget-object v1, Lcom/reandroid/dex/key/MethodKey;->CONSTRUCTOR:Lcom/reandroid/dex/key/MethodKey;

    invoke-virtual {p0}, Lcom/reandroid/dex/id/ClassId;->getKey()Lcom/reandroid/dex/key/TypeKey;

    move-result-object p0

    invoke-virtual {v1, p0}, Lcom/reandroid/dex/key/MethodKey;->changeDeclaring(Lcom/reandroid/dex/key/TypeKey;)Lcom/reandroid/dex/key/MethodKey;

    move-result-object p0

    invoke-virtual {v0, p0}, Lcom/reandroid/dex/data/ClassData;->getMethod(Lcom/reandroid/dex/key/MethodKey;)Lcom/reandroid/dex/data/MethodDef;

    move-result-object v1

    if-eqz v1, :cond_0

    return-void

    :cond_0
    invoke-virtual {v0, p0}, Lcom/reandroid/dex/data/ClassData;->getOrCreateDirect(Lcom/reandroid/dex/key/MethodKey;)Lcom/reandroid/dex/data/MethodDef;

    move-result-object p0

    sget-object v0, Lcom/reandroid/dex/common/AccessFlag;->PUBLIC:Lcom/reandroid/dex/common/AccessFlag;

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/data/MethodDef;->addAccessFlag(Lcom/reandroid/dex/common/AccessFlag;)V

    sget-object v0, Lcom/reandroid/dex/common/AccessFlag;->CONSTRUCTOR:Lcom/reandroid/dex/common/AccessFlag;

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/data/MethodDef;->addAccessFlag(Lcom/reandroid/dex/common/AccessFlag;)V

    invoke-virtual {p0}, Lcom/reandroid/dex/data/MethodDef;->getOrCreateInstructionList()Lcom/reandroid/dex/data/InstructionList;

    move-result-object p0

    sget-object v0, Lcom/reandroid/dex/ins/Opcode;->INVOKE_DIRECT:Lcom/reandroid/dex/ins/Opcode;

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/data/InstructionList;->createNext(Lcom/reandroid/dex/ins/Opcode;)Lcom/reandroid/dex/ins/Ins;

    move-result-object v0

    check-cast v0, Lcom/reandroid/dex/ins/Ins35c;

    const-string v1, "Ljava/lang/Object;-><init>()V"

    invoke-static {v1}, Lcom/reandroid/dex/key/MethodKey;->parse(Ljava/lang/String;)Lcom/reandroid/dex/key/MethodKey;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/reandroid/dex/ins/Ins35c;->setKey(Lcom/reandroid/dex/key/Key;)V

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/reandroid/dex/ins/Ins35c;->setRegistersCount(I)V

    const/4 v1, 0x0

    invoke-virtual {v0, v1, v1}, Lcom/reandroid/dex/ins/Ins35c;->setRegister(II)V

    sget-object v0, Lcom/reandroid/dex/ins/Opcode;->RETURN_VOID:Lcom/reandroid/dex/ins/Opcode;

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/data/InstructionList;->createNext(Lcom/reandroid/dex/ins/Opcode;)Lcom/reandroid/dex/ins/Ins;

    return-void
.end method

.method public load(Lcom/reandroid/arsc/chunk/PackageBlock;)V
    .locals 0

    iget-object p0, p0, Lcom/reandroid/dex/model/RClassParent;->mPackageBlocks:Ljava/util/Set;

    invoke-interface {p0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    return-void
.end method
