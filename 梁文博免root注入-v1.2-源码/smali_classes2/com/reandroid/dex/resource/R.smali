.class public Lcom/reandroid/dex/resource/R;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Iterable;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/lang/Iterable<",
        "Lcom/reandroid/dex/resource/RTypeItem;",
        ">;"
    }
.end annotation


# instance fields
.field private final dexClass:Lcom/reandroid/dex/model/DexClass;

.field private final typeList:Lcom/reandroid/utils/collection/ArrayCollection;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/utils/collection/ArrayCollection<",
            "Lcom/reandroid/dex/resource/RTypeItem;",
            ">;"
        }
    .end annotation
.end field

.field private typeListLoaded:Z


# direct methods
.method public constructor <init>(Lcom/reandroid/dex/model/DexClass;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/reandroid/dex/resource/R;->dexClass:Lcom/reandroid/dex/model/DexClass;

    new-instance p1, Lcom/reandroid/utils/collection/ArrayCollection;

    invoke-direct {p1}, Lcom/reandroid/utils/collection/ArrayCollection;-><init>()V

    iput-object p1, p0, Lcom/reandroid/dex/resource/R;->typeList:Lcom/reandroid/utils/collection/ArrayCollection;

    return-void
.end method

.method private containsOnMembers(Lcom/reandroid/dex/key/TypeKey;)Z
    .locals 0

    invoke-virtual {p0}, Lcom/reandroid/dex/resource/R;->getDexClass()Lcom/reandroid/dex/model/DexClass;

    move-result-object p0

    invoke-static {p0}, Lcom/reandroid/dex/dalvik/DalvikMemberClass;->of(Lcom/reandroid/dex/program/AnnotatedProgram;)Lcom/reandroid/dex/dalvik/DalvikMemberClass;

    move-result-object p0

    if-eqz p0, :cond_0

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/dalvik/DalvikMemberClass;->contains(Lcom/reandroid/dex/key/TypeKey;)Z

    move-result p0

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method static create(Lcom/reandroid/dex/model/DexClass;)Lcom/reandroid/dex/resource/R;
    .locals 1

    if-eqz p0, :cond_0

    new-instance v0, Lcom/reandroid/dex/resource/R;

    invoke-direct {v0, p0}, Lcom/reandroid/dex/resource/R;-><init>(Lcom/reandroid/dex/model/DexClass;)V

    return-object v0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method static createValid(Lcom/reandroid/dex/model/DexClass;)Lcom/reandroid/dex/resource/R;
    .locals 1

    invoke-static {p0}, Lcom/reandroid/dex/resource/R;->create(Lcom/reandroid/dex/model/DexClass;)Lcom/reandroid/dex/resource/R;

    move-result-object p0

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Lcom/reandroid/dex/resource/R;->isValid()Z

    move-result v0

    if-eqz v0, :cond_0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public static findAll(Lcom/reandroid/dex/model/DexClassRepository;)Ljava/util/Iterator;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/model/DexClassRepository;",
            ")",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/resource/R;",
            ">;"
        }
    .end annotation

    invoke-interface {p0}, Lcom/reandroid/dex/model/DexClassRepository;->getDexClasses()Ljava/util/Iterator;

    move-result-object p0

    invoke-static {p0}, Lcom/reandroid/dex/resource/R;->findAll(Ljava/util/Iterator;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public static findAll(Ljava/util/Iterator;)Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Iterator<",
            "+",
            "Lcom/reandroid/dex/model/DexClass;",
            ">;)",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/resource/R;",
            ">;"
        }
    .end annotation

    new-instance v0, Lcom/reandroid/dex/resource/R$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lcom/reandroid/dex/resource/R$$ExternalSyntheticLambda0;-><init>()V

    invoke-static {p0, v0}, Lcom/reandroid/utils/collection/ComputeIterator;->of(Ljava/util/Iterator;Ljava/util/function/Function;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method private isTypesValid()Z
    .locals 3

    invoke-virtual {p0}, Lcom/reandroid/dex/resource/R;->iterator()Ljava/util/Iterator;

    move-result-object p0

    const/4 v0, 0x0

    move v1, v0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/reandroid/dex/resource/RTypeItem;

    invoke-virtual {v1}, Lcom/reandroid/dex/resource/RTypeItem;->isValid()Z

    move-result v1

    if-nez v1, :cond_0

    return v0

    :cond_0
    const/4 v1, 0x1

    goto :goto_0

    :cond_1
    return v1
.end method

.method private loadTypes()V
    .locals 3

    iget-boolean v0, p0, Lcom/reandroid/dex/resource/R;->typeListLoaded:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/reandroid/dex/resource/R;->typeListLoaded:Z

    iget-object v0, p0, Lcom/reandroid/dex/resource/R;->typeList:Lcom/reandroid/utils/collection/ArrayCollection;

    invoke-virtual {v0}, Lcom/reandroid/utils/collection/ArrayCollection;->clear()V

    invoke-virtual {p0}, Lcom/reandroid/dex/resource/R;->getDexClass()Lcom/reandroid/dex/model/DexClass;

    move-result-object v1

    invoke-virtual {v1}, Lcom/reandroid/dex/model/DexClass;->getClassRepository()Lcom/reandroid/dex/model/DexClassRepository;

    move-result-object v1

    invoke-interface {v1}, Lcom/reandroid/dex/model/DexClassRepository;->getDexClasses()Ljava/util/Iterator;

    move-result-object v1

    new-instance v2, Lcom/reandroid/dex/resource/R$$ExternalSyntheticLambda1;

    invoke-direct {v2, p0}, Lcom/reandroid/dex/resource/R$$ExternalSyntheticLambda1;-><init>(Lcom/reandroid/dex/resource/R;)V

    invoke-static {v1, v2}, Lcom/reandroid/utils/collection/ComputeIterator;->of(Ljava/util/Iterator;Ljava/util/function/Function;)Ljava/util/Iterator;

    move-result-object p0

    invoke-virtual {v0, p0}, Lcom/reandroid/utils/collection/ArrayCollection;->addAll(Ljava/util/Iterator;)V

    return-void
.end method


# virtual methods
.method public appendJava(Lcom/reandroid/dex/smali/SmaliWriter;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-direct {p0}, Lcom/reandroid/dex/resource/R;->loadTypes()V

    invoke-virtual {p0}, Lcom/reandroid/dex/resource/R;->getDexClass()Lcom/reandroid/dex/model/DexClass;

    move-result-object v0

    const-string v1, "package "

    invoke-virtual {p1, v1}, Lcom/reandroid/dex/smali/SmaliWriter;->append(Ljava/lang/CharSequence;)Lcom/reandroid/dex/smali/SmaliWriter;

    invoke-virtual {v0}, Lcom/reandroid/dex/model/DexClass;->getKey()Lcom/reandroid/dex/key/TypeKey;

    move-result-object v1

    invoke-virtual {v1}, Lcom/reandroid/dex/key/TypeKey;->getPackageSourceName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Lcom/reandroid/dex/smali/SmaliWriter;->append(Ljava/lang/CharSequence;)Lcom/reandroid/dex/smali/SmaliWriter;

    const/16 v1, 0x3b

    invoke-virtual {p1, v1}, Lcom/reandroid/dex/smali/SmaliWriter;->append(C)Lcom/reandroid/dex/smali/SmaliWriter;

    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliWriter;->newLine()V

    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliWriter;->newLine()V

    invoke-virtual {v0}, Lcom/reandroid/dex/model/DexClass;->getAccessFlags()Ljava/util/Iterator;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/reandroid/dex/smali/SmaliWriter;->appendModifiers(Ljava/util/Iterator;)V

    const-string v0, "class "

    invoke-virtual {p1, v0}, Lcom/reandroid/dex/smali/SmaliWriter;->append(Ljava/lang/CharSequence;)Lcom/reandroid/dex/smali/SmaliWriter;

    invoke-virtual {p0}, Lcom/reandroid/dex/resource/R;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/reandroid/dex/smali/SmaliWriter;->append(Ljava/lang/CharSequence;)Lcom/reandroid/dex/smali/SmaliWriter;

    const-string v0, " {"

    invoke-virtual {p1, v0}, Lcom/reandroid/dex/smali/SmaliWriter;->append(Ljava/lang/CharSequence;)Lcom/reandroid/dex/smali/SmaliWriter;

    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliWriter;->indentPlus()V

    invoke-virtual {p0}, Lcom/reandroid/dex/resource/R;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/dex/resource/RTypeItem;

    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliWriter;->newLine()V

    invoke-virtual {v0, p1}, Lcom/reandroid/dex/resource/RTypeItem;->appendJava(Lcom/reandroid/dex/smali/SmaliWriter;)V

    goto :goto_0

    :cond_0
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliWriter;->indentMinus()V

    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliWriter;->newLine()V

    const/16 p0, 0x7d

    invoke-virtual {p1, p0}, Lcom/reandroid/dex/smali/SmaliWriter;->append(C)Lcom/reandroid/dex/smali/SmaliWriter;

    return-void
.end method

.method createStyleableType(Lcom/reandroid/dex/model/DexClass;)Lcom/reandroid/dex/resource/RStyleableType;
    .locals 0

    if-eqz p1, :cond_0

    new-instance p0, Lcom/reandroid/dex/resource/RStyleableType;

    invoke-direct {p0, p1}, Lcom/reandroid/dex/resource/RStyleableType;-><init>(Lcom/reandroid/dex/model/DexClass;)V

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method createType(Lcom/reandroid/dex/model/DexClass;)Lcom/reandroid/dex/resource/RType;
    .locals 0

    if-eqz p1, :cond_0

    new-instance p0, Lcom/reandroid/dex/resource/RType;

    invoke-direct {p0, p1}, Lcom/reandroid/dex/resource/RType;-><init>(Lcom/reandroid/dex/model/DexClass;)V

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method createWithCheck(Lcom/reandroid/dex/model/DexClass;)Lcom/reandroid/dex/resource/RTypeItem;
    .locals 2

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/resource/R;->isChild(Lcom/reandroid/dex/model/DexClass;)Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/resource/R;->createType(Lcom/reandroid/dex/model/DexClass;)Lcom/reandroid/dex/resource/RType;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/reandroid/dex/resource/RTypeItem;->isValid()Z

    move-result v1

    if-eqz v1, :cond_0

    return-object v0

    :cond_0
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/resource/R;->createStyleableType(Lcom/reandroid/dex/model/DexClass;)Lcom/reandroid/dex/resource/RStyleableType;

    move-result-object p0

    if-eqz p0, :cond_1

    invoke-virtual {p0}, Lcom/reandroid/dex/resource/RTypeItem;->isValid()Z

    move-result p1

    if-eqz p1, :cond_1

    return-object p0

    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 1

    if-ne p1, p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    instance-of v0, p1, Lcom/reandroid/dex/resource/R;

    if-nez v0, :cond_1

    const/4 p0, 0x0

    return p0

    :cond_1
    check-cast p1, Lcom/reandroid/dex/resource/R;

    invoke-virtual {p0}, Lcom/reandroid/dex/resource/R;->getKey()Lcom/reandroid/dex/key/TypeKey;

    move-result-object p0

    invoke-virtual {p1}, Lcom/reandroid/dex/resource/R;->getKey()Lcom/reandroid/dex/key/TypeKey;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/key/TypeKey;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public getDexClass()Lcom/reandroid/dex/model/DexClass;
    .locals 0

    iget-object p0, p0, Lcom/reandroid/dex/resource/R;->dexClass:Lcom/reandroid/dex/model/DexClass;

    return-object p0
.end method

.method public getKey()Lcom/reandroid/dex/key/TypeKey;
    .locals 0

    invoke-virtual {p0}, Lcom/reandroid/dex/resource/R;->getDexClass()Lcom/reandroid/dex/model/DexClass;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexClass;->getKey()Lcom/reandroid/dex/key/TypeKey;

    move-result-object p0

    return-object p0
.end method

.method public getName()Ljava/lang/String;
    .locals 0

    invoke-virtual {p0}, Lcom/reandroid/dex/resource/R;->getKey()Lcom/reandroid/dex/key/TypeKey;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/key/TypeKey;->getSimpleInnerName()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getRDeclareStyleables()Ljava/util/Iterator;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/resource/RDeclareStyleable;",
            ">;"
        }
    .end annotation

    new-instance v0, Lcom/reandroid/dex/resource/R$1;

    invoke-virtual {p0}, Lcom/reandroid/dex/resource/R;->getStyleables()Ljava/util/Iterator;

    move-result-object v1

    invoke-direct {v0, p0, v1}, Lcom/reandroid/dex/resource/R$1;-><init>(Lcom/reandroid/dex/resource/R;Ljava/util/Iterator;)V

    new-instance p0, Lcom/reandroid/utils/collection/UniqueIterator;

    invoke-direct {p0, v0}, Lcom/reandroid/utils/collection/UniqueIterator;-><init>(Ljava/util/Iterator;)V

    return-object p0
.end method

.method public getStyleables()Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/resource/RStyleableType;",
            ">;"
        }
    .end annotation

    invoke-virtual {p0}, Lcom/reandroid/dex/resource/R;->getTypeList()Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    const-class v0, Lcom/reandroid/dex/resource/RStyleableType;

    invoke-static {p0, v0}, Lcom/reandroid/utils/collection/InstanceIterator;->of(Ljava/util/Iterator;Ljava/lang/Class;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public getTypeList()Ljava/util/List;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/reandroid/dex/resource/RTypeItem;",
            ">;"
        }
    .end annotation

    invoke-direct {p0}, Lcom/reandroid/dex/resource/R;->loadTypes()V

    iget-object p0, p0, Lcom/reandroid/dex/resource/R;->typeList:Lcom/reandroid/utils/collection/ArrayCollection;

    return-object p0
