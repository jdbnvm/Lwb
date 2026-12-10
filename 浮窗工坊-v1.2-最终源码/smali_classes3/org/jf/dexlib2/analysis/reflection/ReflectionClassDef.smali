.class public Lorg/jf/dexlib2/analysis/reflection/ReflectionClassDef;
.super Lorg/jf/dexlib2/base/reference/BaseTypeReference;
.source "ReflectionClassDef.java"

# interfaces
.implements Lorg/jf/dexlib2/iface/ClassDef;


# static fields
.field private static final DIRECT_MODIFIERS:I = 0xa


# instance fields
.field private final cls:Ljava/lang/Class;


# direct methods
.method public constructor <init>(Ljava/lang/Class;)V
    .locals 0

    .line 64
    invoke-direct {p0}, Lorg/jf/dexlib2/base/reference/BaseTypeReference;-><init>()V

    .line 65
    iput-object p1, p0, Lorg/jf/dexlib2/analysis/reflection/ReflectionClassDef;->cls:Ljava/lang/Class;

    return-void
.end method

.method static synthetic access$000(Lorg/jf/dexlib2/analysis/reflection/ReflectionClassDef;)Ljava/lang/Class;
    .locals 0

    .line 61
    iget-object p0, p0, Lorg/jf/dexlib2/analysis/reflection/ReflectionClassDef;->cls:Ljava/lang/Class;

    return-object p0
.end method


# virtual methods
.method public getAccessFlags()I
    .locals 0

    .line 71
    iget-object p0, p0, Lorg/jf/dexlib2/analysis/reflection/ReflectionClassDef;->cls:Ljava/lang/Class;

    invoke-virtual {p0}, Ljava/lang/Class;->getModifiers()I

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

    .line 111
    invoke-static {}, Lorg/jf/util/collection/EmptySet;->of()Lorg/jf/util/collection/EmptySet;

    move-result-object p0

    return-object p0
.end method

.method public getDirectMethods()Ljava/lang/Iterable;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/lang/Iterable<",
            "+",
            "Lorg/jf/dexlib2/iface/Method;",
            ">;"
        }
    .end annotation

    .line 190
    new-instance v0, Lorg/jf/dexlib2/analysis/reflection/ReflectionClassDef$5;

    invoke-direct {v0, p0}, Lorg/jf/dexlib2/analysis/reflection/ReflectionClassDef$5;-><init>(Lorg/jf/dexlib2/analysis/reflection/ReflectionClassDef;)V

    return-object v0
.end method

.method public bridge synthetic getFields()Ljava/lang/Iterable;
    .locals 0

    .line 61
    invoke-virtual {p0}, Lorg/jf/dexlib2/analysis/reflection/ReflectionClassDef;->getFields()Ljava/util/Set;

    move-result-object p0

    return-object p0
.end method

.method public getFields()Ljava/util/Set;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "+",
            "Lorg/jf/dexlib2/iface/Field;",
            ">;"
        }
    .end annotation

    .line 170
    new-instance v0, Lorg/jf/dexlib2/analysis/reflection/ReflectionClassDef$4;

    invoke-direct {v0, p0}, Lorg/jf/dexlib2/analysis/reflection/ReflectionClassDef$4;-><init>(Lorg/jf/dexlib2/analysis/reflection/ReflectionClassDef;)V

    return-object v0
.end method

.method public getInstanceFields()Ljava/lang/Iterable;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/lang/Iterable<",
            "+",
            "Lorg/jf/dexlib2/iface/Field;",
            ">;"
        }
    .end annotation

    .line 144
    new-instance v0, Lorg/jf/dexlib2/analysis/reflection/ReflectionClassDef$3;

    invoke-direct {v0, p0}, Lorg/jf/dexlib2/analysis/reflection/ReflectionClassDef$3;-><init>(Lorg/jf/dexlib2/analysis/reflection/ReflectionClassDef;)V

    return-object v0
.end method

