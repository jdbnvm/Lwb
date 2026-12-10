.class public Lcom/reandroid/dex/data/ClassData;
.super Lcom/reandroid/dex/data/DataItem;

# interfaces
.implements Lcom/reandroid/dex/smali/SmaliFormat;


# instance fields
.field private directMethods:Lcom/reandroid/dex/data/MethodDefArray;

.field private final directMethodsCount:Lcom/reandroid/dex/base/Ule128Item;

.field private instanceFields:Lcom/reandroid/dex/data/FieldDefArray;

.field private final instanceFieldsCount:Lcom/reandroid/dex/base/Ule128Item;

.field private mClassId:Lcom/reandroid/dex/id/ClassId;

.field private staticFields:Lcom/reandroid/dex/data/StaticFieldDefArray;

.field private final staticFieldsCount:Lcom/reandroid/dex/base/Ule128Item;

.field private final virtualMethodCount:Lcom/reandroid/dex/base/Ule128Item;

.field private virtualMethods:Lcom/reandroid/dex/data/MethodDefArray;


# direct methods
.method public constructor <init>()V
    .locals 5

    const/16 v0, 0x8

    invoke-direct {p0, v0}, Lcom/reandroid/dex/data/DataItem;-><init>(I)V

    new-instance v0, Lcom/reandroid/dex/base/Ule128Item;

    invoke-direct {v0}, Lcom/reandroid/dex/base/Ule128Item;-><init>()V

    iput-object v0, p0, Lcom/reandroid/dex/data/ClassData;->staticFieldsCount:Lcom/reandroid/dex/base/Ule128Item;

    new-instance v1, Lcom/reandroid/dex/base/Ule128Item;

    invoke-direct {v1}, Lcom/reandroid/dex/base/Ule128Item;-><init>()V

    iput-object v1, p0, Lcom/reandroid/dex/data/ClassData;->instanceFieldsCount:Lcom/reandroid/dex/base/Ule128Item;

    new-instance v2, Lcom/reandroid/dex/base/Ule128Item;

    invoke-direct {v2}, Lcom/reandroid/dex/base/Ule128Item;-><init>()V

    iput-object v2, p0, Lcom/reandroid/dex/data/ClassData;->directMethodsCount:Lcom/reandroid/dex/base/Ule128Item;

    new-instance v3, Lcom/reandroid/dex/base/Ule128Item;

    invoke-direct {v3}, Lcom/reandroid/dex/base/Ule128Item;-><init>()V

    iput-object v3, p0, Lcom/reandroid/dex/data/ClassData;->virtualMethodCount:Lcom/reandroid/dex/base/Ule128Item;

    const/4 v4, 0x0

    invoke-virtual {p0, v4, v0}, Lcom/reandroid/dex/data/ClassData;->addChildBlock(ILcom/reandroid/arsc/base/Block;)V

    const/4 v0, 0x1

    invoke-virtual {p0, v0, v1}, Lcom/reandroid/dex/data/ClassData;->addChildBlock(ILcom/reandroid/arsc/base/Block;)V

    const/4 v0, 0x2

    invoke-virtual {p0, v0, v2}, Lcom/reandroid/dex/data/ClassData;->addChildBlock(ILcom/reandroid/arsc/base/Block;)V

    const/4 v0, 0x3

    invoke-virtual {p0, v0, v3}, Lcom/reandroid/dex/data/ClassData;->addChildBlock(ILcom/reandroid/arsc/base/Block;)V

    return-void
.end method

