.class public Lcom/reandroid/dex/model/DexClass;
.super Lcom/reandroid/dex/model/DexDeclaration;
.source "DexClass.java"

# interfaces
.implements Lcom/reandroid/dex/program/ClassProgram;
.implements Ljava/lang/Comparable;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/reandroid/dex/model/DexDeclaration;",
        "Lcom/reandroid/dex/program/ClassProgram;",
        "Ljava/lang/Comparable<",
        "Lcom/reandroid/dex/model/DexClass;",
        ">;"
    }
.end annotation


# instance fields
.field private final classId:Lcom/reandroid/dex/id/ClassId;

.field private final dexLayout:Lcom/reandroid/dex/model/DexLayout;


# direct methods
.method public constructor <init>(Lcom/reandroid/dex/model/DexLayout;Lcom/reandroid/dex/id/ClassId;)V
    .locals 0

    .line 60
    invoke-direct {p0}, Lcom/reandroid/dex/model/DexDeclaration;-><init>()V

    .line 61
    iput-object p1, p0, Lcom/reandroid/dex/model/DexClass;->dexLayout:Lcom/reandroid/dex/model/DexLayout;

    .line 62
    iput-object p2, p0, Lcom/reandroid/dex/model/DexClass;->classId:Lcom/reandroid/dex/id/ClassId;

    return-void
.end method

.method private fixAccessibility(Lcom/reandroid/dex/model/DexDeclaration;)Z
    .locals 3

    const/4 v0, 0x0

    if-eqz p1, :cond_0

    .line 601
    invoke-virtual {p1}, Lcom/reandroid/dex/model/DexDeclaration;->isPrivate()Z

    move-result v1

    if-nez v1, :cond_0

    sget-object v1, Lcom/reandroid/dex/common/AccessFlag;->CONSTRUCTOR:Lcom/reandroid/dex/common/AccessFlag;

    sget-object v2, Lcom/reandroid/dex/common/AccessFlag;->STATIC:Lcom/reandroid/dex/common/AccessFlag;

    .line 602
    invoke-virtual {p1, v1, v2}, Lcom/reandroid/dex/model/DexDeclaration;->hasAccessFlag(Lcom/reandroid/dex/common/AccessFlag;Lcom/reandroid/dex/common/AccessFlag;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 605
    invoke-virtual {p1, p0}, Lcom/reandroid/dex/model/DexDeclaration;->isAccessibleTo(Lcom/reandroid/dex/model/DexClass;)Z

    move-result p0

    if-nez p0, :cond_0

    .line 606
    sget-object p0, Lcom/reandroid/dex/common/AccessFlag;->PUBLIC:Lcom/reandroid/dex/common/AccessFlag;

    invoke-virtual {p1, p0}, Lcom/reandroid/dex/model/DexDeclaration;->addAccessFlag(Lcom/reandroid/dex/common/AccessFlag;)V

    const/4 p0, 0x1

    return p0

    :cond_0
    return v0
.end method

.method private fixMethodAccessibility(Ljava/util/Set;)V
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "Lcom/reandroid/dex/key/Key;",
            ">;)V"
        }
    .end annotation

    .line 577
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexClass;->declaredMethods()Ljava/util/Iterator;

    move-result-object v0

    .line 578
    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_4

    .line 579
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/reandroid/dex/model/DexMethod;

    .line 580
    invoke-virtual {v1}, Lcom/reandroid/dex/model/DexMethod;->isPrivate()Z

    move-result v2

    if-nez v2, :cond_0

    .line 583
    invoke-virtual {v1}, Lcom/reandroid/dex/model/DexMethod;->getKey()Lcom/reandroid/dex/key/MethodKey;

    move-result-object v2

    const/4 v3, 0x1

    invoke-virtual {p0, v2, v3}, Lcom/reandroid/dex/model/DexClass;->getMethods(Lcom/reandroid/dex/key/MethodKey;Z)Ljava/util/Iterator;

    move-result-object v2

    .line 584
    :cond_1
    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2

    .line 585
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/reandroid/dex/model/DexMethod;

    .line 586
    invoke-direct {p0, v3}, Lcom/reandroid/dex/model/DexClass;->fixAccessibility(Lcom/reandroid/dex/model/DexDeclaration;)Z

    move-result v4

    if-eqz v4, :cond_1

    .line 587
    invoke-virtual {v3}, Lcom/reandroid/dex/model/DexMethod;->getKey()Lcom/reandroid/dex/key/MethodKey;

    move-result-object v3

    invoke-interface {p1, v3}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 590
    :cond_2
    invoke-virtual {v1}, Lcom/reandroid/dex/model/DexMethod;->getKey()Lcom/reandroid/dex/key/MethodKey;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/reandroid/dex/model/DexClass;->getExtending(Lcom/reandroid/dex/key/MethodKey;)Ljava/util/Iterator;

    move-result-object v1

    .line 591
    :cond_3
    :goto_1
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_0

    .line 592
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/reandroid/dex/model/DexMethod;

    .line 593
    invoke-virtual {v3}, Lcom/reandroid/dex/model/DexMethod;->getKey()Lcom/reandroid/dex/key/MethodKey;

    move-result-object v4

    .line 594
    invoke-interface {p1, v4}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_3

    invoke-direct {p0, v3}, Lcom/reandroid/dex/model/DexClass;->fixAccessibility(Lcom/reandroid/dex/model/DexDeclaration;)Z

    move-result v3

    if-eqz v3, :cond_3

    .line 595
    invoke-interface {p1, v4}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_1

    :cond_4
    return-void
.end method

.method private getBridging(Lcom/reandroid/dex/key/MethodKey;)Lcom/reandroid/dex/key/MethodKey;
    .locals 1

    const/4 v0, 0x0

    .line 242
    invoke-virtual {p0, p1, v0}, Lcom/reandroid/dex/model/DexClass;->getDeclaredMethod(Lcom/reandroid/dex/key/MethodKey;Z)Lcom/reandroid/dex/model/DexMethod;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 244
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexMethod;->getBridging()Lcom/reandroid/dex/key/MethodKey;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method static synthetic lambda$getDeclaredMethods$4(Lcom/reandroid/dex/key/MethodKey;Lcom/reandroid/dex/model/DexMethod;)Z
    .locals 0

    .line 276
    invoke-virtual {p1}, Lcom/reandroid/dex/model/DexMethod;->getKey()Lcom/reandroid/dex/key/MethodKey;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/key/MethodKey;->equalsNameAndParameters(Lcom/reandroid/dex/key/MethodKey;)Z

    move-result p0

    return p0
.end method

