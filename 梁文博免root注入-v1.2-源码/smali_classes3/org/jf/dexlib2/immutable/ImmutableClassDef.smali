.class public Lorg/jf/dexlib2/immutable/ImmutableClassDef;
.super Lorg/jf/dexlib2/base/reference/BaseTypeReference;

# interfaces
.implements Lorg/jf/dexlib2/iface/ClassDef;


# static fields
.field private static final CONVERTER:Lorg/jf/util/ImmutableConverter;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/jf/util/ImmutableConverter<",
            "Lorg/jf/dexlib2/immutable/ImmutableClassDef;",
            "Lorg/jf/dexlib2/iface/ClassDef;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field protected final accessFlags:I

.field protected final annotations:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "+",
            "Lorg/jf/dexlib2/immutable/ImmutableAnnotation;",
            ">;"
        }
    .end annotation
.end field

.field protected final directMethods:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "+",
            "Lorg/jf/dexlib2/immutable/ImmutableMethod;",
            ">;"
        }
    .end annotation
.end field

.field protected final instanceFields:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "+",
            "Lorg/jf/dexlib2/immutable/ImmutableField;",
            ">;"
        }
    .end annotation
.end field

.field protected final interfaces:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field protected final sourceFile:Ljava/lang/String;

.field protected final staticFields:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "+",
            "Lorg/jf/dexlib2/immutable/ImmutableField;",
            ">;"
        }
    .end annotation
.end field

.field protected final superclass:Ljava/lang/String;

.field protected final type:Ljava/lang/String;

