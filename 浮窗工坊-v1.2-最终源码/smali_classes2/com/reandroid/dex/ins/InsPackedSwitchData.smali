.class public Lcom/reandroid/dex/ins/InsPackedSwitchData;
.super Lcom/reandroid/dex/ins/InsSwitchPayload;
.source "InsPackedSwitchData.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/reandroid/dex/ins/InsSwitchPayload<",
        "Lcom/reandroid/dex/ins/PackedSwitchEntry;",
        ">;"
    }
.end annotation


# static fields
.field public static final CREATOR:Lcom/reandroid/arsc/base/Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/arsc/base/Creator<",
            "Lcom/reandroid/dex/ins/PackedSwitchEntry;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private final elements:Lcom/reandroid/dex/ins/PackedSwitchDataList;

.field private final firstKey:Lcom/reandroid/arsc/item/IntegerItem;

.field private mReplacement:Lcom/reandroid/dex/ins/InsSparseSwitchData;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 174
    new-instance v0, Lcom/reandroid/dex/ins/InsPackedSwitchData$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lcom/reandroid/dex/ins/InsPackedSwitchData$$ExternalSyntheticLambda0;-><init>()V

    sput-object v0, Lcom/reandroid/dex/ins/InsPackedSwitchData;->CREATOR:Lcom/reandroid/arsc/base/Creator;

    return-void
.end method

.method public constructor <init>()V
    .locals 5

    .line 40
    sget-object v0, Lcom/reandroid/dex/ins/Opcode;->PACKED_SWITCH_PAYLOAD:Lcom/reandroid/dex/ins/Opcode;

    const/4 v1, 0x3

    invoke-direct {p0, v1, v0}, Lcom/reandroid/dex/ins/InsSwitchPayload;-><init>(ILcom/reandroid/dex/ins/Opcode;)V

    .line 41
    new-instance v0, Lcom/reandroid/arsc/item/ShortItem;

    invoke-direct {v0}, Lcom/reandroid/arsc/item/ShortItem;-><init>()V

    .line 42
    new-instance v2, Lcom/reandroid/arsc/item/IntegerItem;

    invoke-direct {v2}, Lcom/reandroid/arsc/item/IntegerItem;-><init>()V

    iput-object v2, p0, Lcom/reandroid/dex/ins/InsPackedSwitchData;->firstKey:Lcom/reandroid/arsc/item/IntegerItem;

    .line 43
    new-instance v3, Lcom/reandroid/dex/ins/PackedSwitchDataList;

    invoke-direct {v3, p0, v0}, Lcom/reandroid/dex/ins/PackedSwitchDataList;-><init>(Lcom/reandroid/dex/ins/InsPackedSwitchData;Lcom/reandroid/arsc/item/IntegerReference;)V

    iput-object v3, p0, Lcom/reandroid/dex/ins/InsPackedSwitchData;->elements:Lcom/reandroid/dex/ins/PackedSwitchDataList;

    const/4 v4, 0x1

    .line 45
    invoke-virtual {p0, v4, v0}, Lcom/reandroid/dex/ins/InsPackedSwitchData;->addChild(ILcom/reandroid/arsc/base/Block;)V

    const/4 v0, 0x2

    .line 46
    invoke-virtual {p0, v0, v2}, Lcom/reandroid/dex/ins/InsPackedSwitchData;->addChild(ILcom/reandroid/arsc/base/Block;)V

    .line 47
    invoke-virtual {p0, v1, v3}, Lcom/reandroid/dex/ins/InsPackedSwitchData;->addChild(ILcom/reandroid/arsc/base/Block;)V

    return-void
.end method


