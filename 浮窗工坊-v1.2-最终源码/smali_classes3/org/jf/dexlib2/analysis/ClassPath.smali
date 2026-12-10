.class public Lorg/jf/dexlib2/analysis/ClassPath;
.super Ljava/lang/Object;
.source "ClassPath.java"


# static fields
.field public static final NOT_ART:I = -0x1

.field public static final NOT_SPECIFIED:I = -0x2


# instance fields
.field private final checkPackagePrivateAccess:Z

.field private final classLoader:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lorg/jf/dexlib2/analysis/TypeProto;",
            ">;"
        }
    .end annotation
.end field

.field private classProviders:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/jf/dexlib2/analysis/ClassProvider;",
            ">;"
        }
    .end annotation
.end field

.field private mapper:Lorg/jf/dexlib2/analysis/OdexedFieldInstructionMapper;

.field public final oatVersion:I

.field private final unknownClass:Lorg/jf/dexlib2/analysis/TypeProto;


# direct methods
.method public constructor <init>(Ljava/lang/Iterable;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Iterable<",
            "Lorg/jf/dexlib2/analysis/ClassProvider;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    const/4 v1, -0x1

    .line 76
    invoke-direct {p0, p1, v0, v1}, Lorg/jf/dexlib2/analysis/ClassPath;-><init>(Ljava/lang/Iterable;ZI)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/Iterable;ZI)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Iterable<",
            "+",
            "Lorg/jf/dexlib2/analysis/ClassProvider;",
            ">;ZI)V"
        }
    .end annotation

    .line 89
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 134
    new-instance v0, Lorg/jf/dexlib2/analysis/ClassPath$1;

    invoke-direct {v0, p0}, Lorg/jf/dexlib2/analysis/ClassPath$1;-><init>(Lorg/jf/dexlib2/analysis/ClassPath;)V

    iput-object v0, p0, Lorg/jf/dexlib2/analysis/ClassPath;->classLoader:Ljava/util/Map;

    .line 91
    new-instance v1, Lorg/jf/dexlib2/analysis/UnknownClassProto;

    invoke-direct {v1, p0}, Lorg/jf/dexlib2/analysis/UnknownClassProto;-><init>(Lorg/jf/dexlib2/analysis/ClassPath;)V

    iput-object v1, p0, Lorg/jf/dexlib2/analysis/ClassPath;->unknownClass:Lorg/jf/dexlib2/analysis/TypeProto;

    .line 92
    invoke-interface {v1}, Lorg/jf/dexlib2/analysis/TypeProto;->getType()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 93
    iput-boolean p2, p0, Lorg/jf/dexlib2/analysis/ClassPath;->checkPackagePrivateAccess:Z

    .line 94
    iput p3, p0, Lorg/jf/dexlib2/analysis/ClassPath;->oatVersion:I

    .line 96
    const-string p2, "Z"

    invoke-direct {p0, p2}, Lorg/jf/dexlib2/analysis/ClassPath;->loadPrimitiveType(Ljava/lang/String;)V

    .line 97
    const-string p2, "B"

    invoke-direct {p0, p2}, Lorg/jf/dexlib2/analysis/ClassPath;->loadPrimitiveType(Ljava/lang/String;)V

    .line 98
    const-string p2, "S"

    invoke-direct {p0, p2}, Lorg/jf/dexlib2/analysis/ClassPath;->loadPrimitiveType(Ljava/lang/String;)V

    .line 99
    const-string p2, "C"

    invoke-direct {p0, p2}, Lorg/jf/dexlib2/analysis/ClassPath;->loadPrimitiveType(Ljava/lang/String;)V

    .line 100
    const-string p2, "I"

    invoke-direct {p0, p2}, Lorg/jf/dexlib2/analysis/ClassPath;->loadPrimitiveType(Ljava/lang/String;)V

    .line 101
    const-string p2, "J"

    invoke-direct {p0, p2}, Lorg/jf/dexlib2/analysis/ClassPath;->loadPrimitiveType(Ljava/lang/String;)V

    .line 102
    const-string p2, "F"

    invoke-direct {p0, p2}, Lorg/jf/dexlib2/analysis/ClassPath;->loadPrimitiveType(Ljava/lang/String;)V

    .line 103
    const-string p2, "D"

    invoke-direct {p0, p2}, Lorg/jf/dexlib2/analysis/ClassPath;->loadPrimitiveType(Ljava/lang/String;)V

    .line 104
    const-string p2, "L"

    invoke-direct {p0, p2}, Lorg/jf/dexlib2/analysis/ClassPath;->loadPrimitiveType(Ljava/lang/String;)V

    .line 106
    invoke-static {p1}, Lorg/jf/util/collection/ListUtil;->newArrayList(Ljava/lang/Iterable;)Ljava/util/ArrayList;

    move-result-object p1

    iput-object p1, p0, Lorg/jf/dexlib2/analysis/ClassPath;->classProviders:Ljava/util/List;

    .line 107
    invoke-static {}, Lorg/jf/dexlib2/analysis/ClassPath;->getBasicClasses()Lorg/jf/dexlib2/analysis/ClassProvider;

    move-result-object p0

    invoke-interface {p1, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public varargs constructor <init>([Lorg/jf/dexlib2/analysis/ClassProvider;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 66
    invoke-static {p1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p1

    const/4 v0, 0x0

    const/4 v1, -0x1

    invoke-direct {p0, p1, v0, v1}, Lorg/jf/dexlib2/analysis/ClassPath;-><init>(Ljava/lang/Iterable;ZI)V

    return-void
.end method

.method private static getBasicClasses()Lorg/jf/dexlib2/analysis/ClassProvider;
    .locals 6

    .line 116
    new-instance v0, Lorg/jf/dexlib2/analysis/DexClassProvider;

    new-instance v1, Lorg/jf/dexlib2/immutable/ImmutableDexFile;

    invoke-static {}, Lorg/jf/dexlib2/Opcodes;->getDefault()Lorg/jf/dexlib2/Opcodes;

    move-result-object v2

    const/4 v3, 0x6

    new-array v3, v3, [Lorg/jf/dexlib2/analysis/reflection/ReflectionClassDef;

    new-instance v4, Lorg/jf/dexlib2/analysis/reflection/ReflectionClassDef;

    const-class v5, Ljava/lang/Class;

    invoke-direct {v4, v5}, Lorg/jf/dexlib2/analysis/reflection/ReflectionClassDef;-><init>(Ljava/lang/Class;)V

    const/4 v5, 0x0

    aput-object v4, v3, v5

    new-instance v4, Lorg/jf/dexlib2/analysis/reflection/ReflectionClassDef;

    const-class v5, Ljava/lang/Cloneable;

    invoke-direct {v4, v5}, Lorg/jf/dexlib2/analysis/reflection/ReflectionClassDef;-><init>(Ljava/lang/Class;)V

    const/4 v5, 0x1

    aput-object v4, v3, v5

    new-instance v4, Lorg/jf/dexlib2/analysis/reflection/ReflectionClassDef;

    const-class v5, Ljava/lang/Object;

    invoke-direct {v4, v5}, Lorg/jf/dexlib2/analysis/reflection/ReflectionClassDef;-><init>(Ljava/lang/Class;)V

    const/4 v5, 0x2

    aput-object v4, v3, v5

    new-instance v4, Lorg/jf/dexlib2/analysis/reflection/ReflectionClassDef;

    const-class v5, Ljava/io/Serializable;

    invoke-direct {v4, v5}, Lorg/jf/dexlib2/analysis/reflection/ReflectionClassDef;-><init>(Ljava/lang/Class;)V

    const/4 v5, 0x3

    aput-object v4, v3, v5

    new-instance v4, Lorg/jf/dexlib2/analysis/reflection/ReflectionClassDef;

    const-class v5, Ljava/lang/String;

    invoke-direct {v4, v5}, Lorg/jf/dexlib2/analysis/reflection/ReflectionClassDef;-><init>(Ljava/lang/Class;)V

    const/4 v5, 0x4

    aput-object v4, v3, v5

    new-instance v4, Lorg/jf/dexlib2/analysis/reflection/ReflectionClassDef;

    const-class v5, Ljava/lang/Throwable;

    invoke-direct {v4, v5}, Lorg/jf/dexlib2/analysis/reflection/ReflectionClassDef;-><init>(Ljava/lang/Class;)V

    const/4 v5, 0x5

    aput-object v4, v3, v5

    invoke-static {v3}, Lorg/jf/util/collection/ListUtil;->of([Ljava/lang/Object;)Ljava/util/ArrayList;

    move-result-object v3

    invoke-direct {v1, v2, v3}, Lorg/jf/dexlib2/immutable/ImmutableDexFile;-><init>(Lorg/jf/dexlib2/Opcodes;Ljava/util/Collection;)V

    invoke-direct {v0, v1}, Lorg/jf/dexlib2/analysis/DexClassProvider;-><init>(Lorg/jf/dexlib2/iface/DexFile;)V

    return-object v0
.end method

.method private loadPrimitiveType(Ljava/lang/String;)V
    .locals 2

    .line 111
    iget-object v0, p0, Lorg/jf/dexlib2/analysis/ClassPath;->classLoader:Ljava/util/Map;

    new-instance v1, Lorg/jf/dexlib2/analysis/PrimitiveProto;

    invoke-direct {v1, p0, p1}, Lorg/jf/dexlib2/analysis/PrimitiveProto;-><init>(Lorg/jf/dexlib2/analysis/ClassPath;Ljava/lang/String;)V

    invoke-interface {v0, p1, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public getClass(Ljava/lang/CharSequence;)Lorg/jf/dexlib2/analysis/TypeProto;
    .locals 0

    .line 131
    iget-object p0, p0, Lorg/jf/dexlib2/analysis/ClassPath;->classLoader:Ljava/util/Map;

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-interface {p0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lorg/jf/dexlib2/analysis/TypeProto;

    return-object p0
.end method

.method public getClassDef(Ljava/lang/String;)Lorg/jf/dexlib2/iface/ClassDef;
    .locals 1

    .line 156
    iget-object p0, p0, Lorg/jf/dexlib2/analysis/ClassPath;->classProviders:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/jf/dexlib2/analysis/ClassProvider;

    .line 157
    invoke-interface {v0, p1}, Lorg/jf/dexlib2/analysis/ClassProvider;->getClassDef(Ljava/lang/String;)Lorg/jf/dexlib2/iface/ClassDef;

    move-result-object v0

    if-eqz v0, :cond_0

    return-object v0

    .line 162
    :cond_1
    new-instance p0, Lorg/jf/dexlib2/analysis/UnresolvedClassException;

    const-string v0, "Could not resolve class %s"

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-direct {p0, v0, p1}, Lorg/jf/dexlib2/analysis/UnresolvedClassException;-><init>(Ljava/lang/String;[Ljava/lang/Object;)V

    throw p0
.end method

.method public getFieldInstructionMapper()Lorg/jf/dexlib2/analysis/OdexedFieldInstructionMapper;
    .locals 2

    .line 177
    iget-object v0, p0, Lorg/jf/dexlib2/analysis/ClassPath;->mapper:Lorg/jf/dexlib2/analysis/OdexedFieldInstructionMapper;

    if-nez v0, :cond_0

    .line 178
    new-instance v0, Lorg/jf/dexlib2/analysis/OdexedFieldInstructionMapper;

    invoke-virtual {p0}, Lorg/jf/dexlib2/analysis/ClassPath;->isArt()Z

    move-result v1

    invoke-direct {v0, v1}, Lorg/jf/dexlib2/analysis/OdexedFieldInstructionMapper;-><init>(Z)V

    iput-object v0, p0, Lorg/jf/dexlib2/analysis/ClassPath;->mapper:Lorg/jf/dexlib2/analysis/OdexedFieldInstructionMapper;

    :cond_0
    return-object v0
.end method

.method public getUnknownClass()Lorg/jf/dexlib2/analysis/TypeProto;
    .locals 0

    .line 167
    iget-object p0, p0, Lorg/jf/dexlib2/analysis/ClassPath;->unknownClass:Lorg/jf/dexlib2/analysis/TypeProto;

    return-object p0
.end method

.method public isArt()Z
    .locals 1

    .line 126
    iget p0, p0, Lorg/jf/dexlib2/analysis/ClassPath;->oatVersion:I

    const/4 v0, -0x1

    if-eq p0, v0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public shouldCheckPackagePrivateAccess()Z
    .locals 0

    .line 171
    iget-boolean p0, p0, Lorg/jf/dexlib2/analysis/ClassPath;->checkPackagePrivateAccess:Z

    return p0
.end method
