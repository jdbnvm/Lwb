.class Lorg/jf/dexlib2/writer/pool/PoolClassDef;
.super Lorg/jf/dexlib2/base/reference/BaseTypeReference;
.source "PoolClassDef.java"

# interfaces
.implements Lorg/jf/dexlib2/iface/ClassDef;


# instance fields
.field annotationDirectoryOffset:I

.field final classDef:Lorg/jf/dexlib2/iface/ClassDef;

.field classDefIndex:I

.field final directMethods:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Lorg/jf/dexlib2/writer/pool/PoolMethod;",
            ">;"
        }
    .end annotation
.end field

.field final instanceFields:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Lorg/jf/dexlib2/iface/Field;",
            ">;"
        }
    .end annotation
.end field

.field final interfaces:Lorg/jf/dexlib2/writer/pool/TypeListPool$Key;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/jf/dexlib2/writer/pool/TypeListPool$Key<",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation
.end field

.field final staticFields:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Lorg/jf/dexlib2/iface/Field;",
            ">;"
        }
    .end annotation
.end field

.field final virtualMethods:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Lorg/jf/dexlib2/writer/pool/PoolMethod;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>(Lorg/jf/dexlib2/iface/ClassDef;)V
    .locals 2

    .line 59
    invoke-direct {p0}, Lorg/jf/dexlib2/base/reference/BaseTypeReference;-><init>()V

    const/4 v0, -0x1

    .line 56
    iput v0, p0, Lorg/jf/dexlib2/writer/pool/PoolClassDef;->classDefIndex:I

    const/4 v0, 0x0

    .line 57
    iput v0, p0, Lorg/jf/dexlib2/writer/pool/PoolClassDef;->annotationDirectoryOffset:I

    .line 60
    iput-object p1, p0, Lorg/jf/dexlib2/writer/pool/PoolClassDef;->classDef:Lorg/jf/dexlib2/iface/ClassDef;

    .line 62
    new-instance v0, Lorg/jf/dexlib2/writer/pool/TypeListPool$Key;

    invoke-interface {p1}, Lorg/jf/dexlib2/iface/ClassDef;->getInterfaces()Ljava/util/List;

    move-result-object v1

    invoke-static {v1}, Lorg/jf/util/collection/ListUtil;->copyOf(Ljava/util/Collection;)Ljava/util/List;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/jf/dexlib2/writer/pool/TypeListPool$Key;-><init>(Ljava/util/Collection;)V

    iput-object v0, p0, Lorg/jf/dexlib2/writer/pool/PoolClassDef;->interfaces:Lorg/jf/dexlib2/writer/pool/TypeListPool$Key;

    .line 63
    invoke-interface {p1}, Lorg/jf/dexlib2/iface/ClassDef;->getStaticFields()Ljava/lang/Iterable;

    move-result-object v0

    invoke-static {v0}, Lorg/jf/util/collection/ArraySet;->copyOf(Ljava/lang/Iterable;)Lorg/jf/util/collection/ArraySet;

    move-result-object v0

    iput-object v0, p0, Lorg/jf/dexlib2/writer/pool/PoolClassDef;->staticFields:Ljava/util/Set;

    .line 64
    invoke-interface {p1}, Lorg/jf/dexlib2/iface/ClassDef;->getInstanceFields()Ljava/lang/Iterable;

    move-result-object v0

    invoke-static {v0}, Lorg/jf/util/collection/ArraySet;->copyOf(Ljava/lang/Iterable;)Lorg/jf/util/collection/ArraySet;

    move-result-object v0

    iput-object v0, p0, Lorg/jf/dexlib2/writer/pool/PoolClassDef;->instanceFields:Ljava/util/Set;

    .line 66
    invoke-interface {p1}, Lorg/jf/dexlib2/iface/ClassDef;->getDirectMethods()Ljava/lang/Iterable;

    move-result-object v0

    sget-object v1, Lorg/jf/dexlib2/writer/pool/PoolMethod;->TRANSFORM:Ljava/util/function/Function;

    invoke-static {v0, v1}, Lorg/jf/util/collection/Iterables;->transform(Ljava/lang/Iterable;Ljava/util/function/Function;)Ljava/lang/Iterable;

    move-result-object v0

    .line 65
    invoke-static {v0}, Lorg/jf/util/collection/ArraySet;->copyOf(Ljava/lang/Iterable;)Lorg/jf/util/collection/ArraySet;

    move-result-object v0

    iput-object v0, p0, Lorg/jf/dexlib2/writer/pool/PoolClassDef;->directMethods:Ljava/util/Set;

    .line 68
    invoke-interface {p1}, Lorg/jf/dexlib2/iface/ClassDef;->getVirtualMethods()Ljava/lang/Iterable;

    move-result-object p1

    sget-object v0, Lorg/jf/dexlib2/writer/pool/PoolMethod;->TRANSFORM:Ljava/util/function/Function;

    invoke-static {p1, v0}, Lorg/jf/util/collection/Iterables;->transform(Ljava/lang/Iterable;Ljava/util/function/Function;)Ljava/lang/Iterable;

    move-result-object p1

    .line 67
    invoke-static {p1}, Lorg/jf/util/collection/ArraySet;->copyOf(Ljava/lang/Iterable;)Lorg/jf/util/collection/ArraySet;

    move-result-object p1

    iput-object p1, p0, Lorg/jf/dexlib2/writer/pool/PoolClassDef;->virtualMethods:Ljava/util/Set;

    return-void
