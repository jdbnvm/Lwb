.class public Lorg/jf/dexlib2/immutable/reference/ImmutableCallSiteReference;
.super Lorg/jf/dexlib2/base/reference/BaseCallSiteReference;
.source "ImmutableCallSiteReference.java"

# interfaces
.implements Lorg/jf/dexlib2/immutable/reference/ImmutableReference;


# instance fields
.field protected final extraArguments:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "+",
            "Lorg/jf/dexlib2/immutable/value/ImmutableEncodedValue;",
            ">;"
        }
    .end annotation
.end field

.field protected final methodHandle:Lorg/jf/dexlib2/immutable/reference/ImmutableMethodHandleReference;

.field protected final methodName:Ljava/lang/String;

.field protected final methodProto:Lorg/jf/dexlib2/immutable/reference/ImmutableMethodProtoReference;

.field protected final name:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Lorg/jf/dexlib2/iface/reference/MethodHandleReference;Ljava/lang/String;Lorg/jf/dexlib2/iface/reference/MethodProtoReference;Ljava/lang/Iterable;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Lorg/jf/dexlib2/iface/reference/MethodHandleReference;",
            "Ljava/lang/String;",
            "Lorg/jf/dexlib2/iface/reference/MethodProtoReference;",
            "Ljava/lang/Iterable<",
            "+",
            "Lorg/jf/dexlib2/iface/value/EncodedValue;",
            ">;)V"
        }
    .end annotation

    .line 61
    invoke-direct {p0}, Lorg/jf/dexlib2/base/reference/BaseCallSiteReference;-><init>()V

    .line 62
    iput-object p1, p0, Lorg/jf/dexlib2/immutable/reference/ImmutableCallSiteReference;->name:Ljava/lang/String;

    .line 63
    invoke-static {p2}, Lorg/jf/dexlib2/immutable/reference/ImmutableMethodHandleReference;->of(Lorg/jf/dexlib2/iface/reference/MethodHandleReference;)Lorg/jf/dexlib2/immutable/reference/ImmutableMethodHandleReference;

    move-result-object p1

    iput-object p1, p0, Lorg/jf/dexlib2/immutable/reference/ImmutableCallSiteReference;->methodHandle:Lorg/jf/dexlib2/immutable/reference/ImmutableMethodHandleReference;

    .line 64
    iput-object p3, p0, Lorg/jf/dexlib2/immutable/reference/ImmutableCallSiteReference;->methodName:Ljava/lang/String;

    .line 65
    invoke-static {p4}, Lorg/jf/dexlib2/immutable/reference/ImmutableMethodProtoReference;->of(Lorg/jf/dexlib2/iface/reference/MethodProtoReference;)Lorg/jf/dexlib2/immutable/reference/ImmutableMethodProtoReference;

    move-result-object p1

    iput-object p1, p0, Lorg/jf/dexlib2/immutable/reference/ImmutableCallSiteReference;->methodProto:Lorg/jf/dexlib2/immutable/reference/ImmutableMethodProtoReference;

    .line 66
    invoke-static {p5}, Lorg/jf/dexlib2/immutable/value/ImmutableEncodedValueFactory;->immutableListOf(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object p1

    iput-object p1, p0, Lorg/jf/dexlib2/immutable/reference/ImmutableCallSiteReference;->extraArguments:Ljava/util/List;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Lorg/jf/dexlib2/immutable/reference/ImmutableMethodHandleReference;Ljava/lang/String;Lorg/jf/dexlib2/immutable/reference/ImmutableMethodProtoReference;Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Lorg/jf/dexlib2/immutable/reference/ImmutableMethodHandleReference;",
            "Ljava/lang/String;",
            "Lorg/jf/dexlib2/immutable/reference/ImmutableMethodProtoReference;",
            "Ljava/util/List<",
            "+",
            "Lorg/jf/dexlib2/immutable/value/ImmutableEncodedValue;",
            ">;)V"
        }
    .end annotation

    .line 72
    invoke-direct {p0}, Lorg/jf/dexlib2/base/reference/BaseCallSiteReference;-><init>()V

    .line 73
    iput-object p1, p0, Lorg/jf/dexlib2/immutable/reference/ImmutableCallSiteReference;->name:Ljava/lang/String;

    .line 74
    iput-object p2, p0, Lorg/jf/dexlib2/immutable/reference/ImmutableCallSiteReference;->methodHandle:Lorg/jf/dexlib2/immutable/reference/ImmutableMethodHandleReference;

    .line 75
    iput-object p3, p0, Lorg/jf/dexlib2/immutable/reference/ImmutableCallSiteReference;->methodName:Ljava/lang/String;

    .line 76
    iput-object p4, p0, Lorg/jf/dexlib2/immutable/reference/ImmutableCallSiteReference;->methodProto:Lorg/jf/dexlib2/immutable/reference/ImmutableMethodProtoReference;

    .line 77
    invoke-static {p5}, Lorg/jf/util/ImmutableUtils;->nullToEmptyList(Ljava/util/List;)Ljava/util/List;

    move-result-object p1

    iput-object p1, p0, Lorg/jf/dexlib2/immutable/reference/ImmutableCallSiteReference;->extraArguments:Ljava/util/List;

    return-void
