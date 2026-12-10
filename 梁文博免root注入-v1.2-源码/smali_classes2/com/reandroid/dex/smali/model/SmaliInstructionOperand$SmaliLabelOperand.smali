.class public Lcom/reandroid/dex/smali/model/SmaliInstructionOperand$SmaliLabelOperand;
.super Lcom/reandroid/dex/smali/model/SmaliInstructionOperand;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/reandroid/dex/smali/model/SmaliInstructionOperand;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "SmaliLabelOperand"
.end annotation


# instance fields
.field private final label:Lcom/reandroid/dex/smali/model/SmaliLabel;


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Lcom/reandroid/dex/smali/model/SmaliInstructionOperand;-><init>()V

    new-instance v0, Lcom/reandroid/dex/smali/model/SmaliLabel;

    invoke-direct {v0}, Lcom/reandroid/dex/smali/model/SmaliLabel;-><init>()V

    iput-object v0, p0, Lcom/reandroid/dex/smali/model/SmaliInstructionOperand$SmaliLabelOperand;->label:Lcom/reandroid/dex/smali/model/SmaliLabel;

    invoke-virtual {v0, p0}, Lcom/reandroid/dex/smali/model/SmaliLabel;->setParent(Lcom/reandroid/dex/smali/model/Smali;)V

    return-void
.end method


# virtual methods
.method public append(Lcom/reandroid/dex/smali/SmaliWriter;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliInstructionOperand$SmaliLabelOperand;->getLabel()Lcom/reandroid/dex/smali/model/SmaliLabel;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/smali/model/SmaliLabel;->append(Lcom/reandroid/dex/smali/SmaliWriter;)V

    return-void
.end method

.method public getLabel()Lcom/reandroid/dex/smali/model/SmaliLabel;
    .locals 0

    iget-object p0, p0, Lcom/reandroid/dex/smali/model/SmaliInstructionOperand$SmaliLabelOperand;->label:Lcom/reandroid/dex/smali/model/SmaliLabel;

    return-object p0
.end method

.method public getOperandType()Lcom/reandroid/dex/common/OperandType;
    .locals 0

    sget-object p0, Lcom/reandroid/dex/common/OperandType;->LABEL:Lcom/reandroid/dex/common/OperandType;

    return-object p0
.end method

.method public getValueAsLong()J
    .locals 2

    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliInstructionOperand$SmaliLabelOperand;->getLabel()Lcom/reandroid/dex/smali/model/SmaliLabel;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliLabel;->getIntegerData()I

    move-result p0

    int-to-long v0, p0

    return-wide v0
.end method

.method public parse(Lcom/reandroid/dex/ins/Opcode;Lcom/reandroid/dex/smali/SmaliReader;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/ins/Opcode<",
            "*>;",
            "Lcom/reandroid/dex/smali/SmaliReader;",
            ")V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliInstructionOperand$SmaliLabelOperand;->getLabel()Lcom/reandroid/dex/smali/model/SmaliLabel;

    move-result-object p0

    invoke-virtual {p0, p2}, Lcom/reandroid/dex/smali/model/SmaliLabel;->parse(Lcom/reandroid/dex/smali/SmaliReader;)V

    return-void
.end method

.method public parse(Lcom/reandroid/dex/smali/SmaliReader;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliInstructionOperand$SmaliLabelOperand;->getLabel()Lcom/reandroid/dex/smali/model/SmaliLabel;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/smali/model/SmaliLabel;->parse(Lcom/reandroid/dex/smali/SmaliReader;)V

    return-void
.end method
