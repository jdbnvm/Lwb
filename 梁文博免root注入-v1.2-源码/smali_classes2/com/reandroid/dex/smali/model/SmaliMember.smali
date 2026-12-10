.class public abstract Lcom/reandroid/dex/smali/model/SmaliMember;
.super Lcom/reandroid/dex/smali/model/SmaliDef;

# interfaces
.implements Lcom/reandroid/dex/program/MemberProgram;


# instance fields
.field private hiddenApiFlagsValue:I


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Lcom/reandroid/dex/smali/model/SmaliDef;-><init>()V

    sget v0, Lcom/reandroid/dex/common/HiddenApiFlag;->NO_RESTRICTION:I

    iput v0, p0, Lcom/reandroid/dex/smali/model/SmaliMember;->hiddenApiFlagsValue:I

    return-void
.end method


# virtual methods
.method public getHiddenApiFlagsValue()I
    .locals 0

    iget p0, p0, Lcom/reandroid/dex/smali/model/SmaliMember;->hiddenApiFlagsValue:I

    return p0
.end method

.method public abstract getKey()Lcom/reandroid/dex/key/MemberKey;
.end method

.method public bridge synthetic getKey()Lcom/reandroid/dex/key/ProgramKey;
    .locals 0

    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliMember;->getKey()Lcom/reandroid/dex/key/MemberKey;

    move-result-object p0

    return-object p0
.end method

.method public setHiddenApiFlagsValue(I)V
    .locals 0

    iput p1, p0, Lcom/reandroid/dex/smali/model/SmaliMember;->hiddenApiFlagsValue:I

    return-void
.end method
