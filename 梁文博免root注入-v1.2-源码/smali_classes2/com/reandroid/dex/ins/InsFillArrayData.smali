.class public Lcom/reandroid/dex/ins/InsFillArrayData;
.super Lcom/reandroid/dex/ins/Ins31t;


# direct methods
.method public constructor <init>()V
    .locals 1

    sget-object v0, Lcom/reandroid/dex/ins/Opcode;->FILL_ARRAY_DATA:Lcom/reandroid/dex/ins/Opcode;

    invoke-direct {p0, v0}, Lcom/reandroid/dex/ins/Ins31t;-><init>(Lcom/reandroid/dex/ins/Opcode;)V

    return-void
.end method


# virtual methods
.method findNewArrayLazy()Lcom/reandroid/dex/ins/Ins22c;
    .locals 4

    invoke-virtual {p0}, Lcom/reandroid/dex/ins/InsFillArrayData;->getInstructionList()Lcom/reandroid/dex/data/InstructionList;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return-object v1

    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/InsFillArrayData;->getIndex()I

    move-result v2

    add-int/lit8 v2, v2, -0x1

    invoke-virtual {v0, v2}, Lcom/reandroid/dex/data/InstructionList;->get(I)Lcom/reandroid/dex/ins/Ins;

    move-result-object v0

    invoke-virtual {v0}, Lcom/reandroid/dex/ins/Ins;->getOpcode()Lcom/reandroid/dex/ins/Opcode;

    move-result-object v2

    sget-object v3, Lcom/reandroid/dex/ins/Opcode;->NEW_ARRAY:Lcom/reandroid/dex/ins/Opcode;

    if-ne v2, v3, :cond_1

    check-cast v0, Lcom/reandroid/dex/ins/Ins22c;

    const/4 v2, 0x0

    invoke-virtual {p0, v2}, Lcom/reandroid/dex/ins/InsFillArrayData;->getRegister(I)I

    move-result p0

    invoke-virtual {v0, v2}, Lcom/reandroid/dex/ins/Ins22c;->getRegister(I)I

    move-result v2

    if-ne p0, v2, :cond_1

    return-object v0

    :cond_1
    return-object v1
.end method

.method public getInsArrayData()Lcom/reandroid/dex/ins/InsArrayData;
    .locals 2

    invoke-virtual {p0}, Lcom/reandroid/dex/ins/InsFillArrayData;->getInstructionList()Lcom/reandroid/dex/data/InstructionList;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return-object v1

    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/InsFillArrayData;->getTargetAddress()I

    move-result p0

    invoke-virtual {v0, p0}, Lcom/reandroid/dex/data/InstructionList;->getAtAddress(I)Lcom/reandroid/dex/ins/Ins;

    move-result-object p0

    instance-of v0, p0, Lcom/reandroid/dex/ins/InsArrayData;

    if-eqz v0, :cond_1

    check-cast p0, Lcom/reandroid/dex/ins/InsArrayData;

    return-object p0

    :cond_1
    return-object v1
.end method

.method getLabelPrefix()Ljava/lang/String;
    .locals 0

    const-string p0, ":array_"

    return-object p0
.end method

.method public getLabelType()Lcom/reandroid/dex/program/InstructionLabelType;
    .locals 0

    sget-object p0, Lcom/reandroid/dex/program/InstructionLabelType;->ARRAY:Lcom/reandroid/dex/program/InstructionLabelType;

    return-object p0
.end method
