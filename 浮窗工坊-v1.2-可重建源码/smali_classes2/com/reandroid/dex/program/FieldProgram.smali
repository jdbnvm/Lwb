.class public interface abstract Lcom/reandroid/dex/program/FieldProgram;
.super Ljava/lang/Object;
.source "FieldProgram.java"

# interfaces
.implements Lcom/reandroid/dex/program/MemberProgram;


# virtual methods
.method public getElementType()Ljava/lang/annotation/ElementType;
    .locals 0

    .line 35
    sget-object p0, Ljava/lang/annotation/ElementType;->FIELD:Ljava/lang/annotation/ElementType;

    return-object p0
.end method

.method public abstract getKey()Lcom/reandroid/dex/key/FieldKey;
.end method

.method public bridge synthetic getKey()Lcom/reandroid/dex/key/MemberKey;
    .locals 0

    .line 24
    invoke-interface {p0}, Lcom/reandroid/dex/program/FieldProgram;->getKey()Lcom/reandroid/dex/key/FieldKey;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic getKey()Lcom/reandroid/dex/key/ProgramKey;
    .locals 0

    .line 24
    invoke-interface {p0}, Lcom/reandroid/dex/program/FieldProgram;->getKey()Lcom/reandroid/dex/key/FieldKey;

    move-result-object p0

    return-object p0
.end method

.method public abstract getStaticValue()Lcom/reandroid/dex/key/Key;
.end method

.method public isEnum()Z
    .locals 1

    .line 31
    sget-object v0, Lcom/reandroid/dex/common/AccessFlag;->ENUM:Lcom/reandroid/dex/common/AccessFlag;

    invoke-interface {p0}, Lcom/reandroid/dex/program/FieldProgram;->getAccessFlagsValue()I

    move-result p0

    invoke-virtual {v0, p0}, Lcom/reandroid/dex/common/AccessFlag;->isSet(I)Z

    move-result p0

    return p0
.end method

.method public isInstance()Z
    .locals 0

    .line 38
    invoke-interface {p0}, Lcom/reandroid/dex/program/FieldProgram;->isStatic()Z

    move-result p0

    xor-int/lit8 p0, p0, 0x1

    return p0
.end method
