.class public Lcom/reandroid/dex/refactor/RenameTypes;
.super Lcom/reandroid/dex/refactor/Rename;
.source "RenameTypes.java"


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

    .line 461
    invoke-static {v0}, Lcom/reandroid/utils/ObjectsUtil;->of(I)I

    move-result v0

    sput v0, Lcom/reandroid/dex/refactor/RenameTypes;->DEFAULT_ARRAY_DEPTH:I

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    .line 60
    invoke-direct {p0}, Lcom/reandroid/dex/refactor/Rename;-><init>()V

    .line 61
    new-instance v0, Lcom/reandroid/utils/collection/ArrayCollection;

    invoke-direct {v0}, Lcom/reandroid/utils/collection/ArrayCollection;-><init>()V

    iput-object v0, p0, Lcom/reandroid/dex/refactor/RenameTypes;->packageKeyList:Ljava/util/List;

    .line 62
    new-instance v0, Lcom/reandroid/utils/collection/ArrayCollection;

    invoke-direct {v0}, Lcom/reandroid/utils/collection/ArrayCollection;-><init>()V

    iput-object v0, p0, Lcom/reandroid/dex/refactor/RenameTypes;->subPackageKeyList:Ljava/util/List;

    .line 64
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lcom/reandroid/dex/refactor/RenameTypes;->renamedStrings:Ljava/util/Set;

    .line 65
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/reandroid/dex/refactor/RenameTypes;->stringMap:Ljava/util/Map;

    .line 66
    sget v0, Lcom/reandroid/dex/refactor/RenameTypes;->DEFAULT_ARRAY_DEPTH:I

    iput v0, p0, Lcom/reandroid/dex/refactor/RenameTypes;->arrayDepth:I

    const/4 v0, 0x1

    .line 67
    iput-boolean v0, p0, Lcom/reandroid/dex/refactor/RenameTypes;->renameSourceClassName:Z

    .line 68
    iput-boolean v0, p0, Lcom/reandroid/dex/refactor/RenameTypes;->skipSourceRenameRootPackageClass:Z

    .line 69
    iput-boolean v0, p0, Lcom/reandroid/dex/refactor/RenameTypes;->fixAccessibility:Z

    .line 70
    iput-boolean v0, p0, Lcom/reandroid/dex/refactor/RenameTypes;->fixInnerSimpleName:Z

    const/4 v1, 0x0

    .line 71
    iput-boolean v1, p0, Lcom/reandroid/dex/refactor/RenameTypes;->fixSourceFileName:Z

    .line 72
    iput-boolean v1, p0, Lcom/reandroid/dex/refactor/RenameTypes;->renameInnerClasses:Z

    .line 74
    iput-boolean v0, p0, Lcom/reandroid/dex/refactor/RenameTypes;->mChanged:Z

    return-void
.end method

