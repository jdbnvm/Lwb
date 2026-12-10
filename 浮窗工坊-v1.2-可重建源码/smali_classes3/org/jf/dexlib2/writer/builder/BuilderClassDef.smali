.class public Lorg/jf/dexlib2/writer/builder/BuilderClassDef;
.super Lorg/jf/dexlib2/base/reference/BaseTypeReference;
.source "BuilderClassDef.java"

# interfaces
.implements Lorg/jf/dexlib2/iface/ClassDef;


# instance fields
.field final accessFlags:I

.field annotationDirectoryOffset:I

.field final annotations:Lorg/jf/dexlib2/writer/builder/BuilderAnnotationSet;

.field classDefIndex:I

.field final directMethods:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Lorg/jf/dexlib2/writer/builder/BuilderMethod;",
            ">;"
        }
    .end annotation
.end field

.field final instanceFields:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Lorg/jf/dexlib2/writer/builder/BuilderField;",
            ">;"
        }
    .end annotation
.end field

.field final interfaces:Lorg/jf/dexlib2/writer/builder/BuilderTypeList;

.field final sourceFile:Lorg/jf/dexlib2/writer/builder/BuilderStringReference;

.field final staticFields:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Lorg/jf/dexlib2/writer/builder/BuilderField;",
            ">;"
        }
    .end annotation
.end field

.field final staticInitializers:Lorg/jf/dexlib2/writer/builder/BuilderEncodedValues$BuilderArrayEncodedValue;

.field final superclass:Lorg/jf/dexlib2/writer/builder/BuilderTypeReference;

.field final type:Lorg/jf/dexlib2/writer/builder/BuilderTypeReference;

