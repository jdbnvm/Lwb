.class public Lcom/reandroid/dex/debug/DebugAdvanceLine;
.super Lcom/reandroid/dex/debug/DebugAdvance;
.source "DebugAdvanceLine.java"


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 23
    sget-object v0, Lcom/reandroid/dex/debug/DebugElementType;->ADVANCE_LINE:Lcom/reandroid/dex/debug/DebugElementType;

    new-instance v1, Lcom/reandroid/dex/base/Sle128Item;

    invoke-direct {v1}, Lcom/reandroid/dex/base/Sle128Item;-><init>()V

    invoke-direct {p0, v0, v1}, Lcom/reandroid/dex/debug/DebugAdvance;-><init>(Lcom/reandroid/dex/debug/DebugElementType;Lcom/reandroid/dex/base/Le128;)V

    return-void
.end method


# virtual methods
.method public getElementType()Lcom/reandroid/dex/debug/DebugElementType;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/reandroid/dex/debug/DebugElementType<",
            "Lcom/reandroid/dex/debug/DebugAdvanceLine;",
            ">;"
        }
    .end annotation

    .line 36
    sget-object p0, Lcom/reandroid/dex/debug/DebugElementType;->ADVANCE_LINE:Lcom/reandroid/dex/debug/DebugElementType;

    return-object p0
.end method

.method public getLineDiff()I
    .locals 0

    .line 28
    invoke-virtual {p0}, Lcom/reandroid/dex/debug/DebugAdvanceLine;->getAdvance()I

    move-result p0

    return p0
.end method

.method public setLineDiff(I)V
    .locals 0

    .line 31
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/debug/DebugAdvanceLine;->setAdvance(I)V

    return-void
.end method
