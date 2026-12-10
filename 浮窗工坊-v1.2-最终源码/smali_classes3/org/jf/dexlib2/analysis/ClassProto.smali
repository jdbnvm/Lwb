.class public Lorg/jf/dexlib2/analysis/ClassProto;
.super Ljava/lang/Object;
.source "ClassProto.java"

# interfaces
.implements Lorg/jf/dexlib2/analysis/TypeProto;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/jf/dexlib2/analysis/ClassProto$ReparentedMethod;,
        Lorg/jf/dexlib2/analysis/ClassProto$FieldGap;
    }
.end annotation


# static fields
.field private static final OTHER:B = 0x2t

.field private static final REFERENCE:B = 0x0t

.field private static final WIDE:B = 0x1t


# instance fields
.field private final artInstanceFieldsSupplier:Ljava/util/function/Supplier;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/function/Supplier<",
            "Lorg/jf/util/SparseArray<",
            "Lorg/jf/dexlib2/iface/reference/FieldReference;",
            ">;>;"
        }
    .end annotation
.end field

.field private final buggyPostDefaultMethodVtableSupplier:Ljava/util/function/Supplier;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/function/Supplier<",
            "Ljava/util/List<",
            "Lorg/jf/dexlib2/iface/Method;",
            ">;>;"
        }
    .end annotation
.end field

.field private final classDefSupplier:Ljava/util/function/Supplier;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/function/Supplier<",
            "Lorg/jf/dexlib2/iface/ClassDef;",
            ">;"
        }
    .end annotation
.end field

.field protected final classPath:Lorg/jf/dexlib2/analysis/ClassPath;

.field private final dalvikInstanceFieldsSupplier:Ljava/util/function/Supplier;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/function/Supplier<",
            "Lorg/jf/util/SparseArray<",
            "Lorg/jf/dexlib2/iface/reference/FieldReference;",
            ">;>;"
        }
    .end annotation
.end field

.field protected interfacesFullyResolved:Z

.field private final postDefaultMethodInterfaceSupplier:Ljava/util/function/Supplier;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/function/Supplier<",
            "Ljava/util/LinkedHashMap<",
            "Ljava/lang/String;",
            "Lorg/jf/dexlib2/iface/ClassDef;",
            ">;>;"
        }
    .end annotation
.end field

.field private final postDefaultMethodVtableSupplier:Ljava/util/function/Supplier;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/function/Supplier<",
            "Ljava/util/List<",
            "Lorg/jf/dexlib2/iface/Method;",
            ">;>;"
        }
    .end annotation
.end field

.field private final preDefaultMethodInterfaceSupplier:Ljava/util/function/Supplier;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/function/Supplier<",
            "Ljava/util/LinkedHashMap<",
            "Ljava/lang/String;",
            "Lorg/jf/dexlib2/iface/ClassDef;",
            ">;>;"
        }
    .end annotation
.end field

.field private final preDefaultMethodVtableSupplier:Ljava/util/function/Supplier;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/function/Supplier<",
            "Ljava/util/List<",
            "Lorg/jf/dexlib2/iface/Method;",
            ">;>;"
        }
    .end annotation
.end field

.field protected final type:Ljava/lang/String;

.field protected unresolvedInterfaces:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field protected vtableFullyResolved:Z


