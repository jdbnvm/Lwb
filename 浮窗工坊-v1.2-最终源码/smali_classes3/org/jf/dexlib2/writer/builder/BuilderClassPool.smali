.class public Lorg/jf/dexlib2/writer/builder/BuilderClassPool;
.super Lorg/jf/dexlib2/writer/builder/BaseBuilderPool;
.source "BuilderClassPool.java"

# interfaces
.implements Lorg/jf/dexlib2/writer/ClassSection;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lorg/jf/dexlib2/writer/builder/BaseBuilderPool;",
        "Lorg/jf/dexlib2/writer/ClassSection<",
        "Lorg/jf/dexlib2/writer/builder/BuilderStringReference;",
        "Lorg/jf/dexlib2/writer/builder/BuilderTypeReference;",
        "Lorg/jf/dexlib2/writer/builder/BuilderTypeList;",
        "Lorg/jf/dexlib2/writer/builder/BuilderClassDef;",
        "Lorg/jf/dexlib2/writer/builder/BuilderField;",
        "Lorg/jf/dexlib2/writer/builder/BuilderMethod;",
        "Lorg/jf/dexlib2/writer/builder/BuilderAnnotationSet;",
        "Lorg/jf/dexlib2/writer/builder/BuilderEncodedValues$BuilderArrayEncodedValue;",
        ">;"
    }
.end annotation


# static fields
.field private static final GET_INITIAL_VALUE:Ljava/util/function/Function;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/function/Function<",
            "Lorg/jf/dexlib2/writer/builder/BuilderField;",
            "Lorg/jf/dexlib2/writer/builder/BuilderEncodedValues$BuilderEncodedValue;",
            ">;"
        }
    .end annotation
.end field

.field private static final HAS_INITIALIZER:Ljava/util/function/Predicate;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/function/Predicate<",
            "Lorg/jf/dexlib2/iface/Field;",
            ">;"
        }
    .end annotation
.end field

.field private static final HAS_PARAMETER_ANNOTATIONS:Ljava/util/function/Predicate;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/function/Predicate<",
            "Lorg/jf/dexlib2/writer/builder/BuilderMethodParameter;",
            ">;"
        }
    .end annotation
.end field

.field private static final PARAMETER_ANNOTATIONS:Ljava/util/function/Function;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/function/Function<",
            "Lorg/jf/dexlib2/writer/builder/BuilderMethodParameter;",
            "Lorg/jf/dexlib2/writer/builder/BuilderAnnotationSet;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private final internedItems:Ljava/util/concurrent/ConcurrentMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ConcurrentMap<",
            "Ljava/lang/String;",
            "Lorg/jf/dexlib2/writer/builder/BuilderClassDef;",
            ">;"
        }
    .end annotation
.end field

.field private sortedClasses:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/jf/dexlib2/writer/builder/BuilderClassDef;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 153
    new-instance v0, Lorg/jf/dexlib2/writer/builder/BuilderClassPool$2;

    invoke-direct {v0}, Lorg/jf/dexlib2/writer/builder/BuilderClassPool$2;-><init>()V

    sput-object v0, Lorg/jf/dexlib2/writer/builder/BuilderClassPool;->HAS_INITIALIZER:Ljava/util/function/Predicate;

    .line 161
    new-instance v0, Lorg/jf/dexlib2/writer/builder/BuilderClassPool$3;

    invoke-direct {v0}, Lorg/jf/dexlib2/writer/builder/BuilderClassPool$3;-><init>()V

    sput-object v0, Lorg/jf/dexlib2/writer/builder/BuilderClassPool;->GET_INITIAL_VALUE:Ljava/util/function/Function;

    .line 264
    new-instance v0, Lorg/jf/dexlib2/writer/builder/BuilderClassPool$4;

    invoke-direct {v0}, Lorg/jf/dexlib2/writer/builder/BuilderClassPool$4;-><init>()V

    sput-object v0, Lorg/jf/dexlib2/writer/builder/BuilderClassPool;->HAS_PARAMETER_ANNOTATIONS:Ljava/util/function/Predicate;

    .line 272
    new-instance v0, Lorg/jf/dexlib2/writer/builder/BuilderClassPool$5;

    invoke-direct {v0}, Lorg/jf/dexlib2/writer/builder/BuilderClassPool$5;-><init>()V

    sput-object v0, Lorg/jf/dexlib2/writer/builder/BuilderClassPool;->PARAMETER_ANNOTATIONS:Ljava/util/function/Function;

    return-void
.end method

.method public constructor <init>(Lorg/jf/dexlib2/writer/builder/DexBuilder;)V
    .locals 0

    .line 75
    invoke-direct {p0, p1}, Lorg/jf/dexlib2/writer/builder/BaseBuilderPool;-><init>(Lorg/jf/dexlib2/writer/builder/DexBuilder;)V

    .line 70
    new-instance p1, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {p1}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object p1, p0, Lorg/jf/dexlib2/writer/builder/BuilderClassPool;->internedItems:Ljava/util/concurrent/ConcurrentMap;

    const/4 p1, 0x0

    .line 87
    iput-object p1, p0, Lorg/jf/dexlib2/writer/builder/BuilderClassPool;->sortedClasses:Ljava/util/List;

    return-void
.end method

.method static synthetic access$000()Ljava/util/function/Function;
    .locals 1

    .line 67
    sget-object v0, Lorg/jf/dexlib2/writer/builder/BuilderClassPool;->PARAMETER_ANNOTATIONS:Ljava/util/function/Function;

    return-object v0
.end method

.method private checkStringReference(Lorg/jf/dexlib2/iface/reference/StringReference;)Lorg/jf/dexlib2/writer/builder/BuilderStringReference;
    .locals 0

    if-nez p1, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 404
    :cond_0
    :try_start_0
    check-cast p1, Lorg/jf/dexlib2/writer/builder/BuilderStringReference;
    :try_end_0
    .catch Ljava/lang/ClassCastException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p1

    .line 406
    :catch_0
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "Only StringReference instances returned by DexBuilder.internStringReference or DexBuilder.internNullableStringReference may be used."

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private checkTypeReference(Lorg/jf/dexlib2/iface/reference/TypeReference;)Lorg/jf/dexlib2/writer/builder/BuilderTypeReference;
    .locals 0

    if-nez p1, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 417
    :cond_0
    :try_start_0
    check-cast p1, Lorg/jf/dexlib2/writer/builder/BuilderTypeReference;
    :try_end_0
    .catch Ljava/lang/ClassCastException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p1

    .line 419
    :catch_0
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "Only TypeReference instances returned by DexBuilder.internTypeReference or DexBuilder.internNullableTypeReference may be used."

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method


