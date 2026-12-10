.class public Lorg/jf/dexlib2/immutable/ImmutableField;
.super Lorg/jf/dexlib2/base/reference/BaseFieldReference;
.source "ImmutableField.java"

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

    .line 137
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

    .line 71
    invoke-direct {p0}, Lorg/jf/dexlib2/base/reference/BaseFieldReference;-><init>()V

    .line 72
    iput-object p1, p0, Lorg/jf/dexlib2/immutable/ImmutableField;->definingClass:Ljava/lang/String;

    .line 73
    iput-object p2, p0, Lorg/jf/dexlib2/immutable/ImmutableField;->name:Ljava/lang/String;

    .line 74
    iput-object p3, p0, Lorg/jf/dexlib2/immutable/ImmutableField;->type:Ljava/lang/String;

    .line 75
    iput p4, p0, Lorg/jf/dexlib2/immutable/ImmutableField;->accessFlags:I

    .line 76
    invoke-static {p5}, Lorg/jf/dexlib2/immutable/value/ImmutableEncodedValueFactory;->ofNullable(Lorg/jf/dexlib2/iface/value/EncodedValue;)Lorg/jf/dexlib2/immutable/value/ImmutableEncodedValue;

    move-result-object p1

    iput-object p1, p0, Lorg/jf/dexlib2/immutable/ImmutableField;->initialValue:Lorg/jf/dexlib2/immutable/value/ImmutableEncodedValue;

    .line 77
    invoke-static {p6}, Lorg/jf/dexlib2/immutable/ImmutableAnnotation;->immutableSetOf(Ljava/lang/Iterable;)Ljava/util/Set;

    move-result-object p1

    iput-object p1, p0, Lorg/jf/dexlib2/immutable/ImmutableField;->annotations:Ljava/util/Set;

    if-nez p7, :cond_0

    .line 79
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

    .line 88
    invoke-direct {p0}, Lorg/jf/dexlib2/base/reference/BaseFieldReference;-><init>()V

    .line 89
    iput-object p1, p0, Lorg/jf/dexlib2/immutable/ImmutableField;->definingClass:Ljava/lang/String;

    .line 90
    iput-object p2, p0, Lorg/jf/dexlib2/immutable/ImmutableField;->name:Ljava/lang/String;

    .line 91
    iput-object p3, p0, Lorg/jf/dexlib2/immutable/ImmutableField;->type:Ljava/lang/String;

    .line 92
    iput p4, p0, Lorg/jf/dexlib2/immutable/ImmutableField;->accessFlags:I

    .line 93
    iput-object p5, p0, Lorg/jf/dexlib2/immutable/ImmutableField;->initialValue:Lorg/jf/dexlib2/immutable/value/ImmutableEncodedValue;

    .line 94
    invoke-static {p6}, Lorg/jf/util/ImmutableUtils;->nullToEmptySet(Ljava/util/Set;)Ljava/util/Set;

    move-result-object p1

    iput-object p1, p0, Lorg/jf/dexlib2/immutable/ImmutableField;->annotations:Ljava/util/Set;

    .line 95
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

    .line 134
    sget-object v0, Lorg/jf/dexlib2/immutable/ImmutableField;->CONVERTER:Lorg/jf/util/ImmutableConverter;

    invoke-virtual {v0, p0}, Lorg/jf/util/ImmutableConverter;->toSortedSet(Ljava/lang/Iterable;)Lorg/jf/util/collection/ArraySet;

    move-result-object p0

    return-object p0
.end method

.method public static of(Lorg/jf/dexlib2/iface/Field;)Lorg/jf/dexlib2/immutable/ImmutableField;
    .locals 8

    .line 99
    instance-of v0, p0, Lorg/jf/dexlib2/immutable/ImmutableField;

    if-eqz v0, :cond_0

    .line 100
    check-cast p0, Lorg/jf/dexlib2/immutable/ImmutableField;

    return-object p0

    .line 102
    :cond_0
    new-instance v0, Lorg/jf/dexlib2/immutable/ImmutableField;

    .line 103
    invoke-interface {p0}, Lorg/jf/dexlib2/iface/Field;->getDefiningClass()Ljava/lang/String;

    move-result-object v1

    .line 104
    invoke-interface {p0}, Lorg/jf/dexlib2/iface/Field;->getName()Ljava/lang/String;

    move-result-object v2

    .line 105
    invoke-interface {p0}, Lorg/jf/dexlib2/iface/Field;->getType()Ljava/lang/String;

    move-result-object v3

    .line 106
    invoke-interface {p0}, Lorg/jf/dexlib2/iface/Field;->getAccessFlags()I

    move-result v4

    .line 107
    invoke-interface {p0}, Lorg/jf/dexlib2/iface/Field;->getInitialValue()Lorg/jf/dexlib2/iface/value/EncodedValue;

    move-result-object v5

    .line 108
    invoke-interface {p0}, Lorg/jf/dexlib2/iface/Field;->getAnnotations()Ljava/util/Set;

    move-result-object v6

    .line 109
    invoke-interface {p0}, Lorg/jf/dexlib2/iface/Field;->getHiddenApiRestrictions()Ljava/util/Set;

    move-result-object v7

    invoke-direct/range {v0 .. v7}, Lorg/jf/dexlib2/immutable/ImmutableField;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILorg/jf/dexlib2/iface/value/EncodedValue;Ljava/util/Collection;Ljava/util/Set;)V

    return-object v0
.end method


# virtual methods
.method public getAccessFlags()I
    .locals 0

    .line 122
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

    .line 127
    iget-object p0, p0, Lorg/jf/dexlib2/immutable/ImmutableField;->annotations:Ljava/util/Set;

    return-object p0
.end method

.method public getDefiningClass()Ljava/lang/String;
    .locals 0

    .line 114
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

    .line 130
    iget-object p0, p0, Lorg/jf/dexlib2/immutable/ImmutableField;->hiddenApiRestrictions:Ljava/util/Set;

    return-object p0
.end method

.method public getInitialValue()Lorg/jf/dexlib2/iface/value/EncodedValue;
    .locals 0

    .line 124
    iget-object p0, p0, Lorg/jf/dexlib2/immutable/ImmutableField;->initialValue:Lorg/jf/dexlib2/immutable/value/ImmutableEncodedValue;

    return-object p0
.end method

.method public getName()Ljava/lang/String;
    .locals 0

    .line 117
    iget-object p0, p0, Lorg/jf/dexlib2/immutable/ImmutableField;->name:Ljava/lang/String;

    return-object p0
.end method

.method public getType()Ljava/lang/String;
    .locals 0

    .line 120
    iget-object p0, p0, Lorg/jf/dexlib2/immutable/ImmutableField;->type:Ljava/lang/String;

    return-object p0
.end method