.method static synthetic lambda$getExtending$1(Lcom/reandroid/dex/key/MethodKey;Lcom/reandroid/dex/model/DexClass;)Ljava/util/Iterator;
    .locals 0

    .line 225
    invoke-virtual {p1, p0}, Lcom/reandroid/dex/model/DexClass;->getExtending(Lcom/reandroid/dex/key/MethodKey;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method static synthetic lambda$getImplementations$2(Lcom/reandroid/dex/key/MethodKey;Lcom/reandroid/dex/model/DexClass;)Ljava/util/Iterator;
    .locals 0

    .line 230
    invoke-virtual {p1, p0}, Lcom/reandroid/dex/model/DexClass;->getImplementations(Lcom/reandroid/dex/key/MethodKey;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method static synthetic lambda$getMethods$0(Lcom/reandroid/dex/key/MethodKey;ZLcom/reandroid/dex/key/TypeKey;Lcom/reandroid/dex/model/DexClass;)Lcom/reandroid/dex/model/DexMethod;
    .locals 0

    .line 213
    invoke-virtual {p3, p0}, Lcom/reandroid/dex/model/DexClass;->getDeclaredMethod(Lcom/reandroid/dex/key/MethodKey;)Lcom/reandroid/dex/model/DexMethod;

    move-result-object p0

    if-eqz p0, :cond_1

    .line 214
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexMethod;->isPrivate()Z

    move-result p3

    if-nez p3, :cond_1

    if-nez p1, :cond_0

    .line 215
    invoke-virtual {p0, p2}, Lcom/reandroid/dex/model/DexMethod;->isAccessibleTo(Lcom/reandroid/dex/key/TypeKey;)Z

    move-result p1

    if-eqz p1, :cond_1

    :cond_0
    return-object p0

    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method static synthetic lambda$getOverridingKeys$3(Lcom/reandroid/dex/key/MethodKey;Lcom/reandroid/dex/model/DexClass;)Ljava/util/Iterator;
    .locals 0

    .line 239
    invoke-virtual {p1, p0}, Lcom/reandroid/dex/model/DexClass;->getOverridingKeys(Lcom/reandroid/dex/key/MethodKey;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method private searchRequired(Ljava/util/function/Predicate;Ljava/util/Set;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/function/Predicate<",
            "Lcom/reandroid/dex/key/TypeKey;",
            ">;",
            "Ljava/util/Set<",
            "Lcom/reandroid/dex/model/DexClass;",
            ">;)V"
        }
    .end annotation

    .line 98
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexClass;->getClassRepository()Lcom/reandroid/dex/model/DexClassRepository;

    move-result-object v0

    .line 99
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexClass;->usedTypes()Ljava/util/Iterator;

    move-result-object p0

    .line 100
    :cond_0
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    .line 101
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/reandroid/dex/key/TypeKey;

    .line 102
    invoke-virtual {v1}, Lcom/reandroid/dex/key/TypeKey;->getDeclaring()Lcom/reandroid/dex/key/TypeKey;

    move-result-object v1

    if-eqz p1, :cond_1

    .line 103
    invoke-interface {p1, v1}, Ljava/util/function/Predicate;->test(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 106
    :cond_1
    invoke-interface {v0, v1}, Lcom/reandroid/dex/model/DexClassRepository;->getDexClass(Lcom/reandroid/dex/key/TypeKey;)Lcom/reandroid/dex/model/DexClass;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 107
    invoke-interface {p2, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_0

    .line 110
    invoke-interface {p2, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 111
    invoke-direct {v1, p1, p2}, Lcom/reandroid/dex/model/DexClass;->searchRequired(Ljava/util/function/Predicate;Ljava/util/Set;)V

    goto :goto_0

    :cond_2
    return-void
.end method

.method private toFilePath()Ljava/lang/String;
    .locals 2

    .line 480
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexClass;->getDefining()Lcom/reandroid/dex/key/TypeKey;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/key/TypeKey;->getTypeName()Ljava/lang/String;

    move-result-object p0

    .line 481
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x1

    sub-int/2addr v0, v1

    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    const/16 v0, 0x2f

    .line 482
    sget-char v1, Ljava/io/File;->separatorChar:C

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object p0

    .line 483
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, ".smali"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public addInterface(Lcom/reandroid/dex/key/TypeKey;)V
    .locals 1

    .line 535
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexClass;->getInterfacesKey()Lcom/reandroid/dex/key/TypeListKey;

    move-result-object v0

    .line 536
    invoke-virtual {v0, p1}, Lcom/reandroid/dex/key/TypeListKey;->remove(Lcom/reandroid/dex/key/TypeKey;)Lcom/reandroid/dex/key/TypeListKey;

    move-result-object v0

    .line 537
    invoke-virtual {v0, p1}, Lcom/reandroid/dex/key/TypeListKey;->add(Lcom/reandroid/dex/key/TypeKey;)Lcom/reandroid/dex/key/TypeListKey;

    move-result-object p1

    .line 538
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexClass;->getId()Lcom/reandroid/dex/id/ClassId;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/id/ClassId;->setInterfaces(Lcom/reandroid/dex/key/TypeListKey;)V

    return-void
.end method

.method public append(Lcom/reandroid/dex/smali/SmaliWriter;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 654
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexClass;->getId()Lcom/reandroid/dex/id/ClassId;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/id/ClassId;->append(Lcom/reandroid/dex/smali/SmaliWriter;)V

    return-void
.end method

.method public clearDebug()V
    .locals 1

    .line 549
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexClass;->declaredMethods()Ljava/util/Iterator;

    move-result-object p0

    .line 550
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 551
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/dex/model/DexMethod;

    invoke-virtual {v0}, Lcom/reandroid/dex/model/DexMethod;->clearDebug()V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public clearInterfaces()V
    .locals 1

    .line 546
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexClass;->getId()Lcom/reandroid/dex/id/ClassId;

    move-result-object p0

    invoke-static {}, Lcom/reandroid/dex/key/TypeListKey;->empty()Lcom/reandroid/dex/key/TypeListKey;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/id/ClassId;->setInterfaces(Lcom/reandroid/dex/key/TypeListKey;)V

    return-void
.end method

.method public compareTo(Lcom/reandroid/dex/model/DexClass;)I
    .locals 0

    .line 650
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexClass;->getKey()Lcom/reandroid/dex/key/TypeKey;

    move-result-object p0

    invoke-virtual {p1}, Lcom/reandroid/dex/model/DexClass;->getKey()Lcom/reandroid/dex/key/TypeKey;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/key/TypeKey;->compareTo(Ljava/lang/Object;)I

    move-result p0

    return p0
.end method

.method public bridge synthetic compareTo(Ljava/lang/Object;)I
    .locals 0

    .line 55
    check-cast p1, Lcom/reandroid/dex/model/DexClass;

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/model/DexClass;->compareTo(Lcom/reandroid/dex/model/DexClass;)I

    move-result p0

    return p0
.end method

.method public containsDeclaredMethod(Lcom/reandroid/dex/key/MethodKey;)Z
    .locals 1

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return v0

    .line 252
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexClass;->getClassData()Lcom/reandroid/dex/data/ClassData;

    move-result-object p0

    if-nez p0, :cond_1

    return v0

    .line 256
    :cond_1
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/data/ClassData;->getMethod(Lcom/reandroid/dex/key/MethodKey;)Lcom/reandroid/dex/data/MethodDef;

    move-result-object p0

    if-eqz p0, :cond_2

    const/4 p0, 0x1

    return p0

    :cond_2
    return v0
.end method

.method public containsInterface(Lcom/reandroid/dex/key/TypeKey;)Z
    .locals 0

    .line 528
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexClass;->getInterfacesKey()Lcom/reandroid/dex/key/TypeListKey;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/key/TypeListKey;->contains(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public createDalvikInnerClassName(Ljava/lang/String;)V
    .locals 0

    .line 632
    invoke-static {p0}, Lcom/reandroid/dex/dalvik/DalvikInnerClass;->getOrCreate(Lcom/reandroid/dex/program/AnnotatedProgram;)Lcom/reandroid/dex/dalvik/DalvikInnerClass;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/dalvik/DalvikInnerClass;->setName(Ljava/lang/String;)V

    return-void
.end method

.method public declaredFields()Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/model/DexField;",
            ">;"
        }
    .end annotation

    .line 351
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexClass;->getStaticFields()Ljava/util/Iterator;

    move-result-object v0

    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexClass;->getInstanceFields()Ljava/util/Iterator;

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
            "Lcom/reandroid/dex/model/DexMethod;",
            ">;"
        }
    .end annotation

    .line 407
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexClass;->getDirectMethods()Ljava/util/Iterator;

    move-result-object v0

    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexClass;->getVirtualMethods()Ljava/util/Iterator;

    move-result-object p0

    invoke-static {v0, p0}, Lcom/reandroid/utils/collection/CombiningIterator;->two(Ljava/util/Iterator;Ljava/util/Iterator;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public decode(Lcom/reandroid/dex/smali/SmaliWriter;Ljava/io/File;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 468
    new-instance v0, Ljava/io/File;

    invoke-direct {p0}, Lcom/reandroid/dex/model/DexClass;->toFilePath()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, p2, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 469
    invoke-virtual {v0}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object p2

    if-eqz p2, :cond_0

    .line 470
    invoke-virtual {p2}, Ljava/io/File;->exists()Z

    move-result v1

    if-nez v1, :cond_0

    invoke-virtual {p2}, Ljava/io/File;->mkdirs()Z

    move-result v1

    if-nez v1, :cond_0

    .line 471
    new-instance p0, Ljava/io/IOException;

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "Failed to create dir: "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 473
    :cond_0
    new-instance p2, Ljava/io/FileOutputStream;

    invoke-direct {p2, v0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    .line 474
    new-instance v0, Ljava/io/OutputStreamWriter;

    invoke-direct {v0, p2}, Ljava/io/OutputStreamWriter;-><init>(Ljava/io/OutputStream;)V

    invoke-virtual {p1, v0}, Lcom/reandroid/dex/smali/SmaliWriter;->setWriter(Ljava/io/Writer;)V

    .line 475
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/model/DexClass;->append(Lcom/reandroid/dex/smali/SmaliWriter;)V

    .line 476
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliWriter;->close()V

    .line 477
    invoke-virtual {p2}, Ljava/io/FileOutputStream;->close()V

    return-void
.end method

.method public edit()V
    .locals 0

    .line 646
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexClass;->getId()Lcom/reandroid/dex/id/ClassId;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/id/ClassId;->edit()V

    return-void
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 3

    if-ne p0, p1, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 v0, 0x0

    if-eqz p1, :cond_2

    .line 720
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    if-ne v1, v2, :cond_2

    .line 723
    check-cast p1, Lcom/reandroid/dex/model/DexClass;

    .line 724
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/model/DexClass;->isInSameFile(Lcom/reandroid/dex/model/DexDeclaration;)Z

    move-result v1

    if-nez v1, :cond_1

    return v0

    .line 727
    :cond_1
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexClass;->getKey()Lcom/reandroid/dex/key/TypeKey;

    move-result-object p0

    invoke-virtual {p1}, Lcom/reandroid/dex/model/DexClass;->getKey()Lcom/reandroid/dex/key/TypeKey;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/key/TypeKey;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0

    :cond_2
    return v0
.end method

.method public fixAccessibility()Ljava/util/Set;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Lcom/reandroid/dex/key/Key;",
            ">;"
        }
    .end annotation

    .line 564
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexClass;->getClassRepository()Lcom/reandroid/dex/model/DexClassRepository;

    move-result-object v0

    .line 565
    new-instance v1, Ljava/util/HashSet;

    invoke-direct {v1}, Ljava/util/HashSet;-><init>()V

    .line 566
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexClass;->getId()Lcom/reandroid/dex/id/ClassId;

    move-result-object v2

    invoke-virtual {v2}, Lcom/reandroid/dex/id/ClassId;->usedKeys()Ljava/util/Iterator;

    move-result-object v2

    .line 567
    :cond_0
    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1

    .line 568
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/reandroid/dex/key/Key;

    .line 569
    invoke-interface {v1, v3}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_0

    invoke-interface {v0, v3}, Lcom/reandroid/dex/model/DexClassRepository;->getDexDeclaration(Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/model/DexDeclaration;

    move-result-object v4

    invoke-direct {p0, v4}, Lcom/reandroid/dex/model/DexClass;->fixAccessibility(Lcom/reandroid/dex/model/DexDeclaration;)Z

    move-result v4

    if-eqz v4, :cond_0

    .line 570
    invoke-interface {v1, v3}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 573
    :cond_1
    invoke-direct {p0, v1}, Lcom/reandroid/dex/model/DexClass;->fixMethodAccessibility(Ljava/util/Set;)V

    return-object v1
.end method

.method public fixDalvikInnerClassName()V
    .locals 2

    .line 555
    invoke-static {p0}, Lcom/reandroid/dex/dalvik/DalvikInnerClass;->of(Lcom/reandroid/dex/program/AnnotatedProgram;)Lcom/reandroid/dex/dalvik/DalvikInnerClass;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 556
    invoke-virtual {v0}, Lcom/reandroid/dex/dalvik/DalvikInnerClass;->hasName()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 557
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexClass;->getKey()Lcom/reandroid/dex/key/TypeKey;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/key/TypeKey;->getSimpleInnerName()Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 559
    invoke-virtual {v0, p0}, Lcom/reandroid/dex/dalvik/DalvikInnerClass;->setName(Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method getClassData()Lcom/reandroid/dex/data/ClassData;
    .locals 0

    .line 639
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexClass;->getId()Lcom/reandroid/dex/id/ClassId;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/id/ClassId;->getClassData()Lcom/reandroid/dex/data/ClassData;

    move-result-object p0

    return-object p0
.end method

.method public getDalvikEnclosingClass()Lcom/reandroid/dex/key/TypeKey;
    .locals 0

    .line 612
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexClass;->getId()Lcom/reandroid/dex/id/ClassId;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/id/ClassId;->getDalvikEnclosing()Lcom/reandroid/dex/key/TypeKey;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 614
    invoke-interface {p0}, Lcom/reandroid/dex/key/Key;->getDeclaring()Lcom/reandroid/dex/key/TypeKey;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public getDalvikInnerClassName()Ljava/lang/String;
    .locals 0

    .line 619
    invoke-static {p0}, Lcom/reandroid/dex/dalvik/DalvikInnerClass;->of(Lcom/reandroid/dex/program/AnnotatedProgram;)Lcom/reandroid/dex/dalvik/DalvikInnerClass;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 621
    invoke-virtual {p0}, Lcom/reandroid/dex/dalvik/DalvikInnerClass;->getName()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public getDeclaredField(Lcom/reandroid/dex/key/FieldKey;)Lcom/reandroid/dex/model/DexField;
    .locals 2

    .line 167
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexClass;->declaredFields()Ljava/util/Iterator;

    move-result-object p0

    .line 168
    :cond_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 169
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/dex/model/DexField;

    .line 170
    invoke-virtual {v0}, Lcom/reandroid/dex/model/DexField;->getKey()Lcom/reandroid/dex/key/FieldKey;

    move-result-object v1

    invoke-virtual {p1, v1}, Lcom/reandroid/dex/key/FieldKey;->equalsIgnoreDeclaring(Lcom/reandroid/dex/key/FieldKey;)Z

    move-result v1

    if-eqz v1, :cond_0

    return-object v0

    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method public getDeclaredField(Lcom/reandroid/dex/key/FieldKey;Z)Lcom/reandroid/dex/model/DexField;
    .locals 0

    if-eqz p2, :cond_0

    .line 162
    invoke-virtual {p1}, Lcom/reandroid/dex/key/FieldKey;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/model/DexClass;->getDeclaredField(Ljava/lang/String;)Lcom/reandroid/dex/model/DexField;

    move-result-object p0

    return-object p0

    .line 164
    :cond_0
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/model/DexClass;->getDeclaredField(Lcom/reandroid/dex/key/FieldKey;)Lcom/reandroid/dex/model/DexField;

    move-result-object p0

    return-object p0
.end method

.method public getDeclaredField(Ljava/lang/String;)Lcom/reandroid/dex/model/DexField;
    .locals 2

    .line 177
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexClass;->declaredFields()Ljava/util/Iterator;

    move-result-object p0

    .line 178
    :cond_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 179
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/dex/model/DexField;

    .line 180
    invoke-virtual {v0}, Lcom/reandroid/dex/model/DexField;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1, p1}, Lcom/reandroid/utils/ObjectsUtil;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    return-object v0

    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method public getDeclaredFields()Ljava/util/Iterator;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "+",
            "Lcom/reandroid/dex/program/FieldProgram;",
            ">;"
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 347
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexClass;->declaredFields()Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public getDeclaredMethod(Lcom/reandroid/dex/key/MethodKey;)Lcom/reandroid/dex/model/DexMethod;
    .locals 1

    const/4 v0, 0x0

    .line 259
    invoke-virtual {p0, p1, v0}, Lcom/reandroid/dex/model/DexClass;->getDeclaredMethod(Lcom/reandroid/dex/key/MethodKey;Z)Lcom/reandroid/dex/model/DexMethod;

    move-result-object p0

    return-object p0
.end method

.method public getDeclaredMethod(Lcom/reandroid/dex/key/MethodKey;Z)Lcom/reandroid/dex/model/DexMethod;
    .locals 3

    .line 262
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexClass;->declaredMethods()Ljava/util/Iterator;

    move-result-object p0

    .line 263
    :cond_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 264
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/dex/model/DexMethod;

    .line 265
    invoke-virtual {v0}, Lcom/reandroid/dex/model/DexMethod;->getKey()Lcom/reandroid/dex/key/MethodKey;

    move-result-object v1

    .line 266
    invoke-virtual {p1, v1}, Lcom/reandroid/dex/key/MethodKey;->equalsNameAndParameters(Lcom/reandroid/dex/key/MethodKey;)Z

    move-result v2

    if-eqz v2, :cond_0

    if-nez p2, :cond_1

    .line 267
    invoke-virtual {p1, v1}, Lcom/reandroid/dex/key/MethodKey;->equalsReturnType(Lcom/reandroid/dex/key/MethodKey;)Z

    move-result v1

    if-eqz v1, :cond_0

    :cond_1
    return-object v0

    :cond_2
    const/4 p0, 0x0

    return-object p0
.end method

.method public getDeclaredMethods()Ljava/util/Iterator;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/model/DexMethod;",
            ">;"
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 403
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexClass;->declaredMethods()Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public getDeclaredMethods(Lcom/reandroid/dex/key/MethodKey;)Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/key/MethodKey;",
            ")",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/model/DexMethod;",
            ">;"
        }
    .end annotation

    .line 275
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexClass;->declaredMethods()Ljava/util/Iterator;

    move-result-object p0

    new-instance v0, Lcom/reandroid/dex/model/DexClass$$ExternalSyntheticLambda7;

    invoke-direct {v0, p1}, Lcom/reandroid/dex/model/DexClass$$ExternalSyntheticLambda7;-><init>(Lcom/reandroid/dex/key/MethodKey;)V

    invoke-static {p0, v0}, Lcom/reandroid/utils/collection/FilterIterator;->of(Ljava/util/Iterator;Ljava/util/function/Predicate;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public getDeclaredMethods(Ljava/util/function/Predicate;)Ljava/util/Iterator;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/function/Predicate<",
            "Lcom/reandroid/dex/model/DexMethod;",
            ">;)",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/model/DexMethod;",
            ">;"
        }
    .end annotation

    .line 393
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexClass;->declaredMethods()Ljava/util/Iterator;

    move-result-object p0

    if-nez p1, :cond_0

    return-object p0

    .line 397
    :cond_0
    invoke-static {p0, p1}, Lcom/reandroid/utils/collection/FilterIterator;->of(Ljava/util/Iterator;Ljava/util/function/Predicate;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic getDefinition()Lcom/reandroid/dex/common/IdDefinition;
    .locals 0

    .line 55
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexClass;->getDefinition()Lcom/reandroid/dex/id/ClassId;

    move-result-object p0

    return-object p0
.end method

.method public getDefinition()Lcom/reandroid/dex/id/ClassId;
    .locals 0

    .line 504
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexClass;->getId()Lcom/reandroid/dex/id/ClassId;

    move-result-object p0

    return-object p0
.end method

.method public getDexClass()Lcom/reandroid/dex/model/DexClass;
    .locals 0

    return-object p0
.end method

.method public getDexInstructions()Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/model/DexInstruction;",
            ">;"
        }
    .end annotation

    const/4 v0, 0x0

    .line 457
    invoke-virtual {p0, v0}, Lcom/reandroid/dex/model/DexClass;->getDexInstructions(Ljava/util/function/Predicate;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public getDexInstructions(Ljava/util/function/Predicate;)Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/function/Predicate<",
            "Lcom/reandroid/dex/model/DexMethod;",
            ">;)",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/model/DexInstruction;",
            ">;"
        }
    .end annotation

    .line 460
    new-instance v0, Lcom/reandroid/dex/model/DexClass$3;

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/model/DexClass;->getDeclaredMethods(Ljava/util/function/Predicate;)Ljava/util/Iterator;

    move-result-object p1

    invoke-direct {v0, p0, p1}, Lcom/reandroid/dex/model/DexClass$3;-><init>(Lcom/reandroid/dex/model/DexClass;Ljava/util/Iterator;)V

    return-object v0
.end method

.method public getDexLayout()Lcom/reandroid/dex/model/DexLayout;
    .locals 0

    .line 488
    iget-object p0, p0, Lcom/reandroid/dex/model/DexClass;->dexLayout:Lcom/reandroid/dex/model/DexLayout;

    return-object p0
.end method

.method public getDirectMethods()Ljava/util/Iterator;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/model/DexMethod;",
            ">;"
        }
    .end annotation

    .line 411
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexClass;->getId()Lcom/reandroid/dex/id/ClassId;

    move-result-object v0

    invoke-virtual {v0}, Lcom/reandroid/dex/id/ClassId;->getDirectMethods()Ljava/util/Iterator;

    move-result-object v0

    new-instance v1, Lcom/reandroid/dex/model/DexClass$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lcom/reandroid/dex/model/DexClass$$ExternalSyntheticLambda0;-><init>(Lcom/reandroid/dex/model/DexClass;)V

    invoke-static {v0, v1}, Lcom/reandroid/utils/collection/ComputeIterator;->of(Ljava/util/Iterator;Ljava/util/function/Function;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public getDirectMethodsCount()I
    .locals 0

    .line 420
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexClass;->getId()Lcom/reandroid/dex/id/ClassId;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/id/ClassId;->getDirectMethodsCount()I

    move-result p0

    return p0
.end method

.method public getExtending()Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/model/DexClass;",
            ">;"
        }
    .end annotation

    .line 299
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexClass;->getDexLayout()Lcom/reandroid/dex/model/DexLayout;

    move-result-object v0

    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexClass;->getKey()Lcom/reandroid/dex/key/TypeKey;

    move-result-object p0

    invoke-virtual {v0, p0}, Lcom/reandroid/dex/model/DexLayout;->searchExtending(Lcom/reandroid/dex/key/TypeKey;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public getExtending(Lcom/reandroid/dex/key/MethodKey;)Ljava/util/Iterator;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/key/MethodKey;",
            ")",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/model/DexMethod;",
            ">;"
        }
    .end annotation

    .line 223
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/model/DexClass;->getDeclaredMethod(Lcom/reandroid/dex/key/MethodKey;)Lcom/reandroid/dex/model/DexMethod;

    move-result-object v0

    .line 224
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexClass;->getExtending()Ljava/util/Iterator;

    move-result-object p0

    new-instance v1, Lcom/reandroid/dex/model/DexClass$$ExternalSyntheticLambda2;

    invoke-direct {v1, p1}, Lcom/reandroid/dex/model/DexClass$$ExternalSyntheticLambda2;-><init>(Lcom/reandroid/dex/key/MethodKey;)V

    invoke-static {p0, v1}, Lcom/reandroid/utils/collection/ComputeIterator;->of(Ljava/util/Iterator;Ljava/util/function/Function;)Ljava/util/Iterator;

    move-result-object p0

    .line 223
    invoke-static {v0, p0}, Lcom/reandroid/utils/collection/CombiningIterator;->of(Ljava/lang/Object;Ljava/util/Iterator;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public getField(Lcom/reandroid/dex/key/FieldKey;)Lcom/reandroid/dex/model/DexField;
    .locals 4

    .line 131
    invoke-virtual {p1}, Lcom/reandroid/dex/key/FieldKey;->getDeclaring()Lcom/reandroid/dex/key/TypeKey;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/model/DexClass;->isAccessibleTo(Lcom/reandroid/dex/key/TypeKey;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return-object v1

    .line 134
    :cond_0
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/model/DexClass;->getDeclaredField(Lcom/reandroid/dex/key/FieldKey;)Lcom/reandroid/dex/model/DexField;

    move-result-object v0

    if-eqz v0, :cond_1

    return-object v0

    .line 138
    :cond_1
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexClass;->getSuperClass()Lcom/reandroid/dex/model/DexClass;

    move-result-object v0

    if-eqz v0, :cond_3

    .line 140
    invoke-virtual {v0, p1}, Lcom/reandroid/dex/model/DexClass;->getField(Lcom/reandroid/dex/key/FieldKey;)Lcom/reandroid/dex/model/DexField;

    move-result-object v0

    if-eqz v0, :cond_3

    .line 142
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexClass;->getDefining()Lcom/reandroid/dex/key/TypeKey;

    move-result-object p0

    invoke-virtual {v0, p0}, Lcom/reandroid/dex/model/DexField;->isAccessibleTo(Lcom/reandroid/dex/key/TypeKey;)Z

    move-result p0

    if-eqz p0, :cond_2

    return-object v0

    :cond_2
    return-object v1

    .line 149
    :cond_3
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexClass;->getInterfaceClasses()Ljava/util/Iterator;

    move-result-object v0

    .line 150
    :cond_4
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_5

    .line 151
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/reandroid/dex/model/DexClass;

    invoke-virtual {v2, p1}, Lcom/reandroid/dex/model/DexClass;->getField(Lcom/reandroid/dex/key/FieldKey;)Lcom/reandroid/dex/model/DexField;

    move-result-object v2

    if-eqz v2, :cond_4

    .line 153
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexClass;->getDefining()Lcom/reandroid/dex/key/TypeKey;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/reandroid/dex/model/DexField;->isAccessibleTo(Lcom/reandroid/dex/key/TypeKey;)Z

    move-result v3

    if-eqz v3, :cond_4

    return-object v2

    :cond_5
    return-object v1
.end method

.method public getId()Lcom/reandroid/dex/id/ClassId;
    .locals 0

    .line 492
    iget-object p0, p0, Lcom/reandroid/dex/model/DexClass;->classId:Lcom/reandroid/dex/id/ClassId;

    return-object p0
.end method

.method public bridge synthetic getId()Lcom/reandroid/dex/id/IdItem;
    .locals 0

    .line 55
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexClass;->getId()Lcom/reandroid/dex/id/ClassId;

    move-result-object p0

    return-object p0
.end method

.method public getImplementations()Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/model/DexClass;",
            ">;"
        }
    .end annotation

    .line 302
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexClass;->getDexLayout()Lcom/reandroid/dex/model/DexLayout;

    move-result-object v0

    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexClass;->getKey()Lcom/reandroid/dex/key/TypeKey;

    move-result-object p0

    invoke-virtual {v0, p0}, Lcom/reandroid/dex/model/DexLayout;->searchImplementations(Lcom/reandroid/dex/key/TypeKey;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public getImplementations(Lcom/reandroid/dex/key/MethodKey;)Ljava/util/Iterator;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/key/MethodKey;",
            ")",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/model/DexMethod;",
            ">;"
        }
    .end annotation

    .line 228
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/model/DexClass;->getDeclaredMethod(Lcom/reandroid/dex/key/MethodKey;)Lcom/reandroid/dex/model/DexMethod;

    move-result-object v0

    .line 229
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexClass;->getImplementations()Ljava/util/Iterator;

    move-result-object p0

    new-instance v1, Lcom/reandroid/dex/model/DexClass$$ExternalSyntheticLambda5;

    invoke-direct {v1, p1}, Lcom/reandroid/dex/model/DexClass$$ExternalSyntheticLambda5;-><init>(Lcom/reandroid/dex/key/MethodKey;)V

    invoke-static {p0, v1}, Lcom/reandroid/utils/collection/ComputeIterator;->of(Ljava/util/Iterator;Ljava/util/function/Function;)Ljava/util/Iterator;

    move-result-object p0

    .line 228
    invoke-static {v0, p0}, Lcom/reandroid/utils/collection/CombiningIterator;->of(Ljava/lang/Object;Ljava/util/Iterator;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public getInstanceFields()Ljava/util/Iterator;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/model/DexField;",
            ">;"
        }
    .end annotation

    .line 366
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexClass;->getId()Lcom/reandroid/dex/id/ClassId;

    move-result-object v0

    invoke-virtual {v0}, Lcom/reandroid/dex/id/ClassId;->getInstanceFields()Ljava/util/Iterator;

    move-result-object v0

    new-instance v1, Lcom/reandroid/dex/model/DexClass$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0}, Lcom/reandroid/dex/model/DexClass$$ExternalSyntheticLambda1;-><init>(Lcom/reandroid/dex/model/DexClass;)V

    invoke-static {v0, v1}, Lcom/reandroid/utils/collection/ComputeIterator;->of(Ljava/util/Iterator;Ljava/util/function/Function;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public getInstanceFieldsCount()I
    .locals 0

    .line 375
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexClass;->getId()Lcom/reandroid/dex/id/ClassId;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/id/ClassId;->getInstanceFieldsCount()I

    move-result p0

    return p0
.end method

.method public getInterfaceClasses()Ljava/util/Iterator;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/model/DexClass;",
            ">;"
        }
    .end annotation

    .line 522
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexClass;->getInterfacesKey()Lcom/reandroid/dex/key/TypeListKey;

    move-result-object v0

    invoke-virtual {v0}, Lcom/reandroid/dex/key/TypeListKey;->iterator()Ljava/util/Iterator;

    move-result-object v0

    new-instance v1, Lcom/reandroid/dex/model/DexClass$$ExternalSyntheticLambda6;

    invoke-direct {v1, p0}, Lcom/reandroid/dex/model/DexClass$$ExternalSyntheticLambda6;-><init>(Lcom/reandroid/dex/model/DexClass;)V

    invoke-static {v0, v1}, Lcom/reandroid/utils/collection/ComputeIterator;->of(Ljava/util/Iterator;Ljava/util/function/Function;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public getInterfacesKey()Lcom/reandroid/dex/key/TypeListKey;
    .locals 0

    .line 532
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexClass;->getId()Lcom/reandroid/dex/id/ClassId;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/id/ClassId;->getInterfacesKey()Lcom/reandroid/dex/key/TypeListKey;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic getKey()Lcom/reandroid/dex/key/ProgramKey;
    .locals 0

    .line 55
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexClass;->getKey()Lcom/reandroid/dex/key/TypeKey;

    move-result-object p0

    return-object p0
.end method

.method public getKey()Lcom/reandroid/dex/key/TypeKey;
    .locals 0

    .line 500
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexClass;->getId()Lcom/reandroid/dex/id/ClassId;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/id/ClassId;->getKey()Lcom/reandroid/dex/key/TypeKey;

    move-result-object p0

    return-object p0
.end method

.method public getMethod(Lcom/reandroid/dex/key/MethodKey;)Lcom/reandroid/dex/model/DexMethod;
    .locals 2

    .line 187
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/model/DexClass;->getDeclaredMethod(Lcom/reandroid/dex/key/MethodKey;)Lcom/reandroid/dex/model/DexMethod;

    move-result-object v0

    if-eqz v0, :cond_0

    return-object v0

    .line 191
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexClass;->getSuperTypes()Ljava/util/Iterator;

    move-result-object p0

    .line 192
    :cond_1
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 193
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/dex/model/DexClass;

    .line 194
    invoke-virtual {v0, p1}, Lcom/reandroid/dex/model/DexClass;->getDeclaredMethod(Lcom/reandroid/dex/key/MethodKey;)Lcom/reandroid/dex/model/DexMethod;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 198
    invoke-virtual {p1}, Lcom/reandroid/dex/key/MethodKey;->getDeclaring()Lcom/reandroid/dex/key/TypeKey;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/reandroid/dex/model/DexMethod;->isAccessibleTo(Lcom/reandroid/dex/key/TypeKey;)Z

    move-result v1

    if-eqz v1, :cond_1

    return-object v0

    :cond_2
    const/4 p0, 0x0

    return-object p0
.end method

.method public getMethods(Lcom/reandroid/dex/key/MethodKey;)Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/key/MethodKey;",
            ")",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/model/DexMethod;",
            ">;"
        }
    .end annotation

    const/4 v0, 0x0

    .line 207
    invoke-virtual {p0, p1, v0}, Lcom/reandroid/dex/model/DexClass;->getMethods(Lcom/reandroid/dex/key/MethodKey;Z)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public getMethods(Lcom/reandroid/dex/key/MethodKey;Z)Ljava/util/Iterator;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/key/MethodKey;",
            "Z)",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/model/DexMethod;",
            ">;"
        }
    .end annotation

    .line 210
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexClass;->getKey()Lcom/reandroid/dex/key/TypeKey;

    move-result-object v0

    .line 211
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/model/DexClass;->getDeclaredMethods(Lcom/reandroid/dex/key/MethodKey;)Ljava/util/Iterator;

    move-result-object v1

    .line 212
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexClass;->getSuperTypes()Ljava/util/Iterator;

    move-result-object p0

    new-instance v2, Lcom/reandroid/dex/model/DexClass$$ExternalSyntheticLambda4;

    invoke-direct {v2, p1, p2, v0}, Lcom/reandroid/dex/model/DexClass$$ExternalSyntheticLambda4;-><init>(Lcom/reandroid/dex/key/MethodKey;ZLcom/reandroid/dex/key/TypeKey;)V

    invoke-static {p0, v2}, Lcom/reandroid/utils/collection/ComputeIterator;->of(Ljava/util/Iterator;Ljava/util/function/Function;)Ljava/util/Iterator;

    move-result-object p0

    .line 211
    invoke-static {v1, p0}, Lcom/reandroid/utils/collection/CombiningIterator;->two(Ljava/util/Iterator;Ljava/util/Iterator;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method getOrCreateClassData()Lcom/reandroid/dex/data/ClassData;
    .locals 0

    .line 636
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexClass;->getId()Lcom/reandroid/dex/id/ClassId;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/id/ClassId;->getOrCreateClassData()Lcom/reandroid/dex/data/ClassData;

    move-result-object p0

    return-object p0
.end method

.method public getOrCreateDirectMethod(Lcom/reandroid/dex/key/MethodKey;)Lcom/reandroid/dex/model/DexMethod;
    .locals 1

    .line 438
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexClass;->getOrCreateClassData()Lcom/reandroid/dex/data/ClassData;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/reandroid/dex/data/ClassData;->getOrCreateDirect(Lcom/reandroid/dex/key/MethodKey;)Lcom/reandroid/dex/data/MethodDef;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/model/DexClass;->initializeMethod(Lcom/reandroid/dex/data/MethodDef;)Lcom/reandroid/dex/model/DexMethod;

    move-result-object p0

    return-object p0
.end method

.method public getOrCreateInstance(Lcom/reandroid/dex/key/FieldKey;)Lcom/reandroid/dex/data/FieldDef;
    .locals 0

    .line 390
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexClass;->getOrCreateClassData()Lcom/reandroid/dex/data/ClassData;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/data/ClassData;->getOrCreateInstance(Lcom/reandroid/dex/key/FieldKey;)Lcom/reandroid/dex/data/FieldDef;

    move-result-object p0

    return-object p0
.end method

.method public getOrCreateInstanceField(Lcom/reandroid/dex/key/FieldKey;)Lcom/reandroid/dex/model/DexField;
    .locals 0

    .line 387
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/model/DexClass;->getOrCreateInstance(Lcom/reandroid/dex/key/FieldKey;)Lcom/reandroid/dex/data/FieldDef;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/model/DexClass;->initializeField(Lcom/reandroid/dex/data/FieldDef;)Lcom/reandroid/dex/model/DexField;

    move-result-object p0

    return-object p0
.end method

.method public getOrCreateStatic(Lcom/reandroid/dex/key/FieldKey;)Lcom/reandroid/dex/data/FieldDef;
    .locals 0

    .line 358
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexClass;->getOrCreateClassData()Lcom/reandroid/dex/data/ClassData;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/data/ClassData;->getOrCreateStatic(Lcom/reandroid/dex/key/FieldKey;)Lcom/reandroid/dex/data/FieldDef;

    move-result-object p0

    return-object p0
.end method

.method public getOrCreateStaticField(Lcom/reandroid/dex/key/FieldKey;)Lcom/reandroid/dex/model/DexField;
    .locals 0

    .line 355
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/model/DexClass;->getOrCreateStatic(Lcom/reandroid/dex/key/FieldKey;)Lcom/reandroid/dex/data/FieldDef;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/model/DexClass;->initializeField(Lcom/reandroid/dex/data/FieldDef;)Lcom/reandroid/dex/model/DexField;

    move-result-object p0

    return-object p0
.end method

.method public getOrCreateStaticMethod(Lcom/reandroid/dex/key/MethodKey;)Lcom/reandroid/dex/model/DexMethod;
    .locals 0

    .line 444
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/model/DexClass;->getOrCreateDirectMethod(Lcom/reandroid/dex/key/MethodKey;)Lcom/reandroid/dex/model/DexMethod;

    move-result-object p0

    .line 445
    sget-object p1, Lcom/reandroid/dex/common/AccessFlag;->STATIC:Lcom/reandroid/dex/common/AccessFlag;

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/model/DexMethod;->addAccessFlag(Lcom/reandroid/dex/common/AccessFlag;)V

    return-object p0
.end method

.method public getOrCreateVirtualMethod(Lcom/reandroid/dex/key/MethodKey;)Lcom/reandroid/dex/model/DexMethod;
    .locals 1

    .line 441
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexClass;->getOrCreateClassData()Lcom/reandroid/dex/data/ClassData;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/reandroid/dex/data/ClassData;->getOrCreateVirtual(Lcom/reandroid/dex/key/MethodKey;)Lcom/reandroid/dex/data/MethodDef;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/model/DexClass;->initializeMethod(Lcom/reandroid/dex/data/MethodDef;)Lcom/reandroid/dex/model/DexMethod;

    move-result-object p0

    return-object p0
.end method

.method public getOverriding()Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/model/DexClass;",
            ">;"
        }
    .end annotation

    .line 296
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexClass;->getExtending()Ljava/util/Iterator;

    move-result-object v0

    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexClass;->getImplementations()Ljava/util/Iterator;

    move-result-object p0

    invoke-static {v0, p0}, Lcom/reandroid/utils/collection/CombiningIterator;->two(Ljava/util/Iterator;Ljava/util/Iterator;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public getOverridingAndSuperTypes()Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/model/DexClass;",
            ">;"
        }
    .end annotation

    .line 279
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexClass;->getOverriding()Ljava/util/Iterator;

    move-result-object v0

    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexClass;->getSuperTypes()Ljava/util/Iterator;

    move-result-object p0

    invoke-static {v0, p0}, Lcom/reandroid/utils/collection/CombiningIterator;->two(Ljava/util/Iterator;Ljava/util/Iterator;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public getOverridingKeys(Lcom/reandroid/dex/key/MethodKey;)Ljava/util/Iterator;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/key/MethodKey;",
            ")",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/key/MethodKey;",
            ">;"
        }
    .end annotation

    .line 233
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexClass;->getKey()Lcom/reandroid/dex/key/TypeKey;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/reandroid/dex/key/MethodKey;->changeDeclaring(Lcom/reandroid/dex/key/TypeKey;)Lcom/reandroid/dex/key/MethodKey;

    move-result-object v0

    .line 236
    invoke-direct {p0, p1}, Lcom/reandroid/dex/model/DexClass;->getBridging(Lcom/reandroid/dex/key/MethodKey;)Lcom/reandroid/dex/key/MethodKey;

    move-result-object p1

    invoke-static {p1}, Lcom/reandroid/utils/collection/SingleIterator;->of(Ljava/lang/Object;)Ljava/util/Iterator;

    move-result-object p1

    .line 234
    invoke-static {v0, p1}, Lcom/reandroid/utils/collection/CombiningIterator;->singleOne(Ljava/lang/Object;Ljava/util/Iterator;)Ljava/util/Iterator;

    move-result-object p1

    .line 238
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexClass;->getOverriding()Ljava/util/Iterator;

    move-result-object p0

    new-instance v1, Lcom/reandroid/dex/model/DexClass$$ExternalSyntheticLambda8;

    invoke-direct {v1, v0}, Lcom/reandroid/dex/model/DexClass$$ExternalSyntheticLambda8;-><init>(Lcom/reandroid/dex/key/MethodKey;)V

    invoke-static {p0, v1}, Lcom/reandroid/utils/collection/ComputeIterator;->of(Ljava/util/Iterator;Ljava/util/function/Function;)Ljava/util/Iterator;

    move-result-object p0

    .line 234
    invoke-static {p1, p0}, Lcom/reandroid/utils/collection/CombiningIterator;->of(Ljava/util/Iterator;Ljava/util/Iterator;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public getRequired()Ljava/util/Set;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Lcom/reandroid/dex/model/DexClass;",
            ">;"
        }
    .end annotation

    const/4 v0, 0x0

    .line 89
    invoke-virtual {p0, v0}, Lcom/reandroid/dex/model/DexClass;->getRequired(Ljava/util/function/Predicate;)Ljava/util/Set;

    move-result-object p0

    return-object p0
.end method

.method public getRequired(Ljava/util/function/Predicate;)Ljava/util/Set;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/function/Predicate<",
            "Lcom/reandroid/dex/key/TypeKey;",
            ">;)",
            "Ljava/util/Set<",
            "Lcom/reandroid/dex/model/DexClass;",
            ">;"
        }
    .end annotation

    .line 92
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    .line 93
    invoke-interface {v0, p0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 94
    invoke-direct {p0, p1, v0}, Lcom/reandroid/dex/model/DexClass;->searchRequired(Ljava/util/function/Predicate;Ljava/util/Set;)V

    return-object v0
.end method

.method public getSourceFileName()Ljava/lang/String;
    .locals 0

    .line 515
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexClass;->getId()Lcom/reandroid/dex/id/ClassId;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/id/ClassId;->getSourceFileName()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getStaticConstructor()Lcom/reandroid/dex/model/DexMethod;
    .locals 2

    .line 126
    sget-object v0, Lcom/reandroid/dex/key/MethodKey;->CONSTRUCTOR_STATIC:Lcom/reandroid/dex/key/MethodKey;

    .line 127
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexClass;->getDefining()Lcom/reandroid/dex/key/TypeKey;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/reandroid/dex/key/MethodKey;->changeDeclaring(Lcom/reandroid/dex/key/TypeKey;)Lcom/reandroid/dex/key/MethodKey;

    move-result-object v0

    .line 128
    invoke-virtual {p0, v0}, Lcom/reandroid/dex/model/DexClass;->getDeclaredMethod(Lcom/reandroid/dex/key/MethodKey;)Lcom/reandroid/dex/model/DexMethod;

    move-result-object p0

    return-object p0
.end method

.method public getStaticFields()Ljava/util/Iterator;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/model/DexField;",
            ">;"
        }
    .end annotation

    .line 362
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexClass;->getId()Lcom/reandroid/dex/id/ClassId;

    move-result-object v0

    invoke-virtual {v0}, Lcom/reandroid/dex/id/ClassId;->getStaticFields()Ljava/util/Iterator;

    move-result-object v0

    new-instance v1, Lcom/reandroid/dex/model/DexClass$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0}, Lcom/reandroid/dex/model/DexClass$$ExternalSyntheticLambda1;-><init>(Lcom/reandroid/dex/model/DexClass;)V

    invoke-static {v0, v1}, Lcom/reandroid/utils/collection/ComputeIterator;->of(Ljava/util/Iterator;Ljava/util/function/Function;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public getStaticFieldsCount()I
    .locals 0

    .line 371
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexClass;->getId()Lcom/reandroid/dex/id/ClassId;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/id/ClassId;->getStaticFieldsCount()I

    move-result p0

    return p0
.end method

.method public getSuperClass()Lcom/reandroid/dex/model/DexClass;
    .locals 1

    .line 305
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexClass;->getSuperClassKey()Lcom/reandroid/dex/key/TypeKey;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/model/DexClass;->search(Lcom/reandroid/dex/key/TypeKey;)Lcom/reandroid/dex/model/DexClass;

    move-result-object p0

    return-object p0
.end method

.method public getSuperClassKey()Lcom/reandroid/dex/key/TypeKey;
    .locals 0

    .line 509
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexClass;->getId()Lcom/reandroid/dex/id/ClassId;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/id/ClassId;->getSuperClassKey()Lcom/reandroid/dex/key/TypeKey;

    move-result-object p0

    return-object p0
.end method

.method public getSuperTypes()Ljava/util/Iterator;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/model/DexClass;",
            ">;"
        }
    .end annotation

    .line 284
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexClass;->getSuperClass()Lcom/reandroid/dex/model/DexClass;

    move-result-object v0

    invoke-static {v0}, Lcom/reandroid/utils/collection/SingleIterator;->of(Ljava/lang/Object;)Ljava/util/Iterator;

    move-result-object v0

    .line 285
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexClass;->getInterfaceClasses()Ljava/util/Iterator;

    move-result-object v1

    .line 283
    invoke-static {v0, v1}, Lcom/reandroid/utils/collection/CombiningIterator;->two(Ljava/util/Iterator;Ljava/util/Iterator;)Ljava/util/Iterator;

    move-result-object v0

    .line 287
    new-instance v1, Lcom/reandroid/dex/model/DexClass$2;

    invoke-direct {v1, p0, v0}, Lcom/reandroid/dex/model/DexClass$2;-><init>(Lcom/reandroid/dex/model/DexClass;Ljava/util/Iterator;)V

    .line 293
    new-instance v0, Lcom/reandroid/utils/collection/UniqueIterator;

    invoke-direct {v0, v1}, Lcom/reandroid/utils/collection/UniqueIterator;-><init>(Ljava/util/Iterator;)V

    invoke-virtual {v0, p0}, Lcom/reandroid/utils/collection/UniqueIterator;->exclude(Ljava/lang/Object;)Lcom/reandroid/utils/collection/UniqueIterator;

    move-result-object p0

    return-object p0
.end method

.method public getVirtualMethods()Ljava/util/Iterator;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/model/DexMethod;",
            ">;"
        }
    .end annotation

    .line 415
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexClass;->getId()Lcom/reandroid/dex/id/ClassId;

    move-result-object v0

    invoke-virtual {v0}, Lcom/reandroid/dex/id/ClassId;->getVirtualMethods()Ljava/util/Iterator;

    move-result-object v0

    new-instance v1, Lcom/reandroid/dex/model/DexClass$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lcom/reandroid/dex/model/DexClass$$ExternalSyntheticLambda0;-><init>(Lcom/reandroid/dex/model/DexClass;)V

    invoke-static {v0, v1}, Lcom/reandroid/utils/collection/ComputeIterator;->of(Ljava/util/Iterator;Ljava/util/function/Function;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public getVirtualMethodsCount()I
    .locals 0

    .line 424
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexClass;->getId()Lcom/reandroid/dex/id/ClassId;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/id/ClassId;->getVirtualMethodsCount()I

    move-result p0

    return p0
.end method

.method public hasDirectMethods()Z
    .locals 0

    .line 429
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexClass;->getId()Lcom/reandroid/dex/id/ClassId;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/id/ClassId;->hasDirectMethods()Z

    move-result p0

    return p0
.end method

.method public hasInstanceFields()Z
    .locals 0

    .line 383
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexClass;->getId()Lcom/reandroid/dex/id/ClassId;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/id/ClassId;->hasInstanceFields()Z

    move-result p0

    return p0
.end method

.method public hasStaticFields()Z
    .locals 0

    .line 379
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexClass;->getId()Lcom/reandroid/dex/id/ClassId;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/id/ClassId;->hasStaticFields()Z

    move-result p0

    return p0
.end method

.method public hasVirtualMethods()Z
    .locals 0

    .line 433
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexClass;->getId()Lcom/reandroid/dex/id/ClassId;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/id/ClassId;->hasVirtualMethods()Z

    move-result p0

    return p0
.end method

.method public hashCode()I
    .locals 0

    .line 713
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexClass;->getKey()Lcom/reandroid/dex/key/TypeKey;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/key/TypeKey;->hashCode()I

    move-result p0

    return p0
.end method

.method initializeField(Lcom/reandroid/dex/data/FieldDef;)Lcom/reandroid/dex/model/DexField;
    .locals 1

    .line 450
    new-instance v0, Lcom/reandroid/dex/model/DexField;

    invoke-direct {v0, p0, p1}, Lcom/reandroid/dex/model/DexField;-><init>(Lcom/reandroid/dex/model/DexClass;Lcom/reandroid/dex/data/FieldDef;)V

    return-object v0
.end method

.method initializeMethod(Lcom/reandroid/dex/data/MethodDef;)Lcom/reandroid/dex/model/DexMethod;
    .locals 1

    .line 453
    new-instance v0, Lcom/reandroid/dex/model/DexMethod;

    invoke-direct {v0, p0, p1}, Lcom/reandroid/dex/model/DexMethod;-><init>(Lcom/reandroid/dex/model/DexClass;Lcom/reandroid/dex/data/MethodDef;)V

    return-object v0
.end method

.method public isInstance(Lcom/reandroid/dex/key/TypeKey;)Z
    .locals 6

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return v0

    .line 311
    :cond_0
    sget-object v1, Lcom/reandroid/dex/key/TypeKey;->OBJECT:Lcom/reandroid/dex/key/TypeKey;

    invoke-virtual {p1, v1}, Lcom/reandroid/dex/key/TypeKey;->equals(Ljava/lang/Object;)Z

    move-result v1

    const/4 v2, 0x1

    if-eqz v1, :cond_1

    return v2

    .line 314
    :cond_1
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexClass;->getSuperClassKey()Lcom/reandroid/dex/key/TypeKey;

    move-result-object v1

    .line 315
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexClass;->getKey()Lcom/reandroid/dex/key/TypeKey;

    move-result-object v3

    invoke-virtual {p1, v3}, Lcom/reandroid/dex/key/TypeKey;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_8

    invoke-virtual {p1, v1}, Lcom/reandroid/dex/key/TypeKey;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_8

    .line 318
    invoke-virtual {p0, v1}, Lcom/reandroid/dex/model/DexClass;->search(Lcom/reandroid/dex/key/TypeKey;)Lcom/reandroid/dex/model/DexClass;

    move-result-object v3

    if-eqz v3, :cond_2

    .line 319
    invoke-virtual {v3, p1}, Lcom/reandroid/dex/model/DexClass;->isInstance(Lcom/reandroid/dex/key/TypeKey;)Z

    move-result v4

    if-eqz v4, :cond_2

    .line 320
    invoke-virtual {v3, p1}, Lcom/reandroid/dex/model/DexClass;->isInstance(Lcom/reandroid/dex/key/TypeKey;)Z

    move-result v4

    if-eqz v4, :cond_2

    return v2

    .line 324
    :cond_2
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexClass;->getInterfacesKey()Lcom/reandroid/dex/key/TypeListKey;

    move-result-object v4

    .line 325
    invoke-virtual {v4, p1}, Lcom/reandroid/dex/key/TypeListKey;->contains(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_3

    return v2

    :cond_3
    if-nez v3, :cond_4

    .line 328
    invoke-static {v1, p1}, Lcom/reandroid/common/ReflectionUtil;->isInstanceReflection(Lcom/reandroid/dex/key/TypeKey;Lcom/reandroid/dex/key/TypeKey;)Z

    move-result v1

    if-eqz v1, :cond_4

    return v2

    .line 331
    :cond_4
    invoke-virtual {v4}, Lcom/reandroid/dex/key/TypeListKey;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_5
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_7

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/reandroid/dex/key/TypeKey;

    .line 332
    invoke-virtual {p0, v3}, Lcom/reandroid/dex/model/DexClass;->search(Lcom/reandroid/dex/key/TypeKey;)Lcom/reandroid/dex/model/DexClass;

    move-result-object v4

    if-eqz v4, :cond_6

    .line 334
    invoke-virtual {v4, p1}, Lcom/reandroid/dex/model/DexClass;->isInstance(Lcom/reandroid/dex/key/TypeKey;)Z

    move-result v3

    if-eqz v3, :cond_5

    return v2

    .line 337
    :cond_6
    invoke-static {v3, p1}, Lcom/reandroid/common/ReflectionUtil;->isInstanceReflection(Lcom/reandroid/dex/key/TypeKey;Lcom/reandroid/dex/key/TypeKey;)Z

    move-result v3

    if-eqz v3, :cond_5

    return v2

    :cond_7
    return v0

    :cond_8
    return v2
.end method

.method public parseField(Lcom/reandroid/dex/smali/SmaliReader;)Lcom/reandroid/dex/model/DexField;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 672
    new-instance v0, Lcom/reandroid/dex/smali/model/SmaliField;

    invoke-direct {v0}, Lcom/reandroid/dex/smali/model/SmaliField;-><init>()V

    .line 673
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexClass;->getKey()Lcom/reandroid/dex/key/TypeKey;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/reandroid/dex/smali/model/SmaliField;->setDefining(Lcom/reandroid/dex/key/TypeKey;)V

    .line 674
    invoke-virtual {v0, p1}, Lcom/reandroid/dex/smali/model/SmaliField;->parse(Lcom/reandroid/dex/smali/SmaliReader;)V

    .line 675
    invoke-virtual {v0}, Lcom/reandroid/dex/smali/model/SmaliField;->getKey()Lcom/reandroid/dex/key/FieldKey;

    move-result-object p1

    .line 677
    invoke-virtual {v0}, Lcom/reandroid/dex/smali/model/SmaliField;->isInstance()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 678
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/model/DexClass;->getOrCreateInstanceField(Lcom/reandroid/dex/key/FieldKey;)Lcom/reandroid/dex/model/DexField;

    move-result-object p0

    goto :goto_0

    .line 680
    :cond_0
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/model/DexClass;->getOrCreateStaticField(Lcom/reandroid/dex/key/FieldKey;)Lcom/reandroid/dex/model/DexField;

    move-result-object p0

    .line 682
    :goto_0
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexField;->getDefinition()Lcom/reandroid/dex/data/FieldDef;

    move-result-object p1

    invoke-virtual {p1, v0}, Lcom/reandroid/dex/data/FieldDef;->fromSmali(Lcom/reandroid/dex/smali/model/Smali;)V

    return-object p0
.end method

.method public parseInterfaces(Lcom/reandroid/dex/smali/SmaliReader;)Lcom/reandroid/dex/model/DexField;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 686
    new-instance v0, Lcom/reandroid/dex/smali/model/SmaliField;

    invoke-direct {v0}, Lcom/reandroid/dex/smali/model/SmaliField;-><init>()V

    .line 687
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexClass;->getKey()Lcom/reandroid/dex/key/TypeKey;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/reandroid/dex/smali/model/SmaliField;->setDefining(Lcom/reandroid/dex/key/TypeKey;)V

    .line 688
    invoke-virtual {v0, p1}, Lcom/reandroid/dex/smali/model/SmaliField;->parse(Lcom/reandroid/dex/smali/SmaliReader;)V

    .line 689
    invoke-virtual {v0}, Lcom/reandroid/dex/smali/model/SmaliField;->getKey()Lcom/reandroid/dex/key/FieldKey;

    move-result-object p1

    .line 691
    invoke-virtual {v0}, Lcom/reandroid/dex/smali/model/SmaliField;->isInstance()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 692
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/model/DexClass;->getOrCreateInstanceField(Lcom/reandroid/dex/key/FieldKey;)Lcom/reandroid/dex/model/DexField;

    move-result-object p0

    goto :goto_0

    .line 694
    :cond_0
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/model/DexClass;->getOrCreateStaticField(Lcom/reandroid/dex/key/FieldKey;)Lcom/reandroid/dex/model/DexField;

    move-result-object p0

    .line 696
    :goto_0
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexField;->getDefinition()Lcom/reandroid/dex/data/FieldDef;

    move-result-object p1

    invoke-virtual {p1, v0}, Lcom/reandroid/dex/data/FieldDef;->fromSmali(Lcom/reandroid/dex/smali/model/Smali;)V

    return-object p0
.end method

.method public parseMethod(Lcom/reandroid/dex/smali/SmaliReader;)Lcom/reandroid/dex/model/DexMethod;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 658
    new-instance v0, Lcom/reandroid/dex/smali/model/SmaliMethod;

    invoke-direct {v0}, Lcom/reandroid/dex/smali/model/SmaliMethod;-><init>()V

    .line 659
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexClass;->getKey()Lcom/reandroid/dex/key/TypeKey;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/reandroid/dex/smali/model/SmaliMethod;->setDefining(Lcom/reandroid/dex/key/TypeKey;)V

    .line 660
    invoke-virtual {v0, p1}, Lcom/reandroid/dex/smali/model/SmaliMethod;->parse(Lcom/reandroid/dex/smali/SmaliReader;)V

    .line 661
    invoke-virtual {v0}, Lcom/reandroid/dex/smali/model/SmaliMethod;->getKey()Lcom/reandroid/dex/key/MethodKey;

    move-result-object p1

    .line 663
    invoke-virtual {v0}, Lcom/reandroid/dex/smali/model/SmaliMethod;->isDirect()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 664
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/model/DexClass;->getOrCreateDirectMethod(Lcom/reandroid/dex/key/MethodKey;)Lcom/reandroid/dex/model/DexMethod;

    move-result-object p0

    goto :goto_0

    .line 666
    :cond_0
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/model/DexClass;->getOrCreateVirtualMethod(Lcom/reandroid/dex/key/MethodKey;)Lcom/reandroid/dex/model/DexMethod;

    move-result-object p0

    .line 668
    :goto_0
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexMethod;->getDefinition()Lcom/reandroid/dex/data/MethodDef;

    move-result-object p1

    invoke-virtual {p1, v0}, Lcom/reandroid/dex/data/MethodDef;->fromSmali(Lcom/reandroid/dex/smali/model/Smali;)V

    return-object p0
.end method

.method public removeInterface(Lcom/reandroid/dex/key/TypeKey;)V
    .locals 1

    .line 541
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexClass;->getInterfacesKey()Lcom/reandroid/dex/key/TypeListKey;

    move-result-object v0

    .line 542
    invoke-virtual {v0, p1}, Lcom/reandroid/dex/key/TypeListKey;->remove(Lcom/reandroid/dex/key/TypeKey;)Lcom/reandroid/dex/key/TypeListKey;

    move-result-object p1

    .line 543
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexClass;->getId()Lcom/reandroid/dex/id/ClassId;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/id/ClassId;->setInterfaces(Lcom/reandroid/dex/key/TypeListKey;)V

    return-void
.end method

.method public removeSelf()V
    .locals 0

    .line 643
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexClass;->getDefinition()Lcom/reandroid/dex/id/ClassId;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/id/ClassId;->removeSelf()V

    return-void
.end method

.method public replaceKeys(Lcom/reandroid/dex/key/Key;Lcom/reandroid/dex/key/Key;)V
    .locals 0

    .line 86
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexClass;->getId()Lcom/reandroid/dex/id/ClassId;

    move-result-object p0

    invoke-virtual {p0, p1, p2}, Lcom/reandroid/dex/id/ClassId;->replaceKeys(Lcom/reandroid/dex/key/Key;Lcom/reandroid/dex/key/Key;)V

    return-void
.end method

.method search(Lcom/reandroid/dex/key/TypeKey;)Lcom/reandroid/dex/model/DexClass;
    .locals 0

    .line 525
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexClass;->getClassRepository()Lcom/reandroid/dex/model/DexClassRepository;

    move-result-object p0

    invoke-interface {p0, p1}, Lcom/reandroid/dex/model/DexClassRepository;->getDexClass(Lcom/reandroid/dex/key/TypeKey;)Lcom/reandroid/dex/model/DexClass;

    move-result-object p0

    return-object p0
.end method

.method public setSourceFile(Ljava/lang/String;)V
    .locals 0

    .line 518
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexClass;->getId()Lcom/reandroid/dex/id/ClassId;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/id/ClassId;->setSourceFile(Ljava/lang/String;)V

    return-void
.end method

.method public setSuperClass(Lcom/reandroid/dex/key/TypeKey;)V
    .locals 0

    .line 512
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexClass;->getId()Lcom/reandroid/dex/id/ClassId;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/id/ClassId;->setSuperClass(Lcom/reandroid/dex/key/TypeKey;)V

    return-void
.end method

.method public toSmali()Ljava/lang/String;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 705
    invoke-static {p0}, Lcom/reandroid/dex/smali/SmaliWriter;->toString(Lcom/reandroid/dex/smali/SmaliFormat;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public toSmali(Lcom/reandroid/dex/smali/SmaliWriter;)Ljava/lang/String;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 708
    invoke-static {p1, p0}, Lcom/reandroid/dex/smali/SmaliWriter;->toString(Lcom/reandroid/dex/smali/SmaliWriter;Lcom/reandroid/dex/smali/SmaliFormat;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public toString()Ljava/lang/String;
    .locals 0

    .line 732
    invoke-static {p0}, Lcom/reandroid/dex/smali/SmaliWriter;->toStringSafe(Lcom/reandroid/dex/smali/SmaliFormat;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public updateDalvikInnerClassName(Ljava/lang/String;)V
    .locals 0

    .line 626
    invoke-static {p0}, Lcom/reandroid/dex/dalvik/DalvikInnerClass;->of(Lcom/reandroid/dex/program/AnnotatedProgram;)Lcom/reandroid/dex/dalvik/DalvikInnerClass;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 628
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/dalvik/DalvikInnerClass;->setName(Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public usedTypes()Ljava/util/Iterator;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/key/TypeKey;",
            ">;"
        }
    .end annotation

    .line 115
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexClass;->getId()Lcom/reandroid/dex/id/ClassId;

    move-result-object v0

    invoke-virtual {v0}, Lcom/reandroid/dex/id/ClassId;->usedIds()Ljava/util/Iterator;

    move-result-object v0

    new-instance v1, Lcom/reandroid/dex/model/DexClass$$ExternalSyntheticLambda3;

    invoke-direct {v1}, Lcom/reandroid/dex/model/DexClass$$ExternalSyntheticLambda3;-><init>()V

    invoke-static {v0, v1}, Lcom/reandroid/utils/collection/ComputeIterator;->of(Ljava/util/Iterator;Ljava/util/function/Function;)Ljava/util/Iterator;

    move-result-object v0

    .line 116
    new-instance v1, Lcom/reandroid/dex/model/DexClass$1;

    invoke-direct {v1, p0, v0}, Lcom/reandroid/dex/model/DexClass$1;-><init>(Lcom/reandroid/dex/model/DexClass;Ljava/util/Iterator;)V

    .line 123
    const-class p0, Lcom/reandroid/dex/key/TypeKey;

    invoke-static {v1, p0}, Lcom/reandroid/utils/collection/InstanceIterator;->of(Ljava/util/Iterator;Ljava/lang/Class;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public usesNative()Z
    .locals 3

    .line 66
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexClass;->isNative()Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    return v1

    .line 69
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexClass;->declaredMethods()Ljava/util/Iterator;

    move-result-object v0

    .line 70
    :cond_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    .line 71
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/reandroid/dex/model/DexMethod;

    .line 72
    invoke-virtual {v2}, Lcom/reandroid/dex/model/DexMethod;->isNative()Z

    move-result v2

    if-eqz v2, :cond_1

    return v1

    .line 76
    :cond_2
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexClass;->declaredFields()Ljava/util/Iterator;

    move-result-object p0

    .line 77
    :cond_3
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_4

    .line 78
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/dex/model/DexField;

    .line 79
    invoke-virtual {v0}, Lcom/reandroid/dex/model/DexField;->isNative()Z

    move-result v0

    if-eqz v0, :cond_3

    return v1

    :cond_4
    const/4 p0, 0x0

    return p0
.end method

.method public writeSmali(Lcom/reandroid/dex/smali/SmaliWriter;Ljava/io/File;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 700
    invoke-virtual {p1, p2}, Lcom/reandroid/dex/smali/SmaliWriter;->setWriter(Ljava/io/File;)V

    .line 701
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/model/DexClass;->append(Lcom/reandroid/dex/smali/SmaliWriter;)V

    .line 702
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliWriter;->close()V

    return-void
.end method