.method private getDefArrays()Ljava/util/Iterator;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/data/DefArray<",
            "*>;>;"
        }
    .end annotation

    iget-object v0, p0, Lcom/reandroid/dex/data/ClassData;->staticFields:Lcom/reandroid/dex/data/StaticFieldDefArray;

    invoke-static {v0}, Lcom/reandroid/utils/collection/SingleIterator;->of(Ljava/lang/Object;)Ljava/util/Iterator;

    move-result-object v0

    iget-object v1, p0, Lcom/reandroid/dex/data/ClassData;->instanceFields:Lcom/reandroid/dex/data/FieldDefArray;

    invoke-static {v1}, Lcom/reandroid/utils/collection/SingleIterator;->of(Ljava/lang/Object;)Ljava/util/Iterator;

    move-result-object v1

    iget-object v2, p0, Lcom/reandroid/dex/data/ClassData;->directMethods:Lcom/reandroid/dex/data/MethodDefArray;

    invoke-static {v2}, Lcom/reandroid/utils/collection/SingleIterator;->of(Ljava/lang/Object;)Ljava/util/Iterator;

    move-result-object v2

    iget-object p0, p0, Lcom/reandroid/dex/data/ClassData;->virtualMethods:Lcom/reandroid/dex/data/MethodDefArray;

    invoke-static {p0}, Lcom/reandroid/utils/collection/SingleIterator;->of(Ljava/lang/Object;)Ljava/util/Iterator;

    move-result-object p0

    invoke-static {v0, v1, v2, p0}, Lcom/reandroid/utils/collection/CombiningIterator;->four(Ljava/util/Iterator;Ljava/util/Iterator;Ljava/util/Iterator;Ljava/util/Iterator;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method private initDirectMethodsArray()Lcom/reandroid/dex/data/MethodDefArray;
    .locals 2

    iget-object v0, p0, Lcom/reandroid/dex/data/ClassData;->directMethods:Lcom/reandroid/dex/data/MethodDefArray;

    if-nez v0, :cond_0

    new-instance v0, Lcom/reandroid/dex/data/MethodDefArray;

    iget-object v1, p0, Lcom/reandroid/dex/data/ClassData;->directMethodsCount:Lcom/reandroid/dex/base/Ule128Item;

    invoke-direct {v0, v1}, Lcom/reandroid/dex/data/MethodDefArray;-><init>(Lcom/reandroid/arsc/item/IntegerReference;)V

    iput-object v0, p0, Lcom/reandroid/dex/data/ClassData;->directMethods:Lcom/reandroid/dex/data/MethodDefArray;

    const/4 v1, 0x6

    invoke-virtual {p0, v1, v0}, Lcom/reandroid/dex/data/ClassData;->addChildBlock(ILcom/reandroid/arsc/base/Block;)V

    invoke-virtual {p0}, Lcom/reandroid/dex/data/ClassData;->getClassId()Lcom/reandroid/dex/id/ClassId;

    move-result-object p0

    invoke-virtual {v0, p0}, Lcom/reandroid/dex/data/MethodDefArray;->setClassId(Lcom/reandroid/dex/id/ClassId;)V

    :cond_0
    return-object v0
.end method

.method private initInstanceFieldsArray()Lcom/reandroid/dex/data/FieldDefArray;
    .locals 2

    iget-object v0, p0, Lcom/reandroid/dex/data/ClassData;->instanceFields:Lcom/reandroid/dex/data/FieldDefArray;

    if-nez v0, :cond_0

    new-instance v0, Lcom/reandroid/dex/data/FieldDefArray;

    iget-object v1, p0, Lcom/reandroid/dex/data/ClassData;->instanceFieldsCount:Lcom/reandroid/dex/base/Ule128Item;

    invoke-direct {v0, v1}, Lcom/reandroid/dex/data/FieldDefArray;-><init>(Lcom/reandroid/arsc/item/IntegerReference;)V

    iput-object v0, p0, Lcom/reandroid/dex/data/ClassData;->instanceFields:Lcom/reandroid/dex/data/FieldDefArray;

    const/4 v1, 0x5

    invoke-virtual {p0, v1, v0}, Lcom/reandroid/dex/data/ClassData;->addChildBlock(ILcom/reandroid/arsc/base/Block;)V

    invoke-virtual {p0}, Lcom/reandroid/dex/data/ClassData;->getClassId()Lcom/reandroid/dex/id/ClassId;

    move-result-object p0

    invoke-virtual {v0, p0}, Lcom/reandroid/dex/data/FieldDefArray;->setClassId(Lcom/reandroid/dex/id/ClassId;)V

    :cond_0
    return-object v0
.end method

.method private initStaticFieldsArray()Lcom/reandroid/dex/data/FieldDefArray;
    .locals 2

    iget-object v0, p0, Lcom/reandroid/dex/data/ClassData;->staticFields:Lcom/reandroid/dex/data/StaticFieldDefArray;

    if-nez v0, :cond_0

    new-instance v0, Lcom/reandroid/dex/data/StaticFieldDefArray;

    iget-object v1, p0, Lcom/reandroid/dex/data/ClassData;->staticFieldsCount:Lcom/reandroid/dex/base/Ule128Item;

    invoke-direct {v0, v1}, Lcom/reandroid/dex/data/StaticFieldDefArray;-><init>(Lcom/reandroid/arsc/item/IntegerReference;)V

    iput-object v0, p0, Lcom/reandroid/dex/data/ClassData;->staticFields:Lcom/reandroid/dex/data/StaticFieldDefArray;

    const/4 v1, 0x4

    invoke-virtual {p0, v1, v0}, Lcom/reandroid/dex/data/ClassData;->addChildBlock(ILcom/reandroid/arsc/base/Block;)V

    invoke-virtual {p0}, Lcom/reandroid/dex/data/ClassData;->getClassId()Lcom/reandroid/dex/id/ClassId;

    move-result-object p0

    invoke-virtual {v0, p0}, Lcom/reandroid/dex/data/StaticFieldDefArray;->setClassId(Lcom/reandroid/dex/id/ClassId;)V

    :cond_0
    return-object v0
.end method

.method private initVirtualMethodsArray()Lcom/reandroid/dex/data/MethodDefArray;
    .locals 2

    iget-object v0, p0, Lcom/reandroid/dex/data/ClassData;->virtualMethods:Lcom/reandroid/dex/data/MethodDefArray;

    if-nez v0, :cond_0

    new-instance v0, Lcom/reandroid/dex/data/MethodDefArray;

    iget-object v1, p0, Lcom/reandroid/dex/data/ClassData;->virtualMethodCount:Lcom/reandroid/dex/base/Ule128Item;

    invoke-direct {v0, v1}, Lcom/reandroid/dex/data/MethodDefArray;-><init>(Lcom/reandroid/arsc/item/IntegerReference;)V

    iput-object v0, p0, Lcom/reandroid/dex/data/ClassData;->virtualMethods:Lcom/reandroid/dex/data/MethodDefArray;

    const/4 v1, 0x7

    invoke-virtual {p0, v1, v0}, Lcom/reandroid/dex/data/ClassData;->addChildBlock(ILcom/reandroid/arsc/base/Block;)V

    invoke-virtual {p0}, Lcom/reandroid/dex/data/ClassData;->getClassId()Lcom/reandroid/dex/id/ClassId;

    move-result-object p0

    invoke-virtual {v0, p0}, Lcom/reandroid/dex/data/MethodDefArray;->setClassId(Lcom/reandroid/dex/id/ClassId;)V

    :cond_0
    return-object v0
.end method

.method private static isNullOrEmpty(Lcom/reandroid/dex/data/DefArray;)Z
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/data/DefArray<",
            "*>;)Z"
        }
    .end annotation

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Lcom/reandroid/dex/data/DefArray;->size()I

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    const/4 p0, 0x1

    return p0