.end method

.method public static of(Lorg/jf/dexlib2/iface/reference/CallSiteReference;)Lorg/jf/dexlib2/immutable/reference/ImmutableCallSiteReference;
    .locals 6

    .line 83
    instance-of v0, p0, Lorg/jf/dexlib2/immutable/reference/ImmutableCallSiteReference;

    if-eqz v0, :cond_0

    .line 84
    check-cast p0, Lorg/jf/dexlib2/immutable/reference/ImmutableCallSiteReference;

    return-object p0

    .line 86
    :cond_0
    new-instance v0, Lorg/jf/dexlib2/immutable/reference/ImmutableCallSiteReference;

    invoke-interface {p0}, Lorg/jf/dexlib2/iface/reference/CallSiteReference;->getName()Ljava/lang/String;

    move-result-object v1

    .line 87
    invoke-interface {p0}, Lorg/jf/dexlib2/iface/reference/CallSiteReference;->getMethodHandle()Lorg/jf/dexlib2/iface/reference/MethodHandleReference;

    move-result-object v2

    invoke-static {v2}, Lorg/jf/dexlib2/immutable/reference/ImmutableMethodHandleReference;->of(Lorg/jf/dexlib2/iface/reference/MethodHandleReference;)Lorg/jf/dexlib2/immutable/reference/ImmutableMethodHandleReference;

    move-result-object v2

    .line 88
    invoke-interface {p0}, Lorg/jf/dexlib2/iface/reference/CallSiteReference;->getMethodName()Ljava/lang/String;

    move-result-object v3

    .line 89
    invoke-interface {p0}, Lorg/jf/dexlib2/iface/reference/CallSiteReference;->getMethodProto()Lorg/jf/dexlib2/iface/reference/MethodProtoReference;

    move-result-object v4

    invoke-static {v4}, Lorg/jf/dexlib2/immutable/reference/ImmutableMethodProtoReference;->of(Lorg/jf/dexlib2/iface/reference/MethodProtoReference;)Lorg/jf/dexlib2/immutable/reference/ImmutableMethodProtoReference;

    move-result-object v4

    .line 90
    invoke-interface {p0}, Lorg/jf/dexlib2/iface/reference/CallSiteReference;->getExtraArguments()Ljava/util/List;

    move-result-object p0

    invoke-static {p0}, Lorg/jf/dexlib2/immutable/value/ImmutableEncodedValueFactory;->immutableListOf(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v5

    invoke-direct/range {v0 .. v5}, Lorg/jf/dexlib2/immutable/reference/ImmutableCallSiteReference;-><init>(Ljava/lang/String;Lorg/jf/dexlib2/immutable/reference/ImmutableMethodHandleReference;Ljava/lang/String;Lorg/jf/dexlib2/immutable/reference/ImmutableMethodProtoReference;Ljava/util/List;)V

    return-object v0
.end method


# virtual methods
.method public getExtraArguments()Ljava/util/List;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "+",
            "Lorg/jf/dexlib2/iface/value/EncodedValue;",
            ">;"
        }
    .end annotation

    .line 108
    iget-object p0, p0, Lorg/jf/dexlib2/immutable/reference/ImmutableCallSiteReference;->extraArguments:Ljava/util/List;

    return-object p0
.end method

.method public getMethodHandle()Lorg/jf/dexlib2/iface/reference/MethodHandleReference;
    .locals 0

    .line 99
    iget-object p0, p0, Lorg/jf/dexlib2/immutable/reference/ImmutableCallSiteReference;->methodHandle:Lorg/jf/dexlib2/immutable/reference/ImmutableMethodHandleReference;

    return-object p0
.end method

.method public getMethodName()Ljava/lang/String;
    .locals 0

    .line 102
    iget-object p0, p0, Lorg/jf/dexlib2/immutable/reference/ImmutableCallSiteReference;->methodName:Ljava/lang/String;

    return-object p0
.end method

.method public getMethodProto()Lorg/jf/dexlib2/iface/reference/MethodProtoReference;
    .locals 0

    .line 105
    iget-object p0, p0, Lorg/jf/dexlib2/immutable/reference/ImmutableCallSiteReference;->methodProto:Lorg/jf/dexlib2/immutable/reference/ImmutableMethodProtoReference;

    return-object p0
.end method

.method public getName()Ljava/lang/String;
    .locals 0

    .line 95
    iget-object p0, p0, Lorg/jf/dexlib2/immutable/reference/ImmutableCallSiteReference;->name:Ljava/lang/String;

    return-object p0
.end method