# virtual methods
.method public appendCode(Lcom/reandroid/dex/smali/SmaliWriter;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 158
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/InsPackedSwitchData;->getSmaliDirective()Lcom/reandroid/dex/smali/SmaliDirective;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/reandroid/dex/smali/SmaliDirective;->append(Lcom/reandroid/dex/smali/SmaliWriter;)V

    .line 159
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/InsPackedSwitchData;->getFirstKey()I

    move-result v0

    invoke-virtual {p1, v0}, Lcom/reandroid/dex/smali/SmaliWriter;->appendHex(I)V

    .line 160
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliWriter;->indentPlus()V

    .line 161
    iget-object v0, p0, Lcom/reandroid/dex/ins/InsPackedSwitchData;->elements:Lcom/reandroid/dex/ins/PackedSwitchDataList;

    invoke-virtual {v0, p1}, Lcom/reandroid/dex/ins/PackedSwitchDataList;->append(Lcom/reandroid/dex/smali/SmaliWriter;)V

    .line 162
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliWriter;->indentMinus()V

    .line 163
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/InsPackedSwitchData;->getSmaliDirective()Lcom/reandroid/dex/smali/SmaliDirective;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/smali/SmaliDirective;->appendEnd(Lcom/reandroid/dex/smali/SmaliWriter;)V

    return-void
.end method

.method public fromSmali(Lcom/reandroid/dex/smali/model/SmaliInstruction;)V
    .locals 1

    .line 136
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/ins/InsPackedSwitchData;->validateOpcode(Lcom/reandroid/dex/smali/model/SmaliInstruction;)V

    .line 137
    check-cast p1, Lcom/reandroid/dex/smali/model/SmaliPayloadPackedSwitch;

    .line 139
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/model/SmaliPayloadPackedSwitch;->getFirstKey()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/ins/InsPackedSwitchData;->setFirstKey(I)V

    .line 140
    iget-object p0, p0, Lcom/reandroid/dex/ins/InsPackedSwitchData;->elements:Lcom/reandroid/dex/ins/PackedSwitchDataList;

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/ins/PackedSwitchDataList;->fromSmali(Lcom/reandroid/dex/smali/model/SmaliPayloadPackedSwitch;)V

    return-void
.end method

.method public get(I)Lcom/reandroid/dex/ins/PackedSwitchEntry;
    .locals 0

    .line 63
    iget-object p0, p0, Lcom/reandroid/dex/ins/InsPackedSwitchData;->elements:Lcom/reandroid/dex/ins/PackedSwitchDataList;

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/ins/PackedSwitchDataList;->get(I)Lcom/reandroid/arsc/base/Block;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/ins/PackedSwitchEntry;

    return-object p0
.end method

.method public bridge synthetic get(I)Lcom/reandroid/dex/ins/PayloadEntry;
    .locals 0

    .line 32
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/ins/InsPackedSwitchData;->get(I)Lcom/reandroid/dex/ins/PackedSwitchEntry;

    move-result-object p0

    return-object p0
.end method

.method public getFirstKey()I
    .locals 0

    .line 51
    iget-object p0, p0, Lcom/reandroid/dex/ins/InsPackedSwitchData;->firstKey:Lcom/reandroid/arsc/item/IntegerItem;

    invoke-virtual {p0}, Lcom/reandroid/arsc/item/IntegerItem;->get()I

    move-result p0

    return p0
.end method

.method public getLabelType()Lcom/reandroid/dex/program/InstructionLabelType;
    .locals 0

    .line 124
    sget-object p0, Lcom/reandroid/dex/program/InstructionLabelType;->P_SWITCH_DATA:Lcom/reandroid/dex/program/InstructionLabelType;

    return-object p0
.end method

.method public getLabels()Ljava/util/Iterator;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/ins/PackedSwitchEntry;",
            ">;"
        }
    .end annotation

    .line 119
    iget-object p0, p0, Lcom/reandroid/dex/ins/InsPackedSwitchData;->elements:Lcom/reandroid/dex/ins/PackedSwitchDataList;

    invoke-virtual {p0}, Lcom/reandroid/dex/ins/PackedSwitchDataList;->getLabels()Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public getSmaliDirective()Lcom/reandroid/dex/smali/SmaliDirective;
    .locals 0

    .line 114
    sget-object p0, Lcom/reandroid/dex/smali/SmaliDirective;->PACKED_SWITCH:Lcom/reandroid/dex/smali/SmaliDirective;

    return-object p0
.end method

.method public getSwitch()Lcom/reandroid/dex/ins/InsPackedSwitch;
    .locals 0

    .line 109
    invoke-super {p0}, Lcom/reandroid/dex/ins/InsSwitchPayload;->getSwitch()Lcom/reandroid/dex/ins/InsSwitch;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/ins/InsPackedSwitch;

    return-object p0
.end method

.method public bridge synthetic getSwitch()Lcom/reandroid/dex/ins/InsSwitch;
    .locals 0

    .line 32
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/InsPackedSwitchData;->getSwitch()Lcom/reandroid/dex/ins/InsPackedSwitch;

    move-result-object p0

    return-object p0
