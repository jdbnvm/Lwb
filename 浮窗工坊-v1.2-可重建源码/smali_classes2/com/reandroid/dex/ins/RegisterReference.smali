.class public Lcom/reandroid/dex/ins/RegisterReference;
.super Lcom/reandroid/dex/common/Register;
.source "RegisterReference.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/reandroid/dex/ins/RegisterReference$Editor;
    }
.end annotation


# instance fields
.field private final index:I

.field private final registersSet:Lcom/reandroid/dex/ins/RegistersSet;


# direct methods
.method public constructor <init>(Lcom/reandroid/dex/common/RegistersTable;Lcom/reandroid/dex/ins/RegistersSet;I)V
    .locals 1

    const/4 v0, 0x0

    .line 28
    invoke-direct {p0, v0, v0, p1}, Lcom/reandroid/dex/common/Register;-><init>(IZLcom/reandroid/dex/common/RegistersTable;)V

    .line 29
    iput-object p2, p0, Lcom/reandroid/dex/ins/RegisterReference;->registersSet:Lcom/reandroid/dex/ins/RegistersSet;

    .line 30
    iput p3, p0, Lcom/reandroid/dex/ins/RegisterReference;->index:I

    return-void
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    const/4 v1, 0x0

    if-eqz p1, :cond_1

    .line 79
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    if-ne v2, v3, :cond_1

    .line 82
    check-cast p1, Lcom/reandroid/dex/ins/RegisterReference;

    .line 83
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/RegisterReference;->isParameter()Z

    move-result v2

    invoke-virtual {p1}, Lcom/reandroid/dex/ins/RegisterReference;->isParameter()Z

    move-result v3

    if-ne v2, v3, :cond_1

    .line 84
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/RegisterReference;->getNumber()I

    move-result p0

    invoke-virtual {p1}, Lcom/reandroid/dex/ins/RegisterReference;->getNumber()I

    move-result p1

    if-ne p0, p1, :cond_1

    return v0

    :cond_1
    return v1
.end method

.method public getIndex()I
    .locals 0

    .line 57
    iget p0, p0, Lcom/reandroid/dex/ins/RegisterReference;->index:I

    return p0
.end method

.method public getLimit()I
    .locals 1

    .line 71
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/RegisterReference;->getRegistersSet()Lcom/reandroid/dex/ins/RegistersSet;

    move-result-object v0

    invoke-interface {v0}, Lcom/reandroid/dex/ins/RegistersSet;->getRegisterFormat()Lcom/reandroid/dex/common/RegisterFormat;

    move-result-object v0

    invoke-virtual {p0}, Lcom/reandroid/dex/ins/RegisterReference;->getIndex()I

    move-result p0

    invoke-virtual {v0, p0}, Lcom/reandroid/dex/common/RegisterFormat;->limit(I)I

    move-result p0

    return p0
.end method

.method public getLocalRegistersCount()I
    .locals 1

    .line 61
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/RegisterReference;->getRegistersTable()Lcom/reandroid/dex/common/RegistersTable;

    move-result-object p0

    .line 62
    invoke-interface {p0}, Lcom/reandroid/dex/common/RegistersTable;->getRegistersCount()I

    move-result v0

    invoke-interface {p0}, Lcom/reandroid/dex/common/RegistersTable;->getParameterRegistersCount()I

    move-result p0

    sub-int/2addr v0, p0

    return v0
.end method

.method public getNumber()I
    .locals 1

    .line 39
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/RegisterReference;->getValue()I

    move-result v0

    .line 40
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/RegisterReference;->getLocalRegistersCount()I

    move-result p0

    if-lt v0, p0, :cond_0

    sub-int/2addr v0, p0

    :cond_0
    return v0
.end method

.method public getRegisterType()Lcom/reandroid/dex/common/RegisterType;
    .locals 1

    .line 68
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/RegisterReference;->getRegistersSet()Lcom/reandroid/dex/ins/RegistersSet;

    move-result-object v0

    invoke-interface {v0}, Lcom/reandroid/dex/ins/RegistersSet;->getRegisterFormat()Lcom/reandroid/dex/common/RegisterFormat;

    move-result-object v0

    invoke-virtual {p0}, Lcom/reandroid/dex/ins/RegisterReference;->getIndex()I

    move-result p0

    invoke-virtual {v0, p0}, Lcom/reandroid/dex/common/RegisterFormat;->get(I)Lcom/reandroid/dex/common/RegisterType;

    move-result-object p0

    return-object p0
.end method

.method public getRegistersSet()Lcom/reandroid/dex/ins/RegistersSet;
    .locals 0

    .line 65
    iget-object p0, p0, Lcom/reandroid/dex/ins/RegisterReference;->registersSet:Lcom/reandroid/dex/ins/RegistersSet;

    return-object p0
.end method

.method public getValue()I
    .locals 1

    .line 51
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/RegisterReference;->getRegistersSet()Lcom/reandroid/dex/ins/RegistersSet;

    move-result-object v0

    invoke-virtual {p0}, Lcom/reandroid/dex/ins/RegisterReference;->getIndex()I

    move-result p0

    invoke-interface {v0, p0}, Lcom/reandroid/dex/ins/RegistersSet;->getRegister(I)I

    move-result p0

    return p0
.end method

.method public isParameter()Z
    .locals 1

    .line 48
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/RegisterReference;->getValue()I

    move-result v0

    invoke-virtual {p0}, Lcom/reandroid/dex/ins/RegisterReference;->getLocalRegistersCount()I

    move-result p0

    if-lt v0, p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public setRegisterValue(I)V
    .locals 1

    .line 54
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/RegisterReference;->getRegistersSet()Lcom/reandroid/dex/ins/RegistersSet;

    move-result-object v0

    invoke-virtual {p0}, Lcom/reandroid/dex/ins/RegisterReference;->getIndex()I

    move-result p0

    invoke-interface {v0, p0, p1}, Lcom/reandroid/dex/ins/RegistersSet;->setRegister(II)V

    return-void
.end method

.method public toEditor()Lcom/reandroid/dex/ins/RegisterReference$Editor;
    .locals 1

    .line 34
    new-instance v0, Lcom/reandroid/dex/ins/RegisterReference$Editor;

    invoke-direct {v0, p0}, Lcom/reandroid/dex/ins/RegisterReference$Editor;-><init>(Lcom/reandroid/dex/ins/RegisterReference;)V

    return-object v0
.end method