# virtual methods
.method public bridge synthetic getAccessFlags(Ljava/lang/Object;)I
    .locals 0

    .line 67
    check-cast p1, Lorg/jf/dexlib2/writer/builder/BuilderClassDef;

    invoke-virtual {p0, p1}, Lorg/jf/dexlib2/writer/builder/BuilderClassPool;->getAccessFlags(Lorg/jf/dexlib2/writer/builder/BuilderClassDef;)I

    move-result p0

    return p0
.end method

.method public getAccessFlags(Lorg/jf/dexlib2/writer/builder/BuilderClassDef;)I
    .locals 0

    .line 132
    iget p0, p1, Lorg/jf/dexlib2/writer/builder/BuilderClassDef;->accessFlags:I

    return p0
.end method

.method public bridge synthetic getAnnotationDirectoryOffset(Ljava/lang/Object;)I
    .locals 0

    .line 67
    check-cast p1, Lorg/jf/dexlib2/writer/builder/BuilderClassDef;

    invoke-virtual {p0, p1}, Lorg/jf/dexlib2/writer/builder/BuilderClassPool;->getAnnotationDirectoryOffset(Lorg/jf/dexlib2/writer/builder/BuilderClassDef;)I

    move-result p0

    return p0
.end method

.method public getAnnotationDirectoryOffset(Lorg/jf/dexlib2/writer/builder/BuilderClassDef;)I
    .locals 0

    .line 376
    iget p0, p1, Lorg/jf/dexlib2/writer/builder/BuilderClassDef;->annotationDirectoryOffset:I

    return p0
.end method

.method public bridge synthetic getAnnotationSetRefListOffset(Ljava/lang/Object;)I
    .locals 0

    .line 67
    check-cast p1, Lorg/jf/dexlib2/writer/builder/BuilderMethod;

    invoke-virtual {p0, p1}, Lorg/jf/dexlib2/writer/builder/BuilderClassPool;->getAnnotationSetRefListOffset(Lorg/jf/dexlib2/writer/builder/BuilderMethod;)I

    move-result p0

    return p0
.end method

.method public getAnnotationSetRefListOffset(Lorg/jf/dexlib2/writer/builder/BuilderMethod;)I
    .locals 0

    .line 386
    iget p0, p1, Lorg/jf/dexlib2/writer/builder/BuilderMethod;->annotationSetRefListOffset:I

    return p0
.end method

.method public bridge synthetic getClassAnnotations(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 67
    check-cast p1, Lorg/jf/dexlib2/writer/builder/BuilderClassDef;

    invoke-virtual {p0, p1}, Lorg/jf/dexlib2/writer/builder/BuilderClassPool;->getClassAnnotations(Lorg/jf/dexlib2/writer/builder/BuilderClassDef;)Lorg/jf/dexlib2/writer/builder/BuilderAnnotationSet;

    move-result-object p0

    return-object p0
.end method

.method public getClassAnnotations(Lorg/jf/dexlib2/writer/builder/BuilderClassDef;)Lorg/jf/dexlib2/writer/builder/BuilderAnnotationSet;
    .locals 0

    .line 240
    iget-object p0, p1, Lorg/jf/dexlib2/writer/builder/BuilderClassDef;->annotations:Lorg/jf/dexlib2/writer/builder/BuilderAnnotationSet;

    invoke-virtual {p0}, Lorg/jf/dexlib2/writer/builder/BuilderAnnotationSet;->isEmpty()Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 243
    :cond_0
    iget-object p0, p1, Lorg/jf/dexlib2/writer/builder/BuilderClassDef;->annotations:Lorg/jf/dexlib2/writer/builder/BuilderAnnotationSet;

    return-object p0
.end method

.method public bridge synthetic getClassEntryByType(Ljava/lang/CharSequence;)Ljava/util/Map$Entry;
    .locals 0

    .line 67
    check-cast p1, Lorg/jf/dexlib2/writer/builder/BuilderTypeReference;

    invoke-virtual {p0, p1}, Lorg/jf/dexlib2/writer/builder/BuilderClassPool;->getClassEntryByType(Lorg/jf/dexlib2/writer/builder/BuilderTypeReference;)Ljava/util/Map$Entry;

    move-result-object p0

    return-object p0
.end method

.method public getClassEntryByType(Lorg/jf/dexlib2/writer/builder/BuilderTypeReference;)Ljava/util/Map$Entry;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/jf/dexlib2/writer/builder/BuilderTypeReference;",
            ")",
            "Ljava/util/Map$Entry<",
            "+",
            "Lorg/jf/dexlib2/writer/builder/BuilderClassDef;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return-object v0

    .line 104
    :cond_0
    iget-object v1, p0, Lorg/jf/dexlib2/writer/builder/BuilderClassPool;->internedItems:Ljava/util/concurrent/ConcurrentMap;

    invoke-virtual {p1}, Lorg/jf/dexlib2/writer/builder/BuilderTypeReference;->getType()Ljava/lang/String;

    move-result-object p1

    invoke-interface {v1, p1}, Ljava/util/concurrent/ConcurrentMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/jf/dexlib2/writer/builder/BuilderClassDef;

    if-nez p1, :cond_1

    return-object v0

    .line 109
    :cond_1
    new-instance v0, Lorg/jf/dexlib2/writer/builder/BuilderClassPool$1;

    invoke-direct {v0, p0, p1}, Lorg/jf/dexlib2/writer/builder/BuilderClassPool$1;-><init>(Lorg/jf/dexlib2/writer/builder/BuilderClassPool;Lorg/jf/dexlib2/writer/builder/BuilderClassDef;)V

    return-object v0
.end method

.method public bridge synthetic getCodeItemOffset(Ljava/lang/Object;)I
    .locals 0

    .line 67
    check-cast p1, Lorg/jf/dexlib2/writer/builder/BuilderMethod;

    invoke-virtual {p0, p1}, Lorg/jf/dexlib2/writer/builder/BuilderClassPool;->getCodeItemOffset(Lorg/jf/dexlib2/writer/builder/BuilderMethod;)I

    move-result p0

    return p0
.end method

.method public getCodeItemOffset(Lorg/jf/dexlib2/writer/builder/BuilderMethod;)I
    .locals 0

    .line 396
    iget p0, p1, Lorg/jf/dexlib2/writer/builder/BuilderMethod;->codeItemOffset:I

    return p0
.end method

.method public bridge synthetic getDebugItems(Ljava/lang/Object;)Ljava/lang/Iterable;
    .locals 0

    .line 67
    check-cast p1, Lorg/jf/dexlib2/writer/builder/BuilderMethod;

    invoke-virtual {p0, p1}, Lorg/jf/dexlib2/writer/builder/BuilderClassPool;->getDebugItems(Lorg/jf/dexlib2/writer/builder/BuilderMethod;)Ljava/lang/Iterable;

    move-result-object p0

    return-object p0
.end method

.method public getDebugItems(Lorg/jf/dexlib2/writer/builder/BuilderMethod;)Ljava/lang/Iterable;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/jf/dexlib2/writer/builder/BuilderMethod;",
            ")",
            "Ljava/lang/Iterable<",
            "+",
            "Lorg/jf/dexlib2/iface/debug/DebugItem;",
            ">;"
        }
    .end annotation

    .line 307
    invoke-virtual {p1}, Lorg/jf/dexlib2/writer/builder/BuilderMethod;->getImplementation()Lorg/jf/dexlib2/iface/MethodImplementation;

    move-result-object p0

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 311
    :cond_0
    invoke-interface {p0}, Lorg/jf/dexlib2/iface/MethodImplementation;->getDebugItems()Ljava/lang/Iterable;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic getExceptionType(Lorg/jf/dexlib2/iface/ExceptionHandler;)Ljava/lang/CharSequence;
    .locals 0

    .line 67
    invoke-virtual {p0, p1}, Lorg/jf/dexlib2/writer/builder/BuilderClassPool;->getExceptionType(Lorg/jf/dexlib2/iface/ExceptionHandler;)Lorg/jf/dexlib2/writer/builder/BuilderTypeReference;

    move-result-object p0

    return-object p0
