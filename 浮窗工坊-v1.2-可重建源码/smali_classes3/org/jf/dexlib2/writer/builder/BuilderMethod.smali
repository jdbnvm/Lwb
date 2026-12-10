.class public Lorg/jf/dexlib2/writer/builder/BuilderMethod;
.super Lorg/jf/dexlib2/base/reference/BaseMethodReference;
.source "BuilderMethod.java"

# interfaces
.implements Lorg/jf/dexlib2/iface/Method;


# instance fields
.field final accessFlags:I

.field annotationSetRefListOffset:I

.field final annotations:Lorg/jf/dexlib2/writer/builder/BuilderAnnotationSet;

.field codeItemOffset:I

.field final hiddenApiRestrictions:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Lorg/jf/dexlib2/HiddenApiRestriction;",
            ">;"
        }
    .end annotation
.end field

.field final methodImplementation:Lorg/jf/dexlib2/iface/MethodImplementation;

.field final methodReference:Lorg/jf/dexlib2/writer/builder/BuilderMethodReference;

.field final parameters:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "+",
            "Lorg/jf/dexlib2/writer/builder/BuilderMethodParameter;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>(Lorg/jf/dexlib2/writer/builder/BuilderMethodReference;Ljava/util/List;ILorg/jf/dexlib2/writer/builder/BuilderAnnotationSet;Ljava/util/Set;Lorg/jf/dexlib2/iface/MethodImplementation;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/jf/dexlib2/writer/builder/BuilderMethodReference;",
            "Ljava/util/List<",
            "+",
            "Lorg/jf/dexlib2/writer/builder/BuilderMethodParameter;",
            ">;I",
            "Lorg/jf/dexlib2/writer/builder/BuilderAnnotationSet;",
            "Ljava/util/Set<",
            "Lorg/jf/dexlib2/HiddenApiRestriction;",
            ">;",
            "Lorg/jf/dexlib2/iface/MethodImplementation;",
            ")V"
        }
    .end annotation

    .line 61
    invoke-direct {p0}, Lorg/jf/dexlib2/base/reference/BaseMethodReference;-><init>()V

    const/4 v0, 0x0

    .line 53
    iput v0, p0, Lorg/jf/dexlib2/writer/builder/BuilderMethod;->annotationSetRefListOffset:I

    .line 54
    iput v0, p0, Lorg/jf/dexlib2/writer/builder/BuilderMethod;->codeItemOffset:I

    .line 62
    iput-object p1, p0, Lorg/jf/dexlib2/writer/builder/BuilderMethod;->methodReference:Lorg/jf/dexlib2/writer/builder/BuilderMethodReference;

    .line 63
    iput-object p2, p0, Lorg/jf/dexlib2/writer/builder/BuilderMethod;->parameters:Ljava/util/List;

    .line 64
    iput p3, p0, Lorg/jf/dexlib2/writer/builder/BuilderMethod;->accessFlags:I

    .line 65
    iput-object p4, p0, Lorg/jf/dexlib2/writer/builder/BuilderMethod;->annotations:Lorg/jf/dexlib2/writer/builder/BuilderAnnotationSet;

    .line 66
    iput-object p5, p0, Lorg/jf/dexlib2/writer/builder/BuilderMethod;->hiddenApiRestrictions:Ljava/util/Set;

    .line 67
    iput-object p6, p0, Lorg/jf/dexlib2/writer/builder/BuilderMethod;->methodImplementation:Lorg/jf/dexlib2/iface/MethodImplementation;

    return-void
.end method


# virtual methods
.method public getAccessFlags()I
    .locals 0

    .line 78
    iget p0, p0, Lorg/jf/dexlib2/writer/builder/BuilderMethod;->accessFlags:I

    return p0
.end method

.method public bridge synthetic getAnnotations()Ljava/util/Set;
    .locals 0

    .line 45
    invoke-virtual {p0}, Lorg/jf/dexlib2/writer/builder/BuilderMethod;->getAnnotations()Lorg/jf/dexlib2/writer/builder/BuilderAnnotationSet;

    move-result-object p0

    return-object p0
.end method

