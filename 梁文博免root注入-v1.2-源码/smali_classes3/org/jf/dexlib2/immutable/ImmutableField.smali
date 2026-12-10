.class public Lorg/jf/dexlib2/immutable/ImmutableField;
.super Lorg/jf/dexlib2/base/reference/BaseFieldReference;

# interfaces
.implements Lorg/jf/dexlib2/iface/Field;


# static fields
.field private static final CONVERTER:Lorg/jf/util/ImmutableConverter;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/jf/util/ImmutableConverter<",
            "Lorg/jf/dexlib2/immutable/ImmutableField;",
            "Lorg/jf/dexlib2/iface/Field;",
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

.field protected final definingClass:Ljava/lang/String;

.field protected final hiddenApiRestrictions:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Lorg/jf/dexlib2/HiddenApiRestriction;",
            ">;"
        }
    .end annotation
.end field

.field protected final initialValue:Lorg/jf/dexlib2/immutable/value/ImmutableEncodedValue;

.field protected final name:Ljava/lang/String;

.field protected final type:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lorg/jf/dexlib2/immutable/ImmutableField$1;

    invoke-direct {v0}, Lorg/jf/dexlib2/immutable/ImmutableField$1;-><init>()V

    sput-object v0, Lorg/jf/dexlib2/immutable/ImmutableField;->CONVERTER:Lorg/jf/util/ImmutableConverter;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILorg/jf/dexlib2/iface/value/EncodedValue;Ljava/util/Collection;Ljava/util/Set;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "I",
            "Lorg/jf/dexlib2/iface/value/EncodedValue;",
            "Ljava/util/Collection<",
            "+",
            "Lorg/jf/dexlib2/iface/Annotation;",
            ">;",
            "Ljava/util/Set<",
            "Lorg/jf/dexlib2/HiddenApiRestriction;",
            ">;)V"
        }
    .end annotation

    invoke-direct {p0}, Lorg/jf/dexlib2/base/reference/BaseFieldReference;-><init>()V

    iput-object p1, p0, Lorg/jf/dexlib2/immutable/ImmutableField;->definingClass:Ljava/lang/String;

    iput-object p2, p0, Lorg/jf/dexlib2/immutable/ImmutableField;->name:Ljava/lang/String;

    iput-object p3, p0, Lorg/jf/dexlib2/immutable/ImmutableField;->type:Ljava/lang/String;

    iput p4, p0, Lorg/jf/dexlib2/immutable/ImmutableField;->accessFlags:I

    invoke-static {p5}, Lorg/jf/dexlib2/immutable/value/ImmutableEncodedValueFactory;->ofNullable(Lorg/jf/dexlib2/iface/value/EncodedValue;)Lorg/jf/dexlib2/immutable/value/ImmutableEncodedValue;

    move-result-object p1

    iput-object p1, p0, Lorg/jf/dexlib2/immutable/ImmutableField;->initialValue:Lorg/jf/dexlib2/immutable/value/ImmutableEncodedValue;

    invoke-static {p6}, Lorg/jf/dexlib2/immutable/ImmutableAnnotation;->immutableSetOf(Ljava/lang/Iterable;)Ljava/util/Set;

    move-result-object p1

    iput-object p1, p0, Lorg/jf/dexlib2/immutable/ImmutableField;->annotations:Ljava/util/Set;

    if-nez p7, :cond_0

    invoke-static {}, Lorg/jf/util/collection/SetUtil;->of()Ljava/util/HashSet;

    move-result-object p1

    goto :goto_0

    :cond_0
    invoke-static {p7}, Lorg/jf/util/collection/ArraySet;->copyOf(Ljava/util/Collection;)Lorg/jf/util/collection/ArraySet;

    move-result-object p1

    :goto_0
    iput-object p1, p0, Lorg/jf/dexlib2/immutable/ImmutableField;->hiddenApiRestrictions:Ljava/util/Set;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILorg/jf/dexlib2/immutable/value/ImmutableEncodedValue;Ljava/util/Set;Ljava/util/Set;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "I",
            "Lorg/jf/dexlib2/immutable/value/ImmutableEncodedValue;",
            "Ljava/util/Set<",
            "+",
            "Lorg/jf/dexlib2/immutable/ImmutableAnnotation;",
            ">;",
            "Ljava/util/Set<",
            "Lorg/jf/dexlib2/HiddenApiRestriction;",
            ">;)V"
        }
    .end annotation

    invoke-direct {p0}, Lorg/jf/dexlib2/base/reference/BaseFieldReference;-><init>()V

    iput-object p1, p0, Lorg/jf/dexlib2/immutable/ImmutableField;->definingClass:Ljava/lang/String;

    iput-object p2, p0, Lorg/jf/dexlib2/immutable/ImmutableField;->name:Ljava/lang/String;

    iput-object p3, p0, Lorg/jf/dexlib2/immutable/ImmutableField;->type:Ljava/lang/String;

    iput p4, p0, Lorg/jf/dexlib2/immutable/ImmutableField;->accessFlags:I

    iput-object p5, p0, Lorg/jf/dexlib2/immutable/ImmutableField;->initialValue:Lorg/jf/dexlib2/immutable/value/ImmutableEncodedValue;

    invoke-static {p6}, Lorg/jf/util/ImmutableUtils;->nullToEmptySet(Ljava/util/Set;)Ljava/util/Set;

    move-result-object p1

    iput-object p1, p0, Lorg/jf/dexlib2/immutable/ImmutableField;->annotations:Ljava/util/Set;

    invoke-static {p7}, Lorg/jf/util/ImmutableUtils;->nullToEmptySet(Ljava/util/Set;)Ljava/util/Set;

    move-result-object p1

    iput-object p1, p0, Lorg/jf/dexlib2/immutable/ImmutableField;->hiddenApiRestrictions:Ljava/util/Set;

    return-void
