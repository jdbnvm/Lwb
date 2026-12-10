.class public Lcom/reandroid/dex/debug/DebugLineNumberBlock;
.super Lcom/reandroid/dex/debug/DebugElementBlock;
.source "DebugLineNumberBlock.java"

# interfaces
.implements Lcom/reandroid/dex/program/DebugLineNumber;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 31
    sget-object v0, Lcom/reandroid/dex/debug/DebugElementType;->LINE_NUMBER:Lcom/reandroid/dex/debug/DebugElementType;

    invoke-direct {p0, v0}, Lcom/reandroid/dex/debug/DebugElementBlock;-><init>(Lcom/reandroid/dex/debug/DebugElementType;)V

    return-void
.end method

.method private getAdvanceLine()Lcom/reandroid/dex/debug/DebugAdvanceLine;
    .locals 2

    .line 138
    invoke-virtual {p0}, Lcom/reandroid/dex/debug/DebugLineNumberBlock;->getDebugSequence()Lcom/reandroid/dex/debug/DebugSequence;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 140
    invoke-virtual {p0}, Lcom/reandroid/dex/debug/DebugLineNumberBlock;->getIndex()I

    move-result p0

    add-int/lit8 p0, p0, -0x1

    invoke-virtual {v0, p0}, Lcom/reandroid/dex/debug/DebugSequence;->get(I)Lcom/reandroid/dex/debug/DebugElementBlock;

    move-result-object p0

    .line 141
    instance-of v1, p0, Lcom/reandroid/dex/debug/DebugAdvancePc;

    if-eqz v1, :cond_0

    .line 142
    invoke-virtual {p0}, Lcom/reandroid/dex/debug/DebugElementBlock;->getIndex()I

    move-result p0

    add-int/lit8 p0, p0, -0x1

    invoke-virtual {v0, p0}, Lcom/reandroid/dex/debug/DebugSequence;->get(I)Lcom/reandroid/dex/debug/DebugElementBlock;

    move-result-object p0

    .line 144
    :cond_0
    instance-of v0, p0, Lcom/reandroid/dex/debug/DebugAdvanceLine;

    if-eqz v0, :cond_1

    .line 145
    check-cast p0, Lcom/reandroid/dex/debug/DebugAdvanceLine;

    return-object p0

    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method private getMaxLineDiff()I
    .locals 1

    .line 66
    invoke-virtual {p0}, Lcom/reandroid/dex/debug/DebugLineNumberBlock;->getAddressDiff()I

    move-result p0

    const/16 v0, 0x10

    if-ne p0, v0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/16 p0, 0xa

    return p0
.end method

.method private getOrCreateAdvanceLine()Lcom/reandroid/dex/debug/DebugAdvanceLine;
    .locals 2

    .line 127
    invoke-direct {p0}, Lcom/reandroid/dex/debug/DebugLineNumberBlock;->getAdvanceLine()Lcom/reandroid/dex/debug/DebugAdvanceLine;

    move-result-object v0

    if-nez v0, :cond_0

    .line 131
    invoke-virtual {p0}, Lcom/reandroid/dex/debug/DebugLineNumberBlock;->getDebugSequence()Lcom/reandroid/dex/debug/DebugSequence;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 133
    sget-object v0, Lcom/reandroid/dex/debug/DebugElementType;->ADVANCE_LINE:Lcom/reandroid/dex/debug/DebugElementType;

    invoke-virtual {p0}, Lcom/reandroid/dex/debug/DebugLineNumberBlock;->getIndex()I

    move-result p0

    invoke-virtual {v1, v0, p0}, Lcom/reandroid/dex/debug/DebugSequence;->createAtPosition(Lcom/reandroid/dex/debug/DebugElementType;I)Lcom/reandroid/dex/debug/DebugElementBlock;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/debug/DebugAdvanceLine;

    return-object p0

    :cond_0
    return-object v0
.end method

