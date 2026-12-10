.class public Lorg/jf/baksmali/Adaptors/Format/OffsetInstructionFormatMethodItem;
.super Lorg/jf/baksmali/Adaptors/Format/InstructionMethodItem;
.source "OffsetInstructionFormatMethodItem.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lorg/jf/baksmali/Adaptors/Format/InstructionMethodItem<",
        "Lorg/jf/dexlib2/iface/instruction/OffsetInstruction;",
        ">;"
    }
.end annotation


# static fields
.field static final synthetic $assertionsDisabled:Z


# instance fields
.field protected label:Lorg/jf/baksmali/Adaptors/LabelMethodItem;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>(Lorg/jf/baksmali/BaksmaliOptions;Lorg/jf/baksmali/Adaptors/MethodDefinition;ILorg/jf/dexlib2/iface/instruction/OffsetInstruction;)V
    .locals 1

    .line 46
    invoke-direct {p0, p2, p3, p4}, Lorg/jf/baksmali/Adaptors/Format/InstructionMethodItem;-><init>(Lorg/jf/baksmali/Adaptors/MethodDefinition;ILorg/jf/dexlib2/iface/instruction/Instruction;)V

    .line 48
    new-instance v0, Lorg/jf/baksmali/Adaptors/LabelMethodItem;

    invoke-interface {p4}, Lorg/jf/dexlib2/iface/instruction/OffsetInstruction;->getCodeOffset()I

    move-result p4

    add-int/2addr p3, p4

    invoke-direct {p0}, Lorg/jf/baksmali/Adaptors/Format/OffsetInstructionFormatMethodItem;->getLabelPrefix()Ljava/lang/String;

    move-result-object p4

    invoke-direct {v0, p1, p3, p4}, Lorg/jf/baksmali/Adaptors/LabelMethodItem;-><init>(Lorg/jf/baksmali/BaksmaliOptions;ILjava/lang/String;)V

    iput-object v0, p0, Lorg/jf/baksmali/Adaptors/Format/OffsetInstructionFormatMethodItem;->label:Lorg/jf/baksmali/Adaptors/LabelMethodItem;

    .line 49
    invoke-virtual {p2}, Lorg/jf/baksmali/Adaptors/MethodDefinition;->getLabelCache()Lorg/jf/baksmali/Adaptors/MethodDefinition$LabelCache;

    move-result-object p1

    iget-object p2, p0, Lorg/jf/baksmali/Adaptors/Format/OffsetInstructionFormatMethodItem;->label:Lorg/jf/baksmali/Adaptors/LabelMethodItem;

    invoke-virtual {p1, p2}, Lorg/jf/baksmali/Adaptors/MethodDefinition$LabelCache;->internLabel(Lorg/jf/baksmali/Adaptors/LabelMethodItem;)Lorg/jf/baksmali/Adaptors/LabelMethodItem;

    move-result-object p1

    iput-object p1, p0, Lorg/jf/baksmali/Adaptors/Format/OffsetInstructionFormatMethodItem;->label:Lorg/jf/baksmali/Adaptors/LabelMethodItem;

    return-void
.end method

.method private getLabelPrefix()Ljava/lang/String;
    .locals 2

    .line 62
    iget-object p0, p0, Lorg/jf/baksmali/Adaptors/Format/OffsetInstructionFormatMethodItem;->instruction:Lorg/jf/dexlib2/iface/instruction/Instruction;

    check-cast p0, Lorg/jf/dexlib2/iface/instruction/OffsetInstruction;

    invoke-interface {p0}, Lorg/jf/dexlib2/iface/instruction/OffsetInstruction;->getOpcode()Lorg/jf/dexlib2/Opcode;

    move-result-object p0

    .line 63
    sget-object v0, Lorg/jf/baksmali/Adaptors/Format/OffsetInstructionFormatMethodItem$1;->$SwitchMap$org$jf$dexlib2$Format:[I

    iget-object v1, p0, Lorg/jf/dexlib2/Opcode;->format:Lorg/jf/dexlib2/Format;

    invoke-virtual {v1}, Lorg/jf/dexlib2/Format;->ordinal()I

    move-result v1

    aget v0, v0, v1

    packed-switch v0, :pswitch_data_0

    const/4 p0, 0x0

    return-object p0

    .line 72
    :pswitch_0
    sget-object v0, Lorg/jf/dexlib2/Opcode;->FILL_ARRAY_DATA:Lorg/jf/dexlib2/Opcode;

    if-ne p0, v0, :cond_0

    .line 73
    const-string p0, "array_"

    return-object p0

    .line 75
    :cond_0
    sget-object v0, Lorg/jf/dexlib2/Opcode;->PACKED_SWITCH:Lorg/jf/dexlib2/Opcode;

    if-ne p0, v0, :cond_1

    .line 76
    const-string p0, "pswitch_data_"

    return-object p0

    .line 79
    :cond_1
    const-string p0, "sswitch_data_"

    return-object p0

    .line 70
    :pswitch_1
    const-string p0, "cond_"

    return-object p0

    .line 67
    :pswitch_2
    const-string p0, "goto_"

    return-object p0

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_1
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method


# virtual methods
.method public getLabel()Lorg/jf/baksmali/Adaptors/LabelMethodItem;
    .locals 0

    .line 58
    iget-object p0, p0, Lorg/jf/baksmali/Adaptors/Format/OffsetInstructionFormatMethodItem;->label:Lorg/jf/baksmali/Adaptors/LabelMethodItem;

    return-object p0
.end method

.method protected writeTargetLabel(Lorg/jf/baksmali/formatter/BaksmaliWriter;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 54
    iget-object p0, p0, Lorg/jf/baksmali/Adaptors/Format/OffsetInstructionFormatMethodItem;->label:Lorg/jf/baksmali/Adaptors/LabelMethodItem;

    invoke-virtual {p0, p1}, Lorg/jf/baksmali/Adaptors/LabelMethodItem;->writeTo(Lorg/jf/baksmali/formatter/BaksmaliWriter;)Z

    return-void
.end method
