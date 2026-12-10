.class Lorg/jf/dexlib2/analysis/ClassProto$ReparentedMethod;
.super Lorg/jf/dexlib2/base/reference/BaseMethodReference;

# interfaces
.implements Lorg/jf/dexlib2/iface/Method;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/jf/dexlib2/analysis/ClassProto;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "ReparentedMethod"
.end annotation


# instance fields
.field private final definingClass:Ljava/lang/String;

.field private final method:Lorg/jf/dexlib2/iface/Method;


# direct methods
.method public constructor <init>(Lorg/jf/dexlib2/iface/Method;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0}, Lorg/jf/dexlib2/base/reference/BaseMethodReference;-><init>()V

    iput-object p1, p0, Lorg/jf/dexlib2/analysis/ClassProto$ReparentedMethod;->method:Lorg/jf/dexlib2/iface/Method;

    iput-object p2, p0, Lorg/jf/dexlib2/analysis/ClassProto$ReparentedMethod;->definingClass:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public getAccessFlags()I
    .locals 0

    iget-object p0, p0, Lorg/jf/dexlib2/analysis/ClassProto$ReparentedMethod;->method:Lorg/jf/dexlib2/iface/Method;

    invoke-interface {p0}, Lorg/jf/dexlib2/iface/Method;->getAccessFlags()I

    move-result p0

    return p0
.end method

.method public getAnnotations()Ljava/util/Set;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "+",
            "Lorg/jf/dexlib2/iface/Annotation;",
            ">;"
        }
    .end annotation

    iget-object p0, p0, Lorg/jf/dexlib2/analysis/ClassProto$ReparentedMethod;->method:Lorg/jf/dexlib2/iface/Method;

    invoke-interface {p0}, Lorg/jf/dexlib2/iface/Method;->getAnnotations()Ljava/util/Set;

    move-result-object p0

    return-object p0
.end method

.method public getDefiningClass()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lorg/jf/dexlib2/analysis/ClassProto$ReparentedMethod;->definingClass:Ljava/lang/String;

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

    iget-object p0, p0, Lorg/jf/dexlib2/analysis/ClassProto$ReparentedMethod;->method:Lorg/jf/dexlib2/iface/Method;

    invoke-interface {p0}, Lorg/jf/dexlib2/iface/Method;->getHiddenApiRestrictions()Ljava/util/Set;

    move-result-object p0

    return-object p0
.end method

.method public getImplementation()Lorg/jf/dexlib2/iface/MethodImplementation;
    .locals 0

    iget-object p0, p0, Lorg/jf/dexlib2/analysis/ClassProto$ReparentedMethod;->method:Lorg/jf/dexlib2/iface/Method;

    invoke-interface {p0}, Lorg/jf/dexlib2/iface/Method;->getImplementation()Lorg/jf/dexlib2/iface/MethodImplementation;

    move-result-object p0

    return-object p0
.end method

.method public getName()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lorg/jf/dexlib2/analysis/ClassProto$ReparentedMethod;->method:Lorg/jf/dexlib2/iface/Method;

    invoke-interface {p0}, Lorg/jf/dexlib2/iface/Method;->getName()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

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

    iget-object p0, p0, Lorg/jf/dexlib2/analysis/ClassProto$ReparentedMethod;->method:Lorg/jf/dexlib2/iface/Method;

    invoke-interface {p0}, Lorg/jf/dexlib2/iface/Method;->getParameterTypes()Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public getParameters()Ljava/util/List;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "+",
            "Lorg/jf/dexlib2/iface/MethodParameter;",
            ">;"
        }
    .end annotation

    iget-object p0, p0, Lorg/jf/dexlib2/analysis/ClassProto$ReparentedMethod;->method:Lorg/jf/dexlib2/iface/Method;

    invoke-interface {p0}, Lorg/jf/dexlib2/iface/Method;->getParameters()Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public getReturnType()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lorg/jf/dexlib2/analysis/ClassProto$ReparentedMethod;->method:Lorg/jf/dexlib2/iface/Method;

    invoke-interface {p0}, Lorg/jf/dexlib2/iface/Method;->getReturnType()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
