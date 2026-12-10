.class public Lcom/reandroid/dex/ins/InsSparseSwitchData;
.super Lcom/reandroid/dex/ins/InsSwitchPayload;
.source "InsSparseSwitchData.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/reandroid/dex/ins/InsSwitchPayload<",
        "Lcom/reandroid/dex/ins/SparseSwitchEntry;",
        ">;"
    }
.end annotation


# instance fields
.field private final elementCount:Lcom/reandroid/arsc/item/ShortItem;

.field final elements:Lcom/reandroid/arsc/container/CountedBlockList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/arsc/container/CountedBlockList<",
            "Lcom/reandroid/arsc/item/IntegerItem;",
            ">;"
        }
    .end annotation
.end field

.field final keys:Lcom/reandroid/arsc/container/CountedBlockList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/arsc/container/CountedBlockList<",
            "Lcom/reandroid/dex/ins/SparseSwitchEntryKey;",
            ">;"
        }
    .end annotation
.end field

.field mSortRequired:Z


# direct methods
.method public constructor <init>()V
    .locals 5

    .line 44
    sget-object v0, Lcom/reandroid/dex/ins/Opcode;->SPARSE_SWITCH_PAYLOAD:Lcom/reandroid/dex/ins/Opcode;

    const/4 v1, 0x3

    invoke-direct {p0, v1, v0}, Lcom/reandroid/dex/ins/InsSwitchPayload;-><init>(ILcom/reandroid/dex/ins/Opcode;)V

    .line 45
    new-instance v0, Lcom/reandroid/arsc/item/ShortItem;

    invoke-direct {v0}, Lcom/reandroid/arsc/item/ShortItem;-><init>()V

    iput-object v0, p0, Lcom/reandroid/dex/ins/InsSparseSwitchData;->elementCount:Lcom/reandroid/arsc/item/ShortItem;

    .line 47
    new-instance v2, Lcom/reandroid/arsc/container/CountedBlockList;

    sget-object v3, Lcom/reandroid/arsc/item/IntegerItem;->CREATOR:Lcom/reandroid/arsc/base/Creator;

    invoke-direct {v2, v3, v0}, Lcom/reandroid/arsc/container/CountedBlockList;-><init>(Lcom/reandroid/arsc/base/Creator;Lcom/reandroid/arsc/item/IntegerReference;)V

    iput-object v2, p0, Lcom/reandroid/dex/ins/InsSparseSwitchData;->elements:Lcom/reandroid/arsc/container/CountedBlockList;

    .line 48
    new-instance v3, Lcom/reandroid/arsc/container/CountedBlockList;

    sget-object v4, Lcom/reandroid/dex/ins/SparseSwitchEntryKey;->CREATOR:Lcom/reandroid/arsc/base/Creator;

    invoke-direct {v3, v4, v0}, Lcom/reandroid/arsc/container/CountedBlockList;-><init>(Lcom/reandroid/arsc/base/Creator;Lcom/reandroid/arsc/item/IntegerReference;)V

    iput-object v3, p0, Lcom/reandroid/dex/ins/InsSparseSwitchData;->keys:Lcom/reandroid/arsc/container/CountedBlockList;

    const/4 v4, 0x1

    .line 50
    invoke-virtual {p0, v4, v0}, Lcom/reandroid/dex/ins/InsSparseSwitchData;->addChild(ILcom/reandroid/arsc/base/Block;)V

    const/4 v0, 0x2

    .line 51
    invoke-virtual {p0, v0, v2}, Lcom/reandroid/dex/ins/InsSparseSwitchData;->addChild(ILcom/reandroid/arsc/base/Block;)V

    .line 52
    invoke-virtual {p0, v1, v3}, Lcom/reandroid/dex/ins/InsSparseSwitchData;->addChild(ILcom/reandroid/arsc/base/Block;)V

    return-void
.end method

.method static synthetic lambda$sort$0(Lcom/reandroid/arsc/item/IntegerItem;Lcom/reandroid/arsc/item/IntegerItem;)I
    .locals 0

    .line 96
    invoke-virtual {p0}, Lcom/reandroid/arsc/item/IntegerItem;->get()I

    move-result p0

    invoke-virtual {p1}, Lcom/reandroid/arsc/item/IntegerItem;->get()I

    move-result p1

    invoke-static {p0, p1}, Lcom/reandroid/utils/CompareUtil;->compare(II)I

    move-result p0

    return p0
