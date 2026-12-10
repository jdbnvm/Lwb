.class Lorg/jf/dexlib2/analysis/reflection/ReflectionClassDef$5$1;
.super Ljava/lang/Object;
.source "ReflectionClassDef.java"

# interfaces
.implements Ljava/util/function/Function;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/jf/dexlib2/analysis/reflection/ReflectionClassDef$5;->iterator()Ljava/util/Iterator;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/function/Function<",
        "Ljava/lang/reflect/Constructor;",
        "Lorg/jf/dexlib2/iface/Method;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$1:Lorg/jf/dexlib2/analysis/reflection/ReflectionClassDef$5;


# direct methods
.method constructor <init>(Lorg/jf/dexlib2/analysis/reflection/ReflectionClassDef$5;)V
    .locals 0

    .line 194
    iput-object p1, p0, Lorg/jf/dexlib2/analysis/reflection/ReflectionClassDef$5$1;->this$1:Lorg/jf/dexlib2/analysis/reflection/ReflectionClassDef$5;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic apply(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 194
    check-cast p1, Ljava/lang/reflect/Constructor;

    invoke-virtual {p0, p1}, Lorg/jf/dexlib2/analysis/reflection/ReflectionClassDef$5$1;->apply(Ljava/lang/reflect/Constructor;)Lorg/jf/dexlib2/iface/Method;

    move-result-object p0

    return-object p0
.end method

.method public apply(Ljava/lang/reflect/Constructor;)Lorg/jf/dexlib2/iface/Method;
    .locals 0

    .line 196
    new-instance p0, Lorg/jf/dexlib2/analysis/reflection/ReflectionConstructor;

    invoke-direct {p0, p1}, Lorg/jf/dexlib2/analysis/reflection/ReflectionConstructor;-><init>(Ljava/lang/reflect/Constructor;)V

    return-object p0
.end method
