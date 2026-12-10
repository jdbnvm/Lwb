.class Lorg/jf/dexlib2/analysis/reflection/ReflectionClassDef$5$3;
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
        "Ljava/lang/reflect/Method;",
        "Lorg/jf/dexlib2/iface/Method;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$1:Lorg/jf/dexlib2/analysis/reflection/ReflectionClassDef$5;


# direct methods
.method constructor <init>(Lorg/jf/dexlib2/analysis/reflection/ReflectionClassDef$5;)V
    .locals 0

    .line 210
    iput-object p1, p0, Lorg/jf/dexlib2/analysis/reflection/ReflectionClassDef$5$3;->this$1:Lorg/jf/dexlib2/analysis/reflection/ReflectionClassDef$5;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic apply(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 210
    check-cast p1, Ljava/lang/reflect/Method;

    invoke-virtual {p0, p1}, Lorg/jf/dexlib2/analysis/reflection/ReflectionClassDef$5$3;->apply(Ljava/lang/reflect/Method;)Lorg/jf/dexlib2/iface/Method;

    move-result-object p0

    return-object p0
.end method

.method public apply(Ljava/lang/reflect/Method;)Lorg/jf/dexlib2/iface/Method;
    .locals 0

    .line 212
    new-instance p0, Lorg/jf/dexlib2/analysis/reflection/ReflectionMethod;

    invoke-direct {p0, p1}, Lorg/jf/dexlib2/analysis/reflection/ReflectionMethod;-><init>(Ljava/lang/reflect/Method;)V

    return-object p0
.end method
