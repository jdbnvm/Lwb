.class public Lcom/reandroid/dex/tools/DexValidator;
.super Ljava/lang/Object;
.source "DexValidator.java"


# instance fields
.field private final classRepository:Lcom/reandroid/dex/model/DexClassRepository;


# direct methods
.method public constructor <init>(Lcom/reandroid/dex/model/DexClassRepository;)V
    .locals 0

    .line 34
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 35
    iput-object p1, p0, Lcom/reandroid/dex/tools/DexValidator;->classRepository:Lcom/reandroid/dex/model/DexClassRepository;

    return-void
.end method

.method private getClassRepository()Lcom/reandroid/dex/model/DexClassRepository;
    .locals 0

    .line 72
    iget-object p0, p0, Lcom/reandroid/dex/tools/DexValidator;->classRepository:Lcom/reandroid/dex/model/DexClassRepository;

    return-object p0
.end method


# virtual methods
.method public findMissingOrInaccessibleFields()Ljava/util/Set;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Lcom/reandroid/dex/key/FieldKey;",
            ">;"
        }
    .end annotation

    .line 39
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    .line 40
    invoke-direct {p0}, Lcom/reandroid/dex/tools/DexValidator;->getClassRepository()Lcom/reandroid/dex/model/DexClassRepository;

    move-result-object p0

    .line 41
    sget-object v1, Lcom/reandroid/dex/sections/SectionType;->FIELD_ID:Lcom/reandroid/dex/sections/SectionType;

    invoke-interface {p0, v1}, Lcom/reandroid/dex/model/DexClassRepository;->getItems(Lcom/reandroid/dex/sections/SectionType;)Ljava/util/Iterator;

    move-result-object v1

    .line 42
    :cond_0
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    .line 43
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/reandroid/dex/id/FieldId;

    invoke-virtual {v2}, Lcom/reandroid/dex/id/FieldId;->getKey()Lcom/reandroid/dex/key/FieldKey;

    move-result-object v2

    .line 44
    invoke-interface {v0, v2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_0

    .line 47
    invoke-virtual {v2}, Lcom/reandroid/dex/key/FieldKey;->getDeclaring()Lcom/reandroid/dex/key/TypeKey;

    move-result-object v3

    invoke-interface {p0, v3}, Lcom/reandroid/dex/model/DexClassRepository;->getDexClass(Lcom/reandroid/dex/key/TypeKey;)Lcom/reandroid/dex/model/DexClass;

    move-result-object v3

    if-eqz v3, :cond_0

    .line 48
    invoke-virtual {v3, v2}, Lcom/reandroid/dex/model/DexClass;->getField(Lcom/reandroid/dex/key/FieldKey;)Lcom/reandroid/dex/model/DexField;

    move-result-object v3

    if-nez v3, :cond_0

    .line 49
    invoke-interface {v0, v2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_1
    return-object v0
.end method

.method public findMissingOrInaccessibleMethods()Ljava/util/Set;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Lcom/reandroid/dex/key/MethodKey;",
            ">;"
        }
    .end annotation

    .line 55
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    .line 56
    invoke-direct {p0}, Lcom/reandroid/dex/tools/DexValidator;->getClassRepository()Lcom/reandroid/dex/model/DexClassRepository;

    move-result-object p0

    .line 57
    sget-object v1, Lcom/reandroid/dex/sections/SectionType;->METHOD_ID:Lcom/reandroid/dex/sections/SectionType;

    invoke-interface {p0, v1}, Lcom/reandroid/dex/model/DexClassRepository;->getItems(Lcom/reandroid/dex/sections/SectionType;)Ljava/util/Iterator;

    move-result-object v1

    .line 58
    :cond_0
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    .line 59
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/reandroid/dex/id/MethodId;

    invoke-virtual {v2}, Lcom/reandroid/dex/id/MethodId;->getKey()Lcom/reandroid/dex/key/MethodKey;

    move-result-object v2

    .line 60
    invoke-interface {v0, v2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_0

    .line 63
    invoke-virtual {v2}, Lcom/reandroid/dex/key/MethodKey;->getDeclaring()Lcom/reandroid/dex/key/TypeKey;

    move-result-object v3

    invoke-interface {p0, v3}, Lcom/reandroid/dex/model/DexClassRepository;->getDexClass(Lcom/reandroid/dex/key/TypeKey;)Lcom/reandroid/dex/model/DexClass;

    move-result-object v3

    if-eqz v3, :cond_0

    .line 64
    invoke-virtual {v3, v2}, Lcom/reandroid/dex/model/DexClass;->getMethod(Lcom/reandroid/dex/key/MethodKey;)Lcom/reandroid/dex/model/DexMethod;

    move-result-object v3

    if-nez v3, :cond_0

    .line 65
    invoke-interface {v0, v2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_1
    return-object v0
.end method
