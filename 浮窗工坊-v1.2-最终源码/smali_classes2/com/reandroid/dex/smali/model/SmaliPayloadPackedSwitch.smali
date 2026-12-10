.class public Lcom/reandroid/dex/smali/model/SmaliPayloadPackedSwitch;
.super Lcom/reandroid/dex/smali/model/SmaliSwitchPayload;
.source "SmaliPayloadPackedSwitch.java"

# interfaces
.implements Lcom/reandroid/dex/smali/SmaliRegion;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/reandroid/dex/smali/model/SmaliSwitchPayload<",
        "Lcom/reandroid/dex/smali/model/SmaliPackedSwitchEntry;",
        ">;",
        "Lcom/reandroid/dex/smali/SmaliRegion;"
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 27
    new-instance v0, Lcom/reandroid/dex/smali/model/SmaliInstructionOperand$SmaliHexOperand;

    invoke-direct {v0}, Lcom/reandroid/dex/smali/model/SmaliInstructionOperand$SmaliHexOperand;-><init>()V

    invoke-direct {p0, v0}, Lcom/reandroid/dex/smali/model/SmaliSwitchPayload;-><init>(Lcom/reandroid/dex/smali/model/SmaliInstructionOperand;)V

    return-void
.end method


# virtual methods
.method bridge synthetic createEntry()Lcom/reandroid/dex/smali/model/Smali;
    .locals 0

    .line 23
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliPayloadPackedSwitch;->createEntry()Lcom/reandroid/dex/smali/model/SmaliPackedSwitchEntry;

    move-result-object p0

    return-object p0
.end method

.method createEntry()Lcom/reandroid/dex/smali/model/SmaliPackedSwitchEntry;
    .locals 0

    .line 62
    new-instance p0, Lcom/reandroid/dex/smali/model/SmaliPackedSwitchEntry;

    invoke-direct {p0}, Lcom/reandroid/dex/smali/model/SmaliPackedSwitchEntry;-><init>()V

    return-object p0
.end method

.method public getCodeUnits()I
    .locals 0

    .line 43
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliPayloadPackedSwitch;->getEntries()Lcom/reandroid/dex/smali/model/SmaliSet;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliSet;->size()I

    move-result p0

    shl-int/lit8 p0, p0, 0x2

    add-int/lit8 p0, p0, 0x8

    .line 48
    div-int/lit8 p0, p0, 0x2

    return p0
.end method

.method public getFirstKey()I
    .locals 2

    .line 31
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliPayloadPackedSwitch;->getOperand()Lcom/reandroid/dex/smali/model/SmaliInstructionOperand$SmaliHexOperand;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliInstructionOperand$SmaliHexOperand;->getValueAsLong()J

    move-result-wide v0

    long-to-int p0, v0

    return p0
.end method

.method public getOpcode()Lcom/reandroid/dex/ins/Opcode;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/reandroid/dex/ins/Opcode<",
            "Lcom/reandroid/dex/ins/InsPackedSwitchData;",
            ">;"
        }
    .end annotation

    .line 58
    sget-object p0, Lcom/reandroid/dex/ins/Opcode;->PACKED_SWITCH_PAYLOAD:Lcom/reandroid/dex/ins/Opcode;

    return-object p0
.end method

.method public getOperand()Lcom/reandroid/dex/smali/model/SmaliInstructionOperand$SmaliHexOperand;
    .locals 0

    .line 53
    invoke-super {p0}, Lcom/reandroid/dex/smali/model/SmaliSwitchPayload;->getOperand()Lcom/reandroid/dex/smali/model/SmaliInstructionOperand;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/smali/model/SmaliInstructionOperand$SmaliHexOperand;

    return-object p0
.end method

.method public bridge synthetic getOperand()Lcom/reandroid/dex/smali/model/SmaliInstructionOperand;
    .locals 0

    .line 23
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliPayloadPackedSwitch;->getOperand()Lcom/reandroid/dex/smali/model/SmaliInstructionOperand$SmaliHexOperand;

    move-result-object p0

    return-object p0
.end method

.method public getSmaliDirective()Lcom/reandroid/dex/smali/SmaliDirective;
    .locals 0

    .line 67
    sget-object p0, Lcom/reandroid/dex/smali/SmaliDirective;->PACKED_SWITCH:Lcom/reandroid/dex/smali/SmaliDirective;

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

    .line 39
    sget-object p0, Lcom/reandroid/dex/ins/Opcode;->PACKED_SWITCH:Lcom/reandroid/dex/ins/Opcode;

    return-object p0
.end method

.method public setFirstKey(I)V
    .locals 0

    .line 34
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliPayloadPackedSwitch;->getOperand()Lcom/reandroid/dex/smali/model/SmaliInstructionOperand$SmaliHexOperand;

    move-result-object p0

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/smali/model/SmaliInstructionOperand$SmaliHexOperand;->setNumber(Ljava/lang/Number;)V

    return-void
.end method
