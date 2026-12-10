.class Lorg/jf/dexlib2/writer/pool/PoolMethod;
.super Lorg/jf/dexlib2/base/reference/BaseMethodReference;
.source "PoolMethod.java"

# interfaces
.implements Lorg/jf/dexlib2/iface/Method;


# static fields
.field public static final TRANSFORM:Ljava/util/function/Function;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/function/Function<",
            "Lorg/jf/dexlib2/iface/Method;",
            "Lorg/jf/dexlib2/writer/pool/PoolMethod;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field protected annotationSetRefListOffset:I

.field protected codeItemOffset:I

.field private final method:Lorg/jf/dexlib2/iface/Method;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 54
    new-instance v0, Lorg/jf/dexlib2/writer/pool/PoolMethod$1;

    invoke-direct {v0}, Lorg/jf/dexlib2/writer/pool/PoolMethod$1;-><init>()V

    sput-object v0, Lorg/jf/dexlib2/writer/pool/PoolMethod;->TRANSFORM:Ljava/util/function/Function;

    return-void
.end method

.method constructor <init>(Lorg/jf/dexlib2/iface/Method;)V
    .locals 1

    .line 61
    invoke-direct {p0}, Lorg/jf/dexlib2/base/reference/BaseMethodReference;-><init>()V

    const/4 v0, 0x0

    .line 51
    iput v0, p0, Lorg/jf/dexlib2/writer/pool/PoolMethod;->annotationSetRefListOffset:I

    .line 52
    iput v0, p0, Lorg/jf/dexlib2/writer/pool/PoolMethod;->codeItemOffset:I

    .line 62
    iput-object p1, p0, Lorg/jf/dexlib2/writer/pool/PoolMethod;->method:Lorg/jf/dexlib2/iface/Method;

    return-void
.end method


# virtual methods
.method public getAccessFlags()I
    .locals 0

    .line 87
    iget-object p0, p0, Lorg/jf/dexlib2/writer/pool/PoolMethod;->method:Lorg/jf/dexlib2/iface/Method;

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

    .line 91
    iget-object p0, p0, Lorg/jf/dexlib2/writer/pool/PoolMethod;->method:Lorg/jf/dexlib2/iface/Method;

    invoke-interface {p0}, Lorg/jf/dexlib2/iface/Method;->getAnnotations()Ljava/util/Set;

    move-result-object p0

    return-object p0
.end method

.method public getDefiningClass()Ljava/lang/String;
    .locals 0

    .line 66
    iget-object p0, p0, Lorg/jf/dexlib2/writer/pool/PoolMethod;->method:Lorg/jf/dexlib2/iface/Method;

    invoke-interface {p0}, Lorg/jf/dexlib2/iface/Method;->getDefiningClass()Ljava/lang/String;

    move-result-object p0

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

    .line 97
    iget-object p0, p0, Lorg/jf/dexlib2/writer/pool/PoolMethod;->method:Lorg/jf/dexlib2/iface/Method;

    invoke-interface {p0}, Lorg/jf/dexlib2/iface/Method;->getHiddenApiRestrictions()Ljava/util/Set;

    move-result-object p0

    return-object p0
.end method

.method public getImplementation()Lorg/jf/dexlib2/iface/MethodImplementation;
    .locals 0

    .line 101
    iget-object p0, p0, Lorg/jf/dexlib2/writer/pool/PoolMethod;->method:Lorg/jf/dexlib2/iface/Method;

    invoke-interface {p0}, Lorg/jf/dexlib2/iface/Method;->getImplementation()Lorg/jf/dexlib2/iface/MethodImplementation;

    move-result-object p0

    return-object p0
.end method

.method public getName()Ljava/lang/String;
    .locals 0

    .line 70
    iget-object p0, p0, Lorg/jf/dexlib2/writer/pool/PoolMethod;->method:Lorg/jf/dexlib2/iface/Method;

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

    .line 74
    iget-object p0, p0, Lorg/jf/dexlib2/writer/pool/PoolMethod;->method:Lorg/jf/dexlib2/iface/Method;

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

    .line 78
    iget-object p0, p0, Lorg/jf/dexlib2/writer/pool/PoolMethod;->method:Lorg/jf/dexlib2/iface/Method;

    invoke-interface {p0}, Lorg/jf/dexlib2/iface/Method;->getParameters()Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public getReturnType()Ljava/lang/String;
    .locals 0

    .line 82
    iget-object p0, p0, Lorg/jf/dexlib2/writer/pool/PoolMethod;->method:Lorg/jf/dexlib2/iface/Method;

    invoke-interface {p0}, Lorg/jf/dexlib2/iface/Method;->getReturnType()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
