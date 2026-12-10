.class public Lcom/reandroid/dex/refactor/RenameFields;
.super Lcom/reandroid/dex/refactor/Rename;
.source "RenameFields.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/reandroid/dex/refactor/Rename<",
        "Lcom/reandroid/dex/key/FieldKey;",
        ">;"
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 32
    invoke-direct {p0}, Lcom/reandroid/dex/refactor/Rename;-><init>()V

    return-void
.end method

.method private applyToFieldIds(Lcom/reandroid/dex/model/DexClassRepository;Ljava/util/List;)I
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/model/DexClassRepository;",
            "Ljava/util/List<",
            "Lcom/reandroid/dex/key/KeyPair<",
            "Lcom/reandroid/dex/key/FieldKey;",
            "Lcom/reandroid/dex/key/FieldKey;",
            ">;>;)I"
        }
    .end annotation

    .line 80
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    const/4 p2, 0x0

    :cond_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/dex/key/KeyPair;

    .line 81
    invoke-virtual {v0}, Lcom/reandroid/dex/key/KeyPair;->getFirst()Lcom/reandroid/dex/key/Key;

    move-result-object v1

    check-cast v1, Lcom/reandroid/dex/key/FieldKey;

    .line 82
    invoke-virtual {v0}, Lcom/reandroid/dex/key/KeyPair;->getSecond()Lcom/reandroid/dex/key/Key;

    move-result-object v0

    check-cast v0, Lcom/reandroid/dex/key/FieldKey;

    .line 83
    sget-object v2, Lcom/reandroid/dex/sections/SectionType;->FIELD_ID:Lcom/reandroid/dex/sections/SectionType;

    invoke-interface {p1, v2, v1}, Lcom/reandroid/dex/model/DexClassRepository;->getItems(Lcom/reandroid/dex/sections/SectionType;Lcom/reandroid/dex/key/Key;)Ljava/util/Iterator;

    move-result-object v1

    .line 84
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 85
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/reandroid/dex/id/FieldId;

    .line 86
    invoke-virtual {v2, v0}, Lcom/reandroid/dex/id/FieldId;->setKey(Lcom/reandroid/dex/key/FieldKey;)V

    add-int/lit8 p2, p2, 0x1

    goto :goto_0

    :cond_1
    return p2
.end method


# virtual methods
.method public add(Lcom/reandroid/dex/model/DexClassRepository;Lcom/reandroid/dex/key/FieldKey;Ljava/lang/String;)V
    .locals 0

    .line 36
    invoke-virtual {p2, p3}, Lcom/reandroid/dex/key/FieldKey;->changeName(Ljava/lang/String;)Lcom/reandroid/dex/key/FieldKey;

    move-result-object p3

    invoke-virtual {p0, p1, p2, p3}, Lcom/reandroid/dex/refactor/RenameFields;->add(Lcom/reandroid/dex/model/DexClassRepository;Lcom/reandroid/dex/key/Key;Lcom/reandroid/dex/key/Key;)V

    return-void
.end method