.end method


# virtual methods
.method public appendCode(Lcom/reandroid/dex/smali/SmaliWriter;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/16 v0, 0x2e

    .line 181
    invoke-virtual {p1, v0}, Lcom/reandroid/dex/smali/SmaliWriter;->append(C)Lcom/reandroid/dex/smali/SmaliWriter;

    .line 182
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/InsSparseSwitchData;->getSmaliDirective()Lcom/reandroid/dex/smali/SmaliDirective;

    move-result-object v0

    invoke-virtual {v0}, Lcom/reandroid/dex/smali/SmaliDirective;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/reandroid/dex/smali/SmaliWriter;->append(Ljava/lang/CharSequence;)Lcom/reandroid/dex/smali/SmaliWriter;

    .line 183
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/InsSparseSwitchData;->size()I

    move-result v0

    .line 184
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliWriter;->indentPlus()V

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_0

    .line 186
    invoke-virtual {p0, v1}, Lcom/reandroid/dex/ins/InsSparseSwitchData;->get(I)Lcom/reandroid/dex/ins/SparseSwitchEntry;

    move-result-object v2

    invoke-virtual {v2, p1}, Lcom/reandroid/dex/ins/SparseSwitchEntry;->append(Lcom/reandroid/dex/smali/SmaliWriter;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 188
    :cond_0
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliWriter;->indentMinus()V

    .line 189
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliWriter;->newLine()V

    .line 190
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/InsSparseSwitchData;->getSmaliDirective()Lcom/reandroid/dex/smali/SmaliDirective;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/smali/SmaliDirective;->appendEnd(Lcom/reandroid/dex/smali/SmaliWriter;)V

    return-void
.end method

.method fromPackedSwitchData(Lcom/reandroid/dex/ins/PackedSwitchDataList;)V
    .locals 4

    .line 142
    invoke-virtual {p1}, Lcom/reandroid/dex/ins/PackedSwitchDataList;->size()I

    move-result v0

    .line 143
    invoke-virtual {p0, v0}, Lcom/reandroid/dex/ins/InsSparseSwitchData;->setSize(I)V

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_0

    .line 145
    invoke-virtual {p0, v1}, Lcom/reandroid/dex/ins/InsSparseSwitchData;->get(I)Lcom/reandroid/dex/ins/SparseSwitchEntry;

    move-result-object v2

    invoke-virtual {p1, v1}, Lcom/reandroid/dex/ins/PackedSwitchDataList;->get(I)Lcom/reandroid/arsc/base/Block;

    move-result-object v3

    check-cast v3, Lcom/reandroid/dex/ins/PackedSwitchEntry;

    invoke-virtual {v2, v3}, Lcom/reandroid/dex/ins/SparseSwitchEntry;->fromPackedSwitch(Lcom/reandroid/dex/ins/PackedSwitchEntry;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public fromSmali(Lcom/reandroid/dex/smali/model/SmaliInstruction;)V
    .locals 4

    .line 160
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/ins/InsSparseSwitchData;->validateOpcode(Lcom/reandroid/dex/smali/model/SmaliInstruction;)V

    .line 161
    check-cast p1, Lcom/reandroid/dex/smali/model/SmaliPayloadSparseSwitch;

    .line 162
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/model/SmaliPayloadSparseSwitch;->getCount()I

    move-result v0

    .line 163
    invoke-virtual {p0, v0}, Lcom/reandroid/dex/ins/InsSparseSwitchData;->setSize(I)V

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_0

    .line 165
    invoke-virtual {p0, v1}, Lcom/reandroid/dex/ins/InsSparseSwitchData;->get(I)Lcom/reandroid/dex/ins/SparseSwitchEntry;

    move-result-object v2

    invoke-virtual {p1, v1}, Lcom/reandroid/dex/smali/model/SmaliPayloadSparseSwitch;->getEntry(I)Lcom/reandroid/dex/smali/model/Smali;

    move-result-object v3

    check-cast v3, Lcom/reandroid/dex/smali/model/SmaliSparseSwitchEntry;

    invoke-virtual {v2, v3}, Lcom/reandroid/dex/ins/SparseSwitchEntry;->fromSmali(Lcom/reandroid/dex/smali/model/SmaliSparseSwitchEntry;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x1

    .line 167
    iput-boolean p1, p0, Lcom/reandroid/dex/ins/InsSparseSwitchData;->mSortRequired:Z

    return-void
.end method

.method public bridge synthetic get(I)Lcom/reandroid/dex/ins/PayloadEntry;
    .locals 0

    .line 35
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/ins/InsSparseSwitchData;->get(I)Lcom/reandroid/dex/ins/SparseSwitchEntry;

    move-result-object p0

    return-object p0
.end method

.method public get(I)Lcom/reandroid/dex/ins/SparseSwitchEntry;
    .locals 3

    if-ltz p1, :cond_0

    .line 61
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/InsSparseSwitchData;->size()I

    move-result v0

    if-ge p1, v0, :cond_0

    .line 64
    new-instance v0, Lcom/reandroid/dex/ins/SparseSwitchEntry;

    iget-object v1, p0, Lcom/reandroid/dex/ins/InsSparseSwitchData;->elements:Lcom/reandroid/arsc/container/CountedBlockList;

    invoke-virtual {v1, p1}, Lcom/reandroid/arsc/container/CountedBlockList;->get(I)Lcom/reandroid/arsc/base/Block;

    move-result-object v1

    check-cast v1, Lcom/reandroid/arsc/item/IntegerReference;

    iget-object v2, p0, Lcom/reandroid/dex/ins/InsSparseSwitchData;->keys:Lcom/reandroid/arsc/container/CountedBlockList;

    invoke-virtual {v2, p1}, Lcom/reandroid/arsc/container/CountedBlockList;->get(I)Lcom/reandroid/arsc/base/Block;

    move-result-object p1

    check-cast p1, Lcom/reandroid/dex/ins/SparseSwitchEntryKey;

    invoke-direct {v0, p0, v1, p1}, Lcom/reandroid/dex/ins/SparseSwitchEntry;-><init>(Lcom/reandroid/dex/ins/InsSparseSwitchData;Lcom/reandroid/arsc/item/IntegerReference;Lcom/reandroid/dex/ins/SparseSwitchEntryKey;)V

    return-object v0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public getBaseAddress()I
    .locals 0

    .line 121
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/InsSparseSwitchData;->getSwitch()Lcom/reandroid/dex/ins/InsSparseSwitch;

    move-result-object p0

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return p0

    .line 125
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/InsSparseSwitch;->getAddress()I

    move-result p0

    return p0
.end method

.method public getLabelType()Lcom/reandroid/dex/program/InstructionLabelType;
    .locals 0

    .line 117
    sget-object p0, Lcom/reandroid/dex/program/InstructionLabelType;->S_SWITCH_DATA:Lcom/reandroid/dex/program/InstructionLabelType;

    return-object p0
.end method

.method public getLabels()Ljava/util/Iterator;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/ins/SparseSwitchEntry;",
            ">;"
        }
    .end annotation

    .line 104
    new-instance v0, Lcom/reandroid/utils/collection/ArraySupplierIterator;

    new-instance v1, Lcom/reandroid/dex/ins/InsSparseSwitchData$1;

    invoke-direct {v1, p0}, Lcom/reandroid/dex/ins/InsSparseSwitchData$1;-><init>(Lcom/reandroid/dex/ins/InsSparseSwitchData;)V

    invoke-direct {v0, v1}, Lcom/reandroid/utils/collection/ArraySupplierIterator;-><init>(Lcom/reandroid/common/ArraySupplier;)V

    return-object v0
.end method

.method public getSmaliDirective()Lcom/reandroid/dex/smali/SmaliDirective;
    .locals 0

    .line 195
    sget-object p0, Lcom/reandroid/dex/smali/SmaliDirective;->SPARSE_SWITCH:Lcom/reandroid/dex/smali/SmaliDirective;

    return-object p0
.end method

.method public getSwitch()Lcom/reandroid/dex/ins/InsSparseSwitch;
    .locals 0

    .line 134
    invoke-super {p0}, Lcom/reandroid/dex/ins/InsSwitchPayload;->getSwitch()Lcom/reandroid/dex/ins/InsSwitch;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/ins/InsSparseSwitch;

    return-object p0
.end method

.method public bridge synthetic getSwitch()Lcom/reandroid/dex/ins/InsSwitch;
    .locals 0

    .line 35
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/InsSparseSwitchData;->getSwitch()Lcom/reandroid/dex/ins/InsSparseSwitch;

    move-result-object p0

    return-object p0
.end method

.method public getSwitchOpcode()Lcom/reandroid/dex/ins/Opcode;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/reandroid/dex/ins/Opcode<",
            "Lcom/reandroid/dex/ins/InsSparseSwitch;",
            ">;"
        }
    .end annotation

    .line 130
    sget-object p0, Lcom/reandroid/dex/ins/Opcode;->SPARSE_SWITCH:Lcom/reandroid/dex/ins/Opcode;

    return-object p0
.end method

.method public iterator()Ljava/util/Iterator;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/ins/SparseSwitchEntry;",
            ">;"
        }
    .end annotation

    .line 57
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/InsSparseSwitchData;->getLabels()Ljava/util/Iterator;

    move-result-object p0

    invoke-static {p0}, Lcom/reandroid/utils/ObjectsUtil;->cast(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/Iterator;

    return-object p0
.end method

.method public merge(Lcom/reandroid/dex/ins/Ins;)V
    .locals 4

    .line 150
    check-cast p1, Lcom/reandroid/dex/ins/InsSparseSwitchData;

    .line 151
    invoke-virtual {p1}, Lcom/reandroid/dex/ins/InsSparseSwitchData;->size()I

    move-result v0

    .line 152
    invoke-virtual {p0, v0}, Lcom/reandroid/dex/ins/InsSparseSwitchData;->setSize(I)V

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_0

    .line 154
    invoke-virtual {p0, v1}, Lcom/reandroid/dex/ins/InsSparseSwitchData;->get(I)Lcom/reandroid/dex/ins/SparseSwitchEntry;

    move-result-object v2

    invoke-virtual {p1, v1}, Lcom/reandroid/dex/ins/InsSparseSwitchData;->get(I)Lcom/reandroid/dex/ins/SparseSwitchEntry;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/reandroid/dex/ins/SparseSwitchEntry;->merge(Lcom/reandroid/dex/ins/SparseSwitchEntry;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method protected onPreRefresh()V
    .locals 0

    .line 138
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/InsSparseSwitchData;->sort()V

    .line 139
    invoke-super {p0}, Lcom/reandroid/dex/ins/InsSwitchPayload;->onPreRefresh()V

    return-void
.end method

.method public remove(Lcom/reandroid/dex/ins/SwitchEntry;)Z
    .locals 3

    .line 79
    instance-of v0, p1, Lcom/reandroid/dex/ins/SparseSwitchEntry;

    if-nez v0, :cond_0

    const/4 p0, 0x0

    return p0

    .line 82
    :cond_0
    check-cast p1, Lcom/reandroid/dex/ins/SparseSwitchEntry;

    .line 83
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/InsSparseSwitchData;->requestLock()Ljava/lang/Object;

    move-result-object v0

    .line 84
    iget-object v1, p0, Lcom/reandroid/dex/ins/InsSparseSwitchData;->elements:Lcom/reandroid/arsc/container/CountedBlockList;

    invoke-virtual {p1}, Lcom/reandroid/dex/ins/SparseSwitchEntry;->getElement()Lcom/reandroid/arsc/item/IntegerReference;

    move-result-object v2

    check-cast v2, Lcom/reandroid/arsc/item/IntegerItem;

    invoke-virtual {v1, v2}, Lcom/reandroid/arsc/container/CountedBlockList;->remove(Lcom/reandroid/arsc/base/Block;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 86
    iget-object v2, p0, Lcom/reandroid/dex/ins/InsSparseSwitchData;->keys:Lcom/reandroid/arsc/container/CountedBlockList;

    invoke-virtual {p1}, Lcom/reandroid/dex/ins/SparseSwitchEntry;->getEntryKey()Lcom/reandroid/dex/ins/SparseSwitchEntryKey;

    move-result-object p1

    invoke-virtual {v2, p1}, Lcom/reandroid/arsc/container/CountedBlockList;->remove(Lcom/reandroid/arsc/base/Block;)Z

    .line 88
    :cond_1
    invoke-virtual {p0, v0}, Lcom/reandroid/dex/ins/InsSparseSwitchData;->releaseLock(Ljava/lang/Object;)V

    return v1
.end method

.method public setSize(I)V
    .locals 2

    .line 72
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/InsSparseSwitchData;->requestLock()Ljava/lang/Object;

    move-result-object v0

    .line 73
    iget-object v1, p0, Lcom/reandroid/dex/ins/InsSparseSwitchData;->elements:Lcom/reandroid/arsc/container/CountedBlockList;

    invoke-virtual {v1, p1}, Lcom/reandroid/arsc/container/CountedBlockList;->setSize(I)V

    .line 74
    iget-object v1, p0, Lcom/reandroid/dex/ins/InsSparseSwitchData;->keys:Lcom/reandroid/arsc/container/CountedBlockList;

    invoke-virtual {v1, p1}, Lcom/reandroid/arsc/container/CountedBlockList;->setSize(I)V

    .line 75
    iget-object v1, p0, Lcom/reandroid/dex/ins/InsSparseSwitchData;->elementCount:Lcom/reandroid/arsc/item/ShortItem;

    invoke-virtual {v1, p1}, Lcom/reandroid/arsc/item/ShortItem;->set(I)V

    .line 76
    invoke-virtual {p0, v0}, Lcom/reandroid/dex/ins/InsSparseSwitchData;->releaseLock(Ljava/lang/Object;)V

    return-void
.end method

.method public size()I
    .locals 0

    .line 68
    iget-object p0, p0, Lcom/reandroid/dex/ins/InsSparseSwitchData;->elements:Lcom/reandroid/arsc/container/CountedBlockList;

    invoke-virtual {p0}, Lcom/reandroid/arsc/container/CountedBlockList;->size()I

    move-result p0

    return p0
.end method

.method public sort()V
    .locals 2

    .line 92
    iget-boolean v0, p0, Lcom/reandroid/dex/ins/InsSparseSwitchData;->mSortRequired:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    .line 95
    iput-boolean v0, p0, Lcom/reandroid/dex/ins/InsSparseSwitchData;->mSortRequired:Z

    .line 96
    new-instance v0, Lcom/reandroid/dex/ins/InsSparseSwitchData$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lcom/reandroid/dex/ins/InsSparseSwitchData$$ExternalSyntheticLambda0;-><init>()V

    .line 97
    iget-object v1, p0, Lcom/reandroid/dex/ins/InsSparseSwitchData;->elements:Lcom/reandroid/arsc/container/CountedBlockList;

    invoke-virtual {v1, v0}, Lcom/reandroid/arsc/container/CountedBlockList;->needsSort(Ljava/util/Comparator;)Z

    move-result v1

    if-nez v1, :cond_1

    :cond_0
    return-void

    .line 100
    :cond_1
    iget-object v1, p0, Lcom/reandroid/dex/ins/InsSparseSwitchData;->elements:Lcom/reandroid/arsc/container/CountedBlockList;

    iget-object p0, p0, Lcom/reandroid/dex/ins/InsSparseSwitchData;->keys:Lcom/reandroid/arsc/container/CountedBlockList;

    invoke-virtual {v1, v0, p0}, Lcom/reandroid/arsc/container/CountedBlockList;->sort(Ljava/util/Comparator;Lcom/reandroid/utils/collection/Swappable;)Z

    return-void
.end method

.method toSmaliEntries(Lcom/reandroid/dex/smali/model/SmaliInstruction;)V
    .locals 3

    .line 171
    invoke-super {p0, p1}, Lcom/reandroid/dex/ins/InsSwitchPayload;->toSmaliEntries(Lcom/reandroid/dex/smali/model/SmaliInstruction;)V

    .line 172
    check-cast p1, Lcom/reandroid/dex/smali/model/SmaliPayloadSparseSwitch;

    .line 173
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/InsSparseSwitchData;->size()I

    move-result v0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_0

    .line 175
    invoke-virtual {p0, v1}, Lcom/reandroid/dex/ins/InsSparseSwitchData;->get(I)Lcom/reandroid/dex/ins/SparseSwitchEntry;

    move-result-object v2

    invoke-virtual {v2}, Lcom/reandroid/dex/ins/SparseSwitchEntry;->toSmali()Lcom/reandroid/dex/smali/model/SmaliSparseSwitchEntry;

    move-result-object v2

    invoke-virtual {p1, v2}, Lcom/reandroid/dex/smali/model/SmaliPayloadSparseSwitch;->addEntry(Lcom/reandroid/dex/smali/model/Smali;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method