.field protected final virtualMethods:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "+",
            "Lorg/jf/dexlib2/immutable/ImmutableMethod;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lorg/jf/dexlib2/immutable/ImmutableClassDef$3;

    invoke-direct {v0}, Lorg/jf/dexlib2/immutable/ImmutableClassDef$3;-><init>()V

    sput-object v0, Lorg/jf/dexlib2/immutable/ImmutableClassDef;->CONVERTER:Lorg/jf/util/ImmutableConverter;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;ILjava/lang/String;Ljava/util/Collection;Ljava/lang/String;Ljava/util/Collection;Ljava/lang/Iterable;Ljava/lang/Iterable;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "I",
            "Ljava/lang/String;",
            "Ljava/util/Collection<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            "Ljava/util/Collection<",
            "+",
            "Lorg/jf/dexlib2/iface/Annotation;",
            ">;",
            "Ljava/lang/Iterable<",
            "+",
            "Lorg/jf/dexlib2/iface/Field;",
            ">;",
            "Ljava/lang/Iterable<",
            "+",
            "Lorg/jf/dexlib2/iface/Method;",
            ">;)V"
        }
    .end annotation

    invoke-direct {p0}, Lorg/jf/dexlib2/base/reference/BaseTypeReference;-><init>()V

    if-nez p7, :cond_0

    invoke-static {}, Lorg/jf/util/collection/ListUtil;->of()Ljava/util/ArrayList;

    move-result-object p7

    :cond_0
    if-nez p8, :cond_1

    invoke-static {}, Lorg/jf/util/collection/ListUtil;->of()Ljava/util/ArrayList;

    move-result-object p8

    :cond_1
    iput-object p1, p0, Lorg/jf/dexlib2/immutable/ImmutableClassDef;->type:Ljava/lang/String;

    iput p2, p0, Lorg/jf/dexlib2/immutable/ImmutableClassDef;->accessFlags:I

    iput-object p3, p0, Lorg/jf/dexlib2/immutable/ImmutableClassDef;->superclass:Ljava/lang/String;

    if-nez p4, :cond_2

    invoke-static {}, Lorg/jf/util/collection/ListUtil;->of()Ljava/util/ArrayList;

    move-result-object p1

    goto :goto_0

    :cond_2
    invoke-static {p4}, Lorg/jf/util/collection/ListUtil;->copyOf(Ljava/util/Collection;)Ljava/util/List;

    move-result-object p1

    :goto_0
    iput-object p1, p0, Lorg/jf/dexlib2/immutable/ImmutableClassDef;->interfaces:Ljava/util/List;

    iput-object p5, p0, Lorg/jf/dexlib2/immutable/ImmutableClassDef;->sourceFile:Ljava/lang/String;

    invoke-static {p6}, Lorg/jf/dexlib2/immutable/ImmutableAnnotation;->immutableSetOf(Ljava/lang/Iterable;)Ljava/util/Set;

    move-result-object p1

    iput-object p1, p0, Lorg/jf/dexlib2/immutable/ImmutableClassDef;->annotations:Ljava/util/Set;

    sget-object p1, Lorg/jf/dexlib2/util/FieldUtil;->FIELD_IS_STATIC:Ljava/util/function/Predicate;

    invoke-static {p7, p1}, Lorg/jf/util/collection/Iterables;->filter(Ljava/lang/Iterable;Ljava/util/function/Predicate;)Ljava/lang/Iterable;

    move-result-object p1

    invoke-static {p1}, Lorg/jf/dexlib2/immutable/ImmutableField;->immutableSetOf(Ljava/lang/Iterable;)Ljava/util/Set;

    move-result-object p1

    iput-object p1, p0, Lorg/jf/dexlib2/immutable/ImmutableClassDef;->staticFields:Ljava/util/Set;

    sget-object p1, Lorg/jf/dexlib2/util/FieldUtil;->FIELD_IS_INSTANCE:Ljava/util/function/Predicate;

    invoke-static {p7, p1}, Lorg/jf/util/collection/Iterables;->filter(Ljava/lang/Iterable;Ljava/util/function/Predicate;)Ljava/lang/Iterable;

    move-result-object p1

    invoke-static {p1}, Lorg/jf/dexlib2/immutable/ImmutableField;->immutableSetOf(Ljava/lang/Iterable;)Ljava/util/Set;

    move-result-object p1

    iput-object p1, p0, Lorg/jf/dexlib2/immutable/ImmutableClassDef;->instanceFields:Ljava/util/Set;

    sget-object p1, Lorg/jf/dexlib2/util/MethodUtil;->METHOD_IS_DIRECT:Ljava/util/function/Predicate;

    invoke-static {p8, p1}, Lorg/jf/util/collection/Iterables;->filter(Ljava/lang/Iterable;Ljava/util/function/Predicate;)Ljava/lang/Iterable;

    move-result-object p1

    invoke-static {p1}, Lorg/jf/dexlib2/immutable/ImmutableMethod;->immutableSetOf(Ljava/lang/Iterable;)Ljava/util/Set;

    move-result-object p1

    iput-object p1, p0, Lorg/jf/dexlib2/immutable/ImmutableClassDef;->directMethods:Ljava/util/Set;

    sget-object p1, Lorg/jf/dexlib2/util/MethodUtil;->METHOD_IS_VIRTUAL:Ljava/util/function/Predicate;

    invoke-static {p8, p1}, Lorg/jf/util/collection/Iterables;->filter(Ljava/lang/Iterable;Ljava/util/function/Predicate;)Ljava/lang/Iterable;

    move-result-object p1

    invoke-static {p1}, Lorg/jf/dexlib2/immutable/ImmutableMethod;->immutableSetOf(Ljava/lang/Iterable;)Ljava/util/Set;

    move-result-object p1

    iput-object p1, p0, Lorg/jf/dexlib2/immutable/ImmutableClassDef;->virtualMethods:Ljava/util/Set;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;ILjava/lang/String;Ljava/util/Collection;Ljava/lang/String;Ljava/util/Collection;Ljava/lang/Iterable;Ljava/lang/Iterable;Ljava/lang/Iterable;Ljava/lang/Iterable;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "I",
            "Ljava/lang/String;",
            "Ljava/util/Collection<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            "Ljava/util/Collection<",
            "+",
            "Lorg/jf/dexlib2/iface/Annotation;",
            ">;",
            "Ljava/lang/Iterable<",
            "+",
            "Lorg/jf/dexlib2/iface/Field;",
            ">;",
            "Ljava/lang/Iterable<",
            "+",
            "Lorg/jf/dexlib2/iface/Field;",
            ">;",
            "Ljava/lang/Iterable<",
            "+",
            "Lorg/jf/dexlib2/iface/Method;",
            ">;",
            "Ljava/lang/Iterable<",
            "+",
            "Lorg/jf/dexlib2/iface/Method;",
            ">;)V"
        }
    .end annotation

    invoke-direct {p0}, Lorg/jf/dexlib2/base/reference/BaseTypeReference;-><init>()V

    iput-object p1, p0, Lorg/jf/dexlib2/immutable/ImmutableClassDef;->type:Ljava/lang/String;

    iput p2, p0, Lorg/jf/dexlib2/immutable/ImmutableClassDef;->accessFlags:I

    iput-object p3, p0, Lorg/jf/dexlib2/immutable/ImmutableClassDef;->superclass:Ljava/lang/String;

    if-nez p4, :cond_0

    invoke-static {}, Lorg/jf/util/collection/ListUtil;->of()Ljava/util/ArrayList;

    move-result-object p1

    goto :goto_0

    :cond_0
    invoke-static {p4}, Lorg/jf/util/collection/ListUtil;->copyOf(Ljava/util/Collection;)Ljava/util/List;

    move-result-object p1

    :goto_0
    iput-object p1, p0, Lorg/jf/dexlib2/immutable/ImmutableClassDef;->interfaces:Ljava/util/List;

    iput-object p5, p0, Lorg/jf/dexlib2/immutable/ImmutableClassDef;->sourceFile:Ljava/lang/String;

    invoke-static {p6}, Lorg/jf/dexlib2/immutable/ImmutableAnnotation;->immutableSetOf(Ljava/lang/Iterable;)Ljava/util/Set;

    move-result-object p1

    iput-object p1, p0, Lorg/jf/dexlib2/immutable/ImmutableClassDef;->annotations:Ljava/util/Set;

    invoke-static {p7}, Lorg/jf/dexlib2/immutable/ImmutableField;->immutableSetOf(Ljava/lang/Iterable;)Ljava/util/Set;

    move-result-object p1

    iput-object p1, p0, Lorg/jf/dexlib2/immutable/ImmutableClassDef;->staticFields:Ljava/util/Set;

    invoke-static {p8}, Lorg/jf/dexlib2/immutable/ImmutableField;->immutableSetOf(Ljava/lang/Iterable;)Ljava/util/Set;

    move-result-object p1

    iput-object p1, p0, Lorg/jf/dexlib2/immutable/ImmutableClassDef;->instanceFields:Ljava/util/Set;

    invoke-static {p9}, Lorg/jf/dexlib2/immutable/ImmutableMethod;->immutableSetOf(Ljava/lang/Iterable;)Ljava/util/Set;

    move-result-object p1

    iput-object p1, p0, Lorg/jf/dexlib2/immutable/ImmutableClassDef;->directMethods:Ljava/util/Set;

    invoke-static {p10}, Lorg/jf/dexlib2/immutable/ImmutableMethod;->immutableSetOf(Ljava/lang/Iterable;)Ljava/util/Set;

    move-result-object p1

    iput-object p1, p0, Lorg/jf/dexlib2/immutable/ImmutableClassDef;->virtualMethods:Ljava/util/Set;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;ILjava/lang/String;Ljava/util/List;Ljava/lang/String;Ljava/util/Set;Ljava/util/Set;Ljava/util/Set;Ljava/util/Set;Ljava/util/Set;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "I",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            "Ljava/util/Set<",
            "+",
            "Lorg/jf/dexlib2/immutable/ImmutableAnnotation;",
            ">;",
            "Ljava/util/Set<",
            "+",
            "Lorg/jf/dexlib2/immutable/ImmutableField;",
            ">;",
            "Ljava/util/Set<",
            "+",
            "Lorg/jf/dexlib2/immutable/ImmutableField;",
            ">;",
            "Ljava/util/Set<",
            "+",
            "Lorg/jf/dexlib2/immutable/ImmutableMethod;",
            ">;",
            "Ljava/util/Set<",
            "+",
            "Lorg/jf/dexlib2/immutable/ImmutableMethod;",
            ">;)V"
        }
    .end annotation

    invoke-direct {p0}, Lorg/jf/dexlib2/base/reference/BaseTypeReference;-><init>()V

    iput-object p1, p0, Lorg/jf/dexlib2/immutable/ImmutableClassDef;->type:Ljava/lang/String;

    iput p2, p0, Lorg/jf/dexlib2/immutable/ImmutableClassDef;->accessFlags:I

    iput-object p3, p0, Lorg/jf/dexlib2/immutable/ImmutableClassDef;->superclass:Ljava/lang/String;

    invoke-static {p4}, Lorg/jf/util/collection/ListUtil;->nullToEmptyList(Ljava/util/List;)Ljava/util/List;

    move-result-object p1

    iput-object p1, p0, Lorg/jf/dexlib2/immutable/ImmutableClassDef;->interfaces:Ljava/util/List;

    iput-object p5, p0, Lorg/jf/dexlib2/immutable/ImmutableClassDef;->sourceFile:Ljava/lang/String;

    invoke-static {p6}, Lorg/jf/util/ImmutableUtils;->nullToEmptySet(Ljava/util/Set;)Ljava/util/Set;

    move-result-object p1

    iput-object p1, p0, Lorg/jf/dexlib2/immutable/ImmutableClassDef;->annotations:Ljava/util/Set;

    invoke-static {p7}, Lorg/jf/util/ImmutableUtils;->nullToEmptySortedSet(Ljava/util/Set;)Ljava/util/Set;

    move-result-object p1

    iput-object p1, p0, Lorg/jf/dexlib2/immutable/ImmutableClassDef;->staticFields:Ljava/util/Set;

    invoke-static {p8}, Lorg/jf/util/ImmutableUtils;->nullToEmptySortedSet(Ljava/util/Set;)Ljava/util/Set;

    move-result-object p1

    iput-object p1, p0, Lorg/jf/dexlib2/immutable/ImmutableClassDef;->instanceFields:Ljava/util/Set;

    invoke-static {p9}, Lorg/jf/util/ImmutableUtils;->nullToEmptySortedSet(Ljava/util/Set;)Ljava/util/Set;

    move-result-object p1

    iput-object p1, p0, Lorg/jf/dexlib2/immutable/ImmutableClassDef;->directMethods:Ljava/util/Set;

    invoke-static {p10}, Lorg/jf/util/ImmutableUtils;->nullToEmptySortedSet(Ljava/util/Set;)Ljava/util/Set;

    move-result-object p1

    iput-object p1, p0, Lorg/jf/dexlib2/immutable/ImmutableClassDef;->virtualMethods:Ljava/util/Set;

    return-void
