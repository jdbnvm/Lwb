.class public Lcom/reandroid/dex/refactor/RenameTypes;
.super Lcom/reandroid/dex/refactor/Rename;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/reandroid/dex/refactor/Rename<",
        "Lcom/reandroid/dex/key/TypeKey;",
        ">;"
    }
.end annotation


# static fields
.field public static final DEFAULT_ARRAY_DEPTH:I


# instance fields
.field private arrayDepth:I

.field private fixAccessibility:Z

.field private fixInnerSimpleName:Z

.field private fixSourceFileName:Z

.field private mChanged:Z

.field private final packageKeyList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/reandroid/dex/key/KeyPair<",
            "Lcom/reandroid/dex/key/PackageKey;",
            "Lcom/reandroid/dex/key/PackageKey;",
            ">;>;"
        }
    .end annotation
.end field

.field private renameInnerClasses:Z

.field private renameSourceClassName:Z

.field private final renamedStrings:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private skipSourceRenameRootPackageClass:Z

.field private final stringMap:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final subPackageKeyList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/reandroid/dex/key/KeyPair<",
            "Lcom/reandroid/dex/key/PackageKey;",
            "Lcom/reandroid/dex/key/PackageKey;",
            ">;>;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const/4 v0, 0x3

    invoke-static {v0}, Lcom/reandroid/utils/ObjectsUtil;->of(I)I

    move-result v0

    sput v0, Lcom/reandroid/dex/refactor/RenameTypes;->DEFAULT_ARRAY_DEPTH:I

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    invoke-direct {p0}, Lcom/reandroid/dex/refactor/Rename;-><init>()V

    new-instance v0, Lcom/reandroid/utils/collection/ArrayCollection;

    invoke-direct {v0}, Lcom/reandroid/utils/collection/ArrayCollection;-><init>()V

    iput-object v0, p0, Lcom/reandroid/dex/refactor/RenameTypes;->packageKeyList:Ljava/util/List;

    new-instance v0, Lcom/reandroid/utils/collection/ArrayCollection;

    invoke-direct {v0}, Lcom/reandroid/utils/collection/ArrayCollection;-><init>()V

    iput-object v0, p0, Lcom/reandroid/dex/refactor/RenameTypes;->subPackageKeyList:Ljava/util/List;

    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lcom/reandroid/dex/refactor/RenameTypes;->renamedStrings:Ljava/util/Set;

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/reandroid/dex/refactor/RenameTypes;->stringMap:Ljava/util/Map;

    sget v0, Lcom/reandroid/dex/refactor/RenameTypes;->DEFAULT_ARRAY_DEPTH:I

    iput v0, p0, Lcom/reandroid/dex/refactor/RenameTypes;->arrayDepth:I

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/reandroid/dex/refactor/RenameTypes;->renameSourceClassName:Z

    iput-boolean v0, p0, Lcom/reandroid/dex/refactor/RenameTypes;->skipSourceRenameRootPackageClass:Z

    iput-boolean v0, p0, Lcom/reandroid/dex/refactor/RenameTypes;->fixAccessibility:Z

    iput-boolean v0, p0, Lcom/reandroid/dex/refactor/RenameTypes;->fixInnerSimpleName:Z

    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/reandroid/dex/refactor/RenameTypes;->fixSourceFileName:Z

    iput-boolean v1, p0, Lcom/reandroid/dex/refactor/RenameTypes;->renameInnerClasses:Z

    iput-boolean v0, p0, Lcom/reandroid/dex/refactor/RenameTypes;->mChanged:Z

    return-void
.end method

.method private applyFix(Lcom/reandroid/dex/model/DexClassRepository;)V
    .locals 6

    iget-object v0, p0, Lcom/reandroid/dex/refactor/RenameTypes;->renamedStrings:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_4

    iget-boolean v1, p0, Lcom/reandroid/dex/refactor/RenameTypes;->fixAccessibility:Z

    iget-boolean v2, p0, Lcom/reandroid/dex/refactor/RenameTypes;->fixInnerSimpleName:Z

    iget-boolean v3, p0, Lcom/reandroid/dex/refactor/RenameTypes;->fixSourceFileName:Z

    if-nez v1, :cond_0

    if-nez v2, :cond_0

    if-eqz v3, :cond_4

    :cond_0
    new-instance v4, Lcom/reandroid/dex/refactor/RenameTypes$$ExternalSyntheticLambda0;

    invoke-direct {v4, v0}, Lcom/reandroid/dex/refactor/RenameTypes$$ExternalSyntheticLambda0;-><init>(Ljava/util/Set;)V

    invoke-interface {p1, v4}, Lcom/reandroid/dex/model/DexClassRepository;->getDexClasses(Ljava/util/function/Predicate;)Ljava/util/Iterator;

    move-result-object p1

    :cond_1
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_4

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/dex/model/DexClass;

    if-eqz v1, :cond_2

    invoke-virtual {v0}, Lcom/reandroid/dex/model/DexClass;->fixAccessibility()Ljava/util/Set;

    :cond_2
    if-eqz v2, :cond_3

    invoke-virtual {v0}, Lcom/reandroid/dex/model/DexClass;->fixDalvikInnerClassName()V

    :cond_3
    if-eqz v3, :cond_1

    invoke-virtual {v0}, Lcom/reandroid/dex/model/DexClass;->getKey()Lcom/reandroid/dex/key/TypeKey;

    move-result-object v4

    invoke-direct {p0, v4}, Lcom/reandroid/dex/refactor/RenameTypes;->isSimpleNameChanged(Lcom/reandroid/dex/key/TypeKey;)Z

    move-result v5

    if-eqz v5, :cond_1

    invoke-virtual {v4}, Lcom/reandroid/dex/key/TypeKey;->getTypeName()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lcom/reandroid/dex/common/DexUtils;->toSourceFileName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Lcom/reandroid/dex/model/DexClass;->setSourceFile(Ljava/lang/String;)V

    goto :goto_0

    :cond_4
    return-void
