.class public Lcom/reandroid/dex/ins/InsPackedSwitch;
.super Lcom/reandroid/dex/ins/InsSwitch;
.source "InsPackedSwitch.java"


# instance fields
.field private mReplacement:Lcom/reandroid/dex/ins/InsSparseSwitch;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 25
    sget-object v0, Lcom/reandroid/dex/ins/Opcode;->PACKED_SWITCH:Lcom/reandroid/dex/ins/Opcode;

    invoke-direct {p0, v0}, Lcom/reandroid/dex/ins/InsSwitch;-><init>(Lcom/reandroid/dex/ins/Opcode;)V

    return-void
.end method


# virtual methods
.method getLabelPrefix()Ljava/lang/String;
    .locals 0

    .line 57
    const-string p0, ":pswitch_data_"

    return-object p0
.end method

.method public getLabelType()Lcom/reandroid/dex/program/InstructionLabelType;
    .locals 0

    .line 53
    sget-object p0, Lcom/reandroid/dex/program/InstructionLabelType;->P_SWITCH_DATA:Lcom/reandroid/dex/program/InstructionLabelType;

    return-object p0
.end method

.method public getPayload()Lcom/reandroid/dex/ins/InsPackedSwitchData;
    .locals 0

    .line 30
    invoke-super {p0}, Lcom/reandroid/dex/ins/InsSwitch;->getPayload()Lcom/reandroid/dex/ins/InsSwitchPayload;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/ins/InsPackedSwitchData;

    return-object p0
.end method

.method public bridge synthetic getPayload()Lcom/reandroid/dex/ins/InsSwitchPayload;
    .locals 0

    .line 20
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/InsPackedSwitch;->getPayload()Lcom/reandroid/dex/ins/InsPackedSwitchData;

    move-result-object p0

    return-object p0
.end method

.method public getPayloadOpcode()Lcom/reandroid/dex/ins/Opcode;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/reandroid/dex/ins/Opcode<",
            "Lcom/reandroid/dex/ins/InsPackedSwitchData;",
            ">;"
        }
    .end annotation

    .line 34
    sget-object p0, Lcom/reandroid/dex/ins/Opcode;->PACKED_SWITCH_PAYLOAD:Lcom/reandroid/dex/ins/Opcode;

    return-object p0
.end method

.method getSparseSwitchReplacement()Lcom/reandroid/dex/ins/InsSparseSwitch;
    .locals 3

    .line 38
    iget-object v0, p0, Lcom/reandroid/dex/ins/InsPackedSwitch;->mReplacement:Lcom/reandroid/dex/ins/InsSparseSwitch;

    if-nez v0, :cond_0

    .line 40
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/InsPackedSwitch;->getRegister()I

    move-result v0

    .line 41
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/InsPackedSwitch;->getTargetAddress()I

    move-result v1

    .line 42
    sget-object v2, Lcom/reandroid/dex/ins/Opcode;->SPARSE_SWITCH:Lcom/reandroid/dex/ins/Opcode;

    invoke-virtual {p0, v2}, Lcom/reandroid/dex/ins/InsPackedSwitch;->replace(Lcom/reandroid/dex/ins/Opcode;)Lcom/reandroid/dex/ins/Ins;

    move-result-object v2

    check-cast v2, Lcom/reandroid/dex/ins/InsSparseSwitch;

    .line 43
    iput-object v2, p0, Lcom/reandroid/dex/ins/InsPackedSwitch;->mReplacement:Lcom/reandroid/dex/ins/InsSparseSwitch;

    .line 44
    invoke-virtual {v2, v0}, Lcom/reandroid/dex/ins/InsSparseSwitch;->setRegister(I)V

    .line 45
    invoke-virtual {v2}, Lcom/reandroid/dex/ins/InsSparseSwitch;->clearReferenceLabels()V

    .line 46
    invoke-virtual {v2, v1}, Lcom/reandroid/dex/ins/InsSparseSwitch;->setTargetAddress(I)V

    return-object v2

    :cond_0
    return-object v0
.end method
