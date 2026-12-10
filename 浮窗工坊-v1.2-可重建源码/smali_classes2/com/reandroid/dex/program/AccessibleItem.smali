.class public interface abstract Lcom/reandroid/dex/program/AccessibleItem;
.super Ljava/lang/Object;
.source "AccessibleItem.java"


# virtual methods
.method public addAccessFlag(Lcom/reandroid/dex/common/AccessFlag;)V
    .locals 2

    .line 63
    invoke-interface {p0}, Lcom/reandroid/dex/program/AccessibleItem;->getAccessFlagsValue()I

    move-result v0

    .line 64
    invoke-virtual {p1}, Lcom/reandroid/dex/common/AccessFlag;->getValue()I

    move-result p1

    and-int/lit8 v1, p1, 0x7

    if-eqz v1, :cond_0

    and-int/lit8 v0, v0, -0x8

    :cond_0
    or-int/2addr v0, p1

    .line 68
    invoke-interface {p0, v0}, Lcom/reandroid/dex/program/AccessibleItem;->setAccessFlagsValue(I)V

    return-void
.end method

.method public getAccessFlags()Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "+",
            "Lcom/reandroid/dex/common/Modifier;",
            ">;"
        }
    .end annotation

    .line 71
    invoke-interface {p0}, Lcom/reandroid/dex/program/AccessibleItem;->getElementType()Ljava/lang/annotation/ElementType;

    move-result-object v0

    invoke-interface {p0}, Lcom/reandroid/dex/program/AccessibleItem;->getAccessFlagsValue()I

    move-result p0

    invoke-static {v0, p0}, Lcom/reandroid/dex/common/AccessFlag;->valuesOf(Ljava/lang/annotation/ElementType;I)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public abstract getAccessFlagsValue()I
.end method

.method public abstract getElementType()Ljava/lang/annotation/ElementType;
.end method

.method public getModifiers()Ljava/util/Iterator;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "+",
            "Lcom/reandroid/dex/common/Modifier;",
            ">;"
        }
    .end annotation

    .line 60
    invoke-interface {p0}, Lcom/reandroid/dex/program/AccessibleItem;->getAccessFlags()Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public isAbstract()Z
    .locals 1

    .line 55
    sget-object v0, Lcom/reandroid/dex/common/AccessFlag;->ABSTRACT:Lcom/reandroid/dex/common/AccessFlag;

    invoke-interface {p0}, Lcom/reandroid/dex/program/AccessibleItem;->getAccessFlagsValue()I

    move-result p0

    invoke-virtual {v0, p0}, Lcom/reandroid/dex/common/AccessFlag;->isSet(I)Z

    move-result p0

    return p0
.end method

.method public isFinal()Z
    .locals 1

    .line 43
    sget-object v0, Lcom/reandroid/dex/common/AccessFlag;->FINAL:Lcom/reandroid/dex/common/AccessFlag;

    invoke-interface {p0}, Lcom/reandroid/dex/program/AccessibleItem;->getAccessFlagsValue()I

    move-result p0

    invoke-virtual {v0, p0}, Lcom/reandroid/dex/common/AccessFlag;->isSet(I)Z

    move-result p0

    return p0
.end method

.method public isInternal()Z
    .locals 0

    .line 37
    invoke-interface {p0}, Lcom/reandroid/dex/program/AccessibleItem;->getAccessFlagsValue()I

    move-result p0

    and-int/lit8 p0, p0, 0x7

    if-nez p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public isNative()Z
    .locals 1

    .line 49
    sget-object v0, Lcom/reandroid/dex/common/AccessFlag;->NATIVE:Lcom/reandroid/dex/common/AccessFlag;

    invoke-interface {p0}, Lcom/reandroid/dex/program/AccessibleItem;->getAccessFlagsValue()I

    move-result p0

    invoke-virtual {v0, p0}, Lcom/reandroid/dex/common/AccessFlag;->isSet(I)Z

    move-result p0

    return p0
.end method

.method public isPrivate()Z
    .locals 1

    .line 34
    sget-object v0, Lcom/reandroid/dex/common/AccessFlag;->PRIVATE:Lcom/reandroid/dex/common/AccessFlag;

    invoke-interface {p0}, Lcom/reandroid/dex/program/AccessibleItem;->getAccessFlagsValue()I

    move-result p0

    invoke-virtual {v0, p0}, Lcom/reandroid/dex/common/AccessFlag;->isSet(I)Z

    move-result p0

    return p0
.end method

.method public isProtected()Z
    .locals 1

    .line 46
    sget-object v0, Lcom/reandroid/dex/common/AccessFlag;->PROTECTED:Lcom/reandroid/dex/common/AccessFlag;

    invoke-interface {p0}, Lcom/reandroid/dex/program/AccessibleItem;->getAccessFlagsValue()I

    move-result p0

    invoke-virtual {v0, p0}, Lcom/reandroid/dex/common/AccessFlag;->isSet(I)Z

    move-result p0

    return p0
.end method

.method public isPublic()Z
    .locals 1

    .line 31
    sget-object v0, Lcom/reandroid/dex/common/AccessFlag;->PUBLIC:Lcom/reandroid/dex/common/AccessFlag;

    invoke-interface {p0}, Lcom/reandroid/dex/program/AccessibleItem;->getAccessFlagsValue()I

    move-result p0

    invoke-virtual {v0, p0}, Lcom/reandroid/dex/common/AccessFlag;->isSet(I)Z

    move-result p0

    return p0
.end method

.method public isStatic()Z
    .locals 1

    .line 40
    sget-object v0, Lcom/reandroid/dex/common/AccessFlag;->STATIC:Lcom/reandroid/dex/common/AccessFlag;

    invoke-interface {p0}, Lcom/reandroid/dex/program/AccessibleItem;->getAccessFlagsValue()I

    move-result p0

    invoke-virtual {v0, p0}, Lcom/reandroid/dex/common/AccessFlag;->isSet(I)Z

    move-result p0

    return p0
.end method

.method public isSynthetic()Z
    .locals 1

    .line 52
    sget-object v0, Lcom/reandroid/dex/common/AccessFlag;->SYNTHETIC:Lcom/reandroid/dex/common/AccessFlag;

    invoke-interface {p0}, Lcom/reandroid/dex/program/AccessibleItem;->getAccessFlagsValue()I

    move-result p0

    invoke-virtual {v0, p0}, Lcom/reandroid/dex/common/AccessFlag;->isSet(I)Z

    move-result p0

    return p0
.end method

.method public removeAccessFlag(Lcom/reandroid/dex/common/AccessFlag;)V
    .locals 1

    .line 74
    invoke-interface {p0}, Lcom/reandroid/dex/program/AccessibleItem;->getAccessFlagsValue()I

    move-result v0

    invoke-virtual {p1}, Lcom/reandroid/dex/common/AccessFlag;->getValue()I

    move-result p1

    not-int p1, p1

    and-int/2addr v0, p1

    invoke-interface {p0, v0}, Lcom/reandroid/dex/program/AccessibleItem;->setAccessFlagsValue(I)V

    return-void
.end method

.method public abstract setAccessFlagsValue(I)V
.end method
