.class public Lcom/reandroid/graph/cleaners/UnusedFieldsCleaner;
.super Lcom/reandroid/graph/cleaners/UnusedClassComponentCleaner;
.source "UnusedFieldsCleaner.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/reandroid/graph/cleaners/UnusedClassComponentCleaner<",
        "Lcom/reandroid/dex/model/DexField;",
        ">;"
    }
.end annotation


# direct methods
.method public constructor <init>(Lcom/reandroid/graph/ApkBuildOption;Lcom/reandroid/apk/ApkModule;Lcom/reandroid/dex/model/DexClassRepository;)V
    .locals 0

    .line 31
    invoke-direct {p0, p1, p2, p3}, Lcom/reandroid/graph/cleaners/UnusedClassComponentCleaner;-><init>(Lcom/reandroid/graph/ApkBuildOption;Lcom/reandroid/apk/ApkModule;Lcom/reandroid/dex/model/DexClassRepository;)V

    return-void
.end method

.method private isUnusedField(Lcom/reandroid/dex/model/DexField;)Z
    .locals 1

    .line 55
    invoke-direct {p0, p1}, Lcom/reandroid/graph/cleaners/UnusedFieldsCleaner;->isUnusedPrivateField(Lcom/reandroid/dex/model/DexField;)Z

    move-result v0

    if-nez v0, :cond_0

    invoke-direct {p0, p1}, Lcom/reandroid/graph/cleaners/UnusedFieldsCleaner;->isUnusedInstanceField(Lcom/reandroid/dex/model/DexField;)Z

    move-result p0

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    const/4 p0, 0x1

    return p0
.end method

.method private isUnusedInstanceField(Lcom/reandroid/dex/model/DexField;)Z
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method private isUnusedPrivateField(Lcom/reandroid/dex/model/DexField;)Z
    .locals 4

    .line 58
    invoke-virtual {p1}, Lcom/reandroid/dex/model/DexField;->isPrivate()Z

    move-result p0

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    .line 61
    :cond_0
    invoke-virtual {p1}, Lcom/reandroid/dex/model/DexField;->getKey()Lcom/reandroid/dex/key/FieldKey;

    move-result-object p0

    .line 62
    invoke-virtual {p0}, Lcom/reandroid/dex/key/FieldKey;->getName()Ljava/lang/String;

    move-result-object v1

    .line 63
    invoke-virtual {p1}, Lcom/reandroid/dex/model/DexField;->getDexClass()Lcom/reandroid/dex/model/DexClass;

    move-result-object p1

    invoke-virtual {p1}, Lcom/reandroid/dex/model/DexClass;->getDexInstructions()Ljava/util/Iterator;

    move-result-object p1

    .line 64
    :cond_1
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3

    .line 65
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/reandroid/dex/model/DexInstruction;

    .line 66
    invoke-virtual {v2}, Lcom/reandroid/dex/model/DexInstruction;->getKeyAsField()Lcom/reandroid/dex/key/FieldKey;

    move-result-object v3

    invoke-virtual {p0, v3}, Lcom/reandroid/dex/key/FieldKey;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_2

    invoke-virtual {v2}, Lcom/reandroid/dex/model/DexInstruction;->getString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    :cond_2
    return v0

    :cond_3
    const/4 p0, 0x1

    return p0
.end method


# virtual methods
.method protected isEnabled()Z
    .locals 0

    .line 36
    invoke-virtual {p0}, Lcom/reandroid/graph/cleaners/UnusedFieldsCleaner;->getBuildOption()Lcom/reandroid/graph/ApkBuildOption;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/graph/ApkBuildOption;->isMinifyFields()Z

    move-result p0

    return p0
.end method

.method protected listUnusedInClass(Lcom/reandroid/dex/model/DexClass;)Ljava/util/List;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/model/DexClass;",
            ")",
            "Ljava/util/List<",
            "Lcom/reandroid/dex/model/DexField;",
            ">;"
        }
    .end annotation

    .line 40
    invoke-virtual {p1}, Lcom/reandroid/dex/model/DexClass;->declaredFields()Ljava/util/Iterator;

    move-result-object p1

    const/4 v0, 0x0

    .line 42
    :cond_0
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    .line 43
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/reandroid/dex/model/DexField;

    .line 44
    invoke-direct {p0, v1}, Lcom/reandroid/graph/cleaners/UnusedFieldsCleaner;->isUnusedField(Lcom/reandroid/dex/model/DexField;)Z

    move-result v2

    if-eqz v2, :cond_0

    if-nez v0, :cond_1

    .line 46
    new-instance v0, Lcom/reandroid/utils/collection/ArrayCollection;

    invoke-direct {v0}, Lcom/reandroid/utils/collection/ArrayCollection;-><init>()V

    .line 48
    :cond_1
    invoke-virtual {v0, v1}, Lcom/reandroid/utils/collection/ArrayCollection;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_2
    return-object v0
.end method
