.class public interface abstract Lcom/reandroid/dex/common/RegistersTable;
.super Ljava/lang/Object;
.source "RegistersTable.java"


# virtual methods
.method public abstract ensureLocalRegistersCount(I)Z
.end method

.method public getLocalRegistersCount()I
    .locals 1

    .line 31
    invoke-interface {p0}, Lcom/reandroid/dex/common/RegistersTable;->getRegistersCount()I

    move-result v0

    invoke-interface {p0}, Lcom/reandroid/dex/common/RegistersTable;->getParameterRegistersCount()I

    move-result p0

    sub-int/2addr v0, p0

    return v0
.end method

.method public abstract getParameterRegistersCount()I
.end method

.method public getRegisterFor(I)Lcom/reandroid/dex/common/Register;
    .locals 1

    .line 35
    invoke-interface {p0}, Lcom/reandroid/dex/common/RegistersTable;->getLocalRegistersCount()I

    move-result p0

    if-lt p1, p0, :cond_0

    sub-int/2addr p1, p0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    .line 40
    :goto_0
    new-instance v0, Lcom/reandroid/dex/common/Register;

    invoke-direct {v0, p1, p0}, Lcom/reandroid/dex/common/Register;-><init>(IZ)V

    return-object v0
.end method

.method public getRegisterValue(Lcom/reandroid/dex/common/Register;)I
    .locals 1

    .line 43
    invoke-virtual {p1}, Lcom/reandroid/dex/common/Register;->getNumber()I

    move-result v0

    .line 44
    invoke-virtual {p1}, Lcom/reandroid/dex/common/Register;->isParameter()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 45
    invoke-interface {p0}, Lcom/reandroid/dex/common/RegistersTable;->getLocalRegistersCount()I

    move-result p0

    add-int/2addr v0, p0

    :cond_0
    return v0
.end method

.method public getRegisters(Lcom/reandroid/dex/ins/RegistersSet;)Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/ins/RegistersSet;",
            ")",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/common/Register;",
            ">;"
        }
    .end annotation

    .line 50
    new-instance v0, Lcom/reandroid/dex/common/RegistersTable$1;

    invoke-direct {v0, p0, p1}, Lcom/reandroid/dex/common/RegistersTable$1;-><init>(Lcom/reandroid/dex/common/RegistersTable;Lcom/reandroid/dex/ins/RegistersSet;)V

    return-object v0
.end method

.method public abstract getRegistersCount()I
.end method

.method public abstract setParameterRegistersCount(I)V
.end method

.method public abstract setRegistersCount(I)V
.end method