.end method

.method public hashCode()I
    .locals 0

    invoke-virtual {p0}, Lcom/reandroid/dex/resource/R;->getKey()Lcom/reandroid/dex/key/TypeKey;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/key/TypeKey;->hashCode()I

    move-result p0

    return p0
.end method

.method isChild(Lcom/reandroid/dex/model/DexClass;)Z
    .locals 3

    const/4 v0, 0x0

    if-eqz p1, :cond_3

    invoke-virtual {p1}, Lcom/reandroid/dex/model/DexClass;->isAbstract()Z

    move-result v1

    if-nez v1, :cond_3

    invoke-virtual {p1}, Lcom/reandroid/dex/model/DexClass;->isInterface()Z

    move-result v1

    if-nez v1, :cond_3

    invoke-virtual {p1}, Lcom/reandroid/dex/model/DexClass;->isEnum()Z

    move-result v1

    if-nez v1, :cond_3

    invoke-virtual {p0}, Lcom/reandroid/dex/resource/R;->getKey()Lcom/reandroid/dex/key/TypeKey;

    move-result-object v1

    invoke-virtual {p1}, Lcom/reandroid/dex/model/DexClass;->getKey()Lcom/reandroid/dex/key/TypeKey;

    move-result-object p1

    invoke-virtual {v1, p1}, Lcom/reandroid/dex/key/TypeKey;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    return v0

    :cond_0
    invoke-virtual {v1, p1}, Lcom/reandroid/dex/key/TypeKey;->equalsPackage(Lcom/reandroid/dex/key/TypeKey;)Z

    move-result v2

    if-nez v2, :cond_1

    return v0

    :cond_1
    invoke-direct {p0, v1}, Lcom/reandroid/dex/resource/R;->containsOnMembers(Lcom/reandroid/dex/key/TypeKey;)Z

    move-result p0

    if-eqz p0, :cond_2

    const/4 p0, 0x1

    return p0

    :cond_2
    invoke-virtual {p1}, Lcom/reandroid/dex/key/TypeKey;->getEnclosingClass()Lcom/reandroid/dex/key/TypeKey;

    move-result-object p0

    invoke-virtual {v1, p0}, Lcom/reandroid/dex/key/TypeKey;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0

    :cond_3
    return v0
