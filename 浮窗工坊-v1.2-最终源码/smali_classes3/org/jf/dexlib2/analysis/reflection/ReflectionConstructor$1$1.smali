.class Lorg/jf/dexlib2/analysis/reflection/ReflectionConstructor$1$1;
.super Lorg/jf/dexlib2/base/BaseMethodParameter;
.source "ReflectionConstructor.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/jf/dexlib2/analysis/reflection/ReflectionConstructor$1;->get(I)Lorg/jf/dexlib2/iface/MethodParameter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lorg/jf/dexlib2/analysis/reflection/ReflectionConstructor$1;

.field final synthetic val$index:I


# direct methods
.method constructor <init>(Lorg/jf/dexlib2/analysis/reflection/ReflectionConstructor$1;I)V
    .locals 0

    .line 66
    iput-object p1, p0, Lorg/jf/dexlib2/analysis/reflection/ReflectionConstructor$1$1;->this$1:Lorg/jf/dexlib2/analysis/reflection/ReflectionConstructor$1;

    iput p2, p0, Lorg/jf/dexlib2/analysis/reflection/ReflectionConstructor$1$1;->val$index:I

    invoke-direct {p0}, Lorg/jf/dexlib2/base/BaseMethodParameter;-><init>()V

    return-void
.end method


# virtual methods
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

    .line 68
    invoke-static {}, Lorg/jf/util/collection/EmptySet;->of()Lorg/jf/util/collection/EmptySet;

    move-result-object p0

    return-object p0
.end method

.method public getName()Ljava/lang/String;
    .locals 0

    const/4 p0, 0x0

    return-object p0
.end method

.method public getType()Ljava/lang/String;
    .locals 1

    .line 76
    iget-object v0, p0, Lorg/jf/dexlib2/analysis/reflection/ReflectionConstructor$1$1;->this$1:Lorg/jf/dexlib2/analysis/reflection/ReflectionConstructor$1;

    invoke-static {v0}, Lorg/jf/dexlib2/analysis/reflection/ReflectionConstructor$1;->access$000(Lorg/jf/dexlib2/analysis/reflection/ReflectionConstructor$1;)[Ljava/lang/Class;

    move-result-object v0

    iget p0, p0, Lorg/jf/dexlib2/analysis/reflection/ReflectionConstructor$1$1;->val$index:I

    aget-object p0, v0, p0

    invoke-virtual {p0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lorg/jf/dexlib2/analysis/reflection/util/ReflectionUtils;->javaToDexName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
