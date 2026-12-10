.class public abstract Lcom/reandroid/dex/ins/InsSwitch;
.super Lcom/reandroid/dex/ins/Ins31t;
.source "InsSwitch.java"


# instance fields
.field private switchPayload:Lcom/reandroid/dex/ins/InsSwitchPayload;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/ins/InsSwitchPayload<",
            "*>;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lcom/reandroid/dex/ins/Opcode;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/ins/Opcode<",
            "*>;)V"
        }
    .end annotation

    .line 27
    invoke-direct {p0, p1}, Lcom/reandroid/dex/ins/Ins31t;-><init>(Lcom/reandroid/dex/ins/Opcode;)V

    return-void
.end method

.method private findByAddress()Lcom/reandroid/dex/ins/InsSwitchPayload;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/reandroid/dex/ins/InsSwitchPayload<",
            "*>;"
        }
    .end annotation

    .line 47
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/InsSwitch;->getInstructionList()Lcom/reandroid/dex/data/InstructionList;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 50
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/InsSwitch;->getPayloadOpcode()Lcom/reandroid/dex/ins/Opcode;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/reandroid/dex/data/InstructionList;->iterator(Lcom/reandroid/dex/ins/Opcode;)Ljava/util/Iterator;

    move-result-object v0

    .line 51
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/InsSwitch;->getTargetAddress()I

    move-result p0

    .line 52
    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 53
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/reandroid/dex/ins/InsSwitchPayload;

    .line 54
    invoke-virtual {v1}, Lcom/reandroid/dex/ins/InsSwitchPayload;->getAddress()I

    move-result v2

    if-ne v2, p0, :cond_0

    return-object v1

    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method


# virtual methods
.method public getPayload()Lcom/reandroid/dex/ins/InsSwitchPayload;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/reandroid/dex/ins/InsSwitchPayload<",
            "+",
            "Lcom/reandroid/dex/ins/SwitchEntry;",
            ">;"
        }
    .end annotation

    .line 31
    iget-object v0, p0, Lcom/reandroid/dex/ins/InsSwitch;->switchPayload:Lcom/reandroid/dex/ins/InsSwitchPayload;

    if-nez v0, :cond_0

    .line 33
    invoke-direct {p0}, Lcom/reandroid/dex/ins/InsSwitch;->findByAddress()Lcom/reandroid/dex/ins/InsSwitchPayload;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 35
    iput-object v0, p0, Lcom/reandroid/dex/ins/InsSwitch;->switchPayload:Lcom/reandroid/dex/ins/InsSwitchPayload;

    .line 36
    invoke-virtual {v0, p0}, Lcom/reandroid/dex/ins/InsSwitchPayload;->setSwitch(Lcom/reandroid/dex/ins/InsSwitch;)V

    :cond_0
    return-object v0
.end method

.method public abstract getPayloadOpcode()Lcom/reandroid/dex/ins/Opcode;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/reandroid/dex/ins/Opcode<",
            "+",
            "Lcom/reandroid/dex/ins/InsSwitchPayload<",
            "*>;>;"
        }
    .end annotation
.end method

.method public setPayload(Lcom/reandroid/dex/ins/InsSwitchPayload;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/ins/InsSwitchPayload<",
            "*>;)V"
        }
    .end annotation

    .line 42
    iput-object p1, p0, Lcom/reandroid/dex/ins/InsSwitch;->switchPayload:Lcom/reandroid/dex/ins/InsSwitchPayload;

    .line 43
    invoke-virtual {p1}, Lcom/reandroid/dex/ins/InsSwitchPayload;->getAddress()I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/ins/InsSwitch;->setTargetAddress(I)V

    return-void
.end method
