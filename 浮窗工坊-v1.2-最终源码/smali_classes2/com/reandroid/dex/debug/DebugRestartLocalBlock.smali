.class public Lcom/reandroid/dex/debug/DebugRestartLocalBlock;
.super Lcom/reandroid/dex/debug/DebugRegisterNumber;
.source "DebugRestartLocalBlock.java"


# direct methods
.method public constructor <init>()V
    .locals 2

    const/4 v0, 0x0

    .line 21
    sget-object v1, Lcom/reandroid/dex/debug/DebugElementType;->RESTART_LOCAL:Lcom/reandroid/dex/debug/DebugElementType;

    invoke-direct {p0, v0, v1}, Lcom/reandroid/dex/debug/DebugRegisterNumber;-><init>(ILcom/reandroid/dex/debug/DebugElementType;)V

    return-void
.end method


# virtual methods
.method public bridge synthetic appendLabelName(Lcom/reandroid/dex/smali/SmaliWriter;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 18
    invoke-super {p0, p1}, Lcom/reandroid/dex/debug/DebugRegisterNumber;->appendLabelName(Lcom/reandroid/dex/smali/SmaliWriter;)V

    return-void
.end method

.method public bridge synthetic equals(Ljava/lang/Object;)Z
    .locals 0

    .line 18
    invoke-super {p0, p1}, Lcom/reandroid/dex/debug/DebugRegisterNumber;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public bridge synthetic fromSmali(Lcom/reandroid/dex/smali/model/Smali;)V
    .locals 0

    .line 18
    invoke-super {p0, p1}, Lcom/reandroid/dex/debug/DebugRegisterNumber;->fromSmali(Lcom/reandroid/dex/smali/model/Smali;)V

    return-void
.end method

.method public getElementType()Lcom/reandroid/dex/debug/DebugElementType;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/reandroid/dex/debug/DebugElementType<",
            "Lcom/reandroid/dex/debug/DebugRestartLocalBlock;",
            ">;"
        }
    .end annotation

    .line 26
    sget-object p0, Lcom/reandroid/dex/debug/DebugElementType;->RESTART_LOCAL:Lcom/reandroid/dex/debug/DebugElementType;

    return-object p0
.end method

.method public bridge synthetic getRegisterNumber()I
    .locals 0

    .line 18
    invoke-super {p0}, Lcom/reandroid/dex/debug/DebugRegisterNumber;->getRegisterNumber()I

    move-result p0

    return p0
.end method

.method public bridge synthetic hashCode()I
    .locals 0

    .line 18
    invoke-super {p0}, Lcom/reandroid/dex/debug/DebugRegisterNumber;->hashCode()I

    move-result p0

    return p0
.end method

.method public bridge synthetic merge(Lcom/reandroid/dex/debug/DebugElementBlock;)V
    .locals 0

    .line 18
    invoke-super {p0, p1}, Lcom/reandroid/dex/debug/DebugRegisterNumber;->merge(Lcom/reandroid/dex/debug/DebugElementBlock;)V

    return-void
.end method

.method public bridge synthetic setRegister(I)V
    .locals 0

    .line 18
    invoke-super {p0, p1}, Lcom/reandroid/dex/debug/DebugRegisterNumber;->setRegister(I)V

    return-void
.end method

.method public bridge synthetic toString()Ljava/lang/String;
    .locals 0

    .line 18
    invoke-super {p0}, Lcom/reandroid/dex/debug/DebugRegisterNumber;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
