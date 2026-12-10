.class final Lcom/reandroid/dex/ins/RegistersSet$1;
.super Ljava/lang/Object;
.source "RegistersSet.java"

# interfaces
.implements Lcom/reandroid/dex/ins/RegistersSet;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/reandroid/dex/ins/RegistersSet;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 92
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getRegister()I
    .locals 0

    const/4 p0, -0x1

    return p0
.end method

.method public getRegister(I)I
    .locals 0

    const/4 p0, -0x1

    return p0
.end method

.method public getRegisterFormat()Lcom/reandroid/dex/common/RegisterFormat;
    .locals 0

    .line 113
    sget-object p0, Lcom/reandroid/dex/common/RegisterFormat;->NONE:Lcom/reandroid/dex/common/RegisterFormat;

    return-object p0
.end method

.method public getRegistersCount()I
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method public setRegister(II)V
    .locals 0

    return-void
.end method

.method public setRegistersCount(I)V
    .locals 0

    return-void
.end method