.end method

.method public getExceptionType(Lorg/jf/dexlib2/iface/ExceptionHandler;)Lorg/jf/dexlib2/writer/builder/BuilderTypeReference;
    .locals 0

    .line 356
    invoke-interface {p1}, Lorg/jf/dexlib2/iface/ExceptionHandler;->getExceptionTypeReference()Lorg/jf/dexlib2/iface/reference/TypeReference;

    move-result-object p1

    invoke-direct {p0, p1}, Lorg/jf/dexlib2/writer/builder/BuilderClassPool;->checkTypeReference(Lorg/jf/dexlib2/iface/reference/TypeReference;)Lorg/jf/dexlib2/writer/builder/BuilderTypeReference;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic getFieldAccessFlags(Ljava/lang/Object;)I
    .locals 0

    .line 67
    check-cast p1, Lorg/jf/dexlib2/writer/builder/BuilderField;

    invoke-virtual {p0, p1}, Lorg/jf/dexlib2/writer/builder/BuilderClassPool;->getFieldAccessFlags(Lorg/jf/dexlib2/writer/builder/BuilderField;)I

    move-result p0

    return p0
.end method

.method public getFieldAccessFlags(Lorg/jf/dexlib2/writer/builder/BuilderField;)I
    .locals 0

    .line 217
    iget p0, p1, Lorg/jf/dexlib2/writer/builder/BuilderField;->accessFlags:I

    return p0
.end method

.method public bridge synthetic getFieldAnnotations(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 67
    check-cast p1, Lorg/jf/dexlib2/writer/builder/BuilderField;

    invoke-virtual {p0, p1}, Lorg/jf/dexlib2/writer/builder/BuilderClassPool;->getFieldAnnotations(Lorg/jf/dexlib2/writer/builder/BuilderField;)Lorg/jf/dexlib2/writer/builder/BuilderAnnotationSet;

    move-result-object p0

    return-object p0
.end method

.method public getFieldAnnotations(Lorg/jf/dexlib2/writer/builder/BuilderField;)Lorg/jf/dexlib2/writer/builder/BuilderAnnotationSet;
    .locals 0

    .line 249
    iget-object p0, p1, Lorg/jf/dexlib2/writer/builder/BuilderField;->annotations:Lorg/jf/dexlib2/writer/builder/BuilderAnnotationSet;

    invoke-virtual {p0}, Lorg/jf/dexlib2/writer/builder/BuilderAnnotationSet;->isEmpty()Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 252
    :cond_0
    iget-object p0, p1, Lorg/jf/dexlib2/writer/builder/BuilderField;->annotations:Lorg/jf/dexlib2/writer/builder/BuilderAnnotationSet;

    return-object p0
.end method

.method public bridge synthetic getFieldHiddenApiRestrictions(Ljava/lang/Object;)Ljava/util/Set;
    .locals 0

    .line 67
    check-cast p1, Lorg/jf/dexlib2/writer/builder/BuilderField;

    invoke-virtual {p0, p1}, Lorg/jf/dexlib2/writer/builder/BuilderClassPool;->getFieldHiddenApiRestrictions(Lorg/jf/dexlib2/writer/builder/BuilderField;)Ljava/util/Set;

    move-result-object p0

    return-object p0
.end method

.method public getFieldHiddenApiRestrictions(Lorg/jf/dexlib2/writer/builder/BuilderField;)Ljava/util/Set;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/jf/dexlib2/writer/builder/BuilderField;",
            ")",
            "Ljava/util/Set<",
            "Lorg/jf/dexlib2/HiddenApiRestriction;",
            ">;"
        }
    .end annotation

    .line 228
    invoke-virtual {p1}, Lorg/jf/dexlib2/writer/builder/BuilderField;->getHiddenApiRestrictions()Ljava/util/Set;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic getInstructions(Ljava/lang/Object;)Ljava/lang/Iterable;
    .locals 0

    .line 67
    check-cast p1, Lorg/jf/dexlib2/writer/builder/BuilderMethod;

    invoke-virtual {p0, p1}, Lorg/jf/dexlib2/writer/builder/BuilderClassPool;->getInstructions(Lorg/jf/dexlib2/writer/builder/BuilderMethod;)Ljava/lang/Iterable;

    move-result-object p0

    return-object p0
.end method

