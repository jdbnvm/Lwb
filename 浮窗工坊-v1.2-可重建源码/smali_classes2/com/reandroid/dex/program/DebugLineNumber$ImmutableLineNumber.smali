.class public Lcom/reandroid/dex/program/DebugLineNumber$ImmutableLineNumber;
.super Ljava/lang/Object;
.source "DebugLineNumber.java"

# interfaces
.implements Lcom/reandroid/dex/program/DebugLineNumber;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/reandroid/dex/program/DebugLineNumber;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "ImmutableLineNumber"
.end annotation


# instance fields
.field private final lineNumber:I

.field private final targetAddress:I


# direct methods
.method public constructor <init>(II)V
    .locals 0

    .line 62
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 63
    iput p1, p0, Lcom/reandroid/dex/program/DebugLineNumber$ImmutableLineNumber;->lineNumber:I

    .line 64
    iput p2, p0, Lcom/reandroid/dex/program/DebugLineNumber$ImmutableLineNumber;->targetAddress:I

    return-void
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .locals 0

    .line 107
    invoke-static {p0, p1}, Lcom/reandroid/dex/program/DebugLineNumber;->equalsDebugLineNumber(Lcom/reandroid/dex/program/DebugLineNumber;Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public getLabelType()Lcom/reandroid/dex/program/InstructionLabelType;
    .locals 0

    .line 97
    sget-object p0, Lcom/reandroid/dex/program/InstructionLabelType;->LINE:Lcom/reandroid/dex/program/InstructionLabelType;

    return-object p0
.end method

.method public getLineNumber()I
    .locals 0

    .line 68
    iget p0, p0, Lcom/reandroid/dex/program/DebugLineNumber$ImmutableLineNumber;->lineNumber:I

    return p0
.end method

.method public getOwnerAddress()I
    .locals 0

    const/4 p0, -0x1

    return p0
.end method

.method public getTargetAddress()I
    .locals 0

    .line 78
    iget p0, p0, Lcom/reandroid/dex/program/DebugLineNumber$ImmutableLineNumber;->targetAddress:I

    return p0
.end method

.method public getTargetInstruction()Lcom/reandroid/dex/program/Instruction;
    .locals 0

    const/4 p0, 0x0

    return-object p0
.end method

.method public hashCode()I
    .locals 0

    .line 102
    invoke-static {p0}, Lcom/reandroid/dex/program/DebugLineNumber;->hashCodeOfDebugLineNumber(Lcom/reandroid/dex/program/DebugLineNumber;)I

    move-result p0

    return p0
.end method

.method public setTargetAddress(I)V
    .locals 0

    return-void
.end method

.method public setTargetInstruction(Lcom/reandroid/dex/program/Instruction;)V
    .locals 0

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 0

    .line 111
    invoke-static {p0}, Lcom/reandroid/dex/program/DebugLineNumber;->formatToString(Lcom/reandroid/dex/program/DebugLineNumber;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