.method public getAnnotations()Lorg/jf/dexlib2/writer/builder/BuilderAnnotationSet;
    .locals 0

    .line 79
    iget-object p0, p0, Lorg/jf/dexlib2/writer/builder/BuilderMethod;->annotations:Lorg/jf/dexlib2/writer/builder/BuilderAnnotationSet;

    return-object p0
.end method

.method public getDefiningClass()Ljava/lang/String;
    .locals 0

    .line 70
    iget-object p0, p0, Lorg/jf/dexlib2/writer/builder/BuilderMethod;->methodReference:Lorg/jf/dexlib2/writer/builder/BuilderMethodReference;

    iget-object p0, p0, Lorg/jf/dexlib2/writer/builder/BuilderMethodReference;->definingClass:Lorg/jf/dexlib2/writer/builder/BuilderTypeReference;

    invoke-virtual {p0}, Lorg/jf/dexlib2/writer/builder/BuilderTypeReference;->getType()Ljava/lang/String;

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

    .line 82
    iget-object p0, p0, Lorg/jf/dexlib2/writer/builder/BuilderMethod;->hiddenApiRestrictions:Ljava/util/Set;

    return-object p0
.end method

.method public getImplementation()Lorg/jf/dexlib2/iface/MethodImplementation;
    .locals 0

    .line 83
    iget-object p0, p0, Lorg/jf/dexlib2/writer/builder/BuilderMethod;->methodImplementation:Lorg/jf/dexlib2/iface/MethodImplementation;

    return-object p0
.end method

.method public getName()Ljava/lang/String;
    .locals 0

    .line 71
    iget-object p0, p0, Lorg/jf/dexlib2/writer/builder/BuilderMethod;->methodReference:Lorg/jf/dexlib2/writer/builder/BuilderMethodReference;

    iget-object p0, p0, Lorg/jf/dexlib2/writer/builder/BuilderMethodReference;->name:Lorg/jf/dexlib2/writer/builder/BuilderStringReference;

    invoke-virtual {p0}, Lorg/jf/dexlib2/writer/builder/BuilderStringReference;->getString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic getParameterTypes()Ljava/util/List;
    .locals 0

    .line 45
    invoke-virtual {p0}, Lorg/jf/dexlib2/writer/builder/BuilderMethod;->getParameterTypes()Lorg/jf/dexlib2/writer/builder/BuilderTypeList;

    move-result-object p0

    return-object p0
.end method

.method public getParameterTypes()Lorg/jf/dexlib2/writer/builder/BuilderTypeList;
    .locals 0

    .line 72
    iget-object p0, p0, Lorg/jf/dexlib2/writer/builder/BuilderMethod;->methodReference:Lorg/jf/dexlib2/writer/builder/BuilderMethodReference;

    iget-object p0, p0, Lorg/jf/dexlib2/writer/builder/BuilderMethodReference;->proto:Lorg/jf/dexlib2/writer/builder/BuilderMethodProtoReference;

    iget-object p0, p0, Lorg/jf/dexlib2/writer/builder/BuilderMethodProtoReference;->parameterTypes:Lorg/jf/dexlib2/writer/builder/BuilderTypeList;

    return-object p0
.end method

.method public getParameters()Ljava/util/List;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "+",
            "Lorg/jf/dexlib2/writer/builder/BuilderMethodParameter;",
            ">;"
        }
    .end annotation

    .line 76
    iget-object p0, p0, Lorg/jf/dexlib2/writer/builder/BuilderMethod;->parameters:Ljava/util/List;

    return-object p0
.end method

.method public getReturnType()Ljava/lang/String;
    .locals 0

    .line 75
    iget-object p0, p0, Lorg/jf/dexlib2/writer/builder/BuilderMethod;->methodReference:Lorg/jf/dexlib2/writer/builder/BuilderMethodReference;

    iget-object p0, p0, Lorg/jf/dexlib2/writer/builder/BuilderMethodReference;->proto:Lorg/jf/dexlib2/writer/builder/BuilderMethodProtoReference;

    iget-object p0, p0, Lorg/jf/dexlib2/writer/builder/BuilderMethodProtoReference;->returnType:Lorg/jf/dexlib2/writer/builder/BuilderTypeReference;

    invoke-virtual {p0}, Lorg/jf/dexlib2/writer/builder/BuilderTypeReference;->getType()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