.end method


# virtual methods
.method public append(Lcom/reandroid/dex/smali/SmaliWriter;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lcom/reandroid/dex/data/ClassData;->staticFields:Lcom/reandroid/dex/data/StaticFieldDefArray;

    const-string v1, "static fields"

    invoke-virtual {p1, v0, v1}, Lcom/reandroid/dex/smali/SmaliWriter;->appendOptional(Lcom/reandroid/dex/smali/SmaliFormat;Ljava/lang/String;)Z

    iget-object v0, p0, Lcom/reandroid/dex/data/ClassData;->instanceFields:Lcom/reandroid/dex/data/FieldDefArray;

    const-string v1, "instance fields"

    invoke-virtual {p1, v0, v1}, Lcom/reandroid/dex/smali/SmaliWriter;->appendOptional(Lcom/reandroid/dex/smali/SmaliFormat;Ljava/lang/String;)Z

    iget-object v0, p0, Lcom/reandroid/dex/data/ClassData;->directMethods:Lcom/reandroid/dex/data/MethodDefArray;

    const-string v1, "direct methods"

    invoke-virtual {p1, v0, v1}, Lcom/reandroid/dex/smali/SmaliWriter;->appendOptional(Lcom/reandroid/dex/smali/SmaliFormat;Ljava/lang/String;)Z

    iget-object p0, p0, Lcom/reandroid/dex/data/ClassData;->virtualMethods:Lcom/reandroid/dex/data/MethodDefArray;

    const-string v0, "virtual methods"

    invoke-virtual {p1, p0, v0}, Lcom/reandroid/dex/smali/SmaliWriter;->appendOptional(Lcom/reandroid/dex/smali/SmaliFormat;Ljava/lang/String;)Z

    return-void
.end method

.method public editInternal(Lcom/reandroid/arsc/base/Block;)V
    .locals 1

    iget-object v0, p0, Lcom/reandroid/dex/data/ClassData;->staticFields:Lcom/reandroid/dex/data/StaticFieldDefArray;

    if-eqz v0, :cond_0

    invoke-virtual {v0, p1}, Lcom/reandroid/dex/data/StaticFieldDefArray;->editInternal(Lcom/reandroid/arsc/base/Block;)V

    :cond_0
    iget-object v0, p0, Lcom/reandroid/dex/data/ClassData;->instanceFields:Lcom/reandroid/dex/data/FieldDefArray;

    if-eqz v0, :cond_1

    invoke-virtual {v0, p1}, Lcom/reandroid/dex/data/FieldDefArray;->editInternal(Lcom/reandroid/arsc/base/Block;)V

    :cond_1
    iget-object v0, p0, Lcom/reandroid/dex/data/ClassData;->directMethods:Lcom/reandroid/dex/data/MethodDefArray;

    if-eqz v0, :cond_2

    invoke-virtual {v0, p1}, Lcom/reandroid/dex/data/MethodDefArray;->editInternal(Lcom/reandroid/arsc/base/Block;)V

    :cond_2
    iget-object p0, p0, Lcom/reandroid/dex/data/ClassData;->virtualMethods:Lcom/reandroid/dex/data/MethodDefArray;

    if-eqz p0, :cond_3

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/data/MethodDefArray;->editInternal(Lcom/reandroid/arsc/base/Block;)V

    :cond_3
    return-void
.end method

.method public fromSmali(Lcom/reandroid/dex/smali/model/SmaliClass;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p1}, Lcom/reandroid/dex/smali/model/SmaliClass;->getStaticFields()Ljava/util/Iterator;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-direct {p0}, Lcom/reandroid/dex/data/ClassData;->initStaticFieldsArray()Lcom/reandroid/dex/data/FieldDefArray;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/reandroid/dex/data/FieldDefArray;->fromSmali(Ljava/util/Iterator;)V

    :cond_0
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/model/SmaliClass;->getInstanceFields()Ljava/util/Iterator;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-direct {p0}, Lcom/reandroid/dex/data/ClassData;->initInstanceFieldsArray()Lcom/reandroid/dex/data/FieldDefArray;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/reandroid/dex/data/FieldDefArray;->fromSmali(Ljava/util/Iterator;)V

    :cond_1
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/model/SmaliClass;->getDirectMethods()Ljava/util/Iterator;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-direct {p0}, Lcom/reandroid/dex/data/ClassData;->initDirectMethodsArray()Lcom/reandroid/dex/data/MethodDefArray;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/reandroid/dex/data/MethodDefArray;->fromSmali(Ljava/util/Iterator;)V

    :cond_2
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/model/SmaliClass;->getVirtualMethods()Ljava/util/Iterator;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-direct {p0}, Lcom/reandroid/dex/data/ClassData;->initVirtualMethodsArray()Lcom/reandroid/dex/data/MethodDefArray;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/data/MethodDefArray;->fromSmali(Ljava/util/Iterator;)V

    :cond_3
    return-void
.end method

.method public get(Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/data/Def;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/key/Key;",
            ")",
            "Lcom/reandroid/dex/data/Def<",
            "*>;"
        }
    .end annotation

    instance-of v0, p1, Lcom/reandroid/dex/key/FieldKey;

    if-eqz v0, :cond_0

    check-cast p1, Lcom/reandroid/dex/key/FieldKey;

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/data/ClassData;->getField(Lcom/reandroid/dex/key/FieldKey;)Lcom/reandroid/dex/data/FieldDef;

    move-result-object p0

    return-object p0

    :cond_0
    instance-of v0, p1, Lcom/reandroid/dex/key/MethodKey;

    if-eqz v0, :cond_1

    check-cast p1, Lcom/reandroid/dex/key/MethodKey;

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/data/ClassData;->getMethod(Lcom/reandroid/dex/key/MethodKey;)Lcom/reandroid/dex/data/MethodDef;

    move-result-object p0

    return-object p0

    :cond_1
    if-nez p1, :cond_2

    const/4 p0, 0x0

    return-object p0

    :cond_2
    new-instance p0, Ljava/lang/RuntimeException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Unknown key type: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", \'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "\'"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public getClassId()Lcom/reandroid/dex/id/ClassId;
    .locals 0

    iget-object p0, p0, Lcom/reandroid/dex/data/ClassData;->mClassId:Lcom/reandroid/dex/id/ClassId;

    return-object p0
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

    iget-object p0, p0, Lcom/reandroid/dex/data/ClassData;->directMethods:Lcom/reandroid/dex/data/MethodDefArray;

    if-nez p0, :cond_0

    invoke-static {}, Lcom/reandroid/utils/collection/EmptyIterator;->of()Lcom/reandroid/utils/collection/EmptyIterator;

    move-result-object p0

    return-object p0

    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/dex/data/MethodDefArray;->arrayIterator()Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public getDirectMethodsArray()Lcom/reandroid/dex/data/MethodDefArray;
    .locals 0

    iget-object p0, p0, Lcom/reandroid/dex/data/ClassData;->directMethods:Lcom/reandroid/dex/data/MethodDefArray;

    return-object p0
.end method

.method public getDirectMethodsCount()I
    .locals 0

    iget-object p0, p0, Lcom/reandroid/dex/data/ClassData;->directMethods:Lcom/reandroid/dex/data/MethodDefArray;

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Lcom/reandroid/dex/data/MethodDefArray;->size()I

    move-result p0

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public getField(Lcom/reandroid/dex/key/FieldKey;)Lcom/reandroid/dex/data/FieldDef;
    .locals 1

    iget-object v0, p0, Lcom/reandroid/dex/data/ClassData;->staticFields:Lcom/reandroid/dex/data/StaticFieldDefArray;

    if-eqz v0, :cond_0

    invoke-virtual {v0, p1}, Lcom/reandroid/dex/data/FieldDefArray;->get(Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/data/Def;

    move-result-object v0

    check-cast v0, Lcom/reandroid/dex/data/FieldDef;

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    if-nez v0, :cond_1

    iget-object p0, p0, Lcom/reandroid/dex/data/ClassData;->instanceFields:Lcom/reandroid/dex/data/FieldDefArray;

    if-eqz p0, :cond_1

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/data/FieldDefArray;->get(Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/data/Def;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/data/FieldDef;

    return-object p0

    :cond_1
    return-object v0
.end method

.method public getFields()Ljava/util/Iterator;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/data/FieldDef;",
            ">;"
        }
    .end annotation

    new-instance v0, Lcom/reandroid/utils/collection/CombiningIterator;

    invoke-virtual {p0}, Lcom/reandroid/dex/data/ClassData;->getStaticFields()Ljava/util/Iterator;

    move-result-object v1

    invoke-virtual {p0}, Lcom/reandroid/dex/data/ClassData;->getInstanceFields()Ljava/util/Iterator;

    move-result-object p0

    invoke-direct {v0, v1, p0}, Lcom/reandroid/utils/collection/CombiningIterator;-><init>(Ljava/util/Iterator;Ljava/util/Iterator;)V

    return-object v0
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

    iget-object p0, p0, Lcom/reandroid/dex/data/ClassData;->instanceFields:Lcom/reandroid/dex/data/FieldDefArray;

    if-nez p0, :cond_0

    invoke-static {}, Lcom/reandroid/utils/collection/EmptyIterator;->of()Lcom/reandroid/utils/collection/EmptyIterator;

    move-result-object p0

    return-object p0

    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/dex/data/FieldDefArray;->arrayIterator()Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public getInstanceFieldsArray()Lcom/reandroid/dex/data/FieldDefArray;
    .locals 0

    iget-object p0, p0, Lcom/reandroid/dex/data/ClassData;->instanceFields:Lcom/reandroid/dex/data/FieldDefArray;

    return-object p0
.end method

.method public getInstanceFieldsCount()I
    .locals 0

    iget-object p0, p0, Lcom/reandroid/dex/data/ClassData;->instanceFields:Lcom/reandroid/dex/data/FieldDefArray;

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Lcom/reandroid/dex/data/FieldDefArray;->size()I

    move-result p0

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public getMethod(Lcom/reandroid/dex/key/MethodKey;)Lcom/reandroid/dex/data/MethodDef;
    .locals 1

    iget-object v0, p0, Lcom/reandroid/dex/data/ClassData;->directMethods:Lcom/reandroid/dex/data/MethodDefArray;

    if-eqz v0, :cond_0

    invoke-virtual {v0, p1}, Lcom/reandroid/dex/data/MethodDefArray;->get(Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/data/Def;

    move-result-object v0

    check-cast v0, Lcom/reandroid/dex/data/MethodDef;

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    if-nez v0, :cond_1

    iget-object p0, p0, Lcom/reandroid/dex/data/ClassData;->virtualMethods:Lcom/reandroid/dex/data/MethodDefArray;

    if-eqz p0, :cond_1

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/data/MethodDefArray;->get(Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/data/Def;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/data/MethodDef;

    return-object p0

    :cond_1
    return-object v0
.end method

.method public getMethods()Ljava/util/Iterator;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/data/MethodDef;",
            ">;"
        }
    .end annotation

    new-instance v0, Lcom/reandroid/utils/collection/CombiningIterator;

    invoke-virtual {p0}, Lcom/reandroid/dex/data/ClassData;->getDirectMethods()Ljava/util/Iterator;

    move-result-object v1

    invoke-virtual {p0}, Lcom/reandroid/dex/data/ClassData;->getVirtualMethods()Ljava/util/Iterator;

    move-result-object p0

    invoke-direct {v0, v1, p0}, Lcom/reandroid/utils/collection/CombiningIterator;-><init>(Ljava/util/Iterator;Ljava/util/Iterator;)V

    return-object v0
.end method

.method public getOrCreateDirect(Lcom/reandroid/dex/key/MethodKey;)Lcom/reandroid/dex/data/MethodDef;
    .locals 0

    invoke-direct {p0}, Lcom/reandroid/dex/data/ClassData;->initDirectMethodsArray()Lcom/reandroid/dex/data/MethodDefArray;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/data/MethodDefArray;->getOrCreate(Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/data/Def;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/data/MethodDef;

    return-object p0
.end method

.method public getOrCreateInstance(Lcom/reandroid/dex/key/FieldKey;)Lcom/reandroid/dex/data/FieldDef;
    .locals 0

    invoke-direct {p0}, Lcom/reandroid/dex/data/ClassData;->initInstanceFieldsArray()Lcom/reandroid/dex/data/FieldDefArray;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/data/FieldDefArray;->getOrCreate(Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/data/Def;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/data/FieldDef;

    return-object p0
.end method

.method public getOrCreateStatic(Lcom/reandroid/dex/key/FieldKey;)Lcom/reandroid/dex/data/FieldDef;
    .locals 0

    invoke-direct {p0}, Lcom/reandroid/dex/data/ClassData;->initStaticFieldsArray()Lcom/reandroid/dex/data/FieldDefArray;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/data/FieldDefArray;->getOrCreate(Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/data/Def;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/data/FieldDef;

    sget-object p1, Lcom/reandroid/dex/common/AccessFlag;->STATIC:Lcom/reandroid/dex/common/AccessFlag;

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/data/FieldDef;->addAccessFlag(Lcom/reandroid/dex/common/AccessFlag;)V

    return-object p0
.end method

.method public getOrCreateVirtual(Lcom/reandroid/dex/key/MethodKey;)Lcom/reandroid/dex/data/MethodDef;
    .locals 0

    invoke-direct {p0}, Lcom/reandroid/dex/data/ClassData;->initVirtualMethodsArray()Lcom/reandroid/dex/data/MethodDefArray;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/data/MethodDefArray;->getOrCreate(Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/data/Def;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/data/MethodDef;

    return-object p0
.end method

.method public getSectionType()Lcom/reandroid/dex/sections/SectionType;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/reandroid/dex/sections/SectionType<",
            "Lcom/reandroid/dex/data/ClassData;",
            ">;"
        }
    .end annotation

    sget-object p0, Lcom/reandroid/dex/sections/SectionType;->CLASS_DATA:Lcom/reandroid/dex/sections/SectionType;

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

    iget-object p0, p0, Lcom/reandroid/dex/data/ClassData;->staticFields:Lcom/reandroid/dex/data/StaticFieldDefArray;

    if-nez p0, :cond_0

    invoke-static {}, Lcom/reandroid/utils/collection/EmptyIterator;->of()Lcom/reandroid/utils/collection/EmptyIterator;

    move-result-object p0

    return-object p0

    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/dex/data/FieldDefArray;->arrayIterator()Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public getStaticFieldsArray()Lcom/reandroid/dex/data/StaticFieldDefArray;
    .locals 0

    iget-object p0, p0, Lcom/reandroid/dex/data/ClassData;->staticFields:Lcom/reandroid/dex/data/StaticFieldDefArray;

    return-object p0
.end method

.method public getStaticFieldsCount()I
    .locals 0

    iget-object p0, p0, Lcom/reandroid/dex/data/ClassData;->staticFields:Lcom/reandroid/dex/data/StaticFieldDefArray;

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Lcom/reandroid/dex/data/FieldDefArray;->size()I

    move-result p0

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public getVirtualMethodArray()Lcom/reandroid/dex/data/MethodDefArray;
    .locals 0

    iget-object p0, p0, Lcom/reandroid/dex/data/ClassData;->virtualMethods:Lcom/reandroid/dex/data/MethodDefArray;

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

    iget-object p0, p0, Lcom/reandroid/dex/data/ClassData;->virtualMethods:Lcom/reandroid/dex/data/MethodDefArray;

    if-nez p0, :cond_0

    invoke-static {}, Lcom/reandroid/utils/collection/EmptyIterator;->of()Lcom/reandroid/utils/collection/EmptyIterator;

    move-result-object p0

    return-object p0

    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/dex/data/MethodDefArray;->arrayIterator()Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public getVirtualMethodsCount()I
    .locals 0

    iget-object p0, p0, Lcom/reandroid/dex/data/ClassData;->virtualMethods:Lcom/reandroid/dex/data/MethodDefArray;

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Lcom/reandroid/dex/data/MethodDefArray;->size()I

    move-result p0

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public isBlank()Z
    .locals 1

    iget-object v0, p0, Lcom/reandroid/dex/data/ClassData;->staticFields:Lcom/reandroid/dex/data/StaticFieldDefArray;

    invoke-static {v0}, Lcom/reandroid/dex/data/ClassData;->isNullOrEmpty(Lcom/reandroid/dex/data/DefArray;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/reandroid/dex/data/ClassData;->instanceFields:Lcom/reandroid/dex/data/FieldDefArray;

    invoke-static {v0}, Lcom/reandroid/dex/data/ClassData;->isNullOrEmpty(Lcom/reandroid/dex/data/DefArray;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/reandroid/dex/data/ClassData;->directMethods:Lcom/reandroid/dex/data/MethodDefArray;

    invoke-static {v0}, Lcom/reandroid/dex/data/ClassData;->isNullOrEmpty(Lcom/reandroid/dex/data/DefArray;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object p0, p0, Lcom/reandroid/dex/data/ClassData;->virtualMethods:Lcom/reandroid/dex/data/MethodDefArray;

    invoke-static {p0}, Lcom/reandroid/dex/data/ClassData;->isNullOrEmpty(Lcom/reandroid/dex/data/DefArray;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public merge(Lcom/reandroid/dex/data/ClassData;)V
    .locals 3

    invoke-virtual {p0}, Lcom/reandroid/dex/data/ClassData;->getClassId()Lcom/reandroid/dex/id/ClassId;

    move-result-object v0

    iget-object v1, p1, Lcom/reandroid/dex/data/ClassData;->staticFields:Lcom/reandroid/dex/data/StaticFieldDefArray;

    invoke-static {v1}, Lcom/reandroid/dex/data/ClassData;->isNullOrEmpty(Lcom/reandroid/dex/data/DefArray;)Z

    move-result v1

    if-nez v1, :cond_0

    invoke-direct {p0}, Lcom/reandroid/dex/data/ClassData;->initStaticFieldsArray()Lcom/reandroid/dex/data/FieldDefArray;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/reandroid/dex/data/FieldDefArray;->setClassId(Lcom/reandroid/dex/id/ClassId;)V

    iget-object v2, p1, Lcom/reandroid/dex/data/ClassData;->staticFields:Lcom/reandroid/dex/data/StaticFieldDefArray;

    invoke-virtual {v1, v2}, Lcom/reandroid/dex/data/FieldDefArray;->merge(Lcom/reandroid/dex/data/DefArray;)V

    :cond_0
    iget-object v1, p1, Lcom/reandroid/dex/data/ClassData;->instanceFields:Lcom/reandroid/dex/data/FieldDefArray;

    invoke-static {v1}, Lcom/reandroid/dex/data/ClassData;->isNullOrEmpty(Lcom/reandroid/dex/data/DefArray;)Z

    move-result v1

    if-nez v1, :cond_1

    invoke-direct {p0}, Lcom/reandroid/dex/data/ClassData;->initInstanceFieldsArray()Lcom/reandroid/dex/data/FieldDefArray;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/reandroid/dex/data/FieldDefArray;->setClassId(Lcom/reandroid/dex/id/ClassId;)V

    iget-object v2, p1, Lcom/reandroid/dex/data/ClassData;->instanceFields:Lcom/reandroid/dex/data/FieldDefArray;

    invoke-virtual {v1, v2}, Lcom/reandroid/dex/data/FieldDefArray;->merge(Lcom/reandroid/dex/data/DefArray;)V

    :cond_1
    iget-object v1, p1, Lcom/reandroid/dex/data/ClassData;->directMethods:Lcom/reandroid/dex/data/MethodDefArray;

    invoke-static {v1}, Lcom/reandroid/dex/data/ClassData;->isNullOrEmpty(Lcom/reandroid/dex/data/DefArray;)Z

    move-result v1

    if-nez v1, :cond_2

    invoke-direct {p0}, Lcom/reandroid/dex/data/ClassData;->initDirectMethodsArray()Lcom/reandroid/dex/data/MethodDefArray;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/reandroid/dex/data/MethodDefArray;->setClassId(Lcom/reandroid/dex/id/ClassId;)V

    iget-object v2, p1, Lcom/reandroid/dex/data/ClassData;->directMethods:Lcom/reandroid/dex/data/MethodDefArray;

    invoke-virtual {v1, v2}, Lcom/reandroid/dex/data/MethodDefArray;->merge(Lcom/reandroid/dex/data/DefArray;)V

    :cond_2
    iget-object v1, p1, Lcom/reandroid/dex/data/ClassData;->virtualMethods:Lcom/reandroid/dex/data/MethodDefArray;

    invoke-static {v1}, Lcom/reandroid/dex/data/ClassData;->isNullOrEmpty(Lcom/reandroid/dex/data/DefArray;)Z

    move-result v1

    if-nez v1, :cond_3

    invoke-direct {p0}, Lcom/reandroid/dex/data/ClassData;->initVirtualMethodsArray()Lcom/reandroid/dex/data/MethodDefArray;

    move-result-object p0

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/data/MethodDefArray;->setClassId(Lcom/reandroid/dex/id/ClassId;)V

    iget-object p1, p1, Lcom/reandroid/dex/data/ClassData;->virtualMethods:Lcom/reandroid/dex/data/MethodDefArray;

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/data/MethodDefArray;->merge(Lcom/reandroid/dex/data/DefArray;)V

    :cond_3
    return-void
.end method

.method public onReadBytes(Lcom/reandroid/arsc/io/BlockReader;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-super {p0, p1}, Lcom/reandroid/dex/data/DataItem;->onReadBytes(Lcom/reandroid/arsc/io/BlockReader;)V

    iget-object v0, p0, Lcom/reandroid/dex/data/ClassData;->staticFieldsCount:Lcom/reandroid/dex/base/Ule128Item;

    invoke-virtual {v0}, Lcom/reandroid/dex/base/Ule128Item;->get()I

    move-result v0

    if-eqz v0, :cond_0

    invoke-direct {p0}, Lcom/reandroid/dex/data/ClassData;->initStaticFieldsArray()Lcom/reandroid/dex/data/FieldDefArray;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/reandroid/dex/data/FieldDefArray;->onReadBytes(Lcom/reandroid/arsc/io/BlockReader;)V

    :cond_0
    iget-object v0, p0, Lcom/reandroid/dex/data/ClassData;->instanceFieldsCount:Lcom/reandroid/dex/base/Ule128Item;

    invoke-virtual {v0}, Lcom/reandroid/dex/base/Ule128Item;->get()I

    move-result v0

    if-eqz v0, :cond_1

    invoke-direct {p0}, Lcom/reandroid/dex/data/ClassData;->initInstanceFieldsArray()Lcom/reandroid/dex/data/FieldDefArray;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/reandroid/dex/data/FieldDefArray;->onReadBytes(Lcom/reandroid/arsc/io/BlockReader;)V

    :cond_1
    iget-object v0, p0, Lcom/reandroid/dex/data/ClassData;->directMethodsCount:Lcom/reandroid/dex/base/Ule128Item;

    invoke-virtual {v0}, Lcom/reandroid/dex/base/Ule128Item;->get()I

    move-result v0

    if-eqz v0, :cond_2

    invoke-direct {p0}, Lcom/reandroid/dex/data/ClassData;->initDirectMethodsArray()Lcom/reandroid/dex/data/MethodDefArray;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/reandroid/dex/data/MethodDefArray;->onReadBytes(Lcom/reandroid/arsc/io/BlockReader;)V

    :cond_2
    iget-object v0, p0, Lcom/reandroid/dex/data/ClassData;->virtualMethodCount:Lcom/reandroid/dex/base/Ule128Item;

    invoke-virtual {v0}, Lcom/reandroid/dex/base/Ule128Item;->get()I

    move-result v0

    if-eqz v0, :cond_3

    invoke-direct {p0}, Lcom/reandroid/dex/data/ClassData;->initVirtualMethodsArray()Lcom/reandroid/dex/data/MethodDefArray;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/data/MethodDefArray;->onReadBytes(Lcom/reandroid/arsc/io/BlockReader;)V

    :cond_3
    return-void
.end method

.method public remove(Lcom/reandroid/dex/key/Key;)V
    .locals 0

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/data/ClassData;->get(Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/data/Def;

    move-result-object p0

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Lcom/reandroid/dex/data/Def;->removeSelf()V

    :cond_0
    return-void
.end method

.method public removeSelf()V
    .locals 2

    invoke-super {p0}, Lcom/reandroid/dex/data/DataItem;->removeSelf()V

    invoke-direct {p0}, Lcom/reandroid/dex/data/ClassData;->getDefArrays()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/reandroid/dex/data/DefArray;

    invoke-virtual {v1}, Lcom/reandroid/dex/data/DefArray;->clearChildes()V

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/data/ClassData;->setClassId(Lcom/reandroid/dex/id/ClassId;)V

    return-void
.end method

.method public replaceKeys(Lcom/reandroid/dex/key/Key;Lcom/reandroid/dex/key/Key;)V
    .locals 1

    invoke-direct {p0}, Lcom/reandroid/dex/data/ClassData;->getDefArrays()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/dex/data/DefArray;

    invoke-virtual {v0, p1, p2}, Lcom/reandroid/dex/data/DefArray;->replaceKeys(Lcom/reandroid/dex/key/Key;Lcom/reandroid/dex/key/Key;)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public setClassId(Lcom/reandroid/dex/id/ClassId;)V
    .locals 1

    iput-object p1, p0, Lcom/reandroid/dex/data/ClassData;->mClassId:Lcom/reandroid/dex/id/ClassId;

    invoke-direct {p0}, Lcom/reandroid/dex/data/ClassData;->getDefArrays()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/dex/data/DefArray;

    invoke-virtual {v0, p1}, Lcom/reandroid/dex/data/DefArray;->setClassId(Lcom/reandroid/dex/id/ClassId;)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public toSmali(Lcom/reandroid/dex/smali/model/SmaliClass;)V
    .locals 1

    iget-object v0, p0, Lcom/reandroid/dex/data/ClassData;->staticFields:Lcom/reandroid/dex/data/StaticFieldDefArray;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/reandroid/dex/data/StaticFieldDefArray;->toSmali()Ljava/util/Iterator;

    move-result-object v0

    invoke-static {v0}, Lcom/reandroid/utils/ObjectsUtil;->cast(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Iterator;

    invoke-virtual {p1, v0}, Lcom/reandroid/dex/smali/model/SmaliClass;->addFields(Ljava/util/Iterator;)V

    :cond_0
    iget-object v0, p0, Lcom/reandroid/dex/data/ClassData;->instanceFields:Lcom/reandroid/dex/data/FieldDefArray;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lcom/reandroid/dex/data/FieldDefArray;->toSmali()Ljava/util/Iterator;

    move-result-object v0

    invoke-static {v0}, Lcom/reandroid/utils/ObjectsUtil;->cast(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Iterator;

    invoke-virtual {p1, v0}, Lcom/reandroid/dex/smali/model/SmaliClass;->addFields(Ljava/util/Iterator;)V

    :cond_1
    iget-object v0, p0, Lcom/reandroid/dex/data/ClassData;->directMethods:Lcom/reandroid/dex/data/MethodDefArray;

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Lcom/reandroid/dex/data/MethodDefArray;->toSmali()Ljava/util/Iterator;

    move-result-object v0

    invoke-static {v0}, Lcom/reandroid/utils/ObjectsUtil;->cast(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Iterator;

    invoke-virtual {p1, v0}, Lcom/reandroid/dex/smali/model/SmaliClass;->addMethods(Ljava/util/Iterator;)V

    :cond_2
    iget-object p0, p0, Lcom/reandroid/dex/data/ClassData;->virtualMethods:Lcom/reandroid/dex/data/MethodDefArray;

    if-eqz p0, :cond_3

    invoke-virtual {p0}, Lcom/reandroid/dex/data/MethodDefArray;->toSmali()Ljava/util/Iterator;

    move-result-object p0

    invoke-static {p0}, Lcom/reandroid/utils/ObjectsUtil;->cast(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/Iterator;

    invoke-virtual {p1, p0}, Lcom/reandroid/dex/smali/model/SmaliClass;->addMethods(Ljava/util/Iterator;)V

    :cond_3
    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "staticFieldsCount="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/reandroid/dex/data/ClassData;->staticFieldsCount:Lcom/reandroid/dex/base/Ule128Item;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", instanceFieldCount="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/reandroid/dex/data/ClassData;->instanceFieldsCount:Lcom/reandroid/dex/base/Ule128Item;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", directMethodCount="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/reandroid/dex/data/ClassData;->directMethodsCount:Lcom/reandroid/dex/base/Ule128Item;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", virtualMethodCount="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object p0, p0, Lcom/reandroid/dex/data/ClassData;->virtualMethodCount:Lcom/reandroid/dex/base/Ule128Item;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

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

    new-instance v0, Lcom/reandroid/dex/data/ClassData$1;

    invoke-direct {p0}, Lcom/reandroid/dex/data/ClassData;->getDefArrays()Ljava/util/Iterator;

    move-result-object v1

    invoke-direct {v0, p0, v1}, Lcom/reandroid/dex/data/ClassData$1;-><init>(Lcom/reandroid/dex/data/ClassData;Ljava/util/Iterator;)V

    return-object v0
.end method

.method public uses(Lcom/reandroid/dex/key/Key;)Z
    .locals 2

    iget-object v0, p0, Lcom/reandroid/dex/data/ClassData;->staticFields:Lcom/reandroid/dex/data/StaticFieldDefArray;

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    invoke-virtual {v0, p1}, Lcom/reandroid/dex/data/DefArray;->uses(Lcom/reandroid/dex/key/Key;)Z

    move-result v0

    if-eqz v0, :cond_0

    return v1

    :cond_0
    iget-object v0, p0, Lcom/reandroid/dex/data/ClassData;->instanceFields:Lcom/reandroid/dex/data/FieldDefArray;

    if-eqz v0, :cond_1

    invoke-virtual {v0, p1}, Lcom/reandroid/dex/data/DefArray;->uses(Lcom/reandroid/dex/key/Key;)Z

    move-result v0

    if-eqz v0, :cond_1

    return v1

    :cond_1
    iget-object v0, p0, Lcom/reandroid/dex/data/ClassData;->directMethods:Lcom/reandroid/dex/data/MethodDefArray;

    if-eqz v0, :cond_2

    invoke-virtual {v0, p1}, Lcom/reandroid/dex/data/DefArray;->uses(Lcom/reandroid/dex/key/Key;)Z

    move-result v0

    if-eqz v0, :cond_2

    return v1

    :cond_2
    iget-object p0, p0, Lcom/reandroid/dex/data/ClassData;->virtualMethods:Lcom/reandroid/dex/data/MethodDefArray;

    if-eqz p0, :cond_3

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/data/DefArray;->uses(Lcom/reandroid/dex/key/Key;)Z

    move-result p0

    if-eqz p0, :cond_3

    return v1

    :cond_3
    const/4 p0, 0x0

    return p0
.end method