.method private getPreviousLineNumber()I
    .locals 4

    .line 87
    invoke-virtual {p0}, Lcom/reandroid/dex/debug/DebugLineNumberBlock;->getDebugSequence()Lcom/reandroid/dex/debug/DebugSequence;

    move-result-object v0

    .line 88
    invoke-virtual {p0}, Lcom/reandroid/dex/debug/DebugLineNumberBlock;->getIndex()I

    move-result p0

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    if-eqz p0, :cond_1

    add-int/lit8 p0, p0, -0x1

    :goto_0
    if-ltz p0, :cond_1

    .line 93
    invoke-virtual {v0, p0}, Lcom/reandroid/dex/debug/DebugSequence;->get(I)Lcom/reandroid/dex/debug/DebugElementBlock;

    move-result-object v2

    .line 94
    instance-of v3, v2, Lcom/reandroid/dex/debug/DebugLineNumberBlock;

    if-nez v3, :cond_0

    add-int/lit8 p0, p0, -0x1

    goto :goto_0

    .line 97
    :cond_0
    check-cast v2, Lcom/reandroid/dex/debug/DebugLineNumberBlock;

    .line 98
    invoke-virtual {v2}, Lcom/reandroid/dex/debug/DebugLineNumberBlock;->getLineNumber()I

    move-result p0

    return p0

    :cond_1
    return v1
.end method

.method private setUpLineNumber(I)V
    .locals 4

    .line 103
    invoke-direct {p0}, Lcom/reandroid/dex/debug/DebugLineNumberBlock;->getPreviousLineNumber()I

    move-result v0

    sub-int v0, p1, v0

    .line 104
    invoke-direct {p0}, Lcom/reandroid/dex/debug/DebugLineNumberBlock;->getMaxLineDiff()I

    move-result v1

    const/4 v2, -0x4

    if-lt v0, v2, :cond_0

    if-gt v0, v1, :cond_0

    .line 106
    invoke-virtual {p0, v0}, Lcom/reandroid/dex/debug/DebugLineNumberBlock;->setLineDiff(I)V

    return-void

    .line 109
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/dex/debug/DebugLineNumberBlock;->getDebugSequence()Lcom/reandroid/dex/debug/DebugSequence;

    move-result-object v1

    if-eqz v1, :cond_2

    .line 113
    invoke-virtual {p0}, Lcom/reandroid/dex/debug/DebugLineNumberBlock;->getIndex()I

    move-result v2

    const/4 v3, 0x0

    if-nez v2, :cond_1

    .line 115
    invoke-virtual {v1, p1}, Lcom/reandroid/dex/debug/DebugSequence;->setLineStartInternal(I)V

    .line 116
    invoke-virtual {p0, v3}, Lcom/reandroid/dex/debug/DebugLineNumberBlock;->setLineDiff(I)V

    return-void

    .line 119
    :cond_1
    invoke-direct {p0}, Lcom/reandroid/dex/debug/DebugLineNumberBlock;->getOrCreateAdvanceLine()Lcom/reandroid/dex/debug/DebugAdvanceLine;

    move-result-object p1

    if-nez p1, :cond_3

    :cond_2
    return-void

    .line 123
    :cond_3
    invoke-virtual {p0, v3}, Lcom/reandroid/dex/debug/DebugLineNumberBlock;->setLineDiff(I)V

    .line 124
    invoke-virtual {p1, v0}, Lcom/reandroid/dex/debug/DebugAdvanceLine;->setLineDiff(I)V

    return-void
.end method


