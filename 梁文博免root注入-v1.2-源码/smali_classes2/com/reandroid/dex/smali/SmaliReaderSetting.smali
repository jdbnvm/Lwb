.class public Lcom/reandroid/dex/smali/SmaliReaderSetting;
.super Ljava/lang/Object;


# instance fields
.field private fixGoto:Z

.field private validateRegisters:Z


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/reandroid/dex/smali/SmaliReaderSetting;->fixGoto:Z

    iput-boolean v0, p0, Lcom/reandroid/dex/smali/SmaliReaderSetting;->validateRegisters:Z

    return-void
.end method


# virtual methods
.method public isFixGoto()Z
    .locals 0

    iget-boolean p0, p0, Lcom/reandroid/dex/smali/SmaliReaderSetting;->fixGoto:Z

    return p0
.end method

.method public isValidateRegisters()Z
    .locals 0

    iget-boolean p0, p0, Lcom/reandroid/dex/smali/SmaliReaderSetting;->validateRegisters:Z

    return p0
.end method

.method public setFixGoto(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/reandroid/dex/smali/SmaliReaderSetting;->fixGoto:Z

    return-void
.end method

.method public setValidateRegisters(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/reandroid/dex/smali/SmaliReaderSetting;->validateRegisters:Z

    return-void
.end method
