.class public interface abstract Lcom/reandroid/dex/ins/RegistersSet;
.super Ljava/lang/Object;
.source "RegistersSet.java"


# static fields
.field public static final NO_REGISTERS:Lcom/reandroid/dex/ins/RegistersSet;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 92
    new-instance v0, Lcom/reandroid/dex/ins/RegistersSet$1;

    invoke-direct {v0}, Lcom/reandroid/dex/ins/RegistersSet$1;-><init>()V

    sput-object v0, Lcom/reandroid/dex/ins/RegistersSet;->NO_REGISTERS:Lcom/reandroid/dex/ins/RegistersSet;

    return-void
.end method


# virtual methods
.method public getRegister()I
    .locals 1

    const/4 v0, 0x0

    .line 29
    invoke-interface {p0, v0}, Lcom/reandroid/dex/ins/RegistersSet;->getRegister(I)I

    move-result p0

    return p0
.end method

.method public abstract getRegister(I)I
.end method

.method public getRegisterFormat()Lcom/reandroid/dex/common/RegisterFormat;
    .locals 3

    .line 35
    new-instance v0, Ljava/lang/RuntimeException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "getRegisterFormat not implemented at: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public getRegisters()[I
    .locals 4

    .line 67
    invoke-interface {p0}, Lcom/reandroid/dex/ins/RegistersSet;->getRegistersCount()I

    move-result v0

    if-nez v0, :cond_0

    const/4 v1, 0x0

    goto :goto_0

    .line 72
    :cond_0
    new-array v1, v0, [I

    :goto_0
    const/4 v2, 0x0

    :goto_1
    if-ge v2, v0, :cond_1

    .line 75
    invoke-interface {p0, v2}, Lcom/reandroid/dex/ins/RegistersSet;->getRegister(I)I

    move-result v3

    aput v3, v1, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    :cond_1
    return-object v1
.end method

.method public abstract getRegistersCount()I
.end method

.method public removeRegisterAt(I)Z
    .locals 5

    const/4 v0, 0x0

    if-gez p1, :cond_0

    return v0

    .line 41
    :cond_0
    invoke-interface {p0}, Lcom/reandroid/dex/ins/RegistersSet;->getRegistersCount()I

    move-result v1

    if-lt p1, v1, :cond_1

    return v0

    :cond_1
    const/4 v2, 0x1

    sub-int/2addr v1, v2

    .line 46
    invoke-interface {p0}, Lcom/reandroid/dex/ins/RegistersSet;->getRegisterFormat()Lcom/reandroid/dex/common/RegisterFormat;

    move-result-object v3

    invoke-virtual {v3}, Lcom/reandroid/dex/common/RegisterFormat;->isRange()Z

    move-result v3

    if-eqz v3, :cond_4

    if-nez p1, :cond_2

    .line 48
    invoke-interface {p0}, Lcom/reandroid/dex/ins/RegistersSet;->getRegister()I

    move-result p1

    add-int/2addr p1, v2

    invoke-interface {p0, p1}, Lcom/reandroid/dex/ins/RegistersSet;->setRegister(I)V

    return v2

    :cond_2
    if-ne p1, v1, :cond_3

    .line 52
    invoke-interface {p0, v1}, Lcom/reandroid/dex/ins/RegistersSet;->setRegistersCount(I)V

    return v2

    :cond_3
    return v0

    :cond_4
    :goto_0
    if-ge p1, v1, :cond_5

    add-int/lit8 v3, p1, 0x1

    .line 59
    invoke-interface {p0, v3}, Lcom/reandroid/dex/ins/RegistersSet;->getRegister(I)I

    move-result v4

    invoke-interface {p0, p1, v4}, Lcom/reandroid/dex/ins/RegistersSet;->setRegister(II)V

    move p1, v3

    goto :goto_0

    .line 61
    :cond_5
    invoke-interface {p0, v1, v0}, Lcom/reandroid/dex/ins/RegistersSet;->setRegister(II)V

    .line 62
    invoke-interface {p0, v1}, Lcom/reandroid/dex/ins/RegistersSet;->setRegistersCount(I)V

    return v2
.end method

.method public setRegister(I)V
    .locals 1

    const/4 v0, 0x0

    .line 32
    invoke-interface {p0, v0, p1}, Lcom/reandroid/dex/ins/RegistersSet;->setRegister(II)V

    return-void
.end method

.method public abstract setRegister(II)V
.end method

.method public setRegisters([I)V
    .locals 3

    const/4 v0, 0x0

    if-nez p1, :cond_0

    move v1, v0

    goto :goto_0

    .line 84
    :cond_0
    array-length v1, p1

    .line 86
    :goto_0
    invoke-interface {p0, v1}, Lcom/reandroid/dex/ins/RegistersSet;->setRegistersCount(I)V

    :goto_1
    if-ge v0, v1, :cond_1

    .line 88
    aget v2, p1, v0

    invoke-interface {p0, v0, v2}, Lcom/reandroid/dex/ins/RegistersSet;->setRegister(II)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_1
    return-void
.end method

.method public abstract setRegistersCount(I)V
.end method
