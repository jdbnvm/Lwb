.class final Lcom/reandroid/dex/smali/model/SmaliInstructionOperand$1;
.super Lcom/reandroid/dex/smali/model/SmaliInstructionOperand;
.source "SmaliInstructionOperand.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/reandroid/dex/smali/model/SmaliInstructionOperand;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 392
    invoke-direct {p0}, Lcom/reandroid/dex/smali/model/SmaliInstructionOperand;-><init>()V

    return-void
.end method


# virtual methods
.method public append(Lcom/reandroid/dex/smali/SmaliWriter;)V
    .locals 0

    return-void
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 0

    if-ne p1, p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public getOperandType()Lcom/reandroid/dex/common/OperandType;
    .locals 0

    .line 400
    sget-object p0, Lcom/reandroid/dex/common/OperandType;->NONE:Lcom/reandroid/dex/common/OperandType;

    return-object p0
.end method

.method public getValueAsLong()J
    .locals 2

    const-wide/16 v0, -0x1

    return-wide v0
.end method

.method public hashCode()I
    .locals 0

    .line 425
    invoke-super {p0}, Ljava/lang/Object;->hashCode()I

    move-result p0

    return p0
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

    .line 413
    invoke-virtual {p2}, Lcom/reandroid/dex/smali/SmaliReader;->skipSpaces()Z

    return-void
.end method

.method public parse(Lcom/reandroid/dex/smali/SmaliReader;)V
    .locals 0

    .line 409
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliReader;->skipSpaces()Z

    return-void
.end method

.method setParent(Lcom/reandroid/dex/smali/model/Smali;)V
    .locals 0

    return-void
.end method
