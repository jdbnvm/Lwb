.class public Lcom/reandroid/dex/smali/SmaliReaderSetting;
.super Ljava/lang/Object;
.source "SmaliReaderSetting.java"


# instance fields
.field private fixGoto:Z

.field private validateRegisters:Z


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 23
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    .line 20
    iput-boolean v0, p0, Lcom/reandroid/dex/smali/SmaliReaderSetting;->fixGoto:Z

    .line 21
    iput-boolean v0, p0, Lcom/reandroid/dex/smali/SmaliReaderSetting;->validateRegisters:Z

    return-void
.end method


# virtual methods
.method public isFixGoto()Z
    .locals 0

    .line 28
    iget-boolean p0, p0, Lcom/reandroid/dex/smali/SmaliReaderSetting;->fixGoto:Z

    return p0
.end method

.method public isValidateRegisters()Z
    .locals 0

    .line 35
    iget-boolean p0, p0, Lcom/reandroid/dex/smali/SmaliReaderSetting;->validateRegisters:Z

    return p0
.end method

.method public setFixGoto(Z)V
    .locals 0

    .line 31
    iput-boolean p1, p0, Lcom/reandroid/dex/smali/SmaliReaderSetting;->fixGoto:Z

    return-void
.end method

.method public setValidateRegisters(Z)V
    .locals 0

    .line 38
    iput-boolean p1, p0, Lcom/reandroid/dex/smali/SmaliReaderSetting;->validateRegisters:Z

    return-void
.end method
