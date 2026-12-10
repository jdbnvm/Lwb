.class public abstract Lcom/reandroid/dex/smali/model/SmaliInstructionOperand;
.super Lcom/reandroid/dex/smali/model/Smali;
.source "SmaliInstructionOperand.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/reandroid/dex/smali/model/SmaliInstructionOperand$SmaliDualKeyOperand;,
        Lcom/reandroid/dex/smali/model/SmaliInstructionOperand$SmaliKeyOperand;,
        Lcom/reandroid/dex/smali/model/SmaliInstructionOperand$SmaliDecimalOperand;,
        Lcom/reandroid/dex/smali/model/SmaliInstructionOperand$SmaliHexOperand;,
        Lcom/reandroid/dex/smali/model/SmaliInstructionOperand$SmaliLabelOperand;
    }
.end annotation


# static fields
.field public static final NO_OPERAND:Lcom/reandroid/dex/smali/model/SmaliInstructionOperand;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 392
    new-instance v0, Lcom/reandroid/dex/smali/model/SmaliInstructionOperand$1;

    invoke-direct {v0}, Lcom/reandroid/dex/smali/model/SmaliInstructionOperand$1;-><init>()V

    sput-object v0, Lcom/reandroid/dex/smali/model/SmaliInstructionOperand;->NO_OPERAND:Lcom/reandroid/dex/smali/model/SmaliInstructionOperand;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 41
    invoke-direct {p0}, Lcom/reandroid/dex/smali/model/Smali;-><init>()V

    return-void
.end method


# virtual methods
.method public abstract append(Lcom/reandroid/dex/smali/SmaliWriter;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public abstract getOperandType()Lcom/reandroid/dex/common/OperandType;
.end method

.method public abstract getValueAsLong()J
.end method

.method public abstract parse(Lcom/reandroid/dex/ins/Opcode;Lcom/reandroid/dex/smali/SmaliReader;)V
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
.end method

.method public abstract parse(Lcom/reandroid/dex/smali/SmaliReader;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method