.method public getInterfaces()Ljava/util/List;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 90
    iget-object v0, p0, Lorg/jf/dexlib2/analysis/reflection/ReflectionClassDef;->cls:Ljava/lang/Class;

    invoke-virtual {v0}, Ljava/lang/Class;->getInterfaces()[Ljava/lang/Class;

    move-result-object v0

    invoke-static {v0}, Lorg/jf/util/collection/Iterables;->forArray([Ljava/lang/Object;)Ljava/util/Iterator;

    move-result-object v0

    new-instance v1, Lorg/jf/dexlib2/analysis/reflection/ReflectionClassDef$1;

    invoke-direct {v1, p0}, Lorg/jf/dexlib2/analysis/reflection/ReflectionClassDef$1;-><init>(Lorg/jf/dexlib2/analysis/reflection/ReflectionClassDef;)V

    invoke-static {v0, v1}, Lorg/jf/util/collection/Iterables;->transform(Ljava/util/Iterator;Ljava/util/function/Function;)Ljava/util/Iterator;

    move-result-object p0

    invoke-static {p0}, Lorg/jf/util/collection/ListUtil;->copyOf(Ljava/util/Iterator;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic getMethods()Ljava/lang/Iterable;
    .locals 0

    .line 61
    invoke-virtual {p0}, Lorg/jf/dexlib2/analysis/reflection/ReflectionClassDef;->getMethods()Ljava/util/Set;

    move-result-object p0

    return-object p0
.end method

.method public getMethods()Ljava/util/Set;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "+",
            "Lorg/jf/dexlib2/iface/Method;",
            ">;"
        }
    .end annotation

    .line 247
    new-instance v0, Lorg/jf/dexlib2/analysis/reflection/ReflectionClassDef$7;

    invoke-direct {v0, p0}, Lorg/jf/dexlib2/analysis/reflection/ReflectionClassDef$7;-><init>(Lorg/jf/dexlib2/analysis/reflection/ReflectionClassDef;)V

    return-object v0
.end method

.method public getSourceFile()Ljava/lang/String;
    .locals 0

    const/4 p0, 0x0

    return-object p0
.end method

.method public getStaticFields()Ljava/lang/Iterable;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/lang/Iterable<",
            "+",
            "Lorg/jf/dexlib2/iface/Field;",
            ">;"
        }
    .end annotation

    .line 117
    new-instance v0, Lorg/jf/dexlib2/analysis/reflection/ReflectionClassDef$2;

    invoke-direct {v0, p0}, Lorg/jf/dexlib2/analysis/reflection/ReflectionClassDef$2;-><init>(Lorg/jf/dexlib2/analysis/reflection/ReflectionClassDef;)V

    return-object v0
.end method

.method public getSuperclass()Ljava/lang/String;
    .locals 1

    .line 77
    iget-object v0, p0, Lorg/jf/dexlib2/analysis/reflection/ReflectionClassDef;->cls:Ljava/lang/Class;

    invoke-virtual {v0}, Ljava/lang/Class;->getModifiers()I

    move-result v0

    invoke-static {v0}, Ljava/lang/reflect/Modifier;->isInterface(I)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 78
    const-string p0, "Ljava/lang/Object;"

    return-object p0

    .line 80
    :cond_0
    iget-object p0, p0, Lorg/jf/dexlib2/analysis/reflection/ReflectionClassDef;->cls:Ljava/lang/Class;

    invoke-virtual {p0}, Ljava/lang/Class;->getSuperclass()Ljava/lang/Class;

    move-result-object p0

    if-nez p0, :cond_1

    const/4 p0, 0x0

    return-object p0

    .line 84
    :cond_1
    invoke-virtual {p0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lorg/jf/dexlib2/analysis/reflection/util/ReflectionUtils;->javaToDexName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getType()Ljava/lang/String;
    .locals 0

    .line 279
    iget-object p0, p0, Lorg/jf/dexlib2/analysis/reflection/ReflectionClassDef;->cls:Ljava/lang/Class;

    invoke-virtual {p0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lorg/jf/dexlib2/analysis/reflection/util/ReflectionUtils;->javaToDexName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getVirtualMethods()Ljava/lang/Iterable;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/lang/Iterable<",
            "+",
            "Lorg/jf/dexlib2/iface/Method;",
            ">;"
        }
    .end annotation

    .line 223
    new-instance v0, Lorg/jf/dexlib2/analysis/reflection/ReflectionClassDef$6;

    invoke-direct {v0, p0}, Lorg/jf/dexlib2/analysis/reflection/ReflectionClassDef$6;-><init>(Lorg/jf/dexlib2/analysis/reflection/ReflectionClassDef;)V

    return-object v0
.end method
