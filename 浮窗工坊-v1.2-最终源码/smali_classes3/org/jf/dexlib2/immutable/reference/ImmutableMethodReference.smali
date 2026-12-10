.class public Lorg/jf/dexlib2/immutable/reference/ImmutableMethodReference;
.super Lorg/jf/dexlib2/base/reference/BaseMethodReference;
.source "ImmutableMethodReference.java"

# interfaces
.implements Lorg/jf/dexlib2/immutable/reference/ImmutableReference;


# instance fields
.field protected final definingClass:Ljava/lang/String;

.field protected final name:Ljava/lang/String;

.field protected final parameters:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field protected final returnType:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Iterable;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/Iterable<",
            "+",
            "Ljava/lang/CharSequence;",
            ">;",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .line 56
    invoke-direct {p0}, Lorg/jf/dexlib2/base/reference/BaseMethodReference;-><init>()V

    .line 57
    iput-object p1, p0, Lorg/jf/dexlib2/immutable/reference/ImmutableMethodReference;->definingClass:Ljava/lang/String;

    .line 58
    iput-object p2, p0, Lorg/jf/dexlib2/immutable/reference/ImmutableMethodReference;->name:Ljava/lang/String;

    .line 59
    invoke-static {p3}, Lorg/jf/dexlib2/immutable/util/CharSequenceConverter;->immutableStringList(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object p1

    iput-object p1, p0, Lorg/jf/dexlib2/immutable/reference/ImmutableMethodReference;->parameters:Ljava/util/List;

    .line 60
    iput-object p4, p0, Lorg/jf/dexlib2/immutable/reference/ImmutableMethodReference;->returnType:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .line 66
    invoke-direct {p0}, Lorg/jf/dexlib2/base/reference/BaseMethodReference;-><init>()V

    .line 67
    iput-object p1, p0, Lorg/jf/dexlib2/immutable/reference/ImmutableMethodReference;->definingClass:Ljava/lang/String;

    .line 68
    iput-object p2, p0, Lorg/jf/dexlib2/immutable/reference/ImmutableMethodReference;->name:Ljava/lang/String;

    .line 69
    invoke-static {p3}, Lorg/jf/util/ImmutableUtils;->nullToEmptyList(Ljava/util/List;)Ljava/util/List;

    move-result-object p1

    iput-object p1, p0, Lorg/jf/dexlib2/immutable/reference/ImmutableMethodReference;->parameters:Ljava/util/List;

    .line 70
    iput-object p4, p0, Lorg/jf/dexlib2/immutable/reference/ImmutableMethodReference;->returnType:Ljava/lang/String;

    return-void
.end method

.method public static of(Lorg/jf/dexlib2/iface/reference/MethodReference;)Lorg/jf/dexlib2/immutable/reference/ImmutableMethodReference;
    .locals 4

    .line 75
    instance-of v0, p0, Lorg/jf/dexlib2/immutable/reference/ImmutableMethodReference;

    if-eqz v0, :cond_0

    .line 76
    check-cast p0, Lorg/jf/dexlib2/immutable/reference/ImmutableMethodReference;

    return-object p0

    .line 78
    :cond_0
    new-instance v0, Lorg/jf/dexlib2/immutable/reference/ImmutableMethodReference;

    .line 79
    invoke-interface {p0}, Lorg/jf/dexlib2/iface/reference/MethodReference;->getDefiningClass()Ljava/lang/String;

    move-result-object v1

    .line 80
    invoke-interface {p0}, Lorg/jf/dexlib2/iface/reference/MethodReference;->getName()Ljava/lang/String;

    move-result-object v2

    .line 81
    invoke-interface {p0}, Lorg/jf/dexlib2/iface/reference/MethodReference;->getParameterTypes()Ljava/util/List;

    move-result-object v3

    .line 82
    invoke-interface {p0}, Lorg/jf/dexlib2/iface/reference/MethodReference;->getReturnType()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, v1, v2, v3, p0}, Lorg/jf/dexlib2/immutable/reference/ImmutableMethodReference;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Iterable;Ljava/lang/String;)V

    return-object v0
.end method


# virtual methods
.method public getDefiningClass()Ljava/lang/String;
    .locals 0

    .line 87
    iget-object p0, p0, Lorg/jf/dexlib2/immutable/reference/ImmutableMethodReference;->definingClass:Ljava/lang/String;

    return-object p0
.end method

.method public getName()Ljava/lang/String;
    .locals 0

    .line 90
    iget-object p0, p0, Lorg/jf/dexlib2/immutable/reference/ImmutableMethodReference;->name:Ljava/lang/String;

    return-object p0
.end method

.method public getParameterTypes()Ljava/util/List;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 93
    iget-object p0, p0, Lorg/jf/dexlib2/immutable/reference/ImmutableMethodReference;->parameters:Ljava/util/List;

    return-object p0
.end method

.method public getReturnType()Ljava/lang/String;
    .locals 0

    .line 96
    iget-object p0, p0, Lorg/jf/dexlib2/immutable/reference/ImmutableMethodReference;->returnType:Ljava/lang/String;

    return-object p0
.end method
