.class final Lcom/reandroid/dex/sections/Section$1;
.super Lcom/reandroid/dex/base/DexPositionAlign;
.source "Section.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/reandroid/dex/sections/Section;->fixedAligner(I)Lcom/reandroid/dex/base/DexPositionAlign;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# instance fields
.field final synthetic val$sectionAlignment:I


# direct methods
.method constructor <init>(II)V
    .locals 0

    .line 315
    iput p2, p0, Lcom/reandroid/dex/sections/Section$1;->val$sectionAlignment:I

    invoke-direct {p0, p1}, Lcom/reandroid/dex/base/DexPositionAlign;-><init>(I)V

    return-void
.end method


# virtual methods
.method public setAlignment(I)V
    .locals 0

    .line 318
    iget p1, p0, Lcom/reandroid/dex/sections/Section$1;->val$sectionAlignment:I

    invoke-super {p0, p1}, Lcom/reandroid/dex/base/DexPositionAlign;->setAlignment(I)V

    return-void
.end method

.method public setSize(I)V
    .locals 1

    .line 322
    iget v0, p0, Lcom/reandroid/dex/sections/Section$1;->val$sectionAlignment:I

    if-nez v0, :cond_0

    const/4 p1, 0x0

    .line 325
    :cond_0
    invoke-super {p0, p1}, Lcom/reandroid/dex/base/DexPositionAlign;->setSize(I)V

    return-void
.end method