# direct methods
.method public static synthetic $r8$lambda$FBZBIl3YghgrzidzT2O0jh9ZegY(Ljava/lang/Object;)Z
    .locals 0

    invoke-static {p0}, Ljava/util/Objects;->nonNull(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public constructor <init>(Lorg/jf/dexlib2/analysis/ClassPath;Ljava/lang/String;)V
    .locals 2

    .line 76
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    .line 71
    iput-boolean v0, p0, Lorg/jf/dexlib2/analysis/ClassProto;->vtableFullyResolved:Z

    .line 72
    iput-boolean v0, p0, Lorg/jf/dexlib2/analysis/ClassProto;->interfacesFullyResolved:Z

    const/4 v0, 0x0

    .line 74
    iput-object v0, p0, Lorg/jf/dexlib2/analysis/ClassProto;->unresolvedInterfaces:Ljava/util/Set;

    .line 99
    new-instance v0, Lorg/jf/dexlib2/analysis/ClassProto$1;

    invoke-direct {v0, p0}, Lorg/jf/dexlib2/analysis/ClassProto$1;-><init>(Lorg/jf/dexlib2/analysis/ClassProto;)V

    .line 100
    invoke-static {v0}, Lorg/jf/util/base/Suppliers;->memoize(Ljava/util/function/Supplier;)Ljava/util/function/Supplier;

    move-result-object v0

    iput-object v0, p0, Lorg/jf/dexlib2/analysis/ClassProto;->classDefSupplier:Ljava/util/function/Supplier;

    .line 144
    new-instance v0, Lorg/jf/dexlib2/analysis/ClassProto$2;

    invoke-direct {v0, p0}, Lorg/jf/dexlib2/analysis/ClassProto$2;-><init>(Lorg/jf/dexlib2/analysis/ClassProto;)V

    .line 146
    invoke-static {v0}, Lorg/jf/util/base/Suppliers;->memoize(Ljava/util/function/Supplier;)Ljava/util/function/Supplier;

    move-result-object v0

    iput-object v0, p0, Lorg/jf/dexlib2/analysis/ClassProto;->preDefaultMethodInterfaceSupplier:Ljava/util/function/Supplier;

    .line 220
    new-instance v0, Lorg/jf/dexlib2/analysis/ClassProto$3;

    invoke-direct {v0, p0}, Lorg/jf/dexlib2/analysis/ClassProto$3;-><init>(Lorg/jf/dexlib2/analysis/ClassProto;)V

    .line 222
    invoke-static {v0}, Lorg/jf/util/base/Suppliers;->memoize(Ljava/util/function/Supplier;)Ljava/util/function/Supplier;

    move-result-object v0

    iput-object v0, p0, Lorg/jf/dexlib2/analysis/ClassProto;->postDefaultMethodInterfaceSupplier:Ljava/util/function/Supplier;

    .line 503
    new-instance v0, Lorg/jf/dexlib2/analysis/ClassProto$4;

    invoke-direct {v0, p0}, Lorg/jf/dexlib2/analysis/ClassProto$4;-><init>(Lorg/jf/dexlib2/analysis/ClassProto;)V

    .line 505
    invoke-static {v0}, Lorg/jf/util/base/Suppliers;->memoize(Ljava/util/function/Supplier;)Ljava/util/function/Supplier;

    move-result-object v0

    iput-object v0, p0, Lorg/jf/dexlib2/analysis/ClassProto;->dalvikInstanceFieldsSupplier:Ljava/util/function/Supplier;

    .line 701
    new-instance v0, Lorg/jf/dexlib2/analysis/ClassProto$5;

    invoke-direct {v0, p0}, Lorg/jf/dexlib2/analysis/ClassProto$5;-><init>(Lorg/jf/dexlib2/analysis/ClassProto;)V

    .line 703
    invoke-static {v0}, Lorg/jf/util/base/Suppliers;->memoize(Ljava/util/function/Supplier;)Ljava/util/function/Supplier;

    move-result-object v0

    iput-object v0, p0, Lorg/jf/dexlib2/analysis/ClassProto;->artInstanceFieldsSupplier:Ljava/util/function/Supplier;

    .line 891
    new-instance v0, Lorg/jf/dexlib2/analysis/ClassProto$6;

    invoke-direct {v0, p0}, Lorg/jf/dexlib2/analysis/ClassProto$6;-><init>(Lorg/jf/dexlib2/analysis/ClassProto;)V

    .line 892
    invoke-static {v0}, Lorg/jf/util/base/Suppliers;->memoize(Ljava/util/function/Supplier;)Ljava/util/function/Supplier;

    move-result-object v0

    iput-object v0, p0, Lorg/jf/dexlib2/analysis/ClassProto;->preDefaultMethodVtableSupplier:Ljava/util/function/Supplier;

    .line 943
    new-instance v0, Lorg/jf/dexlib2/analysis/ClassProto$7;

    invoke-direct {v0, p0}, Lorg/jf/dexlib2/analysis/ClassProto$7;-><init>(Lorg/jf/dexlib2/analysis/ClassProto;)V

    .line 944
    invoke-static {v0}, Lorg/jf/util/base/Suppliers;->memoize(Ljava/util/function/Supplier;)Ljava/util/function/Supplier;

    move-result-object v0

    iput-object v0, p0, Lorg/jf/dexlib2/analysis/ClassProto;->buggyPostDefaultMethodVtableSupplier:Ljava/util/function/Supplier;

    .line 1091
    new-instance v0, Lorg/jf/dexlib2/analysis/ClassProto$8;

    invoke-direct {v0, p0}, Lorg/jf/dexlib2/analysis/ClassProto$8;-><init>(Lorg/jf/dexlib2/analysis/ClassProto;)V

    .line 1092
    invoke-static {v0}, Lorg/jf/util/base/Suppliers;->memoize(Ljava/util/function/Supplier;)Ljava/util/function/Supplier;

    move-result-object v0

    iput-object v0, p0, Lorg/jf/dexlib2/analysis/ClassProto;->postDefaultMethodVtableSupplier:Ljava/util/function/Supplier;

    const/4 v0, 0x0

    .line 77
    invoke-virtual {p2, v0}, Ljava/lang/String;->charAt(I)C

    move-result v0

    const/16 v1, 0x4c

    if-ne v0, v1, :cond_0

    .line 80
    iput-object p1, p0, Lorg/jf/dexlib2/analysis/ClassProto;->classPath:Lorg/jf/dexlib2/analysis/ClassPath;

    .line 81
    iput-object p2, p0, Lorg/jf/dexlib2/analysis/ClassProto;->type:Ljava/lang/String;

    return-void

    .line 78
    :cond_0
    new-instance p0, Lorg/jf/util/ExceptionWithContext;

    const-string p1, "Cannot construct ClassProto for non reference type: %s"

    filled-new-array {p2}, [Ljava/lang/Object;

    move-result-object p2

    invoke-direct {p0, p1, p2}, Lorg/jf/util/ExceptionWithContext;-><init>(Ljava/lang/String;[Ljava/lang/Object;)V

    throw p0
.end method

.method static synthetic access$000(Lorg/jf/dexlib2/iface/reference/FieldReference;)B
    .locals 0

    .line 61
    invoke-static {p0}, Lorg/jf/dexlib2/analysis/ClassProto;->getFieldType(Lorg/jf/dexlib2/iface/reference/FieldReference;)B

    move-result p0

    return p0
.end method

.method static synthetic access$100(Lorg/jf/dexlib2/analysis/ClassProto;)I
    .locals 0

    .line 61
    invoke-direct {p0}, Lorg/jf/dexlib2/analysis/ClassProto;->getNextFieldOffset()I

    move-result p0

    return p0
.end method

.method static synthetic access$400(C)I
    .locals 0

    .line 61
    invoke-static {p0}, Lorg/jf/dexlib2/analysis/ClassProto;->getTypeSize(C)I

    move-result p0

    return p0
.end method

.method static synthetic access$500(Lorg/jf/dexlib2/analysis/ClassProto;Ljava/lang/Iterable;Ljava/util/List;ZZ)V
    .locals 0

    .line 61
    invoke-direct {p0, p1, p2, p3, p4}, Lorg/jf/dexlib2/analysis/ClassProto;->addToVtable(Ljava/lang/Iterable;Ljava/util/List;ZZ)V

    return-void
.end method

.method static synthetic access$600(Lorg/jf/dexlib2/analysis/ClassProto;Ljava/util/List;Lorg/jf/dexlib2/iface/reference/MethodReference;)I
    .locals 0

    .line 61
    invoke-direct {p0, p1, p2}, Lorg/jf/dexlib2/analysis/ClassProto;->findMethodIndexInVtableReverse(Ljava/util/List;Lorg/jf/dexlib2/iface/reference/MethodReference;)I

    move-result p0

    return p0
.end method

.method static synthetic access$700(Lorg/jf/dexlib2/analysis/ClassProto;Lorg/jf/dexlib2/iface/Method;Lorg/jf/dexlib2/iface/Method;)Z
    .locals 0

    .line 61
    invoke-direct {p0, p1, p2}, Lorg/jf/dexlib2/analysis/ClassProto;->interfaceMethodOverrides(Lorg/jf/dexlib2/iface/Method;Lorg/jf/dexlib2/iface/Method;)Z

    move-result p0

    return p0
.end method

.method static synthetic access$800(Lorg/jf/dexlib2/analysis/ClassProto;Lorg/jf/dexlib2/iface/Method;)Z
    .locals 0

    .line 61
    invoke-direct {p0, p1}, Lorg/jf/dexlib2/analysis/ClassProto;->isOverridableByDefaultMethod(Lorg/jf/dexlib2/iface/Method;)Z

    move-result p0

    return p0
.end method

.method static synthetic access$900(Lorg/jf/dexlib2/analysis/ClassProto;Ljava/util/List;Lorg/jf/dexlib2/iface/reference/MethodReference;)I
    .locals 0

    .line 61
    invoke-direct {p0, p1, p2}, Lorg/jf/dexlib2/analysis/ClassProto;->findMethodIndexInVtable(Ljava/util/List;Lorg/jf/dexlib2/iface/reference/MethodReference;)I

    move-result p0

    return p0
.end method

.method private addToVtable(Ljava/lang/Iterable;Ljava/util/List;ZZ)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Iterable<",
            "+",
            "Lorg/jf/dexlib2/iface/Method;",
            ">;",
            "Ljava/util/List<",
            "Lorg/jf/dexlib2/iface/Method;",
            ">;ZZ)V"
        }
    .end annotation

    if-eqz p4, :cond_0

    .line 1214
    invoke-static {p1}, Lorg/jf/util/collection/ListUtil;->newArrayList(Ljava/lang/Iterable;)Ljava/util/ArrayList;

    move-result-object p1

    .line 1215
    invoke-static {p1}, Ljava/util/Collections;->sort(Ljava/util/List;)V

    .line 1219
    :cond_0
    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_1
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p4

    if-eqz p4, :cond_3

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p4

    check-cast p4, Lorg/jf/dexlib2/iface/Method;

    .line 1220
    invoke-direct {p0, p2, p4}, Lorg/jf/dexlib2/analysis/ClassProto;->findMethodIndexInVtable(Ljava/util/List;Lorg/jf/dexlib2/iface/reference/MethodReference;)I

    move-result v0

    if-ltz v0, :cond_2

    if-eqz p3, :cond_1

    .line 1224
    invoke-interface {p2, v0, p4}, Ljava/util/List;->set(ILjava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    .line 1228
    :cond_2
    invoke-interface {p2, p4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_3
    return-void
.end method

.method private checkInterface(Lorg/jf/dexlib2/analysis/ClassProto;)Z
    .locals 4

    const/4 v0, 0x0

    const/4 v1, 0x1

    .line 357
    :try_start_0
    invoke-virtual {p0}, Lorg/jf/dexlib2/analysis/ClassProto;->isInterface()Z

    move-result v2
    :try_end_0
    .catch Lorg/jf/dexlib2/analysis/UnresolvedClassException; {:try_start_0 .. :try_end_0} :catch_0

    move v3, v1

    goto :goto_0

    :catch_0
    move v3, v0

    move v2, v1

    :goto_0
    if-eqz v2, :cond_0

    .line 365
    :try_start_1
    invoke-virtual {p0}, Lorg/jf/dexlib2/analysis/ClassProto;->getType()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Lorg/jf/dexlib2/analysis/ClassProto;->implementsInterface(Ljava/lang/String;)Z

    move-result p0
    :try_end_1
    .catch Lorg/jf/dexlib2/analysis/UnresolvedClassException; {:try_start_1 .. :try_end_1} :catch_1

    if-eqz p0, :cond_0

    return v1

    :catch_1
    move-exception p0

    if-eqz v3, :cond_0

    .line 377
    throw p0

    :cond_0
    return v0
.end method

.method private findMethodIndexInVtable(Ljava/util/List;Lorg/jf/dexlib2/iface/reference/MethodReference;)I
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lorg/jf/dexlib2/iface/Method;",
            ">;",
            "Lorg/jf/dexlib2/iface/reference/MethodReference;",
            ")I"
        }
    .end annotation

    const/4 v0, 0x0

    move v1, v0

    .line 469
    :goto_0
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_2

    .line 470
    invoke-interface {p1, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/jf/dexlib2/iface/Method;

    .line 471
    invoke-static {v2, p2}, Lorg/jf/dexlib2/util/MethodUtil;->methodSignaturesMatch(Lorg/jf/dexlib2/iface/reference/MethodReference;Lorg/jf/dexlib2/iface/reference/MethodReference;)Z

    move-result v3

    if-eqz v3, :cond_1

    .line 472
    iget-object v3, p0, Lorg/jf/dexlib2/analysis/ClassProto;->classPath:Lorg/jf/dexlib2/analysis/ClassPath;

    invoke-virtual {v3}, Lorg/jf/dexlib2/analysis/ClassPath;->shouldCheckPackagePrivateAccess()Z

    move-result v3

    if-eqz v3, :cond_0

    const/4 v3, 0x1

    .line 473
    invoke-static {p0, v2, v3, v0, v0}, Lorg/jf/dexlib2/analysis/AnalyzedMethodUtil;->canAccess(Lorg/jf/dexlib2/analysis/TypeProto;Lorg/jf/dexlib2/iface/Method;ZZZ)Z

    move-result v2

    if-eqz v2, :cond_1

    :cond_0
    return v1

    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_2
    const/4 p0, -0x1

    return p0
.end method

.method private findMethodIndexInVtableReverse(Ljava/util/List;Lorg/jf/dexlib2/iface/reference/MethodReference;)I
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lorg/jf/dexlib2/iface/Method;",
            ">;",
            "Lorg/jf/dexlib2/iface/reference/MethodReference;",
            ")I"
        }
    .end annotation

    .line 482
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x1

    sub-int/2addr v0, v1

    :goto_0
    if-ltz v0, :cond_2

    .line 483
    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/jf/dexlib2/iface/Method;

    .line 484
    invoke-static {v2, p2}, Lorg/jf/dexlib2/util/MethodUtil;->methodSignaturesMatch(Lorg/jf/dexlib2/iface/reference/MethodReference;Lorg/jf/dexlib2/iface/reference/MethodReference;)Z

    move-result v3

    if-eqz v3, :cond_1

    .line 485
    iget-object v3, p0, Lorg/jf/dexlib2/analysis/ClassProto;->classPath:Lorg/jf/dexlib2/analysis/ClassPath;

    invoke-virtual {v3}, Lorg/jf/dexlib2/analysis/ClassPath;->shouldCheckPackagePrivateAccess()Z

    move-result v3

    if-eqz v3, :cond_0

    const/4 v3, 0x0

    .line 486
    invoke-static {p0, v2, v1, v3, v3}, Lorg/jf/dexlib2/analysis/AnalyzedMethodUtil;->canAccess(Lorg/jf/dexlib2/analysis/TypeProto;Lorg/jf/dexlib2/iface/Method;ZZZ)Z

    move-result v2

    if-eqz v2, :cond_1

    :cond_0
    return v0

    :cond_1
    add-int/lit8 v0, v0, -0x1

    goto :goto_0

    :cond_2
    const/4 p0, -0x1

    return p0
.end method

.method private static getFieldType(Lorg/jf/dexlib2/iface/reference/FieldReference;)B
    .locals 2

    .line 1234
    invoke-interface {p0}, Lorg/jf/dexlib2/iface/reference/FieldReference;->getType()Ljava/lang/String;

    move-result-object p0

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Ljava/lang/String;->charAt(I)C

    move-result p0

    const/16 v1, 0x44

    if-eq p0, v1, :cond_1

    const/16 v1, 0x4a

    if-eq p0, v1, :cond_1

    const/16 v1, 0x4c

    if-eq p0, v1, :cond_0

    const/16 v1, 0x5b

    if-eq p0, v1, :cond_0

    const/4 p0, 0x2

    return p0

    :cond_0
    return v0

    :cond_1
    const/4 p0, 0x1

    return p0
.end method

.method private getNextFieldOffset()I
    .locals 5

    .line 837
    invoke-virtual {p0}, Lorg/jf/dexlib2/analysis/ClassProto;->getInstanceFields()Lorg/jf/util/SparseArray;

    move-result-object v0

    .line 838
    invoke-virtual {v0}, Lorg/jf/util/SparseArray;->size()I

    move-result v1

    const/16 v2, 0x8

    const/4 v3, 0x0

    if-nez v1, :cond_1

    .line 839
    iget-object p0, p0, Lorg/jf/dexlib2/analysis/ClassProto;->classPath:Lorg/jf/dexlib2/analysis/ClassPath;

    invoke-virtual {p0}, Lorg/jf/dexlib2/analysis/ClassPath;->isArt()Z

    move-result p0

    if-eqz p0, :cond_0

    return v3

    :cond_0
    return v2

    .line 842
    :cond_1
    invoke-virtual {v0}, Lorg/jf/util/SparseArray;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    .line 843
    invoke-virtual {v0, v1}, Lorg/jf/util/SparseArray;->keyAt(I)I

    move-result v4

    .line 844
    invoke-virtual {v0, v1}, Lorg/jf/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/jf/dexlib2/iface/reference/FieldReference;

    .line 846
    iget-object p0, p0, Lorg/jf/dexlib2/analysis/ClassProto;->classPath:Lorg/jf/dexlib2/analysis/ClassPath;

    invoke-virtual {p0}, Lorg/jf/dexlib2/analysis/ClassPath;->isArt()Z

    move-result p0

    if-eqz p0, :cond_2

    .line 847
    invoke-interface {v0}, Lorg/jf/dexlib2/iface/reference/FieldReference;->getType()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0, v3}, Ljava/lang/String;->charAt(I)C

    move-result p0

    invoke-static {p0}, Lorg/jf/dexlib2/analysis/ClassProto;->getTypeSize(C)I

    move-result p0

    add-int/2addr v4, p0

    return v4

    .line 849
    :cond_2
    invoke-interface {v0}, Lorg/jf/dexlib2/iface/reference/FieldReference;->getType()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0, v3}, Ljava/lang/String;->charAt(I)C

    move-result p0

    const/16 v0, 0x44

    if-eq p0, v0, :cond_3

    const/16 v0, 0x4a

    if-eq p0, v0, :cond_3

    add-int/lit8 v4, v4, 0x4

    return v4

    :cond_3
    add-int/2addr v4, v2

    return v4
.end method

.method private static getTypeSize(C)I
    .locals 2

    const/16 v0, 0x46

    if-eq p0, v0, :cond_3

    const/16 v0, 0x4c

    if-eq p0, v0, :cond_3

    const/16 v0, 0x53

    if-eq p0, v0, :cond_2

    const/16 v0, 0x49

    if-eq p0, v0, :cond_3

    const/16 v0, 0x4a

    if-eq p0, v0, :cond_1

    const/16 v0, 0x5a

    if-eq p0, v0, :cond_0

    const/16 v0, 0x5b

    if-eq p0, v0, :cond_3

    packed-switch p0, :pswitch_data_0

    .line 876
    new-instance v0, Lorg/jf/util/ExceptionWithContext;

    invoke-static {p0}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string v1, "Invalid type: %s"

    invoke-direct {v0, v1, p0}, Lorg/jf/util/ExceptionWithContext;-><init>(Ljava/lang/String;[Ljava/lang/Object;)V

    throw v0

    :cond_0
    :pswitch_0
    const/4 p0, 0x1

    return p0

    :cond_1
    :pswitch_1
    const/16 p0, 0x8

    return p0

    :cond_2
    :pswitch_2
    const/4 p0, 0x2

    return p0

    :cond_3
    const/4 p0, 0x4

    return p0

    :pswitch_data_0
    .packed-switch 0x42
        :pswitch_0
        :pswitch_2
        :pswitch_1
    .end packed-switch
.end method

.method private interfaceMethodOverrides(Lorg/jf/dexlib2/iface/Method;Lorg/jf/dexlib2/iface/Method;)Z
    .locals 2

    .line 1258
    iget-object v0, p0, Lorg/jf/dexlib2/analysis/ClassProto;->classPath:Lorg/jf/dexlib2/analysis/ClassPath;

    invoke-interface {p2}, Lorg/jf/dexlib2/iface/Method;->getDefiningClass()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/jf/dexlib2/analysis/ClassPath;->getClass(Ljava/lang/CharSequence;)Lorg/jf/dexlib2/analysis/TypeProto;

    move-result-object v0

    check-cast v0, Lorg/jf/dexlib2/analysis/ClassProto;

    .line 1260
    invoke-virtual {v0}, Lorg/jf/dexlib2/analysis/ClassProto;->isInterface()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1261
    iget-object p0, p0, Lorg/jf/dexlib2/analysis/ClassProto;->classPath:Lorg/jf/dexlib2/analysis/ClassPath;

    invoke-interface {p1}, Lorg/jf/dexlib2/iface/Method;->getDefiningClass()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lorg/jf/dexlib2/analysis/ClassPath;->getClass(Ljava/lang/CharSequence;)Lorg/jf/dexlib2/analysis/TypeProto;

    move-result-object p0

    check-cast p0, Lorg/jf/dexlib2/analysis/ClassProto;

    .line 1262
    invoke-interface {p2}, Lorg/jf/dexlib2/iface/Method;->getDefiningClass()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lorg/jf/dexlib2/analysis/ClassProto;->implementsInterface(Ljava/lang/String;)Z

    move-result p0

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method private isOverridableByDefaultMethod(Lorg/jf/dexlib2/iface/Method;)Z
    .locals 0

    .line 1247
    iget-object p0, p0, Lorg/jf/dexlib2/analysis/ClassProto;->classPath:Lorg/jf/dexlib2/analysis/ClassPath;

    invoke-interface {p1}, Lorg/jf/dexlib2/iface/Method;->getDefiningClass()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lorg/jf/dexlib2/analysis/ClassPath;->getClass(Ljava/lang/CharSequence;)Lorg/jf/dexlib2/analysis/TypeProto;

    move-result-object p0

    check-cast p0, Lorg/jf/dexlib2/analysis/ClassProto;

    .line 1248
    invoke-virtual {p0}, Lorg/jf/dexlib2/analysis/ClassProto;->isInterface()Z

    move-result p0

    return p0
.end method


# virtual methods
.method public findMethodIndexInVtable(Lorg/jf/dexlib2/iface/reference/MethodReference;)I
    .locals 1

    .line 465
    invoke-virtual {p0}, Lorg/jf/dexlib2/analysis/ClassProto;->getVtable()Ljava/util/List;

    move-result-object v0

    invoke-direct {p0, v0, p1}, Lorg/jf/dexlib2/analysis/ClassProto;->findMethodIndexInVtable(Ljava/util/List;Lorg/jf/dexlib2/iface/reference/MethodReference;)I

    move-result p0

    return p0
.end method

.method public getClassDef()Lorg/jf/dexlib2/iface/ClassDef;
    .locals 0

    .line 95
    iget-object p0, p0, Lorg/jf/dexlib2/analysis/ClassProto;->classDefSupplier:Ljava/util/function/Supplier;

    invoke-interface {p0}, Ljava/util/function/Supplier;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lorg/jf/dexlib2/iface/ClassDef;

    return-object p0
.end method

.method public getClassPath()Lorg/jf/dexlib2/analysis/ClassPath;
    .locals 0

    .line 88
    iget-object p0, p0, Lorg/jf/dexlib2/analysis/ClassProto;->classPath:Lorg/jf/dexlib2/analysis/ClassPath;

    return-object p0
.end method

.method public getCommonSuperclass(Lorg/jf/dexlib2/analysis/TypeProto;)Lorg/jf/dexlib2/analysis/TypeProto;
    .locals 5

    .line 387
    instance-of v0, p1, Lorg/jf/dexlib2/analysis/ClassProto;

    if-nez v0, :cond_0

    .line 388
    invoke-interface {p1, p0}, Lorg/jf/dexlib2/analysis/TypeProto;->getCommonSuperclass(Lorg/jf/dexlib2/analysis/TypeProto;)Lorg/jf/dexlib2/analysis/TypeProto;

    move-result-object p0

    return-object p0

    :cond_0
    if-eq p0, p1, :cond_6

    .line 391
    invoke-virtual {p0}, Lorg/jf/dexlib2/analysis/ClassProto;->getType()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1}, Lorg/jf/dexlib2/analysis/TypeProto;->getType()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_6

    .line 395
    invoke-virtual {p0}, Lorg/jf/dexlib2/analysis/ClassProto;->getType()Ljava/lang/String;

    move-result-object v0

    const-string v1, "Ljava/lang/Object;"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_6

    .line 399
    invoke-interface {p1}, Lorg/jf/dexlib2/analysis/TypeProto;->getType()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    const/4 v0, 0x0

    const/4 v1, 0x1

    .line 405
    :try_start_0
    move-object v2, p1

    check-cast v2, Lorg/jf/dexlib2/analysis/ClassProto;

    invoke-direct {p0, v2}, Lorg/jf/dexlib2/analysis/ClassProto;->checkInterface(Lorg/jf/dexlib2/analysis/ClassProto;)Z

    move-result v2
    :try_end_0
    .catch Lorg/jf/dexlib2/analysis/UnresolvedClassException; {:try_start_0 .. :try_end_0} :catch_0

    if-nez v2, :cond_6

    move v2, v0

    goto :goto_0

    :catch_0
    move v2, v1

    .line 413
    :goto_0
    :try_start_1
    move-object v3, p1

    check-cast v3, Lorg/jf/dexlib2/analysis/ClassProto;

    invoke-direct {v3, p0}, Lorg/jf/dexlib2/analysis/ClassProto;->checkInterface(Lorg/jf/dexlib2/analysis/ClassProto;)Z

    move-result v3
    :try_end_1
    .catch Lorg/jf/dexlib2/analysis/UnresolvedClassException; {:try_start_1 .. :try_end_1} :catch_1

    if-eqz v3, :cond_2

    :cond_1
    return-object p1

    :catch_1
    move v2, v1

    :cond_2
    if-eqz v2, :cond_3

    .line 420
    iget-object p0, p0, Lorg/jf/dexlib2/analysis/ClassProto;->classPath:Lorg/jf/dexlib2/analysis/ClassPath;

    invoke-virtual {p0}, Lorg/jf/dexlib2/analysis/ClassPath;->getUnknownClass()Lorg/jf/dexlib2/analysis/TypeProto;

    move-result-object p0

    return-object p0

    .line 423
    :cond_3
    new-array v2, v1, [Lorg/jf/dexlib2/analysis/TypeProto;

    aput-object p0, v2, v0

    invoke-static {v2}, Lorg/jf/util/collection/ListUtil;->newArrayList([Ljava/lang/Object;)Ljava/util/ArrayList;

    move-result-object v0

    .line 424
    invoke-static {p0}, Lorg/jf/dexlib2/analysis/util/TypeProtoUtils;->getSuperclassChain(Lorg/jf/dexlib2/analysis/TypeProto;)Ljava/lang/Iterable;

    move-result-object v2

    invoke-static {v0, v2}, Lorg/jf/util/collection/ListUtil;->addAll(Ljava/util/List;Ljava/lang/Iterable;)V

    .line 427
    filled-new-array {p1}, [Lorg/jf/dexlib2/analysis/TypeProto;

    move-result-object v2

    invoke-static {v2}, Lorg/jf/util/collection/ListUtil;->newArrayList([Ljava/lang/Object;)Ljava/util/ArrayList;

    move-result-object v2

    .line 428
    invoke-static {p1}, Lorg/jf/dexlib2/analysis/util/TypeProtoUtils;->getSuperclassChain(Lorg/jf/dexlib2/analysis/TypeProto;)Ljava/lang/Iterable;

    move-result-object p1

    invoke-static {v2, p1}, Lorg/jf/util/collection/ListUtil;->addAll(Ljava/util/List;Ljava/lang/Iterable;)V

    .line 431
    invoke-static {v0}, Lorg/jf/util/collection/ListUtil;->reverse(Ljava/util/List;)Ljava/util/List;

    move-result-object p1

    .line 432
    invoke-static {v2}, Lorg/jf/util/collection/ListUtil;->reverse(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    .line 434
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v2

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v3

    invoke-static {v2, v3}, Ljava/lang/Math;->min(II)I

    move-result v2

    sub-int/2addr v2, v1

    :goto_1
    if-ltz v2, :cond_5

    .line 435
    invoke-interface {p1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/jf/dexlib2/analysis/TypeProto;

    .line 436
    invoke-interface {v1}, Lorg/jf/dexlib2/analysis/TypeProto;->getType()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lorg/jf/dexlib2/analysis/TypeProto;

    invoke-interface {v4}, Lorg/jf/dexlib2/analysis/TypeProto;->getType()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_4

    return-object v1

    :cond_4
    add-int/lit8 v2, v2, -0x1

    goto :goto_1

    .line 441
    :cond_5
    iget-object p0, p0, Lorg/jf/dexlib2/analysis/ClassProto;->classPath:Lorg/jf/dexlib2/analysis/ClassPath;

    invoke-virtual {p0}, Lorg/jf/dexlib2/analysis/ClassPath;->getUnknownClass()Lorg/jf/dexlib2/analysis/TypeProto;

    move-result-object p0

    :cond_6
    return-object p0
.end method

.method protected getDirectInterfaces()Ljava/lang/Iterable;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/lang/Iterable<",
            "Lorg/jf/dexlib2/iface/ClassDef;",
            ">;"
        }
    .end annotation

    .line 300
    invoke-virtual {p0}, Lorg/jf/dexlib2/analysis/ClassProto;->getInterfaces()Ljava/util/LinkedHashMap;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/LinkedHashMap;->values()Ljava/util/Collection;

    move-result-object v0

    new-instance v1, Lorg/jf/dexlib2/analysis/ClassProto$$ExternalSyntheticLambda0;

    invoke-direct {v1}, Lorg/jf/dexlib2/analysis/ClassProto$$ExternalSyntheticLambda0;-><init>()V

    invoke-static {v0, v1}, Lorg/jf/util/collection/Iterables;->filter(Ljava/lang/Iterable;Ljava/util/function/Predicate;)Ljava/lang/Iterable;

    move-result-object v0

    .line 302
    iget-boolean v1, p0, Lorg/jf/dexlib2/analysis/ClassProto;->interfacesFullyResolved:Z

    if-eqz v1, :cond_0

    return-object v0

    .line 303
    :cond_0
    new-instance v0, Lorg/jf/dexlib2/analysis/UnresolvedClassException;

    invoke-virtual {p0}, Lorg/jf/dexlib2/analysis/ClassProto;->getType()Ljava/lang/String;

    move-result-object v1

    const-string v2, ","

    .line 304
    invoke-virtual {p0}, Lorg/jf/dexlib2/analysis/ClassProto;->getUnresolvedInterfaces()Ljava/util/Set;

    move-result-object p0

    invoke-static {v2, p0}, Lorg/jf/util/StringUtils;->join(Ljava/lang/String;Ljava/lang/Iterable;)Ljava/lang/String;

    move-result-object p0

    filled-new-array {v1, p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string v1, "Interfaces for class %s not fully resolved: %s"

    invoke-direct {v0, v1, p0}, Lorg/jf/dexlib2/analysis/UnresolvedClassException;-><init>(Ljava/lang/String;[Ljava/lang/Object;)V

    throw v0
.end method

.method public getFieldByOffset(I)Lorg/jf/dexlib2/iface/reference/FieldReference;
    .locals 1

    .line 447
    invoke-virtual {p0}, Lorg/jf/dexlib2/analysis/ClassProto;->getInstanceFields()Lorg/jf/util/SparseArray;

    move-result-object v0

    invoke-virtual {v0}, Lorg/jf/util/SparseArray;->size()I

    move-result v0

    if-nez v0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 450
    :cond_0
    invoke-virtual {p0}, Lorg/jf/dexlib2/analysis/ClassProto;->getInstanceFields()Lorg/jf/util/SparseArray;

    move-result-object p0

    invoke-virtual {p0, p1}, Lorg/jf/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lorg/jf/dexlib2/iface/reference/FieldReference;

    return-object p0
.end method

.method public getInstanceFields()Lorg/jf/util/SparseArray;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lorg/jf/util/SparseArray<",
            "Lorg/jf/dexlib2/iface/reference/FieldReference;",
            ">;"
        }
    .end annotation

    .line 496
    iget-object v0, p0, Lorg/jf/dexlib2/analysis/ClassProto;->classPath:Lorg/jf/dexlib2/analysis/ClassPath;

    invoke-virtual {v0}, Lorg/jf/dexlib2/analysis/ClassPath;->isArt()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 497
    iget-object p0, p0, Lorg/jf/dexlib2/analysis/ClassProto;->artInstanceFieldsSupplier:Ljava/util/function/Supplier;

    invoke-interface {p0}, Ljava/util/function/Supplier;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lorg/jf/util/SparseArray;

    return-object p0

    .line 499
    :cond_0
    iget-object p0, p0, Lorg/jf/dexlib2/analysis/ClassProto;->dalvikInstanceFieldsSupplier:Ljava/util/function/Supplier;

    invoke-interface {p0}, Ljava/util/function/Supplier;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lorg/jf/util/SparseArray;

    return-object p0
.end method

.method protected getInterfaces()Ljava/util/LinkedHashMap;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/LinkedHashMap<",
            "Ljava/lang/String;",
            "Lorg/jf/dexlib2/iface/ClassDef;",
            ">;"
        }
    .end annotation

    .line 134
    iget-object v0, p0, Lorg/jf/dexlib2/analysis/ClassProto;->classPath:Lorg/jf/dexlib2/analysis/ClassPath;

    invoke-virtual {v0}, Lorg/jf/dexlib2/analysis/ClassPath;->isArt()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lorg/jf/dexlib2/analysis/ClassProto;->classPath:Lorg/jf/dexlib2/analysis/ClassPath;

    iget v0, v0, Lorg/jf/dexlib2/analysis/ClassPath;->oatVersion:I

    const/16 v1, 0x48

    if-lt v0, v1, :cond_0

    .line 137
    iget-object p0, p0, Lorg/jf/dexlib2/analysis/ClassProto;->postDefaultMethodInterfaceSupplier:Ljava/util/function/Supplier;

    invoke-interface {p0}, Ljava/util/function/Supplier;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/LinkedHashMap;

    return-object p0

    .line 135
    :cond_0
    iget-object p0, p0, Lorg/jf/dexlib2/analysis/ClassProto;->preDefaultMethodInterfaceSupplier:Ljava/util/function/Supplier;

    invoke-interface {p0}, Ljava/util/function/Supplier;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/LinkedHashMap;

    return-object p0
.end method

.method public getMethodByVtableIndex(I)Lorg/jf/dexlib2/iface/Method;
    .locals 1

    .line 456
    invoke-virtual {p0}, Lorg/jf/dexlib2/analysis/ClassProto;->getVtable()Ljava/util/List;

    move-result-object p0

    if-ltz p1, :cond_0

    .line 457
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v0

    if-ge p1, v0, :cond_0

    .line 461
    invoke-interface {p0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lorg/jf/dexlib2/iface/Method;

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public getSuperclass()Ljava/lang/String;
    .locals 0

    .line 335
    invoke-virtual {p0}, Lorg/jf/dexlib2/analysis/ClassProto;->getClassDef()Lorg/jf/dexlib2/iface/ClassDef;

    move-result-object p0

    invoke-interface {p0}, Lorg/jf/dexlib2/iface/ClassDef;->getSuperclass()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getType()Ljava/lang/String;
    .locals 0

    .line 91
    iget-object p0, p0, Lorg/jf/dexlib2/analysis/ClassProto;->type:Ljava/lang/String;

    return-object p0
.end method

.method protected getUnresolvedInterfaces()Ljava/util/Set;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 284
    iget-object p0, p0, Lorg/jf/dexlib2/analysis/ClassProto;->unresolvedInterfaces:Ljava/util/Set;

    if-nez p0, :cond_0

    .line 285
    invoke-static {}, Lorg/jf/util/collection/EmptySet;->of()Lorg/jf/util/collection/EmptySet;

    move-result-object p0

    :cond_0
    return-object p0
.end method

.method public getVtable()Ljava/util/List;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lorg/jf/dexlib2/iface/Method;",
            ">;"
        }
    .end annotation

    .line 881
    iget-object v0, p0, Lorg/jf/dexlib2/analysis/ClassProto;->classPath:Lorg/jf/dexlib2/analysis/ClassPath;

    invoke-virtual {v0}, Lorg/jf/dexlib2/analysis/ClassPath;->isArt()Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lorg/jf/dexlib2/analysis/ClassProto;->classPath:Lorg/jf/dexlib2/analysis/ClassPath;

    iget v0, v0, Lorg/jf/dexlib2/analysis/ClassPath;->oatVersion:I

    const/16 v1, 0x48

    if-lt v0, v1, :cond_1

    .line 883
    iget-object v0, p0, Lorg/jf/dexlib2/analysis/ClassProto;->classPath:Lorg/jf/dexlib2/analysis/ClassPath;

    iget v0, v0, Lorg/jf/dexlib2/analysis/ClassPath;->oatVersion:I

    const/16 v1, 0x57

    if-ge v0, v1, :cond_0

    .line 884
    iget-object p0, p0, Lorg/jf/dexlib2/analysis/ClassProto;->buggyPostDefaultMethodVtableSupplier:Ljava/util/function/Supplier;

    invoke-interface {p0}, Ljava/util/function/Supplier;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/List;

    return-object p0

    .line 886
    :cond_0
    iget-object p0, p0, Lorg/jf/dexlib2/analysis/ClassProto;->postDefaultMethodVtableSupplier:Ljava/util/function/Supplier;

    invoke-interface {p0}, Ljava/util/function/Supplier;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/List;

    return-object p0

    .line 882
    :cond_1
    iget-object p0, p0, Lorg/jf/dexlib2/analysis/ClassProto;->preDefaultMethodVtableSupplier:Ljava/util/function/Supplier;

    invoke-interface {p0}, Ljava/util/function/Supplier;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/List;

    return-object p0
.end method

.method public implementsInterface(Ljava/lang/String;)Z
    .locals 1

    .line 323
    invoke-virtual {p0}, Lorg/jf/dexlib2/analysis/ClassProto;->getInterfaces()Ljava/util/LinkedHashMap;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/util/LinkedHashMap;->containsKey(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p0, 0x1

    return p0

    .line 326
    :cond_0
    iget-boolean p1, p0, Lorg/jf/dexlib2/analysis/ClassProto;->interfacesFullyResolved:Z

    if-eqz p1, :cond_1

    const/4 p0, 0x0

    return p0

    .line 327
    :cond_1
    new-instance p1, Lorg/jf/dexlib2/analysis/UnresolvedClassException;

    invoke-virtual {p0}, Lorg/jf/dexlib2/analysis/ClassProto;->getType()Ljava/lang/String;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string v0, "Interfaces for class %s not fully resolved"

    invoke-direct {p1, v0, p0}, Lorg/jf/dexlib2/analysis/UnresolvedClassException;-><init>(Ljava/lang/String;[Ljava/lang/Object;)V

    throw p1
.end method

.method public isInterface()Z
    .locals 1

    .line 114
    invoke-virtual {p0}, Lorg/jf/dexlib2/analysis/ClassProto;->getClassDef()Lorg/jf/dexlib2/iface/ClassDef;

    move-result-object p0

    .line 115
    invoke-interface {p0}, Lorg/jf/dexlib2/iface/ClassDef;->getAccessFlags()I

    move-result p0

    sget-object v0, Lorg/jf/dexlib2/AccessFlags;->INTERFACE:Lorg/jf/dexlib2/AccessFlags;

    invoke-virtual {v0}, Lorg/jf/dexlib2/AccessFlags;->getValue()I

    move-result v0

    and-int/2addr p0, v0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public toString()Ljava/lang/String;
    .locals 0

    .line 85
    iget-object p0, p0, Lorg/jf/dexlib2/analysis/ClassProto;->type:Ljava/lang/String;

    return-object p0
.end method