.end method

.method public isValid()Z
    .locals 3

    invoke-virtual {p0}, Lcom/reandroid/dex/resource/R;->getDexClass()Lcom/reandroid/dex/model/DexClass;

    move-result-object v0

    invoke-virtual {v0}, Lcom/reandroid/dex/model/DexClass;->isAbstract()Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_3

    invoke-virtual {v0}, Lcom/reandroid/dex/model/DexClass;->isInterface()Z

    move-result v1

    if-nez v1, :cond_3

    invoke-virtual {v0}, Lcom/reandroid/dex/model/DexClass;->isEnum()Z

    move-result v1

    if-nez v1, :cond_3

    invoke-virtual {v0}, Lcom/reandroid/dex/model/DexClass;->isSynthetic()Z

    move-result v1

    if-nez v1, :cond_3

    invoke-virtual {v0}, Lcom/reandroid/dex/model/DexClass;->declaredFields()Ljava/util/Iterator;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    return v2

    :cond_0
    invoke-virtual {v0}, Lcom/reandroid/dex/model/DexClass;->declaredMethods()Ljava/util/Iterator;

    move-result-object v0

    :cond_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/reandroid/dex/model/DexMethod;

    invoke-virtual {v1}, Lcom/reandroid/dex/model/DexMethod;->isConstructor()Z

    move-result v1

    if-nez v1, :cond_1

    return v2

    :cond_2
    invoke-direct {p0}, Lcom/reandroid/dex/resource/R;->isTypesValid()Z

    move-result p0

    return p0

    :cond_3
    return v2
