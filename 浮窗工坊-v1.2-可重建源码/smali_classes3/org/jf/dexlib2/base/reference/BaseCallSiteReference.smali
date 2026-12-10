.class public abstract Lorg/jf/dexlib2/base/reference/BaseCallSiteReference;
.super Lorg/jf/dexlib2/base/reference/BaseReference;
.source "BaseCallSiteReference.java"

# interfaces
.implements Lorg/jf/dexlib2/iface/reference/CallSiteReference;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 41
    invoke-direct {p0}, Lorg/jf/dexlib2/base/reference/BaseReference;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic compareTo(Ljava/lang/Object;)I
    .locals 0

    .line 41
    check-cast p1, Lorg/jf/dexlib2/iface/reference/CallSiteReference;

    invoke-virtual {p0, p1}, Lorg/jf/dexlib2/base/reference/BaseCallSiteReference;->compareTo(Lorg/jf/dexlib2/iface/reference/CallSiteReference;)I

    move-result p0

    return p0
.end method

.method public compareTo(Lorg/jf/dexlib2/iface/reference/CallSiteReference;)I
    .locals 2

    if-ne p1, p0, :cond_0

    const/4 p0, 0x0

    return p0

    .line 48
    :cond_0
    invoke-virtual {p0}, Lorg/jf/dexlib2/base/reference/BaseCallSiteReference;->getMethodHandle()Lorg/jf/dexlib2/iface/reference/MethodHandleReference;

    move-result-object v0

    invoke-interface {p1}, Lorg/jf/dexlib2/iface/reference/CallSiteReference;->getMethodHandle()Lorg/jf/dexlib2/iface/reference/MethodHandleReference;

    move-result-object v1

    invoke-interface {v0, v1}, Lorg/jf/dexlib2/iface/reference/MethodHandleReference;->compareTo(Lorg/jf/dexlib2/iface/reference/MethodHandleReference;)I

    move-result v0

    if-eqz v0, :cond_1

    return v0

    .line 52
    :cond_1
    invoke-virtual {p0}, Lorg/jf/dexlib2/base/reference/BaseCallSiteReference;->getExtraArguments()Ljava/util/List;

    move-result-object v0

    invoke-interface {p1}, Lorg/jf/dexlib2/iface/reference/CallSiteReference;->getExtraArguments()Ljava/util/List;

    move-result-object v1

    invoke-static {v0, v1}, Lorg/jf/util/CollectionUtils;->compareAsList(Ljava/util/Collection;Ljava/util/Collection;)I

    move-result v0

    if-eqz v0, :cond_2

    return v0

    .line 56
    :cond_2
    invoke-virtual {p0}, Lorg/jf/dexlib2/base/reference/BaseCallSiteReference;->getMethodName()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1}, Lorg/jf/dexlib2/iface/reference/CallSiteReference;->getMethodName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->compareTo(Ljava/lang/String;)I

    move-result v0

    if-eqz v0, :cond_3

    return v0

    .line 60
    :cond_3
    invoke-virtual {p0}, Lorg/jf/dexlib2/base/reference/BaseCallSiteReference;->getMethodProto()Lorg/jf/dexlib2/iface/reference/MethodProtoReference;

    move-result-object p0

    invoke-interface {p1}, Lorg/jf/dexlib2/iface/reference/CallSiteReference;->getMethodProto()Lorg/jf/dexlib2/iface/reference/MethodProtoReference;

    move-result-object p1

    invoke-interface {p0, p1}, Lorg/jf/dexlib2/iface/reference/MethodProtoReference;->compareTo(Lorg/jf/dexlib2/iface/reference/MethodProtoReference;)I

    move-result p0

    return p0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 3

    .line 74
    instance-of v0, p1, Lorg/jf/dexlib2/iface/reference/CallSiteReference;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 75
    check-cast p1, Lorg/jf/dexlib2/iface/reference/CallSiteReference;

    .line 76
    invoke-virtual {p0}, Lorg/jf/dexlib2/base/reference/BaseCallSiteReference;->getMethodHandle()Lorg/jf/dexlib2/iface/reference/MethodHandleReference;

    move-result-object v0

    invoke-interface {p1}, Lorg/jf/dexlib2/iface/reference/CallSiteReference;->getMethodHandle()Lorg/jf/dexlib2/iface/reference/MethodHandleReference;

    move-result-object v2

    invoke-interface {v0, v2}, Lorg/jf/dexlib2/iface/reference/MethodHandleReference;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 77
    invoke-virtual {p0}, Lorg/jf/dexlib2/base/reference/BaseCallSiteReference;->getMethodName()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1}, Lorg/jf/dexlib2/iface/reference/CallSiteReference;->getMethodName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 78
    invoke-virtual {p0}, Lorg/jf/dexlib2/base/reference/BaseCallSiteReference;->getMethodProto()Lorg/jf/dexlib2/iface/reference/MethodProtoReference;

    move-result-object v0

    invoke-interface {p1}, Lorg/jf/dexlib2/iface/reference/CallSiteReference;->getMethodProto()Lorg/jf/dexlib2/iface/reference/MethodProtoReference;

    move-result-object v2

    invoke-interface {v0, v2}, Lorg/jf/dexlib2/iface/reference/MethodProtoReference;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 79
    invoke-virtual {p0}, Lorg/jf/dexlib2/base/reference/BaseCallSiteReference;->getExtraArguments()Ljava/util/List;

    move-result-object p0

    invoke-interface {p1}, Lorg/jf/dexlib2/iface/reference/CallSiteReference;->getExtraArguments()Ljava/util/List;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    return v1
.end method

.method public hashCode()I
    .locals 2

    .line 64
    invoke-virtual {p0}, Lorg/jf/dexlib2/base/reference/BaseCallSiteReference;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    .line 65
    invoke-virtual {p0}, Lorg/jf/dexlib2/base/reference/BaseCallSiteReference;->getMethodHandle()Lorg/jf/dexlib2/iface/reference/MethodHandleReference;

    move-result-object v1

    invoke-interface {v1}, Lorg/jf/dexlib2/iface/reference/MethodHandleReference;->hashCode()I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    .line 66
    invoke-virtual {p0}, Lorg/jf/dexlib2/base/reference/BaseCallSiteReference;->getMethodName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    .line 67
    invoke-virtual {p0}, Lorg/jf/dexlib2/base/reference/BaseCallSiteReference;->getMethodProto()Lorg/jf/dexlib2/iface/reference/MethodProtoReference;

    move-result-object v1

    invoke-interface {v1}, Lorg/jf/dexlib2/iface/reference/MethodProtoReference;->hashCode()I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    .line 68
    invoke-virtual {p0}, Lorg/jf/dexlib2/base/reference/BaseCallSiteReference;->getExtraArguments()Ljava/util/List;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    move-result p0

    add-int/2addr v0, p0

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 1

    .line 86
    sget-object v0, Lorg/jf/dexlib2/formatter/DexFormatter;->INSTANCE:Lorg/jf/dexlib2/formatter/DexFormatter;

    invoke-virtual {v0, p0}, Lorg/jf/dexlib2/formatter/DexFormatter;->getCallSite(Lorg/jf/dexlib2/iface/reference/CallSiteReference;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