.field final virtualMethods:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Lorg/jf/dexlib2/writer/builder/BuilderMethod;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>(Lorg/jf/dexlib2/writer/builder/BuilderTypeReference;ILorg/jf/dexlib2/writer/builder/BuilderTypeReference;Lorg/jf/dexlib2/writer/builder/BuilderTypeList;Lorg/jf/dexlib2/writer/builder/BuilderStringReference;Lorg/jf/dexlib2/writer/builder/BuilderAnnotationSet;Ljava/util/Set;Ljava/util/Set;Ljava/lang/Iterable;Lorg/jf/dexlib2/writer/builder/BuilderEncodedValues$BuilderArrayEncodedValue;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/jf/dexlib2/writer/builder/BuilderTypeReference;",
            "I",
            "Lorg/jf/dexlib2/writer/builder/BuilderTypeReference;",
            "Lorg/jf/dexlib2/writer/builder/BuilderTypeList;",
            "Lorg/jf/dexlib2/writer/builder/BuilderStringReference;",
            "Lorg/jf/dexlib2/writer/builder/BuilderAnnotationSet;",
            "Ljava/util/Set<",
            "Lorg/jf/dexlib2/writer/builder/BuilderField;",
            ">;",
            "Ljava/util/Set<",
            "Lorg/jf/dexlib2/writer/builder/BuilderField;",
            ">;",
            "Ljava/lang/Iterable<",
            "+",
            "Lorg/jf/dexlib2/writer/builder/BuilderMethod;",
            ">;",
            "Lorg/jf/dexlib2/writer/builder/BuilderEncodedValues$BuilderArrayEncodedValue;",
            ")V"
        }
    .end annotation

    .line 76
    invoke-direct {p0}, Lorg/jf/dexlib2/base/reference/BaseTypeReference;-><init>()V

    const/4 v0, -0x1

    .line 64
    iput v0, p0, Lorg/jf/dexlib2/writer/builder/BuilderClassDef;->classDefIndex:I

    const/4 v0, 0x0

    .line 65
    iput v0, p0, Lorg/jf/dexlib2/writer/builder/BuilderClassDef;->annotationDirectoryOffset:I

    if-nez p9, :cond_0

    .line 78
    invoke-static {}, Lorg/jf/util/collection/ListUtil;->of()Ljava/util/ArrayList;

    move-result-object p9

    :cond_0
    if-nez p7, :cond_1

    .line 81
    invoke-static {}, Lorg/jf/util/collection/ArraySet;->of()Lorg/jf/util/collection/ArraySet;

    move-result-object p7

    :cond_1
    if-nez p8, :cond_2

    .line 84
    invoke-static {}, Lorg/jf/util/collection/ArraySet;->of()Lorg/jf/util/collection/ArraySet;

    move-result-object p8

    .line 87
    :cond_2
    iput-object p1, p0, Lorg/jf/dexlib2/writer/builder/BuilderClassDef;->type:Lorg/jf/dexlib2/writer/builder/BuilderTypeReference;

    .line 88
    iput p2, p0, Lorg/jf/dexlib2/writer/builder/BuilderClassDef;->accessFlags:I

    .line 89
    iput-object p3, p0, Lorg/jf/dexlib2/writer/builder/BuilderClassDef;->superclass:Lorg/jf/dexlib2/writer/builder/BuilderTypeReference;

    .line 90
    iput-object p4, p0, Lorg/jf/dexlib2/writer/builder/BuilderClassDef;->interfaces:Lorg/jf/dexlib2/writer/builder/BuilderTypeList;

    .line 91
    iput-object p5, p0, Lorg/jf/dexlib2/writer/builder/BuilderClassDef;->sourceFile:Lorg/jf/dexlib2/writer/builder/BuilderStringReference;

    .line 92
    iput-object p6, p0, Lorg/jf/dexlib2/writer/builder/BuilderClassDef;->annotations:Lorg/jf/dexlib2/writer/builder/BuilderAnnotationSet;

    .line 93
    iput-object p7, p0, Lorg/jf/dexlib2/writer/builder/BuilderClassDef;->staticFields:Ljava/util/Set;

    .line 94
    iput-object p8, p0, Lorg/jf/dexlib2/writer/builder/BuilderClassDef;->instanceFields:Ljava/util/Set;

    .line 95
    sget-object p1, Lorg/jf/dexlib2/util/MethodUtil;->METHOD_IS_DIRECT:Ljava/util/function/Predicate;

    invoke-static {p9, p1}, Lorg/jf/util/collection/Iterables;->filter(Ljava/lang/Iterable;Ljava/util/function/Predicate;)Ljava/lang/Iterable;

    move-result-object p1

    invoke-static {p1}, Lorg/jf/util/collection/ArraySet;->copyOf(Ljava/lang/Iterable;)Lorg/jf/util/collection/ArraySet;

    move-result-object p1

    .line 96
    invoke-virtual {p1}, Lorg/jf/util/collection/ArraySet;->sort()Lorg/jf/util/collection/ArraySet;

    move-result-object p1

    iput-object p1, p0, Lorg/jf/dexlib2/writer/builder/BuilderClassDef;->directMethods:Ljava/util/Set;

    .line 97
    sget-object p1, Lorg/jf/dexlib2/util/MethodUtil;->METHOD_IS_VIRTUAL:Ljava/util/function/Predicate;

    invoke-static {p9, p1}, Lorg/jf/util/collection/Iterables;->filter(Ljava/lang/Iterable;Ljava/util/function/Predicate;)Ljava/lang/Iterable;

    move-result-object p1

    invoke-static {p1}, Lorg/jf/util/collection/ArraySet;->copyOf(Ljava/lang/Iterable;)Lorg/jf/util/collection/ArraySet;

    move-result-object p1

    .line 98
    invoke-virtual {p1}, Lorg/jf/util/collection/ArraySet;->sort()Lorg/jf/util/collection/ArraySet;

    move-result-object p1

    iput-object p1, p0, Lorg/jf/dexlib2/writer/builder/BuilderClassDef;->virtualMethods:Ljava/util/Set;

    .line 99
    iput-object p10, p0, Lorg/jf/dexlib2/writer/builder/BuilderClassDef;->staticInitializers:Lorg/jf/dexlib2/writer/builder/BuilderEncodedValues$BuilderArrayEncodedValue;

    return-void
.end method


# virtual methods
.method public getAccessFlags()I
    .locals 0

    .line 106
    iget p0, p0, Lorg/jf/dexlib2/writer/builder/BuilderClassDef;->accessFlags:I

    return p0
.end method

.method public bridge synthetic getAnnotations()Ljava/util/Set;
    .locals 0

    .line 51
    invoke-virtual {p0}, Lorg/jf/dexlib2/writer/builder/BuilderClassDef;->getAnnotations()Lorg/jf/dexlib2/writer/builder/BuilderAnnotationSet;

    move-result-object p0

    return-object p0
.end method

