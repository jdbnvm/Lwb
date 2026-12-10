.class public Lcom/reandroid/dex/debug/DebugAdvancePc;
.super Lcom/reandroid/dex/debug/DebugAdvance;
.source "DebugAdvancePc.java"


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 24
    sget-object v0, Lcom/reandroid/dex/debug/DebugElementType;->ADVANCE_PC:Lcom/reandroid/dex/debug/DebugElementType;

    new-instance v1, Lcom/reandroid/dex/base/Ule128Item;

    invoke-direct {v1}, Lcom/reandroid/dex/base/Ule128Item;-><init>()V

    invoke-direct {p0, v0, v1}, Lcom/reandroid/dex/debug/DebugAdvance;-><init>(Lcom/reandroid/dex/debug/DebugElementType;Lcom/reandroid/dex/base/Le128;)V

    return-void
.end method


# virtual methods
.method public getAddressDiff()I
    .locals 0

    .line 29
    invoke-virtual {p0}, Lcom/reandroid/dex/debug/DebugAdvancePc;->getAdvance()I

    move-result p0

    return p0
.end method

.method public getElementType()Lcom/reandroid/dex/debug/DebugElementType;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/reandroid/dex/debug/DebugElementType<",
            "Lcom/reandroid/dex/debug/DebugAdvancePc;",
            ">;"
        }
    .end annotation

    .line 45
    sget-object p0, Lcom/reandroid/dex/debug/DebugElementType;->ADVANCE_PC:Lcom/reandroid/dex/debug/DebugElementType;

    return-object p0
.end method

.method public setAddressDiff(I)V
    .locals 0

    .line 32
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/debug/DebugAdvancePc;->setAdvance(I)V

    return-void
.end method

.method public setAdvance(I)V
    .locals 2

    if-ltz p1, :cond_0

    .line 40
    invoke-super {p0, p1}, Lcom/reandroid/dex/debug/DebugAdvance;->setAdvance(I)V

    return-void

    .line 38
    :cond_0
    new-instance p0, Lcom/reandroid/dex/base/DexException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Can not set negative advance: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/reandroid/dex/base/DexException;-><init>(Ljava/lang/String;)V

    throw p0
.end method