.method private applyFix(Lcom/reandroid/dex/model/DexClassRepository;)V
    .locals 6

    .line 312
    iget-object v0, p0, Lcom/reandroid/dex/refactor/RenameTypes;->renamedStrings:Ljava/util/Set;

    .line 313
    invoke-interface {v0}, Ljava/util/Set;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_4

    .line 317
    iget-boolean v1, p0, Lcom/reandroid/dex/refactor/RenameTypes;->fixAccessibility:Z

    .line 318
    iget-boolean v2, p0, Lcom/reandroid/dex/refactor/RenameTypes;->fixInnerSimpleName:Z

    .line 319
    iget-boolean v3, p0, Lcom/reandroid/dex/refactor/RenameTypes;->fixSourceFileName:Z

    if-nez v1, :cond_0

    if-nez v2, :cond_0

    if-eqz v3, :cond_4

    .line 325
    :cond_0
    new-instance v4, Lcom/reandroid/dex/refactor/RenameTypes$$ExternalSyntheticLambda0;

    invoke-direct {v4, v0}, Lcom/reandroid/dex/refactor/RenameTypes$$ExternalSyntheticLambda0;-><init>(Ljava/util/Set;)V

    invoke-interface {p1, v4}, Lcom/reandroid/dex/model/DexClassRepository;->getDexClasses(Ljava/util/function/Predicate;)Ljava/util/Iterator;

    move-result-object p1

    .line 328
    :cond_1
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_4

    .line 329
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/dex/model/DexClass;

    if-eqz v1, :cond_2

    .line 331
    invoke-virtual {v0}, Lcom/reandroid/dex/model/DexClass;->fixAccessibility()Ljava/util/Set;

    :cond_2
    if-eqz v2, :cond_3

    .line 334
    invoke-virtual {v0}, Lcom/reandroid/dex/model/DexClass;->fixDalvikInnerClassName()V

    :cond_3
    if-eqz v3, :cond_1

    .line 337
    invoke-virtual {v0}, Lcom/reandroid/dex/model/DexClass;->getKey()Lcom/reandroid/dex/key/TypeKey;

    move-result-object v4

    .line 338
    invoke-direct {p0, v4}, Lcom/reandroid/dex/refactor/RenameTypes;->isSimpleNameChanged(Lcom/reandroid/dex/key/TypeKey;)Z

    move-result v5

    if-eqz v5, :cond_1

    .line 339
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

    .line 383
    iget-boolean v0, p0, Lcom/reandroid/dex/refactor/RenameTypes;->mChanged:Z

    if-eqz v0, :cond_3

    const/4 v0, 0x0

    .line 386
    iput-boolean v0, p0, Lcom/reandroid/dex/refactor/RenameTypes;->mChanged:Z

    .line 387
    invoke-virtual {p0}, Lcom/reandroid/dex/refactor/RenameTypes;->toList()Ljava/util/List;

    move-result-object v1

    .line 388
    iget-boolean v2, p0, Lcom/reandroid/dex/refactor/RenameTypes;->renameSourceClassName:Z

    .line 389
    iget-boolean v3, p0, Lcom/reandroid/dex/refactor/RenameTypes;->skipSourceRenameRootPackageClass:Z

    .line 391
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v4

    .line 393
    iget-object v5, p0, Lcom/reandroid/dex/refactor/RenameTypes;->stringMap:Ljava/util/Map;

    .line 395
    iget p0, p0, Lcom/reandroid/dex/refactor/RenameTypes;->arrayDepth:I

    const/4 v6, 0x1

    add-int/2addr p0, v6

    :goto_0
    if-ge v0, v4, :cond_3

    .line 399
    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/reandroid/dex/key/KeyPair;

    .line 400
    invoke-virtual {v7}, Lcom/reandroid/dex/key/KeyPair;->getFirst()Lcom/reandroid/dex/key/Key;

    move-result-object v8

    check-cast v8, Lcom/reandroid/dex/key/TypeKey;

    .line 401
    invoke-virtual {v7}, Lcom/reandroid/dex/key/KeyPair;->getSecond()Lcom/reandroid/dex/key/Key;

    move-result-object v7

    check-cast v7, Lcom/reandroid/dex/key/TypeKey;

    .line 403
    invoke-virtual {v8}, Lcom/reandroid/dex/key/TypeKey;->getTypeName()Ljava/lang/String;

    move-result-object v9

    .line 404
    invoke-virtual {v7}, Lcom/reandroid/dex/key/TypeKey;->getTypeName()Ljava/lang/String;

    move-result-object v10

    .line 405
    invoke-interface {v5, v9, v10}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move v9, v6

    :goto_1
    if-ge v9, p0, :cond_0

    .line 408
    invoke-virtual {v8, v9}, Lcom/reandroid/dex/key/TypeKey;->getArrayType(I)Ljava/lang/String;

    move-result-object v10

    .line 409
    invoke-virtual {v7, v9}, Lcom/reandroid/dex/key/TypeKey;->getArrayType(I)Ljava/lang/String;

    move-result-object v11

    .line 410
    invoke-interface {v5, v10, v11}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v9, v9, 0x1

    goto :goto_1

    :cond_0
    if-eqz v2, :cond_2

    .line 413
    invoke-virtual {v8}, Lcom/reandroid/dex/key/TypeKey;->getTypeName()Ljava/lang/String;

    move-result-object v9

    if-eqz v3, :cond_1

    const/16 v10, 0x2f

    .line 414
    invoke-virtual {v9, v10}, Ljava/lang/String;->indexOf(I)I

    move-result v9

    if-lez v9, :cond_2

    .line 415
    :cond_1
    invoke-virtual {v8}, Lcom/reandroid/dex/key/TypeKey;->getSourceName()Ljava/lang/String;

    move-result-object v8

    .line 416
    invoke-virtual {v7}, Lcom/reandroid/dex/key/TypeKey;->getSourceName()Ljava/lang/String;

    move-result-object v7

    .line 417
    invoke-interface {v5, v8, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_2
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_3
    return-void
.end method

.method private isSimpleNameChanged(Lcom/reandroid/dex/key/TypeKey;)Z
    .locals 0

    .line 345
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/refactor/RenameTypes;->getFlipped(Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/KeyPair;

    move-result-object p0

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return p0

    .line 349
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/dex/key/KeyPair;->getFirst()Lcom/reandroid/dex/key/Key;

    move-result-object p1

    check-cast p1, Lcom/reandroid/dex/key/TypeKey;

    invoke-virtual {p1}, Lcom/reandroid/dex/key/TypeKey;->getSimpleName()Ljava/lang/String;

    move-result-object p1

    .line 350
    invoke-virtual {p0}, Lcom/reandroid/dex/key/KeyPair;->getSecond()Lcom/reandroid/dex/key/Key;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/key/TypeKey;

    invoke-virtual {p0}, Lcom/reandroid/dex/key/TypeKey;->getSimpleName()Ljava/lang/String;

    move-result-object p0

    .line 349
    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    xor-int/lit8 p0, p0, 0x1

    return p0
.end method

.method static synthetic lambda$add$1(Lcom/reandroid/dex/key/TypeKey;Lcom/reandroid/dex/key/Key;)Z
    .locals 0

    .line 140
    invoke-interface {p1}, Lcom/reandroid/dex/key/Key;->getDeclaring()Lcom/reandroid/dex/key/TypeKey;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/key/TypeKey;->isOuterOf(Lcom/reandroid/dex/key/TypeKey;)Z

    move-result p0

    return p0
.end method

.method static synthetic lambda$addPackage$0(Lcom/reandroid/dex/key/PackageKey;ZLcom/reandroid/dex/key/Key;)Z
    .locals 0

    .line 97
    check-cast p2, Lcom/reandroid/dex/key/TypeKey;

    invoke-virtual {p2, p0, p1}, Lcom/reandroid/dex/key/TypeKey;->isPackage(Lcom/reandroid/dex/key/PackageKey;Z)Z

    move-result p0

    return p0
.end method

.method static synthetic lambda$applyFix$3(Ljava/util/Set;Lcom/reandroid/dex/key/TypeKey;)Z
    .locals 0

    .line 326
    invoke-virtual {p1}, Lcom/reandroid/dex/key/TypeKey;->getTypeName()Ljava/lang/String;

    move-result-object p1

    invoke-interface {p0, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method static synthetic lambda$renameAnnotationSignatures$2(Lcom/reandroid/dex/data/AnnotationItem;)Lcom/reandroid/dex/dalvik/DalvikSignature;
    .locals 0

    .line 237
    invoke-virtual {p0}, Lcom/reandroid/dex/data/AnnotationItem;->asAnnotated()Lcom/reandroid/dex/program/AnnotatedProgram;

    move-result-object p0

    invoke-static {p0}, Lcom/reandroid/dex/dalvik/DalvikSignature;->of(Lcom/reandroid/dex/program/AnnotatedProgram;)Lcom/reandroid/dex/dalvik/DalvikSignature;

    move-result-object p0

    return-object p0
.end method

.method private renameAnnotationSignatures(Lcom/reandroid/dex/model/DexClassRepository;)I
    .locals 4

    .line 235
    sget-object v0, Lcom/reandroid/dex/sections/SectionType;->ANNOTATION_ITEM:Lcom/reandroid/dex/sections/SectionType;

    .line 236
    invoke-interface {p1, v0}, Lcom/reandroid/dex/model/DexClassRepository;->getItems(Lcom/reandroid/dex/sections/SectionType;)Ljava/util/Iterator;

    move-result-object p1

    new-instance v0, Lcom/reandroid/dex/refactor/RenameTypes$$ExternalSyntheticLambda2;

    invoke-direct {v0}, Lcom/reandroid/dex/refactor/RenameTypes$$ExternalSyntheticLambda2;-><init>()V

    .line 235
    invoke-static {p1, v0}, Lcom/reandroid/utils/collection/ComputeIterator;->of(Ljava/util/Iterator;Ljava/util/function/Function;)Ljava/util/Iterator;

    move-result-object p1

    const/4 v0, 0x0

    .line 238
    :cond_0
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 239
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/reandroid/dex/dalvik/DalvikSignature;

    .line 240
    invoke-virtual {v1}, Lcom/reandroid/dex/dalvik/DalvikSignature;->getSignature()Lcom/reandroid/dex/key/DalvikSignatureKey;

    move-result-object v2

    if-eqz v2, :cond_0

    .line 245
    invoke-virtual {p0, v2}, Lcom/reandroid/dex/refactor/RenameTypes;->replaceInKey(Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/Key;

    move-result-object v3

    check-cast v3, Lcom/reandroid/dex/key/DalvikSignatureKey;

    if-eq v2, v3, :cond_0

    .line 247
    invoke-virtual {v1, v3}, Lcom/reandroid/dex/dalvik/DalvikSignature;->setSignature(Lcom/reandroid/dex/key/DalvikSignatureKey;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    return v0
.end method

.method private renameStringIds(Lcom/reandroid/dex/model/DexClassRepository;)V
    .locals 3

    .line 220
    iget-object v0, p0, Lcom/reandroid/dex/refactor/RenameTypes;->stringMap:Ljava/util/Map;

    .line 221
    invoke-interface {v0}, Ljava/util/Map;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_1

    .line 224
    sget-object v1, Lcom/reandroid/dex/sections/SectionType;->STRING_ID:Lcom/reandroid/dex/sections/SectionType;

    invoke-interface {p1, v1}, Lcom/reandroid/dex/model/DexClassRepository;->getClonedItems(Lcom/reandroid/dex/sections/SectionType;)Ljava/util/Iterator;

    move-result-object p1

    .line 225
    :cond_0
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 226
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/reandroid/dex/id/StringId;

    .line 227
    invoke-virtual {v1}, Lcom/reandroid/dex/id/StringId;->getString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    if-eqz v2, :cond_0

    .line 229
    invoke-direct {p0, v1, v2}, Lcom/reandroid/dex/refactor/RenameTypes;->setString(Lcom/reandroid/dex/id/StringId;Ljava/lang/String;)V

    goto :goto_0

    :cond_1
    return-void
.end method

.method private setString(Lcom/reandroid/dex/id/StringId;Ljava/lang/String;)V
    .locals 0

    .line 353
    invoke-virtual {p1, p2}, Lcom/reandroid/dex/id/StringId;->setString(Ljava/lang/String;)V

    .line 354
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

    .line 154
    invoke-virtual {p2}, Lcom/reandroid/dex/key/KeyPair;->isValid()Z

    move-result v1

    if-eqz v1, :cond_2

    .line 157
    invoke-virtual {p2}, Lcom/reandroid/dex/key/KeyPair;->getFirst()Lcom/reandroid/dex/key/Key;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/reandroid/dex/refactor/RenameTypes;->get(Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/KeyPair;

    move-result-object v1

    const/4 v2, 0x1

    if-eqz v1, :cond_0

    .line 158
    invoke-virtual {v1, p2}, Lcom/reandroid/dex/key/KeyPair;->equalsBoth(Lcom/reandroid/dex/key/KeyPair;)Z

    move-result v1

    if-eqz v1, :cond_0

    return v2

    .line 161
    :cond_0
    invoke-virtual {p2}, Lcom/reandroid/dex/key/KeyPair;->getSecond()Lcom/reandroid/dex/key/Key;

    move-result-object v1

    check-cast v1, Lcom/reandroid/dex/key/TypeKey;

    invoke-interface {p1, v1}, Lcom/reandroid/dex/model/DexClassRepository;->containsClass(Lcom/reandroid/dex/key/TypeKey;)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 162
    invoke-virtual {p0, p2}, Lcom/reandroid/dex/refactor/RenameTypes;->lock(Lcom/reandroid/dex/key/KeyPair;)V

    return v0

    .line 165
    :cond_1
    invoke-virtual {p0, p2}, Lcom/reandroid/dex/refactor/RenameTypes;->add(Lcom/reandroid/dex/key/KeyPair;)V

    return v2

    :cond_2
    return v0
.end method

.method private validatePackageName(Ljava/lang/String;)V
    .locals 2

    .line 120
    invoke-static {p1}, Lcom/reandroid/utils/StringsUtil;->isEmpty(Ljava/lang/String;)Z

    move-result p0

    if-nez p0, :cond_2

    const/4 p0, 0x0

    .line 123
    invoke-virtual {p1, p0}, Ljava/lang/String;->charAt(I)C

    move-result p0

    const/16 v0, 0x4c

    if-ne p0, v0, :cond_1

    .line 127
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p0

    add-int/lit8 p0, p0, -0x1

    if-eqz p0, :cond_0

    .line 128
    invoke-virtual {p1, p0}, Ljava/lang/String;->charAt(I)C

    move-result p0

    const/16 v0, 0x2f

    if-eq p0, v0, :cond_0

    .line 129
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

    .line 124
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

    .line 121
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

    .line 135
    invoke-direct {p0, p1, p2}, Lcom/reandroid/dex/refactor/RenameTypes;->validateAndAdd(Lcom/reandroid/dex/model/DexClassRepository;Lcom/reandroid/dex/key/KeyPair;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 136
    iget-boolean v0, p0, Lcom/reandroid/dex/refactor/RenameTypes;->renameInnerClasses:Z

    if-eqz v0, :cond_0

    .line 137
    invoke-virtual {p2}, Lcom/reandroid/dex/key/KeyPair;->getFirst()Lcom/reandroid/dex/key/Key;

    move-result-object v0

    check-cast v0, Lcom/reandroid/dex/key/TypeKey;

    .line 138
    invoke-virtual {p2}, Lcom/reandroid/dex/key/KeyPair;->getSecond()Lcom/reandroid/dex/key/Key;

    move-result-object p2

    check-cast p2, Lcom/reandroid/dex/key/TypeKey;

    .line 139
    sget-object v1, Lcom/reandroid/dex/sections/SectionType;->TYPE_ID:Lcom/reandroid/dex/sections/SectionType;

    new-instance v2, Lcom/reandroid/dex/refactor/RenameTypes$$ExternalSyntheticLambda1;

    invoke-direct {v2, v0}, Lcom/reandroid/dex/refactor/RenameTypes$$ExternalSyntheticLambda1;-><init>(Lcom/reandroid/dex/key/TypeKey;)V

    invoke-interface {p1, v1, v2}, Lcom/reandroid/dex/model/DexClassRepository;->getItemsIfKey(Lcom/reandroid/dex/sections/SectionType;Ljava/util/function/Predicate;)Ljava/util/Iterator;

    move-result-object v1

    .line 141
    invoke-virtual {p2}, Lcom/reandroid/dex/key/TypeKey;->getTypeName()Ljava/lang/String;

    move-result-object p2

    const/16 v2, 0x3b

    const/16 v3, 0x24

    invoke-virtual {p2, v2, v3}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object p2

    .line 142
    invoke-virtual {v0}, Lcom/reandroid/dex/key/TypeKey;->getTypeName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    .line 143
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 144
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/reandroid/dex/id/TypeId;

    .line 145
    invoke-virtual {v2}, Lcom/reandroid/dex/id/TypeId;->getKey()Lcom/reandroid/dex/key/TypeKey;

    move-result-object v2

    invoke-virtual {v2}, Lcom/reandroid/dex/key/TypeKey;->getDeclaring()Lcom/reandroid/dex/key/TypeKey;

    move-result-object v2

    .line 146
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    .line 147
    invoke-virtual {v2}, Lcom/reandroid/dex/key/TypeKey;->getTypeName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 146
    invoke-static {v3}, Lcom/reandroid/dex/key/TypeKey;->create(Ljava/lang/String;)Lcom/reandroid/dex/key/TypeKey;

    move-result-object v3

    .line 148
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

    .line 87
    invoke-virtual {p2}, Lcom/reandroid/dex/key/KeyPair;->isValid()Z

    move-result v0

    if-eqz v0, :cond_3

    .line 90
    invoke-virtual {p2}, Lcom/reandroid/dex/key/KeyPair;->dualChecking()Lcom/reandroid/dex/key/KeyPair;

    move-result-object p2

    .line 91
    iget-object v0, p0, Lcom/reandroid/dex/refactor/RenameTypes;->packageKeyList:Ljava/util/List;

    invoke-interface {v0, p2}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3

    iget-object v0, p0, Lcom/reandroid/dex/refactor/RenameTypes;->subPackageKeyList:Ljava/util/List;

    invoke-interface {v0, p2}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3

    .line 94
    invoke-virtual {p2}, Lcom/reandroid/dex/key/KeyPair;->getFirst()Lcom/reandroid/dex/key/Key;

    move-result-object v0

    check-cast v0, Lcom/reandroid/dex/key/PackageKey;

    .line 95
    invoke-virtual {p2}, Lcom/reandroid/dex/key/KeyPair;->getSecond()Lcom/reandroid/dex/key/Key;

    move-result-object v1

    check-cast v1, Lcom/reandroid/dex/key/PackageKey;

    .line 96
    sget-object v2, Lcom/reandroid/dex/sections/SectionType;->TYPE_ID:Lcom/reandroid/dex/sections/SectionType;

    new-instance v3, Lcom/reandroid/dex/refactor/RenameTypes$$ExternalSyntheticLambda3;

    invoke-direct {v3, v0, p3}, Lcom/reandroid/dex/refactor/RenameTypes$$ExternalSyntheticLambda3;-><init>(Lcom/reandroid/dex/key/PackageKey;Z)V

    invoke-interface {p1, v2, v3}, Lcom/reandroid/dex/model/DexClassRepository;->getItemsIfKey(Lcom/reandroid/dex/sections/SectionType;Ljava/util/function/Predicate;)Ljava/util/Iterator;

    move-result-object v2

    .line 99
    new-instance v3, Lcom/reandroid/utils/collection/ArrayCollection;

    invoke-direct {v3}, Lcom/reandroid/utils/collection/ArrayCollection;-><init>()V

    .line 101
    :cond_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_1

    .line 102
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/reandroid/dex/id/TypeId;

    invoke-virtual {v4}, Lcom/reandroid/dex/id/TypeId;->getKey()Lcom/reandroid/dex/key/TypeKey;

    move-result-object v4

    .line 103
    invoke-virtual {v4, v0, v1}, Lcom/reandroid/dex/key/TypeKey;->renamePackage(Lcom/reandroid/dex/key/PackageKey;Lcom/reandroid/dex/key/PackageKey;)Lcom/reandroid/dex/key/TypeKey;

    move-result-object v5

    .line 104
    new-instance v6, Lcom/reandroid/dex/key/KeyPair;

    invoke-direct {v6, v4, v5}, Lcom/reandroid/dex/key/KeyPair;-><init>(Lcom/reandroid/dex/key/Key;Lcom/reandroid/dex/key/Key;)V

    .line 105
    invoke-interface {v3, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 106
    invoke-interface {p1, v5}, Lcom/reandroid/dex/model/DexClassRepository;->containsClass(Lcom/reandroid/dex/key/TypeKey;)Z

    move-result v4

    if-eqz v4, :cond_0

    .line 107
    invoke-virtual {p0, v3}, Lcom/reandroid/dex/refactor/RenameTypes;->lockAll(Ljava/lang/Iterable;)V

    .line 108
    invoke-interface {v3}, Ljava/util/List;->clear()V

    :cond_1
    if-eqz p3, :cond_2

    .line 113
    iget-object p1, p0, Lcom/reandroid/dex/refactor/RenameTypes;->subPackageKeyList:Ljava/util/List;

    invoke-interface {p1, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 115
    :cond_2
    iget-object p1, p0, Lcom/reandroid/dex/refactor/RenameTypes;->packageKeyList:Ljava/util/List;

    invoke-interface {p1, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 117
    :goto_0
    invoke-virtual {p0, v3}, Lcom/reandroid/dex/refactor/RenameTypes;->addAll(Ljava/util/Collection;)V

    :cond_3
    return-void
.end method

.method public addPackage(Lcom/reandroid/dex/model/DexClassRepository;Lcom/reandroid/dex/key/PackageKey;Lcom/reandroid/dex/key/PackageKey;)V
    .locals 1

    .line 81
    new-instance v0, Lcom/reandroid/dex/key/KeyPair;

    invoke-direct {v0, p2, p3}, Lcom/reandroid/dex/key/KeyPair;-><init>(Lcom/reandroid/dex/key/Key;Lcom/reandroid/dex/key/Key;)V

    const/4 p2, 0x1

    invoke-virtual {p0, p1, v0, p2}, Lcom/reandroid/dex/refactor/RenameTypes;->addPackage(Lcom/reandroid/dex/model/DexClassRepository;Lcom/reandroid/dex/key/KeyPair;Z)V

    return-void
.end method

.method public addPackage(Lcom/reandroid/dex/model/DexClassRepository;Lcom/reandroid/dex/key/PackageKey;Lcom/reandroid/dex/key/PackageKey;Z)V
    .locals 1

    .line 84
    new-instance v0, Lcom/reandroid/dex/key/KeyPair;

    invoke-direct {v0, p2, p3}, Lcom/reandroid/dex/key/KeyPair;-><init>(Lcom/reandroid/dex/key/Key;Lcom/reandroid/dex/key/Key;)V

    invoke-virtual {p0, p1, v0, p4}, Lcom/reandroid/dex/refactor/RenameTypes;->addPackage(Lcom/reandroid/dex/model/DexClassRepository;Lcom/reandroid/dex/key/KeyPair;Z)V

    return-void
.end method

.method public addPackage(Lcom/reandroid/dex/model/DexClassRepository;Ljava/lang/String;Ljava/lang/String;Z)V
    .locals 1

    .line 78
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

    .line 173
    invoke-virtual {p0}, Lcom/reandroid/dex/refactor/RenameTypes;->isEmpty()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    return v1

    .line 176
    :cond_0
    iget-object v0, p0, Lcom/reandroid/dex/refactor/RenameTypes;->renamedStrings:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->clear()V

    .line 177
    invoke-direct {p0}, Lcom/reandroid/dex/refactor/RenameTypes;->buildRenameMap()V

    .line 178
    iget-object v0, p0, Lcom/reandroid/dex/refactor/RenameTypes;->stringMap:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1

    return v1

    .line 181
    :cond_1
    invoke-direct {p0, p1}, Lcom/reandroid/dex/refactor/RenameTypes;->renameStringIds(Lcom/reandroid/dex/model/DexClassRepository;)V

    .line 182
    invoke-direct {p0, p1}, Lcom/reandroid/dex/refactor/RenameTypes;->renameAnnotationSignatures(Lcom/reandroid/dex/model/DexClassRepository;)I

    move-result v0

    .line 183
    invoke-interface {p1}, Lcom/reandroid/dex/model/DexClassRepository;->getExternalReferences()Ljava/util/Iterator;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/reandroid/dex/refactor/RenameTypes;->applyReferences(Ljava/util/Iterator;)Z

    .line 184
    iget-object v1, p0, Lcom/reandroid/dex/refactor/RenameTypes;->renamedStrings:Ljava/util/Set;

    invoke-interface {v1}, Ljava/util/Set;->size()I

    move-result v1

    add-int/2addr v0, v1

    if-eqz v0, :cond_2

    .line 186
    invoke-interface {p1}, Lcom/reandroid/dex/model/DexClassRepository;->clearPoolMap()V

    .line 188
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

    .line 194
    invoke-super {p0, p1}, Lcom/reandroid/dex/refactor/Rename;->apply(Lcom/reandroid/dex/key/KeyPair;)Lcom/reandroid/dex/key/KeyPair;

    move-result-object p0

    return-object p0
.end method

.method public applyReference(Lcom/reandroid/dex/key/KeyReference;)Z
    .locals 2

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return v0

    .line 272
    :cond_0
    invoke-interface {p1}, Lcom/reandroid/dex/key/KeyReference;->getKey()Lcom/reandroid/dex/key/Key;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/reandroid/dex/refactor/RenameTypes;->getReferenceReplace(Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/Key;

    move-result-object p0

    if-eqz p0, :cond_1

    .line 274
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

    .line 263
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    .line 264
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

    .line 440
    invoke-super {p0}, Lcom/reandroid/dex/refactor/Rename;->close()V

    .line 441
    iget-object v0, p0, Lcom/reandroid/dex/refactor/RenameTypes;->stringMap:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 442
    iget-object v0, p0, Lcom/reandroid/dex/refactor/RenameTypes;->renamedStrings:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->clear()V

    const/4 v0, 0x1

    .line 443
    iput-boolean v0, p0, Lcom/reandroid/dex/refactor/RenameTypes;->mChanged:Z

    return-void
.end method

.method public getReferenceReplace(Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/Key;
    .locals 2

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return-object v0

    .line 283
    :cond_0
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/refactor/RenameTypes;->getReplace(Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/TypeKey;

    move-result-object v1

    if-eqz v1, :cond_1

    return-object v1

    .line 287
    :cond_1
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/refactor/RenameTypes;->replaceInKey(Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/Key;

    move-result-object v1

    if-eqz v1, :cond_2

    if-eq v1, p1, :cond_2

    return-object v1

    .line 291
    :cond_2
    iget-object p0, p0, Lcom/reandroid/dex/refactor/RenameTypes;->stringMap:Ljava/util/Map;

    .line 292
    instance-of v1, p1, Lcom/reandroid/dex/key/TypeKey;

    if-eqz v1, :cond_4

    .line 293
    check-cast p1, Lcom/reandroid/dex/key/TypeKey;

    .line 294
    invoke-virtual {p1}, Lcom/reandroid/dex/key/TypeKey;->getSourceName()Ljava/lang/String;

    move-result-object v1

    invoke-interface {p0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    if-eqz v1, :cond_3

    .line 296
    invoke-static {v1}, Lcom/reandroid/dex/key/TypeKey;->parse(Ljava/lang/String;)Lcom/reandroid/dex/key/TypeKey;

    move-result-object p0

    return-object p0

    .line 298
    :cond_3
    invoke-virtual {p1}, Lcom/reandroid/dex/key/TypeKey;->getTypeName()Ljava/lang/String;

    move-result-object p1

    invoke-interface {p0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    if-eqz p0, :cond_5

    .line 300
    invoke-static {p0}, Lcom/reandroid/dex/key/TypeKey;->create(Ljava/lang/String;)Lcom/reandroid/dex/key/TypeKey;

    move-result-object p0

    return-object p0

    .line 302
    :cond_4
    instance-of v1, p1, Lcom/reandroid/dex/key/StringKey;

    if-eqz v1, :cond_5

    .line 303
    check-cast p1, Lcom/reandroid/dex/key/StringKey;

    .line 304
    invoke-virtual {p1}, Lcom/reandroid/dex/key/StringKey;->getString()Ljava/lang/String;

    move-result-object p1

    invoke-interface {p0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    if-eqz p0, :cond_5

    .line 306
    invoke-static {p0}, Lcom/reandroid/dex/key/StringKey;->create(Ljava/lang/String;)Lcom/reandroid/dex/key/StringKey;

    move-result-object p0

    return-object p0

    :cond_5
    return-object v0
.end method

.method public bridge synthetic getReplace(Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/Key;
    .locals 0

    .line 41
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/refactor/RenameTypes;->getReplace(Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/TypeKey;

    move-result-object p0

    return-object p0
.end method

.method public getReplace(Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/TypeKey;
    .locals 1

    .line 426
    instance-of v0, p1, Lcom/reandroid/dex/key/TypeKey;

    if-eqz v0, :cond_1

    .line 427
    invoke-super {p0, p1}, Lcom/reandroid/dex/refactor/Rename;->getReplace(Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/Key;

    move-result-object v0

    check-cast v0, Lcom/reandroid/dex/key/TypeKey;

    if-nez v0, :cond_0

    .line 429
    iget-object p0, p0, Lcom/reandroid/dex/refactor/RenameTypes;->stringMap:Ljava/util/Map;

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-interface {p0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    if-eqz p0, :cond_0

    .line 431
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

    .line 458
    sget-object p0, Lcom/reandroid/dex/smali/SmaliDirective;->CLASS:Lcom/reandroid/dex/smali/SmaliDirective;

    return-object p0
.end method

.method protected onChanged()V
    .locals 1

    .line 447
    invoke-super {p0}, Lcom/reandroid/dex/refactor/Rename;->onChanged()V

    const/4 v0, 0x1

    .line 448
    iput-boolean v0, p0, Lcom/reandroid/dex/refactor/RenameTypes;->mChanged:Z

    return-void
.end method

.method public replaceKey(Lcom/reandroid/dex/key/Key;Lcom/reandroid/dex/key/Key;Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/Key;
    .locals 2

    .line 198
    invoke-super {p0, p1, p2, p3}, Lcom/reandroid/dex/refactor/Rename;->replaceKey(Lcom/reandroid/dex/key/Key;Lcom/reandroid/dex/key/Key;Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/Key;

    move-result-object p1

    .line 199
    instance-of p2, p1, Lcom/reandroid/dex/key/TypeKey;

    if-nez p2, :cond_0

    return-object p1

    .line 202
    :cond_0
    check-cast p1, Lcom/reandroid/dex/key/TypeKey;

    .line 203
    invoke-virtual {p1}, Lcom/reandroid/dex/key/TypeKey;->getPackage()Lcom/reandroid/dex/key/PackageKey;

    move-result-object p2

    .line 204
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

    .line 205
    invoke-virtual {v0}, Lcom/reandroid/dex/key/KeyPair;->getFirst()Lcom/reandroid/dex/key/Key;

    move-result-object v1

    check-cast v1, Lcom/reandroid/dex/key/PackageKey;

    .line 206
    invoke-virtual {p2, v1}, Lcom/reandroid/dex/key/PackageKey;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 207
    invoke-virtual {v0}, Lcom/reandroid/dex/key/KeyPair;->getSecond()Lcom/reandroid/dex/key/Key;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/key/PackageKey;

    invoke-virtual {p1, p0}, Lcom/reandroid/dex/key/TypeKey;->setPackage(Lcom/reandroid/dex/key/PackageKey;)Lcom/reandroid/dex/key/TypeKey;

    move-result-object p0

    return-object p0

    .line 210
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

    .line 211
    invoke-virtual {p3}, Lcom/reandroid/dex/key/KeyPair;->getFirst()Lcom/reandroid/dex/key/Key;

    move-result-object v0

    check-cast v0, Lcom/reandroid/dex/key/PackageKey;

    .line 212
    invoke-virtual {v0, p2}, Lcom/reandroid/dex/key/PackageKey;->contains(Lcom/reandroid/dex/key/PackageKey;)Z

    move-result v1

    if-eqz v1, :cond_3

    .line 213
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

    .line 256
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    .line 257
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

    .line 359
    sget p1, Lcom/reandroid/dex/refactor/RenameTypes;->DEFAULT_ARRAY_DEPTH:I

    .line 361
    :cond_0
    iput p1, p0, Lcom/reandroid/dex/refactor/RenameTypes;->arrayDepth:I

    return-void
.end method

.method public setFixAccessibility(Z)V
    .locals 0

    .line 370
    iput-boolean p1, p0, Lcom/reandroid/dex/refactor/RenameTypes;->fixAccessibility:Z

    return-void
.end method

.method public setFixInnerSimpleName(Z)V
    .locals 0

    .line 373
    iput-boolean p1, p0, Lcom/reandroid/dex/refactor/RenameTypes;->fixInnerSimpleName:Z

    return-void
.end method

.method public setFixSourceFileName(Z)V
    .locals 0

    .line 379
    iput-boolean p1, p0, Lcom/reandroid/dex/refactor/RenameTypes;->fixSourceFileName:Z

    return-void
.end method

.method public setRenameInnerClasses(Z)V
    .locals 0

    .line 376
    iput-boolean p1, p0, Lcom/reandroid/dex/refactor/RenameTypes;->renameInnerClasses:Z

    return-void
.end method

.method public setRenameSourceClassName(Z)V
    .locals 0

    .line 364
    iput-boolean p1, p0, Lcom/reandroid/dex/refactor/RenameTypes;->renameSourceClassName:Z

    return-void
.end method

.method public setSkipSourceRenameRootPackageClass(Z)V
    .locals 0

    .line 367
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

    .line 453
    invoke-static {}, Lcom/reandroid/utils/CompareUtil;->getInverseComparator()Ljava/util/Comparator;

    move-result-object v0

    invoke-super {p0, v0}, Lcom/reandroid/dex/refactor/Rename;->toList(Ljava/util/Comparator;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method
