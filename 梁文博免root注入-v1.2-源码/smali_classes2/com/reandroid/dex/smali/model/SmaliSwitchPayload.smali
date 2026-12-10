.class public abstract Lcom/reandroid/dex/smali/model/SmaliSwitchPayload;
.super Lcom/reandroid/dex/smali/model/SmaliInstructionPayload;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Lcom/reandroid/dex/smali/model/SmaliSwitchEntry;",
        ">",
        "Lcom/reandroid/dex/smali/model/SmaliInstructionPayload<",
        "TT;>;"
    }
.end annotation


# instance fields
.field private switchInstruction:Lcom/reandroid/dex/smali/model/SmaliInstruction;


# direct methods
.method public constructor <init>(Lcom/reandroid/dex/smali/model/SmaliInstructionOperand;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/reandroid/dex/smali/model/SmaliInstructionPayload;-><init>(Lcom/reandroid/dex/smali/model/SmaliInstructionOperand;)V

    return-void
.end method

.method private findSwitch()Lcom/reandroid/dex/smali/model/SmaliInstruction;
    .locals 7

    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliSwitchPayload;->getSwitchOpcode()Lcom/reandroid/dex/ins/Opcode;

    move-result-object v0

    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliSwitchPayload;->getCodeSet()Lcom/reandroid/dex/smali/model/SmaliCodeSet;

    move-result-object v1

    const/4 v2, 0x0

    if-eqz v1, :cond_3

    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliSwitchPayload;->getAddress()I

    move-result v3

    invoke-virtual {v1, p0}, Lcom/reandroid/dex/smali/model/SmaliCodeSet;->indexOf(Lcom/reandroid/dex/smali/model/Smali;)I

    move-result p0

    add-int/lit8 p0, p0, -0x1

    invoke-virtual {v1, p0}, Lcom/reandroid/dex/smali/model/SmaliCodeSet;->reversedIterator(I)Ljava/util/Iterator;

    move-result-object p0

    :cond_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_3

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/reandroid/dex/smali/model/SmaliCode;

    instance-of v5, v4, Lcom/reandroid/dex/smali/model/SmaliLabel;

    if-nez v5, :cond_1

    return-object v2

    :cond_1
    check-cast v4, Lcom/reandroid/dex/smali/model/SmaliLabel;

    invoke-virtual {v4}, Lcom/reandroid/dex/smali/model/SmaliLabel;->getAddress()I

    move-result v5

    if-ne v3, v5, :cond_0

    invoke-virtual {v1, v4}, Lcom/reandroid/dex/smali/model/SmaliCodeSet;->getInstructions(Lcom/reandroid/dex/smali/model/SmaliLabel;)Ljava/util/Iterator;

    move-result-object v4

    :cond_2
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_0

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/reandroid/dex/smali/model/SmaliInstruction;

    invoke-virtual {v5}, Lcom/reandroid/dex/smali/model/SmaliInstruction;->getOpcode()Lcom/reandroid/dex/ins/Opcode;

    move-result-object v6

    if-ne v0, v6, :cond_2

    return-object v5

    :cond_3
    return-object v2
.end method


# virtual methods
.method public getSwitch()Lcom/reandroid/dex/smali/model/SmaliInstruction;
    .locals 1

    iget-object v0, p0, Lcom/reandroid/dex/smali/model/SmaliSwitchPayload;->switchInstruction:Lcom/reandroid/dex/smali/model/SmaliInstruction;

    if-nez v0, :cond_0

    invoke-direct {p0}, Lcom/reandroid/dex/smali/model/SmaliSwitchPayload;->findSwitch()Lcom/reandroid/dex/smali/model/SmaliInstruction;

    move-result-object v0

    iput-object v0, p0, Lcom/reandroid/dex/smali/model/SmaliSwitchPayload;->switchInstruction:Lcom/reandroid/dex/smali/model/SmaliInstruction;

    :cond_0
    return-object v0
.end method

.method public abstract getSwitchOpcode()Lcom/reandroid/dex/ins/Opcode;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/reandroid/dex/ins/Opcode<",
            "*>;"
        }
    .end annotation
.end method

.method public setSwitch(Lcom/reandroid/dex/smali/model/SmaliInstruction;)V
    .locals 0

    iput-object p1, p0, Lcom/reandroid/dex/smali/model/SmaliSwitchPayload;->switchInstruction:Lcom/reandroid/dex/smali/model/SmaliInstruction;

    return-void
.end method
