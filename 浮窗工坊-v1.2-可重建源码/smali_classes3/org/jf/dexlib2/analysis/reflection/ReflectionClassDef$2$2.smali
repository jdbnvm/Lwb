.class Lorg/jf/dexlib2/analysis/reflection/ReflectionClassDef$2$2;
.super Ljava/lang/Object;
.source "ReflectionClassDef.java"

# interfaces
.implements Ljava/util/function/Function;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/jf/dexlib2/analysis/reflection/ReflectionClassDef$2;->iterator()Ljava/util/Iterator;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/function/Function<",
        "Ljava/lang/reflect/Field;",
        "Lorg/jf/dexlib2/iface/Field;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$1:Lorg/jf/dexlib2/analysis/reflection/ReflectionClassDef$2;


# direct methods
.method constructor <init>(Lorg/jf/dexlib2/analysis/reflection/ReflectionClassDef$2;)V
    .locals 0

    .line 129
    iput-object p1, p0, Lorg/jf/dexlib2/analysis/reflection/ReflectionClassDef$2$2;->this$1:Lorg/jf/dexlib2/analysis/reflection/ReflectionClassDef$2;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic apply(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 129
    check-cast p1, Ljava/lang/reflect/Field;

    invoke-virtual {p0, p1}, Lorg/jf/dexlib2/analysis/reflection/ReflectionClassDef$2$2;->apply(Ljava/lang/reflect/Field;)Lorg/jf/dexlib2/iface/Field;

    move-result-object p0

    return-object p0
.end method

.method public apply(Ljava/lang/reflect/Field;)Lorg/jf/dexlib2/iface/Field;
    .locals 0

    .line 133
    new-instance p0, Lorg/jf/dexlib2/analysis/reflection/ReflectionField;

    invoke-direct {p0, p1}, Lorg/jf/dexlib2/analysis/reflection/ReflectionField;-><init>(Ljava/lang/reflect/Field;)V

    return-object p0
.end method