.end method


# virtual methods
.method public getAccessFlags()I
    .locals 0

    .line 79
    iget-object p0, p0, Lorg/jf/dexlib2/writer/pool/PoolClassDef;->classDef:Lorg/jf/dexlib2/iface/ClassDef;

    invoke-interface {p0}, Lorg/jf/dexlib2/iface/ClassDef;->getAccessFlags()I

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

    .line 103
    iget-object p0, p0, Lorg/jf/dexlib2/writer/pool/PoolClassDef;->classDef:Lorg/jf/dexlib2/iface/ClassDef;

    invoke-interface {p0}, Lorg/jf/dexlib2/iface/ClassDef;->getAnnotations()Ljava/util/Set;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic getDirectMethods()Ljava/lang/Iterable;
    .locals 0

    .line 48
    invoke-virtual {p0}, Lorg/jf/dexlib2/writer/pool/PoolClassDef;->getDirectMethods()Ljava/util/Set;

    move-result-object p0

    return-object p0
.end method

.method public getDirectMethods()Ljava/util/Set;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Lorg/jf/dexlib2/writer/pool/PoolMethod;",
            ">;"
        }
    .end annotation

    .line 128
    iget-object p0, p0, Lorg/jf/dexlib2/writer/pool/PoolClassDef;->directMethods:Ljava/util/Set;

    return-object p0
.end method

.method public bridge synthetic getFields()Ljava/lang/Iterable;
    .locals 0

    .line 48
    invoke-virtual {p0}, Lorg/jf/dexlib2/writer/pool/PoolClassDef;->getFields()Ljava/util/Collection;

    move-result-object p0

    return-object p0
.end method

.method public getFields()Ljava/util/Collection;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Collection<",
            "Lorg/jf/dexlib2/iface/Field;",
            ">;"
        }
    .end annotation

    .line 121
    iget-object v0, p0, Lorg/jf/dexlib2/writer/pool/PoolClassDef;->staticFields:Ljava/util/Set;

    .line 122
    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    iget-object p0, p0, Lorg/jf/dexlib2/writer/pool/PoolClassDef;->instanceFields:Ljava/util/Set;

    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    invoke-static {v0, p0}, Lorg/jf/util/collection/Iterables;->concat(Ljava/util/Iterator;Ljava/util/Iterator;)Ljava/util/Iterator;

    move-result-object p0

    .line 121
    invoke-static {p0}, Lorg/jf/util/collection/ListUtil;->sortedCopy(Ljava/util/Iterator;)Ljava/util/Collection;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic getInstanceFields()Ljava/lang/Iterable;
    .locals 0

    .line 48
    invoke-virtual {p0}, Lorg/jf/dexlib2/writer/pool/PoolClassDef;->getInstanceFields()Ljava/util/Set;

    move-result-object p0

    return-object p0
.end method

.method public getInstanceFields()Ljava/util/Set;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Lorg/jf/dexlib2/iface/Field;",
            ">;"
        }
    .end annotation

    .line 115
    iget-object p0, p0, Lorg/jf/dexlib2/writer/pool/PoolClassDef;->instanceFields:Ljava/util/Set;

    return-object p0
