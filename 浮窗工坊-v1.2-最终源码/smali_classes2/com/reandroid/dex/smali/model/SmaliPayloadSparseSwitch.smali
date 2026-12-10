.class public Lcom/reandroid/dex/smali/model/SmaliPayloadSparseSwitch;
.super Lcom/reandroid/dex/smali/model/SmaliSwitchPayload;
.source "SmaliPayloadSparseSwitch.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/reandroid/dex/smali/model/SmaliSwitchPayload<",
        "Lcom/reandroid/dex/smali/model/SmaliSparseSwitchEntry;",
        ">;"
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 26
    sget-object v0, Lcom/reandroid/dex/smali/model/SmaliInstructionOperand;->NO_OPERAND:Lcom/reandroid/dex/smali/model/SmaliInstructionOperand;

    invoke-direct {p0, v0}, Lcom/reandroid/dex/smali/model/SmaliSwitchPayload;-><init>(Lcom/reandroid/dex/smali/model/SmaliInstructionOperand;)V

    return-void
.end method


# virtual methods
.method bridge synthetic createEntry()Lcom/reandroid/dex/smali/model/Smali;
    .locals 0

    .line 23
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliPayloadSparseSwitch;->createEntry()Lcom/reandroid/dex/smali/model/SmaliSparseSwitchEntry;

    move-result-object p0

    return-object p0
.end method

.method createEntry()Lcom/reandroid/dex/smali/model/SmaliSparseSwitchEntry;
    .locals 0

    .line 53
    new-instance p0, Lcom/reandroid/dex/smali/model/SmaliSparseSwitchEntry;

    invoke-direct {p0}, Lcom/reandroid/dex/smali/model/SmaliSparseSwitchEntry;-><init>()V

    return-object p0
.end method

.method public getCodeUnits()I
    .locals 0

    .line 36
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliPayloadSparseSwitch;->getCount()I

    move-result p0

    shl-int/lit8 p0, p0, 0x3

    add-int/lit8 p0, p0, 0x4

    .line 40
    div-int/lit8 p0, p0, 0x2

    return p0
.end method

.method public getOpcode()Lcom/reandroid/dex/ins/Opcode;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/reandroid/dex/ins/Opcode<",
            "Lcom/reandroid/dex/ins/InsSparseSwitchData;",
            ">;"
        }
    .end annotation

    .line 49
    sget-object p0, Lcom/reandroid/dex/ins/Opcode;->SPARSE_SWITCH_PAYLOAD:Lcom/reandroid/dex/ins/Opcode;

    return-object p0
.end method

.method public getSmaliDirective()Lcom/reandroid/dex/smali/SmaliDirective;
    .locals 0

    .line 45
    sget-object p0, Lcom/reandroid/dex/smali/SmaliDirective;->SPARSE_SWITCH:Lcom/reandroid/dex/smali/SmaliDirective;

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

    .line 31
    sget-object p0, Lcom/reandroid/dex/ins/Opcode;->SPARSE_SWITCH:Lcom/reandroid/dex/ins/Opcode;

    return-object p0
.end method
