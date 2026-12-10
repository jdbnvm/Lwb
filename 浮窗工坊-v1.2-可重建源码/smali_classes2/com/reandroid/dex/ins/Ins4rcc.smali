.class public Lcom/reandroid/dex/ins/Ins4rcc;
.super Lcom/reandroid/dex/ins/Size8Ins;
.source "Ins4rcc.java"

# interfaces
.implements Lcom/reandroid/dex/ins/RegistersSet;
.implements Lcom/reandroid/dex/key/DualKeyReference;


# instance fields
.field private final reference2:Lcom/reandroid/dex/reference/IdSectionReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/reference/IdSectionReference<",
            "Lcom/reandroid/dex/id/ProtoId;",
            ">;"
        }
    .end annotation
.end field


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

    .line 39
    invoke-direct {p0, p1}, Lcom/reandroid/dex/ins/Size8Ins;-><init>(Lcom/reandroid/dex/ins/Opcode;)V

    .line 41
    new-instance p1, Lcom/reandroid/dex/ins/Ins4rcc$1;

    sget v0, Lcom/reandroid/dex/base/UsageMarker;->USAGE_INSTRUCTION:I

    invoke-direct {p1, p0, p0, v0, p0}, Lcom/reandroid/dex/ins/Ins4rcc$1;-><init>(Lcom/reandroid/dex/ins/Ins4rcc;Lcom/reandroid/dex/common/SectionTool;ILcom/reandroid/dex/ins/Ins4rcc;)V

    iput-object p1, p0, Lcom/reandroid/dex/ins/Ins4rcc;->reference2:Lcom/reandroid/dex/reference/IdSectionReference;

    return-void
.end method


