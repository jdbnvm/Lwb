.class public interface abstract Lcom/reandroid/dex/program/MethodProgram;
.super Ljava/lang/Object;
.source "MethodProgram.java"

# interfaces
.implements Lcom/reandroid/dex/program/MemberProgram;


# virtual methods
.method public getElementType()Ljava/lang/annotation/ElementType;
    .locals 0

    .line 33
    sget-object p0, Ljava/lang/annotation/ElementType;->METHOD:Ljava/lang/annotation/ElementType;

    return-object p0
.end method

.method public bridge synthetic getKey()Lcom/reandroid/dex/key/MemberKey;
    .locals 0

    .line 25
    invoke-interface {p0}, Lcom/reandroid/dex/program/MethodProgram;->getKey()Lcom/reandroid/dex/key/MethodKey;

    move-result-object p0

    return-object p0
.end method

.method public abstract getKey()Lcom/reandroid/dex/key/MethodKey;
.end method

.method public bridge synthetic getKey()Lcom/reandroid/dex/key/ProgramKey;
    .locals 0

    .line 25
    invoke-interface {p0}, Lcom/reandroid/dex/program/MethodProgram;->getKey()Lcom/reandroid/dex/key/MethodKey;

    move-result-object p0

    return-object p0
.end method

.method public getLocalRegistersCount()I
    .locals 1

    .line 53
    invoke-interface {p0}, Lcom/reandroid/dex/program/MethodProgram;->getRegistersCount()I

    move-result v0

    invoke-interface {p0}, Lcom/reandroid/dex/program/MethodProgram;->getParameterRegistersCount()I

    move-result p0

    sub-int/2addr v0, p0

    return v0
.end method

.method public abstract getParameter(I)Lcom/reandroid/dex/program/MethodParameter;
.end method

.method public abstract getParameterRegistersCount()I
.end method

.method public abstract getParameters()Ljava/util/Iterator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "+",
            "Lcom/reandroid/dex/program/MethodParameter;",
            ">;"
        }
    .end annotation
.end method

.method public getParametersCount()I
    .locals 0

    .line 36
    invoke-interface {p0}, Lcom/reandroid/dex/program/MethodProgram;->getProtoKey()Lcom/reandroid/dex/key/ProtoKey;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 38
    invoke-virtual {p0}, Lcom/reandroid/dex/key/ProtoKey;->getParametersCount()I

    move-result p0

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public getProtoKey()Lcom/reandroid/dex/key/ProtoKey;
    .locals 0

    .line 43
    invoke-interface {p0}, Lcom/reandroid/dex/program/MethodProgram;->getKey()Lcom/reandroid/dex/key/MethodKey;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 45
    invoke-virtual {p0}, Lcom/reandroid/dex/key/MethodKey;->getType()Lcom/reandroid/dex/key/ProtoKey;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public abstract getRegistersCount()I
.end method

.method public isBridge()Z
    .locals 1

    .line 60
    sget-object v0, Lcom/reandroid/dex/common/AccessFlag;->BRIDGE:Lcom/reandroid/dex/common/AccessFlag;

    invoke-interface {p0}, Lcom/reandroid/dex/program/MethodProgram;->getAccessFlagsValue()I

    move-result p0

    invoke-virtual {v0, p0}, Lcom/reandroid/dex/common/AccessFlag;->isSet(I)Z

    move-result p0

    return p0
.end method

.method public isConstructor()Z
    .locals 1

    .line 57
    sget-object v0, Lcom/reandroid/dex/common/AccessFlag;->CONSTRUCTOR:Lcom/reandroid/dex/common/AccessFlag;

    invoke-interface {p0}, Lcom/reandroid/dex/program/MethodProgram;->getAccessFlagsValue()I

    move-result p0

    invoke-virtual {v0, p0}, Lcom/reandroid/dex/common/AccessFlag;->isSet(I)Z

    move-result p0

    return p0
.end method

.method public isDirect()Z
    .locals 1

    .line 63
    invoke-interface {p0}, Lcom/reandroid/dex/program/MethodProgram;->isConstructor()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-interface {p0}, Lcom/reandroid/dex/program/MethodProgram;->isStatic()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-interface {p0}, Lcom/reandroid/dex/program/MethodProgram;->isPrivate()Z

    move-result p0

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    const/4 p0, 0x1

    return p0
.end method

.method public isVarArgs()Z
    .locals 1

    .line 69
    sget-object v0, Lcom/reandroid/dex/common/AccessFlag;->VARARGS:Lcom/reandroid/dex/common/AccessFlag;

    invoke-interface {p0}, Lcom/reandroid/dex/program/MethodProgram;->getAccessFlagsValue()I

    move-result p0

    invoke-virtual {v0, p0}, Lcom/reandroid/dex/common/AccessFlag;->isSet(I)Z

    move-result p0

    return p0
.end method

.method public isVirtual()Z
    .locals 0

    .line 66
    invoke-interface {p0}, Lcom/reandroid/dex/program/MethodProgram;->isDirect()Z

    move-result p0

    xor-int/lit8 p0, p0, 0x1

    return p0
.end method
