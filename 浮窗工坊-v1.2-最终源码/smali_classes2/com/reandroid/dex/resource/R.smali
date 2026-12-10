.class public Lcom/reandroid/dex/resource/R;
.super Ljava/lang/Object;
.source "R.java"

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

    .line 39
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 40
    iput-object p1, p0, Lcom/reandroid/dex/resource/R;->dexClass:Lcom/reandroid/dex/model/DexClass;

    .line 41
    new-instance p1, Lcom/reandroid/utils/collection/ArrayCollection;

    invoke-direct {p1}, Lcom/reandroid/utils/collection/ArrayCollection;-><init>()V

    iput-object p1, p0, Lcom/reandroid/dex/resource/R;->typeList:Lcom/reandroid/utils/collection/ArrayCollection;

    return-void
.end method

.method private containsOnMembers(Lcom/reandroid/dex/key/TypeKey;)Z
    .locals 0

    .line 125
    invoke-virtual {p0}, Lcom/reandroid/dex/resource/R;->getDexClass()Lcom/reandroid/dex/model/DexClass;

    move-result-object p0

    invoke-static {p0}, Lcom/reandroid/dex/dalvik/DalvikMemberClass;->of(Lcom/reandroid/dex/program/AnnotatedProgram;)Lcom/reandroid/dex/dalvik/DalvikMemberClass;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 127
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

    .line 266
    new-instance v0, Lcom/reandroid/dex/resource/R;

    invoke-direct {v0, p0}, Lcom/reandroid/dex/resource/R;-><init>(Lcom/reandroid/dex/model/DexClass;)V

    return-object v0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method static createValid(Lcom/reandroid/dex/model/DexClass;)Lcom/reandroid/dex/resource/R;
    .locals 1

    .line 258
    invoke-static {p0}, Lcom/reandroid/dex/resource/R;->create(Lcom/reandroid/dex/model/DexClass;)Lcom/reandroid/dex/resource/R;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 259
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

    .line 272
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

    .line 275
    new-instance v0, Lcom/reandroid/dex/resource/R$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lcom/reandroid/dex/resource/R$$ExternalSyntheticLambda0;-><init>()V

    invoke-static {p0, v0}, Lcom/reandroid/utils/collection/ComputeIterator;->of(Ljava/util/Iterator;Ljava/util/function/Function;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method private isTypesValid()Z
    .locals 3

    .line 167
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

    .line 168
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

    .line 70
    iget-boolean v0, p0, Lcom/reandroid/dex/resource/R;->typeListLoaded:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x1

    .line 73
    iput-boolean v0, p0, Lcom/reandroid/dex/resource/R;->typeListLoaded:Z

    .line 74
    iget-object v0, p0, Lcom/reandroid/dex/resource/R;->typeList:Lcom/reandroid/utils/collection/ArrayCollection;

    .line 75
    invoke-virtual {v0}, Lcom/reandroid/utils/collection/ArrayCollection;->clear()V

    .line 76
    invoke-virtual {p0}, Lcom/reandroid/dex/resource/R;->getDexClass()Lcom/reandroid/dex/model/DexClass;

    move-result-object v1

    invoke-virtual {v1}, Lcom/reandroid/dex/model/DexClass;->getClassRepository()Lcom/reandroid/dex/model/DexClassRepository;

    move-result-object v1

    .line 77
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

    .line 187
    invoke-direct {p0}, Lcom/reandroid/dex/resource/R;->loadTypes()V

    .line 188
    invoke-virtual {p0}, Lcom/reandroid/dex/resource/R;->getDexClass()Lcom/reandroid/dex/model/DexClass;

    move-result-object v0

    .line 189
    const-string v1, "package "

    invoke-virtual {p1, v1}, Lcom/reandroid/dex/smali/SmaliWriter;->append(Ljava/lang/CharSequence;)Lcom/reandroid/dex/smali/SmaliWriter;

    .line 190
    invoke-virtual {v0}, Lcom/reandroid/dex/model/DexClass;->getKey()Lcom/reandroid/dex/key/TypeKey;

    move-result-object v1

    invoke-virtual {v1}, Lcom/reandroid/dex/key/TypeKey;->getPackageSourceName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Lcom/reandroid/dex/smali/SmaliWriter;->append(Ljava/lang/CharSequence;)Lcom/reandroid/dex/smali/SmaliWriter;

    const/16 v1, 0x3b

    .line 191
    invoke-virtual {p1, v1}, Lcom/reandroid/dex/smali/SmaliWriter;->append(C)Lcom/reandroid/dex/smali/SmaliWriter;

    .line 192
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliWriter;->newLine()V

    .line 193
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliWriter;->newLine()V

    .line 194
    invoke-virtual {v0}, Lcom/reandroid/dex/model/DexClass;->getAccessFlags()Ljava/util/Iterator;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/reandroid/dex/smali/SmaliWriter;->appendModifiers(Ljava/util/Iterator;)V

    .line 195
    const-string v0, "class "

    invoke-virtual {p1, v0}, Lcom/reandroid/dex/smali/SmaliWriter;->append(Ljava/lang/CharSequence;)Lcom/reandroid/dex/smali/SmaliWriter;

    .line 196
    invoke-virtual {p0}, Lcom/reandroid/dex/resource/R;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/reandroid/dex/smali/SmaliWriter;->append(Ljava/lang/CharSequence;)Lcom/reandroid/dex/smali/SmaliWriter;

    .line 197
    const-string v0, " {"

    invoke-virtual {p1, v0}, Lcom/reandroid/dex/smali/SmaliWriter;->append(Ljava/lang/CharSequence;)Lcom/reandroid/dex/smali/SmaliWriter;

    .line 198
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliWriter;->indentPlus()V

    .line 199
    invoke-virtual {p0}, Lcom/reandroid/dex/resource/R;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/dex/resource/RTypeItem;

    .line 200
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliWriter;->newLine()V

    .line 201
    invoke-virtual {v0, p1}, Lcom/reandroid/dex/resource/RTypeItem;->appendJava(Lcom/reandroid/dex/smali/SmaliWriter;)V

    goto :goto_0

    .line 203
    :cond_0
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliWriter;->indentMinus()V

    .line 204
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliWriter;->newLine()V

    const/16 p0, 0x7d

    .line 205
    invoke-virtual {p1, p0}, Lcom/reandroid/dex/smali/SmaliWriter;->append(C)Lcom/reandroid/dex/smali/SmaliWriter;

    return-void
.end method

.method createStyleableType(Lcom/reandroid/dex/model/DexClass;)Lcom/reandroid/dex/resource/RStyleableType;
    .locals 0

    if-eqz p1, :cond_0

    .line 100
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

    .line 94
    new-instance p0, Lcom/reandroid/dex/resource/RType;

    invoke-direct {p0, p1}, Lcom/reandroid/dex/resource/RType;-><init>(Lcom/reandroid/dex/model/DexClass;)V

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method createWithCheck(Lcom/reandroid/dex/model/DexClass;)Lcom/reandroid/dex/resource/RTypeItem;
    .locals 2

    .line 80
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/resource/R;->isChild(Lcom/reandroid/dex/model/DexClass;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 81
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/resource/R;->createType(Lcom/reandroid/dex/model/DexClass;)Lcom/reandroid/dex/resource/RType;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 82
    invoke-virtual {v0}, Lcom/reandroid/dex/resource/RTypeItem;->isValid()Z

    move-result v1

    if-eqz v1, :cond_0

    return-object v0

    .line 85
    :cond_0
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/resource/R;->createStyleableType(Lcom/reandroid/dex/model/DexClass;)Lcom/reandroid/dex/resource/RStyleableType;

    move-result-object p0

    if-eqz p0, :cond_1

    .line 86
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

    .line 233
    :cond_0
    instance-of v0, p1, Lcom/reandroid/dex/resource/R;

    if-nez v0, :cond_1

    const/4 p0, 0x0

    return p0

    .line 236
    :cond_1
    check-cast p1, Lcom/reandroid/dex/resource/R;

    .line 237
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

    .line 139
    iget-object p0, p0, Lcom/reandroid/dex/resource/R;->dexClass:Lcom/reandroid/dex/model/DexClass;

    return-object p0
.end method

.method public getKey()Lcom/reandroid/dex/key/TypeKey;
    .locals 0

    .line 136
    invoke-virtual {p0}, Lcom/reandroid/dex/resource/R;->getDexClass()Lcom/reandroid/dex/model/DexClass;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexClass;->getKey()Lcom/reandroid/dex/key/TypeKey;

    move-result-object p0

    return-object p0
.end method

.method public getName()Ljava/lang/String;
    .locals 0

    .line 133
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

    .line 52
    new-instance v0, Lcom/reandroid/dex/resource/R$1;

    .line 53
    invoke-virtual {p0}, Lcom/reandroid/dex/resource/R;->getStyleables()Ljava/util/Iterator;

    move-result-object v1

    invoke-direct {v0, p0, v1}, Lcom/reandroid/dex/resource/R$1;-><init>(Lcom/reandroid/dex/resource/R;Ljava/util/Iterator;)V

    .line 59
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

    .line 49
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

    .line 65
    invoke-direct {p0}, Lcom/reandroid/dex/resource/R;->loadTypes()V

    .line 66
    iget-object p0, p0, Lcom/reandroid/dex/resource/R;->typeList:Lcom/reandroid/utils/collection/ArrayCollection;

    return-object p0
.end method

.method public hashCode()I
    .locals 0

    .line 241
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

    .line 106
    invoke-virtual {p1}, Lcom/reandroid/dex/model/DexClass;->isAbstract()Z

    move-result v1

    if-nez v1, :cond_3

    .line 107
    invoke-virtual {p1}, Lcom/reandroid/dex/model/DexClass;->isInterface()Z

    move-result v1

    if-nez v1, :cond_3

    .line 108
    invoke-virtual {p1}, Lcom/reandroid/dex/model/DexClass;->isEnum()Z

    move-result v1

    if-nez v1, :cond_3

    .line 111
    invoke-virtual {p0}, Lcom/reandroid/dex/resource/R;->getKey()Lcom/reandroid/dex/key/TypeKey;

    move-result-object v1

    .line 112
    invoke-virtual {p1}, Lcom/reandroid/dex/model/DexClass;->getKey()Lcom/reandroid/dex/key/TypeKey;

    move-result-object p1

    .line 113
    invoke-virtual {v1, p1}, Lcom/reandroid/dex/key/TypeKey;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    return v0

    .line 116
    :cond_0
    invoke-virtual {v1, p1}, Lcom/reandroid/dex/key/TypeKey;->equalsPackage(Lcom/reandroid/dex/key/TypeKey;)Z

    move-result v2

    if-nez v2, :cond_1

    return v0

    .line 119
    :cond_1
    invoke-direct {p0, v1}, Lcom/reandroid/dex/resource/R;->containsOnMembers(Lcom/reandroid/dex/key/TypeKey;)Z

    move-result p0

    if-eqz p0, :cond_2

    const/4 p0, 0x1

    return p0

    .line 122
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

    .line 146
    invoke-virtual {p0}, Lcom/reandroid/dex/resource/R;->getDexClass()Lcom/reandroid/dex/model/DexClass;

    move-result-object v0

    .line 147
    invoke-virtual {v0}, Lcom/reandroid/dex/model/DexClass;->isAbstract()Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_3

    .line 148
    invoke-virtual {v0}, Lcom/reandroid/dex/model/DexClass;->isInterface()Z

    move-result v1

    if-nez v1, :cond_3

    .line 149
    invoke-virtual {v0}, Lcom/reandroid/dex/model/DexClass;->isEnum()Z

    move-result v1

    if-nez v1, :cond_3

    .line 150
    invoke-virtual {v0}, Lcom/reandroid/dex/model/DexClass;->isSynthetic()Z

    move-result v1

    if-nez v1, :cond_3

    .line 153
    invoke-virtual {v0}, Lcom/reandroid/dex/model/DexClass;->declaredFields()Ljava/util/Iterator;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    return v2

    .line 156
    :cond_0
    invoke-virtual {v0}, Lcom/reandroid/dex/model/DexClass;->declaredMethods()Ljava/util/Iterator;

    move-result-object v0

    .line 157
    :cond_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    .line 158
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/reandroid/dex/model/DexMethod;

    .line 159
    invoke-virtual {v1}, Lcom/reandroid/dex/model/DexMethod;->isConstructor()Z

    move-result v1

    if-nez v1, :cond_1

    return v2

    .line 163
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

    .line 46
    invoke-virtual {p0}, Lcom/reandroid/dex/resource/R;->getTypeList()Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public refresh()V
    .locals 1

    const/4 v0, 0x0

    .line 142
    iput-boolean v0, p0, Lcom/reandroid/dex/resource/R;->typeListLoaded:Z

    .line 143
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

    .line 216
    const-string v0, "utf8"

    const/4 v1, 0x0

    invoke-interface {p2, v0, v1}, Lorg/xmlpull/v1/XmlSerializer;->startDocument(Ljava/lang/String;Ljava/lang/Boolean;)V

    const/4 v0, 0x1

    .line 217
    invoke-static {p2, v0}, Lcom/reandroid/apk/XmlHelper;->setIndent(Lorg/xmlpull/v1/XmlSerializer;Z)V

    .line 219
    const-string v0, "resources"

    invoke-interface {p2, v1, v0}, Lorg/xmlpull/v1/XmlSerializer;->startTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 220
    invoke-virtual {p0}, Lcom/reandroid/dex/resource/R;->getRDeclareStyleables()Ljava/util/Iterator;

    move-result-object p0

    .line 221
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 222
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/reandroid/dex/resource/RDeclareStyleable;

    .line 223
    invoke-virtual {v2, p1, p2}, Lcom/reandroid/dex/resource/RDeclareStyleable;->serialize(Lcom/reandroid/arsc/chunk/TableBlock;Lorg/xmlpull/v1/XmlSerializer;)V

    goto :goto_0

    .line 225
    :cond_0
    invoke-interface {p2, v1, v0}, Lorg/xmlpull/v1/XmlSerializer;->endTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 226
    invoke-interface {p2}, Lorg/xmlpull/v1/XmlSerializer;->endDocument()V

    return-void
.end method

.method public size()I
    .locals 0

    .line 62
    invoke-virtual {p0}, Lcom/reandroid/dex/resource/R;->getTypeList()Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result p0

    return p0
.end method

.method public toJavaString()Ljava/lang/String;
    .locals 2

    .line 176
    new-instance v0, Ljava/io/StringWriter;

    invoke-direct {v0}, Ljava/io/StringWriter;-><init>()V

    .line 177
    new-instance v1, Lcom/reandroid/dex/smali/SmaliWriter;

    invoke-direct {v1}, Lcom/reandroid/dex/smali/SmaliWriter;-><init>()V

    .line 178
    invoke-virtual {v1, v0}, Lcom/reandroid/dex/smali/SmaliWriter;->setWriter(Ljava/io/Writer;)V

    .line 180
    :try_start_0
    invoke-virtual {p0, v1}, Lcom/reandroid/dex/resource/R;->appendJava(Lcom/reandroid/dex/smali/SmaliWriter;)V

    .line 181
    invoke-virtual {v1}, Lcom/reandroid/dex/smali/SmaliWriter;->close()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 184
    :catch_0
    invoke-virtual {v0}, Ljava/io/StringWriter;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public toString()Ljava/lang/String;
    .locals 3

    .line 245
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 246
    iget-boolean v1, p0, Lcom/reandroid/dex/resource/R;->typeListLoaded:Z

    if-nez v1, :cond_0

    .line 248
    const-string v2, "NOT-LOADED: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 250
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/dex/resource/R;->getKey()Lcom/reandroid/dex/key/TypeKey;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    if-eqz v1, :cond_1

    .line 252
    const-string v1, ", size = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 253
    invoke-virtual {p0}, Lcom/reandroid/dex/resource/R;->size()I

    move-result p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 255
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

    .line 208
    new-instance v0, Ljava/io/StringWriter;

    invoke-direct {v0}, Ljava/io/StringWriter;-><init>()V

    .line 209
    invoke-static {v0}, Lcom/reandroid/xml/XMLFactory;->newSerializer(Ljava/io/Writer;)Lorg/xmlpull/v1/XmlSerializer;

    move-result-object v1

    .line 210
    invoke-virtual {p0, p1, v1}, Lcom/reandroid/dex/resource/R;->serialize(Lcom/reandroid/arsc/chunk/TableBlock;Lorg/xmlpull/v1/XmlSerializer;)V

    .line 211
    invoke-interface {v1}, Lorg/xmlpull/v1/XmlSerializer;->flush()V

    .line 212
    invoke-virtual {v0}, Ljava/io/StringWriter;->close()V

    .line 213
    invoke-virtual {v0}, Ljava/io/StringWriter;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
