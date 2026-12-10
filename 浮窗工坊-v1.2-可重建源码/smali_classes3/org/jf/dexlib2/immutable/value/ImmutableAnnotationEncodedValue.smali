.class public Lorg/jf/dexlib2/immutable/value/ImmutableAnnotationEncodedValue;
.super Lorg/jf/dexlib2/base/value/BaseAnnotationEncodedValue;
.source "ImmutableAnnotationEncodedValue.java"

# interfaces
.implements Lorg/jf/dexlib2/immutable/value/ImmutableEncodedValue;


# instance fields
.field protected final elements:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "+",
            "Lorg/jf/dexlib2/immutable/ImmutableAnnotationElement;",
            ">;"
        }
    .end annotation
.end field

.field protected final type:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/util/Collection;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Collection<",
            "+",
            "Lorg/jf/dexlib2/iface/AnnotationElement;",
            ">;)V"
        }
    .end annotation

    .line 52
    invoke-direct {p0}, Lorg/jf/dexlib2/base/value/BaseAnnotationEncodedValue;-><init>()V

    .line 53
    iput-object p1, p0, Lorg/jf/dexlib2/immutable/value/ImmutableAnnotationEncodedValue;->type:Ljava/lang/String;

    .line 54
    invoke-static {p2}, Lorg/jf/dexlib2/immutable/ImmutableAnnotationElement;->immutableSetOf(Ljava/lang/Iterable;)Ljava/util/Set;

    move-result-object p1

    iput-object p1, p0, Lorg/jf/dexlib2/immutable/value/ImmutableAnnotationEncodedValue;->elements:Ljava/util/Set;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/util/Set;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Set<",
            "+",
            "Lorg/jf/dexlib2/immutable/ImmutableAnnotationElement;",
            ">;)V"
        }
    .end annotation

    .line 58
    invoke-direct {p0}, Lorg/jf/dexlib2/base/value/BaseAnnotationEncodedValue;-><init>()V

    .line 59
    iput-object p1, p0, Lorg/jf/dexlib2/immutable/value/ImmutableAnnotationEncodedValue;->type:Ljava/lang/String;

    .line 60
    invoke-static {p2}, Lorg/jf/util/ImmutableUtils;->nullToEmptySet(Ljava/util/Set;)Ljava/util/Set;

    move-result-object p1

    iput-object p1, p0, Lorg/jf/dexlib2/immutable/value/ImmutableAnnotationEncodedValue;->elements:Ljava/util/Set;

    return-void
.end method

.method public static of(Lorg/jf/dexlib2/iface/value/AnnotationEncodedValue;)Lorg/jf/dexlib2/immutable/value/ImmutableAnnotationEncodedValue;
    .locals 2

    .line 64
    instance-of v0, p0, Lorg/jf/dexlib2/immutable/value/ImmutableAnnotationEncodedValue;

    if-eqz v0, :cond_0

    .line 65
    check-cast p0, Lorg/jf/dexlib2/immutable/value/ImmutableAnnotationEncodedValue;

    return-object p0

    .line 67
    :cond_0
    new-instance v0, Lorg/jf/dexlib2/immutable/value/ImmutableAnnotationEncodedValue;

    .line 68
    invoke-interface {p0}, Lorg/jf/dexlib2/iface/value/AnnotationEncodedValue;->getType()Ljava/lang/String;

    move-result-object v1

    .line 69
    invoke-interface {p0}, Lorg/jf/dexlib2/iface/value/AnnotationEncodedValue;->getElements()Ljava/util/Set;

    move-result-object p0

    invoke-direct {v0, v1, p0}, Lorg/jf/dexlib2/immutable/value/ImmutableAnnotationEncodedValue;-><init>(Ljava/lang/String;Ljava/util/Collection;)V

    return-object v0
.end method


# virtual methods
.method public getElements()Ljava/util/Set;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "+",
            "Lorg/jf/dexlib2/immutable/ImmutableAnnotationElement;",
            ">;"
        }
    .end annotation

    .line 77
    iget-object p0, p0, Lorg/jf/dexlib2/immutable/value/ImmutableAnnotationEncodedValue;->elements:Ljava/util/Set;

    return-object p0
.end method

.method public getType()Ljava/lang/String;
    .locals 0

    .line 74
    iget-object p0, p0, Lorg/jf/dexlib2/immutable/value/ImmutableAnnotationEncodedValue;->type:Ljava/lang/String;

    return-object p0
.end method
