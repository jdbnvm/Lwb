.class public Lcom/reandroid/dex/ins/Ins45cc;
.super Lcom/reandroid/dex/ins/Size8Ins;
.source "Ins45cc.java"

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
    new-instance p1, Lcom/reandroid/dex/ins/Ins45cc$1;

    sget v0, Lcom/reandroid/dex/base/UsageMarker;->USAGE_INSTRUCTION:I

    invoke-direct {p1, p0, p0, v0, p0}, Lcom/reandroid/dex/ins/Ins45cc$1;-><init>(Lcom/reandroid/dex/ins/Ins45cc;Lcom/reandroid/dex/common/SectionTool;ILcom/reandroid/dex/ins/Ins45cc;)V

    iput-object p1, p0, Lcom/reandroid/dex/ins/Ins45cc;->reference2:Lcom/reandroid/dex/reference/IdSectionReference;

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

    .line 152
    invoke-super {p0, p1}, Lcom/reandroid/dex/ins/Size8Ins;->appendOperand(Lcom/reandroid/dex/smali/SmaliWriter;)V

    .line 153
    const-string v0, ", "

    invoke-virtual {p1, v0}, Lcom/reandroid/dex/smali/SmaliWriter;->append(Ljava/lang/CharSequence;)Lcom/reandroid/dex/smali/SmaliWriter;

    .line 154
    iget-object p0, p0, Lcom/reandroid/dex/ins/Ins45cc;->reference2:Lcom/reandroid/dex/reference/IdSectionReference;

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/reference/IdSectionReference;->append(Lcom/reandroid/dex/smali/SmaliWriter;)V

    return-void
.end method

.method public fromSmali(Lcom/reandroid/dex/smali/model/SmaliInstruction;)V
    .locals 0

    .line 159
    invoke-super {p0, p1}, Lcom/reandroid/dex/ins/Size8Ins;->fromSmali(Lcom/reandroid/dex/smali/model/SmaliInstruction;)V

    .line 160
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/model/SmaliInstruction;->getKey2()Lcom/reandroid/dex/key/Key;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/ins/Ins45cc;->setKey2(Lcom/reandroid/dex/key/Key;)V

    return-void
.end method

.method public getData()I
    .locals 1

    const/4 v0, 0x2

    .line 103
    invoke-virtual {p0, v0}, Lcom/reandroid/dex/ins/Ins45cc;->getShortUnsigned(I)I

    move-result p0

    return p0
.end method

.method public getData2()I
    .locals 1

    const/4 v0, 0x6

    .line 111
    invoke-virtual {p0, v0}, Lcom/reandroid/dex/ins/Ins45cc;->getShortUnsigned(I)I

    move-result p0

    return p0
.end method

.method public getKey2()Lcom/reandroid/dex/key/Key;
    .locals 0

    .line 63
    iget-object p0, p0, Lcom/reandroid/dex/ins/Ins45cc;->reference2:Lcom/reandroid/dex/reference/IdSectionReference;

    invoke-virtual {p0}, Lcom/reandroid/dex/reference/IdSectionReference;->getKey()Lcom/reandroid/dex/key/Key;

    move-result-object p0

    return-object p0
.end method

.method public getRegister(I)I
    .locals 1

    const/4 v0, 0x4

    if-ge p1, v0, :cond_0

    add-int/lit8 p1, p1, 0x8

    .line 88
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/ins/Ins45cc;->getNibble(I)I

    move-result p0

    return p0

    :cond_0
    const/4 p1, 0x2

    .line 90
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/ins/Ins45cc;->getNibble(I)I

    move-result p0

    return p0
.end method

.method public getRegistersCount()I
    .locals 1

    const/4 v0, 0x3

    .line 78
    invoke-virtual {p0, v0}, Lcom/reandroid/dex/ins/Ins45cc;->getNibble(I)I

    move-result p0

    return p0
.end method