# virtual methods
.method appendOperand(Lcom/reandroid/dex/smali/SmaliWriter;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 156
    invoke-super {p0, p1}, Lcom/reandroid/dex/ins/Size8Ins;->appendOperand(Lcom/reandroid/dex/smali/SmaliWriter;)V

    .line 157
    const-string v0, ", "

    invoke-virtual {p1, v0}, Lcom/reandroid/dex/smali/SmaliWriter;->append(Ljava/lang/CharSequence;)Lcom/reandroid/dex/smali/SmaliWriter;

    .line 158
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/Ins4rcc;->getSectionId2()Lcom/reandroid/dex/id/ProtoId;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/id/ProtoId;->append(Lcom/reandroid/dex/smali/SmaliWriter;)V

    return-void
.end method

.method public fromSmali(Lcom/reandroid/dex/smali/model/SmaliInstruction;)V
    .locals 0

    .line 150
    invoke-super {p0, p1}, Lcom/reandroid/dex/ins/Size8Ins;->fromSmali(Lcom/reandroid/dex/smali/model/SmaliInstruction;)V

    .line 151
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/model/SmaliInstruction;->getKey2()Lcom/reandroid/dex/key/Key;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/ins/Ins4rcc;->setKey2(Lcom/reandroid/dex/key/Key;)V

    return-void
.end method

.method public getData()I
    .locals 1

    const/4 v0, 0x2

    .line 78
    invoke-virtual {p0, v0}, Lcom/reandroid/dex/ins/Ins4rcc;->getShortUnsigned(I)I

    move-result p0

    return p0
.end method

.method public getData2()I
    .locals 1

    const/4 v0, 0x6

    .line 85
    invoke-virtual {p0, v0}, Lcom/reandroid/dex/ins/Ins4rcc;->getShortUnsigned(I)I

    move-result p0

    return p0
.end method

.method public getKey2()Lcom/reandroid/dex/key/Key;
    .locals 0

    .line 63
    iget-object p0, p0, Lcom/reandroid/dex/ins/Ins4rcc;->reference2:Lcom/reandroid/dex/reference/IdSectionReference;

    invoke-virtual {p0}, Lcom/reandroid/dex/reference/IdSectionReference;->getKey()Lcom/reandroid/dex/key/Key;

    move-result-object p0

    return-object p0
.end method

.method public getRegister(I)I
    .locals 1

    const/4 v0, 0x4

    .line 102
    invoke-virtual {p0, v0}, Lcom/reandroid/dex/ins/Ins4rcc;->getShortUnsigned(I)I

    move-result p0

    add-int/2addr p0, p1

    return p0
.end method

.method public getRegistersCount()I
    .locals 1

    const/4 v0, 0x1

    .line 93
    invoke-virtual {p0, v0}, Lcom/reandroid/dex/ins/Ins4rcc;->getByteUnsigned(I)I

    move-result p0

    return p0
.end method

.method public getSectionId2()Lcom/reandroid/dex/id/ProtoId;
    .locals 0

    .line 70
    iget-object p0, p0, Lcom/reandroid/dex/ins/Ins4rcc;->reference2:Lcom/reandroid/dex/reference/IdSectionReference;

    invoke-virtual {p0}, Lcom/reandroid/dex/reference/IdSectionReference;->getItem()Lcom/reandroid/dex/id/IdItem;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/id/ProtoId;

    return-object p0
.end method

.method public getSectionType2()Lcom/reandroid/dex/sections/SectionType;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/reandroid/dex/sections/SectionType<",
            "Lcom/reandroid/dex/id/ProtoId;",
            ">;"
        }
    .end annotation

    .line 116
    invoke-super {p0}, Lcom/reandroid/dex/ins/Size8Ins;->getSectionType2()Lcom/reandroid/dex/sections/SectionType;

    move-result-object p0

    invoke-static {p0}, Lcom/reandroid/utils/ObjectsUtil;->cast(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/sections/SectionType;

    return-object p0
.end method

.method protected onRefreshed()V
    .locals 0

    .line 127
    invoke-super {p0}, Lcom/reandroid/dex/ins/Size8Ins;->onRefreshed()V

    .line 128
    iget-object p0, p0, Lcom/reandroid/dex/ins/Ins4rcc;->reference2:Lcom/reandroid/dex/reference/IdSectionReference;

    invoke-virtual {p0}, Lcom/reandroid/dex/reference/IdSectionReference;->refresh()V

    return-void
.end method

.method pullSectionItem()V
    .locals 0

    .line 121
    invoke-super {p0}, Lcom/reandroid/dex/ins/Size8Ins;->pullSectionItem()V

    .line 122
    iget-object p0, p0, Lcom/reandroid/dex/ins/Ins4rcc;->reference2:Lcom/reandroid/dex/reference/IdSectionReference;

    invoke-virtual {p0}, Lcom/reandroid/dex/reference/IdSectionReference;->pullItem()V

    return-void
.end method

.method public replaceKeys(Lcom/reandroid/dex/key/Key;Lcom/reandroid/dex/key/Key;)V
    .locals 1

    .line 133
    invoke-super {p0, p1, p2}, Lcom/reandroid/dex/ins/Size8Ins;->replaceKeys(Lcom/reandroid/dex/key/Key;Lcom/reandroid/dex/key/Key;)V

    .line 134
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/Ins4rcc;->getKey2()Lcom/reandroid/dex/key/Key;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 138
    invoke-interface {v0, p1, p2}, Lcom/reandroid/dex/key/Key;->replaceKey(Lcom/reandroid/dex/key/Key;Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/Key;

    move-result-object p1

    if-eq v0, p1, :cond_0

    .line 140
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/ins/Ins4rcc;->setKey2(Lcom/reandroid/dex/key/Key;)V

    :cond_0
    return-void
.end method

.method public setData(I)V
    .locals 1

    const/4 v0, 0x2

    .line 82
    invoke-virtual {p0, v0, p1}, Lcom/reandroid/dex/ins/Ins4rcc;->setShort(II)V

    return-void
.end method

.method public setData2(I)V
    .locals 1

    const/4 v0, 0x6

    .line 88
    invoke-virtual {p0, v0, p1}, Lcom/reandroid/dex/ins/Ins4rcc;->setShort(II)V

    return-void
.end method

.method public setKey2(Lcom/reandroid/dex/key/Key;)V
    .locals 0

    .line 67
    iget-object p0, p0, Lcom/reandroid/dex/ins/Ins4rcc;->reference2:Lcom/reandroid/dex/reference/IdSectionReference;

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/reference/IdSectionReference;->setKey(Lcom/reandroid/dex/key/Key;)V

    return-void
.end method

.method public setRegister(II)V
    .locals 0

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    add-int/2addr p2, p1

    .line 108
    invoke-virtual {p0, p1, p2}, Lcom/reandroid/dex/ins/Ins4rcc;->setShort(II)V

    return-void

    :cond_0
    const/4 p1, 0x4

    .line 110
    invoke-virtual {p0, p1, p2}, Lcom/reandroid/dex/ins/Ins4rcc;->setShort(II)V

    return-void
.end method

.method public setRegistersCount(I)V
    .locals 1

    const/4 v0, 0x1

    .line 97
    invoke-virtual {p0, v0, p1}, Lcom/reandroid/dex/ins/Ins4rcc;->setByte(II)V

    return-void
.end method

.method public setSectionId2(Lcom/reandroid/dex/id/IdItem;)V
    .locals 0

    .line 73
    iget-object p0, p0, Lcom/reandroid/dex/ins/Ins4rcc;->reference2:Lcom/reandroid/dex/reference/IdSectionReference;

    check-cast p1, Lcom/reandroid/dex/id/ProtoId;

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/reference/IdSectionReference;->setItem(Lcom/reandroid/dex/id/IdItem;)V

    return-void
.end method

.method public usedIds()Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/id/IdItem;",
            ">;"
        }
    .end annotation

    .line 145
    invoke-super {p0}, Lcom/reandroid/dex/ins/Size8Ins;->usedIds()Ljava/util/Iterator;

    move-result-object v0

    invoke-virtual {p0}, Lcom/reandroid/dex/ins/Ins4rcc;->getSectionId2()Lcom/reandroid/dex/id/ProtoId;

    move-result-object p0

    invoke-static {p0}, Lcom/reandroid/utils/collection/SingleIterator;->of(Ljava/lang/Object;)Ljava/util/Iterator;

    move-result-object p0

    invoke-static {v0, p0}, Lcom/reandroid/utils/collection/CombiningIterator;->two(Ljava/util/Iterator;Ljava/util/Iterator;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method
