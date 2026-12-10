.class public Lcom/reandroid/dex/data/ClassData;
.super Lcom/reandroid/dex/data/DataItem;
.source "ClassData.java"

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

    .line 53
    invoke-direct {p0, v0}, Lcom/reandroid/dex/data/DataItem;-><init>(I)V

    .line 54
    new-instance v0, Lcom/reandroid/dex/base/Ule128Item;

    invoke-direct {v0}, Lcom/reandroid/dex/base/Ule128Item;-><init>()V

    iput-object v0, p0, Lcom/reandroid/dex/data/ClassData;->staticFieldsCount:Lcom/reandroid/dex/base/Ule128Item;

    .line 55
    new-instance v1, Lcom/reandroid/dex/base/Ule128Item;

    invoke-direct {v1}, Lcom/reandroid/dex/base/Ule128Item;-><init>()V

    iput-object v1, p0, Lcom/reandroid/dex/data/ClassData;->instanceFieldsCount:Lcom/reandroid/dex/base/Ule128Item;

    .line 56
    new-instance v2, Lcom/reandroid/dex/base/Ule128Item;

    invoke-direct {v2}, Lcom/reandroid/dex/base/Ule128Item;-><init>()V

    iput-object v2, p0, Lcom/reandroid/dex/data/ClassData;->directMethodsCount:Lcom/reandroid/dex/base/Ule128Item;

    .line 57
    new-instance v3, Lcom/reandroid/dex/base/Ule128Item;

    invoke-direct {v3}, Lcom/reandroid/dex/base/Ule128Item;-><init>()V

    iput-object v3, p0, Lcom/reandroid/dex/data/ClassData;->virtualMethodCount:Lcom/reandroid/dex/base/Ule128Item;

    const/4 v4, 0x0

    .line 59
    invoke-virtual {p0, v4, v0}, Lcom/reandroid/dex/data/ClassData;->addChildBlock(ILcom/reandroid/arsc/base/Block;)V

    const/4 v0, 0x1

    .line 60
    invoke-virtual {p0, v0, v1}, Lcom/reandroid/dex/data/ClassData;->addChildBlock(ILcom/reandroid/arsc/base/Block;)V

    const/4 v0, 0x2

    .line 61
    invoke-virtual {p0, v0, v2}, Lcom/reandroid/dex/data/ClassData;->addChildBlock(ILcom/reandroid/arsc/base/Block;)V

    const/4 v0, 0x3

    .line 62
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

    .line 250
    iget-object v0, p0, Lcom/reandroid/dex/data/ClassData;->staticFields:Lcom/reandroid/dex/data/StaticFieldDefArray;

    .line 251
    invoke-static {v0}, Lcom/reandroid/utils/collection/SingleIterator;->of(Ljava/lang/Object;)Ljava/util/Iterator;

    move-result-object v0

    iget-object v1, p0, Lcom/reandroid/dex/data/ClassData;->instanceFields:Lcom/reandroid/dex/data/FieldDefArray;

    .line 252
    invoke-static {v1}, Lcom/reandroid/utils/collection/SingleIterator;->of(Ljava/lang/Object;)Ljava/util/Iterator;

    move-result-object v1

    iget-object v2, p0, Lcom/reandroid/dex/data/ClassData;->directMethods:Lcom/reandroid/dex/data/MethodDefArray;

    .line 253
    invoke-static {v2}, Lcom/reandroid/utils/collection/SingleIterator;->of(Ljava/lang/Object;)Ljava/util/Iterator;

    move-result-object v2

    iget-object p0, p0, Lcom/reandroid/dex/data/ClassData;->virtualMethods:Lcom/reandroid/dex/data/MethodDefArray;

    .line 254
    invoke-static {p0}, Lcom/reandroid/utils/collection/SingleIterator;->of(Ljava/lang/Object;)Ljava/util/Iterator;

    move-result-object p0

    .line 250
    invoke-static {v0, v1, v2, p0}, Lcom/reandroid/utils/collection/CombiningIterator;->four(Ljava/util/Iterator;Ljava/util/Iterator;Ljava/util/Iterator;Ljava/util/Iterator;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method private initDirectMethodsArray()Lcom/reandroid/dex/data/MethodDefArray;
    .locals 2

    .line 230
    iget-object v0, p0, Lcom/reandroid/dex/data/ClassData;->directMethods:Lcom/reandroid/dex/data/MethodDefArray;

    if-nez v0, :cond_0

    .line 232
    new-instance v0, Lcom/reandroid/dex/data/MethodDefArray;

    iget-object v1, p0, Lcom/reandroid/dex/data/ClassData;->directMethodsCount:Lcom/reandroid/dex/base/Ule128Item;

    invoke-direct {v0, v1}, Lcom/reandroid/dex/data/MethodDefArray;-><init>(Lcom/reandroid/arsc/item/IntegerReference;)V

    .line 233
    iput-object v0, p0, Lcom/reandroid/dex/data/ClassData;->directMethods:Lcom/reandroid/dex/data/MethodDefArray;

    const/4 v1, 0x6

    .line 234
    invoke-virtual {p0, v1, v0}, Lcom/reandroid/dex/data/ClassData;->addChildBlock(ILcom/reandroid/arsc/base/Block;)V

    .line 235
    invoke-virtual {p0}, Lcom/reandroid/dex/data/ClassData;->getClassId()Lcom/reandroid/dex/id/ClassId;

    move-result-object p0

    invoke-virtual {v0, p0}, Lcom/reandroid/dex/data/MethodDefArray;->setClassId(Lcom/reandroid/dex/id/ClassId;)V

    :cond_0
    return-object v0
.end method

.method private initInstanceFieldsArray()Lcom/reandroid/dex/data/FieldDefArray;
    .locals 2

    .line 220
    iget-object v0, p0, Lcom/reandroid/dex/data/ClassData;->instanceFields:Lcom/reandroid/dex/data/FieldDefArray;

    if-nez v0, :cond_0

    .line 222
    new-instance v0, Lcom/reandroid/dex/data/FieldDefArray;

    iget-object v1, p0, Lcom/reandroid/dex/data/ClassData;->instanceFieldsCount:Lcom/reandroid/dex/base/Ule128Item;

    invoke-direct {v0, v1}, Lcom/reandroid/dex/data/FieldDefArray;-><init>(Lcom/reandroid/arsc/item/IntegerReference;)V

    .line 223
    iput-object v0, p0, Lcom/reandroid/dex/data/ClassData;->instanceFields:Lcom/reandroid/dex/data/FieldDefArray;

    const/4 v1, 0x5

    .line 224
    invoke-virtual {p0, v1, v0}, Lcom/reandroid/dex/data/ClassData;->addChildBlock(ILcom/reandroid/arsc/base/Block;)V

    .line 225
    invoke-virtual {p0}, Lcom/reandroid/dex/data/ClassData;->getClassId()Lcom/reandroid/dex/id/ClassId;

    move-result-object p0

    invoke-virtual {v0, p0}, Lcom/reandroid/dex/data/FieldDefArray;->setClassId(Lcom/reandroid/dex/id/ClassId;)V

    :cond_0
    return-object v0
.end method

.method private initStaticFieldsArray()Lcom/reandroid/dex/data/FieldDefArray;
    .locals 2

    .line 210
    iget-object v0, p0, Lcom/reandroid/dex/data/ClassData;->staticFields:Lcom/reandroid/dex/data/StaticFieldDefArray;

    if-nez v0, :cond_0

    .line 212
    new-instance v0, Lcom/reandroid/dex/data/StaticFieldDefArray;

    iget-object v1, p0, Lcom/reandroid/dex/data/ClassData;->staticFieldsCount:Lcom/reandroid/dex/base/Ule128Item;

    invoke-direct {v0, v1}, Lcom/reandroid/dex/data/StaticFieldDefArray;-><init>(Lcom/reandroid/arsc/item/IntegerReference;)V

    .line 213
    iput-object v0, p0, Lcom/reandroid/dex/data/ClassData;->staticFields:Lcom/reandroid/dex/data/StaticFieldDefArray;

    const/4 v1, 0x4

    .line 214
    invoke-virtual {p0, v1, v0}, Lcom/reandroid/dex/data/ClassData;->addChildBlock(ILcom/reandroid/arsc/base/Block;)V

    .line 215
    invoke-virtual {p0}, Lcom/reandroid/dex/data/ClassData;->getClassId()Lcom/reandroid/dex/id/ClassId;

    move-result-object p0

    invoke-virtual {v0, p0}, Lcom/reandroid/dex/data/StaticFieldDefArray;->setClassId(Lcom/reandroid/dex/id/ClassId;)V

    :cond_0
    return-object v0
.end method

.method private initVirtualMethodsArray()Lcom/reandroid/dex/data/MethodDefArray;
    .locals 2

    .line 240
    iget-object v0, p0, Lcom/reandroid/dex/data/ClassData;->virtualMethods:Lcom/reandroid/dex/data/MethodDefArray;

    if-nez v0, :cond_0

    .line 242
    new-instance v0, Lcom/reandroid/dex/data/MethodDefArray;

    iget-object v1, p0, Lcom/reandroid/dex/data/ClassData;->virtualMethodCount:Lcom/reandroid/dex/base/Ule128Item;

    invoke-direct {v0, v1}, Lcom/reandroid/dex/data/MethodDefArray;-><init>(Lcom/reandroid/arsc/item/IntegerReference;)V

    .line 243
    iput-object v0, p0, Lcom/reandroid/dex/data/ClassData;->virtualMethods:Lcom/reandroid/dex/data/MethodDefArray;

    const/4 v1, 0x7

    .line 244
    invoke-virtual {p0, v1, v0}, Lcom/reandroid/dex/data/ClassData;->addChildBlock(ILcom/reandroid/arsc/base/Block;)V

    .line 245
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

    .line 434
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

    .line 420
    iget-object v0, p0, Lcom/reandroid/dex/data/ClassData;->staticFields:Lcom/reandroid/dex/data/StaticFieldDefArray;

    const-string v1, "static fields"

    invoke-virtual {p1, v0, v1}, Lcom/reandroid/dex/smali/SmaliWriter;->appendOptional(Lcom/reandroid/dex/smali/SmaliFormat;Ljava/lang/String;)Z

    .line 421
    iget-object v0, p0, Lcom/reandroid/dex/data/ClassData;->instanceFields:Lcom/reandroid/dex/data/FieldDefArray;

    const-string v1, "instance fields"

    invoke-virtual {p1, v0, v1}, Lcom/reandroid/dex/smali/SmaliWriter;->appendOptional(Lcom/reandroid/dex/smali/SmaliFormat;Ljava/lang/String;)Z

    .line 422
    iget-object v0, p0, Lcom/reandroid/dex/data/ClassData;->directMethods:Lcom/reandroid/dex/data/MethodDefArray;

    const-string v1, "direct methods"

    invoke-virtual {p1, v0, v1}, Lcom/reandroid/dex/smali/SmaliWriter;->appendOptional(Lcom/reandroid/dex/smali/SmaliFormat;Ljava/lang/String;)Z

    .line 423
    iget-object p0, p0, Lcom/reandroid/dex/data/ClassData;->virtualMethods:Lcom/reandroid/dex/data/MethodDefArray;

    const-string v0, "virtual methods"

    invoke-virtual {p1, p0, v0}, Lcom/reandroid/dex/smali/SmaliWriter;->appendOptional(Lcom/reandroid/dex/smali/SmaliFormat;Ljava/lang/String;)Z

    return-void
.end method

.method public editInternal(Lcom/reandroid/arsc/base/Block;)V
    .locals 1

    .line 313
    iget-object v0, p0, Lcom/reandroid/dex/data/ClassData;->staticFields:Lcom/reandroid/dex/data/StaticFieldDefArray;

    if-eqz v0, :cond_0

    .line 314
    invoke-virtual {v0, p1}, Lcom/reandroid/dex/data/StaticFieldDefArray;->editInternal(Lcom/reandroid/arsc/base/Block;)V

    .line 316
    :cond_0
    iget-object v0, p0, Lcom/reandroid/dex/data/ClassData;->instanceFields:Lcom/reandroid/dex/data/FieldDefArray;

    if-eqz v0, :cond_1

    .line 317
    invoke-virtual {v0, p1}, Lcom/reandroid/dex/data/FieldDefArray;->editInternal(Lcom/reandroid/arsc/base/Block;)V

    .line 319
    :cond_1
    iget-object v0, p0, Lcom/reandroid/dex/data/ClassData;->directMethods:Lcom/reandroid/dex/data/MethodDefArray;

    if-eqz v0, :cond_2

    .line 320
    invoke-virtual {v0, p1}, Lcom/reandroid/dex/data/MethodDefArray;->editInternal(Lcom/reandroid/arsc/base/Block;)V

    .line 322
    :cond_2
    iget-object p0, p0, Lcom/reandroid/dex/data/ClassData;->virtualMethods:Lcom/reandroid/dex/data/MethodDefArray;

    if-eqz p0, :cond_3

    .line 323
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

    .line 383
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/model/SmaliClass;->getStaticFields()Ljava/util/Iterator;

    move-result-object v0

    .line 384
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 385
    invoke-direct {p0}, Lcom/reandroid/dex/data/ClassData;->initStaticFieldsArray()Lcom/reandroid/dex/data/FieldDefArray;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/reandroid/dex/data/FieldDefArray;->fromSmali(Ljava/util/Iterator;)V

    .line 388
    :cond_0
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/model/SmaliClass;->getInstanceFields()Ljava/util/Iterator;

    move-result-object v0

    .line 389
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 390
    invoke-direct {p0}, Lcom/reandroid/dex/data/ClassData;->initInstanceFieldsArray()Lcom/reandroid/dex/data/FieldDefArray;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/reandroid/dex/data/FieldDefArray;->fromSmali(Ljava/util/Iterator;)V

    .line 393
    :cond_1
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/model/SmaliClass;->getDirectMethods()Ljava/util/Iterator;

    move-result-object v0

    .line 394
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    .line 395
    invoke-direct {p0}, Lcom/reandroid/dex/data/ClassData;->initDirectMethodsArray()Lcom/reandroid/dex/data/MethodDefArray;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/reandroid/dex/data/MethodDefArray;->fromSmali(Ljava/util/Iterator;)V

    .line 398
    :cond_2
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/model/SmaliClass;->getVirtualMethods()Ljava/util/Iterator;

    move-result-object p1

    .line 399
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_3

    .line 400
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

    .line 77
    instance-of v0, p1, Lcom/reandroid/dex/key/FieldKey;

    if-eqz v0, :cond_0

    .line 78
    check-cast p1, Lcom/reandroid/dex/key/FieldKey;

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/data/ClassData;->getField(Lcom/reandroid/dex/key/FieldKey;)Lcom/reandroid/dex/data/FieldDef;

    move-result-object p0

    return-object p0

    .line 80
    :cond_0
    instance-of v0, p1, Lcom/reandroid/dex/key/MethodKey;

    if-eqz v0, :cond_1

    .line 81
    check-cast p1, Lcom/reandroid/dex/key/MethodKey;

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/data/ClassData;->getMethod(Lcom/reandroid/dex/key/MethodKey;)Lcom/reandroid/dex/data/MethodDef;

    move-result-object p0

    return-object p0

    :cond_1
    if-nez p1, :cond_2

    const/4 p0, 0x0

    return-object p0

    .line 84
    :cond_2
    new-instance p0, Ljava/lang/RuntimeException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Unknown key type: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 85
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

    .line 260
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

    .line 140
    iget-object p0, p0, Lcom/reandroid/dex/data/ClassData;->directMethods:Lcom/reandroid/dex/data/MethodDefArray;

    if-nez p0, :cond_0

    .line 142
    invoke-static {}, Lcom/reandroid/utils/collection/EmptyIterator;->of()Lcom/reandroid/utils/collection/EmptyIterator;

    move-result-object p0

    return-object p0

    .line 144
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/dex/data/MethodDefArray;->arrayIterator()Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public getDirectMethodsArray()Lcom/reandroid/dex/data/MethodDefArray;
    .locals 0

    .line 203
    iget-object p0, p0, Lcom/reandroid/dex/data/ClassData;->directMethods:Lcom/reandroid/dex/data/MethodDefArray;

    return-object p0
.end method

.method public getDirectMethodsCount()I
    .locals 0

    .line 147
    iget-object p0, p0, Lcom/reandroid/dex/data/ClassData;->directMethods:Lcom/reandroid/dex/data/MethodDefArray;

    if-eqz p0, :cond_0

    .line 149
    invoke-virtual {p0}, Lcom/reandroid/dex/data/MethodDefArray;->size()I

    move-result p0

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public getField(Lcom/reandroid/dex/key/FieldKey;)Lcom/reandroid/dex/data/FieldDef;
    .locals 1

    .line 91
    iget-object v0, p0, Lcom/reandroid/dex/data/ClassData;->staticFields:Lcom/reandroid/dex/data/StaticFieldDefArray;

    if-eqz v0, :cond_0

    .line 93
    invoke-virtual {v0, p1}, Lcom/reandroid/dex/data/FieldDefArray;->get(Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/data/Def;

    move-result-object v0

    check-cast v0, Lcom/reandroid/dex/data/FieldDef;

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    if-nez v0, :cond_1

    .line 96
    iget-object p0, p0, Lcom/reandroid/dex/data/ClassData;->instanceFields:Lcom/reandroid/dex/data/FieldDefArray;

    if-eqz p0, :cond_1

    .line 98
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

    .line 134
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

    .line 176
    iget-object p0, p0, Lcom/reandroid/dex/data/ClassData;->instanceFields:Lcom/reandroid/dex/data/FieldDefArray;

    if-nez p0, :cond_0

    .line 178
    invoke-static {}, Lcom/reandroid/utils/collection/EmptyIterator;->of()Lcom/reandroid/utils/collection/EmptyIterator;

    move-result-object p0

    return-object p0

    .line 180
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/dex/data/FieldDefArray;->arrayIterator()Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public getInstanceFieldsArray()Lcom/reandroid/dex/data/FieldDefArray;
    .locals 0

    .line 200
    iget-object p0, p0, Lcom/reandroid/dex/data/ClassData;->instanceFields:Lcom/reandroid/dex/data/FieldDefArray;

    return-object p0
.end method

.method public getInstanceFieldsCount()I
    .locals 0

    .line 190
    iget-object p0, p0, Lcom/reandroid/dex/data/ClassData;->instanceFields:Lcom/reandroid/dex/data/FieldDefArray;

    if-eqz p0, :cond_0

    .line 192
    invoke-virtual {p0}, Lcom/reandroid/dex/data/FieldDefArray;->size()I

    move-result p0

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public getMethod(Lcom/reandroid/dex/key/MethodKey;)Lcom/reandroid/dex/data/MethodDef;
    .locals 1

    .line 105
    iget-object v0, p0, Lcom/reandroid/dex/data/ClassData;->directMethods:Lcom/reandroid/dex/data/MethodDefArray;

    if-eqz v0, :cond_0

    .line 107
    invoke-virtual {v0, p1}, Lcom/reandroid/dex/data/MethodDefArray;->get(Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/data/Def;

    move-result-object v0

    check-cast v0, Lcom/reandroid/dex/data/MethodDef;

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    if-nez v0, :cond_1

    .line 110
    iget-object p0, p0, Lcom/reandroid/dex/data/ClassData;->virtualMethods:Lcom/reandroid/dex/data/MethodDefArray;

    if-eqz p0, :cond_1

    .line 112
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

    .line 137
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

    .line 128
    invoke-direct {p0}, Lcom/reandroid/dex/data/ClassData;->initDirectMethodsArray()Lcom/reandroid/dex/data/MethodDefArray;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/data/MethodDefArray;->getOrCreate(Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/data/Def;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/data/MethodDef;

    return-object p0
.end method

.method public getOrCreateInstance(Lcom/reandroid/dex/key/FieldKey;)Lcom/reandroid/dex/data/FieldDef;
    .locals 0

    .line 123
    invoke-direct {p0}, Lcom/reandroid/dex/data/ClassData;->initInstanceFieldsArray()Lcom/reandroid/dex/data/FieldDefArray;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/data/FieldDefArray;->getOrCreate(Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/data/Def;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/data/FieldDef;

    return-object p0
.end method

.method public getOrCreateStatic(Lcom/reandroid/dex/key/FieldKey;)Lcom/reandroid/dex/data/FieldDef;
    .locals 0

    .line 118
    invoke-direct {p0}, Lcom/reandroid/dex/data/ClassData;->initStaticFieldsArray()Lcom/reandroid/dex/data/FieldDefArray;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/data/FieldDefArray;->getOrCreate(Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/data/Def;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/data/FieldDef;

    .line 119
    sget-object p1, Lcom/reandroid/dex/common/AccessFlag;->STATIC:Lcom/reandroid/dex/common/AccessFlag;

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/data/FieldDef;->addAccessFlag(Lcom/reandroid/dex/common/AccessFlag;)V

    return-object p0
.end method

.method public getOrCreateVirtual(Lcom/reandroid/dex/key/MethodKey;)Lcom/reandroid/dex/data/MethodDef;
    .locals 0

    .line 131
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

    .line 67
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

    .line 169
    iget-object p0, p0, Lcom/reandroid/dex/data/ClassData;->staticFields:Lcom/reandroid/dex/data/StaticFieldDefArray;

    if-nez p0, :cond_0

    .line 171
    invoke-static {}, Lcom/reandroid/utils/collection/EmptyIterator;->of()Lcom/reandroid/utils/collection/EmptyIterator;

    move-result-object p0

    return-object p0

    .line 173
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/dex/data/FieldDefArray;->arrayIterator()Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public getStaticFieldsArray()Lcom/reandroid/dex/data/StaticFieldDefArray;
    .locals 0

    .line 197
    iget-object p0, p0, Lcom/reandroid/dex/data/ClassData;->staticFields:Lcom/reandroid/dex/data/StaticFieldDefArray;

    return-object p0
.end method

.method public getStaticFieldsCount()I
    .locals 0

    .line 183
    iget-object p0, p0, Lcom/reandroid/dex/data/ClassData;->staticFields:Lcom/reandroid/dex/data/StaticFieldDefArray;

    if-eqz p0, :cond_0

    .line 185
    invoke-virtual {p0}, Lcom/reandroid/dex/data/FieldDefArray;->size()I

    move-result p0

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public getVirtualMethodArray()Lcom/reandroid/dex/data/MethodDefArray;
    .locals 0

    .line 206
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

    .line 162
    iget-object p0, p0, Lcom/reandroid/dex/data/ClassData;->virtualMethods:Lcom/reandroid/dex/data/MethodDefArray;

    if-nez p0, :cond_0

    .line 164
    invoke-static {}, Lcom/reandroid/utils/collection/EmptyIterator;->of()Lcom/reandroid/utils/collection/EmptyIterator;

    move-result-object p0

    return-object p0

    .line 166
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/dex/data/MethodDefArray;->arrayIterator()Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public getVirtualMethodsCount()I
    .locals 0

    .line 154
    iget-object p0, p0, Lcom/reandroid/dex/data/ClassData;->virtualMethods:Lcom/reandroid/dex/data/MethodDefArray;

    if-eqz p0, :cond_0

    .line 156
    invoke-virtual {p0}, Lcom/reandroid/dex/data/MethodDefArray;->size()I

    move-result p0

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public isBlank()Z
    .locals 1

    .line 289
    iget-object v0, p0, Lcom/reandroid/dex/data/ClassData;->staticFields:Lcom/reandroid/dex/data/StaticFieldDefArray;

    invoke-static {v0}, Lcom/reandroid/dex/data/ClassData;->isNullOrEmpty(Lcom/reandroid/dex/data/DefArray;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/reandroid/dex/data/ClassData;->instanceFields:Lcom/reandroid/dex/data/FieldDefArray;

    .line 290
    invoke-static {v0}, Lcom/reandroid/dex/data/ClassData;->isNullOrEmpty(Lcom/reandroid/dex/data/DefArray;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/reandroid/dex/data/ClassData;->directMethods:Lcom/reandroid/dex/data/MethodDefArray;

    .line 291
    invoke-static {v0}, Lcom/reandroid/dex/data/ClassData;->isNullOrEmpty(Lcom/reandroid/dex/data/DefArray;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object p0, p0, Lcom/reandroid/dex/data/ClassData;->virtualMethods:Lcom/reandroid/dex/data/MethodDefArray;

    .line 292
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

    .line 358
    invoke-virtual {p0}, Lcom/reandroid/dex/data/ClassData;->getClassId()Lcom/reandroid/dex/id/ClassId;

    move-result-object v0

    .line 359
    iget-object v1, p1, Lcom/reandroid/dex/data/ClassData;->staticFields:Lcom/reandroid/dex/data/StaticFieldDefArray;

    invoke-static {v1}, Lcom/reandroid/dex/data/ClassData;->isNullOrEmpty(Lcom/reandroid/dex/data/DefArray;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 360
    invoke-direct {p0}, Lcom/reandroid/dex/data/ClassData;->initStaticFieldsArray()Lcom/reandroid/dex/data/FieldDefArray;

    move-result-object v1

    .line 361
    invoke-virtual {v1, v0}, Lcom/reandroid/dex/data/FieldDefArray;->setClassId(Lcom/reandroid/dex/id/ClassId;)V

    .line 362
    iget-object v2, p1, Lcom/reandroid/dex/data/ClassData;->staticFields:Lcom/reandroid/dex/data/StaticFieldDefArray;

    invoke-virtual {v1, v2}, Lcom/reandroid/dex/data/FieldDefArray;->merge(Lcom/reandroid/dex/data/DefArray;)V

    .line 364
    :cond_0
    iget-object v1, p1, Lcom/reandroid/dex/data/ClassData;->instanceFields:Lcom/reandroid/dex/data/FieldDefArray;

    invoke-static {v1}, Lcom/reandroid/dex/data/ClassData;->isNullOrEmpty(Lcom/reandroid/dex/data/DefArray;)Z

    move-result v1

    if-nez v1, :cond_1

    .line 365
    invoke-direct {p0}, Lcom/reandroid/dex/data/ClassData;->initInstanceFieldsArray()Lcom/reandroid/dex/data/FieldDefArray;

    move-result-object v1

    .line 366
    invoke-virtual {v1, v0}, Lcom/reandroid/dex/data/FieldDefArray;->setClassId(Lcom/reandroid/dex/id/ClassId;)V

    .line 367
    iget-object v2, p1, Lcom/reandroid/dex/data/ClassData;->instanceFields:Lcom/reandroid/dex/data/FieldDefArray;

    invoke-virtual {v1, v2}, Lcom/reandroid/dex/data/FieldDefArray;->merge(Lcom/reandroid/dex/data/DefArray;)V

    .line 369
    :cond_1
    iget-object v1, p1, Lcom/reandroid/dex/data/ClassData;->directMethods:Lcom/reandroid/dex/data/MethodDefArray;

    invoke-static {v1}, Lcom/reandroid/dex/data/ClassData;->isNullOrEmpty(Lcom/reandroid/dex/data/DefArray;)Z

    move-result v1

    if-nez v1, :cond_2

    .line 370
    invoke-direct {p0}, Lcom/reandroid/dex/data/ClassData;->initDirectMethodsArray()Lcom/reandroid/dex/data/MethodDefArray;

    move-result-object v1

    .line 371
    invoke-virtual {v1, v0}, Lcom/reandroid/dex/data/MethodDefArray;->setClassId(Lcom/reandroid/dex/id/ClassId;)V

    .line 372
    iget-object v2, p1, Lcom/reandroid/dex/data/ClassData;->directMethods:Lcom/reandroid/dex/data/MethodDefArray;

    invoke-virtual {v1, v2}, Lcom/reandroid/dex/data/MethodDefArray;->merge(Lcom/reandroid/dex/data/DefArray;)V

    .line 374
    :cond_2
    iget-object v1, p1, Lcom/reandroid/dex/data/ClassData;->virtualMethods:Lcom/reandroid/dex/data/MethodDefArray;

    invoke-static {v1}, Lcom/reandroid/dex/data/ClassData;->isNullOrEmpty(Lcom/reandroid/dex/data/DefArray;)Z

    move-result v1

    if-nez v1, :cond_3

    .line 375
    invoke-direct {p0}, Lcom/reandroid/dex/data/ClassData;->initVirtualMethodsArray()Lcom/reandroid/dex/data/MethodDefArray;

    move-result-object p0

    .line 376
    invoke-virtual {p0, v0}, Lcom/reandroid/dex/data/MethodDefArray;->setClassId(Lcom/reandroid/dex/id/ClassId;)V

    .line 377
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

    .line 272
    invoke-super {p0, p1}, Lcom/reandroid/dex/data/DataItem;->onReadBytes(Lcom/reandroid/arsc/io/BlockReader;)V

    .line 273
    iget-object v0, p0, Lcom/reandroid/dex/data/ClassData;->staticFieldsCount:Lcom/reandroid/dex/base/Ule128Item;

    invoke-virtual {v0}, Lcom/reandroid/dex/base/Ule128Item;->get()I

    move-result v0

    if-eqz v0, :cond_0

    .line 274
    invoke-direct {p0}, Lcom/reandroid/dex/data/ClassData;->initStaticFieldsArray()Lcom/reandroid/dex/data/FieldDefArray;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/reandroid/dex/data/FieldDefArray;->onReadBytes(Lcom/reandroid/arsc/io/BlockReader;)V

    .line 276
    :cond_0
    iget-object v0, p0, Lcom/reandroid/dex/data/ClassData;->instanceFieldsCount:Lcom/reandroid/dex/base/Ule128Item;

    invoke-virtual {v0}, Lcom/reandroid/dex/base/Ule128Item;->get()I

    move-result v0

    if-eqz v0, :cond_1

    .line 277
    invoke-direct {p0}, Lcom/reandroid/dex/data/ClassData;->initInstanceFieldsArray()Lcom/reandroid/dex/data/FieldDefArray;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/reandroid/dex/data/FieldDefArray;->onReadBytes(Lcom/reandroid/arsc/io/BlockReader;)V

    .line 279
    :cond_1
    iget-object v0, p0, Lcom/reandroid/dex/data/ClassData;->directMethodsCount:Lcom/reandroid/dex/base/Ule128Item;

    invoke-virtual {v0}, Lcom/reandroid/dex/base/Ule128Item;->get()I

    move-result v0

    if-eqz v0, :cond_2

    .line 280
    invoke-direct {p0}, Lcom/reandroid/dex/data/ClassData;->initDirectMethodsArray()Lcom/reandroid/dex/data/MethodDefArray;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/reandroid/dex/data/MethodDefArray;->onReadBytes(Lcom/reandroid/arsc/io/BlockReader;)V

    .line 282
    :cond_2
    iget-object v0, p0, Lcom/reandroid/dex/data/ClassData;->virtualMethodCount:Lcom/reandroid/dex/base/Ule128Item;

    invoke-virtual {v0}, Lcom/reandroid/dex/base/Ule128Item;->get()I

    move-result v0

    if-eqz v0, :cond_3

    .line 283
    invoke-direct {p0}, Lcom/reandroid/dex/data/ClassData;->initVirtualMethodsArray()Lcom/reandroid/dex/data/MethodDefArray;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/data/MethodDefArray;->onReadBytes(Lcom/reandroid/arsc/io/BlockReader;)V

    :cond_3
    return-void
.end method

.method public remove(Lcom/reandroid/dex/key/Key;)V
    .locals 0

    .line 71
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/data/ClassData;->get(Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/data/Def;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 73
    invoke-virtual {p0}, Lcom/reandroid/dex/data/Def;->removeSelf()V

    :cond_0
    return-void
.end method

.method public removeSelf()V
    .locals 2

    .line 297
    invoke-super {p0}, Lcom/reandroid/dex/data/DataItem;->removeSelf()V

    .line 298
    invoke-direct {p0}, Lcom/reandroid/dex/data/ClassData;->getDefArrays()Ljava/util/Iterator;

    move-result-object v0

    .line 299
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 300
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/reandroid/dex/data/DefArray;

    invoke-virtual {v1}, Lcom/reandroid/dex/data/DefArray;->clearChildes()V

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 302
    invoke-virtual {p0, v0}, Lcom/reandroid/dex/data/ClassData;->setClassId(Lcom/reandroid/dex/id/ClassId;)V

    return-void
.end method

.method public replaceKeys(Lcom/reandroid/dex/key/Key;Lcom/reandroid/dex/key/Key;)V
    .locals 1

    .line 305
    invoke-direct {p0}, Lcom/reandroid/dex/data/ClassData;->getDefArrays()Ljava/util/Iterator;

    move-result-object p0

    .line 306
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 307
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

    .line 263
    iput-object p1, p0, Lcom/reandroid/dex/data/ClassData;->mClassId:Lcom/reandroid/dex/id/ClassId;

    .line 264
    invoke-direct {p0}, Lcom/reandroid/dex/data/ClassData;->getDefArrays()Ljava/util/Iterator;

    move-result-object p0

    .line 265
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 266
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

    .line 404
    iget-object v0, p0, Lcom/reandroid/dex/data/ClassData;->staticFields:Lcom/reandroid/dex/data/StaticFieldDefArray;

    if-eqz v0, :cond_0

    .line 405
    invoke-virtual {v0}, Lcom/reandroid/dex/data/StaticFieldDefArray;->toSmali()Ljava/util/Iterator;

    move-result-object v0

    invoke-static {v0}, Lcom/reandroid/utils/ObjectsUtil;->cast(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Iterator;

    invoke-virtual {p1, v0}, Lcom/reandroid/dex/smali/model/SmaliClass;->addFields(Ljava/util/Iterator;)V

    .line 407
    :cond_0
    iget-object v0, p0, Lcom/reandroid/dex/data/ClassData;->instanceFields:Lcom/reandroid/dex/data/FieldDefArray;

    if-eqz v0, :cond_1

    .line 408
    invoke-virtual {v0}, Lcom/reandroid/dex/data/FieldDefArray;->toSmali()Ljava/util/Iterator;

    move-result-object v0

    invoke-static {v0}, Lcom/reandroid/utils/ObjectsUtil;->cast(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Iterator;

    invoke-virtual {p1, v0}, Lcom/reandroid/dex/smali/model/SmaliClass;->addFields(Ljava/util/Iterator;)V

    .line 410
    :cond_1
    iget-object v0, p0, Lcom/reandroid/dex/data/ClassData;->directMethods:Lcom/reandroid/dex/data/MethodDefArray;

    if-eqz v0, :cond_2

    .line 411
    invoke-virtual {v0}, Lcom/reandroid/dex/data/MethodDefArray;->toSmali()Ljava/util/Iterator;

    move-result-object v0

    invoke-static {v0}, Lcom/reandroid/utils/ObjectsUtil;->cast(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Iterator;

    invoke-virtual {p1, v0}, Lcom/reandroid/dex/smali/model/SmaliClass;->addMethods(Ljava/util/Iterator;)V

    .line 413
    :cond_2
    iget-object p0, p0, Lcom/reandroid/dex/data/ClassData;->virtualMethods:Lcom/reandroid/dex/data/MethodDefArray;

    if-eqz p0, :cond_3

    .line 414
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

    .line 427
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

    .line 350
    new-instance v0, Lcom/reandroid/dex/data/ClassData$1;

    invoke-direct {p0}, Lcom/reandroid/dex/data/ClassData;->getDefArrays()Ljava/util/Iterator;

    move-result-object v1

    invoke-direct {v0, p0, v1}, Lcom/reandroid/dex/data/ClassData$1;-><init>(Lcom/reandroid/dex/data/ClassData;Ljava/util/Iterator;)V

    return-object v0
.end method

.method public uses(Lcom/reandroid/dex/key/Key;)Z
    .locals 2

    .line 329
    iget-object v0, p0, Lcom/reandroid/dex/data/ClassData;->staticFields:Lcom/reandroid/dex/data/StaticFieldDefArray;

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    .line 330
    invoke-virtual {v0, p1}, Lcom/reandroid/dex/data/DefArray;->uses(Lcom/reandroid/dex/key/Key;)Z

    move-result v0

    if-eqz v0, :cond_0

    return v1

    .line 333
    :cond_0
    iget-object v0, p0, Lcom/reandroid/dex/data/ClassData;->instanceFields:Lcom/reandroid/dex/data/FieldDefArray;

    if-eqz v0, :cond_1

    .line 334
    invoke-virtual {v0, p1}, Lcom/reandroid/dex/data/DefArray;->uses(Lcom/reandroid/dex/key/Key;)Z

    move-result v0

    if-eqz v0, :cond_1

    return v1

    .line 337
    :cond_1
    iget-object v0, p0, Lcom/reandroid/dex/data/ClassData;->directMethods:Lcom/reandroid/dex/data/MethodDefArray;

    if-eqz v0, :cond_2

    .line 338
    invoke-virtual {v0, p1}, Lcom/reandroid/dex/data/DefArray;->uses(Lcom/reandroid/dex/key/Key;)Z

    move-result v0

    if-eqz v0, :cond_2

    return v1

    .line 341
    :cond_2
    iget-object p0, p0, Lcom/reandroid/dex/data/ClassData;->virtualMethods:Lcom/reandroid/dex/data/MethodDefArray;

    if-eqz p0, :cond_3

    .line 342
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/data/DefArray;->uses(Lcom/reandroid/dex/key/Key;)Z

    move-result p0

    if-eqz p0, :cond_3

    return v1

    :cond_3
    const/4 p0, 0x0

    return p0
.end method