.end method

.method public static immutableSetOf(Ljava/lang/Iterable;)Ljava/util/Set;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Iterable<",
            "+",
            "Lorg/jf/dexlib2/iface/ClassDef;",
            ">;)",
            "Ljava/util/Set<",
            "Lorg/jf/dexlib2/immutable/ImmutableClassDef;",
            ">;"
        }
    .end annotation

    sget-object v0, Lorg/jf/dexlib2/immutable/ImmutableClassDef;->CONVERTER:Lorg/jf/util/ImmutableConverter;

    invoke-virtual {v0, p0}, Lorg/jf/util/ImmutableConverter;->toSet(Ljava/lang/Iterable;)Lorg/jf/util/collection/ArraySet;

    move-result-object p0

    return-object p0
.end method

.method public static of(Lorg/jf/dexlib2/iface/ClassDef;)Lorg/jf/dexlib2/immutable/ImmutableClassDef;
    .locals 11

    instance-of v0, p0, Lorg/jf/dexlib2/immutable/ImmutableClassDef;

    if-eqz v0, :cond_0

    check-cast p0, Lorg/jf/dexlib2/immutable/ImmutableClassDef;

    return-object p0

    :cond_0
    new-instance v0, Lorg/jf/dexlib2/immutable/ImmutableClassDef;

    invoke-interface {p0}, Lorg/jf/dexlib2/iface/ClassDef;->getType()Ljava/lang/String;

    move-result-object v1

    invoke-interface {p0}, Lorg/jf/dexlib2/iface/ClassDef;->getAccessFlags()I

    move-result v2

    invoke-interface {p0}, Lorg/jf/dexlib2/iface/ClassDef;->getSuperclass()Ljava/lang/String;

    move-result-object v3

    invoke-interface {p0}, Lorg/jf/dexlib2/iface/ClassDef;->getInterfaces()Ljava/util/List;

    move-result-object v4

    invoke-interface {p0}, Lorg/jf/dexlib2/iface/ClassDef;->getSourceFile()Ljava/lang/String;

    move-result-object v5

    invoke-interface {p0}, Lorg/jf/dexlib2/iface/ClassDef;->getAnnotations()Ljava/util/Set;

    move-result-object v6

    invoke-interface {p0}, Lorg/jf/dexlib2/iface/ClassDef;->getStaticFields()Ljava/lang/Iterable;

    move-result-object v7

    invoke-interface {p0}, Lorg/jf/dexlib2/iface/ClassDef;->getInstanceFields()Ljava/lang/Iterable;

    move-result-object v8

    invoke-interface {p0}, Lorg/jf/dexlib2/iface/ClassDef;->getDirectMethods()Ljava/lang/Iterable;

    move-result-object v9

    invoke-interface {p0}, Lorg/jf/dexlib2/iface/ClassDef;->getVirtualMethods()Ljava/lang/Iterable;

    move-result-object v10

    invoke-direct/range {v0 .. v10}, Lorg/jf/dexlib2/immutable/ImmutableClassDef;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/util/Collection;Ljava/lang/String;Ljava/util/Collection;Ljava/lang/Iterable;Ljava/lang/Iterable;Ljava/lang/Iterable;Ljava/lang/Iterable;)V

    return-object v0