.method public getSectionId2()Lcom/reandroid/dex/id/ProtoId;
    .locals 0

    .line 70
    iget-object p0, p0, Lcom/reandroid/dex/ins/Ins45cc;->reference2:Lcom/reandroid/dex/reference/IdSectionReference;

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

    .line 118
    invoke-super {p0}, Lcom/reandroid/dex/ins/Size8Ins;->getSectionType2()Lcom/reandroid/dex/sections/SectionType;

    move-result-object p0

    invoke-static {p0}, Lcom/reandroid/utils/ObjectsUtil;->cast(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/sections/SectionType;

    return-object p0
.end method

.method protected onRefreshed()V
    .locals 0

    .line 129
    invoke-super {p0}, Lcom/reandroid/dex/ins/Size8Ins;->onRefreshed()V

    .line 130
    iget-object p0, p0, Lcom/reandroid/dex/ins/Ins45cc;->reference2:Lcom/reandroid/dex/reference/IdSectionReference;

    invoke-virtual {p0}, Lcom/reandroid/dex/reference/IdSectionReference;->refresh()V

    return-void
.end method

.method pullSectionItem()V
    .locals 0

    .line 123
    invoke-super {p0}, Lcom/reandroid/dex/ins/Size8Ins;->pullSectionItem()V

    .line 124
    iget-object p0, p0, Lcom/reandroid/dex/ins/Ins45cc;->reference2:Lcom/reandroid/dex/reference/IdSectionReference;

    invoke-virtual {p0}, Lcom/reandroid/dex/reference/IdSectionReference;->pullItem()V

    return-void
.end method

.method public replaceKeys(Lcom/reandroid/dex/key/Key;Lcom/reandroid/dex/key/Key;)V
    .locals 1

    .line 135
    invoke-super {p0, p1, p2}, Lcom/reandroid/dex/ins/Size8Ins;->replaceKeys(Lcom/reandroid/dex/key/Key;Lcom/reandroid/dex/key/Key;)V

    .line 136
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/Ins45cc;->getKey2()Lcom/reandroid/dex/key/Key;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 140
    invoke-interface {v0, p1, p2}, Lcom/reandroid/dex/key/Key;->replaceKey(Lcom/reandroid/dex/key/Key;Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/Key;

    move-result-object p1

    if-eq v0, p1, :cond_0

    .line 142
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/ins/Ins45cc;->setKey2(Lcom/reandroid/dex/key/Key;)V

    :cond_0
    return-void
.end method

.method public setData(I)V
    .locals 1

    const/4 v0, 0x2

    .line 107
    invoke-virtual {p0, v0, p1}, Lcom/reandroid/dex/ins/Ins45cc;->setShort(II)V

    return-void
.end method

.method public setData2(I)V
    .locals 1

    const/4 v0, 0x6

    .line 114
    invoke-virtual {p0, v0, p1}, Lcom/reandroid/dex/ins/Ins45cc;->setShort(II)V

    return-void
.end method

.method public setKey2(Lcom/reandroid/dex/key/Key;)V
    .locals 0

    .line 67
    iget-object p0, p0, Lcom/reandroid/dex/ins/Ins45cc;->reference2:Lcom/reandroid/dex/reference/IdSectionReference;

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/reference/IdSectionReference;->setKey(Lcom/reandroid/dex/key/Key;)V

    return-void
.end method

.method public setRegister(II)V
    .locals 1

    const/4 v0, 0x4

    if-ge p1, v0, :cond_0

    add-int/lit8 p1, p1, 0x8

    .line 95
    invoke-virtual {p0, p1, p2}, Lcom/reandroid/dex/ins/Ins45cc;->setNibble(II)V

    return-void

    :cond_0
    const/4 p1, 0x2

    .line 97
    invoke-virtual {p0, p1, p2}, Lcom/reandroid/dex/ins/Ins45cc;->setNibble(II)V

    return-void
.end method

.method public setRegistersCount(I)V
    .locals 1

    const/4 v0, 0x3

    .line 82
    invoke-virtual {p0, v0, p1}, Lcom/reandroid/dex/ins/Ins45cc;->setNibble(II)V

    return-void
.end method

.method public setSectionId2(Lcom/reandroid/dex/id/IdItem;)V
    .locals 0

    .line 73
    iget-object p0, p0, Lcom/reandroid/dex/ins/Ins45cc;->reference2:Lcom/reandroid/dex/reference/IdSectionReference;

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

    .line 147
    invoke-super {p0}, Lcom/reandroid/dex/ins/Size8Ins;->usedIds()Ljava/util/Iterator;

    move-result-object v0

    invoke-virtual {p0}, Lcom/reandroid/dex/ins/Ins45cc;->getSectionId2()Lcom/reandroid/dex/id/ProtoId;

    move-result-object p0

    invoke-static {p0}, Lcom/reandroid/utils/collection/SingleIterator;->of(Ljava/lang/Object;)Ljava/util/Iterator;

    move-result-object p0

    invoke-static {v0, p0}, Lcom/reandroid/utils/collection/CombiningIterator;->two(Ljava/util/Iterator;Ljava/util/Iterator;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method