.method public getAnnotations()Lorg/jf/dexlib2/writer/builder/BuilderAnnotationSet;
    .locals 0

    .line 115
    iget-object p0, p0, Lorg/jf/dexlib2/writer/builder/BuilderClassDef;->annotations:Lorg/jf/dexlib2/writer/builder/BuilderAnnotationSet;

    return-object p0
.end method

.method public bridge synthetic getDirectMethods()Ljava/lang/Iterable;
    .locals 0

    .line 51
    invoke-virtual {p0}, Lorg/jf/dexlib2/writer/builder/BuilderClassDef;->getDirectMethods()Ljava/util/Set;

    move-result-object p0

    return-object p0
.end method

.method public getDirectMethods()Ljava/util/Set;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Lorg/jf/dexlib2/writer/builder/BuilderMethod;",
            ">;"
        }
    .end annotation

    .line 124
    iget-object p0, p0, Lorg/jf/dexlib2/writer/builder/BuilderClassDef;->directMethods:Ljava/util/Set;

    return-object p0
.end method

.method public bridge synthetic getFields()Ljava/lang/Iterable;
    .locals 0

    .line 51
    invoke-virtual {p0}, Lorg/jf/dexlib2/writer/builder/BuilderClassDef;->getFields()Ljava/util/Collection;

    move-result-object p0

    return-object p0
.end method

.method public getFields()Ljava/util/Collection;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Collection<",
            "Lorg/jf/dexlib2/writer/builder/BuilderField;",
            ">;"
        }
    .end annotation

    .line 143
    new-instance v0, Lorg/jf/util/collection/ArraySet;

    iget-object v1, p0, Lorg/jf/dexlib2/writer/builder/BuilderClassDef;->staticFields:Ljava/util/Set;

    invoke-interface {v1}, Ljava/util/Set;->size()I

    move-result v1

    iget-object v2, p0, Lorg/jf/dexlib2/writer/builder/BuilderClassDef;->instanceFields:Ljava/util/Set;

    invoke-interface {v2}, Ljava/util/Set;->size()I

    move-result v2

    add-int/2addr v1, v2

    invoke-direct {v0, v1}, Lorg/jf/util/collection/ArraySet;-><init>(I)V

    .line 144
    iget-object v1, p0, Lorg/jf/dexlib2/writer/builder/BuilderClassDef;->staticFields:Ljava/util/Set;

    invoke-virtual {v0, v1}, Lorg/jf/util/collection/ArraySet;->addAll(Ljava/util/Collection;)Z

    .line 145
    iget-object p0, p0, Lorg/jf/dexlib2/writer/builder/BuilderClassDef;->instanceFields:Ljava/util/Set;

    invoke-virtual {v0, p0}, Lorg/jf/util/collection/ArraySet;->addAll(Ljava/util/Collection;)Z

    .line 146
    invoke-virtual {v0}, Lorg/jf/util/collection/ArraySet;->sort()Lorg/jf/util/collection/ArraySet;

    return-object v0
.end method

.method public bridge synthetic getInstanceFields()Ljava/lang/Iterable;
    .locals 0

    .line 51
    invoke-virtual {p0}, Lorg/jf/dexlib2/writer/builder/BuilderClassDef;->getInstanceFields()Ljava/util/Set;

    move-result-object p0

    return-object p0
.end method