.end method

.method public getSwitchOpcode()Lcom/reandroid/dex/ins/Opcode;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/reandroid/dex/ins/Opcode<",
            "Lcom/reandroid/dex/ins/InsPackedSwitch;",
            ">;"
        }
    .end annotation

    .line 104
    sget-object p0, Lcom/reandroid/dex/ins/Opcode;->PACKED_SWITCH:Lcom/reandroid/dex/ins/Opcode;

    return-object p0
.end method

.method public iterator()Ljava/util/Iterator;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/ins/PackedSwitchEntry;",
            ">;"
        }
    .end annotation

    .line 59
    iget-object p0, p0, Lcom/reandroid/dex/ins/InsPackedSwitchData;->elements:Lcom/reandroid/dex/ins/PackedSwitchDataList;

    invoke-virtual {p0}, Lcom/reandroid/dex/ins/PackedSwitchDataList;->iterator()Ljava/util/Iterator;

    move-result-object p0

    invoke-static {p0}, Lcom/reandroid/utils/ObjectsUtil;->cast(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/Iterator;

    return-object p0
.end method

.method public merge(Lcom/reandroid/dex/ins/Ins;)V
    .locals 1

    .line 129
    check-cast p1, Lcom/reandroid/dex/ins/InsPackedSwitchData;

    .line 130
    invoke-virtual {p1}, Lcom/reandroid/dex/ins/InsPackedSwitchData;->getFirstKey()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/ins/InsPackedSwitchData;->setFirstKey(I)V

    .line 131
    iget-object p0, p0, Lcom/reandroid/dex/ins/InsPackedSwitchData;->elements:Lcom/reandroid/dex/ins/PackedSwitchDataList;

    iget-object p1, p1, Lcom/reandroid/dex/ins/InsPackedSwitchData;->elements:Lcom/reandroid/dex/ins/PackedSwitchDataList;

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/ins/PackedSwitchDataList;->merge(Lcom/reandroid/dex/ins/PackedSwitchDataList;)V

    return-void
.end method

.method onDataChange(II)V
    .locals 0

    .line 77
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/InsPackedSwitchData;->replaceBySparse()Lcom/reandroid/dex/ins/InsSparseSwitchData;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/ins/InsSparseSwitchData;->get(I)Lcom/reandroid/dex/ins/SparseSwitchEntry;

    move-result-object p0

    invoke-virtual {p0, p2}, Lcom/reandroid/dex/ins/SparseSwitchEntry;->set(I)V

    return-void
.end method

.method public replaceBySparse()Lcom/reandroid/dex/ins/InsSparseSwitchData;
    .locals 3

    .line 80
    iget-object v0, p0, Lcom/reandroid/dex/ins/InsPackedSwitchData;->mReplacement:Lcom/reandroid/dex/ins/InsSparseSwitchData;

    if-eqz v0, :cond_0

    return-object v0

    .line 84
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/InsPackedSwitchData;->requestLock()Ljava/lang/Object;

    move-result-object v0

    .line 86
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/InsPackedSwitchData;->getSwitch()Lcom/reandroid/dex/ins/InsPackedSwitch;

    move-result-object v1

    .line 87
    invoke-virtual {v1}, Lcom/reandroid/dex/ins/InsPackedSwitch;->getSparseSwitchReplacement()Lcom/reandroid/dex/ins/InsSparseSwitch;

    move-result-object v1

    .line 89
    sget-object v2, Lcom/reandroid/dex/ins/Opcode;->SPARSE_SWITCH_PAYLOAD:Lcom/reandroid/dex/ins/Opcode;

    invoke-virtual {v2}, Lcom/reandroid/dex/ins/Opcode;->newInstance()Lcom/reandroid/dex/ins/Ins;

    move-result-object v2

    check-cast v2, Lcom/reandroid/dex/ins/InsSparseSwitchData;

    .line 90
    iput-object v2, p0, Lcom/reandroid/dex/ins/InsPackedSwitchData;->mReplacement:Lcom/reandroid/dex/ins/InsSparseSwitchData;

    .line 92
    invoke-virtual {v2, v1}, Lcom/reandroid/dex/ins/InsSparseSwitchData;->setSwitch(Lcom/reandroid/dex/ins/InsSwitch;)V

    .line 93
    iget-object v1, p0, Lcom/reandroid/dex/ins/InsPackedSwitchData;->elements:Lcom/reandroid/dex/ins/PackedSwitchDataList;

    invoke-virtual {v2, v1}, Lcom/reandroid/dex/ins/InsSparseSwitchData;->fromPackedSwitchData(Lcom/reandroid/dex/ins/PackedSwitchDataList;)V

    .line 95
    invoke-virtual {p0, v2}, Lcom/reandroid/dex/ins/InsPackedSwitchData;->replace(Lcom/reandroid/dex/ins/Ins;)V

    .line 97
    invoke-virtual {p0, v0}, Lcom/reandroid/dex/ins/InsPackedSwitchData;->releaseLock(Ljava/lang/Object;)V

    return-object v2
.end method

.method public setFirstKey(I)V
    .locals 0

    .line 54
    iget-object p0, p0, Lcom/reandroid/dex/ins/InsPackedSwitchData;->firstKey:Lcom/reandroid/arsc/item/IntegerItem;

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/item/IntegerItem;->set(I)V

    return-void
.end method

.method public setSize(I)V
    .locals 2

    .line 71
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/InsPackedSwitchData;->requestLock()Ljava/lang/Object;

    move-result-object v0

    .line 72
    iget-object v1, p0, Lcom/reandroid/dex/ins/InsPackedSwitchData;->elements:Lcom/reandroid/dex/ins/PackedSwitchDataList;

    invoke-virtual {v1, p1}, Lcom/reandroid/dex/ins/PackedSwitchDataList;->setSize(I)V

    .line 73
    invoke-virtual {p0, v0}, Lcom/reandroid/dex/ins/InsPackedSwitchData;->releaseLock(Ljava/lang/Object;)V

    return-void
.end method

.method public size()I
    .locals 0

    .line 67
    iget-object p0, p0, Lcom/reandroid/dex/ins/InsPackedSwitchData;->elements:Lcom/reandroid/dex/ins/PackedSwitchDataList;

    invoke-virtual {p0}, Lcom/reandroid/dex/ins/PackedSwitchDataList;->size()I

    move-result p0

    return p0
.end method

.method toSmaliEntries(Lcom/reandroid/dex/smali/model/SmaliInstruction;)V
    .locals 0

    .line 152
    invoke-super {p0, p1}, Lcom/reandroid/dex/ins/InsSwitchPayload;->toSmaliEntries(Lcom/reandroid/dex/smali/model/SmaliInstruction;)V

    .line 153
    iget-object p0, p0, Lcom/reandroid/dex/ins/InsPackedSwitchData;->elements:Lcom/reandroid/dex/ins/PackedSwitchDataList;

    check-cast p1, Lcom/reandroid/dex/smali/model/SmaliPayloadPackedSwitch;

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/ins/PackedSwitchDataList;->toSmali(Lcom/reandroid/dex/smali/model/SmaliPayloadPackedSwitch;)V

    return-void
.end method

.method toSmaliOperand(Lcom/reandroid/dex/smali/model/SmaliInstruction;)V
    .locals 0

    .line 145
    invoke-super {p0, p1}, Lcom/reandroid/dex/ins/InsSwitchPayload;->toSmaliOperand(Lcom/reandroid/dex/smali/model/SmaliInstruction;)V

    .line 147
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/model/SmaliInstruction;->getOperand()Lcom/reandroid/dex/smali/model/SmaliInstructionOperand;

    move-result-object p1

    check-cast p1, Lcom/reandroid/dex/smali/model/SmaliInstructionOperand$SmaliHexOperand;

    .line 148
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/InsPackedSwitchData;->getFirstKey()I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-virtual {p1, p0}, Lcom/reandroid/dex/smali/model/SmaliInstructionOperand$SmaliHexOperand;->setNumber(Ljava/lang/Number;)V

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 168
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "InsPackedSwitchData{, firstKey="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/reandroid/dex/ins/InsPackedSwitchData;->firstKey:Lcom/reandroid/arsc/item/IntegerItem;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", elements="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object p0, p0, Lcom/reandroid/dex/ins/InsPackedSwitchData;->elements:Lcom/reandroid/dex/ins/PackedSwitchDataList;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    const/16 v0, 0x7d

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