.method public getInstructions(Lorg/jf/dexlib2/writer/builder/BuilderMethod;)Ljava/lang/Iterable;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/jf/dexlib2/writer/builder/BuilderMethod;",
            ")",
            "Ljava/lang/Iterable<",
            "+",
            "Lorg/jf/dexlib2/iface/instruction/Instruction;",
            ">;"
        }
    .end annotation

    .line 336
    invoke-virtual {p1}, Lorg/jf/dexlib2/writer/builder/BuilderMethod;->getImplementation()Lorg/jf/dexlib2/iface/MethodImplementation;

    move-result-object p0

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 340
    :cond_0
    invoke-interface {p0}, Lorg/jf/dexlib2/iface/MethodImplementation;->getInstructions()Ljava/lang/Iterable;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic getInterfaces(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 67
    check-cast p1, Lorg/jf/dexlib2/writer/builder/BuilderClassDef;

    invoke-virtual {p0, p1}, Lorg/jf/dexlib2/writer/builder/BuilderClassPool;->getInterfaces(Lorg/jf/dexlib2/writer/builder/BuilderClassDef;)Lorg/jf/dexlib2/writer/builder/BuilderTypeList;

    move-result-object p0

    return-object p0
.end method

.method public getInterfaces(Lorg/jf/dexlib2/writer/builder/BuilderClassDef;)Lorg/jf/dexlib2/writer/builder/BuilderTypeList;
    .locals 0

    .line 144
    iget-object p0, p1, Lorg/jf/dexlib2/writer/builder/BuilderClassDef;->interfaces:Lorg/jf/dexlib2/writer/builder/BuilderTypeList;

    return-object p0
.end method

.method public getItemCount()I
    .locals 0

    .line 494
    iget-object p0, p0, Lorg/jf/dexlib2/writer/builder/BuilderClassPool;->internedItems:Ljava/util/concurrent/ConcurrentMap;

    invoke-interface {p0}, Ljava/util/concurrent/ConcurrentMap;->size()I

    move-result p0

    return p0
.end method

.method public bridge synthetic getItemIndex(Ljava/lang/Object;)I
    .locals 0

    .line 67
    check-cast p1, Lorg/jf/dexlib2/writer/builder/BuilderClassDef;

    invoke-virtual {p0, p1}, Lorg/jf/dexlib2/writer/builder/BuilderClassPool;->getItemIndex(Lorg/jf/dexlib2/writer/builder/BuilderClassDef;)I

    move-result p0

    return p0
.end method

.method public getItemIndex(Lorg/jf/dexlib2/writer/builder/BuilderClassDef;)I
    .locals 0

    .line 473
    iget p0, p1, Lorg/jf/dexlib2/writer/builder/BuilderClassDef;->classDefIndex:I

    return p0
.end method

.method public getItems()Ljava/util/Collection;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Collection<",
            "+",
            "Ljava/util/Map$Entry<",
            "+",
            "Lorg/jf/dexlib2/writer/builder/BuilderClassDef;",
            "Ljava/lang/Integer;",
            ">;>;"
        }
    .end annotation

    .line 479
    new-instance v0, Lorg/jf/dexlib2/writer/builder/BuilderClassPool$8;

    iget-object v1, p0, Lorg/jf/dexlib2/writer/builder/BuilderClassPool;->internedItems:Ljava/util/concurrent/ConcurrentMap;

    invoke-interface {v1}, Ljava/util/concurrent/ConcurrentMap;->values()Ljava/util/Collection;

    move-result-object v1

    invoke-direct {v0, p0, v1}, Lorg/jf/dexlib2/writer/builder/BuilderClassPool$8;-><init>(Lorg/jf/dexlib2/writer/builder/BuilderClassPool;Ljava/util/Collection;)V

    return-object v0
.end method

.method public bridge synthetic getMethodAccessFlags(Ljava/lang/Object;)I
    .locals 0

    .line 67
    check-cast p1, Lorg/jf/dexlib2/writer/builder/BuilderMethod;

    invoke-virtual {p0, p1}, Lorg/jf/dexlib2/writer/builder/BuilderClassPool;->getMethodAccessFlags(Lorg/jf/dexlib2/writer/builder/BuilderMethod;)I

    move-result p0

    return p0
.end method

.method public getMethodAccessFlags(Lorg/jf/dexlib2/writer/builder/BuilderMethod;)I
    .locals 0

    .line 222
    iget p0, p1, Lorg/jf/dexlib2/writer/builder/BuilderMethod;->accessFlags:I

    return p0
.end method

.method public bridge synthetic getMethodAnnotations(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 67
    check-cast p1, Lorg/jf/dexlib2/writer/builder/BuilderMethod;

    invoke-virtual {p0, p1}, Lorg/jf/dexlib2/writer/builder/BuilderClassPool;->getMethodAnnotations(Lorg/jf/dexlib2/writer/builder/BuilderMethod;)Lorg/jf/dexlib2/writer/builder/BuilderAnnotationSet;

    move-result-object p0

    return-object p0
.end method

.method public getMethodAnnotations(Lorg/jf/dexlib2/writer/builder/BuilderMethod;)Lorg/jf/dexlib2/writer/builder/BuilderAnnotationSet;
    .locals 0

    .line 258
    iget-object p0, p1, Lorg/jf/dexlib2/writer/builder/BuilderMethod;->annotations:Lorg/jf/dexlib2/writer/builder/BuilderAnnotationSet;

    invoke-virtual {p0}, Lorg/jf/dexlib2/writer/builder/BuilderAnnotationSet;->isEmpty()Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 261
    :cond_0
    iget-object p0, p1, Lorg/jf/dexlib2/writer/builder/BuilderMethod;->annotations:Lorg/jf/dexlib2/writer/builder/BuilderAnnotationSet;

    return-object p0
.end method

.method public bridge synthetic getMethodHiddenApiRestrictions(Ljava/lang/Object;)Ljava/util/Set;
    .locals 0

    .line 67
    check-cast p1, Lorg/jf/dexlib2/writer/builder/BuilderMethod;

    invoke-virtual {p0, p1}, Lorg/jf/dexlib2/writer/builder/BuilderClassPool;->getMethodHiddenApiRestrictions(Lorg/jf/dexlib2/writer/builder/BuilderMethod;)Ljava/util/Set;

    move-result-object p0

    return-object p0
.end method

.method public getMethodHiddenApiRestrictions(Lorg/jf/dexlib2/writer/builder/BuilderMethod;)Ljava/util/Set;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/jf/dexlib2/writer/builder/BuilderMethod;",
            ")",
            "Ljava/util/Set<",
            "Lorg/jf/dexlib2/HiddenApiRestriction;",
            ">;"
        }
    .end annotation

    .line 234
    invoke-virtual {p1}, Lorg/jf/dexlib2/writer/builder/BuilderMethod;->getHiddenApiRestrictions()Ljava/util/Set;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic getParameterAnnotations(Ljava/lang/Object;)Ljava/util/List;
    .locals 0

    .line 67
    check-cast p1, Lorg/jf/dexlib2/writer/builder/BuilderMethod;

    invoke-virtual {p0, p1}, Lorg/jf/dexlib2/writer/builder/BuilderClassPool;->getParameterAnnotations(Lorg/jf/dexlib2/writer/builder/BuilderMethod;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public getParameterAnnotations(Lorg/jf/dexlib2/writer/builder/BuilderMethod;)Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/jf/dexlib2/writer/builder/BuilderMethod;",
            ")",
            "Ljava/util/List<",
            "+",
            "Lorg/jf/dexlib2/writer/builder/BuilderAnnotationSet;",
            ">;"
        }
    .end annotation

    .line 284
    invoke-virtual {p1}, Lorg/jf/dexlib2/writer/builder/BuilderMethod;->getParameters()Ljava/util/List;

    move-result-object p1

    .line 286
    sget-object v0, Lorg/jf/dexlib2/writer/builder/BuilderClassPool;->HAS_PARAMETER_ANNOTATIONS:Ljava/util/function/Predicate;

    invoke-static {p1, v0}, Lorg/jf/util/collection/Iterables;->any(Ljava/lang/Iterable;Ljava/util/function/Predicate;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 289
    new-instance v0, Lorg/jf/dexlib2/writer/builder/BuilderClassPool$6;

    invoke-direct {v0, p0, p1}, Lorg/jf/dexlib2/writer/builder/BuilderClassPool$6;-><init>(Lorg/jf/dexlib2/writer/builder/BuilderClassPool;Ljava/util/List;)V

    return-object v0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public bridge synthetic getParameterNames(Ljava/lang/Object;)Ljava/lang/Iterable;
    .locals 0

    .line 67
    check-cast p1, Lorg/jf/dexlib2/writer/builder/BuilderMethod;

    invoke-virtual {p0, p1}, Lorg/jf/dexlib2/writer/builder/BuilderClassPool;->getParameterNames(Lorg/jf/dexlib2/writer/builder/BuilderMethod;)Ljava/lang/Iterable;

    move-result-object p0

    return-object p0
.end method

.method public getParameterNames(Lorg/jf/dexlib2/writer/builder/BuilderMethod;)Ljava/lang/Iterable;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/jf/dexlib2/writer/builder/BuilderMethod;",
            ")",
            "Ljava/lang/Iterable<",
            "+",
            "Lorg/jf/dexlib2/writer/builder/BuilderStringReference;",
            ">;"
        }
    .end annotation

    .line 317
    invoke-virtual {p1}, Lorg/jf/dexlib2/writer/builder/BuilderMethod;->getParameters()Ljava/util/List;

    move-result-object p1

    new-instance v0, Lorg/jf/dexlib2/writer/builder/BuilderClassPool$7;

    invoke-direct {v0, p0}, Lorg/jf/dexlib2/writer/builder/BuilderClassPool$7;-><init>(Lorg/jf/dexlib2/writer/builder/BuilderClassPool;)V

    invoke-static {p1, v0}, Lorg/jf/util/collection/Iterables;->transform(Ljava/lang/Iterable;Ljava/util/function/Function;)Ljava/lang/Iterable;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic getRegisterCount(Ljava/lang/Object;)I
    .locals 0

    .line 67
    check-cast p1, Lorg/jf/dexlib2/writer/builder/BuilderMethod;

    invoke-virtual {p0, p1}, Lorg/jf/dexlib2/writer/builder/BuilderClassPool;->getRegisterCount(Lorg/jf/dexlib2/writer/builder/BuilderMethod;)I

    move-result p0

    return p0
