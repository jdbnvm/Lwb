.class public Lcom/reandroid/arsc/item/SpecFlag;
.super Lcom/reandroid/arsc/item/IndirectItem;
.source "SpecFlag.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/reandroid/arsc/item/IndirectItem<",
        "Lcom/reandroid/arsc/item/SpecFlagsArray;",
        ">;"
    }
.end annotation


# static fields
.field private static final OFFSET_FLAG:I = 0x3


# direct methods
.method public constructor <init>(Lcom/reandroid/arsc/item/SpecFlagsArray;I)V
    .locals 0

    .line 23
    invoke-direct {p0, p1, p2}, Lcom/reandroid/arsc/item/IndirectItem;-><init>(Lcom/reandroid/arsc/item/BlockItem;I)V

    return-void
.end method


# virtual methods
.method public addFlag(Lcom/reandroid/arsc/chunk/SpecBlock$Flag;)V
    .locals 0

    .line 36
    invoke-virtual {p1}, Lcom/reandroid/arsc/chunk/SpecBlock$Flag;->getFlag()B

    move-result p1

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/item/SpecFlag;->addFlagByte(B)V

    return-void
.end method

.method public addFlagByte(B)V
    .locals 1

    .line 32
    invoke-virtual {p0}, Lcom/reandroid/arsc/item/SpecFlag;->getFlagByte()B

    move-result v0

    and-int/lit16 v0, v0, 0xff

    and-int/lit16 p1, p1, 0xff

    or-int/2addr v0, p1

    int-to-byte p1, v0

    .line 33
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/item/SpecFlag;->setFlagByte(B)V

    return-void
.end method

.method public getFlagByte()B
    .locals 1

    .line 26
    invoke-virtual {p0}, Lcom/reandroid/arsc/item/SpecFlag;->getBlockItem()Lcom/reandroid/arsc/item/BlockItem;

    move-result-object v0

    check-cast v0, Lcom/reandroid/arsc/item/SpecFlagsArray;

    invoke-virtual {v0}, Lcom/reandroid/arsc/item/SpecFlagsArray;->getBytesInternal()[B

    move-result-object v0

    invoke-virtual {p0}, Lcom/reandroid/arsc/item/SpecFlag;->getOffset()I

    move-result p0

    add-int/lit8 p0, p0, 0x3

    aget-byte p0, v0, p0

    return p0
.end method

.method public getInteger()I
    .locals 1

    .line 45
    invoke-virtual {p0}, Lcom/reandroid/arsc/item/SpecFlag;->getBlockItem()Lcom/reandroid/arsc/item/BlockItem;

    move-result-object v0

    check-cast v0, Lcom/reandroid/arsc/item/SpecFlagsArray;

    invoke-virtual {v0}, Lcom/reandroid/arsc/item/SpecFlagsArray;->getBytesInternal()[B

    move-result-object v0

    invoke-virtual {p0}, Lcom/reandroid/arsc/item/SpecFlag;->getOffset()I

    move-result p0

    invoke-static {v0, p0}, Lcom/reandroid/arsc/item/BlockItem;->getInteger([BI)I

    move-result p0

    return p0
.end method

.method public isPublic()Z
    .locals 0

    .line 42
    invoke-virtual {p0}, Lcom/reandroid/arsc/item/SpecFlag;->getFlagByte()B

    move-result p0

    invoke-static {p0}, Lcom/reandroid/arsc/chunk/SpecBlock$Flag;->isPublic(B)Z

    move-result p0

    return p0
.end method

.method public setFlagByte(B)V
    .locals 1

    .line 29
    invoke-virtual {p0}, Lcom/reandroid/arsc/item/SpecFlag;->getBlockItem()Lcom/reandroid/arsc/item/BlockItem;

    move-result-object v0

    check-cast v0, Lcom/reandroid/arsc/item/SpecFlagsArray;

    invoke-virtual {v0}, Lcom/reandroid/arsc/item/SpecFlagsArray;->getBytesInternal()[B

    move-result-object v0

    invoke-virtual {p0}, Lcom/reandroid/arsc/item/SpecFlag;->getOffset()I

    move-result p0

    add-int/lit8 p0, p0, 0x3

    aput-byte p1, v0, p0

    return-void
.end method

.method public setInteger(I)V
    .locals 2

    .line 48
    invoke-virtual {p0}, Lcom/reandroid/arsc/item/SpecFlag;->getInteger()I

    move-result v0

    if-ne p1, v0, :cond_0

    return-void

    .line 51
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/arsc/item/SpecFlag;->getBlockItem()Lcom/reandroid/arsc/item/BlockItem;

    move-result-object v0

    check-cast v0, Lcom/reandroid/arsc/item/SpecFlagsArray;

    invoke-virtual {v0}, Lcom/reandroid/arsc/item/SpecFlagsArray;->getBytesInternal()[B

    move-result-object v0

    invoke-virtual {p0}, Lcom/reandroid/arsc/item/SpecFlag;->getOffset()I

    move-result v1

    invoke-static {v0, v1, p1}, Lcom/reandroid/arsc/item/BlockItem;->putInteger([BII)V

    .line 52
    invoke-virtual {p0}, Lcom/reandroid/arsc/item/SpecFlag;->getBlockItem()Lcom/reandroid/arsc/item/BlockItem;

    move-result-object p0

    check-cast p0, Lcom/reandroid/arsc/item/SpecFlagsArray;

    invoke-virtual {p0}, Lcom/reandroid/arsc/item/SpecFlagsArray;->onBytesChanged()V

    return-void
.end method

.method public setPublic()V
    .locals 1

    .line 39
    sget-object v0, Lcom/reandroid/arsc/chunk/SpecBlock$Flag;->SPEC_PUBLIC:Lcom/reandroid/arsc/chunk/SpecBlock$Flag;

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/item/SpecFlag;->addFlag(Lcom/reandroid/arsc/chunk/SpecBlock$Flag;)V

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 1

    .line 56
    invoke-virtual {p0}, Lcom/reandroid/arsc/item/SpecFlag;->getFlagByte()B

    move-result v0

    if-eqz v0, :cond_0

    .line 58
    invoke-virtual {p0}, Lcom/reandroid/arsc/item/SpecFlag;->getFlagByte()B

    move-result p0

    invoke-static {p0}, Lcom/reandroid/arsc/chunk/SpecBlock$Flag;->toString(B)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 60
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/arsc/item/SpecFlag;->getInteger()I

    move-result p0

    if-eqz p0, :cond_1

    .line 62
    invoke-static {p0}, Lcom/reandroid/utils/HexUtil;->toHex8(I)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 64
    :cond_1
    const-string p0, ""

    return-object p0
.end method
