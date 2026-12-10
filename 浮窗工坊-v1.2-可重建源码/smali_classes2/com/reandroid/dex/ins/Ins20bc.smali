.class public Lcom/reandroid/dex/ins/Ins20bc;
.super Lcom/reandroid/dex/ins/Size4Ins;
.source "Ins20bc.java"


# direct methods
.method public constructor <init>(Lcom/reandroid/dex/ins/Opcode;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/ins/Opcode<",
            "*>;)V"
        }
    .end annotation

    const/4 v0, 0x1

    .line 25
    invoke-direct {p0, p1, v0}, Lcom/reandroid/dex/ins/Size4Ins;-><init>(Lcom/reandroid/dex/ins/Opcode;Z)V

    return-void
.end method


# virtual methods
.method public getData()I
    .locals 1

    const/4 v0, 0x2

    .line 59
    invoke-virtual {p0, v0}, Lcom/reandroid/dex/ins/Ins20bc;->getShortUnsigned(I)I

    move-result p0

    return p0
.end method

.method public getReferenceTypeValue()I
    .locals 1

    const/4 v0, 0x1

    .line 36
    invoke-virtual {p0, v0}, Lcom/reandroid/dex/ins/Ins20bc;->getByteUnsigned(I)I

    move-result p0

    shr-int/lit8 p0, p0, 0x6

    and-int/lit8 p0, p0, 0x3

    return p0
.end method

.method public getSectionType()Lcom/reandroid/dex/sections/SectionType;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/reandroid/dex/sections/SectionType<",
            "+",
            "Lcom/reandroid/dex/id/IdItem;",
            ">;"
        }
    .end annotation

    .line 44
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/Ins20bc;->getReferenceTypeValue()I

    move-result p0

    invoke-static {p0}, Lcom/reandroid/dex/sections/SectionType;->getReferenceType(I)Lcom/reandroid/dex/sections/SectionType;

    move-result-object p0

    return-object p0
.end method

.method public getVerificationError()I
    .locals 1

    const/4 v0, 0x1

    .line 29
    invoke-virtual {p0, v0}, Lcom/reandroid/dex/ins/Ins20bc;->getByteUnsigned(I)I

    move-result p0

    and-int/lit8 p0, p0, 0x3f

    return p0
.end method

.method public setData(I)V
    .locals 1

    const/4 v0, 0x2

    .line 63
    invoke-virtual {p0, v0, p1}, Lcom/reandroid/dex/ins/Ins20bc;->setShort(II)V

    return-void
.end method

.method public setKey(Lcom/reandroid/dex/key/Key;)V
    .locals 1

    .line 49
    invoke-static {p1}, Lcom/reandroid/dex/sections/SectionType;->getIdSectionType(Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/sections/SectionType;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/ins/Ins20bc;->setSectionType(Lcom/reandroid/dex/sections/SectionType;)V

    .line 50
    invoke-super {p0, p1}, Lcom/reandroid/dex/ins/Size4Ins;->setKey(Lcom/reandroid/dex/key/Key;)V

    return-void
.end method

.method public setReferenceTypeValue(I)V
    .locals 2

    const/4 v0, 0x1

    .line 39
    invoke-virtual {p0, v0}, Lcom/reandroid/dex/ins/Ins20bc;->getByteUnsigned(I)I

    move-result v1

    and-int/lit8 v1, v1, 0x3f

    and-int/lit8 p1, p1, 0x3

    shl-int/lit8 p1, p1, 0x6

    or-int/2addr v1, p1

    .line 40
    invoke-virtual {p0, v0, v1}, Lcom/reandroid/dex/ins/Ins20bc;->setByte(II)V

    return-void
.end method

.method public setSectionType(Lcom/reandroid/dex/sections/SectionType;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/sections/SectionType<",
            "*>;)V"
        }
    .end annotation

    .line 54
    invoke-virtual {p1}, Lcom/reandroid/dex/sections/SectionType;->getReferenceType()I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/ins/Ins20bc;->setReferenceTypeValue(I)V

    return-void
.end method

.method public setVerificationError(I)V
    .locals 2

    const/4 v0, 0x1

    .line 32
    invoke-virtual {p0, v0}, Lcom/reandroid/dex/ins/Ins20bc;->getByteUnsigned(I)I

    move-result v1

    and-int/lit16 v1, v1, 0xc0

    and-int/lit8 p1, p1, 0x3f

    or-int/2addr v1, p1

    .line 33
    invoke-virtual {p0, v0, v1}, Lcom/reandroid/dex/ins/Ins20bc;->setByte(II)V

    return-void
.end method