.method public getInstanceFields()Ljava/util/Set;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Lorg/jf/dexlib2/writer/builder/BuilderField;",
            ">;"
        }
    .end annotation

    .line 121
    iget-object p0, p0, Lorg/jf/dexlib2/writer/builder/BuilderClassDef;->instanceFields:Ljava/util/Set;

    return-object p0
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

    .line 132
    iget-object v0, p0, Lorg/jf/dexlib2/writer/builder/BuilderClassDef;->interfaces:Lorg/jf/dexlib2/writer/builder/BuilderTypeList;

    new-instance v1, Lorg/jf/dexlib2/writer/builder/BuilderClassDef$1;

    invoke-direct {v1, p0}, Lorg/jf/dexlib2/writer/builder/BuilderClassDef$1;-><init>(Lorg/jf/dexlib2/writer/builder/BuilderClassDef;)V

    invoke-static {v0, v1}, Lorg/jf/util/collection/ListUtil;->transform(Ljava/util/Collection;Ljava/util/function/Function;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic getMethods()Ljava/lang/Iterable;
    .locals 0

    .line 51
    invoke-virtual {p0}, Lorg/jf/dexlib2/writer/builder/BuilderClassDef;->getMethods()Ljava/util/Collection;

    move-result-object p0

    return-object p0
.end method

.method public getMethods()Ljava/util/Collection;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Collection<",
            "Lorg/jf/dexlib2/writer/builder/BuilderMethod;",
            ">;"
        }
    .end annotation

    .line 153
    new-instance v0, Lorg/jf/util/collection/ArraySet;

    iget-object v1, p0, Lorg/jf/dexlib2/writer/builder/BuilderClassDef;->directMethods:Ljava/util/Set;

    invoke-interface {v1}, Ljava/util/Set;->size()I

    move-result v1

    iget-object v2, p0, Lorg/jf/dexlib2/writer/builder/BuilderClassDef;->virtualMethods:Ljava/util/Set;

    invoke-interface {v2}, Ljava/util/Set;->size()I

    move-result v2

    add-int/2addr v1, v2

    invoke-direct {v0, v1}, Lorg/jf/util/collection/ArraySet;-><init>(I)V

    .line 154
    iget-object v1, p0, Lorg/jf/dexlib2/writer/builder/BuilderClassDef;->directMethods:Ljava/util/Set;

    invoke-virtual {v0, v1}, Lorg/jf/util/collection/ArraySet;->addAll(Ljava/util/Collection;)Z

    .line 155
    iget-object p0, p0, Lorg/jf/dexlib2/writer/builder/BuilderClassDef;->virtualMethods:Ljava/util/Set;

    invoke-virtual {v0, p0}, Lorg/jf/util/collection/ArraySet;->addAll(Ljava/util/Collection;)Z

    .line 156
    invoke-virtual {v0}, Lorg/jf/util/collection/ArraySet;->sort()Lorg/jf/util/collection/ArraySet;

    return-object v0
.end method

.method public getSourceFile()Ljava/lang/String;
    .locals 0

    .line 112
    iget-object p0, p0, Lorg/jf/dexlib2/writer/builder/BuilderClassDef;->sourceFile:Lorg/jf/dexlib2/writer/builder/BuilderStringReference;

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    :cond_0
    invoke-virtual {p0}, Lorg/jf/dexlib2/writer/builder/BuilderStringReference;->getString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic getStaticFields()Ljava/lang/Iterable;
    .locals 0

    .line 51
    invoke-virtual {p0}, Lorg/jf/dexlib2/writer/builder/BuilderClassDef;->getStaticFields()Ljava/util/Set;

    move-result-object p0

    return-object p0
.end method

.method public getStaticFields()Ljava/util/Set;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Lorg/jf/dexlib2/writer/builder/BuilderField;",
            ">;"
        }
    .end annotation

    .line 118
    iget-object p0, p0, Lorg/jf/dexlib2/writer/builder/BuilderClassDef;->staticFields:Ljava/util/Set;

    return-object p0
.end method

.method public getSuperclass()Ljava/lang/String;
    .locals 0

    .line 109
    iget-object p0, p0, Lorg/jf/dexlib2/writer/builder/BuilderClassDef;->superclass:Lorg/jf/dexlib2/writer/builder/BuilderTypeReference;

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    :cond_0
    invoke-virtual {p0}, Lorg/jf/dexlib2/writer/builder/BuilderTypeReference;->getType()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getType()Ljava/lang/String;
    .locals 0

    .line 104
    iget-object p0, p0, Lorg/jf/dexlib2/writer/builder/BuilderClassDef;->type:Lorg/jf/dexlib2/writer/builder/BuilderTypeReference;

    invoke-virtual {p0}, Lorg/jf/dexlib2/writer/builder/BuilderTypeReference;->getType()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic getVirtualMethods()Ljava/lang/Iterable;
    .locals 0

    .line 51
    invoke-virtual {p0}, Lorg/jf/dexlib2/writer/builder/BuilderClassDef;->getVirtualMethods()Ljava/util/Set;

    move-result-object p0

    return-object p0
.end method

.method public getVirtualMethods()Ljava/util/Set;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Lorg/jf/dexlib2/writer/builder/BuilderMethod;",
            ">;"
        }
    .end annotation

    .line 127
    iget-object p0, p0, Lorg/jf/dexlib2/writer/builder/BuilderClassDef;->virtualMethods:Ljava/util/Set;

    return-object p0
.end method
