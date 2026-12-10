.class Lorg/jf/dexlib2/analysis/reflection/ReflectionConstructor$2;
.super Ljava/util/AbstractList;
.source "ReflectionConstructor.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/jf/dexlib2/analysis/reflection/ReflectionConstructor;->getParameterTypes()Ljava/util/List;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/util/AbstractList<",
        "Ljava/lang/String;",
        ">;"
    }
.end annotation


# instance fields
.field private final parameters:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "+",
            "Lorg/jf/dexlib2/iface/MethodParameter;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic this$0:Lorg/jf/dexlib2/analysis/reflection/ReflectionConstructor;


# direct methods
.method constructor <init>(Lorg/jf/dexlib2/analysis/reflection/ReflectionConstructor;)V
    .locals 0

    .line 119
    iput-object p1, p0, Lorg/jf/dexlib2/analysis/reflection/ReflectionConstructor$2;->this$0:Lorg/jf/dexlib2/analysis/reflection/ReflectionConstructor;

    invoke-direct {p0}, Ljava/util/AbstractList;-><init>()V

    .line 120
    invoke-virtual {p1}, Lorg/jf/dexlib2/analysis/reflection/ReflectionConstructor;->getParameters()Ljava/util/List;

    move-result-object p1

    iput-object p1, p0, Lorg/jf/dexlib2/analysis/reflection/ReflectionConstructor$2;->parameters:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public bridge synthetic get(I)Ljava/lang/Object;
    .locals 0

    .line 119
    invoke-virtual {p0, p1}, Lorg/jf/dexlib2/analysis/reflection/ReflectionConstructor$2;->get(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public get(I)Ljava/lang/String;
    .locals 0

    .line 123
    iget-object p0, p0, Lorg/jf/dexlib2/analysis/reflection/ReflectionConstructor$2;->parameters:Ljava/util/List;

    invoke-interface {p0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lorg/jf/dexlib2/iface/MethodParameter;

    invoke-interface {p0}, Lorg/jf/dexlib2/iface/MethodParameter;->getType()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public size()I
    .locals 0

    .line 127
    iget-object p0, p0, Lorg/jf/dexlib2/analysis/reflection/ReflectionConstructor$2;->parameters:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result p0

    return p0
.end method
