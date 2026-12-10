.class public Lcom/reandroid/dex/reference/IdItemIndirectShortReference;
.super Lcom/reandroid/dex/reference/IdItemIndirectReference;
.source "IdItemIndirectShortReference.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Lcom/reandroid/dex/id/IdItem;",
        ">",
        "Lcom/reandroid/dex/reference/IdItemIndirectReference<",
        "TT;>;"
    }
.end annotation


# direct methods
.method public constructor <init>(Lcom/reandroid/dex/sections/SectionType;Lcom/reandroid/dex/common/SectionItem;II)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/sections/SectionType<",
            "TT;>;",
            "Lcom/reandroid/dex/common/SectionItem;",
            "II)V"
        }
    .end annotation

    .line 28
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/reandroid/dex/reference/IdItemIndirectReference;-><init>(Lcom/reandroid/dex/sections/SectionType;Lcom/reandroid/dex/common/SectionItem;II)V

    .line 29
    invoke-virtual {p0}, Lcom/reandroid/dex/reference/IdItemIndirectShortReference;->getBytesInternal()[B

    move-result-object p1

    invoke-virtual {p0}, Lcom/reandroid/dex/reference/IdItemIndirectShortReference;->getOffset()I

    move-result p0

    const p2, 0xffff

    invoke-static {p1, p0, p2}, Lcom/reandroid/arsc/base/Block;->putShort([BII)V

    return-void
.end method


# virtual methods
.method public get()I
    .locals 1

    .line 34
    invoke-virtual {p0}, Lcom/reandroid/dex/reference/IdItemIndirectShortReference;->getBytesInternal()[B

    move-result-object v0

    invoke-virtual {p0}, Lcom/reandroid/dex/reference/IdItemIndirectShortReference;->getOffset()I

    move-result p0

    invoke-static {v0, p0}, Lcom/reandroid/arsc/base/Block;->getShortUnsigned([BI)I

    move-result p0

    return p0
.end method

.method protected pullItem(I)Lcom/reandroid/dex/id/IdItem;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)TT;"
        }
    .end annotation

    const v0, 0xffff

    if-ne p1, v0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 50
    :cond_0
    invoke-super {p0, p1}, Lcom/reandroid/dex/reference/IdItemIndirectReference;->pullItem(I)Lcom/reandroid/dex/id/IdItem;

    move-result-object p0

    return-object p0
.end method

.method public set(I)V
    .locals 2

    const/high16 v0, -0x10000

    and-int/2addr v0, p1

    if-nez v0, :cond_0

    .line 42
    invoke-virtual {p0}, Lcom/reandroid/dex/reference/IdItemIndirectShortReference;->getBytesInternal()[B

    move-result-object v0

    invoke-virtual {p0}, Lcom/reandroid/dex/reference/IdItemIndirectShortReference;->getOffset()I

    move-result p0

    invoke-static {v0, p0, p1}, Lcom/reandroid/arsc/base/Block;->putShort([BII)V

    return-void

    .line 39
    :cond_0
    new-instance p0, Lcom/reandroid/dex/base/DexException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Short value out of range "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const/4 v1, 0x4

    .line 40
    invoke-static {p1, v1}, Lcom/reandroid/utils/HexUtil;->toHex(II)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, " > 0xffff"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/reandroid/dex/base/DexException;-><init>(Ljava/lang/String;)V

    throw p0
.end method