.method public add(Lcom/reandroid/dex/model/DexClassRepository;Lcom/reandroid/dex/key/KeyPair;)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/model/DexClassRepository;",
            "Lcom/reandroid/dex/key/KeyPair<",
            "Lcom/reandroid/dex/key/FieldKey;",
            "Lcom/reandroid/dex/key/FieldKey;",
            ">;)V"
        }
    .end annotation

    .line 40
    invoke-virtual {p2}, Lcom/reandroid/dex/key/KeyPair;->isValid()Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-virtual {p0, p2}, Lcom/reandroid/dex/refactor/RenameFields;->isLocked(Lcom/reandroid/dex/key/KeyPair;)Z

    move-result v0

    if-nez v0, :cond_3

    .line 43
    invoke-virtual {p2}, Lcom/reandroid/dex/key/KeyPair;->getFirst()Lcom/reandroid/dex/key/Key;

    move-result-object v0

    check-cast v0, Lcom/reandroid/dex/key/FieldKey;

    .line 44
    invoke-virtual {p2}, Lcom/reandroid/dex/key/KeyPair;->getSecond()Lcom/reandroid/dex/key/Key;

    move-result-object v1

    check-cast v1, Lcom/reandroid/dex/key/FieldKey;

    .line 45
    invoke-virtual {v0}, Lcom/reandroid/dex/key/FieldKey;->getType()Lcom/reandroid/dex/key/TypeKey;

    move-result-object v2

    invoke-virtual {v1}, Lcom/reandroid/dex/key/FieldKey;->getType()Lcom/reandroid/dex/key/TypeKey;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/reandroid/dex/key/TypeKey;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3

    .line 48
    invoke-virtual {p0, p1, v1}, Lcom/reandroid/dex/refactor/RenameFields;->containsDeclaration(Lcom/reandroid/dex/model/DexClassRepository;Lcom/reandroid/dex/key/FieldKey;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 49
    invoke-virtual {p0, p2}, Lcom/reandroid/dex/refactor/RenameFields;->lock(Lcom/reandroid/dex/key/KeyPair;)V

    return-void

    .line 52
    :cond_0
    new-instance v2, Lcom/reandroid/utils/collection/ArrayCollection;

    invoke-direct {v2}, Lcom/reandroid/utils/collection/ArrayCollection;-><init>()V

    .line 53
    invoke-interface {v2, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 54
    invoke-interface {p1, v0}, Lcom/reandroid/dex/model/DexClassRepository;->findEquivalentFields(Lcom/reandroid/dex/key/FieldKey;)Ljava/util/Iterator;

    move-result-object p1

    .line 55
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_2

    .line 56
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/reandroid/dex/key/FieldKey;

    .line 57
    new-instance v0, Lcom/reandroid/dex/key/KeyPair;

    .line 58
    invoke-virtual {v1}, Lcom/reandroid/dex/key/FieldKey;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p2, v3}, Lcom/reandroid/dex/key/FieldKey;->changeName(Ljava/lang/String;)Lcom/reandroid/dex/key/FieldKey;

    move-result-object v3

    invoke-direct {v0, p2, v3}, Lcom/reandroid/dex/key/KeyPair;-><init>(Lcom/reandroid/dex/key/Key;Lcom/reandroid/dex/key/Key;)V

    .line 59
    invoke-virtual {p0, v0}, Lcom/reandroid/dex/refactor/RenameFields;->isLocked(Lcom/reandroid/dex/key/KeyPair;)Z

    move-result p2

    if-eqz p2, :cond_1

    .line 60
    invoke-virtual {p0, v2}, Lcom/reandroid/dex/refactor/RenameFields;->lockAll(Ljava/lang/Iterable;)V

    .line 61
    invoke-interface {v2}, Ljava/util/List;->clear()V

    goto :goto_1

    .line 64
    :cond_1
    invoke-interface {v2, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 66
    :cond_2
    :goto_1
    invoke-virtual {p0, v2}, Lcom/reandroid/dex/refactor/RenameFields;->addAll(Ljava/util/Collection;)V

    :cond_3
    return-void
.end method

.method public apply(Lcom/reandroid/dex/model/DexClassRepository;)I
    .locals 1

    .line 71
    invoke-virtual {p0}, Lcom/reandroid/dex/refactor/RenameFields;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p0, 0x0

    return p0

    .line 74
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/dex/refactor/RenameFields;->toList()Ljava/util/List;

    move-result-object v0

    .line 75
    invoke-direct {p0, p1, v0}, Lcom/reandroid/dex/refactor/RenameFields;->applyToFieldIds(Lcom/reandroid/dex/model/DexClassRepository;Ljava/util/List;)I

    move-result p0

    return p0
.end method

.method protected containsDeclaration(Lcom/reandroid/dex/model/DexClassRepository;Lcom/reandroid/dex/key/FieldKey;)Z
    .locals 0

    const/4 p0, 0x1

    .line 95
    invoke-interface {p1, p2, p0}, Lcom/reandroid/dex/model/DexClassRepository;->getDeclaredField(Lcom/reandroid/dex/key/FieldKey;Z)Lcom/reandroid/dex/model/DexField;

    move-result-object p1

    if-eqz p1, :cond_0

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method protected bridge synthetic containsDeclaration(Lcom/reandroid/dex/model/DexClassRepository;Lcom/reandroid/dex/key/Key;)Z
    .locals 0

    .line 29
    check-cast p2, Lcom/reandroid/dex/key/FieldKey;

    invoke-virtual {p0, p1, p2}, Lcom/reandroid/dex/refactor/RenameFields;->containsDeclaration(Lcom/reandroid/dex/model/DexClassRepository;Lcom/reandroid/dex/key/FieldKey;)Z

    move-result p0

    return p0
.end method

.method public getSmaliDirective()Lcom/reandroid/dex/smali/SmaliDirective;
    .locals 0

    .line 99
    sget-object p0, Lcom/reandroid/dex/smali/SmaliDirective;->FIELD:Lcom/reandroid/dex/smali/SmaliDirective;

    return-object p0
.end method