.end method

.method public getInterfaces()Ljava/util/List;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 91
    iget-object p0, p0, Lorg/jf/dexlib2/writer/pool/PoolClassDef;->interfaces:Lorg/jf/dexlib2/writer/pool/TypeListPool$Key;

    iget-object p0, p0, Lorg/jf/dexlib2/writer/pool/TypeListPool$Key;->types:Ljava/util/Collection;

    check-cast p0, Ljava/util/List;

    return-object p0
.end method

.method public bridge synthetic getMethods()Ljava/lang/Iterable;
    .locals 0

    .line 48
    invoke-virtual {p0}, Lorg/jf/dexlib2/writer/pool/PoolClassDef;->getMethods()Ljava/util/Collection;

    move-result-object p0

    return-object p0
.end method

.method public getMethods()Ljava/util/Collection;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Collection<",
            "Lorg/jf/dexlib2/writer/pool/PoolMethod;",
            ">;"
        }
    .end annotation

    .line 140
    iget-object v0, p0, Lorg/jf/dexlib2/writer/pool/PoolClassDef;->directMethods:Ljava/util/Set;

    .line 141
    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    iget-object p0, p0, Lorg/jf/dexlib2/writer/pool/PoolClassDef;->virtualMethods:Ljava/util/Set;

    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    invoke-static {v0, p0}, Lorg/jf/util/collection/Iterables;->concat(Ljava/util/Iterator;Ljava/util/Iterator;)Ljava/util/Iterator;

    move-result-object p0

    .line 140
    invoke-static {p0}, Lorg/jf/util/collection/ListUtil;->sortedCopy(Ljava/util/Iterator;)Ljava/util/Collection;

    move-result-object p0

    return-object p0
.end method

.method public getSourceFile()Ljava/lang/String;
    .locals 0

    .line 97
    iget-object p0, p0, Lorg/jf/dexlib2/writer/pool/PoolClassDef;->classDef:Lorg/jf/dexlib2/iface/ClassDef;

    invoke-interface {p0}, Lorg/jf/dexlib2/iface/ClassDef;->getSourceFile()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic getStaticFields()Ljava/lang/Iterable;
    .locals 0

    .line 48
    invoke-virtual {p0}, Lorg/jf/dexlib2/writer/pool/PoolClassDef;->getStaticFields()Ljava/util/Set;

    move-result-object p0

    return-object p0
.end method

.method public getStaticFields()Ljava/util/Set;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Lorg/jf/dexlib2/iface/Field;",
            ">;"
        }
    .end annotation

    .line 109
    iget-object p0, p0, Lorg/jf/dexlib2/writer/pool/PoolClassDef;->staticFields:Ljava/util/Set;

    return-object p0
.end method

.method public getSuperclass()Ljava/lang/String;
    .locals 0

    .line 85
    iget-object p0, p0, Lorg/jf/dexlib2/writer/pool/PoolClassDef;->classDef:Lorg/jf/dexlib2/iface/ClassDef;

    invoke-interface {p0}, Lorg/jf/dexlib2/iface/ClassDef;->getSuperclass()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getType()Ljava/lang/String;
    .locals 0

    .line 74
    iget-object p0, p0, Lorg/jf/dexlib2/writer/pool/PoolClassDef;->classDef:Lorg/jf/dexlib2/iface/ClassDef;

    invoke-interface {p0}, Lorg/jf/dexlib2/iface/ClassDef;->getType()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic getVirtualMethods()Ljava/lang/Iterable;
    .locals 0

    .line 48
    invoke-virtual {p0}, Lorg/jf/dexlib2/writer/pool/PoolClassDef;->getVirtualMethods()Ljava/util/Set;

    move-result-object p0

    return-object p0
.end method

.method public getVirtualMethods()Ljava/util/Set;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Lorg/jf/dexlib2/writer/pool/PoolMethod;",
            ">;"
        }
    .end annotation

    .line 134
    iget-object p0, p0, Lorg/jf/dexlib2/writer/pool/PoolClassDef;->virtualMethods:Ljava/util/Set;

    return-object p0
.end method