.end method

.method public getRegisterCount(Lorg/jf/dexlib2/writer/builder/BuilderMethod;)I
    .locals 0

    .line 326
    invoke-virtual {p1}, Lorg/jf/dexlib2/writer/builder/BuilderMethod;->getImplementation()Lorg/jf/dexlib2/iface/MethodImplementation;

    move-result-object p0

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return p0

    .line 330
    :cond_0
    invoke-interface {p0}, Lorg/jf/dexlib2/iface/MethodImplementation;->getRegisterCount()I

    move-result p0

    return p0
.end method

.method public getSortedClasses()Ljava/util/Collection;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Collection<",
            "+",
            "Lorg/jf/dexlib2/writer/builder/BuilderClassDef;",
            ">;"
        }
    .end annotation

    .line 91
    iget-object v0, p0, Lorg/jf/dexlib2/writer/builder/BuilderClassPool;->sortedClasses:Ljava/util/List;

    if-nez v0, :cond_0

    .line 92
    iget-object v0, p0, Lorg/jf/dexlib2/writer/builder/BuilderClassPool;->internedItems:Ljava/util/concurrent/ConcurrentMap;

    invoke-interface {v0}, Ljava/util/concurrent/ConcurrentMap;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-static {v0}, Lorg/jf/util/collection/ListUtil;->sortedCopy(Ljava/util/Collection;)Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lorg/jf/dexlib2/writer/builder/BuilderClassPool;->sortedClasses:Ljava/util/List;

    :cond_0
    return-object v0
.end method

.method public bridge synthetic getSortedDirectMethods(Ljava/lang/Object;)Ljava/util/Collection;
    .locals 0

    .line 67
    check-cast p1, Lorg/jf/dexlib2/writer/builder/BuilderClassDef;

    invoke-virtual {p0, p1}, Lorg/jf/dexlib2/writer/builder/BuilderClassPool;->getSortedDirectMethods(Lorg/jf/dexlib2/writer/builder/BuilderClassDef;)Ljava/util/Collection;

    move-result-object p0

    return-object p0
.end method

.method public getSortedDirectMethods(Lorg/jf/dexlib2/writer/builder/BuilderClassDef;)Ljava/util/Collection;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/jf/dexlib2/writer/builder/BuilderClassDef;",
            ")",
            "Ljava/util/Collection<",
            "+",
            "Lorg/jf/dexlib2/writer/builder/BuilderMethod;",
            ">;"
        }
    .end annotation

    .line 200
    invoke-virtual {p1}, Lorg/jf/dexlib2/writer/builder/BuilderClassDef;->getDirectMethods()Ljava/util/Set;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic getSortedFields(Ljava/lang/Object;)Ljava/util/Collection;
    .locals 0

    .line 67
    check-cast p1, Lorg/jf/dexlib2/writer/builder/BuilderClassDef;

    invoke-virtual {p0, p1}, Lorg/jf/dexlib2/writer/builder/BuilderClassPool;->getSortedFields(Lorg/jf/dexlib2/writer/builder/BuilderClassDef;)Ljava/util/Collection;

    move-result-object p0

    return-object p0
.end method

.method public getSortedFields(Lorg/jf/dexlib2/writer/builder/BuilderClassDef;)Ljava/util/Collection;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/jf/dexlib2/writer/builder/BuilderClassDef;",
            ")",
            "Ljava/util/Collection<",
            "+",
            "Lorg/jf/dexlib2/writer/builder/BuilderField;",
            ">;"
        }
    .end annotation

    .line 194
    invoke-virtual {p1}, Lorg/jf/dexlib2/writer/builder/BuilderClassDef;->getFields()Ljava/util/Collection;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic getSortedInstanceFields(Ljava/lang/Object;)Ljava/util/Collection;
    .locals 0

    .line 67
    check-cast p1, Lorg/jf/dexlib2/writer/builder/BuilderClassDef;

    invoke-virtual {p0, p1}, Lorg/jf/dexlib2/writer/builder/BuilderClassPool;->getSortedInstanceFields(Lorg/jf/dexlib2/writer/builder/BuilderClassDef;)Ljava/util/Collection;

    move-result-object p0

    return-object p0
.end method

.method public getSortedInstanceFields(Lorg/jf/dexlib2/writer/builder/BuilderClassDef;)Ljava/util/Collection;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/jf/dexlib2/writer/builder/BuilderClassDef;",
            ")",
            "Ljava/util/Collection<",
            "+",
            "Lorg/jf/dexlib2/writer/builder/BuilderField;",
            ">;"
        }
    .end annotation

    .line 188
    invoke-virtual {p1}, Lorg/jf/dexlib2/writer/builder/BuilderClassDef;->getInstanceFields()Ljava/util/Set;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic getSortedMethods(Ljava/lang/Object;)Ljava/util/Collection;
    .locals 0

    .line 67
    check-cast p1, Lorg/jf/dexlib2/writer/builder/BuilderClassDef;

    invoke-virtual {p0, p1}, Lorg/jf/dexlib2/writer/builder/BuilderClassPool;->getSortedMethods(Lorg/jf/dexlib2/writer/builder/BuilderClassDef;)Ljava/util/Collection;

    move-result-object p0

    return-object p0