.end method


# virtual methods
.method public getAccessFlags()I
    .locals 0

    iget p0, p0, Lorg/jf/dexlib2/immutable/ImmutableClassDef;->accessFlags:I

    return p0
.end method

.method public getAnnotations()Ljava/util/Set;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "+",
            "Lorg/jf/dexlib2/immutable/ImmutableAnnotation;",
            ">;"
        }
    .end annotation

    iget-object p0, p0, Lorg/jf/dexlib2/immutable/ImmutableClassDef;->annotations:Ljava/util/Set;

    return-object p0
.end method

.method public bridge synthetic getDirectMethods()Ljava/lang/Iterable;
    .locals 0

    invoke-virtual {p0}, Lorg/jf/dexlib2/immutable/ImmutableClassDef;->getDirectMethods()Ljava/util/Set;

    move-result-object p0

    return-object p0
.end method

.method public getDirectMethods()Ljava/util/Set;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "+",
            "Lorg/jf/dexlib2/immutable/ImmutableMethod;",
            ">;"
        }
    .end annotation

    iget-object p0, p0, Lorg/jf/dexlib2/immutable/ImmutableClassDef;->directMethods:Ljava/util/Set;

    return-object p0
.end method

.method public bridge synthetic getFields()Ljava/lang/Iterable;
    .locals 0

    invoke-virtual {p0}, Lorg/jf/dexlib2/immutable/ImmutableClassDef;->getFields()Ljava/util/Collection;

    move-result-object p0

    return-object p0
