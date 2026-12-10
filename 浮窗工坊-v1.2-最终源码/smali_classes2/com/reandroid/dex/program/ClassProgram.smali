.class public interface abstract Lcom/reandroid/dex/program/ClassProgram;
.super Ljava/lang/Object;
.source "ClassProgram.java"

# interfaces
.implements Lcom/reandroid/dex/program/AccessibleProgram;


# virtual methods
.method public declaredFields()Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "+",
            "Lcom/reandroid/dex/program/FieldProgram;",
            ">;"
        }
    .end annotation

    .line 39
    invoke-interface {p0}, Lcom/reandroid/dex/program/ClassProgram;->getStaticFields()Ljava/util/Iterator;

    move-result-object v0

    invoke-interface {p0}, Lcom/reandroid/dex/program/ClassProgram;->getInstanceFields()Ljava/util/Iterator;

    move-result-object p0

    invoke-static {v0, p0}, Lcom/reandroid/utils/collection/CombiningIterator;->two(Ljava/util/Iterator;Ljava/util/Iterator;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public declaredMethods()Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "+",
            "Lcom/reandroid/dex/program/MethodProgram;",
            ">;"
        }
    .end annotation

    .line 69
    invoke-interface {p0}, Lcom/reandroid/dex/program/ClassProgram;->getDirectMethods()Ljava/util/Iterator;

    move-result-object v0

    invoke-interface {p0}, Lcom/reandroid/dex/program/ClassProgram;->getVirtualMethods()Ljava/util/Iterator;

    move-result-object p0

    invoke-static {v0, p0}, Lcom/reandroid/utils/collection/CombiningIterator;->two(Ljava/util/Iterator;Ljava/util/Iterator;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public getDeclaredFields()Ljava/util/Iterator;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "+",
            "Lcom/reandroid/dex/program/FieldProgram;",
            ">;"
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 44
    invoke-interface {p0}, Lcom/reandroid/dex/program/ClassProgram;->declaredFields()Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public getDeclaredFieldsCount()I
    .locals 1

    .line 53
    invoke-interface {p0}, Lcom/reandroid/dex/program/ClassProgram;->getStaticFieldsCount()I

    move-result v0

    invoke-interface {p0}, Lcom/reandroid/dex/program/ClassProgram;->getInstanceFieldsCount()I

    move-result p0

    add-int/2addr v0, p0

    return v0
.end method

.method public getDeclaredMethods()Ljava/util/Iterator;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "+",
            "Lcom/reandroid/dex/program/MethodProgram;",
            ">;"
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 74
    invoke-interface {p0}, Lcom/reandroid/dex/program/ClassProgram;->declaredMethods()Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public getDeclaredMethodsCount()I
    .locals 1

    .line 83
    invoke-interface {p0}, Lcom/reandroid/dex/program/ClassProgram;->getDirectMethodsCount()I

    move-result v0

    invoke-interface {p0}, Lcom/reandroid/dex/program/ClassProgram;->getVirtualMethodsCount()I

    move-result p0

    add-int/2addr v0, p0

    return v0
.end method

.method public abstract getDirectMethods()Ljava/util/Iterator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "+",
            "Lcom/reandroid/dex/program/MethodProgram;",
            ">;"
        }
    .end annotation
.end method

.method public getDirectMethodsCount()I
    .locals 0

    .line 77
    invoke-interface {p0}, Lcom/reandroid/dex/program/ClassProgram;->getDirectMethods()Ljava/util/Iterator;

    move-result-object p0

    invoke-static {p0}, Lcom/reandroid/utils/collection/CollectionUtil;->count(Ljava/util/Iterator;)I

    move-result p0

    return p0
.end method

.method public getElementType()Ljava/lang/annotation/ElementType;
    .locals 0

    .line 97
    sget-object p0, Ljava/lang/annotation/ElementType;->TYPE:Ljava/lang/annotation/ElementType;

    return-object p0
.end method

.method public abstract getInstanceFields()Ljava/util/Iterator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "+",
            "Lcom/reandroid/dex/program/FieldProgram;",
            ">;"
        }
    .end annotation
.end method

.method public getInstanceFieldsCount()I
    .locals 0

    .line 50
    invoke-interface {p0}, Lcom/reandroid/dex/program/ClassProgram;->getInstanceFields()Ljava/util/Iterator;

    move-result-object p0

    invoke-static {p0}, Lcom/reandroid/utils/collection/CollectionUtil;->count(Ljava/util/Iterator;)I

    move-result p0

    return p0
.end method

.method public abstract getInterfacesKey()Lcom/reandroid/dex/key/TypeListKey;
.end method

.method public bridge synthetic getKey()Lcom/reandroid/dex/key/ProgramKey;
    .locals 0

    .line 27
    invoke-interface {p0}, Lcom/reandroid/dex/program/ClassProgram;->getKey()Lcom/reandroid/dex/key/TypeKey;

    move-result-object p0

    return-object p0
