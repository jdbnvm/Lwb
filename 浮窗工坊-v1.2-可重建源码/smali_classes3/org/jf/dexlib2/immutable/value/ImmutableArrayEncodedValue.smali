.class public Lorg/jf/dexlib2/immutable/value/ImmutableArrayEncodedValue;
.super Lorg/jf/dexlib2/base/value/BaseArrayEncodedValue;
.source "ImmutableArrayEncodedValue.java"

# interfaces
.implements Lorg/jf/dexlib2/immutable/value/ImmutableEncodedValue;


# instance fields
.field protected final value:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "+",
            "Lorg/jf/dexlib2/immutable/value/ImmutableEncodedValue;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Ljava/util/Collection;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "+",
            "Lorg/jf/dexlib2/iface/value/EncodedValue;",
            ">;)V"
        }
    .end annotation

    .line 46
    invoke-direct {p0}, Lorg/jf/dexlib2/base/value/BaseArrayEncodedValue;-><init>()V

    .line 47
    invoke-static {p1}, Lorg/jf/dexlib2/immutable/value/ImmutableEncodedValueFactory;->immutableListOf(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object p1

    iput-object p1, p0, Lorg/jf/dexlib2/immutable/value/ImmutableArrayEncodedValue;->value:Ljava/util/List;

    return-void
.end method

.method public constructor <init>(Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lorg/jf/dexlib2/immutable/value/ImmutableEncodedValue;",
            ">;)V"
        }
    .end annotation

    .line 50
    invoke-direct {p0}, Lorg/jf/dexlib2/base/value/BaseArrayEncodedValue;-><init>()V

    .line 51
    iput-object p1, p0, Lorg/jf/dexlib2/immutable/value/ImmutableArrayEncodedValue;->value:Ljava/util/List;

    return-void
.end method

.method public static of(Lorg/jf/dexlib2/iface/value/ArrayEncodedValue;)Lorg/jf/dexlib2/immutable/value/ImmutableArrayEncodedValue;
    .locals 1

    .line 55
    instance-of v0, p0, Lorg/jf/dexlib2/immutable/value/ImmutableArrayEncodedValue;

    if-eqz v0, :cond_0

    .line 56
    check-cast p0, Lorg/jf/dexlib2/immutable/value/ImmutableArrayEncodedValue;

    return-object p0

    .line 58
    :cond_0
    new-instance v0, Lorg/jf/dexlib2/immutable/value/ImmutableArrayEncodedValue;

    invoke-interface {p0}, Lorg/jf/dexlib2/iface/value/ArrayEncodedValue;->getValue()Ljava/util/List;

    move-result-object p0

    invoke-direct {v0, p0}, Lorg/jf/dexlib2/immutable/value/ImmutableArrayEncodedValue;-><init>(Ljava/util/Collection;)V

    return-object v0
.end method


# virtual methods
.method public getValue()Ljava/util/List;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "+",
            "Lorg/jf/dexlib2/immutable/value/ImmutableEncodedValue;",
            ">;"
        }
    .end annotation

    .line 62
    iget-object p0, p0, Lorg/jf/dexlib2/immutable/value/ImmutableArrayEncodedValue;->value:Ljava/util/List;

    return-object p0
.end method