.end method

.method public static immutableSetOf(Ljava/lang/Iterable;)Ljava/util/Set;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Iterable<",
            "+",
            "Lorg/jf/dexlib2/iface/Field;",
            ">;)",
            "Ljava/util/Set<",
            "Lorg/jf/dexlib2/immutable/ImmutableField;",
            ">;"
        }
    .end annotation

    sget-object v0, Lorg/jf/dexlib2/immutable/ImmutableField;->CONVERTER:Lorg/jf/util/ImmutableConverter;

    invoke-virtual {v0, p0}, Lorg/jf/util/ImmutableConverter;->toSortedSet(Ljava/lang/Iterable;)Lorg/jf/util/collection/ArraySet;

    move-result-object p0

    return-object p0
.end method

.method public static of(Lorg/jf/dexlib2/iface/Field;)Lorg/jf/dexlib2/immutable/ImmutableField;
    .locals 8

    instance-of v0, p0, Lorg/jf/dexlib2/immutable/ImmutableField;

    if-eqz v0, :cond_0

    check-cast p0, Lorg/jf/dexlib2/immutable/ImmutableField;

    return-object p0

    :cond_0
    new-instance v0, Lorg/jf/dexlib2/immutable/ImmutableField;

    invoke-interface {p0}, Lorg/jf/dexlib2/iface/Field;->getDefiningClass()Ljava/lang/String;

    move-result-object v1

    invoke-interface {p0}, Lorg/jf/dexlib2/iface/Field;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-interface {p0}, Lorg/jf/dexlib2/iface/Field;->getType()Ljava/lang/String;

    move-result-object v3

    invoke-interface {p0}, Lorg/jf/dexlib2/iface/Field;->getAccessFlags()I

    move-result v4

    invoke-interface {p0}, Lorg/jf/dexlib2/iface/Field;->getInitialValue()Lorg/jf/dexlib2/iface/value/EncodedValue;

    move-result-object v5

    invoke-interface {p0}, Lorg/jf/dexlib2/iface/Field;->getAnnotations()Ljava/util/Set;

    move-result-object v6

    invoke-interface {p0}, Lorg/jf/dexlib2/iface/Field;->getHiddenApiRestrictions()Ljava/util/Set;

    move-result-object v7

    invoke-direct/range {v0 .. v7}, Lorg/jf/dexlib2/immutable/ImmutableField;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILorg/jf/dexlib2/iface/value/EncodedValue;Ljava/util/Collection;Ljava/util/Set;)V

    return-object v0
.end method


# virtual methods
.method public getAccessFlags()I
    .locals 0

    iget p0, p0, Lorg/jf/dexlib2/immutable/ImmutableField;->accessFlags:I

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

    iget-object p0, p0, Lorg/jf/dexlib2/immutable/ImmutableField;->annotations:Ljava/util/Set;

    return-object p0
.end method

.method public getDefiningClass()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lorg/jf/dexlib2/immutable/ImmutableField;->definingClass:Ljava/lang/String;

    return-object p0
.end method

.method public getHiddenApiRestrictions()Ljava/util/Set;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Lorg/jf/dexlib2/HiddenApiRestriction;",
            ">;"
        }
    .end annotation

    iget-object p0, p0, Lorg/jf/dexlib2/immutable/ImmutableField;->hiddenApiRestrictions:Ljava/util/Set;

    return-object p0
.end method

.method public getInitialValue()Lorg/jf/dexlib2/iface/value/EncodedValue;
    .locals 0

    iget-object p0, p0, Lorg/jf/dexlib2/immutable/ImmutableField;->initialValue:Lorg/jf/dexlib2/immutable/value/ImmutableEncodedValue;

    return-object p0
.end method

.method public getName()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lorg/jf/dexlib2/immutable/ImmutableField;->name:Ljava/lang/String;

    return-object p0
.end method

.method public getType()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lorg/jf/dexlib2/immutable/ImmutableField;->type:Ljava/lang/String;

    return-object p0
.end method