.end method

.method public getSortedMethods(Lorg/jf/dexlib2/writer/builder/BuilderClassDef;)Ljava/util/Collection;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/jf/dexlib2/writer/builder/BuilderClassDef;",
            ")",
            "Ljava/util/Collection<",
            "+",
            "Lorg/jf/dexlib2/writer/builder/BuilderMethod;",
            ">;"
        }
    .end annotation

    .line 212
    invoke-virtual {p1}, Lorg/jf/dexlib2/writer/builder/BuilderClassDef;->getMethods()Ljava/util/Collection;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic getSortedStaticFields(Ljava/lang/Object;)Ljava/util/Collection;
    .locals 0

    .line 67
    check-cast p1, Lorg/jf/dexlib2/writer/builder/BuilderClassDef;

    invoke-virtual {p0, p1}, Lorg/jf/dexlib2/writer/builder/BuilderClassPool;->getSortedStaticFields(Lorg/jf/dexlib2/writer/builder/BuilderClassDef;)Ljava/util/Collection;

    move-result-object p0

    return-object p0
.end method

.method public getSortedStaticFields(Lorg/jf/dexlib2/writer/builder/BuilderClassDef;)Ljava/util/Collection;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/jf/dexlib2/writer/builder/BuilderClassDef;",
            ")",
            "Ljava/util/Collection<",
            "+",
            "Lorg/jf/dexlib2/writer/builder/BuilderField;",
            ">;"
        }
    .end annotation

    .line 182
    invoke-virtual {p1}, Lorg/jf/dexlib2/writer/builder/BuilderClassDef;->getStaticFields()Ljava/util/Set;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic getSortedVirtualMethods(Ljava/lang/Object;)Ljava/util/Collection;
    .locals 0

    .line 67
    check-cast p1, Lorg/jf/dexlib2/writer/builder/BuilderClassDef;

    invoke-virtual {p0, p1}, Lorg/jf/dexlib2/writer/builder/BuilderClassPool;->getSortedVirtualMethods(Lorg/jf/dexlib2/writer/builder/BuilderClassDef;)Ljava/util/Collection;

    move-result-object p0

    return-object p0
.end method

.method public getSortedVirtualMethods(Lorg/jf/dexlib2/writer/builder/BuilderClassDef;)Ljava/util/Collection;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/jf/dexlib2/writer/builder/BuilderClassDef;",
            ")",
            "Ljava/util/Collection<",
            "+",
            "Lorg/jf/dexlib2/writer/builder/BuilderMethod;",
            ">;"
        }
    .end annotation

    .line 206
    invoke-virtual {p1}, Lorg/jf/dexlib2/writer/builder/BuilderClassDef;->getVirtualMethods()Ljava/util/Set;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic getSourceFile(Ljava/lang/Object;)Ljava/lang/CharSequence;
    .locals 0

    .line 67
    check-cast p1, Lorg/jf/dexlib2/writer/builder/BuilderClassDef;

    invoke-virtual {p0, p1}, Lorg/jf/dexlib2/writer/builder/BuilderClassPool;->getSourceFile(Lorg/jf/dexlib2/writer/builder/BuilderClassDef;)Lorg/jf/dexlib2/writer/builder/BuilderStringReference;

    move-result-object p0

    return-object p0
.end method

.method public getSourceFile(Lorg/jf/dexlib2/writer/builder/BuilderClassDef;)Lorg/jf/dexlib2/writer/builder/BuilderStringReference;
    .locals 0

    .line 150
    iget-object p0, p1, Lorg/jf/dexlib2/writer/builder/BuilderClassDef;->sourceFile:Lorg/jf/dexlib2/writer/builder/BuilderStringReference;

    return-object p0
.end method