.end method

.method private buildRenameMap()V
    .locals 12

    iget-boolean v0, p0, Lcom/reandroid/dex/refactor/RenameTypes;->mChanged:Z

    if-eqz v0, :cond_3

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/reandroid/dex/refactor/RenameTypes;->mChanged:Z

    invoke-virtual {p0}, Lcom/reandroid/dex/refactor/RenameTypes;->toList()Ljava/util/List;

    move-result-object v1

    iget-boolean v2, p0, Lcom/reandroid/dex/refactor/RenameTypes;->renameSourceClassName:Z

    iget-boolean v3, p0, Lcom/reandroid/dex/refactor/RenameTypes;->skipSourceRenameRootPackageClass:Z

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v4

    iget-object v5, p0, Lcom/reandroid/dex/refactor/RenameTypes;->stringMap:Ljava/util/Map;

    iget p0, p0, Lcom/reandroid/dex/refactor/RenameTypes;->arrayDepth:I

    const/4 v6, 0x1

    add-int/2addr p0, v6

    :goto_0
    if-ge v0, v4, :cond_3

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/reandroid/dex/key/KeyPair;

    invoke-virtual {v7}, Lcom/reandroid/dex/key/KeyPair;->getFirst()Lcom/reandroid/dex/key/Key;

    move-result-object v8

    check-cast v8, Lcom/reandroid/dex/key/TypeKey;

    invoke-virtual {v7}, Lcom/reandroid/dex/key/KeyPair;->getSecond()Lcom/reandroid/dex/key/Key;

    move-result-object v7

    check-cast v7, Lcom/reandroid/dex/key/TypeKey;

    invoke-virtual {v8}, Lcom/reandroid/dex/key/TypeKey;->getTypeName()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v7}, Lcom/reandroid/dex/key/TypeKey;->getTypeName()Ljava/lang/String;

    move-result-object v10

    invoke-interface {v5, v9, v10}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move v9, v6

    :goto_1
    if-ge v9, p0, :cond_0

    invoke-virtual {v8, v9}, Lcom/reandroid/dex/key/TypeKey;->getArrayType(I)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v7, v9}, Lcom/reandroid/dex/key/TypeKey;->getArrayType(I)Ljava/lang/String;

    move-result-object v11

    invoke-interface {v5, v10, v11}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v9, v9, 0x1

    goto :goto_1

    :cond_0
    if-eqz v2, :cond_2

    invoke-virtual {v8}, Lcom/reandroid/dex/key/TypeKey;->getTypeName()Ljava/lang/String;

    move-result-object v9

    if-eqz v3, :cond_1

    const/16 v10, 0x2f

    invoke-virtual {v9, v10}, Ljava/lang/String;->indexOf(I)I

    move-result v9

    if-lez v9, :cond_2

    :cond_1
    invoke-virtual {v8}, Lcom/reandroid/dex/key/TypeKey;->getSourceName()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7}, Lcom/reandroid/dex/key/TypeKey;->getSourceName()Ljava/lang/String;

    move-result-object v7

    invoke-interface {v5, v8, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_2
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_3
    return-void
.end method

.method private isSimpleNameChanged(Lcom/reandroid/dex/key/TypeKey;)Z
    .locals 0

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/refactor/RenameTypes;->getFlipped(Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/KeyPair;

    move-result-object p0

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/dex/key/KeyPair;->getFirst()Lcom/reandroid/dex/key/Key;

    move-result-object p1

    check-cast p1, Lcom/reandroid/dex/key/TypeKey;

    invoke-virtual {p1}, Lcom/reandroid/dex/key/TypeKey;->getSimpleName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0}, Lcom/reandroid/dex/key/KeyPair;->getSecond()Lcom/reandroid/dex/key/Key;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/key/TypeKey;

    invoke-virtual {p0}, Lcom/reandroid/dex/key/TypeKey;->getSimpleName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    xor-int/lit8 p0, p0, 0x1

    return p0
.end method

.method static synthetic lambda$add$1(Lcom/reandroid/dex/key/TypeKey;Lcom/reandroid/dex/key/Key;)Z
    .locals 0

    invoke-interface {p1}, Lcom/reandroid/dex/key/Key;->getDeclaring()Lcom/reandroid/dex/key/TypeKey;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/key/TypeKey;->isOuterOf(Lcom/reandroid/dex/key/TypeKey;)Z

    move-result p0

    return p0
.end method

.method static synthetic lambda$addPackage$0(Lcom/reandroid/dex/key/PackageKey;ZLcom/reandroid/dex/key/Key;)Z
    .locals 0

    check-cast p2, Lcom/reandroid/dex/key/TypeKey;

    invoke-virtual {p2, p0, p1}, Lcom/reandroid/dex/key/TypeKey;->isPackage(Lcom/reandroid/dex/key/PackageKey;Z)Z

    move-result p0

    return p0
.end method

.method static synthetic lambda$applyFix$3(Ljava/util/Set;Lcom/reandroid/dex/key/TypeKey;)Z
    .locals 0

    invoke-virtual {p1}, Lcom/reandroid/dex/key/TypeKey;->getTypeName()Ljava/lang/String;

    move-result-object p1

    invoke-interface {p0, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method static synthetic lambda$renameAnnotationSignatures$2(Lcom/reandroid/dex/data/AnnotationItem;)Lcom/reandroid/dex/dalvik/DalvikSignature;
    .locals 0

    invoke-virtual {p0}, Lcom/reandroid/dex/data/AnnotationItem;->asAnnotated()Lcom/reandroid/dex/program/AnnotatedProgram;

    move-result-object p0

    invoke-static {p0}, Lcom/reandroid/dex/dalvik/DalvikSignature;->of(Lcom/reandroid/dex/program/AnnotatedProgram;)Lcom/reandroid/dex/dalvik/DalvikSignature;

    move-result-object p0

    return-object p0
.end method

.method private renameAnnotationSignatures(Lcom/reandroid/dex/model/DexClassRepository;)I
    .locals 4

    sget-object v0, Lcom/reandroid/dex/sections/SectionType;->ANNOTATION_ITEM:Lcom/reandroid/dex/sections/SectionType;

    invoke-interface {p1, v0}, Lcom/reandroid/dex/model/DexClassRepository;->getItems(Lcom/reandroid/dex/sections/SectionType;)Ljava/util/Iterator;

    move-result-object p1

    new-instance v0, Lcom/reandroid/dex/refactor/RenameTypes$$ExternalSyntheticLambda2;

    invoke-direct {v0}, Lcom/reandroid/dex/refactor/RenameTypes$$ExternalSyntheticLambda2;-><init>()V

    invoke-static {p1, v0}, Lcom/reandroid/utils/collection/ComputeIterator;->of(Ljava/util/Iterator;Ljava/util/function/Function;)Ljava/util/Iterator;

    move-result-object p1

    const/4 v0, 0x0

    :cond_0
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/reandroid/dex/dalvik/DalvikSignature;

    invoke-virtual {v1}, Lcom/reandroid/dex/dalvik/DalvikSignature;->getSignature()Lcom/reandroid/dex/key/DalvikSignatureKey;

    move-result-object v2

    if-eqz v2, :cond_0

    invoke-virtual {p0, v2}, Lcom/reandroid/dex/refactor/RenameTypes;->replaceInKey(Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/Key;

    move-result-object v3

    check-cast v3, Lcom/reandroid/dex/key/DalvikSignatureKey;

    if-eq v2, v3, :cond_0

    invoke-virtual {v1, v3}, Lcom/reandroid/dex/dalvik/DalvikSignature;->setSignature(Lcom/reandroid/dex/key/DalvikSignatureKey;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    return v0
.end method

.method private renameStringIds(Lcom/reandroid/dex/model/DexClassRepository;)V
    .locals 3

    iget-object v0, p0, Lcom/reandroid/dex/refactor/RenameTypes;->stringMap:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_1

    sget-object v1, Lcom/reandroid/dex/sections/SectionType;->STRING_ID:Lcom/reandroid/dex/sections/SectionType;

    invoke-interface {p1, v1}, Lcom/reandroid/dex/model/DexClassRepository;->getClonedItems(Lcom/reandroid/dex/sections/SectionType;)Ljava/util/Iterator;

    move-result-object p1

    :cond_0
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/reandroid/dex/id/StringId;

    invoke-virtual {v1}, Lcom/reandroid/dex/id/StringId;->getString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    if-eqz v2, :cond_0

    invoke-direct {p0, v1, v2}, Lcom/reandroid/dex/refactor/RenameTypes;->setString(Lcom/reandroid/dex/id/StringId;Ljava/lang/String;)V

    goto :goto_0

    :cond_1
    return-void
.end method

.method private setString(Lcom/reandroid/dex/id/StringId;Ljava/lang/String;)V
    .locals 0

    invoke-virtual {p1, p2}, Lcom/reandroid/dex/id/StringId;->setString(Ljava/lang/String;)V

    iget-object p0, p0, Lcom/reandroid/dex/refactor/RenameTypes;->renamedStrings:Ljava/util/Set;

    invoke-interface {p0, p2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method private validateAndAdd(Lcom/reandroid/dex/model/DexClassRepository;Lcom/reandroid/dex/key/KeyPair;)Z
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/model/DexClassRepository;",
            "Lcom/reandroid/dex/key/KeyPair<",
            "Lcom/reandroid/dex/key/TypeKey;",
            "Lcom/reandroid/dex/key/TypeKey;",
            ">;)Z"
        }
    .end annotation

    const/4 v0, 0x0

    if-eqz p2, :cond_2

    invoke-virtual {p2}, Lcom/reandroid/dex/key/KeyPair;->isValid()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-virtual {p2}, Lcom/reandroid/dex/key/KeyPair;->getFirst()Lcom/reandroid/dex/key/Key;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/reandroid/dex/refactor/RenameTypes;->get(Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/KeyPair;

    move-result-object v1

    const/4 v2, 0x1

    if-eqz v1, :cond_0

    invoke-virtual {v1, p2}, Lcom/reandroid/dex/key/KeyPair;->equalsBoth(Lcom/reandroid/dex/key/KeyPair;)Z

    move-result v1

    if-eqz v1, :cond_0

    return v2

    :cond_0
    invoke-virtual {p2}, Lcom/reandroid/dex/key/KeyPair;->getSecond()Lcom/reandroid/dex/key/Key;

    move-result-object v1

    check-cast v1, Lcom/reandroid/dex/key/TypeKey;

    invoke-interface {p1, v1}, Lcom/reandroid/dex/model/DexClassRepository;->containsClass(Lcom/reandroid/dex/key/TypeKey;)Z

    move-result p1

    if-eqz p1, :cond_1

    invoke-virtual {p0, p2}, Lcom/reandroid/dex/refactor/RenameTypes;->lock(Lcom/reandroid/dex/key/KeyPair;)V

    return v0

    :cond_1
    invoke-virtual {p0, p2}, Lcom/reandroid/dex/refactor/RenameTypes;->add(Lcom/reandroid/dex/key/KeyPair;)V

    return v2

    :cond_2
    return v0
.end method

.method private validatePackageName(Ljava/lang/String;)V
    .locals 2

    invoke-static {p1}, Lcom/reandroid/utils/StringsUtil;->isEmpty(Ljava/lang/String;)Z

    move-result p0

    if-nez p0, :cond_2

    const/4 p0, 0x0

    invoke-virtual {p1, p0}, Ljava/lang/String;->charAt(I)C

    move-result p0

    const/16 v0, 0x4c

    if-ne p0, v0, :cond_1

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p0

    add-int/lit8 p0, p0, -0x1

    if-eqz p0, :cond_0

    invoke-virtual {p1, p0}, Ljava/lang/String;->charAt(I)C

    move-result p0

    const/16 v0, 0x2f

    if-eq p0, v0, :cond_0

    new-instance p0, Ljava/lang/IllegalArgumentException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Non root package name should end with \'/\': "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_0
    return-void

    :cond_1
    new-instance p0, Ljava/lang/IllegalArgumentException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Package name should start with \'L\': "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_2
    new-instance p0, Ljava/lang/IllegalArgumentException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Empty package name: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method


# virtual methods
.method public add(Lcom/reandroid/dex/model/DexClassRepository;Lcom/reandroid/dex/key/KeyPair;)V
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/model/DexClassRepository;",
            "Lcom/reandroid/dex/key/KeyPair<",
            "Lcom/reandroid/dex/key/TypeKey;",
            "Lcom/reandroid/dex/key/TypeKey;",
            ">;)V"
        }
    .end annotation

    invoke-direct {p0, p1, p2}, Lcom/reandroid/dex/refactor/RenameTypes;->validateAndAdd(Lcom/reandroid/dex/model/DexClassRepository;Lcom/reandroid/dex/key/KeyPair;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Lcom/reandroid/dex/refactor/RenameTypes;->renameInnerClasses:Z

    if-eqz v0, :cond_0

    invoke-virtual {p2}, Lcom/reandroid/dex/key/KeyPair;->getFirst()Lcom/reandroid/dex/key/Key;

    move-result-object v0

    check-cast v0, Lcom/reandroid/dex/key/TypeKey;

    invoke-virtual {p2}, Lcom/reandroid/dex/key/KeyPair;->getSecond()Lcom/reandroid/dex/key/Key;

    move-result-object p2

    check-cast p2, Lcom/reandroid/dex/key/TypeKey;

    sget-object v1, Lcom/reandroid/dex/sections/SectionType;->TYPE_ID:Lcom/reandroid/dex/sections/SectionType;

    new-instance v2, Lcom/reandroid/dex/refactor/RenameTypes$$ExternalSyntheticLambda1;

    invoke-direct {v2, v0}, Lcom/reandroid/dex/refactor/RenameTypes$$ExternalSyntheticLambda1;-><init>(Lcom/reandroid/dex/key/TypeKey;)V

    invoke-interface {p1, v1, v2}, Lcom/reandroid/dex/model/DexClassRepository;->getItemsIfKey(Lcom/reandroid/dex/sections/SectionType;Ljava/util/function/Predicate;)Ljava/util/Iterator;

    move-result-object v1

    invoke-virtual {p2}, Lcom/reandroid/dex/key/TypeKey;->getTypeName()Ljava/lang/String;

    move-result-object p2

    const/16 v2, 0x3b

    const/16 v3, 0x24

    invoke-virtual {p2, v2, v3}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0}, Lcom/reandroid/dex/key/TypeKey;->getTypeName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/reandroid/dex/id/TypeId;

    invoke-virtual {v2}, Lcom/reandroid/dex/id/TypeId;->getKey()Lcom/reandroid/dex/key/TypeKey;

    move-result-object v2

    invoke-virtual {v2}, Lcom/reandroid/dex/key/TypeKey;->getDeclaring()Lcom/reandroid/dex/key/TypeKey;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v2}, Lcom/reandroid/dex/key/TypeKey;->getTypeName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/reandroid/dex/key/TypeKey;->create(Ljava/lang/String;)Lcom/reandroid/dex/key/TypeKey;

    move-result-object v3

    new-instance v4, Lcom/reandroid/dex/key/KeyPair;

    invoke-direct {v4, v2, v3}, Lcom/reandroid/dex/key/KeyPair;-><init>(Lcom/reandroid/dex/key/Key;Lcom/reandroid/dex/key/Key;)V

    invoke-direct {p0, p1, v4}, Lcom/reandroid/dex/refactor/RenameTypes;->validateAndAdd(Lcom/reandroid/dex/model/DexClassRepository;Lcom/reandroid/dex/key/KeyPair;)Z

    goto :goto_0

    :cond_0
    return-void
.end method

.method public addPackage(Lcom/reandroid/dex/model/DexClassRepository;Lcom/reandroid/dex/key/KeyPair;Z)V
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/model/DexClassRepository;",
            "Lcom/reandroid/dex/key/KeyPair<",
            "Lcom/reandroid/dex/key/PackageKey;",
            "Lcom/reandroid/dex/key/PackageKey;",
            ">;Z)V"
        }
    .end annotation

    if-eqz p2, :cond_3

    invoke-virtual {p2}, Lcom/reandroid/dex/key/KeyPair;->isValid()Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-virtual {p2}, Lcom/reandroid/dex/key/KeyPair;->dualChecking()Lcom/reandroid/dex/key/KeyPair;

    move-result-object p2

    iget-object v0, p0, Lcom/reandroid/dex/refactor/RenameTypes;->packageKeyList:Ljava/util/List;

    invoke-interface {v0, p2}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3

    iget-object v0, p0, Lcom/reandroid/dex/refactor/RenameTypes;->subPackageKeyList:Ljava/util/List;

    invoke-interface {v0, p2}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3

    invoke-virtual {p2}, Lcom/reandroid/dex/key/KeyPair;->getFirst()Lcom/reandroid/dex/key/Key;

    move-result-object v0

    check-cast v0, Lcom/reandroid/dex/key/PackageKey;

    invoke-virtual {p2}, Lcom/reandroid/dex/key/KeyPair;->getSecond()Lcom/reandroid/dex/key/Key;

    move-result-object v1

    check-cast v1, Lcom/reandroid/dex/key/PackageKey;

    sget-object v2, Lcom/reandroid/dex/sections/SectionType;->TYPE_ID:Lcom/reandroid/dex/sections/SectionType;

    new-instance v3, Lcom/reandroid/dex/refactor/RenameTypes$$ExternalSyntheticLambda3;

    invoke-direct {v3, v0, p3}, Lcom/reandroid/dex/refactor/RenameTypes$$ExternalSyntheticLambda3;-><init>(Lcom/reandroid/dex/key/PackageKey;Z)V

    invoke-interface {p1, v2, v3}, Lcom/reandroid/dex/model/DexClassRepository;->getItemsIfKey(Lcom/reandroid/dex/sections/SectionType;Ljava/util/function/Predicate;)Ljava/util/Iterator;

    move-result-object v2

    new-instance v3, Lcom/reandroid/utils/collection/ArrayCollection;

    invoke-direct {v3}, Lcom/reandroid/utils/collection/ArrayCollection;-><init>()V

    :cond_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_1

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/reandroid/dex/id/TypeId;

    invoke-virtual {v4}, Lcom/reandroid/dex/id/TypeId;->getKey()Lcom/reandroid/dex/key/TypeKey;

    move-result-object v4

    invoke-virtual {v4, v0, v1}, Lcom/reandroid/dex/key/TypeKey;->renamePackage(Lcom/reandroid/dex/key/PackageKey;Lcom/reandroid/dex/key/PackageKey;)Lcom/reandroid/dex/key/TypeKey;

    move-result-object v5

    new-instance v6, Lcom/reandroid/dex/key/KeyPair;

    invoke-direct {v6, v4, v5}, Lcom/reandroid/dex/key/KeyPair;-><init>(Lcom/reandroid/dex/key/Key;Lcom/reandroid/dex/key/Key;)V

    invoke-interface {v3, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    invoke-interface {p1, v5}, Lcom/reandroid/dex/model/DexClassRepository;->containsClass(Lcom/reandroid/dex/key/TypeKey;)Z

    move-result v4

    if-eqz v4, :cond_0

    invoke-virtual {p0, v3}, Lcom/reandroid/dex/refactor/RenameTypes;->lockAll(Ljava/lang/Iterable;)V

    invoke-interface {v3}, Ljava/util/List;->clear()V

    :cond_1
    if-eqz p3, :cond_2

    iget-object p1, p0, Lcom/reandroid/dex/refactor/RenameTypes;->subPackageKeyList:Ljava/util/List;

    invoke-interface {p1, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_2
    iget-object p1, p0, Lcom/reandroid/dex/refactor/RenameTypes;->packageKeyList:Ljava/util/List;

    invoke-interface {p1, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :goto_0
    invoke-virtual {p0, v3}, Lcom/reandroid/dex/refactor/RenameTypes;->addAll(Ljava/util/Collection;)V

    :cond_3
    return-void
.end method

.method public addPackage(Lcom/reandroid/dex/model/DexClassRepository;Lcom/reandroid/dex/key/PackageKey;Lcom/reandroid/dex/key/PackageKey;)V
    .locals 1

    new-instance v0, Lcom/reandroid/dex/key/KeyPair;

    invoke-direct {v0, p2, p3}, Lcom/reandroid/dex/key/KeyPair;-><init>(Lcom/reandroid/dex/key/Key;Lcom/reandroid/dex/key/Key;)V

    const/4 p2, 0x1

    invoke-virtual {p0, p1, v0, p2}, Lcom/reandroid/dex/refactor/RenameTypes;->addPackage(Lcom/reandroid/dex/model/DexClassRepository;Lcom/reandroid/dex/key/KeyPair;Z)V

    return-void
.end method

.method public addPackage(Lcom/reandroid/dex/model/DexClassRepository;Lcom/reandroid/dex/key/PackageKey;Lcom/reandroid/dex/key/PackageKey;Z)V
    .locals 1

    new-instance v0, Lcom/reandroid/dex/key/KeyPair;

    invoke-direct {v0, p2, p3}, Lcom/reandroid/dex/key/KeyPair;-><init>(Lcom/reandroid/dex/key/Key;Lcom/reandroid/dex/key/Key;)V

    invoke-virtual {p0, p1, v0, p4}, Lcom/reandroid/dex/refactor/RenameTypes;->addPackage(Lcom/reandroid/dex/model/DexClassRepository;Lcom/reandroid/dex/key/KeyPair;Z)V

    return-void
.end method

.method public addPackage(Lcom/reandroid/dex/model/DexClassRepository;Ljava/lang/String;Ljava/lang/String;Z)V
    .locals 1

    new-instance v0, Lcom/reandroid/dex/key/KeyPair;

    invoke-static {p2}, Lcom/reandroid/dex/key/PackageKey;->of(Ljava/lang/String;)Lcom/reandroid/dex/key/PackageKey;

    move-result-object p2

    invoke-static {p3}, Lcom/reandroid/dex/key/PackageKey;->of(Ljava/lang/String;)Lcom/reandroid/dex/key/PackageKey;

    move-result-object p3

    invoke-direct {v0, p2, p3}, Lcom/reandroid/dex/key/KeyPair;-><init>(Lcom/reandroid/dex/key/Key;Lcom/reandroid/dex/key/Key;)V

    invoke-virtual {p0, p1, v0, p4}, Lcom/reandroid/dex/refactor/RenameTypes;->addPackage(Lcom/reandroid/dex/model/DexClassRepository;Lcom/reandroid/dex/key/KeyPair;Z)V

    return-void
.end method

.method public apply(Lcom/reandroid/dex/model/DexClassRepository;)I
    .locals 2

    invoke-virtual {p0}, Lcom/reandroid/dex/refactor/RenameTypes;->isEmpty()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    return v1

    :cond_0
    iget-object v0, p0, Lcom/reandroid/dex/refactor/RenameTypes;->renamedStrings:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->clear()V

    invoke-direct {p0}, Lcom/reandroid/dex/refactor/RenameTypes;->buildRenameMap()V

    iget-object v0, p0, Lcom/reandroid/dex/refactor/RenameTypes;->stringMap:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1

    return v1

    :cond_1
    invoke-direct {p0, p1}, Lcom/reandroid/dex/refactor/RenameTypes;->renameStringIds(Lcom/reandroid/dex/model/DexClassRepository;)V

    invoke-direct {p0, p1}, Lcom/reandroid/dex/refactor/RenameTypes;->renameAnnotationSignatures(Lcom/reandroid/dex/model/DexClassRepository;)I

    move-result v0

    invoke-interface {p1}, Lcom/reandroid/dex/model/DexClassRepository;->getExternalReferences()Ljava/util/Iterator;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/reandroid/dex/refactor/RenameTypes;->applyReferences(Ljava/util/Iterator;)Z

    iget-object v1, p0, Lcom/reandroid/dex/refactor/RenameTypes;->renamedStrings:Ljava/util/Set;

    invoke-interface {v1}, Ljava/util/Set;->size()I

    move-result v1

    add-int/2addr v0, v1

    if-eqz v0, :cond_2

    invoke-interface {p1}, Lcom/reandroid/dex/model/DexClassRepository;->clearPoolMap()V

    :cond_2
    invoke-direct {p0, p1}, Lcom/reandroid/dex/refactor/RenameTypes;->applyFix(Lcom/reandroid/dex/model/DexClassRepository;)V

    return v0
.end method

.method public apply(Lcom/reandroid/dex/key/KeyPair;)Lcom/reandroid/dex/key/KeyPair;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/key/KeyPair<",
            "**>;)",
            "Lcom/reandroid/dex/key/KeyPair<",
            "**>;"
        }
    .end annotation

    invoke-super {p0, p1}, Lcom/reandroid/dex/refactor/Rename;->apply(Lcom/reandroid/dex/key/KeyPair;)Lcom/reandroid/dex/key/KeyPair;

    move-result-object p0

    return-object p0
.end method

.method public applyReference(Lcom/reandroid/dex/key/KeyReference;)Z
    .locals 2

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return v0

    :cond_0
    invoke-interface {p1}, Lcom/reandroid/dex/key/KeyReference;->getKey()Lcom/reandroid/dex/key/Key;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/reandroid/dex/refactor/RenameTypes;->getReferenceReplace(Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/Key;

    move-result-object p0

    if-eqz p0, :cond_1

    invoke-interface {p1, p0}, Lcom/reandroid/dex/key/KeyReference;->setKey(Lcom/reandroid/dex/key/Key;)V

    const/4 p0, 0x1

    return p0

    :cond_1
    return v0
.end method

.method public applyReferences(Ljava/util/Iterator;)Z
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Iterator<",
            "+",
            "Lcom/reandroid/dex/key/KeyReference;",
            ">;)Z"
        }
    .end annotation

    const/4 v0, 0x0

    :cond_0
    move v1, v0

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/reandroid/dex/key/KeyReference;

    invoke-virtual {p0, v2}, Lcom/reandroid/dex/refactor/RenameTypes;->applyReference(Lcom/reandroid/dex/key/KeyReference;)Z

    move-result v2

    if-nez v2, :cond_1

    if-eqz v1, :cond_0

    :cond_1
    const/4 v1, 0x1

    goto :goto_0

    :cond_2
    return v1
.end method

.method public close()V
    .locals 1

    invoke-super {p0}, Lcom/reandroid/dex/refactor/Rename;->close()V

    iget-object v0, p0, Lcom/reandroid/dex/refactor/RenameTypes;->stringMap:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    iget-object v0, p0, Lcom/reandroid/dex/refactor/RenameTypes;->renamedStrings:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->clear()V

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/reandroid/dex/refactor/RenameTypes;->mChanged:Z

    return-void
.end method

.method public getReferenceReplace(Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/Key;
    .locals 2

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return-object v0

    :cond_0
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/refactor/RenameTypes;->getReplace(Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/TypeKey;

    move-result-object v1

    if-eqz v1, :cond_1

    return-object v1

    :cond_1
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/refactor/RenameTypes;->replaceInKey(Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/Key;

    move-result-object v1

    if-eqz v1, :cond_2

    if-eq v1, p1, :cond_2

    return-object v1

    :cond_2
    iget-object p0, p0, Lcom/reandroid/dex/refactor/RenameTypes;->stringMap:Ljava/util/Map;

    instance-of v1, p1, Lcom/reandroid/dex/key/TypeKey;

    if-eqz v1, :cond_4

    check-cast p1, Lcom/reandroid/dex/key/TypeKey;

    invoke-virtual {p1}, Lcom/reandroid/dex/key/TypeKey;->getSourceName()Ljava/lang/String;

    move-result-object v1

    invoke-interface {p0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    if-eqz v1, :cond_3

    invoke-static {v1}, Lcom/reandroid/dex/key/TypeKey;->parse(Ljava/lang/String;)Lcom/reandroid/dex/key/TypeKey;

    move-result-object p0

    return-object p0

    :cond_3
    invoke-virtual {p1}, Lcom/reandroid/dex/key/TypeKey;->getTypeName()Ljava/lang/String;

    move-result-object p1

    invoke-interface {p0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    if-eqz p0, :cond_5

    invoke-static {p0}, Lcom/reandroid/dex/key/TypeKey;->create(Ljava/lang/String;)Lcom/reandroid/dex/key/TypeKey;

    move-result-object p0

    return-object p0

    :cond_4
    instance-of v1, p1, Lcom/reandroid/dex/key/StringKey;

    if-eqz v1, :cond_5

    check-cast p1, Lcom/reandroid/dex/key/StringKey;

    invoke-virtual {p1}, Lcom/reandroid/dex/key/StringKey;->getString()Ljava/lang/String;

    move-result-object p1

    invoke-interface {p0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    if-eqz p0, :cond_5

    invoke-static {p0}, Lcom/reandroid/dex/key/StringKey;->create(Ljava/lang/String;)Lcom/reandroid/dex/key/StringKey;

    move-result-object p0

    return-object p0

    :cond_5
    return-object v0
.end method

.method public bridge synthetic getReplace(Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/Key;
    .locals 0

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/refactor/RenameTypes;->getReplace(Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/TypeKey;

    move-result-object p0

    return-object p0
.end method

.method public getReplace(Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/TypeKey;
    .locals 1

    instance-of v0, p1, Lcom/reandroid/dex/key/TypeKey;

    if-eqz v0, :cond_1

    invoke-super {p0, p1}, Lcom/reandroid/dex/refactor/Rename;->getReplace(Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/Key;

    move-result-object v0

    check-cast v0, Lcom/reandroid/dex/key/TypeKey;

    if-nez v0, :cond_0

    iget-object p0, p0, Lcom/reandroid/dex/refactor/RenameTypes;->stringMap:Ljava/util/Map;

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-interface {p0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    if-eqz p0, :cond_0

    invoke-static {p0}, Lcom/reandroid/dex/key/TypeKey;->create(Ljava/lang/String;)Lcom/reandroid/dex/key/TypeKey;

    move-result-object p0

    return-object p0

    :cond_0
    return-object v0

    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method public getSmaliDirective()Lcom/reandroid/dex/smali/SmaliDirective;
    .locals 0

    sget-object p0, Lcom/reandroid/dex/smali/SmaliDirective;->CLASS:Lcom/reandroid/dex/smali/SmaliDirective;

    return-object p0
.end method

.method protected onChanged()V
    .locals 1

    invoke-super {p0}, Lcom/reandroid/dex/refactor/Rename;->onChanged()V

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/reandroid/dex/refactor/RenameTypes;->mChanged:Z

    return-void
.end method

.method public replaceKey(Lcom/reandroid/dex/key/Key;Lcom/reandroid/dex/key/Key;Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/Key;
    .locals 2

    invoke-super {p0, p1, p2, p3}, Lcom/reandroid/dex/refactor/Rename;->replaceKey(Lcom/reandroid/dex/key/Key;Lcom/reandroid/dex/key/Key;Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/Key;

    move-result-object p1

    instance-of p2, p1, Lcom/reandroid/dex/key/TypeKey;

    if-nez p2, :cond_0

    return-object p1

    :cond_0
    check-cast p1, Lcom/reandroid/dex/key/TypeKey;

    invoke-virtual {p1}, Lcom/reandroid/dex/key/TypeKey;->getPackage()Lcom/reandroid/dex/key/PackageKey;

    move-result-object p2

    iget-object p3, p0, Lcom/reandroid/dex/refactor/RenameTypes;->packageKeyList:Ljava/util/List;

    invoke-interface {p3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p3

    :cond_1
    invoke-interface {p3}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-interface {p3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/dex/key/KeyPair;

    invoke-virtual {v0}, Lcom/reandroid/dex/key/KeyPair;->getFirst()Lcom/reandroid/dex/key/Key;

    move-result-object v1

    check-cast v1, Lcom/reandroid/dex/key/PackageKey;

    invoke-virtual {p2, v1}, Lcom/reandroid/dex/key/PackageKey;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-virtual {v0}, Lcom/reandroid/dex/key/KeyPair;->getSecond()Lcom/reandroid/dex/key/Key;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/key/PackageKey;

    invoke-virtual {p1, p0}, Lcom/reandroid/dex/key/TypeKey;->setPackage(Lcom/reandroid/dex/key/PackageKey;)Lcom/reandroid/dex/key/TypeKey;

    move-result-object p0

    return-object p0

    :cond_2
    iget-object p0, p0, Lcom/reandroid/dex/refactor/RenameTypes;->subPackageKeyList:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_3
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p3

    if-eqz p3, :cond_4

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lcom/reandroid/dex/key/KeyPair;

    invoke-virtual {p3}, Lcom/reandroid/dex/key/KeyPair;->getFirst()Lcom/reandroid/dex/key/Key;

    move-result-object v0

    check-cast v0, Lcom/reandroid/dex/key/PackageKey;

    invoke-virtual {v0, p2}, Lcom/reandroid/dex/key/PackageKey;->contains(Lcom/reandroid/dex/key/PackageKey;)Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-virtual {p3}, Lcom/reandroid/dex/key/KeyPair;->getSecond()Lcom/reandroid/dex/key/Key;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/key/PackageKey;

    invoke-virtual {p1, v0, p0}, Lcom/reandroid/dex/key/TypeKey;->renamePackage(Lcom/reandroid/dex/key/PackageKey;Lcom/reandroid/dex/key/PackageKey;)Lcom/reandroid/dex/key/TypeKey;

    move-result-object p0

    return-object p0

    :cond_4
    return-object p1
.end method

.method public scanReferences(Ljava/util/Iterator;)Z
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Iterator<",
            "+",
            "Lcom/reandroid/dex/key/KeyReference;",
            ">;)Z"
        }
    .end annotation

    const/4 v0, 0x0

    :cond_0
    move v1, v0

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/reandroid/dex/key/KeyReference;

    invoke-virtual {p0, v2}, Lcom/reandroid/dex/refactor/RenameTypes;->applyReference(Lcom/reandroid/dex/key/KeyReference;)Z

    move-result v2

    if-nez v2, :cond_1

    if-eqz v1, :cond_0

    :cond_1
    const/4 v1, 0x1

    goto :goto_0

    :cond_2
    return v1
.end method

.method public setArrayDepth(I)V
    .locals 0

    if-gez p1, :cond_0

    sget p1, Lcom/reandroid/dex/refactor/RenameTypes;->DEFAULT_ARRAY_DEPTH:I

    :cond_0
    iput p1, p0, Lcom/reandroid/dex/refactor/RenameTypes;->arrayDepth:I

    return-void
.end method

.method public setFixAccessibility(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/reandroid/dex/refactor/RenameTypes;->fixAccessibility:Z

    return-void
.end method

.method public setFixInnerSimpleName(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/reandroid/dex/refactor/RenameTypes;->fixInnerSimpleName:Z

    return-void
.end method

.method public setFixSourceFileName(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/reandroid/dex/refactor/RenameTypes;->fixSourceFileName:Z

    return-void
.end method

.method public setRenameInnerClasses(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/reandroid/dex/refactor/RenameTypes;->renameInnerClasses:Z

    return-void
.end method

.method public setRenameSourceClassName(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/reandroid/dex/refactor/RenameTypes;->renameSourceClassName:Z

    return-void
.end method

.method public setSkipSourceRenameRootPackageClass(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/reandroid/dex/refactor/RenameTypes;->skipSourceRenameRootPackageClass:Z

    return-void
.end method

.method public toList()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/reandroid/dex/key/KeyPair<",
            "Lcom/reandroid/dex/key/TypeKey;",
            "Lcom/reandroid/dex/key/TypeKey;",
            ">;>;"
        }
    .end annotation

    invoke-static {}, Lcom/reandroid/utils/CompareUtil;->getInverseComparator()Ljava/util/Comparator;

    move-result-object v0

    invoke-super {p0, v0}, Lcom/reandroid/dex/refactor/Rename;->toList(Ljava/util/Comparator;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method