.end method

.method public getFields()Ljava/util/Collection;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Collection<",
            "+",
            "Lorg/jf/dexlib2/immutable/ImmutableField;",
            ">;"
        }
    .end annotation

    new-instance v0, Lorg/jf/dexlib2/immutable/ImmutableClassDef$1;

    invoke-direct {v0, p0}, Lorg/jf/dexlib2/immutable/ImmutableClassDef$1;-><init>(Lorg/jf/dexlib2/immutable/ImmutableClassDef;)V

    return-object v0
.end method

.method public bridge synthetic getInstanceFields()Ljava/lang/Iterable;
    .locals 0

    invoke-virtual {p0}, Lorg/jf/dexlib2/immutable/ImmutableClassDef;->getInstanceFields()Ljava/util/Set;

    move-result-object p0

    return-object p0
.end method

.method public getInstanceFields()Ljava/util/Set;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "+",
            "Lorg/jf/dexlib2/immutable/ImmutableField;",
            ">;"
        }
    .end annotation

    iget-object p0, p0, Lorg/jf/dexlib2/immutable/ImmutableClassDef;->instanceFields:Ljava/util/Set;

    return-object p0
.end method

.method public getInterfaces()Ljava/util/List;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    iget-object p0, p0, Lorg/jf/dexlib2/immutable/ImmutableClassDef;->interfaces:Ljava/util/List;

    return-object p0