.method public bridge synthetic getStaticInitializers(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 67
    check-cast p1, Lorg/jf/dexlib2/writer/builder/BuilderClassDef;

    invoke-virtual {p0, p1}, Lorg/jf/dexlib2/writer/builder/BuilderClassPool;->getStaticInitializers(Lorg/jf/dexlib2/writer/builder/BuilderClassDef;)Lorg/jf/dexlib2/writer/builder/BuilderEncodedValues$BuilderArrayEncodedValue;

    move-result-object p0

    return-object p0
.end method

.method public getStaticInitializers(Lorg/jf/dexlib2/writer/builder/BuilderClassDef;)Lorg/jf/dexlib2/writer/builder/BuilderEncodedValues$BuilderArrayEncodedValue;
    .locals 0

    .line 176
    iget-object p0, p1, Lorg/jf/dexlib2/writer/builder/BuilderClassDef;->staticInitializers:Lorg/jf/dexlib2/writer/builder/BuilderEncodedValues$BuilderArrayEncodedValue;

    return-object p0
.end method

.method public bridge synthetic getSuperclass(Ljava/lang/Object;)Ljava/lang/CharSequence;
    .locals 0

    .line 67
    check-cast p1, Lorg/jf/dexlib2/writer/builder/BuilderClassDef;

    invoke-virtual {p0, p1}, Lorg/jf/dexlib2/writer/builder/BuilderClassPool;->getSuperclass(Lorg/jf/dexlib2/writer/builder/BuilderClassDef;)Lorg/jf/dexlib2/writer/builder/BuilderTypeReference;

    move-result-object p0

    return-object p0
.end method

.method public getSuperclass(Lorg/jf/dexlib2/writer/builder/BuilderClassDef;)Lorg/jf/dexlib2/writer/builder/BuilderTypeReference;
    .locals 0

    .line 138
    iget-object p0, p1, Lorg/jf/dexlib2/writer/builder/BuilderClassDef;->superclass:Lorg/jf/dexlib2/writer/builder/BuilderTypeReference;

    return-object p0
.end method

.method public bridge synthetic getTryBlocks(Ljava/lang/Object;)Ljava/util/List;
    .locals 0

    .line 67
    check-cast p1, Lorg/jf/dexlib2/writer/builder/BuilderMethod;

    invoke-virtual {p0, p1}, Lorg/jf/dexlib2/writer/builder/BuilderClassPool;->getTryBlocks(Lorg/jf/dexlib2/writer/builder/BuilderMethod;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public getTryBlocks(Lorg/jf/dexlib2/writer/builder/BuilderMethod;)Ljava/util/List;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/jf/dexlib2/writer/builder/BuilderMethod;",
            ")",
            "Ljava/util/List<",
            "+",
            "Lorg/jf/dexlib2/iface/TryBlock<",
            "+",
            "Lorg/jf/dexlib2/iface/ExceptionHandler;",
            ">;>;"
        }
    .end annotation

    .line 346
    invoke-virtual {p1}, Lorg/jf/dexlib2/writer/builder/BuilderMethod;->getImplementation()Lorg/jf/dexlib2/iface/MethodImplementation;

    move-result-object p0

    if-nez p0, :cond_0

    .line 348
    invoke-static {}, Lorg/jf/util/collection/EmptyList;->of()Lorg/jf/util/collection/EmptyList;

    move-result-object p0

    return-object p0

    .line 350
    :cond_0
    invoke-interface {p0}, Lorg/jf/dexlib2/iface/MethodImplementation;->getTryBlocks()Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic getType(Ljava/lang/Object;)Ljava/lang/CharSequence;
    .locals 0

    .line 67
    check-cast p1, Lorg/jf/dexlib2/writer/builder/BuilderClassDef;

    invoke-virtual {p0, p1}, Lorg/jf/dexlib2/writer/builder/BuilderClassPool;->getType(Lorg/jf/dexlib2/writer/builder/BuilderClassDef;)Lorg/jf/dexlib2/writer/builder/BuilderTypeReference;

    move-result-object p0

    return-object p0
.end method

.method public getType(Lorg/jf/dexlib2/writer/builder/BuilderClassDef;)Lorg/jf/dexlib2/writer/builder/BuilderTypeReference;
    .locals 0

    .line 127
    iget-object p0, p1, Lorg/jf/dexlib2/writer/builder/BuilderClassDef;->type:Lorg/jf/dexlib2/writer/builder/BuilderTypeReference;

    return-object p0
.end method

.method internClass(Lorg/jf/dexlib2/writer/builder/BuilderClassDef;)Lorg/jf/dexlib2/writer/builder/BuilderClassDef;
    .locals 1

    .line 80
    iget-object p0, p0, Lorg/jf/dexlib2/writer/builder/BuilderClassPool;->internedItems:Ljava/util/concurrent/ConcurrentMap;

    invoke-virtual {p1}, Lorg/jf/dexlib2/writer/builder/BuilderClassDef;->getType()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p0, v0, p1}, Ljava/util/concurrent/ConcurrentMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lorg/jf/dexlib2/writer/builder/BuilderClassDef;

    if-nez p0, :cond_0

    return-object p1

    .line 82
    :cond_0
    new-instance p0, Lorg/jf/util/ExceptionWithContext;

    invoke-virtual {p1}, Lorg/jf/dexlib2/writer/builder/BuilderClassDef;->getType()Ljava/lang/String;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    const-string v0, "Class %s has already been interned"

    invoke-direct {p0, v0, p1}, Lorg/jf/util/ExceptionWithContext;-><init>(Ljava/lang/String;[Ljava/lang/Object;)V

    throw p0
.end method

.method public bridge synthetic makeMutableMethodImplementation(Ljava/lang/Object;)Lorg/jf/dexlib2/builder/MutableMethodImplementation;
    .locals 0

    .line 67
    check-cast p1, Lorg/jf/dexlib2/writer/builder/BuilderMethod;

    invoke-virtual {p0, p1}, Lorg/jf/dexlib2/writer/builder/BuilderClassPool;->makeMutableMethodImplementation(Lorg/jf/dexlib2/writer/builder/BuilderMethod;)Lorg/jf/dexlib2/builder/MutableMethodImplementation;

    move-result-object p0

    return-object p0
.end method

.method public makeMutableMethodImplementation(Lorg/jf/dexlib2/writer/builder/BuilderMethod;)Lorg/jf/dexlib2/builder/MutableMethodImplementation;
    .locals 0

    .line 362
    invoke-virtual {p1}, Lorg/jf/dexlib2/writer/builder/BuilderMethod;->getImplementation()Lorg/jf/dexlib2/iface/MethodImplementation;

    move-result-object p0

    .line 363
    instance-of p1, p0, Lorg/jf/dexlib2/builder/MutableMethodImplementation;

    if-eqz p1, :cond_0

    .line 364
    check-cast p0, Lorg/jf/dexlib2/builder/MutableMethodImplementation;

    return-object p0

    .line 366
    :cond_0
    new-instance p1, Lorg/jf/dexlib2/builder/MutableMethodImplementation;

    invoke-direct {p1, p0}, Lorg/jf/dexlib2/builder/MutableMethodImplementation;-><init>(Lorg/jf/dexlib2/iface/MethodImplementation;)V

    return-object p1
.end method

.method public bridge synthetic setAnnotationDirectoryOffset(Ljava/lang/Object;I)V
    .locals 0

    .line 67
    check-cast p1, Lorg/jf/dexlib2/writer/builder/BuilderClassDef;

    invoke-virtual {p0, p1, p2}, Lorg/jf/dexlib2/writer/builder/BuilderClassPool;->setAnnotationDirectoryOffset(Lorg/jf/dexlib2/writer/builder/BuilderClassDef;I)V

    return-void
.end method

.method public setAnnotationDirectoryOffset(Lorg/jf/dexlib2/writer/builder/BuilderClassDef;I)V
    .locals 0

    .line 371
    iput p2, p1, Lorg/jf/dexlib2/writer/builder/BuilderClassDef;->annotationDirectoryOffset:I

    return-void
.end method

.method public bridge synthetic setAnnotationSetRefListOffset(Ljava/lang/Object;I)V
    .locals 0

    .line 67
    check-cast p1, Lorg/jf/dexlib2/writer/builder/BuilderMethod;

    invoke-virtual {p0, p1, p2}, Lorg/jf/dexlib2/writer/builder/BuilderClassPool;->setAnnotationSetRefListOffset(Lorg/jf/dexlib2/writer/builder/BuilderMethod;I)V

    return-void
.end method

.method public setAnnotationSetRefListOffset(Lorg/jf/dexlib2/writer/builder/BuilderMethod;I)V
    .locals 0

    .line 381
    iput p2, p1, Lorg/jf/dexlib2/writer/builder/BuilderMethod;->annotationSetRefListOffset:I

    return-void
.end method

.method public bridge synthetic setCodeItemOffset(Ljava/lang/Object;I)V
    .locals 0

    .line 67
    check-cast p1, Lorg/jf/dexlib2/writer/builder/BuilderMethod;

    invoke-virtual {p0, p1, p2}, Lorg/jf/dexlib2/writer/builder/BuilderClassPool;->setCodeItemOffset(Lorg/jf/dexlib2/writer/builder/BuilderMethod;I)V

    return-void
.end method

.method public setCodeItemOffset(Lorg/jf/dexlib2/writer/builder/BuilderMethod;I)V
    .locals 0

    .line 391
    iput p2, p1, Lorg/jf/dexlib2/writer/builder/BuilderMethod;->codeItemOffset:I

    return-void
.end method

.method public writeDebugItem(Lorg/jf/dexlib2/writer/DebugWriter;Lorg/jf/dexlib2/iface/debug/DebugItem;)V
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/jf/dexlib2/writer/DebugWriter<",
            "Lorg/jf/dexlib2/writer/builder/BuilderStringReference;",
            "Lorg/jf/dexlib2/writer/builder/BuilderTypeReference;",
            ">;",
            "Lorg/jf/dexlib2/iface/debug/DebugItem;",
            ")V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 427
    invoke-interface {p2}, Lorg/jf/dexlib2/iface/debug/DebugItem;->getDebugItemType()I

    move-result v0

    packed-switch v0, :pswitch_data_0

    .line 467
    :pswitch_0
    new-instance p0, Lorg/jf/util/ExceptionWithContext;

    invoke-interface {p2}, Lorg/jf/dexlib2/iface/debug/DebugItem;->getDebugItemType()I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    const-string p2, "Unexpected debug item type: %d"

    invoke-direct {p0, p2, p1}, Lorg/jf/util/ExceptionWithContext;-><init>(Ljava/lang/String;[Ljava/lang/Object;)V

    throw p0

    .line 456
    :pswitch_1
    check-cast p2, Lorg/jf/dexlib2/iface/debug/LineNumber;

    .line 457
    invoke-interface {p2}, Lorg/jf/dexlib2/iface/debug/LineNumber;->getCodeAddress()I

    move-result p0

    invoke-interface {p2}, Lorg/jf/dexlib2/iface/debug/LineNumber;->getLineNumber()I

    move-result p2

    invoke-virtual {p1, p0, p2}, Lorg/jf/dexlib2/writer/DebugWriter;->writeLineNumber(II)V

    return-void

    .line 461
    :pswitch_2
    check-cast p2, Lorg/jf/dexlib2/iface/debug/SetSourceFile;

    .line 462
    invoke-interface {p2}, Lorg/jf/dexlib2/iface/debug/SetSourceFile;->getCodeAddress()I

    move-result v0

    .line 463
    invoke-interface {p2}, Lorg/jf/dexlib2/iface/debug/SetSourceFile;->getSourceFileReference()Lorg/jf/dexlib2/iface/reference/StringReference;

    move-result-object p2

    invoke-direct {p0, p2}, Lorg/jf/dexlib2/writer/builder/BuilderClassPool;->checkStringReference(Lorg/jf/dexlib2/iface/reference/StringReference;)Lorg/jf/dexlib2/writer/builder/BuilderStringReference;

    move-result-object p0

    .line 462
    invoke-virtual {p1, v0, p0}, Lorg/jf/dexlib2/writer/DebugWriter;->writeSetSourceFile(ILjava/lang/CharSequence;)V

    return-void

    .line 452
    :pswitch_3
    invoke-interface {p2}, Lorg/jf/dexlib2/iface/debug/DebugItem;->getCodeAddress()I

    move-result p0

    invoke-virtual {p1, p0}, Lorg/jf/dexlib2/writer/DebugWriter;->writeEpilogueBegin(I)V

    return-void

    .line 448
    :pswitch_4
    invoke-interface {p2}, Lorg/jf/dexlib2/iface/debug/DebugItem;->getCodeAddress()I

    move-result p0

    invoke-virtual {p1, p0}, Lorg/jf/dexlib2/writer/DebugWriter;->writePrologueEnd(I)V

    return-void

    .line 443
    :pswitch_5
    check-cast p2, Lorg/jf/dexlib2/iface/debug/RestartLocal;

    .line 444
    invoke-interface {p2}, Lorg/jf/dexlib2/iface/debug/RestartLocal;->getCodeAddress()I

    move-result p0

    invoke-interface {p2}, Lorg/jf/dexlib2/iface/debug/RestartLocal;->getRegister()I

    move-result p2

    invoke-virtual {p1, p0, p2}, Lorg/jf/dexlib2/writer/DebugWriter;->writeRestartLocal(II)V

    return-void

    .line 438
    :pswitch_6
    check-cast p2, Lorg/jf/dexlib2/iface/debug/EndLocal;

    .line 439
    invoke-interface {p2}, Lorg/jf/dexlib2/iface/debug/EndLocal;->getCodeAddress()I

    move-result p0

    invoke-interface {p2}, Lorg/jf/dexlib2/iface/debug/EndLocal;->getRegister()I

    move-result p2

    invoke-virtual {p1, p0, p2}, Lorg/jf/dexlib2/writer/DebugWriter;->writeEndLocal(II)V

    return-void

    .line 429
    :pswitch_7
    check-cast p2, Lorg/jf/dexlib2/iface/debug/StartLocal;

    .line 430
    invoke-interface {p2}, Lorg/jf/dexlib2/iface/debug/StartLocal;->getCodeAddress()I

    move-result v1

    .line 431
    invoke-interface {p2}, Lorg/jf/dexlib2/iface/debug/StartLocal;->getRegister()I

    move-result v2

    .line 432
    invoke-interface {p2}, Lorg/jf/dexlib2/iface/debug/StartLocal;->getNameReference()Lorg/jf/dexlib2/iface/reference/StringReference;

    move-result-object v0

    invoke-direct {p0, v0}, Lorg/jf/dexlib2/writer/builder/BuilderClassPool;->checkStringReference(Lorg/jf/dexlib2/iface/reference/StringReference;)Lorg/jf/dexlib2/writer/builder/BuilderStringReference;

    move-result-object v3

    .line 433
    invoke-interface {p2}, Lorg/jf/dexlib2/iface/debug/StartLocal;->getTypeReference()Lorg/jf/dexlib2/iface/reference/TypeReference;

    move-result-object v0

    invoke-direct {p0, v0}, Lorg/jf/dexlib2/writer/builder/BuilderClassPool;->checkTypeReference(Lorg/jf/dexlib2/iface/reference/TypeReference;)Lorg/jf/dexlib2/writer/builder/BuilderTypeReference;

    move-result-object v4

    .line 434
    invoke-interface {p2}, Lorg/jf/dexlib2/iface/debug/StartLocal;->getSignatureReference()Lorg/jf/dexlib2/iface/reference/StringReference;

    move-result-object p2

    invoke-direct {p0, p2}, Lorg/jf/dexlib2/writer/builder/BuilderClassPool;->checkStringReference(Lorg/jf/dexlib2/iface/reference/StringReference;)Lorg/jf/dexlib2/writer/builder/BuilderStringReference;

    move-result-object v5

    move-object v0, p1

    .line 430
    invoke-virtual/range {v0 .. v5}, Lorg/jf/dexlib2/writer/DebugWriter;->writeStartLocal(IILjava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;)V

    return-void

    :pswitch_data_0
    .packed-switch 0x3
        :pswitch_7
        :pswitch_0
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
    .end packed-switch
.end method