.end method

.method public abstract getKey()Lcom/reandroid/dex/key/TypeKey;
.end method

.method public abstract getSourceFileName()Ljava/lang/String;
.end method

.method public abstract getStaticFields()Ljava/util/Iterator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "+",
            "Lcom/reandroid/dex/program/FieldProgram;",
            ">;"
        }
    .end annotation
.end method

.method public getStaticFieldsCount()I
    .locals 0

    .line 47
    invoke-interface {p0}, Lcom/reandroid/dex/program/ClassProgram;->getStaticFields()Ljava/util/Iterator;

    move-result-object p0

    invoke-static {p0}, Lcom/reandroid/utils/collection/CollectionUtil;->count(Ljava/util/Iterator;)I

    move-result p0

    return p0
.end method

.method public abstract getSuperClassKey()Lcom/reandroid/dex/key/TypeKey;
.end method

.method public abstract getVirtualMethods()Ljava/util/Iterator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "+",
            "Lcom/reandroid/dex/program/MethodProgram;",
            ">;"
        }
    .end annotation
.end method

.method public getVirtualMethodsCount()I
    .locals 0

    .line 80
    invoke-interface {p0}, Lcom/reandroid/dex/program/ClassProgram;->getVirtualMethods()Ljava/util/Iterator;

    move-result-object p0

    invoke-static {p0}, Lcom/reandroid/utils/collection/CollectionUtil;->count(Ljava/util/Iterator;)I

    move-result p0

    return p0
.end method

.method public hasDeclaredFields()Z
    .locals 1

    .line 62
    invoke-interface {p0}, Lcom/reandroid/dex/program/ClassProgram;->hasStaticFields()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-interface {p0}, Lcom/reandroid/dex/program/ClassProgram;->hasInstanceFields()Z

    move-result p0

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    const/4 p0, 0x1

    return p0
.end method

.method public hasDeclaredMethods()Z
    .locals 1

    .line 92
    invoke-interface {p0}, Lcom/reandroid/dex/program/ClassProgram;->hasDirectMethods()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-interface {p0}, Lcom/reandroid/dex/program/ClassProgram;->hasVirtualMethods()Z

    move-result p0

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    const/4 p0, 0x1

    return p0
.end method

.method public hasDirectMethods()Z
    .locals 0

    .line 86
    invoke-interface {p0}, Lcom/reandroid/dex/program/ClassProgram;->getDirectMethods()Ljava/util/Iterator;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p0

    return p0
.end method

.method public hasInstanceFields()Z
    .locals 0

    .line 59
    invoke-interface {p0}, Lcom/reandroid/dex/program/ClassProgram;->getInstanceFields()Ljava/util/Iterator;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p0

    return p0
.end method

.method public hasStaticFields()Z
    .locals 0

    .line 56
    invoke-interface {p0}, Lcom/reandroid/dex/program/ClassProgram;->getStaticFields()Ljava/util/Iterator;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p0

    return p0
.end method

.method public hasVirtualMethods()Z
    .locals 0

    .line 89
    invoke-interface {p0}, Lcom/reandroid/dex/program/ClassProgram;->getVirtualMethods()Ljava/util/Iterator;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p0

    return p0
.end method

.method public isAnnotation()Z
    .locals 1

    .line 107
    sget-object v0, Lcom/reandroid/dex/common/AccessFlag;->ANNOTATION:Lcom/reandroid/dex/common/AccessFlag;

    invoke-interface {p0}, Lcom/reandroid/dex/program/ClassProgram;->getAccessFlagsValue()I

    move-result p0

    invoke-virtual {v0, p0}, Lcom/reandroid/dex/common/AccessFlag;->isSet(I)Z

    move-result p0

    return p0
.end method

.method public isEnum()Z
    .locals 1

    .line 104
    sget-object v0, Lcom/reandroid/dex/common/AccessFlag;->ENUM:Lcom/reandroid/dex/common/AccessFlag;

    invoke-interface {p0}, Lcom/reandroid/dex/program/ClassProgram;->getAccessFlagsValue()I

    move-result p0

    invoke-virtual {v0, p0}, Lcom/reandroid/dex/common/AccessFlag;->isSet(I)Z

    move-result p0

    return p0
.end method

.method public isInterface()Z
    .locals 1

    .line 101
    sget-object v0, Lcom/reandroid/dex/common/AccessFlag;->INTERFACE:Lcom/reandroid/dex/common/AccessFlag;

    invoke-interface {p0}, Lcom/reandroid/dex/program/ClassProgram;->getAccessFlagsValue()I

    move-result p0

    invoke-virtual {v0, p0}, Lcom/reandroid/dex/common/AccessFlag;->isSet(I)Z

    move-result p0

    return p0
.end method
