.class public Lcom/reandroid/dex/header/Endian;
.super Lcom/reandroid/dex/header/HeaderPiece;
.source "Endian.java"


# static fields
.field public static final BIG:I = 0x78563412

.field public static final LITTLE:I = 0x12345678


# direct methods
.method public constructor <init>()V
    .locals 2

    const/16 v0, 0xc

    .line 20
    invoke-direct {p0, v0}, Lcom/reandroid/dex/header/HeaderPiece;-><init>(I)V

    const/4 v0, 0x0

    const v1, 0x12345678

    .line 21
    invoke-virtual {p0, v0, v1}, Lcom/reandroid/dex/header/Endian;->putInteger(II)V

    return-void
.end method


# virtual methods
.method public getType()I
    .locals 1

    const/4 v0, 0x0

    .line 25
    invoke-virtual {p0, v0}, Lcom/reandroid/dex/header/Endian;->getInteger(I)I

    move-result p0

    return p0
.end method

.method public isBig()Z
    .locals 1

    .line 34
    invoke-virtual {p0}, Lcom/reandroid/dex/header/Endian;->getType()I

    move-result p0

    const v0, 0x78563412

    if-ne p0, v0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public isLittle()Z
    .locals 1

    .line 37
    invoke-virtual {p0}, Lcom/reandroid/dex/header/Endian;->getType()I

    move-result p0

    const v0, 0x12345678

    if-ne p0, v0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public setType(I)V
    .locals 1

    const/16 v0, 0xc

    .line 28
    invoke-virtual {p0, v0}, Lcom/reandroid/dex/header/Endian;->setSize(I)V

    const/4 v0, 0x0

    .line 29
    invoke-virtual {p0, v0, p1}, Lcom/reandroid/dex/header/Endian;->putInteger(II)V

    const/4 p1, 0x4

    .line 30
    invoke-virtual {p0, p1, v0}, Lcom/reandroid/dex/header/Endian;->putInteger(II)V

    const/16 p1, 0x8

    .line 31
    invoke-virtual {p0, p1, v0}, Lcom/reandroid/dex/header/Endian;->putInteger(II)V

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 1

    .line 41
    invoke-virtual {p0}, Lcom/reandroid/dex/header/Endian;->isBig()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 42
    const-string p0, "BIG"

    return-object p0

    .line 44
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/dex/header/Endian;->isLittle()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 45
    const-string p0, "LITTLE"

    return-object p0

    .line 47
    :cond_1
    invoke-virtual {p0}, Lcom/reandroid/dex/header/Endian;->getBytesInternal()[B

    move-result-object p0

    invoke-static {p0}, Lcom/reandroid/dex/header/Endian;->printHex([B)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