.end method

.method public bridge synthetic getMethods()Ljava/lang/Iterable;
    .locals 0

    invoke-virtual {p0}, Lorg/jf/dexlib2/immutable/ImmutableClassDef;->getMethods()Ljava/util/Collection;

    move-result-object p0

    return-object p0
.end method

.method public getMethods()Ljava/util/Collection;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Collection<",
            "+",
            "Lorg/jf/dexlib2/immutable/ImmutableMethod;",
            ">;"
        }
    .end annotation

    new-instance v0, Lorg/jf/dexlib2/immutable/ImmutableClassDef$2;

    invoke-direct {v0, p0}, Lorg/jf/dexlib2/immutable/ImmutableClassDef$2;-><init>(Lorg/jf/dexlib2/immutable/ImmutableClassDef;)V

    return-object v0
.end method

.method public getSourceFile()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lorg/jf/dexlib2/immutable/ImmutableClassDef;->sourceFile:Ljava/lang/String;

    return-object p0
.end method

.method public bridge synthetic getStaticFields()Ljava/lang/Iterable;
    .locals 0

    invoke-virtual {p0}, Lorg/jf/dexlib2/immutable/ImmutableClassDef;->getStaticFields()Ljava/util/Set;

    move-result-object p0

    return-object p0
.end method

.method public getStaticFields()Ljava/util/Set;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "+",
            "Lorg/jf/dexlib2/immutable/ImmutableField;",
            ">;"
        }
    .end annotation

    iget-object p0, p0, Lorg/jf/dexlib2/immutable/ImmutableClassDef;->staticFields:Ljava/util/Set;

    return-object p0
.end method

.method public getSuperclass()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lorg/jf/dexlib2/immutable/ImmutableClassDef;->superclass:Ljava/lang/String;

    return-object p0
.end method

.method public getType()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lorg/jf/dexlib2/immutable/ImmutableClassDef;->type:Ljava/lang/String;

    return-object p0
.end method

.method public bridge synthetic getVirtualMethods()Ljava/lang/Iterable;
    .locals 0

    invoke-virtual {p0}, Lorg/jf/dexlib2/immutable/ImmutableClassDef;->getVirtualMethods()Ljava/util/Set;

    move-result-object p0

    return-object p0
.end method

.method public getVirtualMethods()Ljava/util/Set;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "+",
            "Lorg/jf/dexlib2/immutable/ImmutableMethod;",
            ">;"
        }
    .end annotation

    iget-object p0, p0, Lorg/jf/dexlib2/immutable/ImmutableClassDef;->virtualMethods:Ljava/util/Set;

    return-object p0
.end method
