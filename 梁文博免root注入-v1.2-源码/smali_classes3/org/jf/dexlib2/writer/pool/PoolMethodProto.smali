.class public Lorg/jf/dexlib2/writer/pool/PoolMethodProto;
.super Lorg/jf/dexlib2/base/reference/BaseMethodProtoReference;

# interfaces
.implements Lorg/jf/dexlib2/iface/reference/MethodProtoReference;


# instance fields
.field private final methodReference:Lorg/jf/dexlib2/iface/reference/MethodReference;


# direct methods
.method public constructor <init>(Lorg/jf/dexlib2/iface/reference/MethodReference;)V
    .locals 0

    invoke-direct {p0}, Lorg/jf/dexlib2/base/reference/BaseMethodProtoReference;-><init>()V

    iput-object p1, p0, Lorg/jf/dexlib2/writer/pool/PoolMethodProto;->methodReference:Lorg/jf/dexlib2/iface/reference/MethodReference;

    return-void
.end method


# virtual methods
.method public getParameterTypes()Ljava/util/List;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "+",
            "Ljava/lang/CharSequence;",
            ">;"
        }
    .end annotation

    iget-object p0, p0, Lorg/jf/dexlib2/writer/pool/PoolMethodProto;->methodReference:Lorg/jf/dexlib2/iface/reference/MethodReference;

    invoke-interface {p0}, Lorg/jf/dexlib2/iface/reference/MethodReference;->getParameterTypes()Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public getReturnType()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lorg/jf/dexlib2/writer/pool/PoolMethodProto;->methodReference:Lorg/jf/dexlib2/iface/reference/MethodReference;

    invoke-interface {p0}, Lorg/jf/dexlib2/iface/reference/MethodReference;->getReturnType()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