.end method

.method public iterator()Ljava/util/Iterator;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/resource/RTypeItem;",
            ">;"
        }
    .end annotation

    invoke-virtual {p0}, Lcom/reandroid/dex/resource/R;->getTypeList()Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public refresh()V
    .locals 1

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/reandroid/dex/resource/R;->typeListLoaded:Z

    invoke-direct {p0}, Lcom/reandroid/dex/resource/R;->loadTypes()V

    return-void
.end method

.method public serialize(Lcom/reandroid/arsc/chunk/TableBlock;Lorg/xmlpull/v1/XmlSerializer;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const-string v0, "utf8"

    const/4 v1, 0x0

    invoke-interface {p2, v0, v1}, Lorg/xmlpull/v1/XmlSerializer;->startDocument(Ljava/lang/String;Ljava/lang/Boolean;)V

    const/4 v0, 0x1

    invoke-static {p2, v0}, Lcom/reandroid/apk/XmlHelper;->setIndent(Lorg/xmlpull/v1/XmlSerializer;Z)V

    const-string v0, "resources"

    invoke-interface {p2, v1, v0}, Lorg/xmlpull/v1/XmlSerializer;->startTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    invoke-virtual {p0}, Lcom/reandroid/dex/resource/R;->getRDeclareStyleables()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/reandroid/dex/resource/RDeclareStyleable;

    invoke-virtual {v2, p1, p2}, Lcom/reandroid/dex/resource/RDeclareStyleable;->serialize(Lcom/reandroid/arsc/chunk/TableBlock;Lorg/xmlpull/v1/XmlSerializer;)V

    goto :goto_0

    :cond_0
    invoke-interface {p2, v1, v0}, Lorg/xmlpull/v1/XmlSerializer;->endTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    invoke-interface {p2}, Lorg/xmlpull/v1/XmlSerializer;->endDocument()V

    return-void
.end method

.method public size()I
    .locals 0

    invoke-virtual {p0}, Lcom/reandroid/dex/resource/R;->getTypeList()Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result p0

    return p0
.end method

.method public toJavaString()Ljava/lang/String;
    .locals 2

    new-instance v0, Ljava/io/StringWriter;

    invoke-direct {v0}, Ljava/io/StringWriter;-><init>()V

    new-instance v1, Lcom/reandroid/dex/smali/SmaliWriter;

    invoke-direct {v1}, Lcom/reandroid/dex/smali/SmaliWriter;-><init>()V

    invoke-virtual {v1, v0}, Lcom/reandroid/dex/smali/SmaliWriter;->setWriter(Ljava/io/Writer;)V

    :try_start_0
    invoke-virtual {p0, v1}, Lcom/reandroid/dex/resource/R;->appendJava(Lcom/reandroid/dex/smali/SmaliWriter;)V

    invoke-virtual {v1}, Lcom/reandroid/dex/smali/SmaliWriter;->close()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    invoke-virtual {v0}, Ljava/io/StringWriter;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public toString()Ljava/lang/String;
    .locals 3

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-boolean v1, p0, Lcom/reandroid/dex/resource/R;->typeListLoaded:Z

    if-nez v1, :cond_0

    const-string v2, "NOT-LOADED: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/dex/resource/R;->getKey()Lcom/reandroid/dex/key/TypeKey;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    if-eqz v1, :cond_1

    const-string v1, ", size = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lcom/reandroid/dex/resource/R;->size()I

    move-result p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    :cond_1
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public toXml(Lcom/reandroid/arsc/chunk/TableBlock;)Ljava/lang/String;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    new-instance v0, Ljava/io/StringWriter;

    invoke-direct {v0}, Ljava/io/StringWriter;-><init>()V

    invoke-static {v0}, Lcom/reandroid/xml/XMLFactory;->newSerializer(Ljava/io/Writer;)Lorg/xmlpull/v1/XmlSerializer;

    move-result-object v1

    invoke-virtual {p0, p1, v1}, Lcom/reandroid/dex/resource/R;->serialize(Lcom/reandroid/arsc/chunk/TableBlock;Lorg/xmlpull/v1/XmlSerializer;)V

    invoke-interface {v1}, Lorg/xmlpull/v1/XmlSerializer;->flush()V

    invoke-virtual {v0}, Ljava/io/StringWriter;->close()V

    invoke-virtual {v0}, Ljava/io/StringWriter;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