# virtual methods
.method public appendLabelName(Lcom/reandroid/dex/smali/SmaliWriter;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 171
    invoke-virtual {p0}, Lcom/reandroid/dex/debug/DebugLineNumberBlock;->isValid()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 172
    invoke-virtual {p0}, Lcom/reandroid/dex/debug/DebugLineNumberBlock;->getLineNumber()I

    move-result v0

    const/4 v1, -0x1

    if-eq v0, v1, :cond_0

    .line 176
    invoke-virtual {p0}, Lcom/reandroid/dex/debug/DebugLineNumberBlock;->getSmaliDirective()Lcom/reandroid/dex/smali/SmaliDirective;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/smali/SmaliDirective;->append(Lcom/reandroid/dex/smali/SmaliWriter;)V

    .line 177
    invoke-virtual {p1, v0}, Lcom/reandroid/dex/smali/SmaliWriter;->appendInteger(I)V

    :cond_0
    return-void
.end method

.method compareDetailElement(Lcom/reandroid/dex/debug/DebugElementBlock;)I
    .locals 0

    .line 187
    invoke-virtual {p0}, Lcom/reandroid/dex/debug/DebugLineNumberBlock;->getLineNumber()I

    move-result p0

    invoke-virtual {p1}, Lcom/reandroid/dex/debug/DebugElementBlock;->getLineNumber()I

    move-result p1

    invoke-static {p0, p1}, Lcom/reandroid/utils/CompareUtil;->compare(II)I

    move-result p0

    return p0
.end method

.method public compareLabel(Lcom/reandroid/dex/program/InstructionLabel;)I
    .locals 1

    if-ne p1, p0, :cond_0

    const/4 p0, 0x0

    return p0

    .line 195
    :cond_0
    invoke-super {p0, p1}, Lcom/reandroid/dex/debug/DebugElementBlock;->compareLabel(Lcom/reandroid/dex/program/InstructionLabel;)I

    move-result v0

    if-nez v0, :cond_1

    .line 197
    check-cast p1, Lcom/reandroid/dex/program/DebugLineNumber;

    .line 198
    invoke-virtual {p0}, Lcom/reandroid/dex/debug/DebugLineNumberBlock;->getLineNumber()I

    move-result p0

    invoke-interface {p1}, Lcom/reandroid/dex/program/DebugLineNumber;->getLineNumber()I

    move-result p1

    invoke-static {p0, p1}, Lcom/reandroid/utils/CompareUtil;->compare(II)I

    move-result p0

    return p0

    :cond_1
    return v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 0

    .line 210
    invoke-static {p0, p1}, Lcom/reandroid/dex/program/DebugLineNumber;->equalsDebugLineNumber(Lcom/reandroid/dex/program/DebugLineNumber;Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public equalsLabel(Ljava/lang/Object;)Z
    .locals 3

    const/4 v0, 0x1

    if-ne p1, p0, :cond_0

    return v0

    .line 155
    :cond_0
    instance-of v1, p1, Lcom/reandroid/dex/debug/DebugLineNumberBlock;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    .line 158
    :cond_1
    check-cast p1, Lcom/reandroid/dex/debug/DebugLineNumberBlock;

    .line 159
    invoke-virtual {p0}, Lcom/reandroid/dex/debug/DebugLineNumberBlock;->getTargetAddress()I

    move-result p0

    invoke-virtual {p1}, Lcom/reandroid/dex/debug/DebugLineNumberBlock;->getTargetAddress()I

    move-result p1

    if-ne p0, p1, :cond_2

    return v0

    :cond_2
    return v2
.end method

.method public fromSmali(Lcom/reandroid/dex/smali/model/Smali;)V
    .locals 0

    .line 164
    invoke-super {p0, p1}, Lcom/reandroid/dex/debug/DebugElementBlock;->fromSmali(Lcom/reandroid/dex/smali/model/Smali;)V

    .line 165
    check-cast p1, Lcom/reandroid/dex/smali/model/SmaliLineNumber;

    .line 166
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/model/SmaliLineNumber;->getLineNumber()I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/debug/DebugLineNumberBlock;->setLineNumber(I)V

    return-void
.end method

.method getAddressDiff()I
    .locals 0

    .line 36
    invoke-virtual {p0}, Lcom/reandroid/dex/debug/DebugLineNumberBlock;->getFlagOffset()I

    move-result p0

    div-int/lit8 p0, p0, 0xf

    return p0
.end method

.method public getElementType()Lcom/reandroid/dex/debug/DebugElementType;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/reandroid/dex/debug/DebugElementType<",
            "Lcom/reandroid/dex/debug/DebugLineNumberBlock;",
            ">;"
        }
    .end annotation

    .line 182
    sget-object p0, Lcom/reandroid/dex/debug/DebugElementType;->LINE_NUMBER:Lcom/reandroid/dex/debug/DebugElementType;

    return-object p0
.end method

.method public getLabelType()Lcom/reandroid/dex/program/InstructionLabelType;
    .locals 0

    .line 78
    sget-object p0, Lcom/reandroid/dex/program/InstructionLabelType;->LINE:Lcom/reandroid/dex/program/InstructionLabelType;

    return-object p0
.end method

.method getLineDiff()I
    .locals 0

    .line 52
    invoke-virtual {p0}, Lcom/reandroid/dex/debug/DebugLineNumberBlock;->getFlagOffset()I

    move-result p0

    rem-int/lit8 p0, p0, 0xf

    add-int/lit8 p0, p0, -0x4

    return p0
.end method

.method public getLineNumber()I
    .locals 0

    .line 73
    invoke-super {p0}, Lcom/reandroid/dex/debug/DebugElementBlock;->getLineNumber()I

    move-result p0

    return p0
.end method

.method public hashCode()I
    .locals 0

    .line 205
    invoke-static {p0}, Lcom/reandroid/dex/program/DebugLineNumber;->hashCodeOfDebugLineNumber(Lcom/reandroid/dex/program/DebugLineNumber;)I

    move-result p0

    return p0
.end method

.method setAddressDiff(I)V
    .locals 3

    .line 39
    invoke-virtual {p0}, Lcom/reandroid/dex/debug/DebugLineNumberBlock;->getLineDiff()I

    move-result v0

    mul-int/lit8 v1, p1, 0xf

    add-int/2addr v1, v0

    add-int/lit8 v1, v1, 0x4

    const/16 v2, 0xf5

    if-le v1, v2, :cond_0

    .line 42
    invoke-super {p0, p1}, Lcom/reandroid/dex/debug/DebugElementBlock;->setAddressDiff(I)V

    add-int/lit8 v1, v0, 0x4

    :cond_0
    if-gez v1, :cond_1

    const/4 v1, 0x0

    .line 48
    :cond_1
    invoke-virtual {p0, v1}, Lcom/reandroid/dex/debug/DebugLineNumberBlock;->setFlagOffset(I)V

    return-void
.end method

.method setLineDiff(I)V
    .locals 3

    .line 55
    invoke-virtual {p0}, Lcom/reandroid/dex/debug/DebugLineNumberBlock;->getAddressDiff()I

    move-result v0

    mul-int/lit8 v0, v0, 0xf

    add-int v1, v0, p1

    add-int/lit8 v1, v1, 0x4

    const/16 v2, 0xf5

    if-le v1, v2, :cond_0

    .line 58
    invoke-direct {p0}, Lcom/reandroid/dex/debug/DebugLineNumberBlock;->getOrCreateAdvanceLine()Lcom/reandroid/dex/debug/DebugAdvanceLine;

    move-result-object v1

    add-int/lit8 p1, p1, -0x4

    .line 60
    invoke-virtual {v1, p1}, Lcom/reandroid/dex/debug/DebugAdvanceLine;->setLineDiff(I)V

    goto :goto_0

    :cond_0
    move v0, v1

    .line 63
    :goto_0
    invoke-virtual {p0, v0}, Lcom/reandroid/dex/debug/DebugLineNumberBlock;->setFlagOffset(I)V

    return-void
.end method

.method public setLineNumber(I)V
    .locals 0

    .line 83
    invoke-direct {p0, p1}, Lcom/reandroid/dex/debug/DebugLineNumberBlock;->setUpLineNumber(I)V

    .line 84
    invoke-super {p0, p1}, Lcom/reandroid/dex/debug/DebugElementBlock;->setLineNumber(I)V

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 0

    .line 215
    invoke-static {p0}, Lcom/reandroid/dex/program/DebugLineNumber;->formatToString(Lcom/reandroid/dex/program/DebugLineNumber;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
